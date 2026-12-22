import 'dart:convert';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:fjelia/screens/messages/messages_screen.dart';
import 'package:fjelia/screens/messages/profile_identity.dart';
import 'package:fjelia_data/messages.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter/material.dart';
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
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    // Messages go nowhere in tests: a closed port refuses at once.
    MessagesNotifier.relayBase = Uri.parse('http://127.0.0.1:9');
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MessagesScreen(),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  testWidgets('before meeting a coach it says how to', (tester) async {
    await open(tester);
    expect(find.textContaining('syncs with the coach'), findsOneWidget);
    // Adding one's coach is one tap away; coaching lives in this tab.
    expect(find.text('Add your coach'), findsOneWidget);
    expect(find.text('My coaches'), findsOneWidget);
    // A new phone can come back as someone with their code, from here.
    await tester.tap(find.text('I have a recovery code'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.byType(TextField).last, 'not a code');
    await tester.tap(find.text('Done'));
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(
      find.text('This code was not found or does not fit.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Profile is only the name and photo', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: SingleChildScrollView(child: ProfileIdentityCard()),
          ),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.byType(ListTile), findsOneWidget);
    expect(find.text('Coaching'), findsNothing);
    expect(find.text('I have a recovery code'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('an athlete writes to the coach; it waits for the relay', (
    tester,
  ) async {
    await tester.runAsync(() async {
      // Only someone with a coaching link can be written to: Kim coaches
      // this athlete, both signed.
      final store = _Memory();
      final me = (await PersonIdentity.create(
        store,
        deviceName: 'Ana phone',
        platform: 'ios',
      )).identity;
      FlutterSecureStorage.setMockInitialValues(store.values);
      final kim = (await PersonIdentity.create(
        _Memory(),
        deviceName: 'Kim Mac',
        platform: 'macos',
      )).identity;
      final record = CoachLink.record(
        coach: kim.personId,
        athlete: me.personId,
        now: DateTime.utc(2026, 11, 2),
      );
      final link = CoachLink.verified(
        jsonDecode(
          jsonEncode({
            'link': record,
            'coach_sig': CoachLink.sign(kim.person, record),
            'athlete_sig': CoachLink.sign(me.person, record),
          }),
        ),
        coachKey: kim.person.spki,
        athleteKey: me.person.spki,
      )!;
      await db.installMessages();
      await db.savePerson(
        MessagePerson(
          person: kim.personId,
          name: 'Kim',
          role: PersonRole.coach,
          deviceList: jsonEncode(kim.signedList),
          listVersion: 1,
        ),
      );
      await db.saveSyncLink(link.toStored());
    });
    await open(tester);
    await tester.tap(find.text('Write to Kim'));
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Kim'), findsOneWidget); // the conversation's title
    await tester.enterText(find.byType(TextField).last, 'Knee hurts a bit');
    await tester.tap(find.byIcon(Icons.send));
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Knee hurts a bit'), findsOneWidget);
    expect(find.textContaining('waiting to send'), findsOneWidget);
    // And why: the relay did not answer.
    expect(find.textContaining("server cannot pass messages"), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
