import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/activity_background_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/indoor_recording_provider.dart';
import 'package:fjelia/providers/planned_session_provider.dart';
import 'package:fjelia/providers/planner_providers.dart';
import 'package:fjelia/providers/polar_h10_provider.dart';
import 'package:fjelia/theme/app_theme.dart';
import 'package:fjelia/widgets/manual_activity_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_activity_background.dart';

Map<String, Object?> _step(String kind, int seconds, int low, int high) => {
  'type': 'ExecutableStepDTO',
  'stepType': {'stepTypeKey': kind},
  'endCondition': {'conditionTypeKey': 'time'},
  'endConditionValue': seconds,
  'targetType': {'workoutTargetTypeKey': 'heart.rate.zone'},
  'targetValueOne': low,
  'targetValueTwo': high,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late FakeActivityBackground background;
  setUpAll(() async {
    if (Platform.environment['FJELIA_UI_PREVIEW_DIR'] == null) return;
    final font = File('/System/Library/Fonts/Supplemental/Arial.ttf');
    await (FontLoader('Roboto')..addFont(
          Future.value(ByteData.sublistView(await font.readAsBytes())),
        ))
        .load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    background = FakeActivityBackground();
  });
  tearDown(() async {
    await background.dispose();
    await db.close();
  });

  Future<TrainingSession> session(
    String id, {
    String sport = 'running',
    bool indoor = false,
    int inDays = 0,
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
            sessionType: 'threshold',
            title: 'Threshold 3 x 4 min',
            plannedDurationMin: 45,
            plannedTrimp: 60,
            primaryZone: 4,
            indoor: Value(indoor),
            status: const Value('planned'),
            stepsJson: Value(
              jsonEncode([
                _step('warmup', 600, 120, 140),
                _step('interval', 240, 160, 170),
                _step('recovery', 120, 110, 130),
              ]),
            ),
          ),
        );
    return (db.select(
      db.trainingSessions,
    )..where((t) => t.id.equals(id))).getSingle();
  }

  List<Override> overrides(List<TrainingSession> sessions) => [
    databaseProvider.overrideWithValue(db),
    activityBackgroundProvider.overrideWithValue(background),
    polarH10PairedProvider.overrideWith((ref) async => null),
    indoorPairedProvider.overrideWith((ref) async => null),
    indoorHeartRatePairedProvider.overrideWith((ref) async => null),
    upcomingSessionsProvider.overrideWith((ref) async => sessions),
  ];

  test('offered are today\'s sessions the app can record', () async {
    final all = [
      await session('run'),
      await session('swim', sport: 'swimming'),
      await session('strength', sport: 'strength'),
      await session('row', sport: 'rowing'),
      await session('erg', sport: 'rowing', indoor: true),
      await session('tomorrow', inDays: 1),
    ];
    final c = ProviderContainer(overrides: overrides(all));
    addTearDown(c.dispose);
    c.listen(plannedTodayProvider, (_, _) {});
    expect(
      [for (final s in await c.read(plannedTodayProvider.future)) s.id],
      ['run', 'erg'],
    );
  });

  test('an outdoor recording follows the planned steps and completes the '
      'session', () async {
    final s = await session('run');
    final c = ProviderContainer(overrides: overrides([s]));
    addTearDown(c.dispose);
    final recorder = c.read(indoorRecorderProvider.notifier);
    background.clock = 1000;
    await recorder.startManual(type: 'running', name: 'Run', session: s);
    final capture = c.read(indoorRecorderProvider).capture!;
    expect(capture.name, s.title);
    expect(
      [for (final x in capture.steps) (x.label, x.seconds)],
      [('warmup', 600.0), ('interval', 240.0), ('recovery', 120.0)],
    );
    background.clock = 1000 + 700 * 1000;
    await recorder.pause();
    expect(capture.currentStep?.label, 'interval');
    final id = await recorder.finish();
    expect(id, isNotNull);
    final done = await (db.select(
      db.trainingSessions,
    )..where((t) => t.id.equals('run'))).getSingle();
    expect(done.status, 'completed');
    expect((await db.getActivityById(id!))!.plannedWorkoutName, s.title);
  });

  testWidgets('chosen on the start screen, recorded with the step at hand; '
      'or left out again', (tester) async {
    tester.view
      ..physicalSize = const Size(393, 852) * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final s = (await tester.runAsync(() => session('run')))!;
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides([s]),
        child: MaterialApp(
          theme: AppTheme.dark(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: RepaintBoundary(
              key: ValueKey('preview'),
              child: ColoredBox(
                color: Color(0xFF111111),
                child: ManualActivitySheet(),
              ),
            ),
          ),
        ),
      ),
    );
    Future<void> settle() async {
      for (var i = 0; i < 6; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 30)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> shot(String name) async {
      final dir = Platform.environment['FJELIA_UI_PREVIEW_DIR'];
      if (dir == null) return;
      await tester.runAsync(() async {
        final image = await tester
            .renderObject<RenderRepaintBoundary>(
              find.byKey(const ValueKey('preview')),
            )
            .toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        await File('$dir/$name.png').writeAsBytes(bytes!.buffer.asUint8List());
      });
    }

    await settle();
    final card = find.byKey(const ValueKey('planned-session-run'));
    expect(card, findsOneWidget);
    await shot('planned-card');
    await tester.tap(card);
    await settle();
    expect(card, findsNothing);
    expect(find.text(s.title), findsOneWidget);
    await shot('planned-chosen');

    await tester.tap(find.byKey(const ValueKey('record-without-plan')));
    await settle();
    expect(card, findsOneWidget);
    await tester.tap(card);
    await settle();

    await tester.tap(find.byKey(const ValueKey('record-start')));
    await settle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ManualActivitySheet)),
    );
    final state = container.read(indoorRecorderProvider);
    expect(state.phase, IndoorPhase.recording);
    expect(state.capture!.sessionId, 'run');
    expect(state.capture!.spokenSplits, isTrue);
    expect(find.textContaining('120–140 bpm'), findsOneWidget);
    await shot('planned-live');
    // In the test's own zone, where its saves were queued.
    unawaited(container.read(indoorRecorderProvider.notifier).discard());
    await settle();
    expect(container.read(indoorRecorderProvider).active, isFalse);
    // The database's streams close with a timer of their own.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
