import '../theme/fjelia_style.dart';
import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart';
import '../models/weather_comparison.dart';
import 'weather_glyph.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/readable_text.dart';

import 'package:intl/intl.dart' show DateFormat;

import '../services/open_meteo_client.dart';
import 'app_widgets.dart';

IconData weatherIcon(int? code) => switch (code) {
  null => Icons.cloud_outlined,
  0 || 1 => Icons.wb_sunny_outlined,
  2 => Icons.cloud_queue,
  3 => Icons.cloud,
  >= 95 => Icons.thunderstorm_outlined,
  >= 71 && <= 77 || 85 || 86 => Icons.ac_unit,
  >= 51 => Icons.grain,
  _ => Icons.foggy,
};

class WeatherForecastChart extends StatefulWidget {
  const WeatherForecastChart({
    super.key,
    required this.points,
    required this.week,
    this.comparison = const [],
    this.primarySource,
    this.fullscreen = false,
    this.plotHeight = 250,
    this.initialSelected,
    this.sunrise = const {},
    this.sunset = const {},
  });
  final List<OpenMeteoPoint> points;
  final bool week;
  final List<OpenMeteoResult> comparison;
  final String? primarySource;

  /// For the moon instead of the sun at night, keyed by `yyyy-MM-dd`.
  final Map<String, DateTime> sunrise, sunset;
  final bool fullscreen;
  final double plotHeight;
  final int? initialSelected;
  @override
  State<WeatherForecastChart> createState() => _WeatherChartState();
}

class _WeatherChartState extends State<WeatherForecastChart> {
  int? selected;
  @override
  void initState() {
    super.initState();
    selected = widget.initialSelected;
  }

  @override
  void didUpdateWidget(covariant WeatherForecastChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.points != widget.points) selected = null;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.points.isEmpty) {
      return SizedBox(
        height: 180,
        child: Center(
          child: Text(
            context.l10n.noForecastForThisDay,
            style: TextStyle(color: muted),
          ),
        ),
      );
    }
    final comparison = WeatherComparison(
      widget.points,
      widget.primarySource ?? context.l10n.forecast,
      widget.comparison,
      now: DateTime.now(),
    );
    final currentHour = currentWeatherHourIndex(
      widget.points,
      DateTime.now(),
      overview: widget.week,
    );
    final plot = LayoutBuilder(
      builder: (context, constraints) => GestureDetector(
        onTapUp: (e) => setState(
          () => selected =
              ((e.localPosition.dx - 32) /
                      (constraints.maxWidth - 64) *
                      widget.points.length)
                  .floor()
                  .clamp(0, widget.points.length - 1),
        ),
        child: SizedBox(
          height: widget.fullscreen ? double.infinity : widget.plotHeight,
          width: double.infinity,
          child: CustomPaint(
            painter: _WeatherPainter(
              widget.points,
              widget.week,
              selected,
              comparison,
              currentHour,
            ),
          ),
        ),
      ),
    );
    return Column(
      mainAxisSize: widget.fullscreen ? MainAxisSize.max : MainAxisSize.min,
      children: [
        if (!widget.fullscreen)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute<void>(
                  fullscreenDialog: true,
                  builder: (_) => WeatherChartFullscreen(
                    points: widget.points,
                    week: widget.week,
                    comparison: widget.comparison,
                    primarySource: widget.primarySource,
                    selected: selected,
                    sunrise: widget.sunrise,
                    sunset: widget.sunset,
                  ),
                ),
              ),
              icon: const Icon(Icons.fullscreen, size: 19),
              label: Text(
                context.l10n.fullscreen,
                style: TextStyle(fontSize: 11),
              ),
            ),
          ),
        // What the sky does, over the hours it applies to.
        WeatherGlyphRow(
          points: [
            for (final p in widget.points) (time: p.time, code: p.weatherCode),
          ],
          week: widget.week,
          sunrise: widget.sunrise,
          sunset: widget.sunset,
        ),
        if (widget.fullscreen) Expanded(child: plot) else plot,
        if (selected != null && selected! < widget.points.length)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              '${DateFormat.E().add_Hm().format(widget.points[selected!].time)} · ${widget.points[selected!].temperatureC.fixed(1)}°C${_rangeText(comparison, widget.points[selected!].time)} · ${widget.points[selected!].precipitationMm.fixed(1)} mm${_rainRangeText(comparison, widget.points[selected!].time)} · UV ${widget.points[selected!].uvIndex ?? '—'}',
              style: TextStyle(fontSize: 11, color: fjInk70),
            ),
          ),
        Padding(
          key: const ValueKey('weather-chart-legend'),
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (comparison.series.length > 1)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    context.l10n.forecastRange(comparison.series.length),
                    style: TextStyle(fontSize: 9, color: _rangeLegend),
                  ),
                ),
              Wrap(
                spacing: 14,
                children: [
                  Text(
                    context.l10n.temperatureC,
                    style: TextStyle(
                      color: Colors.deepOrangeAccent,
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    context.l10n.rainMm,
                    style: TextStyle(color: Colors.lightBlue, fontSize: 10),
                  ),
                  Text(
                    context.l10n.uvIndex,
                    style: TextStyle(color: Colors.amber, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The range of all forecasts in the hour of [time], e.g. ` (12.8–15.1°C)`,
/// or nothing when only one forecast covers that hour or they all agree.
String _rangeText(WeatherComparison comparison, DateTime time) {
  final hour = time.millisecondsSinceEpoch ~/ 3600000;
  for (final s in comparison.spread) {
    if (s.time.millisecondsSinceEpoch ~/ 3600000 != hour) continue;
    final low = s.low.fixed(1), high = s.high.fixed(1);
    return low == high ? '' : ' ($low–$high°C)';
  }
  return '';
}

/// The rain range of all forecasts in that hour, e.g. ` (0.0–0.8 mm)`.
String _rainRangeText(WeatherComparison comparison, DateTime time) {
  final hour = time.millisecondsSinceEpoch ~/ 3600000;
  for (final s in comparison.rainSpread) {
    if (s.time.millisecondsSinceEpoch ~/ 3600000 != hour) continue;
    final low = s.low.fixed(1), high = s.high.fixed(1);
    return low == high ? '' : ' ($low–$high mm)';
  }
  return '';
}

/// The band between the lowest and highest of all forecasts, in the colour of
/// the main temperature line it surrounds.
final _rangeBand = Colors.deepOrangeAccent.withValues(alpha: .16);
final _rangeLegend = Colors.deepOrangeAccent.withValues(alpha: .75);

class _WeatherPainter extends CustomPainter {
  _WeatherPainter(
    this.points,
    this.week,
    this.selected,
    this.comparison,
    this.currentHour,
  );
  final int? currentHour;
  final WeatherComparison comparison;
  final List<OpenMeteoPoint> points;
  final bool week;
  final int? selected;
  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(32, 12, size.width - 32, size.height - 25);
    final low =
        (comparison.series
                    .expand((s) => s.points)
                    .map((p) => p.temperatureC)
                    .reduce(math.min) -
                2)
            .floorToDouble();
    final high =
        (comparison.series
                    .expand((s) => s.points)
                    .map((p) => p.temperatureC)
                    .reduce(math.max) +
                2)
            .ceilToDouble();
    final rainMax = math.max(
      2.0,
      [
            ...points.map((p) => p.precipitationMm),
            ...comparison.rainSpread.map((s) => s.high),
          ].reduce(math.max) *
          1.15,
    );
    final rainRange = {
      for (final s in comparison.rainSpread)
        s.time.millisecondsSinceEpoch ~/ 3600000: s,
    };
    double x(int i) => plot.left + (i + .5) * plot.width / points.length;
    double y(double value) =>
        plot.bottom - (value - low) / (high - low) * plot.height;
    void label(String text, Offset at, Color color) {
      final painter = TextPainter(
        // Chart labels read as the rest of the text (theme/readable_text.dart).
        textScaler: const ReadableTextScaler(TextScaler.noScaling),
        text: TextSpan(
          text: text,
          style: TextStyle(color: color, fontSize: 9),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(canvas, at);
    }

    if (currentHour != null) {
      final px = x(currentHour!);
      final half = plot.width / points.length / 2;
      canvas.drawRect(
        Rect.fromLTRB(px - half, plot.top, px + half, plot.bottom),
        Paint()..color = mint.withValues(alpha: .09),
      );
      canvas.drawLine(
        Offset(px, plot.top),
        Offset(px, plot.bottom),
        Paint()
          ..color = mint.withValues(alpha: .55)
          ..strokeWidth = 1,
      );
      label(
        tr.now2,
        Offset(
          (px - 9).clamp(plot.left, plot.right - 20).toDouble(),
          plot.top - 12,
        ),
        mint,
      );
    }
    for (var i = 0; i <= 4; i++) {
      final value = low + (high - low) * i / 4;
      canvas.drawLine(
        Offset(plot.left, y(value)),
        Offset(plot.right, y(value)),
        Paint()..color = fjInk12,
      );
      label('${value.round()}°', Offset(0, y(value) - 5), muted);
      label(
        (rainMax * i / 4).fixed(1),
        Offset(plot.right + 3, plot.bottom - i / 4 * plot.height - 5),
        Colors.lightBlue,
      );
    }
    double timeX(DateTime at) {
      final span = points.last.time
          .difference(points.first.time)
          .inMilliseconds;
      final fraction = span == 0
          ? 0.5
          : at.difference(points.first.time).inMilliseconds / span;
      return plot.left +
          plot.width / points.length / 2 +
          fraction * (plot.width - plot.width / points.length);
    }

    for (var i = 1; i < comparison.spread.length; i++) {
      final a = comparison.spread[i - 1], b = comparison.spread[i];
      if (b.time.difference(a.time) > const Duration(hours: 2)) continue;
      canvas.drawPath(
        Path()
          ..moveTo(timeX(a.time), y(a.low))
          ..lineTo(timeX(a.time), y(a.high))
          ..lineTo(timeX(b.time), y(b.high))
          ..lineTo(timeX(b.time), y(b.low))
          ..close(),
        Paint()..color = _rangeBand,
      );
    }
    final temp = Path(), uv = Path();
    for (var i = 0; i < points.length; i++) {
      final p = points[i], px = x(i);
      final rainTop = plot.bottom - p.precipitationMm / rainMax * plot.height;
      canvas.drawRect(
        Rect.fromLTRB(
          px - plot.width / points.length * .35,
          rainTop,
          px + plot.width / points.length * .35,
          plot.bottom,
        ),
        Paint()..color = Colors.lightBlue.withValues(alpha: .35),
      );
      // What the other forecasts expect in that hour: a whisker from the
      // lowest to the highest amount.
      final range = rainRange[p.time.millisecondsSinceEpoch ~/ 3600000];
      if (range != null && range.high - range.low >= .05) {
        double rainY(double mm) => plot.bottom - mm / rainMax * plot.height;
        final half = plot.width / points.length * .18;
        final whisker = Paint()
          ..color = Colors.lightBlueAccent.withValues(alpha: .8)
          ..strokeWidth = 1.2;
        canvas
          ..drawLine(
            Offset(px, rainY(range.low)),
            Offset(px, rainY(range.high)),
            whisker,
          )
          ..drawLine(
            Offset(px - half, rainY(range.high)),
            Offset(px + half, rainY(range.high)),
            whisker,
          );
      }
      final uvY =
          plot.bottom - (p.uvIndex ?? 0).clamp(0, 12) / 12 * plot.height;
      if (i == 0) {
        temp.moveTo(px, y(p.temperatureC));
        uv.moveTo(px, uvY);
      } else {
        temp.lineTo(px, y(p.temperatureC));
        uv.lineTo(px, uvY);
      }
      final stride = math.max(1, (points.length / 6).ceil());
      if (i % stride == 0) {
        label(
          (week ? DateFormat.MMMd() : DateFormat.H()).format(p.time),
          Offset(px - 10, plot.bottom + 8),
          muted,
        );
      }
    }
    canvas.drawPath(
      temp,
      Paint()
        ..color = Colors.deepOrangeAccent
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke,
    );
    canvas.drawPath(
      uv,
      Paint()
        ..color = Colors.amber
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke,
    );
    if (selected != null && selected! < points.length) {
      canvas.drawLine(
        Offset(x(selected!), plot.top),
        Offset(x(selected!), plot.bottom),
        Paint()
          ..color = fjInk54
          ..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WeatherPainter old) => true;
}

class WeatherChartFullscreen extends StatelessWidget {
  const WeatherChartFullscreen({
    super.key,
    required this.points,
    required this.week,
    required this.comparison,
    this.primarySource,
    this.selected,
    this.sunrise = const {},
    this.sunset = const {},
  });
  final List<OpenMeteoPoint> points;
  final bool week;
  final List<OpenMeteoResult> comparison;
  final String? primarySource;
  final int? selected;
  final Map<String, DateTime> sunrise, sunset;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final content = Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${context.l10n.weather.toUpperCase()} · ${primarySource ?? context.l10n.forecast.toUpperCase()}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: fjInk70,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.closeFullscreenWeatherChart,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                Expanded(
                  child: WeatherForecastChart(
                    points: points,
                    week: week,
                    comparison: comparison,
                    primarySource: primarySource,
                    fullscreen: true,
                    initialSelected: selected,
                    sunrise: sunrise,
                    sunset: sunset,
                  ),
                ),
              ],
            ),
          );
          return constraints.maxHeight > constraints.maxWidth
              ? RotatedBox(quarterTurns: 1, child: content)
              : content;
        },
      ),
    ),
  );
}
