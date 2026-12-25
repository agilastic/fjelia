import 'package:flutter/material.dart' show DateUtils;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart' show TrainingSession;
import '../theme/activity_colors.dart';
import 'planner_providers.dart';

/// Whether a planned session can be recorded here with its steps: outdoors
/// with the phone, indoors on a Bluetooth machine.
bool canRecordPlanned(TrainingSession s) => switch (activityKind(s.sport)) {
  ActivityKind.running || ActivityKind.cycling => true,
  ActivityKind.walking => !s.indoor,
  ActivityKind.rowing => s.indoor,
  _ => false,
};

/// Today's planned runs, rides and walks that still have to be done.
final plannedTodayProvider = FutureProvider.autoDispose<List<TrainingSession>>((
  ref,
) async {
  final now = DateTime.now();
  return [
    for (final s in await ref.watch(upcomingSessionsProvider.future))
      if (DateUtils.isSameDay(s.sessionDate, now) &&
          s.status != 'skipped' &&
          s.stepsJson != null &&
          canRecordPlanned(s))
        s,
  ];
});
