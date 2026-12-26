import 'dart:convert';
import 'dart:isolate';

import 'package:fjelia_core/services/hilo/bp_features.dart';
import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_views/fjelia_views.dart'
    show
        bpCorrection,
        bpCorrectionMinDays,
        bpCorrectionMinGain,
        bpCovariateSearch,
        loadBpDayCovariates,
        loadBpErrorSamples;

import '../db/database.dart';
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
  List<OtherCuffReading> otherCuffs = const [],
  DateTime? now,
}) async {
  final at = now ?? DateTime.now();
  final decoded = await store.decodeRecordings();
  final db = store.db;
  final latest = DateTime.now().add(const Duration(days: 1));
  // Each recording's pulse is measured once and kept (bp_features.dart);
  // only new ones, or ones measured by an older version, are measured now.
  final recordings = <BpRecording>[];
  final sessionOf = <String, String>{};
  final toMeasure = <_Raw>[];
  final notRecordings = <String>[];
  for (final row in await db.rows(
    '''SELECT r.id, r.session_id, f.version, f.start, f.night,
    f.features_json FROM recordings r
    LEFT JOIN recording_features f ON f.recording_id = r.id
    ORDER BY r.measured_at''',
  )) {
    final id = row['id'] as String;
    final session = row['session_id'] as String;
    if (row['version'] == bpFeatureVersion) {
      final json = row['features_json'] as String?;
      if (json == null) continue;
      final start = DateTime.parse(row['start'] as String);
      if (start.isAfter(latest)) continue;
      sessionOf[id] = session;
      recordings.add(
        bpRecordingFromJson(
          id: id,
          start: start,
          night: row['night'] == 1,
          features: jsonDecode(json) as Map<String, Object?>,
        ),
      );
      continue;
    }
    final r = HiloRecording.parse(await store.recordingBytes(id));
    // A header whose time is not plausible is no recording to estimate.
    if (r == null || r.start.year < 2020) {
      notRecordings.add(id);
      continue;
    }
    if (r.start.isAfter(latest)) continue;
    sessionOf[id] = session;
    toMeasure.add((
      id: id,
      session: session,
      start: r.start,
      // Header byte 4: 0 calibration, 1 night, 2 day.
      night: r.header.length > 4 && r.header[4] == 1,
      samples: r.samples,
      rate: r.sampleRateHz,
    ));
  }
  final measured = toMeasure.isEmpty
      ? const <BpRecording>[]
      : await Isolate.run(
          () => [
            for (final r in toMeasure)
              bpRecordingOf(
                id: r.id,
                start: r.start,
                night: r.night,
                samples: r.samples,
                rateHz: r.rate,
              ),
          ],
        );
  try {
    await store.saveRecordingFeatures(measured, notRecordings: notRecordings);
  } catch (e) {
    // Kept next time then; the estimate goes on with what it measured.
    log('[OfflineBp] keeping pulse features failed: ${e.runtimeType}');
  }
  recordings
    ..addAll(measured)
    ..sort((a, b) => a.start.compareTo(b.start));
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
  final cuffs = <_Cuff>[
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
    '[OfflineBp] ${recordings.length} recordings ($decoded new, '
    '${measured.length} measured), newest '
    '${recordings.isEmpty ? null : recordings.last.start.toLocal()}',
  );
  // Readings of other cuffs: a research pair with the recording taken with
  // them, as a Hilo cuff round is (sets a calibration's level, checks one).
  final timed = {
    for (final e in pairOtherCuffs(
      [
        for (final r in recordings)
          (id: r.id, session: sessionOf[r.id]!, start: r.start),
      ],
      {for (final c in cuffs) c.session},
      otherCuffs,
    ).entries)
      e.key: (
        session: sessionOf[e.key]!,
        systolic: e.value.systolic,
        diastolic: e.value.diastolic,
        heartRate: e.value.heartRate,
        calibration: false,
      ),
  };
  if (recordings.isEmpty || (cuffs.isEmpty && timed.isEmpty)) {
    return OfflineBp.none;
  }
  return Isolate.run(
    () => _fit(
      recordings,
      sessionOf,
      readings,
      cuffs,
      timed,
      calibrations,
      changeMarks,
      at,
    ),
  );
}

/// A cuff reading from outside the bracelet's archive: an Omron, a standard
/// Bluetooth monitor, a reading typed in, or the Hilo cuff measured alone.
typedef OtherCuffReading = ({
  DateTime at,
  int systolic,
  int diastolic,
  int? heartRate,
});

/// How far a reading may be from a pod recording's start to be its pair.
const otherCuffPairWindow = Duration(minutes: 3);

/// Pairs [other] cuff readings with the pod [recordings] they were taken
/// with: each reading with the nearest recording within
/// [otherCuffPairWindow] whose session has no cuff of its own
/// ([sessionsWithCuff]), each recording once. Keyed by recording id.
Map<String, OtherCuffReading> pairOtherCuffs(
  List<({String id, String session, DateTime start})> recordings,
  Set<String> sessionsWithCuff,
  List<OtherCuffReading> other,
) {
  final free = [
    for (final r in recordings)
      if (!sessionsWithCuff.contains(r.session)) r,
  ];
  final out = <String, OtherCuffReading>{};
  for (final c in other) {
    ({String id, String session, DateTime start})? best;
    for (final r in free) {
      if (out.containsKey(r.id)) continue;
      final d = r.start.difference(c.at).abs();
      if (d > otherCuffPairWindow) continue;
      if (best == null || d < best.start.difference(c.at).abs()) best = r;
    }
    if (best != null) out[best.id] = c;
  }
  return out;
}

/// A cuff reading with the session of the recording it pairs with.
typedef _Cuff = ({
  String session,
  int systolic,
  int diastolic,
  int? heartRate,
  bool calibration,
});

OfflineBp _fit(
  List<BpRecording> recordings,
  Map<String, String> session,
  List<({DateTime at, int systolic, int diastolic})> readings,
  List<_Cuff> cuffs,
  Map<String, _Cuff> timed,
  List<OfflineBpCalibration> frozen,
  List<OfflineBpChangeMark> changeMarks,
  DateTime now,
) {
  final bySession = {for (final c in cuffs) c.session: c};
  // A recording's cuff: its session's, or the one taken with it by time.
  _Cuff? cuffOfRecording(String id) => timed[id] ?? bySession[session[id]];
  final measured = [
    for (final r in recordings)
      if (cuffOfRecording(r.id) case final c?)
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
      if (cuffOfRecording(r.id)?.calibration ?? false) r.start,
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
      if (cuffOfRecording(r.id) case final c? when !c.calibration) r.id,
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

/// The cuff readings of the last [days] days the bracelet's archive does not
/// keep with their session: Omron, a standard Bluetooth monitor, a reading
/// typed in, and the Hilo cuff measured by itself from this phone.
Future<List<OtherCuffReading>> otherCuffReadings(
  AppDatabase db,
  DateTime now, {
  int days = 60,
}) async => [
  for (final r in await db.getBpInRange(
    now.subtract(Duration(days: days)),
    now.add(const Duration(minutes: 1)),
  ))
    if (const {'OMRON', 'BLE_STANDARD', 'MANUAL'}.contains(r.measurementType) ||
        (r.measurementType == 'CUFF' && r.source == 'hilo_ble'))
      (
        at: r.measuredAt,
        systolic: r.systolic,
        diastolic: r.diastolic,
        heartRate: r.heartRate > 0 ? r.heartRate : null,
      ),
];

/// [estimates] as they are to be stored: corrected by the circumstance of
/// their day (fjelia_core's bpCorrection) once one has proven, day by day,
/// that it brings the bracelet's estimates closer to the cuff; as they are
/// otherwise. The search holds the cuff against these estimates as worked
/// out (never the stored, corrected ones), so a correction never learns
/// from itself. Logs where the search stands.
Future<List<OfflineBpEstimate>> bpCorrectedEstimates(
  AppDatabase db,
  List<OfflineBpEstimate> estimates, {
  List<({DateTime at, int systolic, int diastolic})> archiveCuffs = const [],
  DateTime? now,
}) async {
  if (estimates.isEmpty) return estimates;
  final at = now ?? DateTime.now();
  final samples = await loadBpErrorSamples(
    db,
    extraCuffs: archiveCuffs,
    estimates: [
      for (final e in estimates) (at: e.recording.start, value: e.value),
    ],
    now: at,
  );
  // The search tries every circumstance on every day left out: off the
  // UI's isolate, as the fits.
  final (:search, :correction) = await Isolate.run(
    () => (
      search: bpCovariateSearch(samples).take(3).toList(),
      correction: bpCorrection(samples),
    ),
  );
  for (final r in search) {
    log(
      '[BpCorrection] ${r.covariate}: ${r.before.systolic.toStringAsFixed(1)}'
      ' → ${r.after.systolic.toStringAsFixed(1)} mmHg over ${r.days} days '
      '(r ${r.correlation.toStringAsFixed(2)})',
    );
  }
  if (correction == null) {
    final days = {
      for (final s in samples)
        DateTime(s.at.toLocal().year, s.at.toLocal().month, s.at.toLocal().day),
    }.length;
    log(
      days < bpCorrectionMinDays
          ? '[BpCorrection] none yet: cuff beside an estimate on $days days, '
                '$bpCorrectionMinDays needed'
          : '[BpCorrection] none proven: no circumstance brought the estimates '
                '${bpCorrectionMinGain.toStringAsFixed(1)} mmHg closer over '
                '$days days',
    );
    return estimates;
  }
  final first = estimates
      .map((e) => e.recording.start)
      .reduce((a, b) => a.isBefore(b) ? a : b);
  final days = await loadBpDayCovariates(db, from: first, to: at);
  log(
    '[BpCorrection] by ${correction.covariate}: '
    '${correction.result.gain.toStringAsFixed(1)} mmHg closer over '
    '${correction.result.days} days',
  );
  return [
    for (final e in estimates)
      OfflineBpEstimate(
        e.recording,
        correction.apply(
          e.value,
          days[DateTime(
            e.recording.start.toLocal().year,
            e.recording.start.toLocal().month,
            e.recording.start.toLocal().day,
          )]?[correction.covariate],
        ),
      ),
  ];
}
