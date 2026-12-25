import 'package:fjelia_core/services/strength/strength_templates.dart';
import 'package:flutter/material.dart' show DateUtils;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart' show TrainingSession;
import '../models/strength_workout.dart';
import '../services/strength/strength_repository.dart';
import 'planner_providers.dart';
import 'strength_provider.dart';

/// A strength session of the plan, ready for gym mode.
typedef PlannedStrength = ({
  TrainingSession session,
  StrengthPlanOwner owner,
  StrengthWorkoutPlan plan,

  /// Null while the plan is still the built-in template.
  StoredStrengthPlan? stored,

  /// Left open: to go on with.
  bool started,
});

/// Today's planned strength sessions; without one the next within a week.
/// Only those with exercises.
final plannedStrengthProvider =
    FutureProvider.autoDispose<List<PlannedStrength>>((ref) async {
      final sessions = await ref.watch(upcomingSessionsProvider.future);
      final today = DateUtils.dateOnly(DateTime.now());
      final until = DateUtils.addDaysToDate(today, 7);
      final out = <PlannedStrength>[];
      for (final s in sessions) {
        if (!isStrengthSport(s.sport) ||
            s.status == 'skipped' ||
            !s.sessionDate.isBefore(until)) {
          continue;
        }
        final isToday = DateUtils.isSameDay(s.sessionDate, today);
        if (!isToday && out.isNotEmpty) break;
        final owner = StrengthPlanOwner.session(s.id);
        final StoredStrengthPlan? stored;
        try {
          stored = await ref.watch(strengthPlanProvider(owner).future);
        } on StrengthUnreadableException {
          // Its own sheet says so.
          continue;
        }
        final plan =
            stored?.plan ??
            bundledStrengthPlanFor(
              subType: s.subType,
              sessionNotes: s.sessionNotes,
            );
        if (plan == null || plan.isEmpty) continue;
        final live = await ref.watch(strengthLiveSessionProvider(owner).future);
        out.add((
          session: s,
          owner: owner,
          plan: plan,
          stored: stored,
          started: live != null,
        ));
        if (!isToday) break;
      }
      return out;
    });
