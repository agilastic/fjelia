import 'package:drift/drift.dart' show BooleanExpressionOperators, ComparableExpr;
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/ownoop_bp_fit.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Unrestricted for the archive index (AppDatabase extension).
import '../db/database.dart';
import '../services/offline_bp_readings.dart'
    show bpOwnoopType, storeOfflineBpReadings;
import '../services/ownoop_bp_service.dart';
import 'database_provider.dart';
import 'hilo_calibration_provider.dart' show hiloDevicesProvider;
import 'day_data_provider.dart' show syncStatusListenerProvider;
import 'offline_bp_provider.dart' show archiveCuffReadingsProvider;
import 'ownoop_directory_provider.dart';
import 'ownoop_provider.dart';

/// How far back the strap's fit reads.
const ownoopBpDays = 21;

/// The strap's research blood pressure, fitted on the phone the Hilo way
/// ([ownoopBpStatus]): the bracelet's readings at the same time teach (without
/// a bracelet the cuff's do), any cuff sets the level and checks it. Fitted again after a strap sync or a new
/// reading. Null without a strap, or before the first fit.
final ownoopBpStatusProvider =
    FutureProvider<({OwnoopBpFit? fit, OwnoopBpProgress progress})?>((
      ref,
    ) async {
      // Only a strap sync brings new windows: reading 21 days of them again
      // at every other source's sync kept the phone busy (and warm). New
      // bracelet or cuff readings come in with the next strap sync.
      final synced = ref.watch(ownoopLastSyncProvider).valueOrNull;
      if (synced == null) return null;
      final device = await ref.read(ownoopPairedProvider.future);
      if (device == null) return null;
      try {
        final now = DateTime.now();
        final db = ref.read(databaseProvider);
        final windows = await loadOwnoopBpWindows(
          await ref.read(ownoopDirectoryProvider)(),
          sha256.convert(utf8.encode(device.id)).toString(),
          now: now,
          indexed: await db.archiveFilesOf('whoop'),
          days: ownoopBpDays,
        );
        final refs = await ownoopBpReferences(
          db,
          since: now.subtract(const Duration(days: ownoopBpDays)),
          now: now,
          archiveCuffs: await ref.watch(archiveCuffReadingsProvider.future),
        );
        // Where the fit stands, before it: what each slot can pair.
        for (final e in windows.entries) {
          log(
            '[OwnoopBP] slot ${e.key}: ${e.value.length} windows, '
            '${offlineBpTeacherPairs(e.value, refs.teacher, calibrations: [for (final c in refs.cuff) c.at]).length}'
            ' of ${refs.teacher.length} bracelet readings and '
            '${ownoopCuffPairs(e.value, refs.cuff).length} of ${refs.cuff.length}'
            ' cuff readings pair',
          );
        }
        // A Hilo bracelet teaches when there is one; most people have only
        // the strap, and then the cuff does.
        var pod = false;
        try {
          pod = (await ref.read(hiloDevicesProvider.future)).pod != null;
        } catch (_) {
          // Without the Hilo service there is no bracelet.
        }
        return ownoopBpStatus(
          windowsBySlot: windows,
          teacher: refs.teacher,
          cuff: refs.cuff,
          bracelet: pod || refs.teacher.isNotEmpty,
        );
      } catch (e) {
        log('[OwnoopBP] unavailable: ${e.runtimeType}');
        return null;
      }
    });

/// The strap's fit; null before it can be made.
final ownoopBpFitProvider = FutureProvider<OwnoopBpFit?>(
  (ref) async => (await ref.watch(ownoopBpStatusProvider.future))?.fit,
);

/// Where the strap's calibration stands; null without a strap.
final ownoopBpProgressProvider = FutureProvider<OwnoopBpProgress?>(
  (ref) async => (await ref.watch(ownoopBpStatusProvider.future))?.progress,
);

/// The strap's estimates the blood pressure chart draws: none while the fit
/// may not be drawn. Never stored as readings.
final ownoopBpProvider = FutureProvider<List<OfflineBpEstimate>>((ref) async {
  final drawn = drawableOwnoopFit(await ref.watch(ownoopBpFitProvider.future));
  // Checked and drawn: the strap's estimates become readings in the blood
  // pressure table (`ownoop`, derived), each window once, never replaced.
  if (drawn.isNotEmpty) {
    try {
      final stored = await storeOfflineBpReadings(
        ref.read(databaseProvider),
        drawn,
        calibratedFrom: DateTime.utc(2000),
        type: bpOwnoopType,
        source: 'ownoop',
      );
      log('[OwnoopBP] stored $stored new readings');
      if (stored > 0) ref.invalidate(ownoopStoredBpProvider);
    } catch (e) {
      log('[OwnoopBP] storing readings failed: ${e.runtimeType}');
    }
  }
  return drawn;
});

/// The strap's stored estimates from [range.start] to [range.end]: what the
/// blood pressure page draws as the Ownoop series.
final ownoopStoredBpProvider =
    FutureProvider.family<
      List<BpMeasurement>,
      ({DateTime start, DateTime end})
    >((ref, range) async {
      ref.watch(syncStatusListenerProvider);
      final db = ref.read(databaseProvider);
      return (db.select(db.bpMeasurements)..where(
            (t) =>
                t.measurementType.equals(bpOwnoopType) &
                t.measuredAt.isBiggerOrEqualValue(range.start) &
                t.measuredAt.isSmallerThanValue(range.end),
          ))
          .get();
    });
