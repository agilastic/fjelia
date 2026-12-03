import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/hilo_research_series.dart';
import 'auth_provider.dart';
import 'hilo_archive_provider.dart';
import 'hilo_sync_provider.dart';
import 'hrv_reminder_provider.dart' show localNotificationGatewayProvider;

final hiloCalibrationServiceProvider =
    Provider.autoDispose<HiloCalibrationService>((ref) {
      final ble = ref.watch(hiloBleServiceProvider);
      final service = ble is HiloCalibrationService
          ? ble as HiloCalibrationService
          : const UnavailableHiloCalibrationService();
      ref.onDispose(() {
        if (service.calibrationState.running) {
          unawaited(service.cancelCalibration());
        }
      });
      return service;
    });

final hiloCalibrationStateProvider =
    StreamProvider.autoDispose<HiloCalibrationState>((ref) async* {
      final service = ref.watch(hiloCalibrationServiceProvider);
      // Subscribe before yielding the initial value so quick transitions are retained.
      final controller = StreamController<HiloCalibrationState>();
      final subscription = service.calibrationStates.listen(
        controller.add,
        onError: controller.addError,
      );
      ref.onDispose(() {
        unawaited(subscription.cancel());
        unawaited(controller.close());
      });
      yield service.calibrationState;
      yield* controller.stream;
    });

final hiloCalibrationReadyProvider = FutureProvider.autoDispose<bool>((
  ref,
) async {
  final connected = ref.watch(authProvider).aktiiaConnected;
  final ble = ref.watch(hiloBleServiceProvider);
  return connected &&
      await ble.getPairedMac() != null &&
      await ble.getCuffMac() != null;
});

final hiloResearchSeriesProvider = Provider<HiloResearchSeries>(
  (ref) => HiloResearchSeries(ref.watch(localNotificationGatewayProvider)),
);

/// When the running series of hourly reminders ends; null without one.
final hiloResearchUntilProvider = FutureProvider.autoDispose<DateTime?>(
  (ref) => ref.watch(hiloResearchSeriesProvider).until(),
);

final hiloResearchCountProvider = FutureProvider.autoDispose<int>(
  (ref) => ref.watch(hiloArchiveProvider).researchMeasurementCount(),
);
