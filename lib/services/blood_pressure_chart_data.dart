import 'dart:math' as math;

import '../db/database.dart';
import 'offline_bp_readings.dart';

enum BpPeriod { day, week, month }

/// What the blood-pressure device could and could not do during an hour.
enum BpBucketMark {
  none,

  /// A workout took place; readings are sparse or off during training.
  training,

  /// No readings although the hour has passed: the pod was not worn.
  notWorn,

  /// The pod recorded, but no pulse could be read from its recordings
  /// (worn loosely, moving, cold hands): worn, yet no reading.
  noPulse,
}

class BpAxisRange {
  const BpAxisRange(this.minimum, this.maximum);
  final double minimum, maximum;

  /// As close around [values] as reads well: a little room above and below,
  /// on steps of 5 mmHg, so the readings fill the chart.
  factory BpAxisRange.fromValues(Iterable<num> values) {
    final finite = values
        .where((v) => v.isFinite)
        .map((v) => v.toDouble())
        .toList();
    if (finite.isEmpty) return const BpAxisRange(40, 160);
    final low = finite.reduce((a, b) => a < b ? a : b).toDouble();
    final high = finite.reduce((a, b) => a > b ? a : b).toDouble();
    final padding = math.max(2.0, (high - low) * .04);
    return BpAxisRange(
      math.max(0, ((low - padding) / 5).floor() * 5).toDouble(),
      ((high + padding) / 5).ceil() * 5.0,
    );
  }
}

class BpVariationBucket {
  BpVariationBucket(this.date, this.readings);
  final DateTime date;
  final List<BpMeasurement> readings;
  BpBucketMark mark = BpBucketMark.none;
  double average(bool systolic) =>
      readings.fold<double>(
        0,
        (sum, r) => sum + (systolic ? r.systolic : r.diastolic),
      ) /
      readings.length;
  int minimum(bool systolic) =>
      readings.map((r) => systolic ? r.systolic : r.diastolic).reduce(math.min);
  int maximum(bool systolic) =>
      readings.map((r) => systolic ? r.systolic : r.diastolic).reduce(math.max);
}

List<BpVariationBucket> bpVariationBuckets(
  List<BpMeasurement> readings,
  DateTime start,
  DateTime end,
  BpPeriod period,
) {
  final count = period == BpPeriod.day
      ? 24
      : DateTime.utc(
          end.year,
          end.month,
          end.day,
        ).difference(DateTime.utc(start.year, start.month, start.day)).inDays;
  final buckets = [
    for (var i = 0; i < count; i++)
      BpVariationBucket(
        period == BpPeriod.day
            ? DateTime(start.year, start.month, start.day, i)
            : DateTime(start.year, start.month, start.day + i),
        [],
      ),
  ];
  for (final r in readings) {
    if (r.systolic <= r.diastolic) continue;
    final local = r.measuredAt.toLocal();
    if (local.isBefore(start) || !local.isBefore(end)) continue;
    final index = period == BpPeriod.day
        ? local.hour
        : DateTime.utc(
            local.year,
            local.month,
            local.day,
          ).difference(DateTime.utc(start.year, start.month, start.day)).inDays;
    if (index >= 0 && index < buckets.length) buckets[index].readings.add(r);
  }
  return buckets;
}

/// A blood-pressure value drawn as its own series: an offline estimate or a
/// cuff reading.
typedef BpPoint = ({DateTime at, double systolic, double diastolic});

/// Readings taken with a cuff (a bracelet's own cuff, a monitor, or typed
/// in from one): drawn apart from the bracelet's readings.
const bpCuffTypes = {'CUFF', 'OMRON', 'BLE_STANDARD', 'MANUAL'};

/// [rows] split into the main series, the reference and the cuff readings.
/// With offline estimates among them, those are the main series and the
/// bracelet's own readings (Hilo's) its reference; without, the bracelet's
/// readings are the main series.
({List<BpMeasurement> bracelet, List<BpPoint> reference, List<BpPoint> cuff})
splitBpCuff(List<BpMeasurement> rows) {
  BpPoint point(BpMeasurement r) => (
    at: r.measuredAt,
    systolic: r.systolic.toDouble(),
    diastolic: r.diastolic.toDouble(),
  );
  // The Btwop strap's stored estimates are their own series.
  final readings = [
    for (final r in rows)
      if (!bpCuffTypes.contains(r.measurementType) &&
          !bpDerivedSeriesTypes.contains(r.measurementType))
        r,
  ];
  final offline = readings.any((r) => r.measurementType == bpOfflineType);
  return (
    bracelet: [
      for (final r in readings)
        if (!offline || r.measurementType == bpOfflineType) r,
    ],
    reference: [
      for (final r in readings)
        if (offline && r.measurementType != bpOfflineType) point(r),
    ],
    cuff: [
      for (final r in rows)
        if (bpCuffTypes.contains(r.measurementType)) point(r),
    ],
  );
}

/// The points in each of [buckets] (hours of a day, or days), by local time.
List<List<BpPoint>> bpPointBuckets(
  List<BpVariationBucket> buckets,
  BpPeriod period,
  List<BpPoint> points,
) {
  final out = [for (final _ in buckets) <BpPoint>[]];
  if (buckets.isEmpty) return out;
  final first = buckets.first.date;
  for (final p in points) {
    final local = p.at.toLocal();
    final days = DateTime.utc(
      local.year,
      local.month,
      local.day,
    ).difference(DateTime.utc(first.year, first.month, first.day)).inDays;
    final index = period == BpPeriod.day ? (days == 0 ? local.hour : -1) : days;
    if (index >= 0 && index < buckets.length) out[index].add(p);
  }
  return out;
}

/// Marks the hours of a day chart: workouts as training, and hours that have
/// passed without any reading as not worn, or as without a pulse when the
/// pod [recorded] in them (21 Dec 2026: a day of loose wearing read as not
/// worn). A day without any reading or recording is left unmarked, because
/// then nothing can be said about the pod.
void markBpDayBuckets(
  List<BpVariationBucket> buckets,
  List<({DateTime start, Duration duration})> trainings,
  DateTime now, {
  List<BpPoint> reference = const [],
  List<DateTime> recorded = const [],
}) {
  // A reference reading (Hilo's beside offline ones) shows the pod was worn.
  bool referenced(DateTime from, DateTime to) => reference.any((p) {
    final t = p.at.toLocal();
    return !t.isBefore(from) && t.isBefore(to);
  });
  bool recordedIn(DateTime from, DateTime to) => recorded.any((at) {
    final t = at.toLocal();
    return !t.isBefore(from) && t.isBefore(to);
  });
  if (buckets.every((b) => b.readings.isEmpty) &&
      reference.isEmpty &&
      recorded.isEmpty) {
    return;
  }
  for (final bucket in buckets) {
    final from = bucket.date;
    final to = from.add(const Duration(hours: 1));
    final training = trainings.any(
      (t) => t.start.isBefore(to) && t.start.add(t.duration).isAfter(from),
    );
    if (training) {
      bucket.mark = BpBucketMark.training;
    } else if (bucket.readings.isEmpty &&
        !referenced(from, to) &&
        !to.isAfter(now)) {
      bucket.mark = recordedIn(from, to)
          ? BpBucketMark.noPulse
          : BpBucketMark.notWorn;
    }
  }
}
