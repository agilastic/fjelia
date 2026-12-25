import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fjelia_core/services/lt1_estimate_service.dart';
import 'package:fjelia_core/models/threshold_candidate.dart';

import 'lt1_drift_provider.dart';
import 'lt2_tt_provider.dart';
import 'trained_fitness_provider.dart';
import 'user_profile_provider.dart';

/// Best LT1 estimate: what all the training shows, else the drift test, else LT2 − 30, else 77 % of max HR.
final lt1Provider = Provider<Lt1Estimate?>((ref) {
  final lt2 = ref.watch(lt2TtProvider).valueOrNull;
  final drift = ref.watch(lt1DriftProvider).valueOrNull;
  final profile = ref.watch(userProfileProvider).valueOrNull;
  return Lt1EstimateService.compute(
    trained: ref
        .watch(trainedThresholdsProvider)
        .valueOrNull?[ThresholdKind.lt1.name]
        ?.bpm,
    driftLt1: drift?.lt1,
    lt2: lt2?.lt2,
    maxHr: profile?.maxHrEstimate,
  );
});
