import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/synced_plan_followup.dart';
import 'database_provider.dart';
import 'day_data_provider.dart'
    show fullSyncListenerProvider, syncStatusListenerProvider;
import 'planner_providers.dart' show trainingPlanServiceProvider;
import 'workout_providers_provider.dart';

/// What follows changes made on a computer, nearby or through the relay:
/// the screens read again, and the watch calendars follow the sessions it
/// moved, edited or skipped (those [fromDevice] changed after log position
/// [afterSeq]).
void followComputerChanges(
  Ref ref,
  String fromDevice, {
  required int afterSeq,
}) {
  ref.read(syncStatusListenerProvider.notifier).state++;
  ref.read(fullSyncListenerProvider.notifier).state++;
  unawaited(
    SyncedPlanFollowUp(
      ref.read(databaseProvider),
      ref.read(trainingPlanServiceProvider),
      ref.read(workoutProvidersProvider),
    ).run(fromDevice, afterSeq: afterSeq),
  );
}
