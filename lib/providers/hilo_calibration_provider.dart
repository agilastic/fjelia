import 'dart:async';

import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart'
    show offlineBpCalibrationRounds;
import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../services/activity_background.dart';
import '../services/hilo_research_series.dart';
import 'activity_background_provider.dart';
import 'hilo_archive_provider.dart';
import 'hilo_sync_provider.dart';
import 'offline_bp_provider.dart';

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

/// Whether the pod is paired: enough for a pod recording while any other
/// cuff measures ([HiloCalibrationService.startPodRecording]).
final hiloPodReadyProvider = FutureProvider.autoDispose<bool>((ref) async {
  final d = await ref.watch(hiloDevicesProvider.future);
  return d.pod != null;
});

/// The background session's owner while a 24 h series runs.
const hiloSeriesOwner = 'hilo-24h';

/// Keeps Fjelia running while a 24 h series runs, with the screen locked or
/// in another app: a background session (iOS: coarse location, whose fixes
/// are not used; Android: a foreground service). Without location access,
/// the screen stays on instead, as before.
Future<void> hiloKeepRunning(
  bool on,
  ActivityBackground? background, {
  Future<void> Function(bool on)? screen,
  String owner = hiloSeriesOwner,
}) async {
  final keepScreen =
      screen ?? (on) => on ? WakelockPlus.enable() : WakelockPlus.disable();
  if (!on) {
    await keepScreen(false);
    await background?.stop(owner);
    log('[HiloAuto] background session off');
    return;
  }
  try {
    if (background == null) throw StateError('no background session');
    await background.prepare(gps: true, bluetooth: true);
    await background.start(
      owner,
      gps: false,
      bluetooth: true,
      keepAlive: true,
      name: 'Fjelia',
    );
    log('[HiloAuto] background session on');
  } catch (e) {
    log('[HiloAuto] background session unavailable: ${e.runtimeType}');
    await keepScreen(true);
  }
}

/// The automatic day of research measurements. It lives as long as the app,
/// not the page, and keeps Fjelia running while it does ([hiloKeepRunning]).
class HiloAutoNotifier extends StateNotifier<HiloAutoState> {
  HiloAutoNotifier(
    HiloCalibrationService service, {
    HiloAutoMeasurement? auto,
    ActivityBackground? background,
    this.onFinished,
  }) : super(const HiloAutoState()) {
    this.auto =
        auto ??
        HiloAutoMeasurement(
          service,
          keepAwake: (on) => hiloKeepRunning(on, background),
        );
    this.auto.onChange = (s) {
      final ended = state.active && !s.active;
      if (mounted) state = s;
      if (ended && s.done >= offlineBpCalibrationRounds) {
        unawaited(onFinished?.call());
      }
    };
  }

  late final HiloAutoMeasurement auto;

  /// After a day that brought enough good pairs: it calibrates.
  final Future<void> Function()? onFinished;

  void start() => unawaited(auto.start());
  Future<void> stop() => auto.stop();

  @override
  void dispose() {
    unawaited(auto.stop());
    super.dispose();
  }
}

final hiloAutoProvider = StateNotifierProvider<HiloAutoNotifier, HiloAutoState>(
  (ref) => HiloAutoNotifier(
    ref.watch(hiloCalibrationServiceProvider),
    background: ref.watch(activityBackgroundProvider),
    // The finished 24 h measurement is the offline calibration.
    onFinished: () async {
      await ref
          .read(offlineBpCalibrationStoreProvider)
          .setCalibrateAfterSeries(true);
      ref.invalidate(offlineBpProvider);
    },
  ),
);

final hiloResearchCountProvider = FutureProvider.autoDispose<int>(
  (ref) => ref.watch(hiloArchiveProvider).researchMeasurementCount(),
);
