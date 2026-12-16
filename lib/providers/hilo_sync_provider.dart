import 'dart:async';

import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_service/fjelia_service.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'offline_bp_provider.dart'
    show
        estimateOfflineBp,
        offlineBpCalibrationStoreProvider,
        offlineBpReminderProvider;

import '../services/hilo_prv_import.dart';
import 'database_provider.dart';
import 'day_data_provider.dart';
import 'sync_provider.dart';
import 'hilo_archive_provider.dart';

/// The live Hilo service, so the sync notifier can trigger a bracelet sync
/// without holding a ref to this provider.
HiloBleService? activeHiloBleService;

final hiloBleServiceProvider = Provider<HiloBleService>((ref) {
  final service = createHiloBleService(
    onCaptureEvent: (event) => ref.read(hiloArchiveProvider).capture(event),
    onUploadComplete: () {
      return ref.read(syncProvider.notifier).refreshAktiiaAfterBleUpload();
    },
    // Without the Hilo account the archive is the only copy.
    archivedFrames: (session, transfer) =>
        ref.read(hiloArchiveProvider).archivedFrames(session, transfer),
  );
  activeHiloBleService = service;
  // The bracelet's own nights after every sync, cloud or not.
  final nights = importAfterHiloSync(
    service.stateStream,
    () => afterHiloSync(ref),
  );
  ref.onDispose(() {
    nights.cancel();
    service.dispose();
    activeHiloBleService = null;
  });
  return service;
});

final hiloSyncStateProvider = StreamProvider<HiloSyncState>(
  (ref) => ref.watch(hiloBleServiceProvider).stateStream,
);

final hiloBleConnectedProvider = FutureProvider<bool>(
  (ref) async => await ref.read(hiloBleServiceProvider).getPairedMac() != null,
);

// ---------------------------------------------------------------------------
// Blood pressure after a sync: the flow (keep it in mind when changing any
// part of it).
//
// 1. A bracelet sync (HiloBleService.triggerSync, from SyncNotifier._doSync,
//    the Connections button or the background session) reads the pod's raw
//    frames into the research archive (hilo_archive.sqlite,
//    HiloArchiveStore.capture) and ends with HiloSyncStatus.done.
// 2. importAfterHiloSync (hilo_prv_import.dart), subscribed in
//    hiloBleServiceProvider below, runs [afterHiloSync] on that `done`.
//    A sync that does not end in `done` (another sync holds the bracelet,
//    another isolate's lock, an error) is caught by SyncNotifier._doSync,
//    which runs [estimateBpAfterSync] itself.
// 3. [estimateBpAfterSync] runs estimateOfflineBp (offline_bp_provider.dart,
//    one run at a time; offlineBpProvider uses it too): offlineBpOf (offline_bp_service.dart)
//    decodes the archive's new recordings and estimates each with the
//    frozen calibration (fjelia_core's offline BP model);
//    storeOfflineBpReadings (offline_bp_readings.dart) writes the new ones
//    to bp_measurements as OFFLINE (source hilo_ble, kind derived).
//    Before storing, bpCorrectedEstimates (offline_bp_service.dart, step
//    3b) holds every cuff reading against the estimate as worked out and
//    looks at the day's circumstances (fjelia_core's bp_correction.dart:
//    night HRV, resting HR, night stress, sleep, training load …); one
//    that has proven itself day by day corrects the estimates. "[BpCorrection]"
//    in the log says where the search stands.
// 4. bp_measurements is what the Status card, the blood pressure page, the
//    sync to the Mac and retention (vitals_retention.dart: hourly means
//    after a week) read. Nothing reads the archive for the readings shown.
//
// The log says each step: "[HiloSync] after sync: …", "[OfflineBp] N
// recordings …", "[OfflineBp] stored N new readings". Missing lines mean
// the step never ran.
// ---------------------------------------------------------------------------

/// How long one step after a sync may take before the next goes on without
/// it.
const afterSyncStepLimit = Duration(minutes: 3);

/// What follows each of the bracelet's syncs, cloud or not: first the
/// blood pressure of its new recordings, estimated and stored now, so the
/// Status card shows it without the blood pressure page opened; then its
/// own nights. Each step on its own: one that fails or hangs never keeps
/// the other from running.
Future<void> afterHiloSync(Ref ref) async {
  log('[HiloSync] after sync: blood pressure, then nights');
  await estimateBpAfterSync(ref);
  await _step('nights', () async {
    if (await importHiloNights(
      ref.read(hiloArchiveProvider),
      ref.read(databaseProvider),
    )) {
      ref.read(syncStatusListenerProvider.notifier).update((v) => v + 1);
    }
  });
}

/// Estimates the blood pressure of the archive's recordings and stores the
/// new readings (step 3 above). It calls [estimateOfflineBp] itself, not
/// `ref.refresh(offlineBpProvider.future)`: that future never completed
/// when the archive changed during the run (the provider is built anew
/// then), which left the run after a sync hanging and kept every later
/// sync from estimating (16 Dec 2026). The provider follows the archive by
/// itself; the stored readings reach the views through
/// syncStatusListenerProvider.
Future<void> estimateBpAfterSync(Ref ref) {
  final store = ref.read(hiloArchiveProvider);
  final calibrations = ref.read(offlineBpCalibrationStoreProvider);
  final db = ref.read(databaseProvider);
  final reminder = ref.read(offlineBpReminderProvider);
  final stored = ref.read(syncStatusListenerProvider.notifier);
  return _step(
    'blood pressure',
    () => estimateOfflineBp(
      store: store,
      calibrations: calibrations,
      db: db,
      reminder: reminder,
      onStored: () => stored.update((v) => v + 1),
    ),
  );
}

Future<void> _step(String name, Future<void> Function() body) async {
  try {
    await body().timeout(afterSyncStepLimit);
  } on TimeoutException {
    log(
      '[HiloSync] $name still running after '
      '${afterSyncStepLimit.inMinutes} min: going on without it',
    );
  } catch (e) {
    log('[HiloSync] $name failed: $e');
  }
}
