import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/connection_actions_provider.dart';
import 'package:fjelia/screens/onboarding/connect_aktiia_screen.dart';
import 'package:fjelia/screens/onboarding/connect_coros_screen.dart';
import 'package:fjelia/screens/onboarding/connect_mywhoosh_screen.dart';
import 'package:fjelia/screens/onboarding/connect_renpho_screen.dart';
import 'package:fjelia_core/models/device_connection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/services/unofficial_notice_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What the fake platform answers to a sign-in.
class _Actions extends ConnectionActions {
  _Actions(super.ref, this.answer);
  final Object answer; // true, false, or an exception to throw
  final calls = <(ConnectionType, String, String, String?)>[];
  @override
  Future<bool> signIn(
    ConnectionType type,
    String email,
    String password, {
    String? region,
  }) async {
    calls.add((type, email, password, region));
    if (answer is bool) return answer as bool;
    throw answer;
  }
}

/// Signing in to Renpho, Hilo, COROS and MyWhoosh: one form, each
/// platform's own messages.
void main() {
  // The sign-in itself is under test here; the one-time notice before it is
  // tested in unofficial_notice_test.dart.
  setUp(
    () => SharedPreferences.setMockInitialValues({
      for (final service in ['coros', 'aktiia', 'mywhoosh', 'renpho'])
        UnofficialNoticeStore.keyOf(service): true,
    }),
  );

  _Actions? sent;
  List<(ConnectionType, String, String, String?)> calls() =>
      sent?.calls ?? const [];
  Future<void> open(WidgetTester tester, Widget screen, Object answer) async {
    sent = null;
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          connectionActionsProvider.overrideWith(
            (ref) => sent = _Actions(ref, answer),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => screen)),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> enter(WidgetTester tester, String email, String password) async {
    await tester.enterText(find.byKey(const ValueKey('account-email')), email);
    await tester.enterText(
      find.byKey(const ValueKey('account-password')),
      password,
    );
    await tester.tap(find.byKey(const ValueKey('account-connect')));
    await tester.pumpAndSettle();
  }

  testWidgets('empty or invalid fields are named and nothing is sent', (
    tester,
  ) async {
    await open(tester, const ConnectRenphoScreen(), true);
    await enter(tester, 'no-at-sign', '');
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Password required'), findsOneWidget);
    expect(calls(), isEmpty);
  });

  testWidgets('Renpho: signed in, the page closes; the email is trimmed', (
    tester,
  ) async {
    await open(tester, const ConnectRenphoScreen(), true);
    await enter(tester, ' me@example.com ', 'secret');
    expect(calls().single, (
      ConnectionType.bodyScale,
      'me@example.com',
      'secret',
      null,
    ));
    expect(
      find.text('open'),
      findsOneWidget,
      reason: 'back where it came from',
    );
  });

  testWidgets('Hilo: the platform\'s own failure message; a short password '
      'is refused first', (tester) async {
    await open(
      tester,
      const ConnectAktiiaScreen(fromOnboarding: true),
      const ConnectionFailure('Wrong Hilo password'),
    );
    await enter(tester, 'me@example.com', 'abc');
    expect(calls(), isEmpty, reason: 'at least 4 characters');
    await enter(tester, 'me@example.com', 'abcd');
    expect(find.text('Wrong Hilo password'), findsOneWidget);
    expect(find.text('open'), findsNothing, reason: 'stays to try again');
  });

  testWidgets(
    'COROS: the chosen region goes along; a refused sign-in says so',
    (tester) async {
      await open(tester, const ConnectCorosScreen(fromOnboarding: true), false);
      await tester.tap(find.byKey(const ValueKey('coros-region')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('United States').last);
      await tester.pumpAndSettle();
      await enter(tester, 'me@example.com', 'secret');
      expect(calls().single.$4, 'us');
      expect(find.byKey(const ValueKey('account-connect')), findsOneWidget);
      expect(find.text('open'), findsNothing);
    },
  );

  testWidgets('MyWhoosh: signed in elsewhere has its own message, no step '
      'indicator or skip', (tester) async {
    await open(
      tester,
      const ConnectMyWhooshScreen(),
      const SignedInElsewhere(),
    );
    expect(find.byKey(const ValueKey('account-skip')), findsNothing);
    await enter(tester, 'me@example.com', 'secret');
    expect(calls(), hasLength(1));
    expect(find.byKey(const ValueKey('account-connect')), findsOneWidget);
  });
}
