import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:fjelia_core/models/chart_point.dart';
import 'package:fjelia_core/models/heart_rate_summary.dart';
import 'package:flutter/material.dart';

import '../theme/fjelia_style.dart' show fjAccent;
import 'hr_timeline_plot.dart' show hrPink, hrViolet;

/// The day's heart rate at a glance, for the Status card: quarter-hour means
/// joined into one smooth line under a soft glow, the day's activities as a
/// faint band and the peak as a dot. The full plot with its axes and every
/// reading is one tap away; this one has no gaps, axes or average line
/// (23 Dec 2026: the compact plot read as broken dashes).
class HrDaySparkline extends StatelessWidget {
  const HrDaySparkline({
    super.key,
    required this.points,
    required this.date,
    this.activities = const [],
    this.height = 44,
  });

  final List<ChartPoint> points;
  final DateTime date;
  final List<ActivityTimelineSpan> activities;
  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _SparklinePainter(
          line: hrSparklineLine(points, date),
          date: date,
          activities: activities,
          high: fjAccent(hrPink),
          low: fjAccent(hrViolet),
        ),
      ),
    ),
  );
}

/// The slot of a quarter hour.
const _slot = Duration(minutes: 15);

/// [points] as the line drawn: the mean of each quarter hour of [date]'s day
/// that has readings, lightly smoothed with its neighbours, as (fraction of
/// the day, bpm). Quarter hours without readings are bridged.
List<(double, double)> hrSparklineLine(List<ChartPoint> points, DateTime date) {
  final start = DateTime(date.year, date.month, date.day);
  const slots = 96;
  final sums = List<double>.filled(slots, 0),
      counts = List<int>.filled(slots, 0);
  for (final p in points) {
    final minutes = p.at.toLocal().difference(start).inMinutes;
    if (minutes < 0 || minutes >= 24 * 60 || !p.value.isFinite) continue;
    final i = minutes ~/ _slot.inMinutes;
    sums[i] += p.value;
    counts[i]++;
  }
  final means = [
    for (var i = 0; i < slots; i++)
      if (counts[i] > 0) (i, sums[i] / counts[i]),
  ];
  return [
    for (var k = 0; k < means.length; k++)
      (
        (means[k].$1 + .5) / slots,
        // 1-2-1 over the neighbours that have readings: calmer, the shape
        // stays.
        (means[math.max(0, k - 1)].$2 +
                2 * means[k].$2 +
                means[math.min(means.length - 1, k + 1)].$2) /
            4,
      ),
  ];
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({
    required this.line,
    required this.date,
    required this.activities,
    required this.high,
    required this.low,
  });

  final List<(double, double)> line;
  final DateTime date;
  final List<ActivityTimelineSpan> activities;
  final Color high, low;

  @override
  void paint(Canvas canvas, Size size) {
    if (line.isEmpty || size.width <= 0) return;
    final dayStart = DateTime(date.year, date.month, date.day);
    const dayMinutes = 24 * 60.0;
    // Activities: a faint band behind the line.
    final band = Paint()..color = low.withValues(alpha: .14);
    for (final a in activities) {
      final from = a.startDate.toLocal().difference(dayStart).inMinutes;
      final to = from + a.durationSeconds / 60;
      final l = (from / dayMinutes).clamp(0.0, 1.0) * size.width;
      final r = (to / dayMinutes).clamp(0.0, 1.0) * size.width;
      if (r - l < 1) continue;
      canvas.drawRRect(
        RRect.fromLTRBR(
          l,
          0,
          math.max(r, l + 3),
          size.height,
          const Radius.circular(3),
        ),
        band,
      );
    }
    var lo = line.first.$2, hi = line.first.$2;
    for (final (_, v) in line) {
      lo = math.min(lo, v);
      hi = math.max(hi, v);
    }
    // Some room above for the peak's dot, and a floor for a calm day.
    final span = math.max(hi - lo, 12.0);
    final top = 4.0, bottom = size.height - 2;
    Offset at((double, double) p) =>
        Offset(p.$1 * size.width, bottom - (p.$2 - lo) / span * (bottom - top));
    final pts = [for (final p in line) at(p)];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    // Catmull-Rom through the points: a smooth line, no corners.
    for (var i = 0; i < pts.length - 1; i++) {
      final p0 = pts[math.max(0, i - 1)], p1 = pts[i], p2 = pts[i + 1];
      final p3 = pts[math.min(pts.length - 1, i + 2)];
      path.cubicTo(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
        p2.dx,
        p2.dy,
      );
    }
    final shader = ui.Gradient.linear(Offset(0, top), Offset(0, bottom), [
      high,
      low,
    ]);
    // The glow under the line.
    final fill = Path.from(path)
      ..lineTo(pts.last.dx, size.height)
      ..lineTo(pts.first.dx, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = ui.Gradient.linear(Offset(0, top), Offset(0, size.height), [
          high.withValues(alpha: .38),
          low.withValues(alpha: 0),
        ]),
    );
    canvas.drawPath(
      path,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    // The peak: a dot with a soft halo.
    var peak = pts.first;
    for (final p in pts) {
      if (p.dy < peak.dy) peak = p;
    }
    canvas
      ..drawCircle(peak, 5, Paint()..color = high.withValues(alpha: .25))
      ..drawCircle(peak, 2.4, Paint()..color = high);
  }

  @override
  bool shouldRepaint(_SparklinePainter old) =>
      old.line != line ||
      old.activities != activities ||
      old.high != high ||
      old.low != low;
}
