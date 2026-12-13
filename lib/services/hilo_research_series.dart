import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';

import 'notifications/local_notification_gateway.dart';

/// The hourly reminders an earlier version scheduled for a day of research
/// measurements (ids 7700001 to 7700024): this version sends none, but the
/// system keeps those already scheduled; cancelled at every start.
Future<void> cancelOldHiloReminders(LocalNotificationGateway gateway) async {
  for (var hour = 1; hour <= 24; hour++) {
    await gateway.cancel(7700000 + hour);
  }
}

/// How long a research measurement waits while another Hilo operation (a
/// sync, which takes a minute or two) holds the devices, and how often it
/// tries: about three minutes in all.
const hiloBusyWait = Duration(seconds: 20);
const hiloBusyTries = 9;

/// A pod recording whose connection failed (right after a sync let the pod
/// go, it does not answer at once) tries again this often, this far apart.
const hiloConnectWait = Duration(seconds: 10);
const hiloConnectTries = 3;

/// Measure now takes this many pairs, [hiloMeasurePause] apart: a single
/// cuff reading scatters by several mmHg, three averaged by less. Within
/// ten minutes, the offline model counts them as one round
/// ([offlineBpRound]).
const hiloMeasureRounds = 3;
const hiloMeasurePause = Duration(seconds: 60);

/// Starts a research measurement and, while another Hilo operation holds
/// the devices, tries again every [hiloBusyWait]. [onWait] gets the time of
/// the next try while waiting, null once it no longer waits; [stopped] ends
/// the waiting. Ends with the measurement, as
/// [HiloCalibrationService.startResearchMeasurement] does.
Future<void> startResearchWhenFree(
  HiloCalibrationService service, {
  Future<void> Function(Duration)? delay,
  DateTime Function()? now,
  void Function(DateTime? next)? onWait,
  bool Function()? stopped,
  bool podOnly = false,
}) async {
  final wait = delay ?? Future<void>.delayed;
  final clock = now ?? DateTime.now;
  bool done() => stopped?.call() ?? false;
  try {
    var connectTries = 0;
    for (var tries = 1; ; tries++) {
      await (podOnly
          ? service.startPodRecording()
          : service.startResearchMeasurement());
      final s = service.calibrationState;
      final busy =
          s.phase == HiloCalibrationPhase.failed &&
          s.problem == HiloCalibrationProblem.busy;
      // Pod only needs no network: such a failure is the pod's connection.
      final unreachable =
          podOnly &&
          s.phase == HiloCalibrationPhase.failed &&
          const {
            HiloCalibrationProblem.network,
            HiloCalibrationProblem.timeout,
            HiloCalibrationProblem.disconnected,
          }.contains(s.problem) &&
          ++connectTries < hiloConnectTries;
      if ((!busy && !unreachable) || tries >= hiloBusyTries || done()) return;
      final pause = busy ? hiloBusyWait : hiloConnectWait;
      log(
        '[HiloAuto] ${busy ? 'devices busy' : 'pod not reached'}, try '
        '$tries; again in $pause',
      );
      onWait?.call(clock().add(pause));
      await wait(pause);
      onWait?.call(null);
      if (done()) return;
    }
  } finally {
    onWait?.call(null);
  }
}

/// Where a day of automatic research measurements stands.
class HiloAutoState {
  const HiloAutoState({
    this.until,
    this.next,
    this.done = 0,
    this.failed = 0,
    this.blocks = const {},
  });

  /// When the day ends; null when none runs.
  final DateTime? until;

  /// When the next measurement starts.
  final DateTime? next;
  final int done, failed;

  /// The three-hour blocks (0 to 7) with at least one good pair.
  final Set<int> blocks;
  bool get active => until != null;
}

/// A day of research measurements without anyone pressing a button: every
/// hour the pod records while the app inflates the cuff, for 24 hours, as
/// long as Fjelia stays open (the screen is kept on). The cuff is kept
/// connected in between, or it switches itself off after a few minutes. A pair that fails
/// (movement, signal, a missing device) is tried again after five minutes,
/// twice at most, then at the next hour; while a sync holds the devices, it
/// waits for it first. A good pair counts for its block of
/// three hours; the day wants one in each.
class HiloAutoMeasurement {
  HiloAutoMeasurement(
    this.service, {
    DateTime Function()? now,
    Future<void> Function(Duration)? delay,
    this.keepAwake,
    this.onChange,
  }) : _now = now ?? DateTime.now,
       _delay = delay ?? Future<void>.delayed;

  final HiloCalibrationService service;
  final DateTime Function() _now;
  final Future<void> Function(Duration) _delay;
  final Future<void> Function(bool on)? keepAwake;
  void Function(HiloAutoState state)? onChange;

  static const length = Duration(hours: 24);
  static const every = Duration(hours: 1);
  static const retry = Duration(minutes: 5);
  static const retries = 2;
  static const blockHours = 3;

  var _state = const HiloAutoState();
  HiloAutoState get state => _state;
  int _run = 0;

  void _set(HiloAutoState state) {
    _state = state;
    onChange?.call(state);
  }

  /// Starts a day of measurements, the first one at once. The future ends
  /// with the day or with [stop]; callers need not wait for it.
  Future<void> start() async {
    if (_state.active) return;
    final run = ++_run;
    final started = _now();
    _set(HiloAutoState(until: started.add(length), next: started));
    log('[HiloAuto] start until=${_state.until!.toIso8601String()}');
    await _keepAwake(true);
    await _keepCuff(true);
    // Stopped while the session was still opening (a permission prompt):
    // what opened after the stop is closed again.
    if (run != _run) {
      await _keepCuff(false);
      await _keepAwake(false);
      return;
    }
    var tries = 0;
    while (run == _run) {
      final wait = _state.next!.difference(_now());
      if (wait > Duration.zero) await _delay(wait);
      if (run != _run) return;
      final at = _now();
      if (!at.isBefore(_state.until!)) return stop();
      final ok = await _measure(run);
      if (run != _run) return;
      final s = service.calibrationState;
      log(
        '[HiloAuto] measurement ok=$ok phase=${s.phase.name}'
        ' problem=${s.problem?.name}',
      );
      final hour = at.difference(started).inHours;
      final slot = started.add(every * (hour + 1));
      tries = ok ? 0 : tries + 1;
      final again = at.add(retry);
      final retryNow = !ok && tries <= retries && again.isBefore(slot);
      _set(
        HiloAutoState(
          until: _state.until,
          next: retryNow ? again : slot,
          done: _state.done + (ok ? 1 : 0),
          failed: _state.failed + (ok ? 0 : 1),
          blocks: ok ? {..._state.blocks, hour ~/ blockHours} : _state.blocks,
        ),
      );
      if (!retryNow) tries = 0;
      log('[HiloAuto] next=${_state.next!.toIso8601String()}');
    }
  }

  /// Keeping the screen on helps but is not needed for a measurement; a
  /// missing plugin (an app not rebuilt) must not stop the day.
  Future<void> _keepAwake(bool on) async {
    try {
      await keepAwake?.call(on);
    } catch (e) {
      log('[HiloAuto] keep awake $on failed: ${e.runtimeType}');
    }
  }

  /// The cuff kept for the day; a service that cannot must not stop it.
  Future<void> _keepCuff(bool on) async {
    try {
      await service.keepCuffAwake(on);
    } catch (e) {
      log('[HiloAuto] keep cuff $on failed: ${e.runtimeType}');
    }
  }

  /// A good pair: the pod's recording and the cuff's reading both arrived.
  Future<bool> _measure(int run) async {
    if (service.calibrationState.running) {
      log('[HiloAuto] skipped: another Hilo measurement is running');
      return false;
    }
    try {
      await startResearchWhenFree(
        service,
        delay: _delay,
        now: _now,
        stopped: () => run != _run,
      );
    } catch (e) {
      log('[HiloAuto] measurement threw ${e.runtimeType}');
      return false;
    }
    final s = service.calibrationState;
    return s.phase == HiloCalibrationPhase.complete && s.research;
  }

  /// Ends the day, also a measurement under way.
  Future<void> stop() async {
    if (!_state.active) return;
    _run++;
    _set(
      HiloAutoState(
        done: _state.done,
        failed: _state.failed,
        blocks: _state.blocks,
      ),
    );
    log('[HiloAuto] stop');
    try {
      if (service.calibrationState.running) await service.cancelCalibration();
    } catch (e) {
      log('[HiloAuto] cancel failed: ${e.runtimeType}');
    }
    await _keepCuff(false);
    await _keepAwake(false);
  }
}
