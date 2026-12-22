import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/hr_zone_history.dart' show autoAdjustMaxHr, zoneFamily;
import 'database_provider.dart';
import 'user_profile_provider.dart';

/// The maximum heart rate of running and cycling Auto-adjust builds zones
/// from: fjelia_views' autoAdjustMaxHr over the last 180 days.
class HrAutoAdjustSuggestion {
  const HrAutoAdjustSuggestion({this.runningMaxHr, this.cyclingMaxHr});

  final int? runningMaxHr;
  final int? cyclingMaxHr;
}

final hrAutoAdjustProvider = FutureProvider<HrAutoAdjustSuggestion?>((
  ref,
) async {
  final db = ref.read(databaseProvider);
  final profile = ref.watch(userProfileProvider).valueOrNull;
  final activities = await db.activitiesWithoutSeries(
    from: DateTime.now().subtract(const Duration(days: 180)),
  );
  Iterable<double> maxes(String family) => [
    for (final a in activities)
      if (zoneFamily(a.type) == family) ?a.maxHeartRate,
  ];
  final max = autoAdjustMaxHr(
    runMaxes: maxes('running'),
    rideMaxes: maxes('cycling'),
    estimate: profile?.maxHrEstimate,
  );
  if (max.running == null && max.cycling == null) return null;
  return HrAutoAdjustSuggestion(
    runningMaxHr: max.running,
    cyclingMaxHr: max.cycling,
  );
});
