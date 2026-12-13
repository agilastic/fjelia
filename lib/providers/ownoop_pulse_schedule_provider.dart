import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/hilo_research_series.dart' show startResearchWhenFree;
import '../services/ownoop_pulse_schedule.dart';
import 'activity_background_provider.dart';
import 'hilo_calibration_provider.dart';
import 'ownoop_provider.dart';

export '../services/ownoop_pulse_schedule.dart';

const ownoopPulseKey = 'ownoop_pulse_schedule';
const _owner = 'ownoop-pulse';

/// The strap's pulse wave around the clock in short windows
/// ([OwnoopPulseSchedule]): on, it stays on across app starts; each window
/// switches the strap's optical data on, has the pod record along when it
/// is paired, and switches them off after [OwnoopPulseSchedule.window], each
/// with a strap sync. What the windows bring calibrates the strap's blood
/// pressure with the pod's readings at the same time.
class OwnoopPulseNotifier extends StateNotifier<OwnoopPulseState> {
  OwnoopPulseNotifier(this.ref, {OwnoopPulseSchedule? schedule})
    : super(const OwnoopPulseState()) {
    this.schedule =
        schedule ??
        OwnoopPulseSchedule(
          cycle: _window,
          keepAwake: (on) => hiloKeepRunning(
            on,
            ref.read(activityBackgroundProvider),
            owner: _owner,
          ),
        );
    this.schedule.onChange = (s) {
      if (mounted) state = s;
    };
    unawaited(_resume());
  }

  final Ref ref;
  late final OwnoopPulseSchedule schedule;

  /// On at the last app start: on again.
  Future<void> _resume() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(ownoopPulseKey) ?? false) unawaited(schedule.start());
  }

  Future<void> start() async {
    await (await SharedPreferences.getInstance()).setBool(ownoopPulseKey, true);
    unawaited(schedule.start());
  }

  Future<void> stop() async {
    await (await SharedPreferences.getInstance()).setBool(
      ownoopPulseKey,
      false,
    );
    await schedule.stop();
  }

  /// One window: optical data on (a sync sends it), the pod along, the
  /// window's time, optical data off (a sync sends it and brings the data).
  Future<bool> _window() async {
    final device = await ref.read(ownoopPairedProvider.future);
    if (device == null) return false;
    final optical = ref.read(ownoopOpticalExperimentProvider.notifier);
    final actions = ref.read(ownoopActionsProvider);
    if (!ref.read(ownoopOpticalExperimentProvider)) await optical.toggle();
    await actions.sync(device);
    var pod = false;
    try {
      pod = await ref.read(hiloPodReadyProvider.future);
    } catch (_) {
      // Without the Hilo service the pod is simply not there.
    }
    if (pod) {
      unawaited(
        startResearchWhenFree(
          ref.read(hiloCalibrationServiceProvider),
          podOnly: true,
        ),
      );
    }
    await Future<void>.delayed(OwnoopPulseSchedule.window);
    if (ref.read(ownoopOpticalExperimentProvider)) await optical.toggle();
    await actions.sync(device);
    return true;
  }

  @override
  void dispose() {
    unawaited(schedule.stop());
    super.dispose();
  }
}

final ownoopPulseProvider =
    StateNotifierProvider<OwnoopPulseNotifier, OwnoopPulseState>(
      OwnoopPulseNotifier.new,
    );
