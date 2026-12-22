import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/models/strength_workout.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/hrv_reminder_provider.dart'
    show localNotificationGatewayProvider;
import 'package:fjelia/screens/strength/strength_focus_screen.dart';
import 'package:fjelia/services/notifications/local_notification_gateway.dart';
import 'package:fjelia/services/strength/strength_repository.dart';
import 'package:fjelia/services/strength/strength_rest_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_notification_gateway.dart';

Future<void> frames(WidgetTester tester, [int n = 10]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

StrengthPerformedExercise _bench(List<StrengthSetResult> sets) {
  final v = builtInStrengthVariant('bench_press')!;
  return StrengthPerformedExercise(
    id: newStrengthId('pe'),
    variantId: v.id,
    name: v.name,
    equipment: v.equipment,
    convention: v.convention,
    sets: sets,
  );
}

void main() {
  late AppDatabase db;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  testWidgets(
    'gym mode shows and takes last time\'s set, celebrates a heavier one as '
    'a record, and tells when the rest is over',
    (tester) async {
      tester.view.physicalSize = const Size(393, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final repo = StrengthRepository(db);
      // Last week: bench press, 2 × 8 at 60 kg.
      final before = DateTime.now().subtract(const Duration(days: 7));
      final first = await repo.startQuickSession(
        title: 'Strength',
        now: before,
      );
      await repo.saveLog(
        first.copyWith(
          exercises: [
            _bench([
              for (var i = 0; i < 2; i++)
                StrengthSetResult(
                  id: newStrengthId('ps'),
                  status: StrengthSetStatus.completed,
                  reps: 8,
                  load: const StrengthLoad(60),
                ),
            ]),
          ],
        ),
      );
      await repo.finishLiveSession(
        first.activityId,
        now: before.add(const Duration(hours: 1)),
      );
      // Today: the same exercise, two open sets.
      final startedAt = DateTime.now();
      final today = await repo.startQuickSession(
        title: 'Strength',
        now: startedAt,
      );
      final live = await repo.saveLog(
        today.copyWith(
          exercises: [
            _bench([
              StrengthSetResult(id: newStrengthId('ps')),
              StrengthSetResult(id: newStrengthId('ps')),
            ]),
          ],
        ),
      );
      final gateway = FakeNotificationGateway(
        state: NotificationPermission.notDetermined,
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            localNotificationGatewayProvider.overrideWithValue(gateway),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            theme: ThemeData.dark(),
            home: Scaffold(
              body: StrengthFocusScreen(initial: live, startedAt: startedAt),
            ),
          ),
        ),
      );
      await frames(tester);

      // Last time, and its values in the empty set.
      final lastTime = find.byKey(const ValueKey('strength-last-time'));
      expect(lastTime, findsOneWidget);
      expect(
        find.descendant(
          of: lastTime,
          matching: find.textContaining('Last time ('),
        ),
        findsOneWidget,
      );
      expect(find.text('8'), findsOneWidget);
      expect(find.text('60'), findsOneWidget);

      // 62.5 kg × 8: a record.
      await tester.tap(find.byTooltip('More Load (kg)'));
      await frames(tester, 2);
      expect(find.text('62.5'), findsOneWidget);
      await tester.tap(find.text('Done'));
      await frames(tester);
      expect(
        find.byKey(const ValueKey('strength-record-snack')),
        findsOneWidget,
      );
      expect(
        find.textContaining('New personal record: heaviest weight'),
        findsOneWidget,
      );

      // The rest runs to 1:30 without a planned one, ±15 s.
      expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('strength-rest-target')))
            .data,
        'Target 1:30',
      );
      // Without permission nothing is scheduled; asked only on a tap.
      expect(gateway.scheduled, isEmpty);
      expect(gateway.permissionRequests, isEmpty);
      gateway.state = NotificationPermission.granted;
      await tester.tap(find.byKey(const ValueKey('strength-rest-notify')));
      await frames(tester, 3);
      expect(gateway.permissionRequests, isNotEmpty);
      final scheduled = gateway.scheduled.last;
      expect(scheduled.id, strengthRestAlertId);
      expect(scheduled.body, 'Next: Bench press');
      final due = scheduled.at.difference(DateTime.now()).inSeconds;
      expect(due, inInclusiveRange(80, 90));
      await tester.tap(find.byKey(const ValueKey('strength-rest-more')));
      await frames(tester, 2);
      expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('strength-rest-target')))
            .data,
        'Target 1:45',
      );
      expect(gateway.scheduled.last.at.difference(scheduled.at).inSeconds, 15);

      // Starting the next set ends the rest: the notification goes.
      await tester.tap(find.text('Start set'));
      await frames(tester);
      expect(gateway.cancelled, contains(strengthRestAlertId));

      // The record stays marked on its set.
      await tester.tap(find.byTooltip('Previous set'));
      await frames(tester, 3);
      expect(
        find.byKey(const ValueKey('strength-record-chip')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
