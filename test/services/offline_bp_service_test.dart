import 'dart:math' as math;
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:flutter_test/flutter_test.dart';

import 'hilo_archive_decode_test.dart' show wallClock;

/// A synthetic 30 s recording at [bpm] in the band's framing (no real
/// data): beats with a fast rise and an exponential fall, upside down as
/// light is. [mode] is header byte 4 (1 night, 2 day).
List<Uint8List> _frames(DateTime start, double bpm, {int mode = 2}) {
  final payload = BytesBuilder()
    ..add(
      (ByteData(4)..setUint32(0, start.millisecondsSinceEpoch ~/ 1000)).buffer
          .asUint8List(),
    )
    ..add([0, 12, 0, 100, mode, 12]);
  final period = 60 / bpm;
  for (var i = 0; i < 3000; i++) {
    final d = (i / 100) % period - .15;
    final beat = d < 0
        ? math.exp(-math.pow(d / .06, 2))
        : math.exp(-d / .3) + .1 * math.exp(-math.pow((d - .3) / .05, 2));
    final v = -(10000 * beat).round() & 0xffffff;
    payload.add([v >> 16, v >> 8 & 0xff, v & 0xff]);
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
  int sequence,
  String kind, {
  List<int>? bytes,
}) => {
  'sessionId': session,
  'sequence': sequence,
  'receivedAt': '2026-12-01T10:00:00.000Z',
  'elapsedUs': sequence * 1000,
  'kind': kind,
  'transfer': 'raw',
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
  setUp(
    () =>
        store = HiloArchiveStore(HiloArchiveDatabase(NativeDatabase.memory())),
  );
  tearDown(() => store.close());

  void record(String session, DateTime start, double bpm) {
    store.capture(_event(session, 0, 'start'));
    var seq = 1;
    for (final f in _frames(start, bpm)) {
      store.capture(_event(session, seq++, 'frame', bytes: f));
    }
    store.capture(_event(session, seq, 'end'));
  }

  // The bracelet's reading rises 1 mmHg per beat per minute (synthetic).
  int teacher(double bpm) => (100 + bpm).round();

  test('offline estimates from the archive: weights from the bracelet, '
      'the level from the cuff', () async {
    final day = DateTime.utc(2026, 12, 2, 8);
    final results = <Map<String, dynamic>>[];
    for (var i = 0; i < 10; i++) {
      final bpm = 55.0 + 2 * i;
      final start = day.add(Duration(hours: i));
      record('s$i', start, bpm);
      results.add({
        'dateTime': wallClock(start.add(const Duration(seconds: 15))),
        'sys': teacher(bpm),
        'dia': teacher(bpm) - 50,
        'hr': bpm.round(),
        'measurementType': 'POD',
      });
    }
    await store.saveResults(
      'owner-A',
      results,
      fetchedAt: '2026-12-02T20:00:00Z',
    );
    // Not enough yet: no cuff reading.
    expect((await offlineBpOf(store)).estimates, isEmpty);

    // A research measurement: the cuff reads 6 higher than the bracelet.
    final cuffAt = day.add(const Duration(hours: 12));
    record('cuff', cuffAt, 60);
    await store.decodeRecordings();
    await store.saveCalibration({
      'id': 'cal-1',
      'ownerKey': 'owner-A',
      'measuredAt': cuffAt.toIso8601String(),
      'systolic': teacher(60) + 6,
      'diastolic': teacher(60) - 44,
      'heartRate': 60,
      'device': 'cuff',
      'metadata': {'source': 'research-cuff'},
    });
    await store.db.customStatement(
      "UPDATE recordings SET calibration_id = 'cal-1' WHERE session_id = 'cuff'",
    );

    // The archive's own cuff readings, for the chart.
    final kept = await store.cuffReadings();
    expect(kept.single.systolic, teacher(60) + 6);

    // A recording whose header time is not plausible is left out.
    record('bogus', DateTime.utc(2056, 3, 26), 60);

    var bp = await offlineBpOf(store);
    expect(bp.teacherPairs, 10);
    expect(bp.cuffPairs, 1);
    expect(bp.estimates, hasLength(11));
    // Versions 2 and 3 are fitted from the same pairs, each recording
    // estimated.
    expect(bp.estimatesV2, hasLength(11));
    expect(bp.estimatesV3, hasLength(11));
    expect(bp.estimatesV3.map((e) => e.recording.start.year).toSet(), {2026});
    // One research reading, nothing before it: nothing to check yet.
    expect(bp.checksV3, isEmpty);
    final byStart = {for (final e in bp.estimates) e.recording.start: e.value};
    // The cuff's own recording comes out at the cuff's reading.
    expect(byStart[cuffAt]!.systolic, closeTo(teacher(60) + 6, .5));
    // A faster pulse reads higher, as the bracelet taught.
    expect(
      byStart[day.add(const Duration(hours: 9))]!.systolic,
      greaterThan(byStart[day]!.systolic + 5),
    );

    // A second research reading hours later is checked against the
    // estimate from the first alone.
    final later = day.add(const Duration(hours: 15));
    record('cuff-2', later, 70);
    await store.decodeRecordings();
    await store.saveCalibration({
      'id': 'cal-2',
      'ownerKey': 'owner-A',
      'measuredAt': later.toIso8601String(),
      'systolic': teacher(70) + 6,
      'diastolic': teacher(70) - 44,
      'heartRate': 70,
      'device': 'cuff',
      'metadata': {'source': 'research-cuff'},
    });
    await store.db.customStatement(
      "UPDATE recordings SET calibration_id = 'cal-2' "
      "WHERE session_id = 'cuff-2'",
    );
    bp = await offlineBpOf(store);
    final check = bp.checksV3.single;
    expect(check.at, later);
    expect(check.cuff.systolic, teacher(70) + 6);
    expect(check.baseline.systolic, teacher(60) + 6);
    // The faster pulse, as the bracelet taught: above the first reading.
    expect(check.estimate.systolic, greaterThan(teacher(60) + 6));
    expect(check.cuff.heartRate, 70);
    expect(bp.pulseMismatches, 0);

    // A third, whose cuff counted 95 against the pod's 65: one of them
    // misread, so it neither sets the level nor is checked.
    final third = day.add(const Duration(hours: 18));
    record('cuff-3', third, 65);
    await store.decodeRecordings();
    await store.saveCalibration({
      'id': 'cal-3',
      'ownerKey': 'owner-A',
      'measuredAt': third.toIso8601String(),
      'systolic': teacher(65) + 40,
      'diastolic': teacher(65) - 10,
      'heartRate': 95,
      'device': 'cuff',
      'metadata': {'source': 'research-cuff'},
    });
    await store.db.customStatement(
      "UPDATE recordings SET calibration_id = 'cal-3' "
      "WHERE session_id = 'cuff-3'",
    );
    final before = bp;
    bp = await offlineBpOf(store);
    expect(bp.pulseMismatches, 1);
    expect(bp.cuffPairs, before.cuffPairs);
    expect(bp.checksV3.single.at, later);
    expect(
      bp.estimatesV3.first.value.systolic,
      closeTo(before.estimatesV3.first.value.systolic, 1e-9),
    );
  });
}
