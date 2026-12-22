import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/synced_plan_followup.dart';
import 'database_provider.dart';
import 'day_data_provider.dart'
    show fullSyncListenerProvider, syncStatusListenerProvider;
import 'planner_providers.dart' show trainingPlanServiceProvider;
import 'workout_providers_provider.dart';

final syncedPlanFollowUpProvider = Provider(
  (ref) => SyncedPlanFollowUp(
    ref.watch(databaseProvider),
    ref.watch(trainingPlanServiceProvider),
    ref.watch(workoutProvidersProvider),
  ),
);

void refreshComputerChanges(Ref ref) {
  ref.read(syncStatusListenerProvider.notifier).state++;
  ref.read(fullSyncListenerProvider.notifier).state++;
}

/// Relay deliveries supply their own checkpoint for each received envelope.
void followComputerChanges(
  Ref ref,
  String fromDevice, {
  required int afterSeq,
}) {
  refreshComputerChanges(ref);
  unawaited(
    ref.read(syncedPlanFollowUpProvider).run(fromDevice, afterSeq: afterSeq),
  );
}
