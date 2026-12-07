import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/screens/sleep/sleep_screen.dart';
import 'package:fjelia_core/models/garmin_data.dart';
import 'package:fjelia_core/models/scores.dart';
import 'package:fjelia_core/services/score_calculator.dart';
import 'package:fjelia_core/models/sleep_orientation.dart';
import 'package:fjelia/widgets/sleep_orientation_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2026, 12, 1);
  SleepData night({int? deviceNeed}) => SleepData(
    date: date,
    totalSleep: const Duration(hours: 7),
    deepSleep: const Duration(hours: 1),
    remSleep: const Duration(hours: 2),
    lightSleep: const Duration(hours: 4),
    awakeSleep: Duration.zero,
    sleepNeedSeconds: deviceNeed,
  );

  Future<void> open(
    WidgetTester tester,
    SleepData sleep,
    SleepScore score, {
    double scale = 1,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          selectedDateProvider.overrideWith((ref) => date),
          sleepDataProvider.overrideWith((ref, day) async => sleep),
          dayScoresProvider.overrideWith(
            (ref, day) async => DayScores(
              date: day,
              sleep: score,
              strain: const StrainScore(score: 0),
            ),
          ),
        ],
        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SleepScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'invalid zero device estimate displays a reference, never zero need',
    (tester) async {
      final sleep = night(deviceNeed: 0);
      await open(tester, sleep, const ScoreCalculator().calculateSleep(sleep)!);
      expect(find.text('SLEEP REFERENCE'), findsOneWidget);
      expect(find.text('8:00'), findsOneWidget);
      expect(find.text('0:00'), findsNothing);
      expect(find.textContaining('8 h reference'), findsOneWidget);
      expect(
        find.textContaining('does not establish full recovery'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('historical orientation states its evidence and limitations', (
    tester,
  ) async {
    final sleep = night();
    final basic = const ScoreCalculator().calculateSleep(sleep)!;
    await open(
      tester,
      sleep,
      SleepScore(
        score: basic.score,
        duration: basic.duration,
        need: const Duration(minutes: 510),
        deepPercent: basic.deepPercent,
        remPercent: basic.remPercent,
        efficiency: basic.efficiency,
        needSource: SleepNeedSource.historyReference,
        referenceNights: 14,
      ),
    );
    expect(find.text('SLEEP REFERENCE'), findsOneWidget);
    expect(find.text('8:30'), findsOneWidget);
    expect(find.textContaining('14 previous nights'), findsOneWidget);
    expect(
      find.textContaining('not a measured personal sleep need'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('device estimates are identified separately', (tester) async {
    final sleep = night(deviceNeed: 11 * 3600);
    await open(tester, sleep, const ScoreCalculator().calculateSleep(sleep)!);
    expect(find.text('DEVICE ESTIMATE'), findsOneWidget);
    expect(find.text('11:00'), findsOneWidget);
    expect(find.textContaining('8 h reference'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a bracelet night without stages shows no 0 % deep and REM '
      'sleep and is not scored as poor', (tester) async {
    final sleep = SleepData(
      date: date,
      totalSleep: const Duration(hours: 6, minutes: 40),
      deepSleep: Duration.zero,
      remSleep: Duration.zero,
      lightSleep: const Duration(hours: 6, minutes: 40),
      awakeSleep: Duration.zero,
      sleepStart: DateTime(2026, 12, 1, 0, 24),
      sleepEnd: DateTime(2026, 12, 1, 7, 4),
      source: 'hilo_ble',
    );
    final score = const ScoreCalculator().calculateSleep(sleep)!;
    expect(score.score, greaterThan(80));
    await open(tester, sleep, score);
    expect(find.text('0%'), findsNothing);
    expect(find.text('—'), findsNWidgets(2));
    expect(find.textContaining('below'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  SleepOrientation model({required bool available}) => SleepOrientation(
    date: date,
    evaluatedAt: date.subtract(const Duration(hours: 2)),
    base: const Duration(hours: 8),
    duration: Duration(minutes: available ? 525 : 480),
    lower: const Duration(minutes: 510),
    upper: const Duration(hours: 9),
    modelled: available,
    historyNights: 28,
    calibrationNights: available ? 15 : 0,
    observedNights7: 7,
    shortNights7: 3,
    coverage: available ? .98 : 1 / 3,
    target: .09,
    pressureLow: .72,
    pressureHigh: .73,
    deviceSource: 'garmin_api',
    issues: available
        ? {SleepOrientationIssue.repeatedShortNights}
        : {
            SleepOrientationIssue.uncertainTimeline,
            SleepOrientationIssue.uncalibrated,
          },
  );

  testWidgets('own model and Garmin estimate remain visibly distinct', (
    tester,
  ) async {
    final sleep = night(deviceNeed: 470 * 60);
    final score = const ScoreCalculator().calculateSleep(
      sleep,
      orientation: model(available: true),
    )!;
    await open(tester, sleep, score);
    expect(find.text('8:45'), findsOneWidget);
    expect(find.text('SLEEP REFERENCE'), findsOneWidget);
    expect(find.textContaining('Experimental adjustment'), findsOneWidget);
    await tester.ensureVisible(find.byType(SleepOrientationDetails));
    await tester.tap(find.byType(ExpansionTile));
    await tester.pumpAndSettle();
    expect(find.text('Device estimate: Garmin · 7:50.'), findsOneWidget);
    expect(find.text('Suitable calibration nights: 15.'), findsOneWidget);
    expect(find.textContaining('3 of 7 recorded nights'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'incomplete history shows own reference and retains Garmin as a comparison at large text size',
    (tester) async {
      final sleep = night(deviceNeed: 470 * 60);
      final score = const ScoreCalculator().calculateSleep(
        sleep,
        orientation: model(available: false),
      )!;
      await open(tester, sleep, score, scale: 2);
      expect(find.text('8:00'), findsOneWidget);
      expect(find.text('SLEEP REFERENCE'), findsOneWidget);
      expect(
        find.textContaining('Sleep/wake history has gaps'),
        findsOneWidget,
      );
      expect(find.text('Fjelia sleep orientation · 8:00'), findsOneWidget);
      await tester.ensureVisible(find.byType(SleepOrientationDetails));
      await tester.tap(find.byType(ExpansionTile));
      await tester.pumpAndSettle();
      expect(find.text('Device estimate: Garmin · 7:50.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
