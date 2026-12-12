import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/providers/polar_h10_provider.dart';
import 'package:fjelia/screens/bloodpressure/offline_bp_calibration_card.dart';
import 'package:fjelia/screens/ocr/manual_entry_sheet.dart';
import 'package:fjelia/services/offline_bp_calibration_store.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart' show OwnoopDevice;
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

  testWidgets('the card offers the measurements only: calibrating asks for '
      'no one, and it shows no numbers', (tester) async {
    await pump(tester, () => OfflineBp.none);
    expect(
      find.byKey(const ValueKey('offline-bp-measure-now')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('offline-bp-24h')), findsOneWidget);
    expect(find.byKey(const ValueKey('offline-bp-calibrate')), findsNothing);
    expect(find.byType(Text), findsNWidgets(3));
  });

  test('without a calibration, enough cuff rounds make the first one by '
      'themselves', () {
    final now = offlineBpFixtureCalibration().at.add(const Duration(days: 1));
    final status = OfflineBpCalibrationStatus.of(
      calibrations: const [],
      cuff: offlineBpFixtureRounds,
      now: now,
    );
    expect(
      offlineBpAutoCalibrate(
        status,
        offlineBpFixtureCalibration(),
        afterSeries: false,
        now: now,
      ),
      isTrue,
    );
  });

  testWidgets('"+" offers "Measure blood pressure" with any wearable or '
      'cuff, the 24 h day only with pod and cuff', (tester) async {
    const strap = OwnoopDevice(
      id: 'strap',
      name: 'Ownoop',
      family: DeviceFamily.ownoop5,
    );
    for (final (hilo, paired, measure, day) in [
      (false, null, false, false),
      (true, null, true, true),
      (false, strap, true, false),
    ]) {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            hiloCalibrationReadyProvider.overrideWith((ref) async => hilo),
            hiloPodReadyProvider.overrideWith((ref) async => hilo),
            ownoopPairedProvider.overrideWith((ref) async => paired),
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
        find.text('Measure blood pressure', skipOffstage: false),
        measure ? findsOneWidget : findsNothing,
      );
      expect(
        find.text('24 h BP measurement (offline)', skipOffstage: false),
        day ? findsOneWidget : findsNothing,
      );
    }
  });
}
