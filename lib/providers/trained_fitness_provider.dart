import 'package:fjelia_views/fjelia_views.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database_provider.dart';
import 'day_data_provider.dart' show syncStatusListenerProvider;
import 'user_profile_provider.dart';

/// Fjelia's own VO2max after each session, oldest first, as stored.
final vo2maxHistoryProvider = FutureProvider.autoDispose
    .family<List<Vo2maxPoint>, Vo2Sport>((ref, sport) {
      ref.watch(syncStatusListenerProvider);
      return vo2maxHistory(ref.watch(databaseProvider), sport);
    });

/// LT1 and LT2 as all the training shows them, by `ThresholdKind` name.
final trainedThresholdsProvider =
    FutureProvider<Map<String, ThresholdEstimate>>((ref) {
      ref.watch(syncStatusListenerProvider);
      return loadTrainedThresholds(ref.watch(databaseProvider));
    });

/// Works VO2max and the thresholds out after a sync brought something new;
/// true when they changed.
final trainedFitnessRefreshProvider = Provider<Future<bool> Function()>(
  (ref) => () async {
    final profile = await ref.read(userProfileProvider.future);
    return refreshTrainedFitness(
      ref.read(databaseProvider),
      ageEstimate: profile.maxHrEstimate,
    );
  },
);
