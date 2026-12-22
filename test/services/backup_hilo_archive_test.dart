import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/services/backup_service.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'hilo_archive_store_test.dart' show event;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);
  late AppDatabase db;
  late Directory root;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    root = await Directory.systemTemp.createTemp('hilo-backup-');
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() async {
    await db.close();
    await root.delete(recursive: true);
  });

  test('the Hilo archive goes into the backup and is merged back on '
      'restore, keeping what was captured since', () async {
    final before = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    before
      ..capture(event(0, 'start'))
      ..capture(event(1, 'frame', bytes: [0x02, 0x01, 0x00, 0x00, 0x83]))
      ..capture(event(2, 'end'));
    await before.flush();
    final file = await BackupService(
      db,
      mediaRoot: root,
      hiloArchiveExport: before.exportJson,
    ).export(directory: root);
    final zip = ZipDecoder().decodeBytes(await file.readAsBytes());
    expect(zip.findFile('hilo/archive.json'), isNotNull);

    // A new phone that has captured a session of its own meanwhile.
    final after = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    after
      ..capture({...event(0, 'start'), 'sessionId': 'session-B'})
      ..capture({...event(1, 'end'), 'sessionId': 'session-B'});
    await after.flush();
    await BackupService(
      db,
      mediaRoot: root,
      hiloArchiveImport: after.importJson,
    ).restore(await file.readAsBytes());

    final restored = await after.exportJson();
    final events = (restored['events'] as List).cast<Map>();
    expect(events.map((e) => e['sessionId']).toSet(), {
      'session-A',
      'session-B',
    });
    expect(
      events.firstWhere(
        (e) => e['sequence'] == 1 && e['sessionId'] == 'session-A',
      )['hex'],
      '0201000083',
    );
    await before.close();
    await after.close();
  });

  test('a backup without the archive restores as before', () async {
    final file = await BackupService(
      db,
      mediaRoot: root,
    ).export(directory: root);
    var imported = false;
    await BackupService(
      db,
      mediaRoot: root,
      hiloArchiveImport: (_) async => imported = true,
    ).restore(await file.readAsBytes());
    expect(imported, isFalse);
  });

  test('blood pressure readings are in the backup, back after a restore, and '
      'the app reloads only once everything (archives too) is back', () async {
    await db
        .into(db.bpMeasurements)
        .insert(
          BpMeasurementsCompanion.insert(
            measuredAt: DateTime.utc(2026, 12, 12, 9),
            systolic: 124,
            diastolic: 78,
            heartRate: 60,
          ),
        );
    final file = await BackupService(
      db,
      mediaRoot: root,
    ).export(directory: root);
    await db.delete(db.bpMeasurements).go();
    final order = <String>[];
    await BackupService(
      db,
      mediaRoot: root,
      hiloArchiveExport: () async => const {},
      hiloArchiveImport: (_) async => order.add('hilo archive'),
      afterRestore: () async => order.add('after restore'),
      onRestored: () async {
        order.add('reload');
        expect((await db.select(db.bpMeasurements).get()).single.systolic, 124);
      },
    ).restore(await file.readAsBytes());
    expect(order.last, 'reload');
    expect(order, contains('after restore'));
  });
}
