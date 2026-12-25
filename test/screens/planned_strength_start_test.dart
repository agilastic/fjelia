import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/models/strength_workout.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/planned_strength_provider.dart';
import 'package:fjelia/providers/planner_providers.dart';
import 'package:fjelia/screens/strength/planned_strength_start.dart';
import 'package:fjelia/services/strength/strength_repository.dart';
import 'package:fjelia/theme/app_theme.dart';
import 'package:fjelia_core/services/strength/strength_templates.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

/// The first template with work by time, and its plan.
final _template = bundledStrengthTemplates.first;

Future<TrainingSession> _session(
  AppDatabase db,
  String id, {
  int inDays = 0,
  String sport = 'strength',
}) async {
  final today = DateUtils.dateOnly(DateTime.now());
  await db
      .into(db.trainingPlans)
      .insertOnConflictUpdate(
        TrainingPlansCompanion.insert(
          id: 'plan',
          athleteId: 'self',
          generatedAt: today,
          startDate: today,
          endDate: today.add(const Duration(days: 60)),
          status: 'active',
        ),
      );
  await db
      .into(db.trainingSessions)
      .insert(
        TrainingSessionsCompanion.insert(
          id: id,
          planId: 'plan',
          athleteId: 'self',
          phase: 'base',
          sessionLevel: 1,
          sessionNumber: 1,
          weekNumber: 1,
          sessionDate: DateUtils.addDaysToDate(today, inDays),
          sport: sport,
          sessionType: 'strength',
          title: 'Strength $id',
          plannedDurationMin: 45,
          plannedTrimp: 40,
          primaryZone: 1,
          status: const Value('planned'),
        ),
      );
  return (db.select(
    db.trainingSessions,
  )..where((t) => t.id.equals(id))).getSingle();
}

void main() {
  late AppDatabase db;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  Future<List<String>> planned(List<TrainingSession> sessions) async {
    final c = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        upcomingSessionsProvider.overrideWith((ref) async => sessions),
      ],
    );
    addTearDown(c.dispose);
    c.listen(plannedStrengthProvider, (_, _) {});
    return [
      for (final p in await c.read(plannedStrengthProvider.future))
        p.session.id,
    ];
  }

  test(
    "today's sessions, else the next within a week; only with exercises",
    () async {
      final repo = StrengthRepository(db);
      final sessions = <TrainingSession>[
        await _session(db, 'run', sport: 'running'),
        await _session(db, 'empty'),
        await _session(db, 'soon', inDays: 2),
        await _session(db, 'later', inDays: 4),
        await _session(db, 'far', inDays: 9),
      ];
      for (final id in ['run', 'soon', 'later', 'far']) {
        await repo.savePlan(
          StrengthPlanOwner.session(id),
          _template.build(),
          expectedRevision: 0,
        );
      }
      expect(await planned(sessions), ['soon']);
      expect(await planned([sessions.last]), isEmpty);
      await repo.savePlan(
        StrengthPlanOwner.session('empty'),
        _template.build(),
        expectedRevision: 0,
      );
      expect(await planned(sessions), ['empty'], reason: 'now it has some');
    },
  );

  testWidgets('from the start screen into the guided workout: every exercise '
      'in the strip, the next one named, a set by time counted down', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final output = Platform.environment['FJELIA_UI_PREVIEW_DIR'];
    if (output != null) {
      final font = File('/System/Library/Fonts/Supplemental/Arial.ttf');
      final loader = FontLoader('Roboto')
        ..addFont(Future.value(ByteData.sublistView(font.readAsBytesSync())));
      await loader.load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
    }
    final session = await _session(db, 's');
    const hold = StrengthPlannedExercise(
      id: 'e2',
      variantId: 'plank',
      name: 'Plank',
      equipment: '',
      convention: StrengthConvention(loadKind: StrengthLoadKind.bodyweight),
      sets: [
        StrengthSetTarget(id: 't3', durationSeconds: 2, restSeconds: 30),
        StrengthSetTarget(id: 't4', durationSeconds: 45),
      ],
    );
    final squat = _template.build().exercises.first;
    await StrengthRepository(db).savePlan(
      StrengthPlanOwner.session('s'),
      StrengthWorkoutPlan(
        title: 'Legs & core',
        blocks: [
          const StrengthBlock(id: 'b2', exercises: [hold]),
          StrengthBlock(id: 'b1', exercises: [squat]),
        ],
      ),
      expectedRevision: 0,
    );
    Future<void> frames([int n = 12]) async {
      for (var i = 0; i < n; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> shot(String name) async {
      if (output == null) return;
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(const ValueKey('preview')),
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        await Directory(output).create(recursive: true);
        await File('$output/$name.png').writeAsBytes(png!.buffer.asUint8List());
      });
    }

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          upcomingSessionsProvider.overrideWith((ref) async => [session]),
        ],
        child: RepaintBoundary(
          key: const ValueKey('preview'),
          child: MaterialApp(
            theme: AppTheme.dark(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: Padding(
                padding: EdgeInsets.all(16),
                child: PlannedStrengthStart(),
              ),
            ),
          ),
        ),
      ),
    );
    await frames();
    expect(find.text('Legs & core'), findsOneWidget);
    expect(find.textContaining('2 exercises'), findsOneWidget);
    await shot('strength-start');
    await tester.tap(find.byKey(const ValueKey('planned-strength-start')));
    await frames(20);

    expect(find.text('Exercise 1 of 2'), findsOneWidget);
    expect(find.text('The time starts with your first set'), findsOneWidget);
    await shot('strength-gym');
    await tester.tap(find.byKey(const ValueKey('strength-start-set')));
    await frames(2);
    expect(find.byKey(const ValueKey('strength-hold-clock')), findsOneWidget);
    // The clock is the real one: held for three seconds, two were planned.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 3100)),
    );
    await frames();
    expect(find.textContaining('+0:0'), findsOneWidget);
    await shot('strength-hold');
    await tester.ensureVisible(find.text('Set 1 done'));
    await frames(3);
    await tester.tap(find.text('Set 1 done'));
    await frames();
    final repo = StrengthRepository(db);
    final owner = StrengthPlanOwner.session('s');
    var log = (await repo.openLiveSession(owner))!;
    expect(log.sets.first.durationSeconds, inInclusiveRange(3, 5));
    expect(find.text('Set 1: what did you do?'), findsOneWidget);
    await shot('strength-after');
    expect(find.byKey(const ValueKey('strength-hold-clock')), findsNothing);

    // The next set's clock starts as the rest ends.
    await tester.ensureVisible(find.text('Start set 2'));
    await frames(3);
    await tester.tap(find.text('Start set 2'));
    await frames();
    expect(find.byKey(const ValueKey('strength-hold-clock')), findsOneWidget);
    // Done at once: the planned time stands, not a second or none.
    await tester.ensureVisible(find.text('Set 2 done'));
    await frames(3);
    await tester.tap(find.text('Set 2 done'));
    await frames();
    log = (await repo.openLiveSession(owner))!;
    expect(log.sets.elementAt(1).durationSeconds, 45);

    // The strip leads to any exercise.
    await tester.tap(find.bySemanticsLabel(RegExp('^Plank, 2 of 2')));
    await frames();
    expect(find.text('Exercise 1 of 2'), findsOneWidget);
    expect(tester.takeException(), isNull);
    // Left in the middle of the rest: no error, and no word of its end.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
  });
}
