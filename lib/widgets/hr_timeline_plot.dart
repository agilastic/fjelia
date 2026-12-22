import '../theme/fjelia_style.dart';
import '../l10n/l10n_ext.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../theme/readable_text.dart';
import 'package:intl/intl.dart' show DateFormat;

import 'package:fjelia_core/models/heart_rate_summary.dart';
import 'app_widgets.dart';

/// The heart rate card's pair (style.md): pink for the day's highs and the
/// average, violet for workouts and the resting rate.
const hrPink = Color(0xFFFF4D8D);
const hrViolet = Color(0xFF9D7BFF);

class HrTimelinePlot extends StatelessWidget {
  const HrTimelinePlot({
    super.key,
    required this.points,
    required this.date,
    this.secondary = const [],
    this.activities = const [],
    this.compact = false,
    this.days = 1,
    this.height,
    this.average,
  });
  final List<ChartPoint> points, secondary;
  final List<ActivityTimelineSpan> activities;
  final DateTime date;
  final bool compact;
  final int days;
  final double? height, average;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: height ?? (compact ? 110 : 235),
    child: points.isEmpty && secondary.isEmpty
        ? Center(
            child: Text(
              context.l10n.noMeasurementsInThisPeriod,
              style: TextStyle(color: muted),
            ),
          )
        // Its own layer: scrolling moves the drawn graph, not drawn again.
        : LayoutBuilder(
            builder: (context, c) => RepaintBoundary(
              child: CustomPaint(
                size: Size(c.maxWidth, height ?? (compact ? 110 : 235)),
                painter: _HrPainter(
                  points,
                  secondary,
                  activities,
                  date,
                  days,
                  compact,
                  average,
                ),
              ),
            ),
          ),
  );
}

/// One stretch of [bucketHr]: the mean of its values, at their mean time,
/// with the lowest and highest.
class HrBucket {
  const HrBucket(this.at, this.mean, this.low, this.high);
  final DateTime at;
  final double mean, low, high;
}

/// [points] by time in buckets [px] wide ([xOf] gives a point's x): what
/// the graph draws. The mean is the line, low and high a faint band, so a
/// day of per-second values reads as a curve and not as a zigzag of every
/// beat (17 Dec 2026).
List<HrBucket> bucketHr(
  List<ChartPoint> points,
  double Function(ChartPoint) xOf, {
  double px = 3,
}) {
  final sum = <int, double>{}, time = <int, double>{};
  final count = <int, int>{};
  final low = <int, double>{}, high = <int, double>{};
  for (final p in points) {
    final k = (xOf(p) / px).floor();
    sum[k] = (sum[k] ?? 0) + p.value;
    time[k] = (time[k] ?? 0) + p.at.millisecondsSinceEpoch;
    count[k] = (count[k] ?? 0) + 1;
    final l = low[k], h = high[k];
    if (l == null || p.value < l) low[k] = p.value;
    if (h == null || p.value > h) high[k] = p.value;
  }
  return [
    for (final k in sum.keys.toList()..sort())
      HrBucket(
        DateTime.fromMillisecondsSinceEpoch((time[k]! / count[k]!).round()),
        sum[k]! / count[k]!,
        low[k]!,
        high[k]!,
      ),
  ];
}

/// The buckets of a point list, kept while the list and the width stay the
/// same: the painter runs on every frame of a sheet's drag, the buckets
/// are worked out once.
final _buckets = Expando<({double width, List<HrBucket> buckets})>();

class _HrPainter extends CustomPainter {
  _HrPainter(
    this.points,
    this.secondary,
    this.activities,
    this.date,
    this.days,
    this.compact,
    this.average,
  );
  final List<ChartPoint> points, secondary;
  final List<ActivityTimelineSpan> activities;
  final DateTime date;
  final int days;
  final bool compact;
  final double? average;
  @override
  void paint(Canvas canvas, Size size) {
    var least = double.infinity, most = -double.infinity;
    for (final list in [points, secondary]) {
      for (final p in list) {
        if (p.value < least) least = p.value;
        if (p.value > most) most = p.value;
      }
    }
    final lo = math.max(0, (least - 3).floor()).toDouble();
    final hi = math.max(lo + 8, (most + 3).ceil()).toDouble();
    final plot = compact
        ? Rect.fromLTRB(0, 4, size.width, size.height - 4)
        : Rect.fromLTRB(32, 16, size.width - 6, size.height - 30);
    final start = DateTime(date.year, date.month, date.day - days + 1);
    double fraction(DateTime t) {
      final d = t.toLocal();
      if (days == 1) return (d.hour * 60 + d.minute + d.second / 60) / 1440;
      return DateTime.utc(d.year, d.month, d.day)
              .difference(DateTime.utc(start.year, start.month, start.day))
              .inDays /
          (days - 1);
    }

    double x(DateTime t) => plot.left + fraction(t).clamp(0, 1) * plot.width;
    double y(double v) => plot.bottom - (v - lo) / (hi - lo) * plot.height;
    void text(String value, Offset at, Color color, {double font = 9}) {
      final p = TextPainter(
        // Chart labels read as the rest of the text (theme/readable_text.dart).
        textScaler: const ReadableTextScaler(TextScaler.noScaling),
        text: TextSpan(
          text: value,
          style: TextStyle(fontFamily: 'Roboto', fontSize: font, color: color),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      p.paint(canvas, at);
    }

    if (!compact) {
      for (var i = 0; i <= 4; i++) {
        final yy = plot.top + plot.height * i / 4;
        canvas.drawLine(
          Offset(plot.left, yy),
          Offset(plot.right, yy),
          Paint()..color = fjInk.withValues(alpha: .1),
        );
        text('${(hi - (hi - lo) * i / 4).round()}', Offset(0, yy - 5), muted);
      }
      if (days == 1) {
        for (var i = 0; i <= 6; i++) {
          final xx = plot.left + plot.width * i / 6;
          canvas.drawLine(
            Offset(xx, plot.top),
            Offset(xx, plot.bottom),
            Paint()..color = fjInk.withValues(alpha: .08),
          );
        }
        text('00:00', Offset(plot.left - 8, plot.bottom + 12), muted);
        text('12:00', Offset(plot.center.dx - 14, plot.bottom + 12), muted);
        text('24:00', Offset(plot.right - 27, plot.bottom + 12), muted);
        for (final a in activities) {
          final left = x(a.startDate),
              right = x(a.startDate.add(Duration(seconds: a.durationSeconds)));
          if (right <= left) continue;
          canvas.drawRect(
            Rect.fromLTRB(left, plot.top, right, plot.bottom),
            Paint()..color = fjAccent(hrViolet).withValues(alpha: .12),
          );
          canvas.drawLine(
            Offset(left, plot.top),
            Offset(right, plot.top),
            Paint()
              ..color = fjAccent(hrViolet)
              ..strokeWidth = 3,
          );
        }
      } else {
        text(
          DateFormat.Md().format(start),
          Offset(plot.left - 6, plot.bottom + 12),
          muted,
        );
        text(
          DateFormat.Md().format(date),
          Offset(plot.right - 20, plot.bottom + 12),
          muted,
        );
      }
    }
    if (days == 1 && average != null) {
      final avg = average!;
      final yy = y(avg);
      for (double xx = plot.left; xx < plot.right; xx += 10) {
        canvas.drawLine(
          Offset(xx, yy),
          Offset(math.min(xx + 6, plot.right), yy),
          Paint()
            ..color = fjInk30
            ..strokeWidth = 1,
        );
      }
      if (!compact) {
        text('ø${avg.round()}', Offset(plot.right - 25, yy - 13), muted);
      }
    }
    void series(List<ChartPoint> raw, Color color, bool intensity) {
      if (raw.isEmpty) return;
      final kept = _buckets[raw];
      final buckets = kept != null && kept.width == size.width
          ? kept.buckets
          : bucketHr(raw, (p) => x(p.at), px: days == 1 ? 3 : 0.0001);
      _buckets[raw] = (width: size.width, buckets: buckets);
      Color colorOf(double v) => !intensity
          ? color
          : v >= 140
          ? fjAccent(hrPink)
          : v >= 100
          ? fjAccent(const Color(0xFFFFB13D))
          : mint;
      // Not worn for a while: a gap, not a line across it.
      bool apart(HrBucket a, HrBucket b) =>
          days == 1 && b.at.difference(a.at) > const Duration(minutes: 20);
      if (days == 1 && !compact) {
        final band = Paint()..color = color.withValues(alpha: .16);
        var start = 0;
        for (var i = 1; i <= buckets.length; i++) {
          if (i < buckets.length && !apart(buckets[i - 1], buckets[i])) {
            continue;
          }
          if (i - start > 1) {
            final path = Path()
              ..moveTo(x(buckets[start].at), y(buckets[start].high));
            for (var j = start + 1; j < i; j++) {
              path.lineTo(x(buckets[j].at), y(buckets[j].high));
            }
            for (var j = i - 1; j >= start; j--) {
              path.lineTo(x(buckets[j].at), y(buckets[j].low));
            }
            canvas.drawPath(path..close(), band);
          }
          start = i;
        }
      }
      // The line in as few paths as it has colours.
      final paths = <Color, Path>{};
      for (var i = 1; i < buckets.length; i++) {
        final a = buckets[i - 1], b = buckets[i];
        if (apart(a, b)) continue;
        (paths[colorOf(b.mean)] ??= Path())
          ..moveTo(x(a.at), y(a.mean))
          ..lineTo(x(b.at), y(b.mean));
      }
      for (final MapEntry(key: c, value: path) in paths.entries) {
        canvas.drawPath(
          path,
          Paint()
            ..color = c
            ..style = PaintingStyle.stroke
            ..strokeWidth = compact ? 1.8 : 2
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
      if (days > 1 || buckets.length == 1) {
        final dot = Paint()..color = color;
        for (final b in buckets) {
          canvas.drawCircle(Offset(x(b.at), y(b.mean)), 2.8, dot);
        }
      }
    }

    series(points, days == 1 ? mint : fjAccent(hrViolet), days == 1);
    series(secondary, fjAccent(hrPink), false);
  }

  @override
  bool shouldRepaint(covariant _HrPainter old) =>
      old.points != points ||
      old.secondary != secondary ||
      old.activities != activities ||
      old.date != date ||
      old.days != days ||
      old.compact != compact ||
      old.average != average;
}
