import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/screens/onboarding/account_sign_in_page.dart';
import 'package:fjelia/services/unofficial_notice_store.dart';
import 'package:fjelia/widgets/unofficial_notice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 22 Dec 2026: an unofficial connection is confirmed once, before its first
/// sign-in or pairing: it may stop working, may conflict with the service's
/// terms, and is for the athlete's own account or device only.
void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<List<String>> signInPage(WidgetTester tester) async {
    final calls = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AccountSignInPage(
          accent: Colors.blue,
          icon: Icons.watch,
          title: 'Garmin',
          subtitle: '',
          info: '',
          connectLabel: 'Connect',
          unofficial: UnofficialService.garmin,
          signIn: (email, password) async {
            calls.add(email);
            return 'refused';
          },
          onDone: () {},
        ),
      ),
    );
    await tester.enterText(find.byType(TextFormField).first, 'a@b.c');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    return calls;
  }

  testWidgets('cancelled, nothing is sent and the notice comes again', (
    tester,
  ) async {
    final calls = await signInPage(tester);
    await tester.ensureVisible(find.text('Connect'));
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('unofficial-notice')), findsOneWidget);
    expect(find.textContaining('terms of use'), findsOneWidget);
    expect(find.textContaining('own account'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(calls, isEmpty);
    expect(await const UnofficialNoticeStore().confirmed('garmin'), isFalse);
  });

  testWidgets('confirmed once, the sign-in goes on and is never asked again', (
    tester,
  ) async {
    final calls = await signInPage(tester);
    await tester.ensureVisible(find.text('Connect'));
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('unofficial-accept')));
    await tester.pumpAndSettle();
    expect(calls, ['a@b.c']);
    // A second try signs in straight away.
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await tester.ensureVisible(find.text('Connect'));
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('unofficial-notice')), findsNothing);
    expect(calls, hasLength(2));
  });

  testWidgets('a Bluetooth device is told it is read without the maker', (
    tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (c) {
            context = c;
            return const SizedBox();
          },
        ),
      ),
    );
    final answer = confirmUnofficial(context, UnofficialService.whoop);
    await tester.pumpAndSettle();
    expect(find.textContaining('directly over Bluetooth'), findsOneWidget);
    expect(find.textContaining('WHOOP'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('unofficial-accept')));
    await tester.pumpAndSettle();
    expect(await answer, isTrue);
  });
}
