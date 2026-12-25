import 'package:fjelia/l10n/app_localizations.dart';

import 'dart:async';

import 'package:fjelia/providers/btwop_provider.dart';
import 'package:fjelia/providers/btwop_pulse_schedule_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fjelia/screens/onboarding/connect_btwop_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _device = BtwopDevice(
  id: 'test-strap',
  name: 'My WHOOP',
  family: DeviceFamily.btwop5,
);

class _Actions extends BtwopActions {
  _Actions(super.ref);
  final syncs = <BtwopDevice>[];
  final cleared = <BtwopDevice>[];
  bool fail = false;
  @override
  Future<void> clearStrap(BtwopDevice device) async => cleared.add(device);
  @override
  Future<void> sync(BtwopDevice device) async {
    syncs.add(device);
    if (fail) throw StateError('Private transport details');
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  Future<_Actions> open(
    WidgetTester tester, {
    double scale = 1,
    bool paired = true,
    List<String>? windows,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          btwopActionsProvider.overrideWith(_Actions.new),
          // Windows that never wait: the test sees them start and stop.
          btwopPulseProvider.overrideWith(
            (ref) => BtwopPulseNotifier(
              ref,
              schedule: BtwopPulseSchedule(
                cycle: () async {
                  windows?.add('window');
                  return true;
                },
                delay: (_) => Completer<void>().future,
              ),
            ),
          ),
          btwopPairedProvider.overrideWith(
            (ref) async => paired ? _device : null,
          ),
          btwopLastSyncProvider.overrideWith((ref) async => null),
          btwopStateProvider.overrideWith(
            (ref) => Stream.value(const BtwopSyncState()),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const ConnectBtwopScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(ConnectBtwopScreen)),
    ).read(btwopActionsProvider) as _Actions;
  }

  testWidgets('a paired strap shows only what is needed', (tester) async {
    final actions = await open(tester);
    expect(find.text('My WHOOP'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Sync now'), 160);
    // No pairing text, no WHOOP-app caution, no persistent-settings switch.
    expect(
      find.textContaining("don't reconnect to the WHOOP app"),
      findsNothing,
    );
    expect(find.textContaining('Put your strap in pairing mode'), findsNothing);
    // One switch: the strap around the clock.
    expect(find.byType(Switch), findsOneWidget);
    expect(find.textContaining('Sleep stages, SpO'), findsNothing);
    await tester.tap(find.text('Sync now'));
    await tester.pumpAndSettle();
    expect(actions.syncs, [_device]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the strap around the clock is off until switched on, on again '
      'at the next start, and off for good', (tester) async {
    final windows = <String>[];
    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }

    Future<bool?> stored() async =>
        (await SharedPreferences.getInstance()).getBool(btwopPulseKey);
    final tile = find.byKey(const ValueKey('ownoop-247'));
    await open(tester, windows: windows);
    await settle();
    expect(windows, isEmpty, reason: 'a paired strap alone starts nothing');
    await tester.scrollUntilVisible(tile, 120);
    await tester.tap(tile);
    await settle();
    expect(windows, ['window']);
    expect(await stored(), isTrue);

    await tester.pumpWidget(const SizedBox());
    await open(tester, windows: windows);
    await settle();
    expect(windows, ['window', 'window'], reason: 'the next start');
    await tester.scrollUntilVisible(tile, 120);
    expect(find.textContaining('next window at'), findsOneWidget);
    await tester.tap(tile);
    await settle();
    expect(await stored(), isFalse);
    expect(find.textContaining('next window at'), findsNothing);
  });

  testWidgets('without a strap the windows do not start', (tester) async {
    SharedPreferences.setMockInitialValues({btwopPulseKey: true});
    final windows = <String>[];
    await open(tester, paired: false, windows: windows);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    expect(windows, isEmpty);
  });

  testWidgets('before pairing the WHOOP-app caution and the hint show', (
    tester,
  ) async {
    await open(tester, paired: false);
    expect(
      find.textContaining("don't reconnect to the WHOOP app"),
      findsOneWidget,
    );
    expect(
      find.textContaining('Put your strap in pairing mode'),
      findsOneWidget,
    );
    expect(find.text('Sync now'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'small screens and large text show a retry without private errors',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final actions = await open(tester, scale: 1.5);
      actions.fail = true;
      await tester.scrollUntilVisible(find.text('Sync now'), 160);
      await tester.tap(find.text('Sync now'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.textContaining('Sync did not finish.'),
        160,
      );
      expect(find.textContaining('Sync did not finish.'), findsOneWidget);
      expect(find.textContaining('Private transport details'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('clearing the strap asks first and imports nothing', (
    tester,
  ) async {
    final actions = await open(tester);
    await tester.scrollUntilVisible(
      find.text('Clear history on the strap'),
      160,
    );
    await tester.tap(find.text('Clear history on the strap'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(actions.cleared, isEmpty);
    await tester.tap(find.text('Clear history on the strap'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(actions.cleared, [_device]);
    expect(actions.syncs, isEmpty);
    expect(tester.takeException(), isNull);
  });
}
