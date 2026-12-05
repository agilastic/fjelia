import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/widgets/hrv_device_nights_card.dart';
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
                child: HrvDeviceNightsCard(start: start, end: end),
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

  testWidgets('a single device is already the chart above: no card', (
    tester,
  ) async {
    await show(tester, [
      for (var d = 0; d < 14; d++) night(d, 'garmin_api', 40),
    ]);
    await tester.pumpAndSettle();
    expect(find.byType(LineChart), findsNothing);
  });

  test('every device keeps its color', () {
    expect(hrvDeviceColor('garmin_api'), hrvDeviceColor('garmin_api'));
    expect({
      for (final s in ['garmin_api', 'fjelia_ecg', 'hilo_ble', 'coros'])
        hrvDeviceColor(s),
    }, hasLength(4));
  });
}
