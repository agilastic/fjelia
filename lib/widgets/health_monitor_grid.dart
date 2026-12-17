import '../theme/fjelia_style.dart';
import '../l10n/l10n_ext.dart';

import 'dart:math' as math;

import '../providers/health_monitor_alerts_provider.dart';
import '../providers/health_monitor_trends_provider.dart';

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fjelia_core/models/scores.dart';

import '../providers/day_data_provider.dart';
import '../providers/visibility_provider.dart';
import 'app_widgets.dart';
import 'data_source_label.dart';
import 'metric_card.dart';
import 'metric_detail_sheet.dart';
import '../l10n/metric_text.dart';

class HealthMonitorGrid extends ConsumerWidget {
  const HealthMonitorGrid({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(selectedDateProvider),
        h = ref.watch(hrvForDateProvider(date)).valueOrNull,
        w = ref.watch(wellnessForDateProvider(date)).valueOrNull;
    final vis = ref.watch(healthMonitorVisibilityProvider).valueOrNull ?? {};
    final alerts =
        ref.watch(healthMonitorAlertsProvider(date)).valueOrNull ??
        <HealthMetric>{};
    final trends = ref.watch(healthMonitorTrendsProvider(date));
    // The leading source per metric, shown small under the value. Only the
    // device name, never a second device's value.
    final sources =
        ref.watch(healthMonitorSourcesProvider(date)).valueOrNull ?? const {};
    final sleepScore = ref.watch(dayScoresProvider(date)).valueOrNull?.sleep;
    final need = sleepScore?.need;
    final values = <String, (HealthMetric, num?, String)>{
      'rhr': (HealthMetric.rhr, h?.restingHeartRate, 'bpm'),
      'hrv': (HealthMetric.hrv, h?.hrvLastNight, 'ms'),
      'spo2': (HealthMetric.spo2, h?.spo2, '%'),
      'resp': (HealthMetric.respiration, h?.respirationRate, 'rpm'),
      'stress': (HealthMetric.stress, h?.stressLevel, '/100'),
      'skin_temp': (HealthMetric.skinTemperature, h?.skinTempDelta, '°C'),
      'steps': (HealthMetric.steps, w?.steps, 'steps'),
      'sleep': (
        HealthMetric.sleep,
        need == null ? null : need.inMinutes / 60,
        '',
      ),
    };
    return SectionCard(
      title: context.l10n.healthMonitor,
      accent: const [Color(0xFF3EE0FF), mint],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(11) / 11;
          final columns = constraints.maxWidth < 240 || textScale >= 1.3
              ? 1
              : 2;
          // Without frames the gap is what parts the columns: a tile's
          // arrows kept clear of its neighbour (17 Dec 2026).
          const gap = 28.0;
          final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
          final height = math.max(
            columns == 2 ? width / 2.05 : 0.0,
            // Room for the readable text sizes (theme/readable_text.dart).
            98.0 * math.max(1.0, textScale),
          );
          return Wrap(
            spacing: gap,
            runSpacing: 8,
            children: [
              for (final e in values.entries)
                if (vis[e.key] ?? true)
                  SizedBox(
                    width: width,
                    height: height,
                    child: MetricCard(
                      label: healthMetricLabel(context.l10n, e.value.$1),
                      highlighted: alerts.contains(e.value.$1),
                      icon: switch (e.key) {
                        'hrv' => Icons.show_chart,
                        'spo2' => Icons.air,
                        'resp' => Icons.waves,
                        'stress' => Icons.psychology_outlined,
                        'skin_temp' => Icons.thermostat,
                        'steps' => Icons.directions_walk,
                        'sleep' => Icons.bedtime_outlined,
                        _ => Icons.favorite_border,
                      },
                      accent: switch (e.key) {
                        'rhr' => const Color(0xFFFF5A7A),
                        'hrv' => mint,
                        'spo2' => const Color(0xFF3EE0FF),
                        'resp' => const Color(0xFF6FA8FF),
                        'stress' => const Color(0xFFFFB13D),
                        'skin_temp' => const Color(0xFFFF8A4D),
                        'steps' => const Color(0xFFC6FF4D),
                        _ => const Color(0xFF9D7BFF),
                      },
                      showTrend: e.key != 'sleep' && e.key != 'steps',
                      trendDelta: switch (e.key) {
                        'rhr' => trends.rhr,
                        'hrv' => trends.hrv,
                        'spo2' => trends.spo2,
                        'resp' => trends.resp,
                        'stress' => trends.stress,
                        'skin_temp' => trends.skinTemp,
                        _ => null,
                      },
                      higherIsBetter: const {'hrv', 'spo2'}.contains(e.key),
                      deviationIsBad: e.key == 'skin_temp',
                      // Small line under the value: the source device only, no
                      // second value. Sleep and steps keep their own note.
                      helper: e.value.$2 == null
                          ? context.l10n.metricNoReading
                          : e.key == 'sleep'
                          ? sleepScore?.needSource ==
                                    SleepNeedSource.deviceEstimate
                                ? context.l10n.sleepDeviceEstimate
                                : context.l10n.sleepReference
                          : e.key == 'steps'
                          ? _sourceName(sources['steps']) ??
                                context.l10n.metricStepGoal
                          : _sourceName(sources[e.key]) ??
                                context.l10n.metricNoReading,
                      value: e.key == 'sleep' && need != null
                          ? '${need.inHours}h ${(need.inMinutes % 60).toString().padLeft(2, '0')}min'
                          // Skin temperature is a shift from the baseline:
                          // a rise carries its sign.
                          : '${e.key == 'skin_temp' && (e.value.$2 ?? 0) >= .05 ? '+' : ''}'
                                '${valueText(e.value.$2, e.key == 'resp' || e.key == 'skin_temp' || e.key == 'sleep' ? 1 : 0)}',
                      unit: e.key == 'steps'
                          ? context.l10n.unitSteps
                          : e.value.$3,
                      color: fjInk,
                      onTap: () => MetricDetailSheet.show(context, e.value.$1),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

/// The device name for a stored source, or null when there is none.
String? _sourceName(String? source) =>
    source == null ? null : dataSourceName(source);
