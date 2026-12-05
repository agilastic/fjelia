import 'dart:async';

import 'package:fjelia_service/fjelia_service.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/hilo_prv_import.dart';
import '../services/hilo_sleep_import.dart';
import 'database_provider.dart';
import 'sync_provider.dart';
import 'hilo_archive_provider.dart';

/// The live Hilo service, so the sync notifier can trigger a bracelet sync
/// without holding a ref to this provider.
HiloBleService? activeHiloBleService;

final hiloBleServiceProvider = Provider<HiloBleService>((ref) {
  final service = createHiloBleService(
    onCaptureEvent: (event) => ref.read(hiloArchiveProvider).capture(event),
    onUploadComplete: () {
      final refreshed = ref
          .read(syncProvider.notifier)
          .refreshAktiiaAfterBleUpload();
      // The bracelet's own nights, for nights no watch has.
      unawaited(
        importHiloSleep(
              ref.read(hiloArchiveProvider),
              ref.read(databaseProvider),
            )
            // Then the bracelet's night pulse variability, beside the
            // other devices' night HRV.
            .then(
              (_) => importHiloPrv(
                ref.read(hiloArchiveProvider),
                ref.read(databaseProvider),
              ),
            )
            .catchError((Object _) => 0),
      );
      return refreshed;
    },
  );
  activeHiloBleService = service;
  ref.onDispose(() {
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
