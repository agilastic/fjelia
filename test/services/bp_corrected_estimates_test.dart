import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:flutter_test/flutter_test.dart';

/// Synthetic (no real data): 45 nights, night stress 10 or 30 by turns; a
/// cuff reading each morning of the last 30 days, and the bracelet's
/// estimate ten minutes before it, off by [effect] mmHg per unit of stress
/// above its usual.
Future<(AppDatabase, List<OfflineBpEstimate>)> _setUp(double effect) async {
  final db = AppDatabase(NativeDatabase.memory());
  final first = DateTime(2026, 11, 1);
  final random = math.Random(7);
  final estimates = <OfflineBpEstimate>[];
  for (var d = 0; d < 45; d++) {
    final day = DateTime(first.year, first.month, first.day + d);
    final stress = d.isEven ? 30.0 : 10.0;
    await db
        .into(db.hrvRecords)
        .insert(
          HrvRecordsCompanion.insert(
            date: day,
            hrvLastNight: const Value(40),
            stressLevel: Value(stress),
          ),
        );
    if (d < 15) continue;
    final cuffAt = day.add(const Duration(hours: 9));
    await db
        .into(db.bpMeasurements)
        .insert(
          BpMeasurementsCompanion.insert(
            measuredAt: cuffAt,
            systolic: 130,
            diastolic: 80,
            heartRate: 60,
            measurementType: const Value('CUFF'),
          ),
        );
    // The estimate misses what the stress adds: low on a stressed night.
    final miss = effect * (stress - 20) + random.nextDouble() * 2 - 1;
    estimates.add(
      OfflineBpEstimate(
        BpRecording(
          id: 'r$d',
          start: cuffAt.subtract(const Duration(minutes: 10)),
          night: false,
          shape: null,
        ),
        BpValue(130 - miss, 80 - miss / 2),
      ),
    );
  }
  return (db, estimates);
}

void main() {
  test('a circumstance proven day by day corrects what is stored', () async {
    final (db, estimates) = await _setUp(0.6);
    addTearDown(db.close);
    final corrected = await bpCorrectedEstimates(
      db,
      estimates,
      now: DateTime(2026, 12, 16, 12),
    );
    // A stressed night's estimate was about 6 low: now about at the cuff.
    for (final (i, e) in corrected.indexed) {
      expect(
        e.value.systolic,
        closeTo(130, 2.5),
        reason: estimates[i].recording.id,
      );
    }
    final before = estimates.map((e) => (e.value.systolic - 130).abs());
    expect(before.reduce(math.max), greaterThan(5));
  });

  test(
    'without a proven circumstance the estimates stay as they are',
    () async {
      final (db, estimates) = await _setUp(0);
      addTearDown(db.close);
      final kept = await bpCorrectedEstimates(
        db,
        estimates,
        now: DateTime(2026, 12, 16, 12),
      );
      for (final (i, e) in kept.indexed) {
        expect(e.value.systolic, estimates[i].value.systolic);
      }
    },
  );
}
