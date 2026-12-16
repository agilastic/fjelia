import 'dart:async';

import 'package:fjelia_core/utils/log.dart';

/// The strap's pulse wave around the clock, without its raw data on all the
/// time: every [dayEvery] by day and [nightEvery] at night, a [window] of
/// optical data (and a pod recording, when paired) is taken by [cycle].
/// It runs as long as the app, kept running by [keepAwake].
class OwnoopPulseSchedule {
  OwnoopPulseSchedule({
    required this.cycle,
    DateTime Function()? now,
    Future<void> Function(Duration)? delay,
    this.keepAwake,
    this.onChange,
    this.onHung,
    this.cycleLimit = defaultCycleLimit,
  }) : _now = now ?? DateTime.now,
       _delay = delay ?? Future<void>.delayed;

  /// Called when a window ran past [cycleLimit]: the strap's optical data
  /// may have been left on.
  final Future<void> Function()? onHung;

  /// Longest one window may take before the schedule goes on without it.
  final Duration cycleLimit;

  /// The window, the pod's wait and two syncs with room to spare. A window
  /// that never ended stopped every later one (16 Dec 2026: none from
  /// 10:50 to 20:00, the optical data left on all night before).
  static const defaultCycleLimit = Duration(minutes: 15);

  /// One window: the strap's optical data on, [window] long, off again;
  /// true when it went through, null when it was left out (the strap not
  /// worn, or the arm moving).
  final Future<bool?> Function() cycle;
  final DateTime Function() _now;
  final Future<void> Function(Duration) _delay;
  final Future<void> Function(bool on)? keepAwake;
  void Function(OwnoopPulseState state)? onChange;

  static const dayEvery = Duration(minutes: 30);
  static const nightEvery = Duration(minutes: 60);
  static const window = Duration(minutes: 2);

  /// Longest a window stays open for the pod's reading to come in.
  static const podWait = Duration(minutes: 5);

  /// Night: 22:00 to 7:00 local time.
  static bool isNight(DateTime t) => t.hour >= 22 || t.hour < 7;
  static Duration everyAt(DateTime t) => isNight(t) ? nightEvery : dayEvery;

  var _state = const OwnoopPulseState();
  OwnoopPulseState get state => _state;
  int _run = 0;

  void _set(OwnoopPulseState s) {
    _state = s;
    onChange?.call(s);
  }

  /// Starts the windows, the first at once. Ends with [stop].
  Future<void> start() async {
    if (_state.active) return;
    final run = ++_run;
    _set(OwnoopPulseState(next: _now()));
    log('[OwnoopPulse] start');
    await _keepAwake(true);
    while (run == _run) {
      final wait = _state.next!.difference(_now());
      if (wait > Duration.zero) await _delay(wait);
      if (run != _run) return;
      final at = _now();
      bool? ok = false;
      try {
        ok = await cycle().timeout(cycleLimit);
      } on TimeoutException {
        log(
          '[OwnoopPulse] window still running after '
          '${cycleLimit.inMinutes} min: going on without it',
        );
        try {
          await onHung?.call();
        } catch (e) {
          log('[OwnoopPulse] after a hung window: ${e.runtimeType}');
        }
      } catch (e) {
        log('[OwnoopPulse] window failed: ${e.runtimeType}');
      }
      if (run != _run) return;
      final next = at.add(everyAt(at));
      _set(
        OwnoopPulseState(
          next: next,
          done: _state.done + (ok == true ? 1 : 0),
          failed: _state.failed + (ok == false ? 1 : 0),
          skipped: _state.skipped + (ok == null ? 1 : 0),
        ),
      );
      log('[OwnoopPulse] window ok=$ok next=${next.toIso8601String()}');
    }
  }

  Future<void> stop() async {
    if (!_state.active) return;
    _run++;
    _set(const OwnoopPulseState());
    await _keepAwake(false);
    log('[OwnoopPulse] stop');
  }

  Future<void> _keepAwake(bool on) async {
    try {
      await keepAwake?.call(on);
    } catch (e) {
      log('[OwnoopPulse] keep awake $on failed: ${e.runtimeType}');
    }
  }
}

/// One window: the strap's optical data on ([optical], which also syncs, and
/// says whether it went on; when not, nothing else happens and the result
/// is false),
/// the [pod] recording along when there is one, and the optical data off
/// once [OwnoopPulseSchedule.window] has passed and the pod's reading is in
/// (it may wait for a sync first), so the two overlap; the pod gets at most
/// [OwnoopPulseSchedule.podWait].
Future<bool> runOwnoopWindow({
  required Future<bool> Function(bool on) optical,
  Future<void> Function()? pod,
  Future<void> Function(Duration)? delay,
}) async {
  if (!await optical(true)) return false;
  final podDone = pod == null
      ? Future<void>.value()
      : pod().timeout(OwnoopPulseSchedule.podWait, onTimeout: () {}).catchError(
          (Object e) {
            log('[OwnoopPulse] pod: ${e.runtimeType}');
          },
        );
  await Future.wait([
    (delay ?? Future<void>.delayed)(OwnoopPulseSchedule.window),
    podDone,
  ]);
  await optical(false);
  return true;
}

/// Where the strap's windows stand.
class OwnoopPulseState {
  const OwnoopPulseState({
    this.next,
    this.done = 0,
    this.failed = 0,
    this.skipped = 0,
  });

  /// When the next window starts; null while stopped.
  final DateTime? next;

  /// Windows taken, failed, and left out (not worn, or moving).
  final int done, failed, skipped;
  bool get active => next != null;
}
