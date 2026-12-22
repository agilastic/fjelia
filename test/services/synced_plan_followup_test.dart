import 'package:fjelia/services/workout_providers/workout_auto_send.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/synced_plan_followup.dart';
import 'package:fjelia/services/training_plan_service.dart';
import 'package:fjelia/services/workout_providers/workout_providers.dart';
import 'package:fjelia/services/workout_template_library.dart';
import 'package:fjelia_core/services/sync/sync_change.dart';
import 'package:fjelia_data/sync.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/recording_workout_provider.dart';

/// Sessions the computer skipped or edited come off or go up again on the
/// watch platforms once the sync brought them.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late RecordingProvider acme;
  late TrainingPlanService service;
  final clock = DateTime(2026, 10, 25, 9);

  setUp(() async {
    // These test how workouts go up: with automatic sending on.
    SharedPreferences.setMockInitialValues({WorkoutAutoSend.key: true});
    db = AppDatabase(NativeDatabase.memory());
    await WorkoutTemplateLibrary(db).seedIfEmpty();
    acme = RecordingProvider(db, 'acme');
    service = TrainingPlanService(
      db,
      WorkoutProviders([acme]),
      clock: () => clock,
    );
  });
  tearDown(() => db.close());

  for (final restart in [false, true]) {
    test(
      'committed skip survives interrupted sync, restart=$restart',
      () async {
        await db
            .into(db.trainingSessions)
            .insert(
              TrainingSessionsCompanion.insert(
                id: 'run',
                planId: 'p',
                athleteId: 'self',
                sessionDate: clock,
                sessionNumber: 1,
                weekNumber: 1,
                sport: 'running',
                sessionType: 'easy',
                phase: 'base',
                primaryZone: 2,
                title: 'Run',
                plannedDurationMin: 50,
                plannedTrimp: 50,
                sessionLevel: 2,
              ),
            );
        await acme.ledger.put('run', remoteId: 'sent');
        final c = (await db.syncChangesSince(0))
            .singleWhere((c) => c.table == 'training_sessions');
        SyncedPlanFollowUp follow() =>
            SyncedPlanFollowUp(db, service, WorkoutProviders([acme]));
        var refreshes = 0;
        final error = StateError('lost connection');
        await expectLater(
          follow().nearby<void>(
            'mac',
            () async {
              await db.applySyncChanges([
                SyncChange.fromJson({
                  ...c.toJson(),
                  'at': c.changedAt.millisecondsSinceEpoch + 1000,
                  'row': {...c.row!, 'status': 'skipped'},
                }),
              ], fromDevice: 'mac');
              throw error;
            },
            onChanged: () {
              if (restart) throw StateError('follow-up interrupted');
              refreshes++;
            },
          ),
          throwsA(same(error)),
        );
        expect(acme.released, restart ? isEmpty : ['run']);
        // Another computer must not consume this checkpoint. The original
        // computer has no changes left to send on either retry.
        for (final peer in ['other', 'mac', 'mac']) {
          await follow().nearby(
            peer,
            () async => 0,
            onChanged: () => refreshes++,
          );
        }
        expect(refreshes, 1);
        expect(acme.released, ['run']);
      },
    );
  }

  test('a skip comes off, an edit goes up again', () async {
    await service.generatePlan(
      athleteId: 'self',
      raceDate: clock.add(const Duration(days: 70)),
      sport: 'running',
      raceDistanceM: 21097,
      daysPerWeek: 5,
      restDays: const [1],
      strengthDays: const [],
      hoursPerWeek: 6,
      gadSports: const ['running'],
    );
    await service.deliverPlan('self');
    final sent = [...acme.delivered];
    expect(sent.length, greaterThan(2));
    final before = await db.syncHeadSeq();

    // The computer skips the first and renames the second.
    final changes = await db.syncChangesSince(0);
    SyncChange edited(
      String id,
      Map<String, Object?> Function(Map<String, Object?>) f,
    ) {
      final c = changes.lastWhere(
        (c) => c.table == 'training_sessions' && c.key.first == id,
      );
      return SyncChange(
        seq: c.seq,
        table: c.table,
        key: c.key,
        op: c.op,
        category: c.category,
        athleteId: c.athleteId,
        changedAt: DateTime.now().add(const Duration(minutes: 1)),
        row: f({...c.row!}),
      );
    }

    await db.applySyncChanges([
      edited(sent[0], (r) => r..['status'] = 'skipped'),
      edited(sent[1], (r) => r..['title'] = 'Hills with the coach'),
    ], fromDevice: 'mac');
    acme.delivered.clear();

    await SyncedPlanFollowUp(
      db,
      service,
      WorkoutProviders([acme]),
    ).run('mac', afterSeq: before);
    expect(acme.released, [sent[0]]);
    expect(acme.delivered, [sent[1]]);
  });

  test('a session deleted on the computer comes off the platform', () async {
    await service.generatePlan(
      athleteId: 'self',
      raceDate: clock.add(const Duration(days: 70)),
      sport: 'running',
      raceDistanceM: 21097,
      daysPerWeek: 5,
      restDays: const [1],
      strengthDays: const [],
      hoursPerWeek: 6,
      gadSports: const ['running'],
    );
    await service.deliverPlan('self');
    final gone = acme.delivered.first;
    // Acme keeps a remote id for what it holds, as a real platform does.
    await (db.update(db.workoutDeliveries)
          ..where((t) => t.sessionId.equals(gone)))
        .write(const WorkoutDeliveriesCompanion(remoteId: Value('acme-1')));
    final before = await db.syncHeadSeq();
    final change = (await db.syncChangesSince(
      0,
    )).lastWhere((c) => c.table == 'training_sessions' && c.key.first == gone);
    await db.applySyncChanges([
      SyncChange(
        seq: change.seq,
        table: change.table,
        key: change.key,
        op: SyncOp.delete,
        category: change.category,
        athleteId: change.athleteId,
        changedAt: DateTime.now().add(const Duration(minutes: 1)),
      ),
    ], fromDevice: 'mac');
    await SyncedPlanFollowUp(
      db,
      service,
      WorkoutProviders([acme]),
    ).run('mac', afterSeq: before);
    expect(acme.removed, contains('acme-1'));
  });
}
