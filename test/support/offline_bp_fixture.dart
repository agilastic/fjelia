import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia_core/services/hilo/pulse_shape.dart';

/// Synthetic data only: blood pressure rises 0.5 mmHg per beat per minute.
final offlineBpFixtureStart = DateTime.utc(2026, 12, 1);

BpRecording offlineBpRecording(String id, DateTime at, double hr) =>
    BpRecording(
      id: id,
      start: at,
      night: false,
      shape: PulseShape(
        heartRate: hr,
        upSlope: 8,
        peakTime: .15,
        width50: .3,
        width75: .2,
        beats: 25,
        clarity: .9,
      ),
    );

double _hr(int i) => 55 + (i * 7) % 25;

/// The bracelet's own readings, 10 mmHg below the cuff.
final offlineBpTeacher = [
  for (var i = 0; i < 60; i++)
    (
      offlineBpRecording(
        't$i',
        offlineBpFixtureStart.add(Duration(minutes: 40 * i)),
        _hr(i),
      ),
      BpValue(110 + .5 * (_hr(i) - 60), 70 + .3 * (_hr(i) - 60)),
    ),
];

/// A round of two cuff readings a minute apart at [at], [offset] above the
/// usual.
List<(BpRecording, BpValue)> offlineBpRound(
  DateTime at,
  double hr, {
  double offset = 0,
}) => [
  for (final m in [0, 1])
    (
      offlineBpRecording(
        'c${at.millisecondsSinceEpoch}-$m',
        at.add(Duration(minutes: m)),
        hr,
      ),
      BpValue(120 + .5 * (hr - 60) + offset, 80 + .3 * (hr - 60) + offset),
    ),
];

/// Three rounds on the third day, and the calibration made from them.
final offlineBpFixtureRounds = [
  for (final h in [8, 13, 19])
    ...offlineBpRound(
      offlineBpFixtureStart.add(Duration(days: 2, hours: h)),
      _hr(h),
    ),
];

OfflineBpCalibration offlineBpFixtureCalibration() => offlineBpCalibrate(
  teacher: offlineBpTeacher,
  cuff: offlineBpFixtureRounds,
  at: offlineBpFixtureStart.add(const Duration(days: 3)),
)!;
