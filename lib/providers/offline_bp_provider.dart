import 'dart:async';

import 'package:fjelia_core/utils/log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/offline_bp_calibration_store.dart';
import '../services/offline_bp_readings.dart';
import '../services/offline_bp_reminder.dart';
import '../services/offline_bp_service.dart';
import 'database_provider.dart';
import 'day_data_provider.dart' show syncStatusListenerProvider;
import 'hilo_archive_provider.dart';
import 'hrv_reminder_provider.dart' show localNotificationGatewayProvider;

final offlineBpCalibrationStoreProvider = Provider(
  (_) => const OfflineBpCalibrationStore(),
);

final offlineBpReminderProvider = Provider(
  (ref) => OfflineBpReminder(ref.watch(localNotificationGatewayProvider)),
);

/// Offline blood pressure from the research archive's recordings; fitted
/// again when the archive changes. Nothing when it fails: the readings'
/// chart does not depend on it.
final offlineBpProvider = FutureProvider<OfflineBp>((ref) async {
  final store = ref.watch(hiloArchiveProvider);
  final calibrations = ref.watch(offlineBpCalibrationStoreProvider);
  try {
    final now = DateTime.now();
    final changeMarks = await calibrations.changeMarks();
    var bp = await offlineBpOf(
      store,
      calibrations: await calibrations.load(),
      changeMarks: changeMarks,
      now: now,
    );
    // After a 24 h measurement, at expiry or after a drifted check, the
    // cuff rounds since the last calibration make the next one.
    final afterSeries = await calibrations.calibrateAfterSeries();
    if (offlineBpAutoCalibrate(
      bp.calibration,
      bp.candidate,
      afterSeries: afterSeries,
      now: now,
    )) {
      await calibrations.add(bp.candidate!);
      if (afterSeries) await calibrations.setCalibrateAfterSeries(false);
      bp = await offlineBpOf(
        store,
        calibrations: await calibrations.load(),
        changeMarks: changeMarks,
        now: now,
      );
    }
    unawaited(ref.read(offlineBpReminderProvider).reconcile(bp.calibration));
    // The calibrated estimates become readings, flagged as offline.
    try {
      final kept = await calibrations.load();
      final stored = await storeOfflineBpReadings(
        ref.read(databaseProvider),
        bp.estimatesV3,
        calibratedFrom: kept.isEmpty
            ? null
            : kept.map((c) => c.at).reduce((a, b) => a.isBefore(b) ? a : b),
      );
      log('[OfflineBp] stored $stored new readings');
      if (stored > 0) {
        ref.read(syncStatusListenerProvider.notifier).update((v) => v + 1);
      }
    } catch (e) {
      log('[OfflineBp] storing readings failed: ${e.runtimeType}');
    }
    final newest = bp.estimatesV3.isEmpty
        ? null
        : bp.estimatesV3
              .map((e) => e.recording.start)
              .reduce((a, b) => a.isAfter(b) ? a : b);
    log(
      '[OfflineBp] ${bp.estimatesV3.length} estimates, newest '
      '${newest?.toLocal()} teacher=${bp.teacherPairs} cuff=${bp.cuffPairs}',
    );
    return bp;
  } catch (e) {
    log('[OfflineBp] failed: ${e.runtimeType}');
    return OfflineBp.none;
  }
});

/// The cuff readings kept only in the research archive (calibrations and
/// research measurements); nothing when the archive cannot be read.
final archiveCuffReadingsProvider =
    FutureProvider<List<({DateTime at, int systolic, int diastolic})>>((
      ref,
    ) async {
      final store = ref.watch(hiloArchiveProvider);
      try {
        return await store.cuffReadings();
      } catch (e) {
        log('[OfflineBp] cuff readings failed: ${e.runtimeType}');
        return const [];
      }
    });

/// Makes the calibration the cuff rounds allow now (the history's, or those
/// since the last one); false when there are too few.
Future<bool> calibrateOfflineBp(Ref ref) async {
  final bp = await ref.read(offlineBpProvider.future);
  final candidate = bp.candidate;
  if (candidate == null) return false;
  await ref.read(offlineBpCalibrationStoreProvider).add(candidate);
  ref.invalidate(offlineBpProvider);
  return true;
}

/// For a widget: [calibrateOfflineBp].
final offlineBpCalibrateProvider = Provider<Future<bool> Function()>(
  (ref) =>
      () => calibrateOfflineBp(ref),
);
