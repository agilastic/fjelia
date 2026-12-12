import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/ownoop_bp_service.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:flutter_test/flutter_test.dart';

/// The strap's research blood pressure is drawn only when it varies and cuff
/// readings taken after the model was frozen check it.
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());
  final t0 = DateTime(2026, 12, 11, 8);

  List<OfflineBpEstimate> series(List<double> systolic) => [
    for (final (i, s) in systolic.indexed)
      OfflineBpEstimate(
        BpRecording(
          id: '$i',
          start: t0.add(Duration(minutes: 30 * i)),
          night: false,
          shape: null,
        ),
        BpValue(s, 75),
      ),
  ];

  Future<void> cuffAt(List<int> minutes, {String type = 'CUFF'}) =>
      db.insertBpMeasurements([
        for (final m in minutes)
          BpMeasurementsCompanion.insert(
            measuredAt: t0.add(Duration(minutes: m)),
            systolic: 125 + m % 7,
            diastolic: 78,
            heartRate: 60,
            measurementType: Value(type),
          ),
      ]);

  test('the flat series of 10 to 12 Dec is not drawn', () async {
    await cuffAt([5, 95, 180]);
    final flat = series([130, 129, 130, 131, 130, 129, 130, 130]);
    expect(await drawableOwnoopBp(db, flat), isEmpty);
  });

  test('a varying series is drawn once three cuff readings check it', () async {
    final varying = series([118, 124, 131, 137, 129, 121, 126, 134]);
    expect(await drawableOwnoopBp(db, varying), isEmpty);
    // Bracelet readings are no check: only a cuff.
    await cuffAt([5, 95, 180], type: 'POD');
    expect(await drawableOwnoopBp(db, varying), isEmpty);
    await cuffAt([4, 94, 181]);
    expect(await drawableOwnoopBp(db, varying), hasLength(8));
  });
}
