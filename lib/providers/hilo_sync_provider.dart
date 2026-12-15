import 'package:fjelia_service/fjelia_service.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'offline_bp_provider.dart' show offlineBpProvider;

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

/// What follows each of the bracelet's syncs, cloud or not: its own nights,
/// then the blood pressure of its new recordings, estimated and stored now,
/// so the Status card shows it without the blood pressure page opened.
Future<void> afterHiloSync(Ref ref) async {
  if (await importHiloNights(
    ref.read(hiloArchiveProvider),
    ref.read(databaseProvider),
  )) {
    ref.read(syncStatusListenerProvider.notifier).update((v) => v + 1);
  }
  await ref.refresh(offlineBpProvider.future);
}
