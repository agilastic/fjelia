import '../../theme/fjelia_style.dart';
import '../../l10n/l10n_ext.dart';
import '../../services/blood_pressure_chart_data.dart';
export '../../services/blood_pressure_chart_data.dart'
    show BpBucketMark, BpPoint, BpPeriod, BpVariationBucket, bpVariationBuckets;

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../widgets/app_widgets.dart';

/// Offline estimates from the pulse wave: violet, apart from the readings.
const bpOfflineColor = Color(0xFFA77BF3);

/// Offline estimates of model version 2 (with the time of day): pink.
const bpOfflineV2Color = Color(0xFFF26DB8);

/// Offline estimates of model version 3 (time of day, heart rate, pulse
/// rate variability, harmonic phases): lime.
const bpOfflineV3Color = Color(0xFFC6FF4D);

/// Cuff readings: blue squares, apart from the bracelet's readings.
const bpCuffColor = Color(0xFF4FA8FF);

class BpVariationChart extends StatefulWidget {
  const BpVariationChart({
    super.key,
    required this.buckets,
    required this.period,
    this.offline = const [],
    this.offlineV2 = const [],
    this.offlineV3 = const [],
    this.cuff = const [],
    this.fullscreen = false,
  });
  final List<BpVariationBucket> buckets;
  final BpPeriod period;

  /// Offline estimates of model versions 1, 2 and 3, each its own series.
  final List<BpPoint> offline, offlineV2, offlineV3;

  /// Cuff readings, drawn as their own series, each one.
  final List<BpPoint> cuff;
  final bool fullscreen;
  @override
  State<BpVariationChart> createState() => _BpVariationChartState();
}

class _BpVariationChartState extends State<BpVariationChart> {
  int? selected;
  late var _offline = bpPointBuckets(
    widget.buckets,
    widget.period,
    widget.offline,
  );
  late var _offlineV2 = bpPointBuckets(
    widget.buckets,
    widget.period,
    widget.offlineV2,
  );
  late var _offlineV3 = bpPointBuckets(
    widget.buckets,
    widget.period,
    widget.offlineV3,
  );
  late var _cuff = bpPointBuckets(widget.buckets, widget.period, widget.cuff);

  @override
  void didUpdateWidget(covariant BpVariationChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.buckets != widget.buckets) selected = null;
    if (oldWidget.buckets != widget.buckets ||
        oldWidget.offline != widget.offline ||
        oldWidget.offlineV2 != widget.offlineV2 ||
        oldWidget.offlineV3 != widget.offlineV3 ||
        oldWidget.cuff != widget.cuff) {
      _offline = bpPointBuckets(widget.buckets, widget.period, widget.offline);
      _offlineV2 = bpPointBuckets(
        widget.buckets,
        widget.period,
        widget.offlineV2,
      );
      _offlineV3 = bpPointBuckets(
        widget.buckets,
        widget.period,
        widget.offlineV3,
      );
      _cuff = bpPointBuckets(widget.buckets, widget.period, widget.cuff);
    }
  }

  void inspect(Offset position, Size size) {
    final x = position.dx, width = size.width;
    final i = ((x - 34) / (width - 42) * widget.buckets.length).floor().clamp(
      0,
      widget.buckets.length - 1,
    );
    final bucket = widget.buckets[i];
    final range = BpAxisRange.fromValues(
      _chartValues(widget.buckets, [
        ..._offline,
        ..._offlineV2,
        ..._offlineV3,
        ..._cuff,
      ]),
    );
    final lo = range.minimum;
    final hi = range.maximum;
    double y(double v) =>
        size.height - 28 - (v - lo) / (hi - lo) * (size.height - 36);
    final hit =
        (bucket.readings.isNotEmpty &&
            [true, false].any(
              (sys) =>
                  position.dy >= y(bucket.maximum(sys).toDouble()) - 12 &&
                  position.dy <= y(bucket.minimum(sys).toDouble()) + 12,
            )) ||
        [..._offline[i], ..._offlineV2[i], ..._offlineV3[i], ..._cuff[i]].any(
          (p) => [
            p.systolic,
            p.diastolic,
          ].any((v) => (position.dy - y(v)).abs() <= 12),
        );
    final next = x >= 34 && x <= width - 8 && hit ? i : null;
    if (selected != next) setState(() => selected = next);
  }

  Widget plot() => LayoutBuilder(
    builder: (context, constraints) {
      final bucket = selected == null ? null : widget.buckets[selected!];
      final width = constraints.maxWidth;
      final tooltipWidth = math.min(230.0, width - 12);
      final x = selected == null
          ? 0.0
          : 34 + (width - 42) * (selected! + .5) / widget.buckets.length;
      return MouseRegion(
        onHover: (event) => inspect(event.localPosition, constraints.biggest),
        onExit: (_) => setState(() => selected = null),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (tap) => inspect(tap.localPosition, constraints.biggest),
          onHorizontalDragStart: (drag) =>
              inspect(drag.localPosition, constraints.biggest),
          onHorizontalDragUpdate: (drag) =>
              inspect(drag.localPosition, constraints.biggest),
          child: Stack(
            children: [
              Positioned.fill(
                child: Semantics(
                  label:
                      'Blood pressure minimum, maximum and average by ${widget.period == BpPeriod.day ? 'hour' : 'day'}',
                  child: CustomPaint(
                    painter: _VariationPainter(
                      widget.buckets,
                      widget.period,
                      selected,
                      _offline,
                      _offlineV2,
                      _offlineV3,
                      _cuff,
                    ),
                  ),
                ),
              ),
              if (bucket != null)
                Positioned(
                  top: 6,
                  left: (x - tooltipWidth / 2).clamp(
                    6,
                    width - tooltipWidth - 6,
                  ),
                  width: tooltipWidth,
                  child: IgnorePointer(
                    child: _BpInfoBox(
                      bucket: bucket,
                      period: widget.period,
                      offline: _offline[selected!],
                      offlineV2: _offlineV2[selected!],
                      offlineV3: _offlineV3[selected!],
                      cuff: _cuff[selected!],
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final empty =
        widget.buckets.every((b) => b.readings.isEmpty) &&
        _offline.every((o) => o.isEmpty) &&
        _offlineV2.every((o) => o.isEmpty) &&
        _offlineV3.every((o) => o.isEmpty) &&
        _cuff.every((c) => c.isEmpty);
    final graph = empty
        ? Center(
            child: Text(
              context.l10n.noMeasurementsInThisPeriod,
              style: TextStyle(color: muted),
            ),
          )
        : plot();
    return TapRegion(
      onTapOutside: (_) {
        if (selected != null) setState(() => selected = null);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.period == BpPeriod.day
                      ? context.l10n.hourlyVariation
                      : context.l10n.dailyVariation,
                  style: TextStyle(
                    color: muted,
                    fontSize: 10,
                    letterSpacing: 1,
                  ),
                ),
              ),
              if (!widget.fullscreen)
                IconButton(
                  tooltip: context.l10n.fullscreenBloodPressureChart,
                  icon: Icon(Icons.fullscreen_rounded, size: 21, color: muted),
                  onPressed: () =>
                      Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute<void>(
                          fullscreenDialog: true,
                          builder: (_) => BpChartFullscreen(
                            buckets: widget.buckets,
                            period: widget.period,
                            offline: widget.offline,
                            offlineV2: widget.offlineV2,
                            offlineV3: widget.offlineV3,
                            cuff: widget.cuff,
                          ),
                        ),
                      ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (widget.fullscreen)
            Expanded(child: graph)
          else
            SizedBox(height: 310, child: graph),
          const SizedBox(height: 8),
          Text(
            context.l10n.barsMinMaxLineDots,
            style: TextStyle(fontSize: 10, color: muted),
          ),
          if (_cuff.any((c) => c.isNotEmpty) ||
              _offline.any((o) => o.isNotEmpty) ||
              _offlineV2.any((o) => o.isNotEmpty) ||
              _offlineV3.any((o) => o.isNotEmpty))
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Wrap(
                spacing: 12,
                runSpacing: 2,
                children: [
                  if (_cuff.any((c) => c.isNotEmpty))
                    _MarkLegend(
                      Icons.square_rounded,
                      bpCuffColor,
                      context.l10n.bpCuffLegend,
                    ),
                  if (_offlineV3.any((o) => o.isNotEmpty))
                    _MarkLegend(
                      Icons.circle_outlined,
                      bpOfflineV3Color,
                      context.l10n.bpOfflineV3Legend,
                    ),
                  if (_offline.any((o) => o.isNotEmpty))
                    _MarkLegend(
                      Icons.circle_outlined,
                      bpOfflineColor,
                      context.l10n.bpOfflineLegend,
                    ),
                  if (_offlineV2.any((o) => o.isNotEmpty))
                    _MarkLegend(
                      Icons.circle_outlined,
                      bpOfflineV2Color,
                      context.l10n.bpOfflineV2Legend,
                    ),
                ],
              ),
            ),
          if (widget.buckets.any((b) => b.mark != BpBucketMark.none))
            Padding(
              padding: EdgeInsets.only(top: 4),
              child: Wrap(
                spacing: 12,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _MarkLegend(Icons.directions_run_rounded, mint, 'Training'),
                  _MarkLegend(
                    Icons.watch_off_outlined,
                    muted,
                    'Not worn / no readings',
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _BpInfoBox extends StatelessWidget {
  const _BpInfoBox({
    required this.bucket,
    required this.period,
    required this.offline,
    required this.offlineV2,
    required this.offlineV3,
    required this.cuff,
  });
  final BpVariationBucket bucket;
  final BpPeriod period;
  final List<BpPoint> offline, offlineV2, offlineV3;
  final List<BpPoint> cuff;
  @override
  Widget build(BuildContext context) => Container(
    key: const ValueKey('bp-chart-tooltip'),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xF51A2325),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: fjInk.withValues(alpha: .16)),
      boxShadow: const [
        BoxShadow(color: Colors.black38, blurRadius: 16, offset: Offset(0, 4)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          (period == BpPeriod.day
                  ? DateFormat.MMMd().add_Hm()
                  : DateFormat.yMMMEd())
              .format(bucket.date),
          style: TextStyle(
            fontSize: 12,
            color: fjInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        if (bucket.readings.isEmpty &&
            offline.isEmpty &&
            offlineV2.isEmpty &&
            offlineV3.isEmpty &&
            cuff.isEmpty)
          Text(
            context.l10n.noMeasurements,
            style: TextStyle(color: muted, fontSize: 11),
          )
        else if (bucket.readings.isNotEmpty) ...[
          for (final sys in [true, false])
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Text(
                    sys ? context.l10n.sys2 : context.l10n.dia,
                    style: TextStyle(
                      color: sys ? mint : Colors.orange,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.round(bucket.average(sys).round()),
                    style: TextStyle(
                      color: sys ? mint : Colors.orange,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.l10n.sysSys2Mmhg(
                        bucket.minimum(sys),
                        bucket.maximum(sys),
                      ),
                      textAlign: TextAlign.right,
                      style: TextStyle(color: fjInk70, fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 4),
          Text(
            context.l10n.lengthReadingsAverageMinMax(bucket.readings.length),
            style: TextStyle(color: muted, fontSize: 9),
          ),
        ],
        if (cuff.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              context.l10n.bpCuffAverage(
                _mean(cuff, true).round(),
                _mean(cuff, false).round(),
                cuff.length,
              ),
              style: const TextStyle(color: bpCuffColor, fontSize: 11),
            ),
          ),
        if (offlineV3.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              context.l10n.bpOfflineV3Average(
                _mean(offlineV3, true).round(),
                _mean(offlineV3, false).round(),
                offlineV3.length,
              ),
              style: const TextStyle(color: bpOfflineV3Color, fontSize: 11),
            ),
          ),
        if (offline.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              context.l10n.bpOfflineAverage(
                _mean(offline, true).round(),
                _mean(offline, false).round(),
                offline.length,
              ),
              style: const TextStyle(color: bpOfflineColor, fontSize: 11),
            ),
          ),
        if (offlineV2.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              context.l10n.bpOfflineV2Average(
                _mean(offlineV2, true).round(),
                _mean(offlineV2, false).round(),
                offlineV2.length,
              ),
              style: const TextStyle(color: bpOfflineV2Color, fontSize: 11),
            ),
          ),
      ],
    ),
  );
}

/// Rotate the chart within its route so landscape works with the app's portrait lock.
class BpChartFullscreen extends StatelessWidget {
  const BpChartFullscreen({
    super.key,
    required this.buckets,
    required this.period,
    this.offline = const [],
    this.offlineV2 = const [],
    this.offlineV3 = const [],
    this.cuff = const [],
  });
  final List<BpVariationBucket> buckets;
  final BpPeriod period;
  final List<BpPoint> offline, offlineV2, offlineV3;
  final List<BpPoint> cuff;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final horizontal = Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.l10n.bloodPressureTouppercaseMmhg(
                          period.name.toUpperCase(),
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: fjInk70,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.closeFullscreenBloodPressureChart,
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                Expanded(
                  child: BpVariationChart(
                    buckets: buckets,
                    period: period,
                    offline: offline,
                    offlineV2: offlineV2,
                    offlineV3: offlineV3,
                    cuff: cuff,
                    fullscreen: true,
                  ),
                ),
              ],
            ),
          );
          return constraints.maxHeight > constraints.maxWidth
              ? RotatedBox(quarterTurns: 1, child: horizontal)
              : horizontal;
        },
      ),
    ),
  );
}

/// The mean systolic or diastolic of [points].
double _mean(List<BpPoint> points, bool systolic) =>
    points.fold<double>(
      0,
      (sum, p) => sum + (systolic ? p.systolic : p.diastolic),
    ) /
    points.length;

/// Every value the chart shows, for its axis.
List<num> _chartValues(
  List<BpVariationBucket> buckets,
  List<List<BpPoint>> offline,
) => [
  for (final b in buckets)
    for (final r in b.readings) ...[r.systolic, r.diastolic],
  for (final o in offline)
    for (final p in o) ...[p.systolic, p.diastolic],
];

class _VariationPainter extends CustomPainter {
  _VariationPainter(
    this.buckets,
    this.period,
    this.selected,
    this.offline,
    this.offlineV2,
    this.offlineV3,
    this.cuff,
  );
  final List<BpVariationBucket> buckets;
  final BpPeriod period;
  final int? selected;
  final List<List<BpPoint>> offline, offlineV2, offlineV3, cuff;
  @override
  void paint(Canvas canvas, Size size) {
    final range = BpAxisRange.fromValues(
      _chartValues(buckets, [...offline, ...offlineV2, ...offlineV3, ...cuff]),
    );
    final minY = range.minimum;
    final maxY = range.maximum;
    final plot = Rect.fromLTRB(34, 8, size.width - 8, size.height - 28);
    double y(double v) =>
        plot.bottom - (v - minY) / (maxY - minY) * plot.height;
    void text(String value, Offset offset, Color color) {
      final p = TextPainter(
        text: TextSpan(
          text: value,
          style: TextStyle(fontFamily: 'Roboto', fontSize: 9, color: color),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      p.paint(canvas, offset);
    }

    for (double v = minY; v <= maxY; v += 10) {
      canvas.drawLine(
        Offset(plot.left, y(v)),
        Offset(plot.right, y(v)),
        Paint()..color = fjInk.withValues(alpha: .07),
      );
      text('${v.round()}', Offset(0, y(v) - 5), muted);
    }
    for (final v in [80.0, 120.0, 130.0, 140.0]) {
      if (v < minY || v > maxY) continue;
      canvas.drawLine(
        Offset(plot.left, y(v)),
        Offset(plot.right, y(v)),
        Paint()
          ..color =
              (v == 140
                      ? Colors.red
                      : v == 130
                      ? Colors.amber
                      : mint)
                  .withValues(alpha: .7)
          ..strokeWidth = 1.5,
      );
      text(
        '${v.round()}',
        Offset(0, y(v) - 5),
        v == 140
            ? Colors.red
            : v == 130
            ? Colors.amber
            : mint,
      );
    }
    final step = plot.width / buckets.length;
    // Bands for hours with a workout or without a worn pod, one icon per run.
    for (var i = 0; i < buckets.length;) {
      final mark = buckets[i].mark;
      var j = i;
      while (j + 1 < buckets.length && buckets[j + 1].mark == mark) {
        j++;
      }
      if (mark != BpBucketMark.none) {
        final training = mark == BpBucketMark.training;
        final color = training ? mint : Colors.blueGrey;
        final band = Rect.fromLTRB(
          plot.left + step * i,
          plot.top,
          plot.left + step * (j + 1),
          plot.bottom,
        );
        canvas.drawRect(band, Paint()..color = color.withValues(alpha: .13));
        final icon = training
            ? Icons.directions_run_rounded
            : Icons.watch_off_outlined;
        final painter = TextPainter(
          text: TextSpan(
            text: String.fromCharCode(icon.codePoint),
            style: TextStyle(
              fontFamily: icon.fontFamily,
              package: icon.fontPackage,
              fontSize: 18,
              color: color.withValues(alpha: .8),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        if (band.width >= painter.width) {
          painter.paint(
            canvas,
            Offset(band.center.dx - painter.width / 2, band.center.dy - 9),
          );
        }
      }
      i = j + 1;
    }
    final stride = period == BpPeriod.day
        ? 4
        : period == BpPeriod.month
        ? 5
        : 1;
    // Join the observed averages; empty buckets retain no bars or dots.
    for (final systolic in [true, false]) {
      final path = Path();
      var begun = false;
      for (var i = 0; i < buckets.length; i++) {
        final bucket = buckets[i];
        if (bucket.readings.isEmpty) continue;
        final x =
            plot.left + step * (i + .5) + (systolic ? -1 : 1) * step * .16;
        final py = y(bucket.average(systolic));
        if (!begun) {
          path.moveTo(x, py);
          begun = true;
        } else {
          path.lineTo(x, py);
        }
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = (systolic ? mint : Colors.orange).withValues(alpha: .75)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8,
      );
    }
    for (var i = 0; i < buckets.length; i++) {
      final b = buckets[i];
      final x = plot.left + step * (i + .5);
      if (selected == i) {
        canvas.drawRect(
          Rect.fromLTWH(x - step / 2, plot.top, step, plot.height),
          Paint()..color = fjInk.withValues(alpha: .06),
        );
      }
      if (i % stride == 0 || i == buckets.length - 1) {
        final label = period == BpPeriod.day
            ? '${b.date.hour}h'
            : period == BpPeriod.week
            ? DateFormat.E().format(b.date)
            : '${b.date.day}';
        text(label, Offset(x - 6, plot.bottom + 9), muted);
      }
      if (b.readings.isEmpty) continue;
      for (final systolic in [true, false]) {
        final bx = x + (systolic ? -1 : 1) * step * .16;
        final color = systolic ? mint : Colors.orange;
        final paint = Paint()
          ..color = color.withValues(alpha: .65)
          ..strokeWidth = math.max(2, math.min(8, step * .22))
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(bx, y(b.minimum(systolic).toDouble())),
          Offset(bx, y(b.maximum(systolic).toDouble())),
          paint,
        );
        canvas.drawCircle(
          Offset(bx, y(b.average(systolic))),
          4.0,
          Paint()..color = color,
        );
      }
    }
    // Offline estimates: hollow dots beside the readings' columns, their
    // averages joined by a thin line; violet for version 1, pink for 2,
    // lime for 3.
    void series(List<List<BpPoint>> points, Color color) {
      for (final systolic in [true, false]) {
        final path = Path();
        var begun = false;
        for (var i = 0; i < buckets.length; i++) {
          if (points[i].isEmpty) continue;
          final x =
              plot.left + step * (i + .5) + (systolic ? -1 : 1) * step * .16;
          final py = y(_mean(points[i], systolic));
          if (!begun) {
            path.moveTo(x, py);
            begun = true;
          } else {
            path.lineTo(x, py);
          }
          canvas.drawCircle(
            Offset(x, py),
            4.5,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.8,
          );
        }
        canvas.drawPath(
          path,
          Paint()
            ..color = color.withValues(alpha: .6)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2,
        );
      }
    }

    series(offline, bpOfflineColor);
    series(offlineV2, bpOfflineV2Color);
    series(offlineV3, bpOfflineV3Color);
    // Cuff readings: a blue square for each, in the readings' columns.
    for (var i = 0; i < buckets.length; i++) {
      for (final c in cuff[i]) {
        for (final systolic in [true, false]) {
          final x =
              plot.left + step * (i + .5) + (systolic ? -1 : 1) * step * .16;
          final py = y(systolic ? c.systolic : c.diastolic);
          final square = Rect.fromCenter(
            center: Offset(x, py),
            width: 8,
            height: 8,
          );
          canvas.drawRect(square, Paint()..color = bpCuffColor);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _VariationPainter old) =>
      old.buckets != buckets ||
      old.selected != selected ||
      old.period != period ||
      old.offline != offline ||
      old.offlineV2 != offlineV2 ||
      old.offlineV3 != offlineV3 ||
      old.cuff != cuff;
}

class _MarkLegend extends StatelessWidget {
  const _MarkLegend(this.icon, this.color, this.text);
  final IconData icon;
  final Color color;
  final String text;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 12, color: color),
      const SizedBox(width: 3),
      // A long label wraps within the legend's width.
      Flexible(
        child: Text(text, style: TextStyle(fontSize: 10, color: muted)),
      ),
    ],
  );
}
