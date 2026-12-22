import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/metric_history_provider.dart';
import 'package:fjelia_core/models/chart_point.dart';
import 'package:fjelia/widgets/metric_detail_sheet.dart';
import 'package:fjelia/widgets/device_nights_card.dart';
import 'package:fjelia/theme/fjelia_style.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final start = DateTime(2026, 11, 22), end = DateTime(2026, 12, 6);
  HrvNightSource night(int day, String source, double rmssd, [double? c]) =>
      HrvNightSource(
        date: DateTime(2026, 11, 22 + day),
        source: source,
        rmssd: rmssd,
        coverage: c,
        kind: 'measured',
        updatedAt: end,
      );

  Future<void> show(WidgetTester tester, List<HrvNightSource> nights) =>
      tester.pumpWidget(
        ProviderScope(
          overrides: [
            hrvNightsBySourceProvider.overrideWith((ref) async => nights),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: Builder(
                  builder: (context) => DeviceNightsCard.hrv(
                    start: start,
                    end: end,
                    title: AppLocalizations.of(context).hrvByDeviceTitle,
                    note: AppLocalizations.of(context).hrvByDeviceNote,
                    emptyText: AppLocalizations.of(context).noHrvReadingsInThis,
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  testWidgets('one line per device, each with its own average', (tester) async {
    await show(tester, [
      for (var d = 0; d < 14; d++) night(d, 'garmin_api', 38 + d % 3 * 2),
      night(12, 'fjelia_ecg', 28.8),
      night(13, 'fjelia_ecg', 29.2),
      night(10, 'hilo_ble', 36.2, .91),
      night(11, 'hilo_ble', 21.9, 1),
      night(13, 'hilo_ble', 27.5, .4),
      // Outside the period: not shown.
      night(-5, 'coros', 50),
    ]);
    await tester.pumpAndSettle();
    expect(find.text('SLEEP HRV BY DEVICE'), findsOneWidget);
    expect(find.text('Garmin'), findsOneWidget);
    expect(find.text('Polar H10'), findsOneWidget);
    expect(find.text('Hilo / Aktiia · Estimated'), findsOneWidget);
    expect(find.text('Ø 29 ms · 2 nights'), findsOneWidget);
    expect(find.text('Ø 40 ms · 14 nights'), findsOneWidget);
    expect(find.text('COROS'), findsNothing);
    final chart = tester.widget<LineChart>(find.byType(LineChart));
    final bars = chart.data.lineBarsData;
    expect(bars, hasLength(3));
    // The bracelet's estimate is dashed, the others solid.
    expect(bars.where((b) => b.dashArray != null), hasLength(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a single device is one line', (tester) async {
    await show(tester, [
      for (var d = 0; d < 14; d++) night(d, 'garmin_api', 40),
    ]);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LineChart>(find.byType(LineChart)).data.lineBarsData,
      hasLength(1),
    );
  });

  testWidgets('no device in view says so', (tester) async {
    await show(tester, const []);
    await tester.pumpAndSettle();
    expect(find.byType(LineChart), findsNothing);
    expect(find.text('No HRV readings in this period'), findsOneWidget);
  });

  testWidgets('the HRV sheet is one chart of all devices, nothing else', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          selectedDateProvider.overrideWith((_) => DateTime(2026, 12, 5)),
          metricHistoryProvider(HealthMetric.hrv).overrideWith(
            (_) async => [ChartPoint(DateTime(2026, 12, 5), 28.8)],
          ),
          hrvNightsBySourceProvider.overrideWith(
            (ref) async => [
              night(13, 'garmin_api', 40),
              night(13, 'fjelia_ecg', 28.8),
              night(13, 'hilo_ble', 27.5, .91),
            ],
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: MetricDetailSheet(metric: HealthMetric.hrv),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LineChart), findsOneWidget);
    expect(find.byType(DeviceNightsCard), findsOneWidget);
    // No spot-reading tiles, no posture switch.
    expect(find.byType(SegmentedButton<String>), findsNothing);
    expect(find.text('Before training'), findsNothing);
    expect(find.text('Resting'), findsNothing);
    expect(tester.takeException(), isNull);
    // The database's streams close with the tree.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  });

  HrvNightSource rhrNight(int day, String source, double bpm) => HrvNightSource(
    date: DateTime(2026, 11, 22 + day),
    source: source,
    restingHr: bpm,
    kind: 'measured',
    updatedAt: end,
  );

  testWidgets('resting heart rate shows a line per device in bpm', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          restingHrNightsBySourceProvider.overrideWith(
            (ref) async => [
              for (var d = 0; d < 14; d++) rhrNight(d, 'garmin_api', 48),
              rhrNight(13, 'whoop', 45),
            ],
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: Builder(
                builder: (context) => DeviceNightsCard.restingHr(
                  start: start,
                  end: end,
                  title: AppLocalizations.of(context).rhrByDeviceTitle,
                  note: AppLocalizations.of(context).rhrByDeviceNote,
                  emptyText: AppLocalizations.of(context).noRhrReadingsInThis,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('SLEEP RESTING HEART RATE BY DEVICE'), findsOneWidget);
    expect(find.text('Garmin'), findsOneWidget);
    expect(find.text('WHOOP (Bluetooth)'), findsOneWidget);
    expect(find.text('Ø 48 bpm · 14 nights'), findsOneWidget);
    expect(find.text('Ø 45 bpm · 1 night'), findsOneWidget);
    expect(
      tester.widget<LineChart>(find.byType(LineChart)).data.lineBarsData,
      hasLength(2),
    );
    expect(tester.takeException(), isNull);
  });

  test('every device keeps its color, its own in light and dark', () {
    addTearDown(() => Fjelia.style = FjeliaStyle.dark);
    for (final style in [FjeliaStyle.dark, FjeliaStyle.light]) {
      Fjelia.style = style;
      expect(deviceNightColor('garmin_api'), deviceNightColor('garmin'));
      expect(deviceNightColor('whoop'), deviceNightColor('ownoop'));
      // The strap and the H10 were two greens; now four clear hues.
      expect({
        for (final s in ['garmin_api', 'fjelia_ecg', 'hilo_ble', 'whoop'])
          deviceNightColor(s),
      }, hasLength(4));
    }
    Fjelia.style = FjeliaStyle.dark;
    final dark = deviceNightColor('garmin_api');
    Fjelia.style = FjeliaStyle.light;
    expect(deviceNightColor('garmin_api'), isNot(dark));
  });
}
