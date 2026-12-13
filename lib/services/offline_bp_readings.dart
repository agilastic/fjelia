import 'package:drift/drift.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';

import '../db/database.dart';
import 'vitals_retention.dart' show vitalsRawDays;

/// The measurement type of a reading the offline model estimated from the
/// pod's pulse wave: stored beside the bracelet's and the cuff's readings,
/// and where it exists, the main series of the blood pressure view.
const bpOfflineType = 'OFFLINE';

/// The measurement type of the Ownoop strap's estimate from its pulse wave
/// (`ownoop`, derived): stored like the offline one, its own series.
const bpOwnoopType = 'OWNOOP';

/// The estimates of a model that are not the bracelet's offline ones: the
/// Ownoop strap's ([bpOwnoopType]), never part of Hilo's main series.
const bpDerivedSeriesTypes = {bpOwnoopType};

/// Stores the offline estimates made by a frozen calibration (from
/// [calibratedFrom], the first calibration's time, on) as readings. A frozen
/// calibration's estimate does not change when the model is fitted again;
/// one before it does, and is only drawn, never stored. The first time every
/// calibrated estimate is stored; later only those of the days retention
/// keeps as recorded ([vitalsRawDays]), so the readings it thinned out do not
/// come back. An offline reading already stored is not stored again; a bracelet
/// reading of the same values in the same minute does not count as it. Returns how many
/// were added. [type] and [source]: the Hilo pod's offline estimate by
/// default, or the Ownoop strap's ([bpOwnoopType], `ownoop`).
Future<int> storeOfflineBpReadings(
  AppDatabase db,
  List<OfflineBpEstimate> estimates, {
  required DateTime? calibratedFrom,
  DateTime? now,
  String type = bpOfflineType,
  String source = 'hilo_ble',
}) async {
  if (calibratedFrom == null) return 0;
  final today = now ?? DateTime.now();
  final kept = DateTime(today.year, today.month, today.day - vitalsRawDays + 1);
  final candidates = [
    for (final e in estimates)
      if (!e.recording.start.isBefore(calibratedFrom) &&
          e.value.systolic.round() > e.value.diastolic.round())
        e,
  ];
  if (candidates.isEmpty) return 0;
  // Only offline readings count as stored: a bracelet reading with the same
  // values in the same minute is another reading, not this one.
  int minute(DateTime t) => t.millisecondsSinceEpoch ~/ 60000;
  final stored = {
    for (final r in await (db.select(
      db.bpMeasurements,
    )..where((t) => t.measurementType.equals(type))).get())
      minute(r.measuredAt),
  };
  final first = stored.isEmpty;
  final fresh = [
    for (final e in candidates)
      if ((first || !e.recording.start.isBefore(kept)) &&
          stored.add(minute(e.recording.start)))
        BpMeasurementsCompanion.insert(
          measuredAt: e.recording.start,
          systolic: e.value.systolic.round(),
          diastolic: e.value.diastolic.round(),
          heartRate: e.recording.shape?.heartRate.round() ?? 0,
          measurementType: Value(type),
          // Worked out from the device's pulse wave.
          source: Value(source),
          kind: const Value('derived'),
        ),
  ];
  if (fresh.isEmpty) return 0;
  await db.batch((b) => b.insertAll(db.bpMeasurements, fresh));
  return fresh.length;
}
