import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/services/blood_pressure_chart_data.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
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
import 'package:fjelia_core/services/hilo/offline_bp.dart';

BpMeasurement reading(DateTime date, int sys, int dia) => BpMeasurement(
  id: sys,
  measuredAt: date,
  timezone: 'UTC',
  systolic: sys,
  diastolic: dia,
  heartRate: 60,
  measurementType: 'POD',
);

void main() {
  test('BP axis follows readings with rounded padding and a nonzero span', () {
    final normal = BpAxisRange.fromValues([75, 125]);
    expect(normal.minimum, 70);
    expect(normal.maximum, 130);
    final high = BpAxisRange.fromValues([110, 205]);
    expect(high.minimum, 100);
    expect(high.maximum, 220);
    final single = BpAxisRange.fromValues([80, 80]);
    expect(single.minimum, 70);
    expect(single.maximum, 90);
    expect(BpAxisRange.fromValues([]).maximum, 160);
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

  testWidgets('the offline check counts only the readings it never saw, in '
      'one line', (tester) async {
    OfflineBpCheck check(DateTime at, double cuff, double v3, double base) =>
        OfflineBpCheck(
          at: at,
          cuff: BpValue(cuff, 80),
          estimate: BpValue(v3, 80),
          baseline: BpValue(base, 80),
        );
    Widget text(List<OfflineBpCheck> checks) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: OfflineBpCheckText(checks)),
    );
    final before = offlineBpV3FixedAt.subtract(const Duration(days: 1));
    await tester.pumpWidget(text([check(before, 130, 134, 136)]));
    expect(
      find.textContaining('on check the offline estimate'),
      findsOneWidget,
    );

    final after = offlineBpV3FixedAt.add(const Duration(hours: 3));
    await tester.pumpWidget(
      text([check(before, 130, 134, 136), check(after, 140, 138, 133)]),
    );
    expect(
      find.textContaining(
        ': ±2.0/0.0 mmHg (your average alone ±7.0/0.0) · 1 reading',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('· 2 readings'), findsNothing);
    expect(
      find.byKey(const ValueKey('bp-offline-pulse-mismatch')),
      findsNothing,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: OfflineBpCheckText([
            check(before, 130, 134, 136),
          ], pulseMismatches: 1),
        ),
      ),
    );
    expect(
      find.text(
        '1 cuff reading left out: pod and cuff counted different pulses.',
      ),
      findsOneWidget,
    );
  });

  test('cuff readings are kept apart from the bracelet\'s', () {
    BpMeasurement typed(int id, String type) => BpMeasurement(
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
}
