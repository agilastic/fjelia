import 'package:fjelia_core/models/garmin_data.dart';
import 'package:fjelia_core/models/health_views.dart';
import 'package:fjelia_core/models/scores.dart';
import 'package:fjelia_core/services/score_calculator.dart';
import 'package:fjelia_core/services/sleep_duration_reference.dart';
import 'package:flutter_test/flutter_test.dart';

class _Night implements SleepNightView {
  _Night(this.date, this.totalSleepSeconds);
  @override
  final DateTime date;
  @override
  final int totalSleepSeconds;
  @override
  int get deepSleepSeconds => 3600;
  @override
  int get remSleepSeconds => 5400;
  @override
  double? get sleepScore => null;
  @override
  int? get sleepNeedSeconds => null;
  @override
  double? get avgOvernightHrv => null;
  @override
  DateTime? get sleepStart => null;
  @override
  DateTime? get sleepEnd => null;
}

void main() {
  final date = DateTime(2026, 12, 1);
  List<_Night> history(int n, int minutes) => [
    for (var i = 1; i <= n; i++)
      _Night(DateTime(date.year, date.month, date.day - i), minutes * 60),
  ];
  SleepData current({int? deviceNeed}) => SleepData(
    date: date,
    totalSleep: const Duration(hours: 7),
    deepSleep: const Duration(hours: 1),
    remSleep: const Duration(minutes: 90),
    lightSleep: const Duration(minutes: 270),
    awakeSleep: Duration.zero,
    sleepNeedSeconds: deviceNeed,
  );

  test(
    'sparse and repeatedly short sleep do not redefine sufficient sleep',
    () {
      for (final nights in [history(0, 0), history(13, 540)]) {
        final r = SleepDurationReference.estimate(date: date, history: nights);
        expect(r.duration, const Duration(hours: 8));
        expect(r.source, SleepNeedSource.defaultReference);
      }
      // Six hours a night: the reference stays at the 7 h floor.
      final short = SleepDurationReference.estimate(
        date: date,
        history: history(28, 360),
      );
      expect(short.duration, const Duration(hours: 7));
      // Longer nights of 7 h 35 min: their own, not 8 h (23 Dec 2026).
      expect(
        SleepDurationReference.estimate(
          date: date,
          history: history(28, 455),
        ).duration,
        const Duration(minutes: 450),
      );
    },
  );

  test(
    'sufficient history adapts automatically without reacting to one outlier',
    () {
      final nights = history(14, 510);
      nights[0] = _Night(nights[0].date, 14 * 3600);
      final r = SleepDurationReference.estimate(date: date, history: nights);
      expect(r.duration, const Duration(minutes: 510));
      expect(r.source, SleepNeedSource.historyReference);
      expect(r.nights, 14);
      // Neither a single short night nor a single long one resets the reference.
      nights[1] = _Night(nights[1].date, 3 * 3600);
      expect(
        SleepDurationReference.estimate(date: date, history: nights).duration,
        r.duration,
      );
    },
  );

  test(
    'selected night, future, stale, duplicate and partial records cannot inflate evidence',
    () {
      final nights = [
        ...history(13, 510),
        _Night(date, 9 * 3600),
        _Night(DateTime(2026, 12, 2), 9 * 3600),
        _Night(DateTime(2026, 11, 2), 9 * 3600),
        _Night(DateTime(2026, 11, 30), 9 * 3600),
        _Night(DateTime(2026, 11, 17), 0),
        _Night(DateTime(2026, 11, 16), 2 * 3600),
        _Night(DateTime(2026, 11, 15), 15 * 3600),
      ];
      final r = SleepDurationReference.estimate(date: date, history: nights);
      expect(r.nights, 13);
      expect(r.source, SleepNeedSource.defaultReference);
    },
  );

  test('rounding and guardrails do not become physiological predictions', () {
    expect(
      SleepDurationReference.estimate(
        date: date,
        history: history(14, 508),
      ).duration,
      const Duration(minutes: 510),
    );
    expect(
      SleepDurationReference.estimate(
        date: date,
        history: history(14, 720),
      ).duration,
      const Duration(hours: 10),
    );
  });

  test(
    'positive device estimate retains its provenance; zero and negative fall back',
    () {
      const calc = ScoreCalculator();
      final nights = history(14, 510);
      final imported = calc.calculateSleep(
        current(deviceNeed: 11 * 3600),
        history: nights,
      )!;
      expect(imported.need, const Duration(hours: 11));
      expect(imported.needSource, SleepNeedSource.deviceEstimate);
      for (final invalid in [0, -1]) {
        final result = calc.calculateSleep(
          current(deviceNeed: invalid),
          history: nights,
        )!;
        expect(result.need, const Duration(minutes: 510));
        expect(result.needSource, SleepNeedSource.historyReference);
      }
    },
  );

  test('large exercise load cannot add minutes to the automatic reference', () {
    const calc = ScoreCalculator();
    final nights = history(14, 510);
    final rest = calc.calculateAll(
      date: date,
      sleep: current(),
      sleepHistory: nights,
    );
    final hard = calc.calculateAll(
      date: date,
      sleep: current(),
      sleepHistory: nights,
      previousLoad: 2000,
      activities: [
        GarminActivity(
          id: 'hard',
          name: 'Hard',
          type: 'running',
          startTime: date,
          duration: const Duration(hours: 4),
          avgHeartRate: 180,
        ),
      ],
    );
    expect(hard.strain.score, greaterThan(rest.strain.score));
    expect(hard.sleep!.need, rest.sleep!.need);
    expect(hard.sleep!.need, const Duration(minutes: 510));
  });
}
