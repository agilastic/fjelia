import 'package:fjelia/l10n/app_localizations.dart';
import 'dart:async';

import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:fjelia/providers/ownoop_pulse_schedule_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fjelia/screens/onboarding/connect_ownoop_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _device = OwnoopDevice(
  id: 'test-strap',
  name: 'My WHOOP',
  family: DeviceFamily.ownoop5,
);

class _Actions extends OwnoopActions {
  _Actions(super.ref);
  final syncs = <OwnoopDevice>[];
  final cleared = <OwnoopDevice>[];
  bool fail = false;
  @override
  Future<void> clearStrap(OwnoopDevice device) async => cleared.add(device);
  @override
  Future<void> sync(OwnoopDevice device) async {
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
          ownoopActionsProvider.overrideWith(_Actions.new),
          // Windows that never wait: the test sees them start and stop.
          ownoopPulseProvider.overrideWith(
            (ref) => OwnoopPulseNotifier(
              ref,
              schedule: OwnoopPulseSchedule(
                cycle: () async {
                  windows?.add('window');
                  return true;
                },
                delay: (_) => Completer<void>().future,
              ),
            ),
          ),
          ownoopPairedProvider.overrideWith(
            (ref) async => paired ? _device : null,
          ),
          ownoopLastSyncProvider.overrideWith((ref) async => null),
          ownoopStateProvider.overrideWith(
            (ref) => Stream.value(const OwnoopSyncState()),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const ConnectOwnoopScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
          tester.element(find.byType(ConnectOwnoopScreen)),
        ).read(ownoopActionsProvider)
        as _Actions;
  }

  testWidgets('a paired strap shows only what is needed', (tester) async {
    final actions = await open(tester);
    expect(find.text('My Ownoop'), findsOneWidget);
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

  testWidgets('the strap around the clock is on by default and can be '
      'switched off for good', (tester) async {
    final windows = <String>[];
    await open(tester, windows: windows);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(windows, ['window'], reason: 'started with the strap paired');
    final tile = find.byKey(const ValueKey('ownoop-247'));
    await tester.scrollUntilVisible(tile, 120);
    expect(find.textContaining('next window at'), findsOneWidget);
    await tester.tap(tile);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(ownoopPulseKey), isFalse);
    expect(find.textContaining('next window at'), findsNothing);
  });

  testWidgets('without a strap the windows do not start', (tester) async {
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
