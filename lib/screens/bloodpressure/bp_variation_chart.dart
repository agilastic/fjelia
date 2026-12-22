import '../../theme/fjelia_style.dart';
import '../../l10n/l10n_ext.dart';
import '../../services/blood_pressure_chart_data.dart';
export '../../services/blood_pressure_chart_data.dart'
    show BpBucketMark, BpPoint, BpPeriod, BpVariationBucket, bpVariationBuckets;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../theme/readable_text.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../widgets/app_widgets.dart';

/// The offline estimate from the pod's pulse wave: lime, apart from the
/// readings.
const bpOfflineColor = Color(0xFFC6FF4D);

/// Cuff readings: blue diamonds, apart from the bracelet's readings.
const bpCuffColor = Color(0xFF4FA8FF);

/// Frozen personal Btwop research model, separate from measured BP.
const bpBtwopColor = Color(0xFFB38DFF);

class BpVariationChart extends StatefulWidget {
  const BpVariationChart({
    super.key,
    required this.buckets,
    required this.period,
    this.offline = const [],
    this.reference = const [],
    this.cuff = const [],
    this.btwop = const [],
    this.btwopUnchecked = false,
    this.fullscreen = false,
    this.now,
  });
  final List<BpVariationBucket> buckets;

  /// [btwop] is the strap's estimate before its checks passed: named so.
  final bool btwopUnchecked;
  final BpPeriod period;

  /// The offline estimates not stored as readings, their own series.
  final List<BpPoint> offline;

  /// Hilo's own readings where offline readings are the main series: a
  /// dotted reference.
  final List<BpPoint> reference;

  /// Cuff readings, drawn as their own series, each one.
  final List<BpPoint> cuff, btwop;

  /// A day shows the hours around its data; fullscreen the whole day.
  final bool fullscreen;

  /// The present (the clock when null): on its day, a line there.
  final DateTime? now;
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
  late var _reference = bpPointBuckets(
    widget.buckets,
    widget.period,
    widget.reference,
  );
  late var _cuff = bpPointBuckets(widget.buckets, widget.period, widget.cuff);
  late var _btwop = bpPointBuckets(
    widget.buckets,
    widget.period,
    widget.btwop,
  );

  @override
  void didUpdateWidget(covariant BpVariationChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.period != widget.period ||
        oldWidget.buckets.length != widget.buckets.length ||
        (oldWidget.buckets.isNotEmpty &&
            widget.buckets.isNotEmpty &&
            oldWidget.buckets.first.date != widget.buckets.first.date)) {
      selected = null;
    }
    if (oldWidget.buckets != widget.buckets ||
        oldWidget.offline != widget.offline ||
        oldWidget.reference != widget.reference ||
        oldWidget.cuff != widget.cuff ||
        oldWidget.btwop != widget.btwop) {
      _offline = bpPointBuckets(widget.buckets, widget.period, widget.offline);
      _reference = bpPointBuckets(
        widget.buckets,
        widget.period,
        widget.reference,
      );
      _cuff = bpPointBuckets(widget.buckets, widget.period, widget.cuff);
      _btwop = bpPointBuckets(widget.buckets, widget.period, widget.btwop);
    }
  }

  /// The present when it falls on the day shown.
  DateTime? get _now {
    final b = widget.buckets;
    if (widget.period != BpPeriod.day || b.isEmpty) return null;
    final t = widget.now ?? DateTime.now();
    final from = b.first.date;
    return t.isBefore(from) || !t.isBefore(from.add(Duration(hours: b.length)))
        ? null
        : t;
  }

  /// The hours shown, [from, to): on a day, from the hour before the first
  /// value to the hour after the last one or the present, six at least; a
  /// week, a month, fullscreen and an empty day show all.
  (int, int) get _window {
    final n = widget.buckets.length;
    if (widget.period != BpPeriod.day || widget.fullscreen) return (0, n);
    final used = [
      for (var i = 0; i < n; i++)
        if (widget.buckets[i].readings.isNotEmpty ||
            _offline[i].isNotEmpty ||
            _reference[i].isNotEmpty ||
            _cuff[i].isNotEmpty ||
            _btwop[i].isNotEmpty)
          i,
    ];
    if (used.isEmpty) return (0, n);
    var from = math.max(0, used.first - 1);
    var to = math.min(n, used.last + 2);
    if (_now case final t?) {
      final hour = t.difference(widget.buckets.first.date).inHours;
      to = math.max(to, math.min(n, hour + 2));
    }
    while (to - from < 6 && (from > 0 || to < n)) {
      if (to < n) to++;
      if (to - from < 6 && from > 0) from--;
    }
    return (from, to);
  }

  List<T> _shown<T>(List<T> all) {
    final (from, to) = _window;
    return all.sublist(from, to);
  }

  void inspect(Offset position, Size size) {
    final x = position.dx, width = size.width;
    final buckets = _shown(widget.buckets);
    final offline = _shown(_offline),
        reference = _shown(_reference),
        cuff = _shown(_cuff),
        own = _shown(_btwop);
    final i = ((x - 34) / (width - 42) * buckets.length).floor().clamp(
      0,
      buckets.length - 1,
    );
    final bucket = buckets[i];
    final range = BpAxisRange.fromValues(
      _chartValues(buckets, [...offline, ...reference, ...cuff, ...own]),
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
        [...offline[i], ...reference[i], ...cuff[i], ...own[i]].any(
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
      final buckets = _shown(widget.buckets);
      final offline = _shown(_offline),
          reference = _shown(_reference),
          cuff = _shown(_cuff),
          own = _shown(_btwop);
      final bucket = selected == null || selected! >= buckets.length
          ? null
          : buckets[selected!];
      final width = constraints.maxWidth;
      final tooltipWidth = math.min(230.0, width - 12);
      final x = selected == null
          ? 0.0
          : 34 + (width - 42) * (selected! + .5) / buckets.length;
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
                      buckets,
                      widget.period,
                      selected,
                      offline,
                      cuff,
                      reference,
                      own,
                      now: _now,
                      nowLabel: context.l10n.bpNow,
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
                      offline: offline[selected!],
                      reference: reference[selected!],
                      cuff: cuff[selected!],
                      btwop: own[selected!],
                      btwopUnchecked: widget.btwopUnchecked,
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
        _reference.every((o) => o.isEmpty) &&
        _cuff.every((c) => c.isEmpty) &&
        _btwop.every((o) => o.isEmpty);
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
                            reference: widget.reference,
                            cuff: widget.cuff,
                            btwop: widget.btwop,
                            btwopUnchecked: widget.btwopUnchecked,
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
          // Everything the chart draws, in one legend.
          Wrap(
            spacing: 12,
            runSpacing: 4,
            children: [
              _MarkLegend(Icons.horizontal_rule, mint, context.l10n.sys.trim()),
              _MarkLegend(
                Icons.horizontal_rule,
                Colors.orange,
                context.l10n.diaMmhg.trim(),
              ),
              if (_cuff.any((c) => c.isNotEmpty))
                _MarkLegend(
                  Icons.diamond,
                  bpCuffColor,
                  context.l10n.bpCuffLegend,
                ),
              if (_offline.any((o) => o.isNotEmpty))
                _MarkLegend(
                  Icons.circle_outlined,
                  bpOfflineColor,
                  context.l10n.bpOfflineLegend,
                ),
              if (_btwop.any((o) => o.isNotEmpty))
                _MarkLegend(
                  Icons.science_outlined,
                  bpBtwopColor,
                  widget.btwopUnchecked
                      ? context.l10n.bpBtwopUncheckedLegend
                      : context.l10n.bpBtwopLegend,
                ),
              if (_reference.any((o) => o.isNotEmpty))
                _MarkLegend(
                  Icons.more_horiz,
                  muted,
                  context.l10n.bpHiloReferenceLegend,
                ),
              if (widget.buckets.any((b) => b.mark == BpBucketMark.training))
                _MarkLegend(
                  Icons.directions_run_rounded,
                  mint,
                  context.l10n.training,
                ),
              if (widget.buckets.any((b) => b.mark == BpBucketMark.notWorn))
                _MarkLegend(
                  Icons.watch_off_outlined,
                  muted,
                  context.l10n.bpNotWornLegend,
                ),
              if (widget.buckets.any((b) => b.mark == BpBucketMark.noPulse))
                _MarkLegend(
                  Icons.sensors_off_outlined,
                  fjAccent(_noPulseColor),
                  context.l10n.bpNoPulseLegend,
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            context.l10n.barsMinMaxLineDots,
            style: TextStyle(fontSize: 10, color: muted),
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
    required this.reference,
    required this.cuff,
    required this.btwop,
    this.btwopUnchecked = false,
  });
  final BpVariationBucket bucket;
  final BpPeriod period;
  final List<BpPoint> offline, reference;
  final List<BpPoint> cuff, btwop;
  final bool btwopUnchecked;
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
            reference.isEmpty &&
            cuff.isEmpty &&
            btwop.isEmpty)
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
        if (offline.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              context.l10n.bpOfflineAverage(
                _mean(offline, true).round(),
                _mean(offline, false).round(),
                offline.length,
              ),
              style: const TextStyle(color: bpOfflineColor, fontSize: 11),
            ),
          ),
        if (btwop.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              '${btwopUnchecked ? context.l10n.bpBtwopUncheckedLegend : context.l10n.bpBtwopLegend}: ${_mean(btwop, true).round()}/${_mean(btwop, false).round()} mmHg · ${btwop.length}',
              style: const TextStyle(color: bpBtwopColor, fontSize: 11),
            ),
          ),
        if (reference.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              context.l10n.bpHiloReferenceAverage(
                _mean(reference, true).round(),
                _mean(reference, false).round(),
                reference.length,
              ),
              style: TextStyle(color: fjInk70, fontSize: 11),
            ),
          ),
      ],
    ),
  );
}

/// The chart on the whole screen, upright or across as the phone is held:
/// the app's portrait lock is lifted while it is open.
class BpChartFullscreen extends StatefulWidget {
  const BpChartFullscreen({
    super.key,
    required this.buckets,
    required this.period,
    this.offline = const [],
    this.reference = const [],
    this.cuff = const [],
    this.btwop = const [],
    this.btwopUnchecked = false,
  });
  final List<BpVariationBucket> buckets;
  final BpPeriod period;
  final List<BpPoint> offline, reference;
  final List<BpPoint> cuff, btwop;
  final bool btwopUnchecked;
  @override
  State<BpChartFullscreen> createState() => _BpChartFullscreenState();
}

class _BpChartFullscreenState extends State<BpChartFullscreen> {
  static const _portrait = [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ];

  @override
  void initState() {
    super.initState();
    unawaited(
      SystemChrome.setPreferredOrientations([
        ..._portrait,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]),
    );
  }

  @override
  void dispose() {
    unawaited(SystemChrome.setPreferredOrientations(_portrait));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final period = widget.period;
    return Scaffold(
      backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
      body: SafeArea(
        child: Padding(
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
                  buckets: widget.buckets,
                  period: period,
                  offline: widget.offline,
                  reference: widget.reference,
                  cuff: widget.cuff,
                  btwop: widget.btwop,
                  btwopUnchecked: widget.btwopUnchecked,
                  fullscreen: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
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
    this.cuff,
    this.reference,
    this.btwop, {
    this.now,
    this.nowLabel = '',
  });
  final List<BpVariationBucket> buckets;
  final BpPeriod period;
  final int? selected;
  final List<List<BpPoint>> offline, cuff, reference, btwop;

  /// The present, for a day: a line there, the hours after it hatched.
  final DateTime? now;
  final String nowLabel;
  @override
  void paint(Canvas canvas, Size size) {
    final range = BpAxisRange.fromValues(
      _chartValues(buckets, [...offline, ...reference, ...cuff, ...btwop]),
    );
    final minY = range.minimum;
    final maxY = range.maximum;
    final plot = Rect.fromLTRB(34, 8, size.width - 8, size.height - 28);
    double y(double v) =>
        plot.bottom - (v - minY) / (maxY - minY) * plot.height;
    void text(String value, Offset offset, Color color) {
      final p = TextPainter(
        // Chart labels read as the rest of the text (theme/readable_text.dart).
        textScaler: const ReadableTextScaler(TextScaler.noScaling),
        text: TextSpan(
          text: value,
          style: TextStyle(fontFamily: 'Roboto', fontSize: 9, color: color),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      p.paint(canvas, offset);
    }

    // Grid lines on the tens within the range.
    for (double v = (minY / 10).ceil() * 10; v <= maxY; v += 10) {
      canvas.drawLine(
        Offset(plot.left, y(v)),
        Offset(plot.right, y(v)),
        Paint()..color = fjInk.withValues(alpha: .07),
      );
      text('${v.round()}', Offset(0, y(v) - 5), muted);
    }
    // ESH zones as faint bands: 130–139 high-normal, 140 and over high.
    for (final (lo, hi, color) in [
      (130.0, 140.0, Colors.amber),
      (140.0, maxY, Colors.red),
    ]) {
      if (hi <= minY || lo >= maxY) continue;
      canvas.drawRect(
        Rect.fromLTRB(
          plot.left,
          y(math.min(hi, maxY)),
          plot.right,
          y(math.max(lo, minY)),
        ),
        Paint()..color = color.withValues(alpha: .07),
      );
      if (lo > minY && lo < maxY) {
        text('${lo.round()}', Offset(0, y(lo) - 5), color);
      }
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
        final color = switch (mark) {
          BpBucketMark.training => mint,
          BpBucketMark.noPulse => fjAccent(_noPulseColor),
          _ => Colors.blueGrey,
        };
        final band = Rect.fromLTRB(
          plot.left + step * i,
          plot.top,
          plot.left + step * (j + 1),
          plot.bottom,
        );
        canvas.drawRect(band, Paint()..color = color.withValues(alpha: .13));
        final icon = switch (mark) {
          BpBucketMark.training => Icons.directions_run_rounded,
          BpBucketMark.noPulse => Icons.sensors_off_outlined,
          _ => Icons.watch_off_outlined,
        };
        final painter = TextPainter(
          // Chart labels read as the rest of the text (theme/readable_text.dart).
          textScaler: const ReadableTextScaler(TextScaler.noScaling),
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
    if (period == BpPeriod.day) {
      // The night, 22 to 6 h.
      for (var i = 0; i < buckets.length; i++) {
        final h = buckets[i].date.hour;
        if (h >= 6 && h < 22) continue;
        canvas.drawRect(
          Rect.fromLTWH(plot.left + step * i, plot.top, step, plot.height),
          Paint()..color = fjInk.withValues(alpha: .045),
        );
      }
      // The present: a dashed line, the hours after it hatched.
      if (now case final t? when buckets.isNotEmpty) {
        final hours = t.difference(buckets.first.date).inMinutes / 60;
        if (hours >= 0 && hours <= buckets.length) {
          final x = plot.left + step * hours;
          canvas.save();
          canvas.clipRect(Rect.fromLTRB(x, plot.top, plot.right, plot.bottom));
          final hatch = Paint()
            ..color = fjInk.withValues(alpha: .05)
            ..strokeWidth = 3;
          for (var d = -plot.height; d < plot.right - x; d += 8) {
            canvas.drawLine(
              Offset(x + d, plot.bottom),
              Offset(x + d + plot.height, plot.top),
              hatch,
            );
          }
          canvas.restore();
          final dash = Paint()
            ..color = fjInk.withValues(alpha: .5)
            ..strokeWidth = 1;
          for (var py = plot.top; py < plot.bottom; py += 6) {
            canvas.drawLine(Offset(x, py), Offset(x, py + 3), dash);
          }
          text(nowLabel, Offset(x + 3, plot.top), fjInk70);
        }
      }
    }
    final stride = period == BpPeriod.day
        ? (buckets.length > 12 ? 4 : 2)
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
        final x = plot.left + step * (i + .5);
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
          ..color = (systolic ? mint : Colors.orange).withValues(alpha: .6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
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
      // One bar from the lowest diastolic to the highest systolic: its
      // height is the pulse pressure, its ends the hour's spread.
      final width = math.max(4.0, math.min(12.0, step * .45));
      final top = y(b.maximum(true).toDouble());
      final bottom = y(b.minimum(false).toDouble());
      final radius = Radius.circular(width / 2);
      canvas.drawRRect(
        RRect.fromLTRBR(x - width / 2, top, x + width / 2, bottom, radius),
        Paint()
          ..shader =
              LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  mint.withValues(alpha: .28),
                  Colors.orange.withValues(alpha: .28),
                ],
              ).createShader(
                Rect.fromLTRB(x - width / 2, top, x + width / 2, bottom),
              ),
      );
      for (final systolic in [true, false]) {
        final color = systolic ? mint : Colors.orange;
        final hi = y(b.maximum(systolic).toDouble());
        final lo = y(b.minimum(systolic).toDouble());
        canvas.drawRRect(
          RRect.fromLTRBR(
            x - width / 2,
            hi - width / 2,
            x + width / 2,
            lo + width / 2,
            radius,
          ),
          Paint()..color = color,
        );
        canvas.drawCircle(
          Offset(x, y(b.average(systolic))),
          math.min(3.6, width / 2 - .5),
          Paint()..color = Colors.white,
        );
      }
    }
    // Offline estimates: hollow dots in the readings' columns, their
    // averages joined by a thin line.
    void series(List<List<BpPoint>> points, Color color) {
      for (final systolic in [true, false]) {
        final path = Path();
        var begun = false;
        for (var i = 0; i < buckets.length; i++) {
          if (points[i].isEmpty) continue;
          final x = plot.left + step * (i + .5);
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
    series(btwop, bpBtwopColor);
    // Hilo's readings as reference: small dots, their averages joined by a
    // dotted line, in the readings' colours.
    for (final systolic in [true, false]) {
      final color = (systolic ? mint : Colors.orange).withValues(alpha: .55);
      final dot = Paint()..color = color;
      Offset? last;
      for (var i = 0; i < buckets.length; i++) {
        if (reference[i].isEmpty) continue;
        final at = Offset(
          plot.left + step * (i + .5),
          y(_mean(reference[i], systolic)),
        );
        if (last != null) {
          final d = at - last;
          final n = (d.distance / 5).floor();
          for (var k = 1; k < n; k++) {
            canvas.drawCircle(last + d * (k / n), .9, dot);
          }
        }
        canvas.drawCircle(at, 2.4, dot);
        last = at;
      }
    }
    // Cuff readings: a blue diamond at systolic and one at diastolic,
    // joined by a dashed line, at the reading's minute within its hour.
    final blue = Paint()..color = bpCuffColor;
    for (var i = 0; i < buckets.length; i++) {
      for (final c in cuff[i]) {
        final within = period == BpPeriod.day ? c.at.toLocal().minute / 60 : .5;
        final x = plot.left + step * (i + within);
        final top = y(c.systolic), bottom = y(c.diastolic);
        final dash = Paint()
          ..color = bpCuffColor.withValues(alpha: .8)
          ..strokeWidth = 1;
        for (var py = top; py < bottom; py += 5) {
          canvas.drawLine(
            Offset(x, py),
            Offset(x, math.min(bottom, py + 2)),
            dash,
          );
        }
        for (final py in [top, bottom]) {
          canvas.drawPath(
            Path()
              ..moveTo(x, py - 6)
              ..lineTo(x + 6, py)
              ..lineTo(x, py + 6)
              ..lineTo(x - 6, py)
              ..close(),
            blue,
          );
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
      old.reference != reference ||
      old.cuff != cuff ||
      old.btwop != btwop ||
      old.now != now;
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

/// Hours the pod was worn but read no pulse: attention amber (style.md).
const _noPulseColor = Color(0xFFFFB13D);
