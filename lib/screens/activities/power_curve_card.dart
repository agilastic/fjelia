import '../../theme/fjelia_style.dart';
import '../../l10n/l10n_ext.dart';

import 'package:fjelia_core/services/activity_metrics.dart'
    show fitCriticalPower;
import 'package:fjelia_core/services/best_efforts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/power_curve_provider.dart';
import 'load_visuals.dart';

const _thisYear = Color(0xFFB98CFF);

/// Best Power, Ride: hidden until a ride with power exists.
class PowerCurveCard extends ConsumerWidget {
  const PowerCurveCard({super.key, this.now});

  /// The year the curve is of (tests); today otherwise.
  final DateTime? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final curve = ref.watch(powerCurveProvider).valueOrNull;
    if (curve == null || curve.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;
    final year = (now ?? DateTime.now()).year;
    final cp = fitCriticalPower(curve.thisYear);
    final durations = [
      for (final d in powerCurveDurations)
        if (curve.thisYear.containsKey(d) || curve.lastYear.containsKey(d)) d,
    ];
    final axis = TextStyle(fontSize: 9, color: fjMuted);
    LineChartBarData line(Map<int, double> values, Color color) =>
        LineChartBarData(
          spots: [
            for (final (i, d) in durations.indexed)
              if (values[d] case final w?) FlSpot(i.toDouble(), w),
          ],
          color: color,
          barWidth: 2,
          isCurved: true,
          preventCurveOverShooting: true,
          dotData: const FlDotData(show: true),
        );
    return LoadCard(
      accent: const [_thisYear, Color(0xFF6E8BFF)],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            l10n.bestPowerRide,
            colors: const [_thisYear, Color(0xFF6E8BFF)],
          ),
          const SizedBox(height: 2),
          Text(l10n.bestPowerYears('$year', '${year - 1}'), style: loadCaption),
          const SizedBox(height: 12),
          SizedBox(
            height: 170,
            child: LineChart(
              duration: Duration.zero,
              LineChartData(
                gridData: FlGridData(
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: fjInk10, strokeWidth: 0.5),
                ),
                borderData: FlBorderData(show: false),
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (spots) => [
                      for (final s in spots)
                        LineTooltipItem(
                          '${curveDurationLabel(durations[s.x.round()])}  '
                          '${s.y.round()} W',
                          axis.copyWith(color: s.bar.color, fontSize: 11),
                        ),
                    ],
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 44,
                      getTitlesWidget: (y, meta) =>
                          y == meta.min || y == meta.max
                          ? const SizedBox.shrink()
                          : SideTitleWidget(
                              meta: meta,
                              child: Text('${y.round()} W', style: axis),
                            ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 18,
                      interval: durations.length > 8 ? 2 : 1,
                      getTitlesWidget: (x, meta) => SideTitleWidget(
                        meta: meta,
                        child: Text(
                          curveDurationLabel(durations[x.round()]),
                          style: axis,
                        ),
                      ),
                    ),
                  ),
                ),
                lineBarsData: [
                  line(curve.lastYear, fjInk30),
                  line(curve.thisYear, _thisYear),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _Key('$year', _thisYear),
              const SizedBox(width: 14),
              _Key('${year - 1}', fjInk30),
            ],
          ),
          if (cp != null) ...[
            const SizedBox(height: 8),
            Text(
              l10n.criticalPowerLine(
                '${cp.cp.round()}',
                (cp.wPrime / 1000).toStringAsFixed(1),
              ),
              style: TextStyle(fontSize: 13, color: fjMuted),
            ),
          ],
        ],
      ),
    );
  }
}

class _Key extends StatelessWidget {
  const _Key(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(width: 10, height: 3, color: color),
      const SizedBox(width: 5),
      Text(label, style: TextStyle(fontSize: 11, color: fjMuted)),
    ],
  );
}
