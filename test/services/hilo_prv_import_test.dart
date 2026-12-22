import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/hilo_archive_provider.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:fjelia/services/hilo_prv_import.dart';
import 'package:fjelia/services/hilo_sleep_import.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

/// A synthetic 30 s night recording in the band's framing (no real data):
/// beats [a] and [b] ms apart in turn, each a fast rise and an exponential
/// fall, upside down as light is.
List<Uint8List> _recording(DateTime start, double a, double b) {
  final onsets = <double>[.3];
  while (onsets.last < 29) {
    onsets.add(onsets.last + (onsets.length.isOdd ? a : b) / 1000);
  }
  final payload = BytesBuilder()
    ..add(
      (ByteData(4)..setUint32(0, start.millisecondsSinceEpoch ~/ 1000)).buffer
          .asUint8List(),
    )
    ..add([0, 12, 0, 100, 1, 12]);
  for (var i = 0; i < 3000; i++) {
    final t = i / 100;
    var v = 0.0;
    for (final o in onsets) {
      final d = t - o - .15;
      if (d < -.3 || d > 1.5) continue;
      v += d < 0
          ? math.exp(-math.pow(d / .06, 2))
          : math.exp(-d / .3) + .1 * math.exp(-math.pow((d - .3) / .05, 2));
    }
    final s = -(10000 * v).round() & 0xffffff;
    payload.add([s >> 16, s >> 8 & 0xff, s & 0xff]);
  }
  payload.add(List.filled(13, 14));
  final bytes = payload.takeBytes();
  return [
    for (var o = 0; o < bytes.length; o += 241)
      Uint8List.fromList([
        o == 0 ? 0xc7 : 0x47,
        o ~/ 241,
        math.min(241, bytes.length - o),
        ...bytes.sublist(o, math.min(bytes.length, o + 241)),
      ]),
  ];
}

Map<String, dynamic> _event(
  String session,
  int seq,
  String kind,
  String transfer, {
  List<int>? bytes,
}) => {
  'sessionId': session,
  'sequence': seq,
  'receivedAt': '2026-12-02T09:00:00.000Z',
  'elapsedUs': seq * 1000,
  'kind': kind,
  'transfer': transfer,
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
    db = AppDatabase(
      NativeDatabase.memory(),
      metricPriorityReader: (_) async => ['garmin_api', hiloSleepSource],
    );
  });
  tearDown(() async {
    await store.close();
    await db.close();
  });

  /// Asleep from 23:00 to 06:30 local time, the night ending on [day]; the
  /// bracelet's windows until 08:00, or only the first [windows] of them.
  void night(DateTime day, {int windows = 60, String session = 'ctx'}) {
    final evening = DateTime(day.year, day.month, day.day - 1, 22);
    final stream = <int>[];
    for (var i = 1; i <= windows; i++) {
      final end = evening.add(Duration(minutes: 10 * i));
      final asleep =
          end.isAfter(evening.add(const Duration(hours: 1))) &&
              !end.isAfter(evening.add(const Duration(hours: 8, minutes: 30)))
          ? 600
          : 0;
      stream.addAll(_window(end.toUtc(), asleep));
    }
    store.capture(_event(session, 0, 'start', 'context'));
    var seq = 1;
    for (var o = 0; o < stream.length; o += 240) {
      final part = stream.sublist(o, math.min(stream.length, o + 240));
      store.capture(
        _event(
          session,
          seq,
          'frame',
          'context',
          bytes: [0x02, seq & 0xff, seq >> 8, 0, ...part],
        ),
      );
      seq++;
    }
    store.capture(_event(session, seq, 'end', 'context'));
  }

  void record(String session, DateTime start, double a, double b) {
    store.capture(_event(session, 0, 'start', 'raw'));
    var seq = 1;
    for (final f in _recording(start, a, b)) {
      store.capture(_event(session, seq++, 'frame', 'raw', bytes: f));
    }
    store.capture(_event(session, seq, 'end', 'raw'));
  }

  test(
    'without new data from the bracelet nothing is computed again',
    () async {
      final day = DateTime(2026, 12, 2);
      night(day);
      for (final h in [1, 2, 3]) {
        record('n$h', DateTime(2026, 12, 2, h), 950, 1050);
      }
      final now = DateTime(2026, 12, 2, 18);
      expect(await importHiloPrv(store, db, now: now), 1);
      // Taken away to see: an unchanged archive is not read again.
      await db.deleteHrvNightSource(day, hiloSleepSource);
      expect(await importHiloPrv(store, db, now: now), 0);
      expect(await db.getHrvNightsBySource(10000), isEmpty);
      // New data from the bracelet: the open nights are worked out again.
      record('n4', DateTime(2026, 12, 2, 4), 950, 1050);
      expect(await importHiloPrv(store, db, now: now), 1);
    },
  );

  test('a saved night is final 12 hours after it ended', () async {
    final day = DateTime(2026, 12, 2);
    night(day);
    for (final h in [1, 2, 3]) {
      record('n$h', DateTime(2026, 12, 2, h), 950, 1050);
    }
    expect(await importHiloPrv(store, db, now: DateTime(2026, 12, 2, 9)), 1);
    // New data comes in that evening: the night is not worked out again.
    record('evening', DateTime(2026, 12, 2, 21), 900, 1100);
    expect(await importHiloPrv(store, db, now: DateTime(2026, 12, 2, 22)), 0);
  });

  test('the night pulse variability is the bracelet\'s own night HRV, '
      'beside the watch\'s and never merged into it', () async {
    final day = DateTime(2026, 12, 2);
    night(day);
    // Three recordings while asleep: 950 and 1050 ms in turn, RMSSD 100.
    for (final h in [1, 2, 3]) {
      record('n$h', DateTime(2026, 12, 2, h), 950, 1050);
    }
    // In the afternoon, awake: not part of the night.
    record('day', DateTime(2026, 12, 2, 15), 900, 1100);
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(day),
        hrvLastNight: const Value(40),
        source: const Value('garmin_api'),
      ),
    );

    final now = DateTime(2026, 12, 2, 18);
    expect(await importHiloPrv(store, db, now: now), 1);
    final nights = await db.getHrvNightsBySource(10000);
    final hilo = nights.singleWhere((n) => n.source == hiloSleepSource);
    expect(hilo.date, day);
    expect(hilo.rmssd, closeTo(100, 8));
    expect(hilo.coverage, 1);
    expect(nights.singleWhere((n) => n.source == 'garmin_api').rmssd, 40);
    // The night's HRV stays the watch's.
    expect((await db.getHrvForDate(day))!.hrvLastNight, 40);

    // Days later the night is not computed again.
    expect(await importHiloPrv(store, db, now: DateTime(2026, 12, 6)), 0);
  });

  test('without a watch the bracelet\'s night is the night\'s HRV, until '
      'a source ranked above it brings one', () async {
    final day = DateTime(2026, 12, 2);
    night(day);
    for (final h in [1, 2, 3]) {
      record('n$h', DateTime(2026, 12, 2, h), 950, 1050);
    }
    expect(await importHiloPrv(store, db, now: DateTime(2026, 12, 2, 18)), 1);
    final merged = (await db.getHrvForDate(day))!;
    expect(merged.hrvLastNight, closeTo(100, 8));
    expect(merged.source, hiloSleepSource);
    // Its coverage stays with its own night.
    final own = (await db.getHrvNightsBySource(10000)).single;
    expect(own.coverage, 1);

    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(day),
        hrvLastNight: const Value(40),
        source: const Value('garmin_api'),
      ),
    );
    expect((await db.getHrvForDate(day))!.hrvLastNight, 40);
    // Computed again the same day, it does not take the night back.
    await importHiloPrv(store, db, now: DateTime(2026, 12, 2, 19));
    expect((await db.getHrvForDate(day))!.hrvLastNight, 40);
  });

  test('a night is computed once the bracelet saw you awake, not an hour '
      'later', () async {
    final day = DateTime(2026, 12, 2);
    // Up to 06:30, all asleep: the night may go on.
    night(day, windows: 51);
    for (final h in [1, 2, 3]) {
      record('n$h', DateTime(2026, 12, 2, h), 950, 1050);
    }
    final morning = DateTime(2026, 12, 2, 6, 45);
    expect(await importHiloPrv(store, db, now: morning), 0);
    // The windows after 06:30 show you awake: it is over.
    night(day, session: 'ctx2');
    expect(await importHiloPrv(store, db, now: morning), 1);
  });

  test('the bracelet\'s transfer alone brings the night in', () async {
    final day = DateTime.now();
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        hiloArchiveProvider.overrideWith((_) => store),
        savedEcgSleepSummaryBackfillProvider.overrideWith((_) async {}),
        hiloPrvQuietProvider.overrideWithValue(
          const Duration(milliseconds: 50),
        ),
      ],
    );
    addTearDown(container.dispose);
    final seen = <List<HrvNightSource>>[];
    container.listen(
      hrvNightsBySourceProvider,
      (_, next) => seen.add(next.valueOrNull ?? const []),
      fireImmediately: true,
    );
    // Nothing yet, then the morning's transfer, no sync.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(seen.any((s) => s.isNotEmpty), isFalse);
    night(DateTime(day.year, day.month, day.day - 1));
    for (final h in [1, 2]) {
      record('n$h', DateTime(day.year, day.month, day.day - 1, h), 950, 1050);
    }
    for (var i = 0; i < 300 && !seen.any((s) => s.isNotEmpty); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(seen.lastWhere((s) => s.isNotEmpty).single.source, hiloSleepSource);
  });

  test('the HRV view alone computes the bracelet\'s nights', () async {
    final day = DateTime.now();
    night(DateTime(day.year, day.month, day.day - 1));
    for (final h in [1, 2]) {
      record('n$h', DateTime(day.year, day.month, day.day - 1, h), 950, 1050);
    }
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        hiloArchiveProvider.overrideWith((_) => store),
        savedEcgSleepSummaryBackfillProvider.overrideWith((_) async {}),
      ],
    );
    addTearDown(container.dispose);
    final seen = <List<HrvNightSource>>[];
    container.listen(
      hrvNightsBySourceProvider,
      (_, next) => seen.add(next.valueOrNull ?? const []),
      fireImmediately: true,
    );
    for (var i = 0; i < 300 && !seen.any((s) => s.isNotEmpty); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(seen.lastWhere((s) => s.isNotEmpty).single.source, hiloSleepSource);
  });

  test('every bracelet sync brings its own night in, without the cloud '
      'or a watch', () async {
    final day = DateTime(2026, 12, 2);
    night(day);
    for (final h in [1, 2, 3]) {
      record('n$h', DateTime(2026, 12, 2, h), 950, 1050);
    }
    // Only the watch's empty day: it ran no night.
    await db.upsertSleep(
      SleepRecordsCompanion(
        date: Value(day),
        totalSleepSeconds: const Value(0),
        deepSleepSeconds: const Value(0),
        remSleepSeconds: const Value(0),
        lightSleepSeconds: const Value(0),
        awakeSleepSeconds: const Value(0),
        source: const Value('garmin_api'),
      ),
    );
    final states = StreamController<HiloSyncState>.broadcast();
    addTearDown(states.close);
    final done = Completer<bool>();
    final sub = importAfterHiloSync(states.stream, () async {
      done.complete(
        await importHiloNights(store, db, now: DateTime(2026, 12, 2, 9)),
      );
    });
    addTearDown(sub.cancel);

    states.add(const HiloSyncState(status: HiloSyncStatus.syncing));
    states.add(const HiloSyncState(status: HiloSyncStatus.done));
    expect(await done.future, isTrue);
    final sleep = (await db.getSleepForDate(day))!;
    expect(sleep.totalSleepSeconds, 7.5 * 3600);
    expect((await db.getHrvForDate(day))!.hrvLastNight, closeTo(100, 8));
  });
}
