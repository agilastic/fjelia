import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/offline_bp_readings.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:flutter_test/flutter_test.dart';

OfflineBpEstimate estimate(DateTime start, double sys, double dia) =>
    OfflineBpEstimate(
      BpRecording(id: '$start', start: start, night: false, shape: null),
      BpValue(sys, dia),
    );

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  final calibrated = DateTime.utc(2026, 12, 6, 18);
  DateTime at(int hours) => calibrated.add(Duration(hours: hours));

  test('only calibrated estimates become offline readings, each once; later '
      'only recent ones, so thinned ones do not come back', () async {
    final first = [
      estimate(at(-2), 130, 80),
      estimate(at(1), 121.4, 74.6),
      estimate(at(2), 125, 77),
    ];
    final now = calibrated.add(const Duration(days: 3));
    // Without a calibration nothing is stored.
    expect(
      await storeOfflineBpReadings(db, first, calibratedFrom: null, now: now),
      0,
    );
    expect(
      await storeOfflineBpReadings(
        db,
        first,
        calibratedFrom: calibrated,
        now: now,
      ),
      2,
    );
    final rows = await db.getBpInRange(at(-3), at(100));
    expect(rows.map((r) => r.measurementType).toSet(), {bpOfflineType});
    // Worked out from the bracelet's pulse wave, and named so.
    expect(rows.map((r) => (r.source, r.kind)).toSet(), {
      ('hilo_ble', 'derived'),
    });
    expect(rows.map((r) => (r.systolic, r.diastolic)), [(121, 75), (125, 77)]);

    // Retention thinned the first; it stays out. A new one, and one earlier
    // than the latest stored but still recent, come in; stored ones once.
    await (db.delete(
      db.bpMeasurements,
    )..where((t) => t.measuredAt.equals(at(1)))).go();
    final recent = now.subtract(const Duration(hours: 5));
    expect(
      await storeOfflineBpReadings(
        db,
        [
          ...first,
          estimate(recent, 128, 79),
          estimate(recent.subtract(const Duration(hours: 1)), 126, 78),
        ],
        calibratedFrom: calibrated,
        now: now,
      ),
      2,
    );
    expect(
      await storeOfflineBpReadings(
        db,
        [estimate(recent, 128, 79)],
        calibratedFrom: calibrated,
        now: now,
      ),
      0,
    );
    expect(await db.getBpInRange(at(-3), at(100)), hasLength(3));
  });

  test('a Hilo reading of the same values in the same minute does not keep '
      'the offline one out', () async {
    await db.insertBpMeasurements([
      BpMeasurementsCompanion.insert(
        measuredAt: at(1),
        systolic: 141,
        diastolic: 83,
        heartRate: 60,
      ),
    ]);
    expect(
      await storeOfflineBpReadings(
        db,
        [estimate(at(1), 141.2, 82.9)],
        calibratedFrom: calibrated,
        now: at(2),
      ),
      1,
    );
    final rows = await db.getBpInRange(at(0), at(2));
    expect(rows.map((r) => r.measurementType).toList()..sort(), [
      'OFFLINE',
      'POD',
    ]);
  });

  test('the Ownoop strap\'s estimates are stored as its own, derived, beside '
      'a Hilo estimate of the same minute, each once', () async {
    await storeOfflineBpReadings(db, [
      estimate(at(1), 124, 76),
    ], calibratedFrom: calibrated);
    final ownoop = [estimate(at(1), 128, 79), estimate(at(2), 126, 78)];
    Future<int> store() => storeOfflineBpReadings(
      db,
      ownoop,
      calibratedFrom: DateTime.utc(2000),
      type: bpOwnoopType,
      source: 'ownoop',
    );
    expect(await store(), 2);
    expect(await store(), 0, reason: 'each window once');
    final rows = await db.getBpInRange(at(0), at(3));
    expect(
      rows.map((r) => (r.measurementType, r.source, r.kind, r.systolic)),
      unorderedEquals([
        (bpOfflineType, 'hilo_ble', 'derived', 124),
        (bpOwnoopType, 'ownoop', 'derived', 128),
        (bpOwnoopType, 'ownoop', 'derived', 126),
      ]),
    );
  });
}
