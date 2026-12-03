import 'package:fjelia_service_api/fjelia_service_api.dart';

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
/// long as Fjelia stays open (the screen is kept on). A pair that fails
/// (movement, signal, a missing device) is tried again after five minutes,
/// twice at most, then at the next hour. A good pair counts for its block of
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
    await keepAwake?.call(true);
    var tries = 0;
    while (run == _run) {
      final wait = _state.next!.difference(_now());
      if (wait > Duration.zero) await _delay(wait);
      if (run != _run) return;
      final at = _now();
      if (!at.isBefore(_state.until!)) return stop();
      final ok = await _measure();
      if (run != _run) return;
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
    }
  }

  /// A good pair: the pod's recording and the cuff's reading both arrived.
  Future<bool> _measure() async {
    if (service.calibrationState.running) return false;
    try {
      await service.startResearchMeasurement();
    } catch (_) {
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
    if (service.calibrationState.running) await service.cancelCalibration();
    await keepAwake?.call(false);
  }
}
