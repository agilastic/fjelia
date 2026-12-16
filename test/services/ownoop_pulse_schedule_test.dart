import 'dart:async';

import 'package:fjelia/services/ownoop_pulse_schedule.dart';
import 'package:flutter_test/flutter_test.dart';

/// The strap's windows: every 30 minutes by day, every 60 at night.
void main() {
  test(
    'windows every 30 min by day, every 60 min at night, until stopped',
    () async {
      var clock = DateTime(2026, 12, 13, 20, 10);
      final at = <DateTime>[];
      final awake = <bool>[];
      late OwnoopPulseSchedule schedule;
      var calls = 0;
      schedule = OwnoopPulseSchedule(
        now: () => clock,
        delay: (d) async => clock = clock.add(d),
        keepAwake: (on) async => awake.add(on),
        cycle: () async {
          at.add(clock);
          calls++;
          // The third window fails; the sixth is the last.
          if (calls == 6) unawaited(schedule.stop());
          return calls != 3;
        },
      );
      await schedule.start();
      String hm(DateTime t) =>
          '${t.hour}:${t.minute.toString().padLeft(2, '0')}';
      expect(at.map(hm), [
        '20:10',
        '20:40',
        '21:10',
        '21:40',
        '22:10',
        '23:10',
      ]);
      expect(awake, [true, false]);
      expect(schedule.state.active, isFalse);
    },
  );

  test('a failed window counts and the next one still comes', () async {
    var clock = DateTime(2026, 12, 13, 9);
    final states = <OwnoopPulseState>[];
    late OwnoopPulseSchedule schedule;
    var calls = 0;
    schedule = OwnoopPulseSchedule(
      now: () => clock,
      delay: (d) async => clock = clock.add(d),
      onChange: states.add,
      cycle: () async {
        calls++;
        if (calls == 1) throw StateError('strap away');
        if (calls == 2) unawaited(schedule.stop());
        return true;
      },
    );
    await schedule.start();
    expect(states.map((s) => (s.done, s.failed)), contains((0, 1)));
    expect(calls, 2);
  });

  test('night is 22:00 to 7:00', () {
    expect(OwnoopPulseSchedule.isNight(DateTime(2026, 1, 1, 21, 59)), isFalse);
    expect(OwnoopPulseSchedule.isNight(DateTime(2026, 1, 1, 22)), isTrue);
    expect(OwnoopPulseSchedule.isNight(DateTime(2026, 1, 1, 6, 59)), isTrue);
    expect(OwnoopPulseSchedule.isNight(DateTime(2026, 1, 1, 7)), isFalse);
  });

  test('a window keeps the optical data on until the pod reading is in, '
      'also when it comes after the two minutes', () async {
    final events = <String>[];
    final pod = Completer<void>();
    final running = runOwnoopWindow(
      optical: (on) async {
        events.add(on ? 'on' : 'off');
        return true;
      },
      pod: () {
        events.add('pod');
        return pod.future;
      },
      delay: (d) async => events.add('waited ${d.inMinutes} min'),
    );
    await Future<void>.delayed(Duration.zero);
    expect(events, ['on', 'pod', 'waited 2 min']);
    pod.complete();
    await running;
    expect(events.last, 'off');
  });

  test('a window without a pod is two minutes; a failed pod still ends it '
      'with the optical data off', () async {
    final plain = <String>[];
    await runOwnoopWindow(
      optical: (on) async {
        plain.add(on ? 'on' : 'off');
        return true;
      },
      delay: (d) async => plain.add('waited'),
    );
    expect(plain, ['on', 'waited', 'off']);
    final failed = <String>[];
    await runOwnoopWindow(
      optical: (on) async {
        failed.add(on ? 'on' : 'off');
        return true;
      },
      pod: () async => throw StateError('pod gone'),
      delay: (d) async {},
    );
    expect(failed, ['on', 'off']);
  });

  test('a window the strap\'s check leaves out has no pod, no wait and no '
      'second sync, and counts as left out', () async {
    final events = <String>[];
    final ran = await runOwnoopWindow(
      optical: (on) async {
        events.add(on ? 'on?' : 'off');
        return false;
      },
      pod: () async => events.add('pod'),
      delay: (d) async => events.add('waited'),
    );
    expect(ran, isFalse);
    expect(events, ['on?']);

    final states = <OwnoopPulseState>[];
    late OwnoopPulseSchedule schedule;
    var t = DateTime(2026, 12, 13, 12);
    schedule = OwnoopPulseSchedule(
      cycle: () async => null,
      now: () => t,
      delay: (d) async {
        t = t.add(d);
        await schedule.stop();
      },
      onChange: states.add,
    );
    await schedule.start();
    expect(
      states.map((s) => (s.done, s.failed, s.skipped)),
      contains((0, 0, 1)),
    );
  });

  test('a window that never ends does not stop the next ones (16 Dec 2026)',
      () async {
    var clock = DateTime(2026, 12, 16, 10, 50);
    var calls = 0, hung = 0;
    late OwnoopPulseSchedule schedule;
    schedule = OwnoopPulseSchedule(
      now: () => clock,
      delay: (d) async => clock = clock.add(d),
      cycleLimit: const Duration(milliseconds: 20),
      onHung: () async => hung++,
      cycle: () {
        calls++;
        if (calls == 3) unawaited(schedule.stop());
        // The first window hangs, as a sync or the pod check did.
        return calls == 1 ? Completer<bool?>().future : Future.value(true);
      },
    );
    await schedule.start();
    expect(calls, 3);
    expect(hung, 1, reason: 'the optical data may be left on: off next sync');
    expect(schedule.state.active, isFalse);
  });
}
