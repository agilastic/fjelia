import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../services/hilo_research_series.dart';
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

/// The pod and the cuff a measurement pairs, by name, or null where none is
/// paired. The pod records the pulse wave, the cuff measures the pressure.
typedef HiloDevices = ({String? pod, String? cuff});

final hiloDevicesProvider = FutureProvider.autoDispose<HiloDevices>((
  ref,
) async {
  final ble = ref.watch(hiloBleServiceProvider);
  final pod = await ble.getPairedMac() == null
      ? null
      : await ble.getPairedName() ?? 'Hilo';
  final cuff = await ble.getCuffMac() == null
      ? null
      : await ble.getCuffName() ?? 'Cuff';
  return (pod: pod, cuff: cuff);
});

/// A measurement stays on the phone, so it needs both devices but no Hilo
/// account.
final hiloCalibrationReadyProvider = FutureProvider.autoDispose<bool>((
  ref,
) async {
  final d = await ref.watch(hiloDevicesProvider.future);
  return d.pod != null && d.cuff != null;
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
          keepAwake: (on) =>
              on ? WakelockPlus.enable() : WakelockPlus.disable(),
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
