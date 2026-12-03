import 'dart:math' as math;

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/l10n_ext.dart';
import 'package:fjelia/services/chest_strap_reminder_service.dart';
import 'package:fjelia/services/notifications/local_notification_gateway.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_notification_gateway.dart';

void main() {
  late AppDatabase db;
  late FakeNotificationGateway gateway;
  late ChestStrapReminderService service;
  var at = DateTime(2026, 12, 2, 8);
  final today = DateTime(2026, 12, 2);

  ChestStrapReminderService create() => ChestStrapReminderService(
    db,
    gateway,
    now: () => at,
    random: math.Random(1),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    at = DateTime(2026, 12, 2, 8);
    gateway = FakeNotificationGateway();
    db = AppDatabase(NativeDatabase.memory());
    service = create();
    await db
        .into(db.trainingPlans)
        .insert(
          TrainingPlansCompanion.insert(
            id: 'p',
            athleteId: 'self',
            startDate: today,
            endDate: DateTime(2027),
            status: 'active',
            generatedAt: today,
          ),
        );
  });
  tearDown(() => db.close());

  Future<void> add({
    String id = 'test',
    String? subType = 'dfaRamp',
    String status = 'planned',
    DateTime? day,
    String athlete = 'self',
  }) => db
      .into(db.trainingSessions)
      .insert(
        TrainingSessionsCompanion.insert(
          id: id,
          planId: 'p',
          athleteId: athlete,
          sessionDate: day ?? today,
          sessionNumber: 1,
          weekNumber: 1,
          sport: 'running',
          sessionType: 'test',
          subType: Value(subType),
          phase: 'base',
          primaryZone: 2,
          title: 'Localized title',
          plannedDurationMin: 50,
          plannedTrimp: 60,
          sessionLevel: 5,
          status: Value(status),
        ),
      );

  test('today’s DFA test schedules a localized push and pending ID', () async {
    await add();
    await service.scheduleIfPlannedForToday();
    final n = gateway.scheduled.single;
    expect(n.id, ChestStrapReminderService.notificationId(today));
    expect(n.title, tr.chestStrapReminderTitle);
    expect(n.body, tr.chestStrapReminderBody);
    expect(n.body, contains('RR'));
    expect(n.feature, NotificationFeature.chestStrap);
    expect(n.actionLabels, isEmpty);
    expect(ChestStrapPayload.decode(n.payload)?.day, today);
    expect(n.at.difference(at).inSeconds, inInclusiveRange(600, 1200));
    expect(await gateway.pendingIds(), {n.id});
    expect(gateway.permissionRequests, isEmpty);
  });

  test('ordinary training does not schedule', () async {
    await add(subType: null);
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, isEmpty);
  });

  test(
    'local calendar range includes timed sessions, excludes other days',
    () async {
      await add(day: DateTime(2026, 12, 1, 23, 59));
      await add(id: 'tomorrow', day: DateTime(2026, 12, 3));
      await service.scheduleIfPlannedForToday();
      expect(gateway.scheduled, isEmpty);
      await add(id: 'tonight', day: DateTime(2026, 12, 2, 23, 59));
      await service.scheduleIfPlannedForToday();
      expect(gateway.scheduled, hasLength(1));
    },
  );

  for (final status in ['done', 'skipped', 'missed']) {
    test('$status sessions do not schedule', () async {
      await add(status: status);
      await service.scheduleIfPlannedForToday();
      expect(gateway.scheduled, isEmpty);
    });
  }

  test('adapted tests still need a strap', () async {
    await add(status: 'adapted');
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, hasLength(1));
  });

  test('another athlete’s session does not schedule', () async {
    await add(athlete: 'other');
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, isEmpty);
  });

  test('superseded plan does not schedule', () async {
    await add();
    await db
        .update(db.trainingPlans)
        .write(const TrainingPlansCompanion(status: Value('superseded')));
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, isEmpty);
  });

  for (final permission in [
    NotificationPermission.denied,
    NotificationPermission.notDetermined,
  ]) {
    test('$permission does not schedule or prompt', () async {
      await add();
      gateway.state = permission;
      await service.scheduleIfPlannedForToday();
      expect(gateway.scheduled, isEmpty);
      expect(gateway.permissionRequests, isEmpty);
    });
  }

  test('provisional permission allows scheduling', () async {
    await add();
    gateway.state = NotificationPermission.provisional;
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, hasLength(1));
  });

  test(
    'repeated and concurrent syncs and restart preserve first due time',
    () async {
      await add();
      await Future.wait([
        service.scheduleIfPlannedForToday(),
        service.scheduleIfPlannedForToday(),
      ]);
      at = at.add(const Duration(minutes: 2));
      await service.scheduleIfPlannedForToday();
      await create().scheduleIfPlannedForToday();
      expect(gateway.scheduleCalls, 1);
    },
  );

  test(
    'removed test cancels pending even after noon without touching other pushes',
    () async {
      await add();
      await service.scheduleIfPlannedForToday();
      gateway.pending[123] = gateway.scheduled.single;
      await db.delete(db.trainingSessions).go();
      at = DateTime(2026, 12, 2, 13);
      await service.scheduleIfPlannedForToday();
      expect(await gateway.pendingIds(), {123});
      expect(
        gateway.cancelled,
        contains(ChestStrapReminderService.notificationId(today)),
      );
    },
  );

  test('revoked permission cancels pending', () async {
    await add();
    await service.scheduleIfPlannedForToday();
    gateway.state = NotificationPermission.denied;
    await service.scheduleIfPlannedForToday();
    expect(await gateway.pendingIds(), isEmpty);
  });

  test('next day cancels stale ID and can schedule once again', () async {
    await add();
    await service.scheduleIfPlannedForToday();
    at = DateTime(2026, 12, 3, 8);
    await add(id: 'next', day: DateTime(2026, 12, 3));
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, hasLength(2));
    expect(await gateway.pendingIds(), {
      ChestStrapReminderService.notificationId(at),
    });
  });

  test('due at or after noon, or on another day, is skipped', () async {
    await add();
    for (final hour in [12, 23]) {
      at = DateTime(2026, 12, 2, hour, 55);
      await service.scheduleIfPlannedForToday();
    }
    at = DateTime(2026, 12, 2, 11, 55);
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, isEmpty);
  });

  test('failed schedule can be retried', () async {
    await add();
    gateway.scheduleError = StateError('failed');
    await expectLater(service.scheduleIfPlannedForToday(), throwsStateError);
    gateway.scheduleError = null;
    await service.scheduleIfPlannedForToday();
    expect(gateway.scheduled, hasLength(1));
  });
}
