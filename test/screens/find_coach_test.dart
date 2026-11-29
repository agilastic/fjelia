import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:fjelia/screens/messages/find_coach_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, Object> listing(String name, List<String> sports, String region) =>
    {
      'listing': {
        'v': 1,
        'person': 'p-$name',
        'name': name,
        'token': 'dG9r',
        'sports': sports,
        'languages': ['de'],
        'region': region,
        'online': true,
        'about': '$name coaches.',
        'price': '€80',
        'taking': true,
        'qualifications': 'DOSB Trainer B – Triathlon',
        'payments': ['paypal', 'transfer'],
      },
      'sig': 'x',
      if (name == 'Kim') ...{
        'verified': true,
        'rating': {'avg': 4.5, 'count': 2},
      },
    };

void main() {
  late AppDatabase db;
  final asked = <Uri>[];
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    MessagesNotifier.relayTransport = (method, url, body, headers) async {
      asked.add(url);
      if (url.path == '/v1/directory/listings') {
        return (
          200,
          {
            'listings': [
              listing('Kim', ['running'], 'Hannover'),
              listing('Lee', ['triathlon', 'swimming'], 'Bremen'),
            ],
          },
        );
      }
      return (503, {'detail': 'offline'});
    };
  });
  tearDown(() async {
    MessagesNotifier.relayTransport = null;
    await db.close();
  });

  testWidgets('every listed coach, searched on the phone', (tester) async {
    tester.view.physicalSize = const Size(1200, 2600);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const FindCoachScreen(),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Kim'), findsOneWidget);
    expect(find.text('Lee'), findsOneWidget);
    // The search never reaches the relay: only the whole list was asked.
    await tester.enterText(find.byType(TextField), 'bremen');
    await tester.pump();
    expect(find.text('Kim'), findsNothing);
    expect(find.text('Lee'), findsOneWidget);
    expect(asked.where((u) => '$u'.toLowerCase().contains('bremen')), isEmpty);
    await tester.enterText(find.byType(TextField), '');
    await tester.tap(find.widgetWithText(ChoiceChip, 'Running'));
    await tester.pump();
    expect(find.text('Lee'), findsNothing);
    await tester.tap(find.text('Kim'));
    await tester.pumpAndSettle();
    expect(find.text('Kim coaches.'), findsOneWidget);
    expect(find.text('Ask to be coached'), findsOneWidget);
    expect(find.text('Licenses & qualifications'), findsOneWidget);
    expect(find.text('DOSB Trainer B – Triathlon'), findsOneWidget);
    expect(find.textContaining('not checked by Fjelia'), findsOneWidget);
    expect(find.text('Verified by Fjelia'), findsOneWidget);
    expect(find.text('★ 4.5 (2)'), findsWidgets);
    expect(find.text('Payment: PayPal, Bank transfer'), findsOneWidget);

    // Asking: what Kim will see, a few words, Send; no code to read.
    await tester.tap(find.text('Ask to be coached'));
    await tester.pumpAndSettle();
    expect(find.text('Send request'), findsOneWidget);
    expect(find.text('Pay safely'), findsOneWidget);
    expect(find.widgetWithText(SwitchListTile, 'Plan'), findsOneWidget);
    expect(find.textContaining('your goal, your experience'), findsOneWidget);
    expect(find.textContaining(RegExp(r'\d{3} \d{3}')), findsNothing);
    await tester.enterText(find.byType(TextField).last, 'First 70.3 in June');
    await tester.ensureVisible(find.text('Send request'));
    await tester.tap(find.text('Send request'));
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    // The relay is away in this test: it says so and keeps what was written.
    expect(find.text('The directory cannot be reached now.'), findsOneWidget);
    expect(find.text('First 70.3 in June'), findsOneWidget);
    Navigator.of(tester.element(find.text('Send request'))).pop();
    await tester.pumpAndSettle();

    // Coach Match: answered and compared on the phone.
    await tester.tap(find.text('Coach Match'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Triathlon').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(ChoiceChip, '70.3'));
    await tester.tap(find.widgetWithText(ChoiceChip, '70.3'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Show coaches'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show coaches'));
    await tester.pumpAndSettle();
    expect(find.text('Lee'), findsOneWidget);
    expect(find.text('Kim'), findsNothing);
    expect(find.textContaining('Triathlon'), findsWidgets);
    expect(find.textContaining('Nobody pays for a place'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
