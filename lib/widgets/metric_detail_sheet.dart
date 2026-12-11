import '../l10n/l10n_ext.dart';

import 'package:fjelia_core/models/health_metric.dart';

import '../providers/metric_history_provider.dart';

export 'package:fjelia_core/models/health_metric.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/day_data_provider.dart';
import '../services/hilo_sleep_import.dart' show hiloSleepSource;
import 'app_widgets.dart';
import 'data_gap_card.dart';
import 'data_source_label.dart';
import 'device_nights_card.dart';
import 'hrv_finish_prompt.dart';
import '../screens/activities/load_visuals.dart';
import '../l10n/metric_text.dart';

class MetricDetailSheet extends ConsumerStatefulWidget {
  const MetricDetailSheet({super.key, required this.metric});
  final HealthMetric metric;
  static Future<void> show(BuildContext context, HealthMetric metric) =>
      showLoadSheet(
        context,
        MetricDetailSheet(metric: metric),
        height: metric.isBody ? .62 : .78,
      );
  @override
  ConsumerState<MetricDetailSheet> createState() => _MetricDetailState();
}

class _MetricDetailState extends ConsumerState<MetricDetailSheet> {
  int days = 14, offset = 0;
  @override
  void initState() {
    super.initState();
    if (widget.metric.isBody) {
      days =
          widget.metric == HealthMetric.muscle ||
              widget.metric == HealthMetric.bmi
          ? 90
          : 30;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = ref.watch(selectedDateProvider);
    final data = ref.watch(
      metricHistoryWindowProvider((
        metric: widget.metric,
        days: days,
        offset: offset,
        selected: selected,
      )),
    );
    return SheetPage(
      title: healthMetricLabel(context.l10n, widget.metric).toUpperCase(),
      showHeader: false,
      backgroundColor: panel,
      child: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => DataError(
          e,
          retry: () => ref.invalidate(metricHistoryProvider(widget.metric)),
        ),
        data: (window) {
          final start = window.start, end = window.end;
          final points = window.points, latest = window.latest;
          // A daily value is the selected day's own; an older one is never
          // shown as if it were that day's. Body measurements are taken now
          // and then, so their latest stands.
          final reason = offset == 0
              ? healthMetricGapReason(context.l10n, widget.metric)
              : null;
          final gap = reason != null && window.onSelectedDay == null;
          final shown = reason == null ? latest : window.onSelectedDay;
          final digits =
              widget.metric.isBody ||
                  [
                    HealthMetric.skinTemperature,
                    HealthMetric.respiration,
                    HealthMetric.sleep,
                  ].contains(widget.metric)
              ? 1
              : 0;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatPair(
                    healthMetricLabel(
                      context.l10n,
                      widget.metric,
                    ).toUpperCase(),
                    '${valueText(shown?.value, digits)} ${widget.metric.unit}',
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        context.l10n.daysDAvg(days),
                        style: TextStyle(color: muted, fontSize: 9),
                      ),
                      Text(
                        context.l10n.averageUnit(
                          valueText(window.average, 1),
                          widget.metric.unit,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.metric == HealthMetric.hrv
                            ? context.l10n.metricBaseline7
                            : widget.metric == HealthMetric.rhr
                            ? context.l10n.daysDAvg(30)
                            : context.l10n.allTime,
                        style: TextStyle(color: muted, fontSize: 9),
                      ),
                      Text(
                        context.l10n.baselineUnit(
                          valueText(window.baseline, 1),
                          widget.metric.unit,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (widget.metric == HealthMetric.hrv && shown != null)
                if (ref.watch(hrvNightSourceProvider(shown.at)).valueOrNull
                    case final String source)
                  Text(
                    source == hiloSleepSource
                        ? '${dataSourceName(source)} · ${context.l10n.estimated}'
                        : dataSourceName(source),
                    style: TextStyle(color: muted, fontSize: 10),
                  ),
              if (gap)
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: DataGapCard(
                    title: context.l10n.metricGapTitle(dayText(selected)),
                    reason: reason,
                    last: latest == null
                        ? null
                        : context.l10n.metricGapLast(
                            '${valueText(latest.value, digits)} ${widget.metric.unit}'
                                .trim(),
                            dayText(latest.at),
                          ),
                  ),
                ),
              if (healthMetricHint(context.l10n, widget.metric)
                  case final String hint)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, size: 12, color: muted),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          hint,
                          style: TextStyle(fontSize: 10, color: muted),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  for (final range in {
                    14: widget.metric.isBody
                        ? '14D'
                        : context.l10n.metricPeriodDays(14),
                    30: widget.metric.isBody
                        ? 'M'
                        : context.l10n.metricPeriodDays(30),
                    if (widget.metric.isBody) 90: 'Q',
                    if (widget.metric.isBody) 365: 'Y',
                  }.entries)
                    ChoiceChip(
                      label: Text(range.value),
                      selected: days == range.key,
                      onSelected: (_) => setState(() {
                        days = range.key;
                        offset = 0;
                      }),
                    ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    tooltip: context.l10n.previousPeriod,
                    onPressed: () => setState(() => offset += days),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Text(
                      offset == 0
                          ? days == 90
                                ? context.l10n.last3Months
                                : days == 365
                                ? context.l10n.lastYear
                                : context.l10n.lastDaysDays(days)
                          : '${dayText(start)} – ${dayText(DateTime(end.year, end.month, end.day - 1))}',
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.nextPeriod,
                    onPressed: offset == 0
                        ? null
                        : () => setState(
                            () => offset = (offset - days).clamp(0, 100000),
                          ),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
              // Night HRV and resting heart rate: one chart, a line per
              // device, each compared only with itself.
              if (widget.metric == HealthMetric.hrv) ...[
                DeviceNightsCard.hrv(
                  start: start,
                  end: end,
                  title: context.l10n.hrvByDeviceTitle,
                  note: context.l10n.hrvByDeviceNote,
                  emptyText: context.l10n.noHrvReadingsInThis,
                ),
                const HrvFinishPrompt(),
              ] else if (widget.metric == HealthMetric.rhr) ...[
                DeviceNightsCard.restingHr(
                  start: start,
                  end: end,
                  title: context.l10n.rhrByDeviceTitle,
                  note: context.l10n.rhrByDeviceNote,
                  emptyText: context.l10n.noRhrReadingsInThis,
                ),
              ] else ...[
                HistoryChart(
                  points: points,
                  bars: widget.metric == HealthMetric.steps,
                  minY: window.range.minimum,
                  maxY: window.range.maximum,
                  color: widget.metric.isBody
                      ? const Color(0xFF7D8CFF)
                      : Colors.lightBlue,
                  referenceLine: widget.metric.isBody ? null : window.average,
                  height: 240,
                ),
                if (!widget.metric.isBody)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: LoadLegend(
                      context.l10n.metricAvgLegend(days),
                      mint,
                      line: true,
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
