import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/screens/onboarding/bluetooth_pair_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pairing a chest strap, a scale or a wristband: one page.
void main() {
  Future<void> open(
    WidgetTester tester, {
    required BluetoothPair pair,
    String? paired,
    Future<void> Function()? forget,
  }) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BluetoothPairPage(
          accent: Colors.red,
          icon: Icons.monitor_heart_outlined,
          title: 'Pair strap',
          subtitle: 'For HRV',
          info: 'Wet the strap',
          scanLabel: 'Scan for strap',
          notFound: 'No strap found: wear it',
          pair: pair,
          pairedName: paired,
          onForget: forget,
          extra: const [Text('Battery 80%')],
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('nothing in reach says what to do; a failure says it failed', (
    tester,
  ) async {
    await open(tester, pair: (_) async => throw const NothingFound());
    await tester.tap(find.text('Scan for strap'));
    await tester.pumpAndSettle();
    expect(find.text('No strap found: wear it'), findsOneWidget);

    await open(tester, pair: (_) async => throw StateError('Bluetooth off'));
    await tester.tap(find.text('Scan for strap'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Bluetooth off'), findsOneWidget);
  });

  testWidgets('paired: its name, Forget, what it adds, Scan again and '
      'Continue; a new pairing is announced', (tester) async {
    var forgot = false;
    await open(
      tester,
      pair: (_) async => 'Polar H10 ABC',
      paired: 'Polar H10 1C4B',
      forget: () async => forgot = true,
    );
    expect(find.text('Polar H10 1C4B'), findsOneWidget);
    expect(find.text('Battery 80%'), findsOneWidget);
    expect(find.byKey(const ValueKey('ble-continue')), findsOneWidget);
    expect(find.text('Scan again'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ble-forget')));
    expect(forgot, isTrue);
    await tester.tap(find.text('Scan again'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Polar H10 ABC'), findsOneWidget);
  });

  testWidgets('not paired: no Continue and nothing the device adds', (
    tester,
  ) async {
    await open(tester, pair: (_) async => null);
    expect(find.byKey(const ValueKey('ble-continue')), findsNothing);
    expect(find.text('Battery 80%'), findsNothing);
  });

  testWidgets('several in reach: the person chooses; one is taken at once', (
    tester,
  ) async {
    String? chosen;
    await open(
      tester,
      pair: (context) async {
        chosen = await chooseFound(
          context,
          const ['Strap A', 'Strap B'],
          title: 'Choose strap',
          name: (d) => d,
          rssi: (_) => -60,
        );
        return chosen;
      },
    );
    await tester.tap(find.text('Scan for strap'));
    // The search spins while the choice is open: no settling.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Choose strap'), findsOneWidget);
    await tester.tap(find.textContaining('Strap B'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(chosen, 'Strap B');
    final one = await chooseFound(
      tester.element(find.byType(BluetoothPairPage)),
      const ['Only'],
      title: 'x',
      name: (d) => d,
      rssi: (_) => 0,
    );
    expect(one, 'Only');
  });
}
