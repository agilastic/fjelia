import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:fjelia/screens/messages/add_coach_screen.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _Memory implements SecretStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
  @override
  Future<void> delete(String key) async => values.remove(key);
}

void main() {
  late AppDatabase db;
  late PersonIdentity kim;
  final asked = <Uri>[];
  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    kim = (await PersonIdentity.create(
      _Memory(),
      deviceName: 'Mac',
      platform: 'macos',
    )).identity;
    final profile = CoachListing(
      person: kim.personId,
      name: 'Kim',
      token: 'dG9r',
      sports: const ['running'],
      languages: const ['de'],
      about: 'Kim coaches.',
      price: '€80 a month',
      qualifications: 'DOSB Trainer B – Triathlon',
      payments: const ['paypal', 'transfer'],
    ).signed(kim.person);
    MessagesNotifier.relayTransport = (method, url, body, headers) async {
      asked.add(url);
      if (url.path == '/v1/directory/code/${coachCode(kim.personId)}') {
        return (
          200,
          {
            'listing': {...profile, 'verified': true},
          },
        );
      }
      if (url.path == '/v1/relay/lists/${kim.personId}') {
        return (200, kim.signedList);
      }
      if (url.path.startsWith('/v1/directory/code/')) {
        return (404, {'detail': 'no coach with this code'});
      }
      return (503, {'detail': 'offline'});
    };
  });
  tearDown(() async {
    MessagesNotifier.relayTransport = null;
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  testWidgets('the coach found by their code, nothing to browse', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2600);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AddCoachScreen(),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Kim'), findsNothing);
    expect(asked, isEmpty, reason: 'nothing loads before a code');

    // No code yet: an invitation for one's coach, with the page for coaches.
    final shared = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/share'),
      (call) async {
        shared.add(call);
        return 'dev.fluttercommunity.plus/share/unavailable';
      },
    );
    await tester.tap(find.text('Invite your coach'));
    await settle(tester);
    expect(shared, hasLength(1));
    expect(
      '${shared.single.arguments}',
      contains('https://www.fjelia.com/coaches/'),
    );

    // A code nobody has.
    await tester.enterText(find.byType(TextField), 'abcd efgh');
    await tester.tap(find.text('Find coach'));
    await settle(tester);
    expect(find.textContaining('No coach has this code'), findsOneWidget);

    // Kim's code, typed loosely.
    final typed = coachCode(kim.personId).toLowerCase().replaceAll('-', '');
    await tester.enterText(find.byType(TextField), typed);
    await tester.tap(find.text('Find coach'));
    await settle(tester);
    expect(find.text('Kim'), findsOneWidget);
    expect(find.text('Kim coaches.'), findsOneWidget);
    expect(find.text('DOSB Trainer B – Triathlon'), findsOneWidget);
    expect(find.textContaining('not checked by Fjelia'), findsOneWidget);
    expect(find.text('Verified by Fjelia'), findsOneWidget);
    expect(find.text('Payment: PayPal, Bank transfer'), findsOneWidget);

    // Asking: what Kim will see, a few words, Send.
    await tester.tap(find.text('Ask to be coached'));
    await tester.pumpAndSettle();
    expect(find.text('Send request'), findsOneWidget);
    expect(find.text('Pay safely'), findsOneWidget);
    expect(find.widgetWithText(SwitchListTile, 'Plan'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a profile that is not the code\'s is not shown', (tester) async {
    final eve = (await tester.runAsync(
      () => PersonIdentity.create(
        _Memory(),
        deviceName: 'Mac',
        platform: 'macos',
      ),
    ))!.identity;
    // The relay answers Kim's code with Eve's (validly signed) profile.
    final forged = CoachListing(
      person: eve.personId,
      name: 'Eve',
      token: 'dG9r',
    ).signed(eve.person);
    MessagesNotifier.relayTransport = (method, url, body, headers) async {
      if (url.path.startsWith('/v1/directory/code/')) {
        return (200, {'listing': forged});
      }
      if (url.path == '/v1/relay/lists/${eve.personId}') {
        return (200, eve.signedList);
      }
      return (503, {'detail': 'offline'});
    };
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AddCoachScreen(),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), coachCode(kim.personId));
    await tester.tap(find.text('Find coach'));
    await settle(tester);
    expect(find.text('Eve'), findsNothing);
    expect(find.textContaining('No coach has this code'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('one\'s own code: said plainly, nothing to ask', (tester) async {
    // This phone's person is the coach behind the code.
    final store = _Memory();
    final me = (await tester.runAsync(
      () => PersonIdentity.create(store, deviceName: 'phone', platform: 'ios'),
    ))!.identity;
    FlutterSecureStorage.setMockInitialValues(store.values);
    final own = CoachListing(
      person: me.personId,
      name: 'Coach Alex',
      token: 'dG9r',
    ).signed(me.person);
    MessagesNotifier.relayTransport = (method, url, body, headers) async {
      if (url.path.startsWith('/v1/directory/code/')) {
        return (200, {'listing': own});
      }
      if (url.path == '/v1/relay/lists/${me.personId}') {
        return (200, me.signedList);
      }
      return (503, {'detail': 'offline'});
    };
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AddCoachScreen(),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), coachCode(me.personId));
    await tester.tap(find.text('Find coach'));
    await settle(tester);
    expect(
      find.text('That is your own coach code. Give it to your athletes.'),
      findsOneWidget,
    );
    expect(find.text('Ask to be coached'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });
}
