import 'dart:async';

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
  int cancels = 0;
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
  Future<void> startResearchMeasurement() async {
    at.add(clock());
    _state = const HiloCalibrationState(
      phase: HiloCalibrationPhase.measuring,
      research: true,
    );
    await hold?.future;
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
  });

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
}
