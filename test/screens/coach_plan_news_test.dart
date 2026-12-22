import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:fjelia/screens/planner/coach_plan_news_card.dart';
import 'package:fjelia_core/services/sync/sync_change.dart';
import 'package:fjelia_core/services/sync/sync_tables.dart';
import 'package:fjelia_data/messages.dart';
import 'package:fjelia_data/plan_news.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    MessagesNotifier.relayBase = Uri.parse('http://127.0.0.1:9');
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  testWidgets('the coach\'s change is told, and put away with Got it', (
    tester,
  ) async {
    await tester.runAsync(() async {
      await db.installMessages();
      await db.savePerson(
        const MessagePerson(person: 'kim', name: 'Kim', role: PersonRole.coach),
      );
      final day = DateTime(2026, 12, 1);
      await db.notePlanChanges('kim', [
        SyncChange(
          seq: 1,
          table: 'training_sessions',
          key: const ['s1'],
          op: SyncOp.upsert,
          category: SyncCategory.plan,
          athleteId: 'self',
          changedAt: day,
          row: {
            'session_date': day.millisecondsSinceEpoch ~/ 1000,
            'title': 'Hill repeats',
          },
        ),
      ]);
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: CoachPlanNewsCards()),
        ),
      ),
    );
    await settle(tester);
    expect(find.text('KIM CHANGED YOUR PLAN'), findsOneWidget);
    expect(find.text('Added: Hill repeats, Tue, Dec 1'), findsOneWidget);
    await tester.tap(find.text('Got it'));
    await settle(tester);
    expect(find.text('KIM CHANGED YOUR PLAN'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });
}
