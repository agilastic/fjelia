import '../../theme/fjelia_style.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/activity_history_provider.dart';

import 'package:flutter/material.dart';

import '../../l10n/load_text.dart';
import '../planner/plan_week_agenda.dart' show sportLabel;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/day_data_provider.dart';
import '../../db/database.dart';
import '../../widgets/app_widgets.dart';
import '../ai_coach/ai_coach_screen.dart';
import 'activities_screen.dart';
import 'load_visuals.dart';
import '../../theme/activity_colors.dart' show activitySportIcon;
import 'package:fjelia_core/models/week_progress.dart';
import 'package:fjelia_core/utils/week.dart';
import '../../providers/week_start_provider.dart';

class WeeklyLoadCard extends ConsumerStatefulWidget {
  const WeeklyLoadCard({super.key});
  @override
  ConsumerState<WeeklyLoadCard> createState() => _WeeklyLoadState();
}

class _WeeklyLoadState extends ConsumerState<WeeklyLoadCard> {
  String metric = 'Load';
  @override
  Widget build(BuildContext context) {
    final rows = ref.watch(loadActivitiesProvider).valueOrNull ?? [];
    final date = ref.watch(selectedDateProvider);
    final mondayFirst = ref.watch(weekStartsOnMondayProvider);
    final monday = weekStartOf(date, mondayFirst: mondayFirst);
    final priorMonday = DateTime(monday.year, monday.month, monday.day - 7);
    final weeks = {
      for (var i = 11; i >= 0; i--)
        DateTime(monday.year, monday.month, monday.day - i * 7): 0.0,
    };
    final sports = <String, List<double>>{};
    final progress = WeekProgress(weekStart: monday, now: DateTime.now());
    double current = 0, previous = 0, previousComparable = 0;
    double value(ActivityRecord a) => switch (metric) {
      'Time' => a.durationSeconds / 3600,
      'Distance' => (a.distanceMeters ?? 0) / 1000,
      _ => activityLoad(a),
    };
    for (final a in rows) {
      final week = weekStartOf(a.startDate.toLocal(), mondayFirst: mondayFirst);
      if (weeks.containsKey(week)) weeks[week] = weeks[week]! + value(a);
      if (week != monday && week != priorMonday) continue;
      final load = activityLoad(a), index = week == monday ? 0 : 1;
      (sports[a.type] ??= [0, 0])[index] += load;
      if (index == 0) {
        current += load;
      } else {
        previous += load;
        // A running week is compared with the same span of the week before.
        if (a.startDate.isBefore(progress.previousCutoff)) {
          previousComparable += load;
        }
      }
    }
    final change = previousComparable > 0
        ? (current - previousComparable) / previousComparable * 100
        : null;
    final limit = previous * 1.1;
    return LoadCard(
      title: context.l10n.weeklyTrainingLoad2,
      accent: const [Color(0xFFFFB13D), Color(0xFFFFE066)],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            weeklyLoadText(
              context.l10n,
              weeklyLoadSummary(
                weekNumber: loadWeekNumber(monday, mondayFirst: mondayFirst),
                current: current,
                previousComparable: previousComparable,
                progress: progress,
              ),
            ),
            style: TextStyle(fontSize: 12, color: fjInk70),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FigureLabel(
                      progress.inProgress
                          ? context.l10n.thisWeekSoFar
                          : context.l10n.week2,
                    ),
                    const SizedBox(height: 4),
                    KeyFigure.hero(
                      valueText(current),
                      unit: context.l10n.loadPoints,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (change != null) ...[
                    StatusWord(
                      '${change > 0 ? '+' : ''}${change.round()}%',
                      color: current > limit ? const Color(0xFFFFB13D) : mint,
                    ),
                    const SizedBox(height: 8),
                  ],
                  FigureLabel(context.l10n.prevWeek),
                  const SizedBox(height: 4),
                  KeyFigure(valueText(previous), color: fjInk70),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: limit > 0 ? (current / limit).clamp(0, 1) : 0,
            color: current > limit ? loadOrange : mint,
            backgroundColor: fjInk.withValues(alpha: .045),
            minHeight: 6,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 8),
          if (previous > 0)
            Row(
              children: [
                Icon(
                  current <= limit
                      ? Icons.check_circle_outline
                      : Icons.warning_amber,
                  size: 12,
                  color: current <= limit ? mint : loadOrange,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    current <= limit
                        ? context.l10n.loadRemainingToMax(
                            '${valueText(limit - current)} ${context.l10n.loadPoints}',
                          )
                        : context.l10n.loadAboveMax(
                            '${valueText(current - limit)} ${context.l10n.loadPoints}',
                          ),
                    style: TextStyle(
                      fontSize: 10,
                      color: current <= limit ? mint : loadOrange,
                    ),
                  ),
                ),
              ],
            ),
          Divider(height: 30, color: fjInk10),
          Text(context.l10n.bySport, style: loadLabel),
          const SizedBox(height: 5),
          for (final e in sports.entries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Icon(
                    activitySportIcon(e.key),
                    size: 16,
                    color: duo(0xFFBBBBBB, 0xFF4B5563),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      sportLabel(e.key),
                      style: TextStyle(fontSize: 14, color: fjInk),
                    ),
                  ),
                  Text(
                    valueText(e.value[0]),
                    style: TextStyle(color: fjInk, fontSize: 13),
                  ),
                  if (e.value[1] > 0)
                    Padding(
                      padding: EdgeInsets.only(left: 6),
                      child: LoadBadge(
                        '${((e.value[0] - e.value[1]) / e.value[1] * 100).round()}%',
                        color: loadBlue,
                        fontSize: 9,
                      ),
                    ),
                ],
              ),
            ),
          if (sports.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                context.l10n.noActivitiesThisWeek,
                style: loadCaption,
              ),
            ),
          Divider(height: 28, color: fjInk10),
          LayoutBuilder(
            builder: (context, constraints) => Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: 8,
              spacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(context.l10n.t12WeekHistory, style: loadLabel),
                LoadRange(
                  // Fixed identifiers; only the text is translated (#5).
                  labels: const ['Load', 'Time', 'Distance'],
                  display: {
                    'Load': context.l10n.loadMetric,
                    'Time': context.l10n.time,
                    'Distance': context.l10n.distance,
                  },
                  selected: metric,
                  segmented: true,
                  onChanged: (m) => setState(() => metric = m),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            children: [
              LoadLegend(
                context.l10n.loadLimitLegend,
                Colors.amber,
                line: true,
              ),
              LoadLegend(
                progress.inProgress
                    ? context.l10n.loadThisWeekSoFar
                    : context.l10n.loadSelectedWeek,
                mint,
              ),
            ],
          ),
          const SizedBox(height: 10),
          LoadWeekBars(
            dates: weeks.keys.toList(),
            values: weeks.values.toList(),
            weekNumbers: true,
            limit: true,
            mondayFirst: mondayFirst,
            inProgressLast: progress.inProgress,
            unit: switch (metric) {
              'Time' => ' h',
              'Distance' => ' km',
              _ => ' ${context.l10n.loadPoints}',
            },
          ),
          if (current > 0 || previous > 0)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: mint,
                  padding: const EdgeInsets.only(top: 8),
                ),
                icon: const Icon(Icons.chat_bubble_outline, size: 16),
                label: Text(
                  change != null && change < 0
                      ? 'What explains this drop?'
                      : context.l10n.whatExplainsThisRise,
                ),
                onPressed: () => openCoachTab(
                  context,
                  prompt:
                      'My training load this week is ${valueText(current)} points'
                      '${progress.inProgress ? ' so far' : ''}, last week it was '
                      '${valueText(previous)}'
                      '${change == null ? '' : ' (${change.round()}% against the same point of last week)'}. '
                      '${change != null && change < 0 ? context.l10n.whatExplainsThisDrop : context.l10n.whatExplainsThisRise2}, '
                      'and which sessions drove it?',
                ),
              ),
            ),
        ],
      ),
    );
  }
}

String sportName(String type) => type
    .split('_')
    .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
    .join(' ');
