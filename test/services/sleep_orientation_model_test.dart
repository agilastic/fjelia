import 'dart:math' as math;

import 'package:fjelia_core/services/sleep_orientation.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _History = ({List<SleepModelNight> nights, List<SleepWakeSpan> awake});

void main() {
  final day = DateTime(2026, 12, 1);
  final bedtime = day.subtract(const Duration(hours: 2));

  _History history({
    int count = 70,
    bool physiology = true,
    String source = 'test',
    bool shortSequence = false,
    bool abnormalLastRespiration = false,
    bool unknownHrvSource = false,
  }) {
    final nights = <SleepModelNight>[];
    final awake = <SleepWakeSpan>[];
    for (var i = count; i >= 1; i--) {
      final date = DateTime(day.year, day.month, day.day - i);
      final start = date.subtract(const Duration(hours: 2));
      final hours = shortSequence && i >= 2 && i <= 4 ? 6 : 8;
      final end = start.add(Duration(hours: hours));
      nights.add(
        SleepModelNight(
          date: date,
          totalSleepSeconds: hours * 3600,
          sleepStart: start,
          sleepEnd: end,
          source: source,
          spans: [SleepWakeSpan(start, end, SleepWakeState.asleep)],
          physiology: physiology
              ? SleepPhysiology(
                  hrv: 50 + (i % 3).toDouble(),
                  restingHr: 50 + (i % 2).toDouble(),
                  respiration: abnormalLastRespiration && i == 1 ? 30 : 14,
                  temperature: 0,
                  stress: 20,
                  trainingLoad: 40,
                  source: source,
                  hrvSource: unknownHrvSource ? 'unknown' : source,
                )
              : null,
        ),
      );
      awake.add(
        SleepWakeSpan(
          end,
          start.add(const Duration(days: 1)),
          SleepWakeState.awake,
        ),
      );
    }
    return (nights: nights, awake: awake);
  }

  SleepOrientation evaluate(_History input, {DateTime? at}) =>
      SleepOrientationModel.evaluate(
        date: day,
        bedtime: at ?? bedtime,
        nights: input.nights,
        awakeEvidence: input.awake,
        sleepSource: 'test',
      );

  test('published S transitions compose and preserve physical bounds', () {
    for (final state in [0.0, .1, .7, 1.0]) {
      for (final kind in [SleepWakeState.asleep, SleepWakeState.awake]) {
        final whole = SleepPressure.advance(state, 8, kind);
        final halves = SleepPressure.advance(
          SleepPressure.advance(state, 4, kind),
          4,
          kind,
        );
        expect(whole, closeTo(halves, 1e-12));
        expect(whole, inInclusiveRange(0, 1));
        expect(SleepPressure.advance(state, 0, kind), state);
      }
    }
    expect(
      () => SleepPressure.advance(double.nan, 1, SleepWakeState.awake),
      throwsArgumentError,
    );
    expect(
      () => SleepPressure.advance(.5, -1, SleepWakeState.awake),
      throwsArgumentError,
    );
    expect(
      () => SleepPressure.advance(.5, 1, SleepWakeState.unknown),
      throwsArgumentError,
    );
  });

  test(
    'paper example and periodic reference reproduce the documented arithmetic',
    () {
      expect(
        SleepPressure.referenceWake(8),
        closeTo(.09279451233933471, 1e-12),
      );
      expect(
        SleepPressure.rawHours(.72, .09),
        closeTo(8.73365447505531, 1e-12),
      );
      for (final b in [8.0, 8.25, 9.0, 10.0]) {
        final target = SleepPressure.referenceWake(b);
        final evening = SleepPressure.advance(
          target,
          24 - b,
          SleepWakeState.awake,
        );
        expect(
          SleepPressure.advance(evening, b, SleepWakeState.asleep),
          closeTo(target, 1e-12),
        );
        expect(SleepPressure.rawHours(evening, target), closeTo(b, 1e-12));
      }
    },
  );

  test('full classified history yields a model and a personal calibration', () {
    final result = evaluate(history());
    expect(result.modelled, isTrue);
    expect(result.calibrationNights, greaterThanOrEqualTo(10));
    expect(result.historyNights, 28);
    expect(result.coverage, closeTo(1, 1e-12));
    expect(result.duration, const Duration(hours: 8));
    expect(result.pressureHigh - result.pressureLow, lessThan(.0001));
    expect(result.issues, isNot(contains(SleepOrientationIssue.uncalibrated)));
  });

  test(
    'missing daytime classification stays unknown and cannot masquerade as awake',
    () {
      final data = history();
      final result = SleepOrientationModel.evaluate(
        date: day,
        bedtime: bedtime,
        nights: data.nights,
        sleepSource: 'test',
      );
      expect(result.modelled, isFalse);
      expect(result.duration, result.base);
      expect(result.coverage, lessThan(.5));
      expect(result.issues, contains(SleepOrientationIssue.uncertainTimeline));
      expect(result.calibrationNights, 0);
    },
  );

  test('no onset cannot produce a timed personal prediction', () {
    final result = SleepOrientationModel.evaluate(
      date: day,
      bedtime: null,
      nights: history().nights,
    );
    expect(result.modelled, isFalse);
    expect(result.evaluatedAt, isNull);
    expect(result.issues, contains(SleepOrientationIssue.missingBedtime));
  });

  test(
    'enough classification without physiology uses a labelled reference target',
    () {
      final result = evaluate(history(physiology: false));
      expect(result.modelled, isTrue);
      expect(result.calibrationNights, 0);
      expect(result.target, closeTo(SleepPressure.referenceWake(8), 1e-12));
      expect(result.issues, contains(SleepOrientationIssue.uncalibrated));
    },
  );

  test(
    'unknown measurement provenance does not become a personal calibration',
    () {
      final result = evaluate(history(unknownHrvSource: true));
      expect(result.calibrationNights, 0);
      expect(
        result.issues,
        contains(SleepOrientationIssue.unknownPhysiologySource),
      );
    },
  );

  test(
    'an anomalous optional respiration reading excludes that calibration night',
    () {
      final normal = evaluate(history());
      final anomaly = evaluate(history(abnormalLastRespiration: true));
      expect(anomaly.calibrationNights, normal.calibrationNights - 1);
    },
  );

  test('replay is idempotent and independent of incoming record order', () {
    final data = history();
    final first = evaluate(data).toJson();
    expect(evaluate(data).toJson(), first);
    expect(
      evaluate((
        nights: data.nights.reversed.toList(),
        awake: data.awake.reversed.toList(),
      )).toJson(),
      first,
    );
  });

  test(
    'the evaluated night and later outcomes never calibrate an earlier prediction',
    () {
      final data = history();
      final first = evaluate(data).toJson();
      final future = SleepModelNight(
        date: day,
        totalSleepSeconds: 14 * 3600,
        sleepStart: bedtime,
        sleepEnd: bedtime.add(const Duration(hours: 14)),
        source: 'test',
        physiology: const SleepPhysiology(
          hrv: 999,
          restingHr: 10,
          source: 'test',
        ),
        spans: [
          SleepWakeSpan(
            bedtime,
            bedtime.add(const Duration(hours: 14)),
            SleepWakeState.asleep,
          ),
        ],
      );
      expect(
        evaluate((
          nights: [...data.nights, future],
          awake: data.awake,
        )).toJson(),
        first,
      );
    },
  );

  test('a source switch cannot inherit the old source calibration', () {
    final old = history(source: 'old').nights;
    final recent = history(count: 9).nights;
    final result = evaluate((
      nights: [
        ...old.where((n) => n.date.isBefore(recent.first.date)),
        ...recent,
      ],
      awake: history().awake,
    ));
    // The calibration starts again with the new device; how long the athlete
    // sleeps counts from every device.
    expect(result.calibrationNights, 0);
    expect(result.historyNights, greaterThan(9));
    expect(result.issues, contains(SleepOrientationIssue.sourceChanged));
    expect(result.issues, contains(SleepOrientationIssue.uncalibrated));
  });

  test('one normal night does not erase the repeated short-night history', () {
    final result = evaluate(history(shortSequence: true));
    expect(result.shortNights7, 3);
    expect(result.observedNights7, 7);
    expect(result.issues, contains(SleepOrientationIssue.repeatedShortNights));
    expect(result.duration.inMinutes, inInclusiveRange(480, 540));
  });

  test(
    'contradictory classifications form uncertainty, never source-order preference',
    () {
      final a = DateTime.utc(2026, 1, 1);
      final b = a.add(const Duration(hours: 8));
      final trace = SleepPressureTrace(
        [
          SleepWakeSpan(a, b, SleepWakeState.asleep),
          SleepWakeSpan(a, b, SleepWakeState.awake),
        ],
        a,
        b,
      );
      expect(trace.hasConflict, isTrue);
      expect(trace.coverage(a, b), 0);
      final s = trace.at(b);
      expect(s.low, 0);
      expect(s.high, 1);
    },
  );

  test(
    'a known nap reduces S without subtracting a fixed amount of night sleep',
    () {
      final a = DateTime.utc(2026, 1, 1);
      final b = a.add(const Duration(hours: 24));
      final common = SleepWakeSpan(
        a,
        a.add(const Duration(hours: 8)),
        SleepWakeState.asleep,
      );
      final noNap = SleepPressureTrace(
        [
          common,
          SleepWakeSpan(
            a.add(const Duration(hours: 8)),
            b,
            SleepWakeState.awake,
          ),
        ],
        a,
        b,
      );
      final nap = SleepPressureTrace(
        [
          common,
          SleepWakeSpan(
            a.add(const Duration(hours: 8)),
            a.add(const Duration(hours: 16)),
            SleepWakeState.awake,
          ),
          SleepWakeSpan(
            a.add(const Duration(hours: 16)),
            a.add(const Duration(hours: 17)),
            SleepWakeState.asleep,
          ),
          SleepWakeSpan(
            a.add(const Duration(hours: 17)),
            b,
            SleepWakeState.awake,
          ),
        ],
        a,
        b,
      );
      expect(nap.at(b).high, lessThan(noNap.at(b).high));
    },
  );

  test('small absolute pressure bounds do not establish a personal target', () {
    final data = history();
    final nights = data.nights.map((n) {
      final end = n.sleepStart!.add(const Duration(hours: 14));
      return SleepModelNight(
        date: n.date,
        totalSleepSeconds: 14 * 3600,
        sleepStart: n.sleepStart,
        sleepEnd: end,
        source: n.source,
        physiology: n.physiology,
        spans: [SleepWakeSpan(n.sleepStart!, end, SleepWakeState.asleep)],
      );
    }).toList();
    final result = evaluate((nights: nights, awake: <SleepWakeSpan>[]));
    expect(result.calibrationNights, 0);
    expect(result.issues, contains(SleepOrientationIssue.uncalibrated));
    expect(result.modelled, isFalse);
  });

  test(
    'elapsed time across DST offsets is used rather than wall-clock subtraction',
    () {
      final a = DateTime.parse('2026-10-25T01:00:00+02:00');
      final b = DateTime.parse('2026-10-25T03:00:00+01:00');
      expect(b.difference(a).inHours, 3);
      final trace = SleepPressureTrace(
        [SleepWakeSpan(a, b, SleepWakeState.asleep)],
        a,
        b,
      );
      expect(trace.at(b).high, closeTo(math.exp(-3 / 4.2), 1e-12));
    },
  );

  test(
    'a separate nap record is preserved without counting another main night',
    () {
      final data = history();
      final start = bedtime.subtract(const Duration(hours: 10));
      final end = start.add(const Duration(hours: 1));
      final awake = <SleepWakeSpan>[];
      for (final span in data.awake) {
        if (span.start.isBefore(end) && span.end.isAfter(start)) {
          awake.add(SleepWakeSpan(span.start, start, SleepWakeState.awake));
          awake.add(SleepWakeSpan(end, span.end, SleepWakeState.awake));
        } else {
          awake.add(span);
        }
      }
      final nap = SleepModelNight(
        date: data.nights.last.date,
        totalSleepSeconds: 3600,
        sleepStart: start,
        sleepEnd: end,
        source: 'test',
        spans: [SleepWakeSpan(start, end, SleepWakeState.asleep)],
      );
      final withNap = evaluate((nights: [...data.nights, nap], awake: awake));
      final withoutNap = evaluate(data);
      expect(withNap.historyNights, withoutNap.historyNights);
      expect(withNap.observedNights7, 7);
      expect(withNap.pressureHigh, lessThan(withoutNap.pressureHigh));
      expect(withNap.coverage, closeTo(1, 1e-12));
    },
  );
}
