import 'dart:async';

import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/services/hilo_research_series.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_notification_gateway.dart';

/// Answers each research measurement from [results] (true: a good pair).
class FakeService implements HiloCalibrationService {
  FakeService(this.clock, [this.results = const []]);
  final DateTime Function() clock;
  final List<bool> results;
  final at = <DateTime>[];

  /// The first so many measurements find the devices held by a sync.
  int busy = 0;

  /// Connection failures before the pod answers.
  int unreachable = 0;
  int cancels = 0;

  /// Each [keepCuffAwake] call.
  final cuff = <bool>[];
  Completer<void>? hold;
  var _state = const HiloCalibrationState();

  @override
  bool get calibrationAvailable => true;
  @override
  HiloCalibrationState get calibrationState => _state;
  @override
  Stream<HiloCalibrationState> get calibrationStates => const Stream.empty();
  @override
  Future<void> startCalibration() async {}
  @override
  Future<void> startPodRecording() => startResearchMeasurement();

  @override
  Future<void> startResearchMeasurement() async {
    at.add(clock());
    _state = const HiloCalibrationState(
      phase: HiloCalibrationPhase.measuring,
      research: true,
    );
    await hold?.future;
    if (busy > 0) {
      busy--;
      _state = const HiloCalibrationState(
        phase: HiloCalibrationPhase.failed,
        problem: HiloCalibrationProblem.busy,
        research: true,
      );
      return;
    }
    if (unreachable > 0) {
      unreachable--;
      _state = const HiloCalibrationState(
        phase: HiloCalibrationPhase.failed,
        problem: HiloCalibrationProblem.network,
        research: true,
      );
      return;
    }
    final ok = at.length > results.length || results[at.length - 1];
    _state = HiloCalibrationState(
      phase: ok ? HiloCalibrationPhase.complete : HiloCalibrationPhase.failed,
      research: true,
    );
  }

  @override
  Future<void> cancelCalibration() async {
    cancels++;
    _state = const HiloCalibrationState(phase: HiloCalibrationPhase.cancelled);
    hold?.complete();
  }

  @override
  Future<void> keepCuffAwake(bool on) async => cuff.add(on);
}

void main() {
  late DateTime now;
  final start = DateTime(2026, 12, 4, 8);
  setUp(() => now = start);
  Future<void> wait(Duration d) async => now = now.add(d);

  test('a day measures every hour and covers every block', () async {
    final service = FakeService(() => now);
    final awake = <bool>[];
    final auto = HiloAutoMeasurement(
      service,
      now: () => now,
      delay: wait,
      keepAwake: (on) async => awake.add(on),
    );
    await auto.start();
    expect(service.at, [
      for (var h = 0; h < 24; h++) start.add(Duration(hours: h)),
    ]);
    expect(auto.state.done, 24);
    expect(auto.state.blocks, {0, 1, 2, 3, 4, 5, 6, 7});
    expect(auto.state.active, isFalse);
    expect(awake, [true, false]);
    // The cuff is kept for the day and released at its end.
    expect(service.cuff, [true, false]);
  });

  test('a failed pair is tried again twice, then at the next hour', () async {
    final service = FakeService(() => now, [false, false, false, true]);
    final auto = HiloAutoMeasurement(service, now: () => now, delay: wait);
    await auto.start();
    expect(service.at.take(5), [
      start,
      start.add(const Duration(minutes: 5)),
      start.add(const Duration(minutes: 10)),
      start.add(const Duration(hours: 1)),
      start.add(const Duration(hours: 2)),
    ]);
    expect(auto.state.failed, 3);
    // Block 0 still counts: the pair at 9:00 was good.
    expect(auto.state.blocks, contains(0));
  });

  test('stopping cancels the measurement under way and ends the day', () async {
    final hold = Completer<void>();
    final service = FakeService(() => now)..hold = hold;
    final states = <HiloAutoState>[];
    final auto = HiloAutoMeasurement(
      service,
      now: () => now,
      delay: wait,
      onChange: states.add,
    );
    final day = auto.start();
    await Future<void>.delayed(Duration.zero);
    expect(auto.state.active, isTrue);
    await auto.stop();
    await day;
    expect(service.cancels, 1);
    expect(service.at, hasLength(1));
    expect(auto.state.active, isFalse);
    expect(states.last.active, isFalse);
    // Stopped early, the cuff is released too.
    expect(service.cuff, [true, false]);
  });

  test(
    'a stop while the background session is still opening, or with a '
    'cancel that fails, leaves neither the session nor the cuff kept',
    () async {
      final service = FakeService(() => now);
      final opening = Completer<void>();
      final awake = <bool>[];
      final auto = HiloAutoMeasurement(
        service,
        now: () => now,
        delay: wait,
        keepAwake: (on) async {
          // The first call waits like a location permission prompt.
          if (on) await opening.future;
          awake.add(on);
        },
      );
      final day = auto.start();
      await Future<void>.delayed(Duration.zero);
      await auto.stop();
      opening.complete();
      await day;
      expect(awake.last, isFalse);
      expect(service.cuff.last, isFalse);
      expect(service.at, isEmpty);

      final failing = _FailingCancel(() => now)..hold = Completer<void>();
      final released = <bool>[];
      final second = HiloAutoMeasurement(
        failing,
        now: () => now,
        delay: wait,
        keepAwake: (on) async => released.add(on),
      );
      unawaited(second.start());
      await Future<void>.delayed(Duration.zero);
      await second.stop();
      expect(released, [true, false]);
      expect(failing.cuff, [true, false]);
    },
  );

  test('a screen that cannot be kept on does not stop the day', () async {
    final service = FakeService(() => now);
    final auto = HiloAutoMeasurement(
      service,
      now: () => now,
      delay: wait,
      keepAwake: (_) async => throw StateError('no plugin'),
    );
    await auto.start();
    expect(service.at, hasLength(24));
    expect(service.at.first, start);
  });

  test(
    'the hourly reminders an earlier version scheduled are cancelled',
    () async {
      final gateway = FakeNotificationGateway();
      await cancelOldHiloReminders(gateway);
      expect(gateway.cancelled, [for (var h = 1; h <= 24; h++) 7700000 + h]);
    },
  );

  test('while a sync holds the devices, a measurement waits 20 s and tries '
      'again, telling when', () async {
    final service = FakeService(() => now)..busy = 2;
    final waits = <DateTime?>[];
    await startResearchWhenFree(
      service,
      now: () => now,
      delay: wait,
      onWait: waits.add,
    );
    expect(service.at, [
      start,
      start.add(hiloBusyWait),
      start.add(hiloBusyWait * 2),
    ]);
    expect(service.calibrationState.phase, HiloCalibrationPhase.complete);
    expect(waits.whereType<DateTime>(), [
      start.add(hiloBusyWait),
      start.add(hiloBusyWait * 2),
    ]);
    expect(waits.last, isNull);
  });

  test('a pod not reached right after a sync is tried again 10 s later, '
      'a few times; a full measurement is not', () async {
    final pod = FakeService(() => now)..unreachable = 1;
    await startResearchWhenFree(
      pod,
      now: () => now,
      delay: wait,
      podOnly: true,
    );
    expect(pod.at, [start, start.add(hiloConnectWait)]);
    expect(pod.calibrationState.phase, HiloCalibrationPhase.complete);

    now = start;
    final gone = FakeService(() => now)..unreachable = 100;
    await startResearchWhenFree(
      gone,
      now: () => now,
      delay: wait,
      podOnly: true,
    );
    expect(gone.at, hasLength(hiloConnectTries));

    now = start;
    final full = FakeService(() => now)..unreachable = 1;
    await startResearchWhenFree(full, now: () => now, delay: wait);
    expect(full.at, hasLength(1));
  });

  test(
    'the waiting gives up after about three minutes, or when stopped',
    () async {
      final service = FakeService(() => now)..busy = 100;
      await startResearchWhenFree(service, now: () => now, delay: wait);
      expect(service.at, hasLength(hiloBusyTries));
      expect(service.calibrationState.problem, HiloCalibrationProblem.busy);
      final stopped = FakeService(() => now)..busy = 100;
      await startResearchWhenFree(
        stopped,
        now: () => now,
        delay: wait,
        stopped: () => stopped.at.length >= 2,
      );
      expect(stopped.at, hasLength(2));
    },
  );

  test(
    'the 24 h day waits for a sync instead of counting a failed pair',
    () async {
      final service = FakeService(() => now)..busy = 1;
      final auto = HiloAutoMeasurement(service, now: () => now, delay: wait);
      await auto.start();
      expect(service.at.take(2), [start, start.add(hiloBusyWait)]);
      expect(auto.state.failed, 0);
      expect(auto.state.done, 24);
    },
  );

  test('a finished day is the offline calibration; one stopped with too few '
      'pairs is not', () async {
    for (final (hours, calibrates) in [(24, true), (2, false)]) {
      now = start;
      final service = FakeService(() => now);
      final finished = <bool>[];
      late final HiloAutoNotifier notifier;
      notifier = HiloAutoNotifier(
        service,
        auto: HiloAutoMeasurement(
          service,
          now: () => now,
          delay: (d) async {
            await wait(d);
            if (now.difference(start) >= Duration(hours: hours)) {
              await notifier.stop();
            }
          },
          keepAwake: (_) async {},
        ),
        onFinished: () async => finished.add(true),
      );
      await notifier.auto.start();
      expect(finished, calibrates ? [true] : isEmpty, reason: '$hours h');
      notifier.dispose();
    }
  });
}

class _FailingCancel extends FakeService {
  _FailingCancel(super.clock);

  @override
  Future<void> cancelCalibration() async => throw StateError('gone');
}
