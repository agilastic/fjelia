import 'dart:async';

import 'package:fjelia/providers/blood_pressure_insights_provider.dart';
import 'package:fjelia/providers/btwop_bp_provider.dart';
import 'package:fjelia/providers/btwop_provider.dart'
    show btwopPairedProvider, BtwopDevice, DeviceFamily;
import 'package:fjelia_core/services/hilo/offline_bp.dart'
    show BpValue, OfflineBpScore;
import 'package:fjelia_core/services/btwop_bp_fit.dart' show BtwopBpProgress;
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/services/blood_pressure_chart_data.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/screens/bloodpressure/bp_screen.dart';
import 'package:fjelia/screens/bloodpressure/bp_variation_chart.dart';

BpMeasurement reading(DateTime date, int sys, int dia) => BpMeasurement(
  sampleCount: 1,
  kind: 'measured',
  id: sys,
  measuredAt: date,
  timezone: 'UTC',
  systolic: sys,
  diastolic: dia,
  heartRate: 60,
  measurementType: 'POD',
);

void main() {
  testWidgets('WHOOP research series remains in the fullscreen chart', (
    tester,
  ) async {
    final day = DateTime(2026, 12, 10);
    final points = <BpPoint>[
      (at: day.add(const Duration(hours: 23)), systolic: 129, diastolic: 77),
    ];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BpVariationChart(
            buckets: bpVariationBuckets(
              [],
              day,
              day.add(const Duration(days: 1)),
              BpPeriod.day,
            ),
            period: BpPeriod.day,
            btwop: points,
            now: day,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('WHOOP (research)'), findsOneWidget);
    expect(find.text('No measurements in this period'), findsNothing);
    await tester.tap(find.byIcon(Icons.fullscreen_rounded));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<BpVariationChart>(find.byType(BpVariationChart).last)
          .btwop,
      points,
    );
    expect(find.text('WHOOP (research)'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
  });

  testWidgets('the unchecked strap estimate is named so, also in the fullscreen chart', (
    tester,
  ) async {
    final day = DateTime(2026, 12, 10);
    final points = <BpPoint>[
      (at: day.add(const Duration(hours: 23)), systolic: 129, diastolic: 77),
    ];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BpVariationChart(
            buckets: bpVariationBuckets(
              [],
              day,
              day.add(const Duration(days: 1)),
              BpPeriod.day,
            ),
            period: BpPeriod.day,
            btwop: points,
            btwopUnchecked: true,
            now: day,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('WHOOP (unchecked)'), findsOneWidget);
    expect(find.text('No measurements in this period'), findsNothing);
    await tester.tap(find.byIcon(Icons.fullscreen_rounded));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<BpVariationChart>(find.byType(BpVariationChart).last)
          .btwop,
      points,
    );
    expect(find.text('WHOOP (unchecked)'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
  });

  testWidgets('BP chart stays mounted during repeated sync refreshes', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    final day = DateTime(2026, 2, 10);
    final refresh = StateProvider<int>((ref) => 0);
    final data = (
      summary: null,
      buckets: bpVariationBuckets(
        [reading(day.add(const Duration(hours: 9)), 125, 75)],
        day,
        day.add(const Duration(days: 1)),
        BpPeriod.day,
      ),
      reference: <BpPoint>[],
      cuff: <BpPoint>[],
    );
    final pending =
        Completer<
          ({
            Null summary,
            List<BpVariationBucket> buckets,
            List<BpPoint> reference,
            List<BpPoint> cuff,
          })
        >();
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        offlineBpProvider.overrideWith((ref) async => OfflineBp.none),
        podRecordingTimesProvider.overrideWith((ref, day) async => []),
        btwopBpProvider.overrideWith((ref) async => []),
        archiveCuffReadingsProvider.overrideWith((ref) async => []),
        bloodPressureInsightsProvider.overrideWith(
          (ref, request) =>
              ref.watch(refresh) == 0 ? Future.value(data) : pending.future,
        ),
      ],
    );
    container.read(selectedDateProvider.notifier).state = day;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: BpScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byType(BpVariationChart),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    final element = tester.element(find.byType(BpVariationChart));
    for (var i = 0; i < 5; i++) {
      container.read(refresh.notifier).state++;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      expect(find.byType(BpVariationChart), findsOneWidget);
      expect(
        identical(tester.element(find.byType(BpVariationChart)), element),
        isTrue,
      );
      expect(find.byType(LinearProgressIndicator), findsNothing);
    }
    pending.complete(data);
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await db.close();
  });

  testWidgets('a paired strap whose blood pressure is not drawn says why on '
      'the blood pressure page; once drawn the card goes', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    final day = DateTime(2026, 2, 10);
    final data = (
      summary: null,
      buckets: bpVariationBuckets(
        [reading(day.add(const Duration(hours: 9)), 125, 75)],
        day,
        day.add(const Duration(days: 1)),
        BpPeriod.day,
      ),
      reference: <BpPoint>[],
      cuff: <BpPoint>[],
    );
    Future<void> show(BtwopBpProgress progress) async {
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          offlineBpProvider.overrideWith((ref) async => OfflineBp.none),
          podRecordingTimesProvider.overrideWith((ref, day) async => []),
          btwopBpProvider.overrideWith((ref) async => []),
          btwopPairedProvider.overrideWith(
            (ref) async => const BtwopDevice(
              id: 's',
              name: 'WHOOP',
              family: DeviceFamily.btwop5,
            ),
          ),
          btwopBpProgressProvider.overrideWith((ref) async => progress),
          archiveCuffReadingsProvider.overrideWith((ref) async => []),
          bloodPressureInsightsProvider.overrideWith(
            (ref, request) => Future.value(data),
          ),
        ],
      );
      addTearDown(container.dispose);
      container.read(selectedDateProvider.notifier).state = day;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: BpScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await show(
      const BtwopBpProgress(
        teacherPairs: 50,
        cuffPairs: 10,
        checks: 7,
        showable: false,
        cuffTaught: false,
        score: OfflineBpScore(
          count: 7,
          estimate: BpValue(9, 6),
          baseline: BpValue(7, 5),
        ),
      ),
    );
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('bp-btwop-not-better')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byKey(const ValueKey('bp-btwop-score')), findsOneWidget);
    // Not shown, but it may be looked at as unchecked research.
    expect(find.byKey(const ValueKey('bp-btwop-unchecked')), findsOneWidget);
    // Measuring (now, or 24 h) is in the + menu, not on this page.
    expect(find.byKey(const ValueKey('offline-bp-calibration')), findsNothing);

    await show(
      const BtwopBpProgress(
        teacherPairs: 50,
        cuffPairs: 10,
        checks: 7,
        showable: true,
        cuffTaught: false,
      ),
    );
    expect(find.byKey(const ValueKey('bp-btwop-calibration')), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await db.close();
  });

  test('BP axis fits the readings closely, on steps of 5, with a nonzero '
      'span', () {
    final normal = BpAxisRange.fromValues([75, 125]);
    expect(normal.minimum, 70);
    expect(normal.maximum, 130);
    final high = BpAxisRange.fromValues([110, 205]);
    expect(high.minimum, 105);
    expect(high.maximum, 210);
    final today = BpAxisRange.fromValues([59, 76, 113, 135]);
    expect((today.minimum, today.maximum), (55.0, 140.0));
    final single = BpAxisRange.fromValues([80, 80]);
    expect(single.minimum, 75);
    expect(single.maximum, 85);
    expect(BpAxisRange.fromValues([]).maximum, 160);
  });

  testWidgets('fullscreen lifts the portrait lock while open, so the chart '
      'turns with the phone, and sets it again on close', (tester) async {
    final calls = <List<String>>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemChrome.setPreferredOrientations') {
          calls.add((call.arguments as List).cast<String>());
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final day = DateTime(2026, 2, 10);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BpVariationChart(
            buckets: bpVariationBuckets(
              [reading(DateTime(2026, 2, 10, 9), 124, 76)],
              day,
              day.add(const Duration(days: 1)),
              BpPeriod.day,
            ),
            period: BpPeriod.day,
          ),
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.fullscreen_rounded));
    await tester.pumpAndSettle();
    expect(calls.last, contains('DeviceOrientation.landscapeLeft'));
    expect(find.byType(RotatedBox), findsNothing);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(calls.last, [
      'DeviceOrientation.portraitUp',
      'DeviceOrientation.portraitDown',
    ]);
  });
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'hourly bars preserve both pressure ranges and averages; gaps stay empty',
    () {
      final start = DateTime(2026, 10, 19);
      final buckets = bpVariationBuckets(
        [
          reading(DateTime(2026, 10, 19, 8, 10), 110, 60),
          reading(DateTime(2026, 10, 19, 8, 50), 140, 80),
          reading(DateTime(2026, 10, 20), 200, 100),
        ],
        start,
        DateTime(2026, 10, 20),
        BpPeriod.day,
      );
      expect(buckets.length, 24);
      expect(buckets[8].minimum(true), 110);
      expect(buckets[8].maximum(true), 140);
      expect(buckets[8].average(true), 125);
      expect(buckets[8].minimum(false), 60);
      expect(buckets[8].maximum(false), 80);
      expect(buckets[8].average(false), 70);
      expect(buckets[9].readings, isEmpty);
      expect(buckets.fold<int>(0, (sum, b) => sum + b.readings.length), 2);
    },
  );

  test('calendar month includes leap day and excludes next month', () {
    final buckets = bpVariationBuckets(
      [
        reading(DateTime(2024, 2, 29, 23), 120, 70),
        reading(DateTime(2024, 3, 1), 130, 80),
      ],
      DateTime(2024, 2),
      DateTime(2024, 3),
      BpPeriod.month,
    );
    expect(buckets.length, 29);
    expect(buckets.last.readings.length, 1);
  });

  testWidgets('Day, Week and Month use hourly/daily bars and period averages', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        // The archive is not read here: no offline estimate.
        offlineBpProvider.overrideWith((ref) async => OfflineBp.none),
        podRecordingTimesProvider.overrideWith((ref, day) async => []),
      ],
    );
    container.read(selectedDateProvider.notifier).state = DateTime(2026, 2, 10);
    await db.insertBpMeasurements([
      BpMeasurementsCompanion.insert(
        measuredAt: DateTime(2026, 2, 10, 8),
        systolic: 120,
        diastolic: 60,
        heartRate: 60,
      ),
      BpMeasurementsCompanion.insert(
        measuredAt: DateTime(2026, 2, 10, 9),
        systolic: 140,
        diastolic: 80,
        heartRate: 60,
      ),
      BpMeasurementsCompanion.insert(
        measuredAt: DateTime(2026, 2, 12, 8),
        systolic: 100,
        diastolic: 70,
        heartRate: 60,
      ),
    ]);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: BpScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('130/70'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('HOURLY VARIATION'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      tester
          .widget<BpVariationChart>(find.byType(BpVariationChart))
          .buckets
          .length,
      24,
    );
    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();
    expect(find.text('DAILY VARIATION'), findsOneWidget);
    expect(
      tester
          .widget<BpVariationChart>(find.byType(BpVariationChart))
          .buckets
          .length,
      7,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Month')),
      alignment: .5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Month'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<BpVariationChart>(find.byType(BpVariationChart))
          .buckets
          .length,
      28,
    );
    await tester.tap(find.byTooltip('Previous blood-pressure period'));
    await tester.pumpAndSettle();
    expect(find.text('January 2026'), findsOneWidget);
    expect(find.text('No measurements in this period'), findsOneWidget);
    await tester.tap(find.byTooltip('Next blood-pressure period'));
    await tester.pumpAndSettle();
    expect(find.text('February 2026'), findsOneWidget);
    await tester.tap(find.byTooltip('Fullscreen blood-pressure chart'));
    await tester.pumpAndSettle();
    expect(find.byType(BpChartFullscreen), findsOneWidget);
    final chart = find
        .descendant(
          of: find.byType(BpChartFullscreen),
          matching: find.byType(CustomPaint),
        )
        .last;
    final rect = tester.getRect(chart);
    // The default test viewport is already landscape.
    await tester.tapAt(
      Offset(
        rect.left + 34 + (rect.width - 42) * 9.5 / 28,
        rect.top + 8 + (150 - 130) / 100 * (rect.height - 36),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('bp-chart-tooltip')), findsOneWidget);
    expect(find.text('Sys'), findsOneWidget);
    expect(find.text('DIA'), findsOneWidget);
    expect(find.text('120–140 mmHg'), findsOneWidget);
    await tester.tapAt(
      Offset(rect.left + 34 + (rect.width - 42) * 1.5 / 28, rect.top + 20),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('bp-chart-tooltip')), findsNothing);
    await tester.tap(find.byTooltip('Close fullscreen blood-pressure chart'));
    await tester.pumpAndSettle();
    expect(find.byType(BpChartFullscreen), findsNothing);
    expect(find.text('February 2026'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await db.close();
  });

  test('offline estimates go to the hour or day they were measured in', () {
    final day = DateTime(2026, 2, 10);
    final hours = bpVariationBuckets(
      const [],
      day,
      day.add(const Duration(days: 1)),
      BpPeriod.day,
    );
    BpPoint at(DateTime t) => (at: t, systolic: 125, diastolic: 75);
    final byHour = bpPointBuckets(hours, BpPeriod.day, [
      at(DateTime(2026, 2, 10, 8, 30)),
      at(DateTime(2026, 2, 10, 8, 50)),
      at(DateTime(2026, 2, 11, 8, 30)),
    ]);
    expect(byHour[8], hasLength(2));
    expect(byHour.expand((b) => b), hasLength(2), reason: 'next day left out');
    final days = bpVariationBuckets(
      const [],
      day,
      day.add(const Duration(days: 7)),
      BpPeriod.week,
    );
    final byDay = bpPointBuckets(days, BpPeriod.week, [
      at(DateTime(2026, 2, 12, 23)),
    ]);
    expect(byDay[2], hasLength(1));
  });

  test('with offline readings they are the main series and Hilo\'s the '
      'reference; without, Hilo\'s are the main series', () {
    BpMeasurement typed(int minute, int sys, String type) => BpMeasurement(
      sampleCount: 1,
      kind: 'measured',
      id: minute,
      measuredAt: DateTime(2026, 2, 10, 9, minute),
      timezone: 'UTC',
      systolic: sys,
      diastolic: 70,
      heartRate: 60,
      measurementType: type,
    );
    final hilo = typed(0, 130, 'POD');
    final split = splitBpCuff([
      hilo,
      typed(1, 124, 'OFFLINE'),
      typed(2, 140, 'CUFF'),
    ]);
    expect(split.bracelet.map((r) => r.systolic), [124]);
    expect(split.reference.map((p) => p.systolic), [130]);
    expect(split.cuff.map((p) => p.systolic), [140]);
    final hiloOnly = splitBpCuff([hilo]);
    expect(hiloOnly.bracelet, [hilo]);
    expect(hiloOnly.reference, isEmpty);
    // The strap's stored estimates are their own series: not Hilo's main
    // one, nor its reference.
    final withStrap = splitBpCuff([
      hilo,
      typed(1, 124, 'OFFLINE'),
      typed(3, 118, 'OWNOOP'),
    ]);
    expect(withStrap.bracelet.map((r) => r.systolic), [124]);
    expect(withStrap.reference.map((p) => p.systolic), [130]);
  });

  testWidgets('Hilo\'s readings as reference have a legend and a line in the '
      'tooltip', (tester) async {
    final day = DateTime(2026, 2, 10);
    final buckets = bpVariationBuckets(
      [reading(DateTime(2026, 2, 10, 9, 10), 124, 76)],
      day,
      day.add(const Duration(days: 1)),
      BpPeriod.day,
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BpVariationChart(
            buckets: buckets,
            period: BpPeriod.day,
            reference: [
              (at: DateTime(2026, 2, 10, 9, 5), systolic: 131, diastolic: 82),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Hilo (reference)'), findsOneWidget);
    final rect = tester.getRect(
      find.byWidgetPredicate(
        (w) =>
            w is CustomPaint &&
            w.painter.runtimeType.toString() == '_VariationPainter',
      ),
    );
    final axis = BpAxisRange.fromValues([124, 76, 131, 82]);
    await tester.tapAt(
      Offset(
        rect.left + 34 + (rect.width - 42) * 9.5 / 24,
        rect.bottom -
            28 -
            (124 - axis.minimum) /
                (axis.maximum - axis.minimum) *
                (rect.height - 36),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Hilo 131/82 mmHg · 1 reading'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the offline estimate is the one lime series, with a legend and '
      'a line in the tooltip', (tester) async {
    final day = DateTime(2026, 2, 10);
    final buckets = bpVariationBuckets(
      [reading(DateTime(2026, 2, 10, 9, 10), 130, 80)],
      day,
      day.add(const Duration(days: 1)),
      BpPeriod.day,
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BpVariationChart(
            buckets: buckets,
            period: BpPeriod.day,
            offline: [
              (at: DateTime(2026, 2, 10, 9, 5), systolic: 127, diastolic: 79),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Offline estimate'), findsOneWidget);
    // Sys and dia are in the same legend.
    expect(find.text('Sys'), findsOneWidget);
    final legend = tester.widget<Icon>(
      find.byWidgetPredicate((w) => w is Icon && w.color == bpOfflineColor),
    );
    expect(legend.icon, Icons.circle_outlined);
    final rect = tester.getRect(
      find.byWidgetPredicate(
        (w) =>
            w is CustomPaint &&
            w.painter.runtimeType.toString() == '_VariationPainter',
      ),
    );
    final axis = BpAxisRange.fromValues([130, 80, 127, 79]);
    await tester.tapAt(
      Offset(
        rect.left + 34 + (rect.width - 42) * 9.5 / 24,
        rect.bottom -
            28 -
            (79 - axis.minimum) /
                (axis.maximum - axis.minimum) *
                (rect.height - 36),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Offline 127/79 mmHg · 1 recording'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('cuff readings are kept apart from the bracelet\'s', () {
    BpMeasurement typed(int id, String type) => BpMeasurement(
      sampleCount: 1,
      kind: 'measured',
      id: id,
      measuredAt: DateTime(2026, 2, 10, 8 + id),
      timezone: 'UTC',
      systolic: 120 + id,
      diastolic: 70,
      heartRate: 60,
      measurementType: type,
    );
    final split = splitBpCuff([
      typed(0, 'POD'),
      for (final (i, t) in ['CUFF', 'OMRON', 'BLE_STANDARD', 'MANUAL'].indexed)
        typed(i + 1, t),
    ]);
    expect(split.bracelet.single.measurementType, 'POD');
    expect(split.cuff.map((c) => c.systolic), [121, 122, 123, 124]);
  });

  testWidgets('cuff readings are blue squares with a legend and a line in '
      'the tooltip', (tester) async {
    final day = DateTime(2026, 2, 10);
    final buckets = bpVariationBuckets(
      [reading(DateTime(2026, 2, 10, 9, 10), 130, 80)],
      day,
      day.add(const Duration(days: 1)),
      BpPeriod.day,
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BpVariationChart(
            buckets: buckets,
            period: BpPeriod.day,
            cuff: [
              (at: DateTime(2026, 2, 10, 9, 30), systolic: 136, diastolic: 79),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Cuff reading'), findsOneWidget);
    final rect = tester.getRect(
      find.byWidgetPredicate(
        (w) =>
            w is CustomPaint &&
            w.painter.runtimeType.toString() == '_VariationPainter',
      ),
    );
    // The axis runs from 70 to 150; tap at 79 in the 9 o'clock hour.
    await tester.tapAt(
      Offset(
        rect.left + 34 + (rect.width - 42) * 9.5 / 24,
        rect.bottom - 28 - (79 - 70) / 80 * (rect.height - 36),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Cuff 136/79 mmHg · 1 reading'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a day shows the hours around its data and the present, '
      'fullscreen the whole day', (tester) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final day = DateTime(2026, 12, 9);
    final buckets = bpVariationBuckets(
      [
        for (var h = 0; h < 8; h++)
          reading(DateTime(2026, 12, 9, h, 20), 122 + h, 63 + h),
      ],
      day,
      day.add(const Duration(days: 1)),
      BpPeriod.day,
    );
    Future<int> shown({
      bool fullscreen = false,
      List<BpVariationBucket>? of,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              height: 700,
              child: BpVariationChart(
                buckets: of ?? buckets,
                period: BpPeriod.day,
                cuff: [
                  if (of == null)
                    (
                      at: DateTime(2026, 12, 9, 6, 10),
                      systolic: 120,
                      diastolic: 76,
                    ),
                ],
                fullscreen: fullscreen,
                now: DateTime(2026, 12, 9, 7, 43),
              ),
            ),
          ),
        ),
      );
      final painter =
          tester
                  .widget<CustomPaint>(
                    find.byWidgetPredicate(
                      (w) =>
                          w is CustomPaint &&
                          w.painter.runtimeType.toString() ==
                              '_VariationPainter',
                    ),
                  )
                  .painter
              as dynamic;
      expect(tester.takeException(), isNull);
      return (painter.buckets as List).length;
    }

    // 0 to 7 h of readings at 7:43: up to 8 h, the hour after the last.
    expect(await shown(), 9);
    expect(await shown(fullscreen: true), 24);
  });
}
