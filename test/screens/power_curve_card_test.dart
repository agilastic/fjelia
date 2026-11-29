import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/power_curve_provider.dart';
import 'package:fjelia/providers/visibility_provider.dart';
import 'package:fjelia/screens/activities/power_curve_card.dart';
import 'package:fjelia_views/fjelia_views.dart' show PowerCurve;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _show(WidgetTester tester, PowerCurve curve) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [powerCurveProvider.overrideWith((_) async => curve)],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: PowerCurveCard(now: DateTime(2026, 11, 29)),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('best ride power, this year against last, with CP', (
    tester,
  ) async {
    // A rider holding 400 W for 3 min, 320 W for 20 min: CP between.
    await _show(
      tester,
      const PowerCurve(
        thisYear: {
          5: 900,
          60: 520,
          180: 400,
          300: 370,
          600: 345,
          1200: 320,
          3600: 290,
        },
        lastYear: {5: 850, 180: 380, 1200: 300},
      ),
    );
    expect(find.text('BEST POWER, RIDE'), findsOneWidget);
    expect(find.text('2026 against 2025'), findsOneWidget);
    expect(find.byType(LineChart), findsOneWidget);
    final chart = tester.widget<LineChart>(find.byType(LineChart));
    final lines = chart.data.lineBarsData;
    expect(lines, hasLength(2));
    expect(lines.last.spots.map((s) => s.y), contains(320));
    expect(lines.first.spots, hasLength(3), reason: 'last year: 3 durations');
    expect(find.textContaining('Critical power'), findsOneWidget);
    expect(find.text('2025'), findsOneWidget, reason: 'the key');
    expect(tester.takeException(), isNull);
  });

  testWidgets('without a ride with power, no card', (tester) async {
    await _show(tester, const PowerCurve(thisYear: {}, lastYear: {}));
    expect(find.text('BEST POWER, RIDE'), findsNothing);
  });

  test('it can be hidden like the other Training cards', () {
    expect(loadItemLabels, contains('power_curve'));
  });
}
