import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../models/strength_workout.dart';
import '../../providers/planned_strength_provider.dart';
import '../../providers/planner_providers.dart' show upcomingSessionsProvider;
import '../../providers/strength_provider.dart';
import '../../services/strength/strength_repository.dart';
import '../../services/strength/strength_statistics.dart';
import '../../theme/activity_colors.dart';
import '../../widgets/app_widgets.dart';
import '../../widgets/strength_demo.dart';
import 'strength_focus_screen.dart';

/// Opens gym mode, resuming an unfinished workout of this plan. A plan
/// shown from a template is saved for this workout first, so the
/// comparison names a revision.
Future<void> openPlannedStrength(
  BuildContext context,
  WidgetRef ref, {
  required StrengthPlanOwner owner,
  required StrengthWorkoutPlan plan,
  StoredStrengthPlan? stored,
}) async {
  final repo = ref.read(strengthRepositoryProvider);
  var live = await repo.openLiveSession(owner);
  if (live == null) {
    final saved =
        stored ?? await repo.savePlan(owner, plan, expectedRevision: 0);
    live = await repo.startLiveSession(
      stored: saved,
      title: plan.title ?? tr.strengthTraining,
    );
  }
  final started = await repo.activityStart(live.activityId) ?? DateTime.now();
  if (!context.mounted) return;
  final container = ProviderScope.containerOf(context);
  await showAppSheet<bool>(
    context,
    StrengthFocusScreen(
      initial: live,
      startedAt: started,
      sessionId: owner.kind == 'session' ? owner.key : null,
    ),
  );
  invalidateStrength(container.invalidate);
}

/// The plan's strength workout on the start screen: what it holds, and one
/// tap into gym mode. Nothing without one.
class PlannedStrengthStart extends ConsumerWidget {
  const PlannedStrengthStart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planned =
        ref.watch(plannedStrengthProvider).valueOrNull ??
        const <PlannedStrength>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final p in planned)
          Padding(padding: const EdgeInsets.only(bottom: 16), child: _Card(p)),
      ],
    );
  }
}

class _Card extends ConsumerWidget {
  const _Card(this.planned);
  final PlannedStrength planned;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final p = planned, summary = summarisePlan(p.plan);
    final minutes = summary.duration == null
        ? p.session.plannedDurationMin
        : (summary.duration!.maxSeconds / 60).round();
    final shown = [
      for (final e in p.plan.exercises)
        if (StrengthExerciseDemo.has(e.variantId)) e,
    ];
    return Container(
      key: ValueKey('planned-strength-${p.session.id}'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: strengthColor.withValues(alpha: .45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${dayHeading(context, p.session.sessionDate)} · ${l.statusPlanned}'
                .toUpperCase(),
            style: const TextStyle(
              color: strengthColor,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: .8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            p.plan.title ?? p.session.title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            [
              l.txPlanSummary('${summary.exercises}', '${summary.workingSets}'),
              if (minutes > 0) '~$minutes min',
            ].join(' · '),
            style: TextStyle(color: muted, fontSize: 12),
          ),
          if (shown.isNotEmpty) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 64,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: shown.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) => StrengthThumbnail(
                  variantId: shown[i].variantId,
                  name: shown[i].name,
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          FilledButton.icon(
            key: const ValueKey('planned-strength-start'),
            style: FilledButton.styleFrom(
              backgroundColor: strengthColor,
              foregroundColor: Colors.black,
              minimumSize: const Size(0, 52),
            ),
            onPressed: () => runUiAction(context, () async {
              final container = ProviderScope.containerOf(context);
              await openPlannedStrength(
                context,
                ref,
                owner: p.owner,
                plan: p.plan,
                stored: p.stored,
              );
              // It may have completed the session.
              container.invalidate(upcomingSessionsProvider);
            }),
            icon: const Icon(Icons.fitness_center, size: 20),
            label: Text(p.started ? l.resumeWorkout : l.plusStartWorkout),
          ),
        ],
      ),
    );
  }
}
