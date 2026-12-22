import 'dart:async';

import 'package:fjelia_core/services/btwop_window_check.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/hilo_research_series.dart' show startResearchWhenFree;
import '../services/btwop_pulse_schedule.dart';
import '../services/activity_background.dart' show ActivityBackground;
import 'activity_background_provider.dart';
import 'hilo_calibration_provider.dart';
import 'btwop_provider.dart';

export '../services/btwop_pulse_schedule.dart';

const btwopPulseKey = 'ownoop_pulse_schedule';
const _owner = 'ownoop-pulse';

/// How long a window waits to learn whether the pod is there.
const btwopPodCheckLimit = Duration(seconds: 20);

/// Keeps Fjelia running for the strap's windows: the background session
/// only, never the screen kept on instead (around the clock that would drain
/// the battery and warm the phone); without the session a window is missed.
Future<void> btwopKeepRunning(bool on, ActivityBackground? background) =>
    hiloKeepRunning(on, background, owner: _owner, screen: (_) async {});

/// The strap's pulse wave around the clock in short windows
/// ([BtwopPulseSchedule]): on by default while a strap is paired, and on
/// again across app starts unless switched off; each window
/// switches the strap's optical data on, has the pod record along when it
/// is paired, and switches them off after [BtwopPulseSchedule.window], each
/// with a strap sync. What the windows bring calibrates the strap's blood
/// pressure with the pod's readings at the same time.
class BtwopPulseNotifier extends StateNotifier<BtwopPulseState> {
  BtwopPulseNotifier(this.ref, {BtwopPulseSchedule? schedule})
    : super(const BtwopPulseState()) {
    this.schedule =
        schedule ??
        BtwopPulseSchedule(
          cycle: _window,
          keepAwake: (on) =>
              btwopKeepRunning(on, ref.read(activityBackgroundProvider)),
          // Left on by the hung window: the next sync switches it off.
          onHung: () => ref.read(btwopActionsProvider).opticalMayBeOn(),
        );
    this.schedule.onChange = (s) {
      if (mounted) state = s;
    };
    unawaited(_resume());
  }

  final Ref ref;
  late final BtwopPulseSchedule schedule;

  /// On by default, and on again at every app start, as long as a strap is
  /// paired; a strap paired later starts it too. Switched off, it stays off.
  Future<void> _resume() async {
    Future<void> startIfOn() async {
      final prefs = await SharedPreferences.getInstance();
      if (!(prefs.getBool(btwopPulseKey) ?? true)) return;
      if (await ref.read(btwopPairedProvider.future) == null) return;
      unawaited(schedule.start());
    }

    ref.listen(btwopPairedProvider, (_, next) {
      if (next.valueOrNull != null) unawaited(startIfOn());
    });
    await startIfOn();
  }

  Future<void> start() async {
    await (await SharedPreferences.getInstance()).setBool(btwopPulseKey, true);
    unawaited(schedule.start());
  }

  Future<void> stop() async {
    await (await SharedPreferences.getInstance()).setBool(
      btwopPulseKey,
      false,
    );
    await schedule.stop();
  }

  /// One window, as the schedule takes it; for tests.
  @visibleForTesting
  Future<bool?> window() => _window();

  /// One window: the history first and optical data on only when the
  /// strap is worn and still (one sync); the pod along, the window's time,
  /// optical data off (a sync sends it and brings the data). Not worn or
  /// moving: the optical data stays off and nothing else happens (null).
  Future<bool?> _window() async {
    final device = await ref.read(btwopPairedProvider.future);
    if (device == null) return false;
    final optical = ref.read(btwopOpticalExperimentProvider.notifier);
    final actions = ref.read(btwopActionsProvider);
    var pod = false;
    // Listened to while it is awaited: a read of an autoDispose provider's
    // future may be disposed before it completes, and then never completes
    // (the windows stopped for the rest of the day). Not known in time:
    // the window goes on without the pod.
    final podReady = ref.listen(hiloPodReadyProvider.future, (_, _) {});
    try {
      pod = await podReady.read().timeout(btwopPodCheckLimit);
    } catch (_) {
      // Without the Hilo service the pod is simply not there.
    } finally {
      podReady.close();
    }
    BtwopWindowCheck? leftOut;
    await runBtwopWindow(
      optical: (on) async {
        await optical.set(on);
        if (!on) {
          await actions.sync(device);
          return true;
        }
        final BtwopWindowCheck? check;
        try {
          check = await actions.windowSync(device);
        } catch (_) {
          // Left on, every later sync would switch it on again and none
          // off: off with the next sync instead.
          await actions.opticalMayBeOn();
          rethrow;
        }
        if (check == null || check == BtwopWindowCheck.go) return true;
        leftOut = check;
        // Not wanted on: the app's next syncs must not switch it on.
        await optical.set(false);
        return false;
      },
      pod: pod
          ? () => startResearchWhenFree(
              ref.read(hiloCalibrationServiceProvider),
              podOnly: true,
            )
          : null,
    );
    if (leftOut case final why?) {
      log('[BtwopPulse] window left out: ${why.name}');
      return null;
    }
    return true;
  }

  @override
  void dispose() {
    unawaited(schedule.stop());
    super.dispose();
  }
}

final btwopPulseProvider =
    StateNotifierProvider<BtwopPulseNotifier, BtwopPulseState>(
      BtwopPulseNotifier.new,
    );
