import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/models/strength_workout.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/screens/strength/strength_focus_screen.dart';
import 'package:fjelia/services/strength/strength_repository.dart';
import 'package:fjelia/theme/app_theme.dart';
import 'package:fjelia_core/services/strength/strength_templates.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

/// Gym mode opened long before the first set must not count that time, and
/// repetitions belong to the set just done, not to the one to come.
void main() {
  late AppDatabase db;
  late StrengthRepository repo;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    repo = StrengthRepository(db);
  });
  tearDown(() => db.close());

  Future<void> frames(WidgetTester tester, [int n = 8]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> shot(WidgetTester tester, String name) async {
    final output = Platform.environment['FJELIA_UI_PREVIEW_DIR'];
    if (output == null) return;
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(const ValueKey('preview')),
    );
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: 2);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      await File('$output/$name.png').writeAsBytes(png!.buffer.asUint8List());
    });
  }

  testWidgets('goal and weight before a set, repetitions after it; the time '
      'runs from the first set', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final stored = await repo.savePlan(
      StrengthPlanOwner.session('s'),
      bundledStrengthTemplates
          .firstWhere((t) => t.id == 'strengthLower')
          .build(),
      expectedRevision: 0,
    );
    final opened = DateTime.now().subtract(const Duration(minutes: 84));
    final live = await repo.startLiveSession(
      stored: stored,
      title: 'Kraft',
      now: opened,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: RepaintBoundary(
          key: const ValueKey('preview'),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: const Locale('de'),
            theme: AppTheme.dark(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: StrengthFocusScreen(initial: live, startedAt: opened),
            ),
          ),
        ),
      ),
    );
    await frames(tester);
    // Before: no clock yet, no repetitions asked.
    expect(find.text('Die Zeit läuft ab deinem ersten Satz'), findsOneWidget);
    expect(find.byTooltip('Mehr Wiederholungen'), findsNothing);
    expect(find.textContaining('Ziel: '), findsOneWidget);
    await shot(tester, 'gym-before');

    final main = find.byKey(const ValueKey('strength-start-set'));
    final done = find.byKey(const ValueKey('strength-set-done'));
    await tester.tap(main);
    await frames(tester);
    final began = (await db.getActivityById(live.activityId))!.startDate;
    expect(DateTime.now().difference(began).inMinutes, 0);
    await shot(tester, 'gym-during');
    await tester.tap(done);
    await frames(tester);

    // After: the set just done is asked for, and saved as it is changed.
    expect(find.text('Satz 1: Was hast du geschafft?'), findsOneWidget);
    final more = find.byTooltip('Mehr Wiederholungen');
    await tester.tap(more);
    await tester.pump();
    await tester.tap(more);
    await frames(tester, 10);
    await shot(tester, 'gym-after');
    var log = (await repo.loadLog(live.activityId))!;
    final min = log.baseline!.plan.exercises.first.sets.first.repMin!;
    expect(log.sets.first.reps, min + 1);
    expect(log.sets.first.status, StrengthSetStatus.completed);
    expect(
      log.sets.skip(1).every((s) => s.status == StrengthSetStatus.unrecorded),
      isTrue,
      reason: 'the next set stays untouched',
    );

    // None done is a failed set, never a completed one with 0.
    for (var i = 0; i <= min; i++) {
      await tester.tap(find.byTooltip('Weniger Wiederholungen'));
      await tester.pump();
    }
    await frames(tester, 10);
    log = (await repo.loadLog(live.activityId))!;
    expect(log.sets.first.reps, 0);
    expect(log.sets.first.status, StrengthSetStatus.failed);
    await tester.tap(more);
    // Straight on: the change is kept with the measured rest.
    await tester.pump();
    await tester.ensureVisible(main);
    await tester.tap(main);
    await frames(tester);
    log = (await repo.loadLog(live.activityId))!;
    expect(log.sets.first.reps, 1);
    expect(log.sets.first.status, StrengthSetStatus.completed);
    expect(log.sets.first.restOrigin, StrengthOrigin.timer);
    expect(done, findsOneWidget);

    // A finished set is opened again from its tile and put right.
    await tester.tap(find.byKey(const ValueKey('strength-set-tile-1')));
    await frames(tester, 3);
    await tester.tap(more);
    await tester.pump();
    // Closed right after the tap: still saved.
    await tester.pumpWidget(const SizedBox());
    await frames(tester, 3);
    log = (await repo.loadLog(live.activityId))!;
    expect(log.sets.first.reps, 2);
    expect(tester.takeException(), isNull);
  });
}
