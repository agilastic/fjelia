import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/btwop_bp_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// What the strap's blood pressure learns from: the bracelet's readings
/// teach, every cuff sets the level, each round once.
void main() {
  test(
    'the bracelet teaches; any cuff, and the archive\'s rounds, once',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final t = DateTime(2026, 12, 12, 8);
      BpMeasurementsCompanion r(int m, String type, int sys) =>
          BpMeasurementsCompanion.insert(
            measuredAt: t.add(Duration(minutes: m)),
            systolic: sys,
            diastolic: 80,
            heartRate: 60,
            measurementType: Value(type),
          );
      await db.insertBpMeasurements([
        r(0, 'OFFLINE', 121),
        r(10, 'POD', 122),
        r(20, 'CUFF', 130),
        r(30, 'OMRON', 131),
        r(40, 'MANUAL', 132),
        r(50, 'BLE_STANDARD', 133),
        r(60, 'REPORT', 140),
      ]);
      final refs = await btwopBpReferences(
        db,
        since: t.subtract(const Duration(days: 1)),
        now: t.add(const Duration(hours: 2)),
        archiveCuffs: [
          // The CUFF reading's round, kept by the archive too: counted once.
          (
            at: t.add(const Duration(minutes: 21)),
            systolic: 130,
            diastolic: 80,
          ),
          (
            at: t.add(const Duration(minutes: 70)),
            systolic: 135,
            diastolic: 85,
          ),
        ],
      );
      expect(refs.teacher.map((x) => x.value.systolic), [121, 122]);
      expect(refs.cuff.map((x) => x.value.systolic), [130, 131, 132, 133, 135]);
      // A monitor's own stamp is the end of its measurement: held against
      // the strap from before the cuff inflated. The others stay as they are.
      expect(refs.cuff.map((x) => x.at.difference(t).inSeconds), [
        20 * 60,
        30 * 60 - 75,
        40 * 60,
        50 * 60 - 75,
        70 * 60,
      ]);
    },
  );
}
