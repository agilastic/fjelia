import 'dart:async';

import 'package:fjelia_core/utils/log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/offline_bp_calibration_store.dart';
import '../services/offline_bp_readings.dart';
import '../services/offline_bp_reminder.dart';
import '../services/offline_bp_service.dart';
import '../db/database.dart';
import '../services/hilo_archive_store.dart';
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
/// chart does not depend on it. The work is [estimateOfflineBp]'s: what it
/// needs is read here, before the first await, because the archive changes
/// while it runs and this provider is then built anew; the old build's ref
/// may not be used any more (a debug assert; in release it went on with an
/// outdated ref).
final offlineBpProvider = FutureProvider<OfflineBp>((ref) {
  final db = ref.read(databaseProvider);
  final reminder = ref.read(offlineBpReminderProvider);
  final stored = ref.read(syncStatusListenerProvider.notifier);
  return estimateOfflineBp(
    store: ref.watch(hiloArchiveProvider),
    calibrations: ref.watch(offlineBpCalibrationStoreProvider),
    db: db,
    reminder: reminder,
    onStored: () => stored.update((v) => v + 1),
  );
});

Future<OfflineBp>? _estimating;
var _estimateAgain = false;

/// Fits the offline model on the archive, calibrates it when due, and
/// stores the new calibrated estimates as readings (step 3 of the flow in
/// hilo_sync_provider.dart). One run at a time: a call while one runs
/// waits for it and then runs once more, so the newest recordings are in
/// and no two runs store the same reading twice.
Future<OfflineBp> estimateOfflineBp({
  required HiloArchiveStore store,
  required OfflineBpCalibrationStore calibrations,
  required AppDatabase db,
  required OfflineBpReminder reminder,
  required void Function() onStored,
}) async {
  for (var running = _estimating; running != null; running = _estimating) {
    _estimateAgain = true;
    final done = await running;
    if (!_estimateAgain) return done;
  }
  _estimateAgain = false;
  final run = _estimate(store, calibrations, db, reminder, onStored);
  _estimating = run;
  try {
    return await run;
  } finally {
    if (identical(_estimating, run)) _estimating = null;
  }
}

Future<OfflineBp> _estimate(
  HiloArchiveStore store,
  OfflineBpCalibrationStore calibrations,
  AppDatabase db,
  OfflineBpReminder reminder,
  void Function() onStored,
) async {
  try {
    final now = DateTime.now();
    final changeMarks = await calibrations.changeMarks();
    final otherCuffs = await otherCuffReadings(db, now);
    var bp = await offlineBpOf(
      store,
      calibrations: await calibrations.load(),
      changeMarks: changeMarks,
      otherCuffs: otherCuffs,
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
        otherCuffs: otherCuffs,
        now: now,
      );
    }
    unawaited(reminder.reconcile(bp.calibration));
    // The calibrated estimates become readings, flagged as offline.
    try {
      final kept = await calibrations.load();
      // Corrected by a circumstance of the day once one is proven (step
      // 3b of the flow in hilo_sync_provider.dart); as estimated otherwise.
      final corrected = await bpCorrectedEstimates(
        db,
        bp.estimatesV3,
        archiveCuffs: await store.cuffReadings(),
      );
      final stored = await storeOfflineBpReadings(
        db,
        corrected,
        calibratedFrom: kept.isEmpty
            ? null
            : kept.map((c) => c.at).reduce((a, b) => a.isBefore(b) ? a : b),
      );
      log('[OfflineBp] stored $stored new readings');
      if (stored > 0) {
        onStored();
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
  } catch (e, st) {
    log(
      '[OfflineBp] failed: $e\n'
      '${st.toString().split('\n').take(8).join('\n')}',
    );
    return OfflineBp.none;
  }
}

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
