import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:fjelia/providers/polar_h10_provider.dart';
import 'package:fjelia/screens/onboarding/connect_health_screen.dart';
import 'package:fjelia/screens/onboarding/connect_polar_h10_screen.dart';
import 'package:fjelia/screens/settings/connections_tab.dart';
import 'package:fjelia/services/polar_h10_service.dart';
import 'package:fjelia/widgets/h10_battery.dart';
import 'package:fjelia/widgets/hrv_reminder_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Where each setting lives: the H10's own page holds its battery and the
/// post-training HRV reminder; the Apple Health page holds what Fjelia writes
/// back; the connection lists carry neither.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> show(
    WidgetTester tester,
    Widget home, {
    List<Override> overrides = const [],
  }) async {
    tester.view.physicalSize = const Size(1290, 2796);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({
      'polar_h10_id': 'AA:BB',
      'polar_h10_name': 'Polar H10 9F3A1B2C',
    });
    SharedPreferences.setMockInitialValues({});
  });

  final h10 = polarH10PairedProvider.overrideWith(
    (ref) async => const H10Device('AA:BB', 'Polar H10 9F3A1B2C', 0),
  );

  group('Polar H10 page', () {
    testWidgets('paired: battery and the HRV reminder are on it', (
      tester,
    ) async {
      await show(tester, const ConnectPolarH10Screen(), overrides: [h10]);
      expect(find.byType(PolarH10BatteryTile), findsOneWidget);
      expect(find.byType(HrvReminderTile), findsOneWidget);
    });

    testWidgets('opened the way the Bluetooth list opens it, they are there', (
      tester,
    ) async {
      // The settings list passes fromOnboarding: true to this screen.
      await show(
        tester,
        const ConnectPolarH10Screen(fromOnboarding: true),
        overrides: [h10],
      );
      expect(find.byType(PolarH10BatteryTile), findsOneWidget);
      expect(find.byType(HrvReminderTile), findsOneWidget);
    });

    testWidgets('not paired: nothing to show', (tester) async {
      await show(
        tester,
        const ConnectPolarH10Screen(),
        overrides: [polarH10PairedProvider.overrideWith((ref) async => null)],
      );
      expect(find.byType(PolarH10BatteryTile), findsNothing);
      expect(find.byType(HrvReminderTile), findsNothing);
    });
  });

  group('Apple Health page', () {
    testWidgets('connected: the two write-back switches are on it', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({
        'health_permissions_granted': true,
      });
      await show(tester, const ConnectHealthScreen(fromOnboarding: true));
      expect(find.byType(SwitchListTile), findsNWidgets(2));
    });

    testWidgets('not connected: no switches', (tester) async {
      await show(tester, const ConnectHealthScreen(fromOnboarding: true));
      expect(find.byType(SwitchListTile), findsNothing);
    });
  });

  group('small screens and large text', () {
    Future<void> narrow(
      WidgetTester tester,
      Widget home,
      List<Override> o,
    ) async {
      tester.view.physicalSize = const Size(640, 1136);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: o,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: home,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('H10 page holds up', (tester) async {
      await narrow(tester, const ConnectPolarH10Screen(), [h10]);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Apple Health page holds up', (tester) async {
      SharedPreferences.setMockInitialValues({
        'health_permissions_granted': true,
      });
      await narrow(
        tester,
        const ConnectHealthScreen(fromOnboarding: true),
        const [],
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('connection lists', () {
    final noOwnoop = ownoopPairedProvider.overrideWith((ref) async => null);

    testWidgets('Bluetooth devices carry no battery or reminder tile', (
      tester,
    ) async {
      await show(
        tester,
        const BluetoothDevicesPage(),
        overrides: [h10, noOwnoop],
      );
      expect(find.byType(PolarH10BatteryTile), findsNothing);
      expect(find.byType(HrvReminderTile), findsNothing);
    });

    testWidgets('tapping the H10 on the Bluetooth list lands on its own page', (
      tester,
    ) async {
      await show(
        tester,
        const BluetoothDevicesPage(),
        overrides: [h10, noOwnoop],
      );
      await tester.tap(find.text('Polar H10 9F3A1B2C'));
      await tester.pumpAndSettle();
      expect(find.byType(ConnectPolarH10Screen), findsOneWidget);
      expect(find.byType(PolarH10BatteryTile), findsOneWidget);
      expect(find.byType(HrvReminderTile), findsOneWidget);
    });

    testWidgets('Connections carries no Apple Health write-back switches', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({
        'health_permissions_granted': true,
      });
      await show(tester, const ConnectionsTab(), overrides: [noOwnoop]);
      // The one switch here is whether workouts go to the watch by themselves.
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is SwitchListTile &&
              w.key != const ValueKey('workout-auto-send'),
        ),
        findsNothing,
      );
    });

    testWidgets('Connected services has no offline blood-pressure tile', (
      tester,
    ) async {
      await show(tester, const ConnectedServicesPage(), overrides: [noOwnoop]);
      expect(find.text('Offline blood pressure'), findsNothing);
      expect(find.textContaining('calibration'), findsNothing);
    });
  });
}
