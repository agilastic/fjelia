import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia_core/models/planned_workout_presentation.dart';
import 'package:fjelia/services/daily_readiness_service.dart';
import 'package:fjelia/services/plan_session_actions.dart';
import 'package:fjelia/services/session_adaptation_service.dart';
import 'package:fjelia/services/training_plan_service.dart';
import 'package:fjelia_views/fjelia_views.dart'
    show WorkoutObjective, WorkoutReplacementPreview;
import 'package:fjelia/services/workout_template_library.dart';

import '../support/fake_workout_garmin.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late FakeWorkoutGarmin garmin;
  late TrainingSession session;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    garmin = FakeWorkoutGarmin();
    await WorkoutTemplateLibrary(db).seedIfEmpty();
    final template = await (db.select(
      db.workoutTemplates,
    )..where((t) => t.name.equals('Aerobic Base Swim 4×500m Z2'))).getSingle();
    await db
        .into(db.trainingPlans)
        .insert(
          TrainingPlansCompanion.insert(
            id: 'plan',
            athleteId: 'self',
            startDate: DateTime(2026, 10, 19),
            endDate: DateTime(2027, 1, 1),
            status: 'active',
            generatedAt: DateTime(2026, 10, 19),
          ),
        );
    await db
        .into(db.trainingSessions)
        .insert(
          TrainingSessionsCompanion.insert(
            id: 'session',
            planId: 'plan',
            athleteId: 'self',
            sessionDate: DateTime(2026, 10, 25),
            sessionNumber: 1,
            weekNumber: 1,
            sport: 'swimming',
            sessionType: 'recovery',
            phase: 'base',
            primaryZone: 1,
            title: template.name,
            stepsJson: Value(template.stepsJson),
            sessionNotes: Value(template.description),
            mainSet: Value(template.coachingCues),
            plannedDurationMin: 40,
            plannedTrimp: 36,
            sessionLevel: 1,
          ),
        );
    session = (await db.select(db.trainingSessions).get()).single;
  });
  tearDown(() => db.close());
  test('distance swim structure renders repeats, meters and time recovery', () {
    final rows = plannedStepLines(session.stepsJson);
    expect(rows.map((r) => r.amount), [
      '250 m',
      '4× repeat',
      '500 m',
      '1 min',
      '250 m',
    ]);
    expect(rows[2].depth, 1);
    expect(rows[2].label, 'Interval');
    // The set is in zone 2, as the name says; the distance steps carry it.
    expect(rows[2].zone, 2);
    expect(plannedStepLines('{broken'), isEmpty);
    expect(plannedZoneFractions(null, 1), [.70, .20, .05, .03, .02]);
    expect(plannedZoneFractions(null, 3), [.15, .25, .45, .10, .05]);
    expect(plannedZoneFractions('[20,20,20,20,20]', 1), [.2, .2, .2, .2, .2]);
  });
  test(
    'day shifts preserve calendar midnight and original date through DST',
    () async {
      final actions = PlanSessionActions(db, garminProviders(db, garmin));
      final next = await actions.moveDay(session, 1);
      expect(next.sessionDate, DateTime(2026, 10, 26));
      expect(next.weekNumber, 2);
      expect(next.sessionDateOriginal, session.sessionDate.toIso8601String());
      final previous = await actions.moveDay(next, -1);
      expect(previous.sessionDate, DateTime(2026, 10, 25));
      expect(previous.weekNumber, 1);
      expect(
        previous.sessionDateOriginal,
        session.sessionDate.toIso8601String(),
      );
    },
  );
  test(
    'repeated push reschedules the same Garmin workout after a move',
    () async {
      final plans = TrainingPlanService(db, garminProviders(db, garmin));
      await plans.pushToGarmin(session.id);
      session = (await db.select(db.trainingSessions).get()).single;
      await PlanSessionActions(
        db,
        garminProviders(db, garmin),
      ).moveDay(session, 1);
      await plans.pushToGarmin(session.id);
      expect(garmin.creates, 1);
      expect(garmin.dates.last, DateTime(2026, 10, 26));
      expect(garmin.removedSchedules, ['schedule-1']);
      final saved = (await db.select(db.trainingSessions).get()).single;
      expect(saved.garminWorkoutId, 'workout-1');
      expect(saved.garminAlternativeId, 'schedule-2');
    },
  );
  test(
    'rest unschedules the calendar entry and records a skipped workout',
    () async {
      await TrainingPlanService(
        db,
        garminProviders(db, garmin),
      ).pushToGarmin(session.id);
      session = (await db.select(db.trainingSessions).get()).single;
      final rest = await PlanSessionActions(
        db,
        garminProviders(db, garmin),
      ).markRest(session);
      expect(rest.status, 'skipped');
      expect(rest.garminAlternativeId, isNull);
      expect(garmin.removedSchedules, ['schedule-1']);
      expect(
        (await db.select(db.sessionActuals).get()).single.skipReason,
        'Marked as rest',
      );
      await expectLater(
        TrainingPlanService(
          db,
          garminProviders(db, garmin),
        ).pushToGarmin(rest.id),
        throwsStateError,
      );
    },
  );
  test(
    'a failed Garmin release still records the skip and keeps the entry',
    () async {
      await TrainingPlanService(
        db,
        garminProviders(db, garmin),
      ).pushToGarmin(session.id);
      session = (await db.select(db.trainingSessions).get()).single;
      garmin.failUnschedule = true;
      final rest = await PlanSessionActions(
        db,
        garminProviders(db, garmin),
      ).markRest(session, reason: 'Illness');
      // The athlete's decision does not wait for the network.
      expect(rest.status, 'skipped');
      expect(rest.garminAlternativeId, isNotNull);
      expect(
        (await db.select(db.sessionActuals).get()).single.skipReason,
        'Illness',
      );
      // A later attempt releases the entry.
      garmin.failUnschedule = false;
      await PlanSessionActions(
        db,
        garminProviders(db, garmin),
      ).releaseGarminEntry(rest);
      expect(
        (await db.select(db.trainingSessions).get()).single.garminAlternativeId,
        isNull,
      );
    },
  );
  test(
    'an adapted session goes to the watch as new content, not a reschedule',
    () async {
      final plans = TrainingPlanService(db, garminProviders(db, garmin));
      await plans.pushToGarmin(session.id);
      expect(garmin.creates, 1);
      session = (await db.select(db.trainingSessions).get()).single;
      await SessionAdaptationService(db).adapt(
        session,
        const ReadinessResult(level: ReadinessLevel.yellow, flagCount: 2),
      );
      final adapted = (await db.select(db.trainingSessions).get()).single;
      expect(adapted.status, 'adapted');
      // The adaptation only changes the session; every platform compares
      // what it holds with it and sends the new content.
      expect(adapted.garminWorkoutId, 'workout-1');
      await plans.pushToGarmin(adapted.id);
      // A second workout was created, the first calendar entry taken down and
      // the old definition removed from the library.
      expect(garmin.creates, 2);
      expect(garmin.removedSchedules, ['schedule-1']);
      expect(garmin.deletedWorkouts, ['workout-1']);
      final after = (await db.select(db.trainingSessions).get()).single;
      expect(after.garminWorkoutId, 'workout-2');
      expect(after.garminAlternativeId, 'schedule-2');
    },
  );
  test(
    'a session moves to any day, keeps its first date and moves back',
    () async {
      final actions = PlanSessionActions(db, garminProviders(db, garmin));
      final first = session.sessionDate;
      final far = DateTime(first.year, first.month, first.day + 19, 15, 30);
      final moved = await actions.moveToDate(session, far);
      // Date only, whatever time of day was passed.
      expect(moved.sessionDate, DateTime(far.year, far.month, far.day));
      expect(moved.sessionDateOriginal, first.toIso8601String());
      expect(moved.isMovedFromDifferentWeek, isTrue);
      // Moving back is the same call; the first date stays the first date.
      final back = await actions.moveToDate(moved, first);
      expect(back.sessionDate, DateTime(first.year, first.month, first.day));
      expect(back.sessionDateOriginal, first.toIso8601String());
      expect(back.weekNumber, session.weekNumber);
    },
  );

  test('a session does not move into an absence', () async {
    final actions = PlanSessionActions(db, garminProviders(db, garmin));
    final first = session.sessionDate;
    final away = DateTime(first.year, first.month, first.day + 3);
    await db
        .into(db.absences)
        .insert(
          AbsencesCompanion.insert(
            kind: 'vacation',
            startDay: away,
            endDay: away.add(const Duration(days: 2)),
            createdAt: DateTime.now(),
          ),
        );
    await expectLater(
      actions.moveToDate(session, away.add(const Duration(days: 1))),
      throwsStateError,
    );
    // The day after it is fine.
    final moved = await actions.moveToDate(
      session,
      away.add(const Duration(days: 3)),
    );
    expect(moved.sessionDate, away.add(const Duration(days: 3)));
  });

  test('restore undoes a skip and its reason', () async {
    final actions = PlanSessionActions(db, garminProviders(db, garmin));
    final rest = await actions.markRest(session, reason: 'Fatigue');
    final back = await actions.restore(rest);
    expect(back.status, 'planned');
    expect(await db.select(db.sessionActuals).get(), isEmpty);
    // Only a skipped session is restored.
    expect((await actions.restore(back)).status, 'planned');
  });
  test('restore removes a sport replacement made from the session', () async {
    final actions = PlanSessionActions(db, garminProviders(db, garmin));
    final replacement = await actions.replaceWithSport(
      WorkoutReplacementPreview(
        source: session,
        targetSport: 'cycling',
        targetLabel: 'Cycling',
        objective: WorkoutObjective.recovery,
        durationMin: 45,
        targetLoad: 36,
        stepsJson: '[]',
        usedAthleteHistory: false,
        historyActivityCount: 0,
        historySampleCount: 0,
        warnings: const [],
        suggestRest: false,
      ),
    );
    final skipped = await (db.select(
      db.trainingSessions,
    )..where((t) => t.id.equals(session.id))).getSingle();
    expect(skipped.status, 'skipped');

    final back = await actions.restore(skipped);
    expect(back.status, 'planned');
    final remaining = await db.select(db.trainingSessions).get();
    expect(remaining.map((s) => s.id), [session.id]);
    expect(remaining.any((s) => s.id == replacement.id), isFalse);
  });
  test(
    'a split plans the rest of the original next to the replacement',
    () async {
      final actions = PlanSessionActions(db, garminProviders(db, garmin));
      final preview = WorkoutReplacementPreview(
        source: session,
        targetSport: 'indoor_rowing',
        targetLabel: 'Indoor rowing',
        objective: WorkoutObjective.longEndurance,
        durationMin: 60,
        targetLoad: 89,
        stepsJson: '[]',
        usedAthleteHistory: false,
        historyActivityCount: 0,
        historySampleCount: 0,
        warnings: const ['targetHistoryCap'],
        suggestRest: false,
        equivalentMin: 135,
        longestRecentMin: 55,
        remainderMin: 100,
        remainderSport: 'indoor_cycling',
        remainderLoad: 111,
        remainderStepsJson: '[{"zoneNumber": 2}]',
      );
      // Training shorter: the replacement alone.
      final shorter = await actions.replaceWithSport(preview);
      expect(shorter.plannedDurationMin, 60);
      var linked = await (db.select(
        db.trainingSessions,
      )..where((t) => t.originalSessionId.equals(session.id))).get();
      expect(linked, hasLength(1));
      var original = await (db.select(
        db.trainingSessions,
      )..where((t) => t.id.equals(session.id))).getSingle();
      await actions.restore(original);

      original = await (db.select(
        db.trainingSessions,
      )..where((t) => t.id.equals(session.id))).getSingle();
      await actions.replaceWithSport(
        WorkoutReplacementPreview(
          source: original,
          targetSport: preview.targetSport,
          targetLabel: preview.targetLabel,
          objective: preview.objective,
          durationMin: 60,
          targetLoad: 89,
          stepsJson: '[]',
          usedAthleteHistory: false,
          historyActivityCount: 0,
          historySampleCount: 0,
          warnings: const [],
          suggestRest: false,
          equivalentMin: 135,
          remainderMin: 100,
          remainderSport: 'indoor_cycling',
          remainderLoad: 111,
          remainderStepsJson: '[{"zoneNumber": 2}]',
        ),
        remainderLabel: 'Indoor cycling',
      );
      linked = await (db.select(
        db.trainingSessions,
      )..where((t) => t.originalSessionId.equals(session.id))).get();
      final rest = linked.singleWhere((s) => s.sport == 'indoor_cycling');
      expect(
        linked.map((s) => s.sport),
        containsAll(['indoor_rowing', 'indoor_cycling']),
      );
      expect(rest.plannedDurationMin, 100);
      expect(rest.plannedTrimp, 111);
      expect(rest.title, startsWith('Indoor cycling · '));
      expect(rest.sessionDate, session.sessionDate);
      expect(rest.primaryZone, lessThanOrEqualTo(2));
      // Restoring the original removes both.
      final skipped = await (db.select(
        db.trainingSessions,
      )..where((t) => t.id.equals(session.id))).getSingle();
      await actions.restore(skipped);
      expect((await db.select(db.trainingSessions).get()).map((s) => s.id), [
        session.id,
      ]);
    },
  );
  test('restore keeps the skip when the replacement is done', () async {
    final actions = PlanSessionActions(db, garminProviders(db, garmin));
    final replacement = await actions.replaceWithSport(
      WorkoutReplacementPreview(
        source: session,
        targetSport: 'cycling',
        targetLabel: 'Cycling',
        objective: WorkoutObjective.recovery,
        durationMin: 45,
        targetLoad: 36,
        stepsJson: '[]',
        usedAthleteHistory: false,
        historyActivityCount: 0,
        historySampleCount: 0,
        warnings: const [],
        suggestRest: false,
      ),
    );
    await (db.update(db.trainingSessions)
          ..where((t) => t.id.equals(replacement.id)))
        .write(const TrainingSessionsCompanion(status: Value('completed')));
    final skipped = await (db.select(
      db.trainingSessions,
    )..where((t) => t.id.equals(session.id))).getSingle();
    await expectLater(actions.restore(skipped), throwsStateError);
    expect(
      (await (db.select(
        db.trainingSessions,
      )..where((t) => t.id.equals(session.id))).getSingle()).status,
      'skipped',
    );
  });
  test('retry after scheduling failure reuses the created workout', () async {
    garmin.failSchedule = true;
    final plans = TrainingPlanService(db, garminProviders(db, garmin));
    await expectLater(plans.pushToGarmin(session.id), throwsException);
    garmin.failSchedule = false;
    await plans.pushToGarmin(session.id);
    expect(garmin.creates, 1);
    expect(garmin.dates.length, 1);
  });
}
