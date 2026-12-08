import 'dart:convert';
import 'dart:isolate';

import 'package:fjelia_core/services/hilo/harmonic_phase.dart';
import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia_core/services/hilo/pulse_rate_variability.dart';
import 'package:fjelia_core/services/hilo/pulse_shape.dart';
import 'package:fjelia_core/utils/log.dart';

import 'hilo_archive_store.dart';

/// The offline blood pressure of every recording in the research archive
/// that has clean beats, by fjelia_core's per-person model; empty until the
/// archive holds enough readings of the bracelet and at least one of the
/// cuff. For research: shown beside the bracelet's values, never stored as
/// readings.
class OfflineBp {
  const OfflineBp(
    this.estimates, {
    this.estimatesV3 = const [],
    this.checksV3 = const [],
    this.teacherPairs = 0,
    this.cuffPairs = 0,
    this.pulseMismatches = 0,
    this.calibration,
    this.candidate,
    this.changeTests = const [],
  });
  static const none = OfflineBp([]);

  /// By model version 1 (night and the pulse shape's times) and 3 (the time
  /// of day, heart rate, pulse rate variability and harmonic phases), every
  /// recording of the archive's. Version 3 is the one shown.
  final List<OfflineBpEstimate> estimates, estimatesV3;

  /// Each research cuff reading against version 3's estimate from what came
  /// before it alone ([offlineBpChecks]).
  final List<OfflineBpCheck> checksV3;
  final int teacherPairs, cuffPairs;

  /// Cuff pairs left out because the pod and the cuff counted different
  /// pulses ([offlineBpPulseAgrees]).
  final int pulseMismatches;

  /// Where calibrating stands; null without cuff or teacher pairs.
  final OfflineBpCalibrationStatus? calibration;

  /// The calibration that could be made now from the cuff rounds since the
  /// last one ([offlineBpCalibrate]); null with too few.
  final OfflineBpCalibration? candidate;

  /// The change tests with both readings in the archive, oldest first.
  final List<OfflineBpChangeTest> changeTests;
}

/// A recording as read from the archive, before its pulse is measured.
typedef _Raw = ({
  String id,
  String session,
  DateTime start,
  bool night,
  List<int> samples,
  int rate,
});

/// Reads the archive and fits the model. The pulse shapes and the fit run
/// in a background isolate. A recording after a calibration of
/// [calibrations] takes its frozen model's estimate as version 3's; one
/// before the first, version 3 fitted on everything. The readings of the
/// change tests at [changeMarks] are compared on their own and take no part
/// in anything else.
Future<OfflineBp> offlineBpOf(
  HiloArchiveStore store, {
  List<OfflineBpCalibration> calibrations = const [],
  List<OfflineBpChangeMark> changeMarks = const [],
  DateTime? now,
}) async {
  final at = now ?? DateTime.now();
  final decoded = await store.decodeRecordings();
  final db = store.db;
  final raws = <_Raw>[];
  final latest = DateTime.now().add(const Duration(days: 1));
  for (final row in await db.rows(
    'SELECT id, session_id FROM recordings ORDER BY measured_at',
  )) {
    final id = row['id'] as String;
    final r = HiloRecording.parse(await store.recordingBytes(id));
    // A header whose time is not plausible is no recording to estimate.
    if (r == null || r.start.year < 2020 || r.start.isAfter(latest)) continue;
    raws.add((
      id: id,
      session: row['session_id'] as String,
      start: r.start,
      // Header byte 4: 0 calibration, 1 night, 2 day.
      night: r.header.length > 4 && r.header[4] == 1,
      samples: r.samples,
      rate: r.sampleRateHz,
    ));
  }
  final readings = [
    for (final x in await db.rows(
      '''SELECT measured_at, systolic, diastolic FROM results
      WHERE measured_at IS NOT NULL AND systolic IS NOT NULL
      AND diastolic IS NOT NULL''',
    ))
      (
        at: DateTime.parse(x['measured_at'] as String),
        systolic: x['systolic'] as int,
        diastolic: x['diastolic'] as int,
      ),
  ];
  // A cuff reading belongs to its capture session: both recordings of a
  // calibration round were taken with it.
  final cuffs = [
    for (final x in await db.rows(
      '''SELECT r.session_id, c.systolic, c.diastolic, c.heart_rate,
      c.metadata_json
      FROM recordings r JOIN calibrations c ON c.id = r.calibration_id''',
    ))
      (
        session: x['session_id'] as String,
        systolic: x['systolic'] as int,
        diastolic: x['diastolic'] as int,
        heartRate: x['heart_rate'] as int?,
        calibration:
            (jsonDecode(x['metadata_json'] as String) as Map)['source'] !=
            'research-cuff',
      ),
  ];
  log(
    '[OfflineBp] ${raws.length} recordings ($decoded new), newest '
    '${raws.isEmpty ? null : raws.last.start.toLocal()}',
  );
  if (raws.isEmpty || cuffs.isEmpty) return OfflineBp.none;
  return Isolate.run(
    () => _fit(raws, readings, cuffs, calibrations, changeMarks, at),
  );
}

OfflineBp _fit(
  List<_Raw> raws,
  List<({DateTime at, int systolic, int diastolic})> readings,
  List<
    ({
      String session,
      int systolic,
      int diastolic,
      int? heartRate,
      bool calibration,
    })
  >
  cuffs,
  List<OfflineBpCalibration> frozen,
  List<OfflineBpChangeMark> changeMarks,
  DateTime now,
) {
  final recordings = [
    for (final r in raws)
      BpRecording(
        id: r.id,
        start: r.start,
        night: r.night,
        shape: pulseShapeOf(r.samples, r.rate),
        prv: pulseRateOf(r.samples, r.rate)?.rmssd,
        harmonics: harmonicPhasesOf(r.samples, r.rate),
      ),
  ];
  final session = {for (final r in raws) r.id: r.session};
  final cuffOf = {for (final c in cuffs) c.session: c};
  final measured = [
    for (final r in recordings)
      if (cuffOf[session[r.id]] case final c?)
        (
          r,
          BpValue(
            c.systolic.toDouble(),
            c.diastolic.toDouble(),
            heartRate: c.heartRate?.toDouble(),
          ),
        ),
  ];
  // A change test's raised reading would lift a calibration's level.
  final cuff = [
    for (final p in measured)
      if (!offlineBpInChangeTest(p, changeMarks)) p,
  ];
  final calibrations = [
    for (final r in recordings)
      if (cuffOf[session[r.id]]?.calibration ?? false) r.start,
  ];
  final teacher = offlineBpTeacherPairs(recordings, [
    for (final x in readings)
      BpReading(x.at, BpValue(x.systolic.toDouble(), x.diastolic.toDouble())),
  ], calibrations: calibrations);
  final model = OfflineBpModel.fit(teacher: teacher, cuff: cuff);
  if (model == null) return OfflineBp.none;
  final v3 = OfflineBpModel.fit(
    teacher: teacher,
    cuff: cuff,
    version: OfflineBpVersion.v3,
  );
  // Calibration rounds set the bracelet's level, so they test nothing.
  final research = {
    for (final r in recordings)
      if (cuffOf[session[r.id]] case final c? when !c.calibration) r.id,
  };
  List<OfflineBpEstimate> of(OfflineBpModel? m) => [
    if (m != null)
      for (final r in recordings)
        if (m.estimate(r) case final v?) OfflineBpEstimate(r, v),
  ];
  final status = OfflineBpCalibrationStatus.of(
    calibrations: frozen,
    cuff: cuff,
    now: now,
  );
  return OfflineBp(
    of(model),
    estimatesV3: [
      for (final r in recordings)
        if ((offlineBpCalibrationAt(frozen, r.start)?.model ?? v3)?.estimate(r)
            case final e?)
          OfflineBpEstimate(r, e),
    ],
    calibration: status,
    changeTests: offlineBpChangeTests(
      cuff: measured,
      marks: changeMarks,
      estimate: (r) =>
          (offlineBpCalibrationAt(frozen, r.start)?.model ?? v3)?.estimate(r),
    ),
    candidate: offlineBpCalibrate(
      teacher: teacher,
      cuff: cuff,
      at: now,
      since: status.current?.at,
    ),
    checksV3: offlineBpChecks(
      teacher: teacher,
      cuff: cuff,
      isTest: (r) => research.contains(r.id),
    ),
    teacherPairs: model.teacherPairs,
    cuffPairs: model.cuffPairs,
    pulseMismatches: cuff.where((p) => !offlineBpPulseAgrees(p)).length,
  );
}
