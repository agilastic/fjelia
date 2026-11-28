import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fjelia_views/coach/upcoming_plan.dart';

import 'day_data_provider.dart';
import 'database_provider.dart';
import 'planner_providers.dart';

export 'package:fjelia_views/coach/upcoming_plan.dart';

final upcomingPlanProvider = FutureProvider<List<UpcomingPlanEntry>>((
  ref,
) async {
  final sessions = ref.watch(upcomingSessionsProvider.future);
  final workouts = ref.watch(scheduledWorkoutsProvider.future);
  final reasons = ref.watch(sessionSkipReasonsProvider.future);
  final merged = mergeUpcomingPlan(
    await sessions,
    await workouts,
    skipReasons: await reasons,
  );
  // What was done today shows against what was planned for today; read again
  // when a sync brings new activities.
  ref.watch(syncStatusListenerProvider);
  return markDoneToday(ref.watch(databaseProvider), merged);
});
