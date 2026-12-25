import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart';
import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart' show tr;

import 'package:fjelia_core/models/threshold_candidate.dart';

import '../services/lt1_drift_service.dart';
import '../services/threshold_choice_store.dart';
import 'database_provider.dart';
import 'day_data_provider.dart';
import 'hr_zones_provider.dart';
import 'trained_fitness_provider.dart';

final lt1DriftProvider =
    StateNotifierProvider<Lt1DriftNotifier, AsyncValue<Lt1DriftResult?>>(
      (ref) => Lt1DriftNotifier(ref),
    );

class Lt1DriftNotifier extends StateNotifier<AsyncValue<Lt1DriftResult?>> {
  Lt1DriftNotifier(this._ref) : super(const AsyncLoading()) {
    _load();
  }

  final Ref _ref;

  /// Minimum steady-state duration for a drift test.
  static const minDurationSec = 40 * 60;

  Future<void> _load() async {
    state = AsyncData(await Lt1DriftService.load());
  }

  Future<void> clear() async {
    await Lt1DriftService.clear();
    state = const AsyncData(null);
  }

  /// Runs the HR-drift test on [activity]; returns an error message or null.
  Future<String?> calculate(ActivityRecord activity) async {
    final db = _ref.read(databaseProvider);
    final metrics =
        activity.metricsJson ?? await db.activitySamples(activity.activityId);
    final result = metrics == null
        ? null
        : Lt1DriftService.calculate(metrics, activity.activityId);
    if (result == null) {
      return 'Not enough HR data — activity must be ≥ '
          '${minDurationSec ~/ 60} min with HR signal';
    }
    // The mean of any run was taken for LT1, a jog as well as a race.
    if (result.drift >= 5) return tr.lt1DriftAbove(result.drift.fixed(1));
    final trained = (await _ref.read(
      trainedThresholdsProvider.future,
    ))[ThresholdKind.lt1.name];
    if (trained != null && result.lt1 < trained.low) {
      return tr.lt1DriftBelow('${trained.low}', '${trained.high}');
    }
    await Lt1DriftService.save(result);
    state = AsyncData(result);
    await _ref
        .read(databaseProvider)
        .upsertThresholdRecord(
          date: activity.startDate,
          activityId: activity.activityId,
          source: 'drift',
          lt1Bpm: result.lt1,
        );
    await _ref
        .read(hrZonesProvider.notifier)
        .applyLt1Ceiling(result.lt1, from: activity.startDate);
    // The athlete ran the test on purpose: a device sync must not undo it.
    await const ThresholdChoiceStore().markApplied(
      ThresholdCandidate(
        kind: ThresholdKind.lt1,
        source: 'drift',
        value: result.lt1,
        date: activity.startDate,
      ),
    );
    _ref.invalidate(thresholdHistoryProvider);
    return null;
  }
}
