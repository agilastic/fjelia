import 'package:fjelia/main.dart' as app;
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/locale_provider.dart';
import 'package:fjelia/providers/plan_view_provider.dart';
import 'package:fjelia/providers/strength_provider.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia/screens/home/home_screen.dart';
import 'package:fjelia/screens/planner/plan_session_sheet.dart';
import 'package:fjelia/screens/strain/activity_detail_sheet.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia_core/models/strength_workout.dart' show isStrengthSport;
import 'package:fjelia_views/fjelia_views.dart' show StrengthPlanOwner;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Plays the website's four app videos on a device, in English, while the
/// iPhone's own screen recording runs (`website-videos.sh`). Each video starts
/// after a magenta frame and ends before a cyan one, so the recording can be
/// cut by colour. Nothing is kept: the Gym mode workout is discarded, the
/// coach question is not sent, and the language and debug tab are restored.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('website videos', timeout: Timeout.none, (tester) async {
    Future<void> wait(double seconds) async {
      for (var i = 0; i < seconds * 30; i++) {
        await tester.pump(const Duration(milliseconds: 33));
      }
    }

    app.main();
    for (var i = 0; i < 60 && find.byType(HomeScreen).evaluate().isEmpty; i++) {
      await wait(1);
    }
    final container = ProviderScope.containerOf(
      tester.element(find.byType(HomeScreen)),
    );
    final previous = await container.read(languageProvider.future);
    final profile = await container.read(userProfileProvider.future);
    final profiles = container.read(userProfileProvider.notifier);
    if (profile.debugMode) {
      await profiles.save(profile.copyWith(debugMode: false));
    }
    BuildContext home() => tester.element(find.byType(HomeScreen));
    final db = container.read(databaseProvider);

    /// A full-screen colour for a moment: where a video starts or ends.
    Future<void> mark(Color color, String what) async {
      final navigator = Navigator.of(home(), rootNavigator: true);
      navigator.push(
        PageRouteBuilder<void>(
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          pageBuilder: (_, _, _) => ColoredBox(color: color),
        ),
      );
      debugPrint('VIDEO $what');
      await wait(1);
      navigator.pop();
      await wait(.6);
    }

    Future<void> scene(String name, Future<void> Function() play) async {
      await mark(const Color(0xFFFF00FF), 'start $name');
      await play();
      await mark(const Color(0xFF00FFFF), 'stop $name');
    }

    /// Scrolls the list inside [within] by [dy] over [seconds], as a finger
    /// would, so the recording shows the movement.
    Future<void> glide(Finder within, double dy, double seconds) async {
      final list = find
          .descendant(of: within, matching: find.byType(Scrollable))
          .first;
      final gesture = await tester.startGesture(tester.getCenter(list));
      final steps = (seconds * 30).round();
      for (var i = 0; i < steps; i++) {
        await gesture.moveBy(Offset(0, -dy / steps));
        await tester.pump(const Duration(milliseconds: 33));
      }
      await gesture.up();
      await wait(.4);
    }

    Future<void> tap(Finder finder) async {
      // A button below the fold is scrolled into view first.
      await Scrollable.ensureVisible(
        tester.element(finder.first),
        alignment: .5,
        duration: const Duration(milliseconds: 400),
      );
      await wait(.6);
      await tester.tap(finder.first);
      await wait(1.2);
    }

    Future<void> close() async {
      Navigator.of(home()).pop();
      await wait(1);
    }

    // The strength workout this walk starts itself, to discard in any case.
    StrengthPlanOwner? ownGym;
    final upcoming = await db.getUpcomingTrainingSessions();
    final strength = upcoming.where((s) => isStrengthSport(s.sport)).toList();
    final endurance = upcoming
        .where((s) => !isStrengthSport(s.sport) && s.stepsJson != null)
        .toList();
    final rides =
        (await db.getRecentActivities(183))
            .where(
              (a) =>
                  (a.type.contains('cycl') || a.type.contains('bik')) &&
                  !a.type.contains('indoor') &&
                  !a.type.contains('virtual') &&
                  a.gpxJson != null,
            )
            .toList()
          ..sort(
            (a, b) => (b.distanceMeters ?? 0).compareTo(a.distanceMeters ?? 0),
          );

    try {
      await container.read(languageProvider.notifier).set('en');
      await wait(2);
      await tester.tap(find.byIcon(Icons.calendar_month_outlined).last);
      await container.read(planViewProvider.notifier).setView('list');
      await wait(2);

      // The plan, a ride and its chart, then a question for the coach.
      await scene('hero-training-story', () async {
        await glide(find.byType(HomeScreen), 900, 3);
        await glide(find.byType(HomeScreen), -900, 1.5);
        if (rides.isNotEmpty) {
          showAppSheet(home(), ActivityDetailSheet(activity: rides.first));
          await wait(2);
          await glide(find.byType(ActivityDetailSheet), 500, 2);
          final full = find.text('Fullscreen');
          if (full.evaluate().isNotEmpty) {
            await tap(full);
            await wait(2);
            await close();
          }
          await close();
        }
        await tester.tap(find.byIcon(Icons.smart_toy_outlined).last);
        await wait(1.5);
        final field = find.byType(TextField);
        if (field.evaluate().isNotEmpty) {
          await tester.enterText(
            field.last,
            'How did this session go, and what does it mean for my next days?',
          );
          await wait(2.5);
          await tester.enterText(field.last, '');
        }
        await tester.tap(find.byIcon(Icons.calendar_month_outlined).last);
        await wait(1);
      });

      if (strength.isNotEmpty) {
        // The exercises of a planned strength workout.
        await scene('strength-plan', () async {
          showAppSheet(home(), PlanSessionSheet(session: strength.first));
          await wait(1.5);
          final edit = find.text('Edit exercises');
          await glide(find.byType(PlanSessionSheet), 400, 1.5);
          if (edit.evaluate().isNotEmpty) {
            await tap(edit);
            await wait(1);
            await glide(find.byType(Scaffold).last, 700, 3);
            await glide(find.byType(Scaffold).last, -700, 1.5);
            await Navigator.of(tester.element(find.byType(Scaffold).last))
                .maybePop();
            await wait(1);
          }
          await close();
        });

        // Gym mode: two sets, then the workout is discarded. Only when no
        // workout is running already, which would otherwise be lost; one an
        // earlier walk left after VIDEO_DISCARD_SINCE (ms) is discarded first.
        final repo = container.read(strengthRepositoryProvider);
        final owner = StrengthPlanOwner.session(strength.first.id);
        const since = int.fromEnvironment('VIDEO_DISCARD_SINCE');
        final left = await repo.openLiveSession(owner);
        if (left != null && since > 0) {
          final at = await repo.activityStart(left.activityId);
          if (at != null && at.millisecondsSinceEpoch > since) {
            await repo.discardLiveSession(left.activityId);
            debugPrint('VIDEO discarded an earlier walk\'s workout');
          }
        }
        ownGym = await repo.openLiveSession(owner) == null ? owner : null;
        showAppSheet(home(), PlanSessionSheet(session: strength.first));
        await wait(1.5);
        await glide(find.byType(PlanSessionSheet), 400, .5);
        final start = find.text('Start workout');
        if (start.evaluate().isNotEmpty) {
          await scene('gym-mode', () async {
            await tap(start);
            await wait(1.5);
            for (var set = 0; set < 2; set++) {
              final done = find.text('Done');
              if (done.evaluate().isEmpty) break;
              await tap(done);
              await wait(3);
              final next = find.text('Start set');
              if (next.evaluate().isNotEmpty) await tap(next);
            }
            // The menu of Gym mode, on top of the plan's.
            await tap(find.byType(PopupMenuButton<String>).last);
            await tap(find.text('Discard workout'));
            await tap(find.text('Continue'));
            await wait(1);
          });
        }
        await close();
      }

      if (endurance.isNotEmpty) {
        // A planned endurance workout: structure, targets, fuel, sending.
        await scene('nutrition-sync', () async {
          showAppSheet(home(), PlanSessionSheet(session: endurance.first));
          await wait(2);
          await glide(find.byType(PlanSessionSheet), 2600, 13);
          await wait(1.5);
          await close();
        });
      }
    } finally {
      if (ownGym != null) {
        final repo = container.read(strengthRepositoryProvider);
        final live = await repo.openLiveSession(ownGym);
        if (live != null) {
          await repo.discardLiveSession(live.activityId);
          debugPrint('VIDEO discarded the walk\'s workout');
        }
      }
      await container.read(languageProvider.notifier).set(previous);
      if (profile.debugMode) await profiles.save(profile);
      debugPrint('VIDEO done');
      await wait(2);
    }
  });
}
