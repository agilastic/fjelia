import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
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

  test('a backup carries the last 30 days of raw strap history only: what '
      'came from older is in the tables already', () async {
    final history = Directory('${root.path}/history');
    final store = OwnoopHistoryStore(db, history);
    const family = DeviceFamily.ownoop5;
    const device = OwnoopDevice(id: 'test', name: 'Ownoop', family: family);
    await store.save(device, [
      OwnoopPacket.decode(ownoopTestHistory(family), family),
    ], ownoopTestNow);
    // As after every sync: the nights' import indexes the files.
    await importOwnoopNights(db, history);
    expect(await db.archiveFilesOf('whoop'), hasLength(1), reason: 'indexed');
    final backup = BackupService(
      db,
      mediaRoot: root,
      ownoopHistoryDirectory: () async => history,
    );
    Future<int> chunksAt(Duration later) async {
      final file = await backup.export(
        directory: root,
        now: ownoopTestNow.add(later),
      );
      final zip = ZipDecoder().decodeBytes(await file.readAsBytes());
      return zip.where((e) => e.name.startsWith('whoop/')).length;
    }

    expect(await chunksAt(const Duration(days: 29)), 1);
    expect(await chunksAt(const Duration(days: ownoopRawDays + 1)), 0);
    // On the phone the file stays.
    expect(
      await history.list(recursive: true).where((e) => e is File).length,
      1,
    );
  });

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

  test('a night\'s HRV is saved once the night is over', () async {
    final folder = Directory('${root.path}/history');
    final store = OwnoopHistoryStore(db, folder);
    const family = DeviceFamily.ownoop5;
    const device = OwnoopDevice(id: 'mine', name: 'Ownoop', family: family);
    final bed = DateTime.utc(2026, 12, 10, 23);
    // Three hours asleep (the least a night is), beats alternating 1024 / 1065 ticks of 1/1024 s:
    // 1000 / 1040 ms, RMSSD 40 ms; then awake in the morning.
    await store.save(device, [
      for (var i = 0; i < 3 * 3600 + 60; i++)
        OwnoopPacket.decode(
          ownoopTestHistory(
            family,
            at: bed.add(Duration(seconds: i)),
            rr: [i.isEven ? 1024 : 1065],
            sleepState: 1,
          ),
          family,
        ),
      OwnoopPacket.decode(
        ownoopTestHistory(family, at: bed.add(const Duration(hours: 7))),
        family,
      ),
    ], bed.add(const Duration(hours: 7)));

    final morning = bed.add(const Duration(hours: 8));
    expect(await importOwnoopNights(db, folder, now: morning), 1);
    final nights = await db.select(db.hrvNightSources).get();
    expect(nights.single.source, 'whoop');
    expect(nights.single.rmssd, closeTo(40, 1));
    final day = bed.toLocal();
    expect(nights.single.date, DateTime(day.year, day.month, day.day));
    final merged = await db.select(db.hrvRecords).get();
    expect(merged.single.restingHeartRate, 65);
    expect(merged.single.skinTempDelta, isNull, reason: 'no nights before');
  });

  test('a still night is saved as a whoop sleep record', () async {
    final folder = Directory('${root.path}/history');
    const family = DeviceFamily.ownoop5;
    const device = OwnoopDevice(id: 'mine', name: 'Ownoop', family: family);
    final bed = DateTime.utc(2026, 12, 10, 23);
    // 10 min awake, ~6 h still asleep, 10 min awake. ownoopTestHistory sets
    // gravity (0,0,1) — still — and the sleep-state byte.
    final frames = <List<int>>[];
    void add(int sec, int hr, int sleep) => frames.add(
      ownoopTestHistory(
        family,
        at: bed.add(Duration(seconds: sec)),
        heartRate: hr,
        sleepState: sleep,
      ),
    );
    for (var s = 0; s < 600; s++) {
      add(s, 70, 0);
    }
    for (var s = 600; s < 600 + 6 * 3600; s++) {
      add(s, (s ~/ 1800) % 3 == 2 ? 62 : 52, 2);
    }
    for (var s = 600 + 6 * 3600; s < 1200 + 6 * 3600; s++) {
      add(s, 72, 0);
    }
    final key = sha256.convert(utf8.encode(device.id)).toString();
    final dir = Directory('${folder.path}/$key');
    await dir.create(recursive: true);
    await File('${dir.path}/night.json.gz').writeAsBytes(
      gzip.encode(
        utf8.encode(
          jsonEncode({
            'family': 'whoop5',
            'frames': [for (final f in frames) base64Encode(f)],
          }),
        ),
      ),
    );

    final morning = bed.add(const Duration(hours: 9));
    await importOwnoopNights(db, folder, now: morning);
    final end = bed.add(const Duration(hours: 6, minutes: 10)).toLocal();
    final sleep = await db.getSleepForDate(
      DateTime(end.year, end.month, end.day),
    );
    expect(sleep, isNotNull);
    expect(sleep!.source, 'whoop');
    expect(sleep.totalSleepSeconds, greaterThan(3 * 3600));
    expect(sleep.deepSleepSeconds, 0); // three-class only
    expect(sleep.phasesJson, isNotNull);
  });

  group('what the record no longer shows is taken back', () {
    const family = DeviceFamily.ownoop5;
    const device = OwnoopDevice(id: 'mine', name: 'Ownoop', family: family);
    final bed = DateTime.utc(2026, 12, 10, 23);

    Future<Directory> archive(Directory folder, List<List<int>> frames) async {
      final key = sha256.convert(utf8.encode(device.id)).toString();
      final dir = Directory('${folder.path}/$key');
      await dir.create(recursive: true);
      for (final f in dir.listSync()) {
        f.deleteSync();
      }
      await File('${dir.path}/night.json.gz').writeAsBytes(
        gzip.encode(
          utf8.encode(
            jsonEncode({
              'family': 'whoop5',
              'frames': [for (final f in frames) base64Encode(f)],
            }),
          ),
        ),
      );
      return folder;
    }

    List<List<int>> still(DateTime from, Duration length, int hr) => [
      for (var s = 0; s < length.inSeconds; s++)
        ownoopTestHistory(
          family,
          at: from.add(Duration(seconds: s)),
          heartRate: hr,
          sleepState: 2,
        ),
    ];

    test(
      'a night that was a short still spell goes, Garmin\'s stands',
      () async {
        final folder = Directory('${root.path}/history');
        final noon = DateTime.utc(2026, 12, 11, 11);
        final local = noon.toLocal();
        final day = DateTime(local.year, local.month, local.day);
        // The earlier import took a 40-minute spell for a night.
        await db.upsertHrv(
          HrvRecordsCompanion(
            date: Value(day),
            restingHeartRate: const Value(57),
            source: const Value('whoop'),
          ),
        );
        await db.saveHrvNight(day, 'whoop', 34, coverage: .5);
        await db.upsertHrv(
          HrvRecordsCompanion(
            date: Value(day),
            restingHeartRate: const Value(49),
            source: const Value('garmin_api'),
          ),
        );
        await archive(folder, still(noon, const Duration(minutes: 40), 57));

        await importOwnoopNights(
          db,
          folder,
          now: noon.add(const Duration(hours: 5)),
        );

        expect(
          (await db.select(db.hrvNightSources).get()).map((n) => n.source),
          ['garmin_api'],
        );
        expect((await db.getHrvForDate(day))!.restingHeartRate, 49);
      },
    );

    test(
      'a night filed under its start day moves to the day it ended',
      () async {
        final folder = Directory('${root.path}/history');
        final startLocal = bed.toLocal();
        final startDay = DateTime(
          startLocal.year,
          startLocal.month,
          startLocal.day,
        );
        final endLocal = bed.add(const Duration(hours: 7)).toLocal();
        final endDay = DateTime(endLocal.year, endLocal.month, endLocal.day);
        // Filed by the old code under the day the night began.
        await db.upsertSleep(
          SleepRecordsCompanion(
            date: Value(startDay),
            totalSleepSeconds: const Value(7 * 3600),
            deepSleepSeconds: const Value(0),
            remSleepSeconds: const Value(3600),
            lightSleepSeconds: const Value(6 * 3600),
            awakeSleepSeconds: const Value(0),
            sleepStart: Value(bed),
            sleepEnd: Value(bed.add(const Duration(hours: 7))),
            phasesJson: const Value('[]'),
            source: const Value('whoop'),
          ),
        );
        final frames = [
          ...still(
            bed.subtract(const Duration(minutes: 10)),
            const Duration(minutes: 10),
            75,
          ).map((f) => f), // wake-up movement is not modelled: still is fine
          ...still(bed, const Duration(hours: 7), 52),
        ];
        await archive(folder, frames);

        await importOwnoopNights(
          db,
          folder,
          now: bed.add(const Duration(hours: 10)),
        );

        if (startDay != endDay) {
          expect(await db.getSleepForDate(startDay), isNull);
        }
        final sleep = await db.getSleepForDate(endDay);
        expect(sleep, isNotNull);
        expect(sleep!.source, 'whoop');
      },
    );
  });
}
