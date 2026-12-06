import 'dart:math' as math;
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:fjelia/services/hilo_sleep_import.dart';
import 'package:flutter_test/flutter_test.dart';

/// A 0x80 record ending at [end] with [asleep] seconds asleep (synthetic).
List<int> _window(DateTime end, int asleep) {
  final b = ByteData(18)
    ..setUint8(0, 0x80)
    ..setUint8(1, 16)
    ..setUint32(2, end.millisecondsSinceEpoch ~/ 1000, Endian.little)
    ..setUint16(8, asleep, Endian.little)
    ..setUint16(16, 600 - asleep, Endian.little);
  return b.buffer.asUint8List();
}

Map<String, dynamic> _event(
  String session,
  int seq,
  String kind, {
  List<int>? bytes,
}) => {
  'sessionId': session,
  'sequence': seq,
  'receivedAt': '2026-12-02T09:00:00.000Z',
  'elapsedUs': seq * 1000,
  'kind': kind,
  'transfer': 'context',
  'service': 'service',
  'characteristic': 'characteristic',
  'direction': bytes == null ? null : 'rx_notification',
  'bytes': bytes,
  'metadata': kind == 'start'
      ? {'deviceId': 'band-A', 'ownerKey': 'owner-A'}
      : kind == 'end'
      ? {'status': 'complete'}
      : <String, dynamic>{},
};

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);
  late HiloArchiveStore store;
  late AppDatabase db;
  setUp(() {
    store = HiloArchiveStore(HiloArchiveDatabase(NativeDatabase.memory()));
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() async {
    await store.close();
    await db.close();
  });

  /// Nights asleep from 23:00 to 06:30 local time, ending on [days].
  void capture(List<DateTime> days) {
    final stream = <int>[];
    for (final day in days) {
      final evening = DateTime(day.year, day.month, day.day - 1, 22);
      for (var i = 1; i <= 60; i++) {
        final end = evening.add(Duration(minutes: 10 * i));
        final asleep =
            end.isAfter(evening.add(const Duration(hours: 1))) &&
                !end.isAfter(evening.add(const Duration(hours: 8, minutes: 30)))
            ? 600
            : 0;
        stream.addAll(_window(end.toUtc(), asleep));
      }
    }
    store.capture(_event('s1', 0, 'start'));
    var seq = 1;
    for (var o = 0; o < stream.length; o += 240) {
      final part = stream.sublist(o, math.min(stream.length, o + 240));
      store.capture(
        _event(
          's1',
          seq,
          'frame',
          bytes: [0x02, seq & 0xff, seq >> 8, 0, ...part],
        ),
      );
      seq++;
    }
    store.capture(_event('s1', seq, 'end'));
  }

  test(
    'the bracelet fills a night no watch has, and leaves a watch\'s',
    () async {
      final first = DateTime(2026, 12, 2), second = DateTime(2026, 12, 3);
      capture([first, second]);
      // A watch already has the second night, with stages.
      await db.upsertSleep(
        SleepRecordsCompanion(
          date: Value(second),
          totalSleepSeconds: const Value(25000),
          deepSleepSeconds: const Value(6000),
          remSleepSeconds: const Value(5000),
          lightSleepSeconds: const Value(14000),
          awakeSleepSeconds: const Value(600),
          source: const Value('garmin_api'),
        ),
      );
      final now = DateTime(2026, 12, 3, 12);
      expect(await importHiloSleep(store, db, now: now), 1);

      final hilo = (await db.getSleepForDate(first))!;
      expect(hilo.source, hiloSleepSource);
      expect(hilo.totalSleepSeconds, 45 * 600);
      expect(hilo.lightSleepSeconds, hilo.totalSleepSeconds);
      expect(hilo.deepSleepSeconds, 0);
      expect(hilo.sleepStart, DateTime(2026, 12, 1, 23));
      expect(hilo.sleepEnd, DateTime(2026, 12, 2, 6, 30));
      expect((await db.getSleepForDate(second))!.source, 'garmin_api');

      // Again: the same night, not a second one; the watch's stays.
      expect(await importHiloSleep(store, db, now: now), 1);
      expect((await db.getSleepForDate(first))!.totalSleepSeconds, 45 * 600);
      expect((await db.getSleepForDate(second))!.deepSleepSeconds, 6000);
    },
  );

  test('a night still going on waits', () async {
    capture([DateTime(2026, 12, 2)]);
    // Asleep until 06:30; no window after it has ended yet.
    expect(
      await importHiloSleep(store, db, now: DateTime(2026, 12, 2, 6, 35)),
      0,
    );
    // At 07:00 the bracelet has seen you awake for half an hour.
    expect(await importHiloSleep(store, db, now: DateTime(2026, 12, 2, 7)), 1);
  });
}
