import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/providers/polar_h10_provider.dart';
import 'package:fjelia/screens/bloodpressure/offline_bp_calibration_card.dart';
import 'package:fjelia/screens/ocr/manual_entry_sheet.dart';
import 'package:fjelia/services/offline_bp_calibration_store.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart' show BpValue;
import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/offline_bp_fixture.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pump(WidgetTester tester, OfflineBp Function() bp) async {
    tester.view.physicalSize = const Size(1200, 2400);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [offlineBpProvider.overrideWith((ref) async => bp())],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(
            body: SingleChildScrollView(child: OfflineBpCalibrationCard()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('without a calibration, the history\'s cuff measurements '
      'calibrate at a tap', (tester) async {
    final candidate = offlineBpFixtureCalibration();
    final now = candidate.at.add(const Duration(hours: 1));
    var saved = false;
    await pump(
      tester,
      () => OfflineBp(
        const [],
        calibration: OfflineBpCalibrationStatus.of(
          calibrations: [if (saved) candidate],
          cuff: offlineBpFixtureRounds,
          now: now,
        ),
        candidate: saved ? null : candidate,
      ),
    );
    expect(find.text('Not calibrated yet.'), findsOneWidget);
    expect(
      find.text('Cuff measurements for the next calibration: 3 of 3'),
      findsOneWidget,
    );
    saved = true;
    await tester.tap(find.byKey(const ValueKey('offline-bp-calibrate')));
    await tester.pumpAndSettle();
    final kept = await const OfflineBpCalibrationStore().load();
    expect(kept.single.at, candidate.at);
    expect(find.byKey(const ValueKey('offline-bp-calibrated')), findsOneWidget);
    expect(find.textContaining('from 3 cuff measurements'), findsOneWidget);
  });

  testWidgets('too few measurements: the button waits and says how many are '
      'missing', (tester) async {
    await pump(
      tester,
      () => OfflineBp(
        const [],
        calibration: OfflineBpCalibrationStatus.of(
          calibrations: const [],
          cuff: offlineBpFixtureRounds.take(2).toList(),
          now: offlineBpFixtureStart.add(const Duration(days: 3)),
        ),
      ),
    );
    final button = tester.widget<FilledButton>(
      find.byKey(const ValueKey('offline-bp-calibrate')),
    );
    expect(button.onPressed, isNull);
    expect(
      find.textContaining('2 more cuff measurements needed'),
      findsOneWidget,
    );
  });

  testWidgets('a calibration shows its checks and asks for the weekly one', (
    tester,
  ) async {
    final c = offlineBpFixtureCalibration();
    final check = offlineBpRound(c.at.add(const Duration(days: 1)), 65);
    await pump(
      tester,
      () => OfflineBp(
        const [],
        calibration: OfflineBpCalibrationStatus.of(
          calibrations: [c],
          cuff: [...offlineBpFixtureRounds, ...check],
          now: c.at.add(const Duration(days: 9)),
        ),
      ),
    );
    expect(find.textContaining('Check, day 1: off by'), findsOneWidget);
    expect(find.byKey(const ValueKey('offline-bp-check-due')), findsOneWidget);
  });

  testWidgets('the checks sum up as ISO counts them, beside the calibration '
      'value alone, and change tests show how far each rose', (tester) async {
    final c = offlineBpFixtureCalibration();
    final checks = [
      ...offlineBpRound(c.at.add(const Duration(days: 2)), 60, offset: 2),
      ...offlineBpRound(c.at.add(const Duration(days: 5)), 80, offset: -2),
    ];
    final rest = c.at.add(const Duration(days: 6));
    await pump(
      tester,
      () => OfflineBp(
        const [],
        calibration: OfflineBpCalibrationStatus.of(
          calibrations: [c],
          cuff: [...offlineBpFixtureRounds, ...checks],
          now: c.at.add(const Duration(days: 6)),
        ),
        changeTests: [
          OfflineBpChangeTest(
            at: rest,
            restCuff: const BpValue(120, 80),
            raisedCuff: const BpValue(142, 93),
            restEstimate: const BpValue(121, 80),
            raisedEstimate: const BpValue(133, 86),
          ),
        ],
      ),
    );
    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey('offline-bp-accuracy')))
          .data,
      matches(
        RegExp(
          r'^2 checks so far: offline [+−]\d+ ± \d+ / [+−]\d+ ± \d+ mmHg · '
          r'calibration value alone [+−]\d+ ± \d+ / [+−]\d+ ± \d+ mmHg$',
        ),
      ),
    );
    expect(find.textContaining('ISO 81060-2'), findsOneWidget);
    expect(
      find.textContaining(': cuff +22/+13, offline +12/+6 mmHg'),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('offline-bp-change-test')),
      findsOneWidget,
    );
  });

  testWidgets('"+" offers both measurements with pod and cuff only when both '
      'are paired', (tester) async {
    for (final ready in [false, true]) {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            hiloCalibrationReadyProvider.overrideWith((ref) async => ready),
            polarH10PairedProvider.overrideWith((ref) async => null),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale('en'),
            home: Scaffold(body: ManualEntrySheet()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Measure now (offline)', skipOffstage: false),
        ready ? findsOneWidget : findsNothing,
      );
      expect(
        find.text('24 h BP measurement (offline)', skipOffstage: false),
        ready ? findsOneWidget : findsNothing,
      );
    }
  });
}
