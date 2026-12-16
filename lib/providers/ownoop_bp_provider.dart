import 'package:drift/drift.dart'
    show BooleanExpressionOperators, ComparableExpr;
import 'dart:convert';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/ownoop_bp_fit.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Unrestricted for the archive index (AppDatabase extension).
import '../db/database.dart';
import '../services/offline_bp_readings.dart'
    show bpOwnoopType, storeOfflineBpReadings;
import '../services/ownoop_bp_service.dart';
export '../services/ownoop_bp_service.dart' show ownoopBpDays;
import 'database_provider.dart';
import 'hilo_calibration_provider.dart' show hiloDevicesProvider;
import 'day_data_provider.dart' show syncStatusListenerProvider;
import 'offline_bp_provider.dart' show archiveCuffReadingsProvider;
import 'ownoop_directory_provider.dart';
import 'ownoop_provider.dart';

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
      // Everything from ref before the first await: the archive's cuff
      // readings change while this runs and build it anew, and the old
      // build's ref may not be used then (it threw in debug builds).
      final db = ref.read(databaseProvider);
      final paired = ref.read(ownoopPairedProvider.future);
      final directory = ref.read(ownoopDirectoryProvider);
      final archiveCuffs = ref.watch(archiveCuffReadingsProvider.future);
      // A Hilo bracelet teaches when there is one; most people have only
      // the strap, and then the cuff does.
      Future<bool> pod;
      try {
        pod = ref
            .read(hiloDevicesProvider.future)
            .then((d) => d.pod != null, onError: (Object _) => false);
      } catch (_) {
        // Without the Hilo service there is no bracelet.
        pod = Future.value(false);
      }
      final device = await paired;
      if (device == null) return null;
      try {
        final now = DateTime.now();
        final windows = await loadOwnoopBpWindows(
          db,
          await directory(),
          sha256.convert(utf8.encode(device.id)).toString(),
          now: now,
          days: ownoopBpDays,
        );
        final refs = await ownoopBpReferences(
          db,
          since: now.subtract(const Duration(days: ownoopBpDays)),
          now: now,
          archiveCuffs: await archiveCuffs,
        );
        final bracelet = await pod || refs.teacher.isNotEmpty;
        final teacher = refs.teacher, cuff = refs.cuff;
        // The fit off the UI's isolate: about 150 ms each, again after
        // every strap sync, made the app stutter (16 Dec 2026).
        final (:lines, :status) = await Isolate.run(
          () => (
            // Where the fit stands, before it: what each slot can pair.
            lines: [
              for (final e in windows.entries)
                '[OwnoopBP] slot ${e.key}: ${e.value.length} windows, '
                    '${offlineBpTeacherPairs(e.value, teacher, calibrations: [for (final c in cuff) c.at]).length}'
                    ' of ${teacher.length} bracelet readings and '
                    '${ownoopCuffPairs(e.value, cuff).length} of ${cuff.length}'
                    ' cuff readings pair',
            ],
            status: ownoopBpStatus(
              windowsBySlot: windows,
              teacher: teacher,
              cuff: cuff,
              bracelet: bracelet,
            ),
          ),
        );
        lines.forEach(log);
        return status;
      } catch (e, st) {
        log(
          '[OwnoopBP] unavailable: $e\n'
          '${st.toString().split('\n').take(8).join('\n')}',
        );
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
  // From ref before the first await (see ownoopBpStatusProvider).
  final db = ref.read(databaseProvider);
  void storedNew() => ref.invalidate(ownoopStoredBpProvider);
  final drawn = drawableOwnoopFit(await ref.watch(ownoopBpFitProvider.future));
  // Checked and drawn: the strap's estimates become readings in the blood
  // pressure table (`ownoop`, derived), each window once, never replaced.
  if (drawn.isNotEmpty) {
    try {
      final stored = await storeOfflineBpReadings(
        db,
        drawn,
        calibratedFrom: DateTime.utc(2000),
        type: bpOwnoopType,
        source: 'ownoop',
      );
      log('[OwnoopBP] stored $stored new readings');
      if (stored > 0) storedNew();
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

/// Whether the blood pressure page also draws the strap's estimate before
/// its checks pass ([ownoopUncheckedBpProvider]); off by default, kept.
final ownoopUncheckedShownProvider =
    NotifierProvider<OwnoopUncheckedShown, bool>(OwnoopUncheckedShown.new);

class OwnoopUncheckedShown extends Notifier<bool> {
  static const key = 'bp_ownoop_unchecked_shown_v1';

  @override
  bool build() {
    SharedPreferences.getInstance().then((p) {
      final v = p.getBool(key) ?? false;
      if (v != state) state = v;
    }, onError: (Object _) {});
    return false;
  }

  Future<void> set(bool shown) async {
    state = shown;
    try {
      await (await SharedPreferences.getInstance()).setBool(key, shown);
    } catch (_) {
      // Kept for this run only.
    }
  }
}

/// The strap's estimate while its checks have not passed: research to look
/// at, nothing else. Drawn only when [ownoopUncheckedShownProvider] is on;
/// never stored, never in the summary, Status or the sync to the Mac.
/// Empty once the fit is drawn the checked way ([ownoopBpProvider]).
final ownoopUncheckedBpProvider =
    FutureProvider<
      ({List<OfflineBpEstimate> estimates, OfflineBpScore? score})
    >((ref) async {
      const none = (estimates: <OfflineBpEstimate>[], score: null);
      if (!ref.watch(ownoopUncheckedShownProvider)) return none;
      final fit = await ref.watch(ownoopBpFitProvider.future);
      if (fit == null || fit.showable) return none;
      return (estimates: fit.estimates, score: fit.score);
    });
