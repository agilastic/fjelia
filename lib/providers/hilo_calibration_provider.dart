import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../services/hilo_research_series.dart';
import 'auth_provider.dart';
import 'hilo_archive_provider.dart';
import 'hilo_sync_provider.dart';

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

/// The automatic day of research measurements. It lives as long as the app,
/// not the page, and keeps the screen on while it runs.
class HiloAutoNotifier extends StateNotifier<HiloAutoState> {
  HiloAutoNotifier(HiloCalibrationService service, {HiloAutoMeasurement? auto})
    : super(const HiloAutoState()) {
    this.auto =
        auto ??
        HiloAutoMeasurement(
          service,
          keepAwake: (on) => on ? WakelockPlus.enable() : WakelockPlus.disable(),
        );
    this.auto.onChange = (s) {
      if (mounted) state = s;
    };
  }

  late final HiloAutoMeasurement auto;

  void start() => unawaited(auto.start());
  Future<void> stop() => auto.stop();

  @override
  void dispose() {
    unawaited(auto.stop());
    super.dispose();
  }
}

final hiloAutoProvider = StateNotifierProvider<HiloAutoNotifier, HiloAutoState>(
  (ref) => HiloAutoNotifier(ref.watch(hiloCalibrationServiceProvider)),
);

final hiloResearchCountProvider = FutureProvider.autoDispose<int>(
  (ref) => ref.watch(hiloArchiveProvider).researchMeasurementCount(),
);
