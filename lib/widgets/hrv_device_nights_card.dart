import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../db/database.dart' show HrvNightSource;
import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart';
import '../providers/day_data_provider.dart';
import '../services/hilo_sleep_import.dart' show hiloSleepSource;
import '../theme/fjelia_style.dart';
import 'app_widgets.dart';
import 'data_source_label.dart';

/// A device's line color; the same device always gets the same one.
Color hrvDeviceColor(String source) {
  final s = source.toLowerCase();
  if (s == 'fjelia_ecg') return const Color(0xFF00D4A0);
  if (s == hiloSleepSource || s.contains('aktiia')) {
    return const Color(0xFFF26DB8);
  }
  if (s.contains('garmin')) return const Color(0xFF4FA8FF);
  if (s.contains('coros')) return const Color(0xFFFFB13D);
  if (s.contains('polar')) return const Color(0xFFFF5A7A);
  if (s.contains('suunto')) return const Color(0xFF9D7BFF);
  if (s.contains('health')) return const Color(0xFFFF8A4D);
  return const Color(0xFFC6FF4D);
}

/// One device's nights in view.
class HrvDeviceNights {
  const HrvDeviceNights(this.source, this.nights);
  final String source;
  final List<HrvNightSource> nights;

  double get average =>
      nights.map((n) => n.rmssd).reduce((a, b) => a + b) / nights.length;

  /// The bracelet's value is estimated from the pulse at the wrist.
  bool get estimated => source == hiloSleepSource;
}

/// The devices with nights in [start] to [end], the one with most nights
/// first.
List<HrvDeviceNights> hrvDevicesIn(
  List<HrvNightSource> all,
  DateTime start,
  DateTime end,
) {
  final by = <String, List<HrvNightSource>>{};
  for (final n in all) {
    if (n.date.isBefore(start) || !n.date.isBefore(end)) continue;
    (by[n.source] ??= []).add(n);
  }
  return [for (final e in by.entries) HrvDeviceNights(e.key, e.value)]
    ..sort((a, b) => b.nights.length.compareTo(a.nights.length));
}

/// Night HRV with one line per device, each with its own average: devices
/// measure HRV differently, so a device is only compared with itself.
class HrvDeviceNightsCard extends ConsumerWidget {
  const HrvDeviceNightsCard({
    super.key,
    required this.start,
    required this.end,
  });
  final DateTime start, end;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(hrvNightsBySourceProvider).valueOrNull ?? const [];
    final devices = hrvDevicesIn(all, start, end);
    if (devices.isEmpty) {
      return SizedBox(
        height: 180,
        child: EmptyState(context.l10n.noHrvReadingsInThis),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.hrvByDeviceTitle.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              letterSpacing: .8,
              fontWeight: FontWeight.w700,
              color: muted,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [for (final d in devices) _Legend(d)],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 220,
            child: _Chart(start: start, end: end, devices: devices),
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.hrvByDeviceNote,
            style: TextStyle(fontSize: 11, color: muted, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend(this.device);
  final HrvDeviceNights device;

  @override
  Widget build(BuildContext context) {
    final color = hrvDeviceColor(device.source);
    final name = dataSourceName(device.source);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 14,
              height: 3,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              device.estimated ? '$name · ${context.l10n.estimated}' : name,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 2),
          child: Text(
            'Ø ${device.average.fixed(0)} ms · '
            '${context.l10n.hrvNightCount(device.nights.length)}',
            style: TextStyle(fontSize: 10, color: muted),
          ),
        ),
      ],
    );
  }
}

class _Chart extends StatelessWidget {
  const _Chart({required this.start, required this.end, required this.devices});
  final DateTime start, end;
  final List<HrvDeviceNights> devices;

  @override
  Widget build(BuildContext context) {
    final span = end.difference(start).inMinutes / 1440.0;
    // A night sits in the middle of its day.
    double x(DateTime d) =>
        ((d.difference(start).inMinutes + 720) / 1440.0).clamp(0, span);
    final values = [
      for (final d in devices)
        for (final n in d.nights) n.rmssd,
    ];
    final low = values.reduce((a, b) => a < b ? a : b);
    final high = values.reduce((a, b) => a > b ? a : b);
    final pad = ((high - low) * .18).clamp(4, 1000).toDouble();
    final minY = (((low - pad) / 5).floor() * 5.0).clamp(0, 100000).toDouble();
    final maxY = ((high + pad) / 5).ceil() * 5.0;
    return LineChart(
      duration: const Duration(milliseconds: 250),
      LineChartData(
        minX: 0,
        maxX: span <= 0 ? 1 : span,
        minY: minY,
        maxY: maxY,
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: (maxY - minY) > 40 ? 10 : 5,
          getDrawingHorizontalLine: (_) =>
              const FlLine(color: Color(0x14FFFFFF), strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              minIncluded: false,
              maxIncluded: false,
              getTitlesWidget: (v, _) => Text(
                v.fixed(0),
                style: TextStyle(fontSize: 10, color: muted),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 26,
              interval: (span / 3).clamp(1, 1000).toDouble(),
              getTitlesWidget: (v, _) => Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  DateFormat.MMMd().format(
                    v >= span - .001
                        ? end.subtract(const Duration(days: 1))
                        : start.add(Duration(minutes: (v * 1440).round())),
                  ),
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => duo(0xFF2E2E2E, 0xFFE3E7EC),
            tooltipBorderRadius: BorderRadius.circular(10),
            getTooltipItems: (touched) => [
              for (final spot in touched)
                () {
                  final d = devices[spot.barIndex];
                  final n = d.nights[spot.spotIndex];
                  return LineTooltipItem(
                    '${dataSourceName(d.source)}\n',
                    TextStyle(
                      color: hrvDeviceColor(d.source),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                    children: [
                      TextSpan(
                        text: '${spot.y.fixed(0)} ms',
                        style: TextStyle(
                          color: fjInk,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text:
                            '\n${DateFormat.MMMd().format(n.date)}'
                            '${n.coverage == null ? '' : ' · ${(n.coverage! * 100).round()} %'}',
                        style: TextStyle(color: fjInk54, fontSize: 10),
                      ),
                    ],
                  );
                }(),
            ],
          ),
        ),
        lineBarsData: [
          for (final d in devices)
            LineChartBarData(
              spots: [for (final n in d.nights) FlSpot(x(n.date), n.rmssd)],
              color: hrvDeviceColor(d.source),
              barWidth: 2,
              isCurved: true,
              curveSmoothness: .18,
              preventCurveOverShooting: true,
              // The estimate is drawn dashed.
              dashArray: d.estimated ? const [5, 4] : null,
              dotData: FlDotData(
                getDotPainter: (spot, _, _, i) => FlDotCirclePainter(
                  radius: 2.5,
                  // A night with few usable recordings is drawn faint.
                  color: hrvDeviceColor(d.source).withValues(
                    alpha: (d.nights[i].coverage ?? 1) < .5 ? .35 : 1,
                  ),
                  strokeWidth: 0,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
