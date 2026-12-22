import 'package:drift/drift.dart'
    show BooleanExpressionOperators, ComparableExpr;
import 'dart:convert';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/btwop_bp_fit.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Unrestricted for the archive index (AppDatabase extension).
import '../db/database.dart';
import '../services/offline_bp_readings.dart'
    show bpBtwopType, storeOfflineBpReadings;
import '../services/btwop_bp_service.dart';
export '../services/btwop_bp_service.dart' show btwopBpDays;
import 'database_provider.dart';
import 'hilo_calibration_provider.dart' show hiloDevicesProvider;
import 'day_data_provider.dart' show syncStatusListenerProvider;
import 'offline_bp_provider.dart' show archiveCuffReadingsProvider;
import 'btwop_directory_provider.dart';
import 'btwop_provider.dart';

// The archive also receives packets unrelated to cuff readings. Riverpod's
// selectAsync compares these snapshots after a successful archive read.
class _Cuffs {
  const _Cuffs(this.values);
  final List<({DateTime at, int systolic, int diastolic})> values;

  @override
  bool operator ==(Object other) =>
      other is _Cuffs && listEquals(values, other.values);
  @override
  int get hashCode => Object.hashAll(values);
}

typedef _Status = ({BtwopBpFit? fit, BtwopBpProgress progress});

// Keep the isolate closure separate from the provider and its database.
Future<_Status> _computeFit(
  Map<String, List<BpRecording>> windows,
  List<BpReading> teacher,
  List<BpReading> cuff,
  bool bracelet,
) => Isolate.run(
  () => btwopBpStatus(
    windowsBySlot: windows,
    teacher: teacher,
    cuff: cuff,
    bracelet: bracelet,
  ),
);

/// Survives provider rebuilds within this app container. Only the newest
/// request still waiting may start. A running isolate finishes on its own.
class _FitQueue {
  Future<void> _tail = Future.value();

  Future<_Status?> run(Future<_Status?> Function() task) {
    final result = _tail.then((_) => task());
    _tail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}

final _fits = Provider((ref) => _FitQueue());

/// The strap's research blood pressure, fitted on the phone the Hilo way
/// ([btwopBpStatus]): the bracelet's readings at the same time teach (without
/// a bracelet the cuff's do), any cuff sets the level and checks it. Fitted again after a strap sync or a new
/// reading. Null without a strap, or before the first fit.
final btwopBpStatusProvider =
    FutureProvider<({BtwopBpFit? fit, BtwopBpProgress progress})?>((
      ref,
    ) async {
      // The sync explicitly invalidates the fit once it has stored new
      // windows. Only changes in availability matter before that point.
      final synced = ref.watch(
        btwopLastSyncProvider.select((v) => v.valueOrNull != null),
      );
      if (!synced) return null;
      // Everything from ref before the first await: the archive's cuff
      // readings change while this runs and build it anew, and the old
      // build's ref may not be used then (it threw in debug builds).
      final db = ref.read(databaseProvider);
      final paired = ref.read(btwopPairedProvider.future);
      final directory = ref.read(btwopDirectoryProvider);
      final archiveCuffs = ref.watch(
        archiveCuffReadingsProvider.selectAsync(_Cuffs.new),
      );
      final fits = ref.read(_fits);
      var obsolete = false;
      ref.onDispose(() => obsolete = true);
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
        final cuffs = await archiveCuffs;
        final hasPod = await pod;
        if (obsolete) return null;
        return await fits.run(() async {
          if (obsolete) return null;
          final now = DateTime.now();
          final windows = await loadBtwopBpWindows(
            db,
            await directory(),
            sha256.convert(utf8.encode(device.id)).toString(),
            now: now,
            days: btwopBpDays,
          );
          final refs = await btwopBpReferences(
            db,
            since: now.subtract(const Duration(days: btwopBpDays)),
            now: now,
            archiveCuffs: cuffs.values,
          );
          if (obsolete) return null;
          final bracelet = hasPod || refs.teacher.isNotEmpty;
          // Pairing readings for diagnostic counts used to repeat the fit's
          // most expensive operation even when logging was disabled.
          return _computeFit(windows, refs.teacher, refs.cuff, bracelet);
        });
      } catch (e, st) {
        log(
          '[BtwopBP] unavailable: $e\n'
          '${st.toString().split('\n').take(8).join('\n')}',
        );
        return null;
      }
    });

/// The strap's fit; null before it can be made.
final btwopBpFitProvider = FutureProvider<BtwopBpFit?>(
  (ref) async => (await ref.watch(btwopBpStatusProvider.future))?.fit,
);

/// Where the strap's calibration stands; null without a strap.
final btwopBpProgressProvider = FutureProvider<BtwopBpProgress?>(
  (ref) async => (await ref.watch(btwopBpStatusProvider.future))?.progress,
);

/// The strap's estimates the blood pressure chart draws: none while the fit
/// may not be drawn. Never stored as readings.
final btwopBpProvider = FutureProvider<List<OfflineBpEstimate>>((ref) async {
  // From ref before the first await (see btwopBpStatusProvider).
  final db = ref.read(databaseProvider);
  void storedNew() => ref.invalidate(btwopStoredBpProvider);
  final drawn = drawableBtwopFit(await ref.watch(btwopBpFitProvider.future));
  // Checked and drawn: the strap's estimates become readings in the blood
  // pressure table (`btwop`, derived), each window once, never replaced.
  if (drawn.isNotEmpty) {
    try {
      final stored = await storeOfflineBpReadings(
        db,
        drawn,
        calibratedFrom: DateTime.utc(2000),
        type: bpBtwopType,
        source: 'ownoop',
      );
      log('[BtwopBP] stored $stored new readings');
      if (stored > 0) storedNew();
    } catch (e) {
      log('[BtwopBP] storing readings failed: ${e.runtimeType}');
    }
  }
  return drawn;
});

/// The strap's stored estimates from [range.start] to [range.end]: what the
/// blood pressure page draws as the Btwop series.
final btwopStoredBpProvider =
    FutureProvider.family<
      List<BpMeasurement>,
      ({DateTime start, DateTime end})
    >((ref, range) async {
      ref.watch(syncStatusListenerProvider);
      final db = ref.read(databaseProvider);
      return (db.select(db.bpMeasurements)..where(
            (t) =>
                t.measurementType.equals(bpBtwopType) &
                t.measuredAt.isBiggerOrEqualValue(range.start) &
                t.measuredAt.isSmallerThanValue(range.end),
          ))
          .get();
    });

/// Whether the blood pressure page also draws the strap's estimate before
/// its checks pass ([btwopUncheckedBpProvider]); off by default, kept.
final btwopUncheckedShownProvider =
    NotifierProvider<BtwopUncheckedShown, bool>(BtwopUncheckedShown.new);

class BtwopUncheckedShown extends Notifier<bool> {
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
/// at, nothing else. Drawn only when [btwopUncheckedShownProvider] is on;
/// never stored, never in the summary, Status or the sync to the Mac.
/// Empty once the fit is drawn the checked way ([btwopBpProvider]).
final btwopUncheckedBpProvider =
    FutureProvider<
      ({List<OfflineBpEstimate> estimates, OfflineBpScore? score})
    >((ref) async {
      const none = (estimates: <OfflineBpEstimate>[], score: null);
      if (!ref.watch(btwopUncheckedShownProvider)) return none;
      final fit = await ref.watch(btwopBpFitProvider.future);
      if (fit == null || fit.showable) return none;
      return (estimates: fit.estimates, score: fit.score);
    });
