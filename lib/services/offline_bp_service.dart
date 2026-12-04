import 'dart:convert';
import 'dart:isolate';

import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/pulse_shape.dart';

import 'hilo_archive_store.dart';

/// The offline blood pressure of every recording in the research archive
/// that has clean beats, by fjelia_core's per-person model; empty until the
/// archive holds enough readings of the bracelet and at least one of the
/// cuff. For research: shown beside the bracelet's values, never stored as
/// readings.
class OfflineBp {
  const OfflineBp(
    this.estimates, {
    this.estimatesV2 = const [],
    this.teacherPairs = 0,
    this.cuffPairs = 0,
  });
  static const none = OfflineBp([]);

  /// By model version 1 (night only) and version 2 (night and time of day).
  final List<OfflineBpEstimate> estimates, estimatesV2;
  final int teacherPairs, cuffPairs;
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
/// in a background isolate.
Future<OfflineBp> offlineBpOf(HiloArchiveStore store) async {
  await store.decodeRecordings();
  final db = store.db;
  final raws = <_Raw>[];
  for (final row in await db.rows(
    'SELECT id, session_id FROM recordings ORDER BY measured_at',
  )) {
    final id = row['id'] as String;
    final r = HiloRecording.parse(await store.recordingBytes(id));
    if (r == null) continue;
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
      '''SELECT r.session_id, c.systolic, c.diastolic, c.metadata_json
      FROM recordings r JOIN calibrations c ON c.id = r.calibration_id''',
    ))
      (
        session: x['session_id'] as String,
        systolic: x['systolic'] as int,
        diastolic: x['diastolic'] as int,
        calibration:
            (jsonDecode(x['metadata_json'] as String) as Map)['source'] !=
            'research-cuff',
      ),
  ];
  if (raws.isEmpty || cuffs.isEmpty) return OfflineBp.none;
  return Isolate.run(() => _fit(raws, readings, cuffs));
}

OfflineBp _fit(
  List<_Raw> raws,
  List<({DateTime at, int systolic, int diastolic})> readings,
  List<({String session, int systolic, int diastolic, bool calibration})> cuffs,
) {
  final recordings = [
    for (final r in raws)
      BpRecording(
        id: r.id,
        start: r.start,
        night: r.night,
        shape: pulseShapeOf(r.samples, r.rate),
      ),
  ];
  final session = {for (final r in raws) r.id: r.session};
  final cuffOf = {for (final c in cuffs) c.session: c};
  final cuff = [
    for (final r in recordings)
      if (cuffOf[session[r.id]] case final c?)
        (r, BpValue(c.systolic.toDouble(), c.diastolic.toDouble())),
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
  final v2 = OfflineBpModel.fit(
    teacher: teacher,
    cuff: cuff,
    version: OfflineBpVersion.v2,
  );
  List<OfflineBpEstimate> of(OfflineBpModel? m) => [
    if (m != null)
      for (final r in recordings)
        if (m.estimate(r) case final v?) OfflineBpEstimate(r, v),
  ];
  return OfflineBp(
    of(model),
    estimatesV2: of(v2),
    teacherPairs: model.teacherPairs,
    cuffPairs: model.cuffPairs,
  );
}
