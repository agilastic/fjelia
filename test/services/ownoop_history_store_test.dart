import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/backup_service.dart';
import 'package:fjelia/services/ownoop_history_store.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ownoop_protocol_test.dart'
    show ownoopTestNow, ownoopTestHistory, ownoopTestMetadata;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late Directory root;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    root = await Directory.systemTemp.createTemp('ownoop-store-');
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() async {
    await db.close();
    await root.delete(recursive: true);
  });

  test(
    'raw history is lossless and repeated chunks and HR samples deduplicate',
    () async {
      final folder = Directory('${root.path}/history');
      final store = OwnoopHistoryStore(db, folder);
      const family = DeviceFamily.ownoop5;
      const device = OwnoopDevice(
        id: 'test-strap',
        name: 'Ownoop',
        family: family,
      );
      final packets = [
        OwnoopPacket.decode(ownoopTestHistory(family), family),
        OwnoopPacket.decode(ownoopTestHistory(family, version: 99), family),
      ];
      expect(await store.save(device, packets, ownoopTestNow), 1);
      expect(await store.save(device, packets, ownoopTestNow), 1);
      final files = await folder
          .list(recursive: true)
          .where((e) => e is File)
          .cast<File>()
          .toList();
      expect(files, hasLength(1));
      final raw =
          jsonDecode(utf8.decode(gzip.decode(await files.single.readAsBytes())))
              as Map;
      expect(raw['family'], 'whoop5');
      expect(
        (raw['frames'] as List).map((f) => base64Decode(f as String)).toList(),
        packets.map((p) => p.bytes).toList(),
      );
      final samples = await db.select(db.heartRateSamples).get();
      expect(samples, hasLength(1));
      expect(samples.single.bpm, 65);
      expect(samples.single.measuredAt.toUtc(), ownoopTestNow);
      expect(samples.single.source, 'whoop');
      expect(await db.select(db.hrvRecords).get(), isEmpty);
      expect(await db.select(db.sleepRecords).get(), isEmpty);
    },
  );

  test(
    'archive write failure is propagated before decoded database writes',
    () async {
      final blocked = File('${root.path}/not-a-directory');
      await blocked.writeAsString('occupied');
      final store = OwnoopHistoryStore(db, Directory(blocked.path));
      const family = DeviceFamily.ownoop4;
      const device = OwnoopDevice(id: 'test', name: 'Ownoop', family: family);
      await expectLater(
        store.save(device, [
          OwnoopPacket.decode(ownoopTestHistory(family), family),
        ], ownoopTestNow),
        throwsA(isA<FileSystemException>()),
      );
      expect(await db.select(db.heartRateSamples).get(), isEmpty);
    },
  );

  test(
    'backups preserve raw chunks and restore excludes traversal paths and pairing',
    () async {
      final history = Directory('${root.path}/history');
      final store = OwnoopHistoryStore(db, history);
      const family = DeviceFamily.ownoop5;
      const device = OwnoopDevice(id: 'test', name: 'Ownoop', family: family);
      await store.save(device, [
        OwnoopPacket.decode(ownoopTestHistory(family), family),
      ], ownoopTestNow);
      FlutterSecureStorage.setMockInitialValues({
        'whoop_pairing_v1': 'private-device-link',
      });
      final backup = BackupService(
        db,
        mediaRoot: root,
        ownoopHistoryDirectory: () async => history,
      );
      final file = await backup.export(directory: root);
      final archive = ZipDecoder().decodeBytes(await file.readAsBytes());
      final chunks = archive.where((e) => e.name.startsWith('whoop/')).toList();
      expect(chunks, hasLength(1));
      expect(
        utf8.decode(archive.findFile('backup.json')!.content as List<int>),
        isNot(contains('private-device-link')),
      );
      final content = chunks.single.content as List<int>;
      archive.addFile(
        ArchiveFile('whoop/../../escaped.json.gz', content.length, content),
      );
      final restore = Directory('${root.path}/restored');
      await BackupService(
        db,
        mediaRoot: root,
        ownoopHistoryDirectory: () async => restore,
      ).restore(ZipEncoder().encode(archive));
      final files = await restore
          .list(recursive: true)
          .where((e) => e is File)
          .cast<File>()
          .toList();
      expect(files, hasLength(1));
      expect(await files.single.readAsBytes(), content);
      expect(await File('${root.path}/escaped.json.gz').exists(), isFalse);
    },
  );

  test('an earlier owner\'s data goes, the new owner\'s stays', () async {
    final folder = Directory('${root.path}/history');
    final store = OwnoopHistoryStore(db, folder);
    const family = DeviceFamily.ownoop5;
    const device = OwnoopDevice(id: 'used', name: 'Ownoop', family: family);
    final old = ownoopTestNow.subtract(const Duration(hours: 10));
    final mine = ownoopTestNow;
    OwnoopPacket record(DateTime at, int hr) => OwnoopPacket.decode(
      ownoopTestHistory(family, at: at, heartRate: hr),
      family,
    );
    final end = OwnoopPacket.decode(ownoopTestMetadata(family, 2), family);
    await store.save(device, [record(old, 70), end], mine);
    await store.save(device, [
      record(old.add(const Duration(seconds: 1)), 71),
      record(mine, 60),
      end,
    ], mine);
    await store.save(device, [
      record(mine.add(const Duration(seconds: 1)), 61),
      end,
    ], mine);

    final cutoff = ownoopTestNow.subtract(const Duration(hours: 1));
    expect(await deleteOwnoopDataBefore(db, folder, cutoff), 2);
    final left = await db.select(db.heartRateSamples).get();
    expect(left.map((s) => s.bpm), unorderedEquals([60, 61]));

    final chunks = [
      for (final f
          in await folder
              .list(recursive: true)
              .where((e) => e is File)
              .cast<File>()
              .toList())
        [
          for (final frame
              in (jsonDecode(utf8.decode(gzip.decode(await f.readAsBytes())))
                      as Map)['frames']
                  as List)
            OwnoopPacket.decode(base64Decode(frame as String), family),
        ],
    ];
    expect(chunks, hasLength(2));
    final hearts = [
      for (final c in chunks)
        for (final p in c)
          if (p.sensor(now: mine)?.heartRate case final int hr) hr,
    ];
    expect(hearts, unorderedEquals([60, 61]));
    expect(chunks.every((c) => c.any((p) => p.isMetadata)), isTrue);
    expect(
      folder
          .listSync(recursive: true)
          .where((e) => e.path.endsWith('.pending')),
      isEmpty,
    );

    // Nothing earlier: nothing changes.
    expect(await deleteOwnoopDataBefore(db, folder, cutoff), 0);
  });
}
