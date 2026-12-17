import '../../db/database.dart' show Absence;
import '../../providers/plan_schedule_provider.dart' show absencesProvider;
import '../../services/absence_service.dart' show absenceOn;
import '../../widgets/absence_sheet.dart' show absenceColor, absenceIcon;
import '../../theme/fjelia_style.dart';
import '../../l10n/formats.dart';
import '../../l10n/l10n_ext.dart';
import '../../l10n/plan_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../providers/day_data_provider.dart';
import '../../providers/plan_week_provider.dart';
import '../../providers/upcoming_plan_provider.dart' show PlanCompletionMatch;
import '../../theme/activity_colors.dart';
import '../../widgets/app_widgets.dart';
import '../strain/activity_detail_sheet.dart';
import '../activities/workout_detail_sheet.dart';
import 'plan_session_sheet.dart';

const _divider = Color(0x14FFFFFF);

/// The week at a glance: one row per day with what is planned, what was done
/// and what was dropped, and the planned total at the bottom.
class PlanWeekAgenda extends ConsumerWidget {
  const PlanWeekAgenda({super.key, required this.mondayFirst});
  final bool mondayFirst;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedDateProvider);
    final start = weekStartFor(selected, mondayFirst: mondayFirst);
    final week = ref.watch(planWeekProvider(start));
    void shift(int days) => ref.read(selectedDateProvider.notifier).state =
        DateTime(selected.year, selected.month, selected.day + days);
    final end = DateTime(start.year, start.month, start.day + 6);
    final now = DateTime.now();
    final thisWeek = weekStartFor(now, mondayFirst: mondayFirst) == start;
    final range = start.month == end.month
        ? '${start.day}–${DateFormat.MMMd().format(end)}'
        : '${DateFormat.MMMd().format(start)} – ${DateFormat.MMMd().format(end)}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: context.l10n.previousWeek,
              onPressed: () => shift(-7),
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: Column(
                children: [
                  Text(
                    range,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (!thisWeek)
                    GestureDetector(
                      onTap: () =>
                          ref.read(selectedDateProvider.notifier).state =
                              DateTime(now.year, now.month, now.day),
                      child: Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Text(
                          context.l10n.backToThisWeek,
                          style: TextStyle(fontSize: 11, color: mint),
                        ),
                      ),
                    )
                  else
                    Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Text(
                        context.l10n.thisWeek,
                        style: TextStyle(fontSize: 11, color: muted),
                      ),
                    ),
                ],
              ),
            ),
            IconButton(
              tooltip: context.l10n.nextWeek,
              onPressed: () => shift(7),
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
        const SizedBox(height: 8),
        week.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => DataError(
            e,
            retry: () => ref.invalidate(planWeekProvider(start)),
          ),
          data: (w) => _WeekTable(
            week: w,
            absences:
                ref.watch(absencesProvider).valueOrNull ?? const <Absence>[],
          ),
        ),
      ],
    );
  }
}

class _WeekTable extends StatelessWidget {
  const _WeekTable({required this.week, this.absences = const []});
  final PlanWeek week;
  final List<Absence> absences;

  @override
  Widget build(BuildContext context) {
    final planned = week.plannedMinutes, done = week.doneMinutes;
    final progress = planned == 0 ? 0.0 : (done / planned).clamp(0.0, 1.0);
    // No box around the week (17 Dec 2026): its rows on the page, lines
    // between them.
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: _divider)),
      ),
      child: Column(
        children: [
          // How far the week is: done against planned, at a glance.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: 6,
                  children: [
                    Text(
                      planDuration(done),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        planned > 0
                            ? context.l10n.weekOfPlanned(planDuration(planned))
                            : context.l10n.weekDoneNothingPlanned,
                        style: TextStyle(fontSize: 13, color: muted),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Stack(
                    children: [
                      Container(height: 6, color: fjInk10),
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          height: 6,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [mint, Color(0xFF4FC3F7)],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: _divider),
          for (var i = 0; i < week.days.length; i++) ...[
            _DayRow(
              day: week.days[i],
              absence: absenceOn(absences, week.days[i].date),
            ),
            if (i < week.days.length - 1)
              const Divider(height: 1, thickness: 1, color: _divider),
          ],
        ],
      ),
    );
  }
}

String sportLabel(String sport) => switch (activityKind(sport)) {
  ActivityKind.running => tr.running,
  ActivityKind.cycling => tr.cycling,
  ActivityKind.swimming => tr.swimming,
  ActivityKind.strength => tr.strength,
  ActivityKind.rowing => tr.rowing,
  ActivityKind.hiking => tr.hiking,
  ActivityKind.walking => tr.walking,
  ActivityKind.yoga => tr.yoga,
  ActivityKind.other =>
    sport.isEmpty
        ? tr.workout
        : '${sport[0].toUpperCase()}${sport.substring(1).replaceAll('_', ' ')}',
};

class _DayRow extends StatelessWidget {
  const _DayRow({required this.day, this.absence});
  final PlanWeekDay day;

  /// The athlete's absence on this day: it says so instead of a rest day.
  final Absence? absence;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today =
        day.date.year == now.year &&
        day.date.month == now.month &&
        day.date.day == now.day;
    final first = day.rest ? null : day.items.first;
    final away = absence;
    final stripe = away != null
        ? fjAccent(absenceColor(away.kind))
        : first == null
        ? Colors.transparent
        : first.state == PlanWeekState.skipped ||
              first.state == PlanWeekState.missed
        ? fjInk24
        : completedActivityColor(first.sport);
    return Container(
      decoration: BoxDecoration(
        color: today ? mint.withValues(alpha: .06) : null,
        border: Border(left: BorderSide(color: stripe, width: 3)),
      ),
      padding: const EdgeInsets.fromLTRB(13, 6, 16, 6),
      constraints: const BoxConstraints(minHeight: 60),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat.E().format(day.date),
                  style: TextStyle(
                    fontSize: 13,
                    color: today ? mint : muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                if (today)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: mint.withValues(alpha: .18),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // One line however large the text: it shrinks to fit
                    // ("HEUT / E" wrapped before).
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        context.l10n.today2,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 8,
                          color: mint,
                          fontWeight: FontWeight.w800,
                          letterSpacing: .5,
                        ),
                      ),
                    ),
                  )
                else
                  Text(
                    context.l10n.day(day.date.day),
                    style: TextStyle(fontSize: 11, color: fjInk38),
                  ),
              ],
            ),
          ),
          Expanded(
            child: away != null
                ? Column(
                    children: [
                      _Line(
                        icon: absenceIcon(away.kind),
                        color: fjAccent(absenceColor(away.kind)),
                        label: absenceKindLabel(context.l10n, away.kind),
                        trailing: '',
                        dim: true,
                      ),
                      if (!day.rest)
                        for (final item in day.items) _ItemLine(item: item),
                    ],
                  )
                : day.rest
                ? _Line(
                    icon: Icons.bedtime_outlined,
                    color: fjInk38,
                    label: context.l10n.restDay,
                    trailing: '—',
                    dim: true,
                  )
                : Column(
                    children: [
                      for (final item in day.items) _ItemLine(item: item),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _ItemLine extends StatelessWidget {
  const _ItemLine({required this.item});
  final PlanWeekItem item;

  @override
  Widget build(BuildContext context) {
    final state = item.state;
    final skipped = state == PlanWeekState.skipped;
    final missed = state == PlanWeekState.missed;
    final done = state == PlanWeekState.done;
    VoidCallback? viewPlan;
    if (item.session != null) {
      viewPlan = () =>
          showAppSheet(context, PlanSessionSheet(session: item.session!));
    } else if (item.workout != null) {
      viewPlan = () =>
          showAppSheet(context, WorkoutDetailSheet(workout: item.workout!));
    }
    final phase = item.session?.phase;
    final line = InkWell(
      onTap: item.activity != null
          ? () => showAppSheet(
              context,
              ActivityDetailSheet(activity: item.activity!),
            )
          : viewPlan,
      borderRadius: BorderRadius.circular(10),
      child: _Line(
        icon: activitySportIcon(item.sport),
        color: skipped || missed ? fjInk38 : completedActivityColor(item.sport),
        label: sportLabel(item.sport),
        badge: done
            ? context.l10n.done2
            : skipped
            ? context.l10n.skipped2
            : missed
            ? context.l10n.notRecorded2
            : context.l10n.planned,
        secondaryBadge: done && !item.hasPlan ? context.l10n.extra : null,
        badgeTooltip: switch (item.completionMatch) {
          PlanCompletionMatch.activityLink =>
            context.l10n.recordedActivityLinkedToThis,
          PlanCompletionMatch.recordedStart =>
            context.l10n.matchedToTheRecordedWorkout,
          PlanCompletionMatch.workoutName || PlanCompletionMatch.activityName =>
            context.l10n.matchedByWorkoutNameSport,
          PlanCompletionMatch.duration => context.l10n.matchedBySportDateAnd,
          null => null,
        },
        badgeColor: skipped
            ? Colors.orangeAccent
            : done
            ? mint
            : plannedActivityColor(phase),
        detail: skipped
            ? (item.skipReason == null
                  ? context.l10n.skipped
                  : skipReasonLabel(context.l10n, item.skipReason!))
            : missed
            ? context.l10n.notRecorded
            : item.title,
        trailing: item.minutes == null ? '—' : planDuration(item.minutes!),
        dim: skipped || missed,
        struck: skipped,
        done: done,
      ),
    );
    if (!done || !item.hasPlan) return line;
    // Done as planned: the plan stays visible, struck through, above what
    // was really done.
    final planned = item.plannedMinutes;
    return Column(
      children: [
        InkWell(
          onTap: viewPlan,
          borderRadius: BorderRadius.circular(10),
          child: _Line(
            icon: activitySportIcon(item.plannedSport),
            color: fjInk38,
            label: sportLabel(item.plannedSport),
            detail: item.plannedTitle,
            trailing: planned == null ? '—' : planDuration(planned),
            dim: true,
            struck: true,
          ),
        ),
        line,
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.icon,
    required this.color,
    required this.label,
    required this.trailing,
    this.detail,
    this.badge,
    this.secondaryBadge,
    this.badgeTooltip,
    this.badgeColor,
    this.dim = false,
    this.struck = false,
    this.done = false,
  });
  final IconData icon;
  final Color color;
  final String label, trailing;
  final String? detail, badge, secondaryBadge, badgeTooltip;
  final Color? badgeColor;
  Color get _badgeColor => badgeColor ?? muted;
  final bool dim, struck, done;

  @override
  Widget build(BuildContext context) {
    final text = dim ? fjInk38 : fjInk;
    Widget statusBadge(String value, Color color) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        value,
        style: TextStyle(
          fontSize: 8,
          color: color,
          fontWeight: FontWeight.w800,
          letterSpacing: .4,
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 3,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        color: text,
                        fontWeight: FontWeight.w600,
                        decoration: struck ? TextDecoration.lineThrough : null,
                        decorationColor: fjInk38,
                      ),
                    ),
                    if (badge != null)
                      Tooltip(
                        message: badgeTooltip ?? badge!,
                        child: statusBadge(badge!, _badgeColor),
                      ),
                    if (secondaryBadge != null)
                      statusBadge(secondaryBadge!, muted),
                  ],
                ),
                if (detail != null && detail!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      detail!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: fjInk54,
                        decoration: struck ? TextDecoration.lineThrough : null,
                        decorationColor: fjInk38,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (done) ...[
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: mint,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    trailing,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: done ? mint : (dim ? fjInk38 : fjInk70),
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
