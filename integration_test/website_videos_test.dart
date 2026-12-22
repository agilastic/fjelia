import 'dart:math' as math;

import 'package:fjelia/main.dart' as app;
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/locale_provider.dart';
import 'package:fjelia/providers/plan_view_provider.dart';
import 'package:fjelia/providers/strength_provider.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia/screens/activities/hr_zone_trends_sheet.dart';
import 'package:fjelia/screens/activities/load_visuals.dart' show showLoadSheet;
import 'package:fjelia/screens/activities/power_curve_card.dart';
import 'package:fjelia/screens/activities/threshold_sheets.dart';
import 'package:fjelia/screens/home/home_screen.dart';
import 'package:fjelia/screens/planner/plan_session_sheet.dart';
import 'package:fjelia/screens/sleep/sleep_screen.dart';
import 'package:fjelia/screens/strain/activity_detail_sheet.dart';
import 'package:fjelia/screens/strength/strength_exercise_sheet.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/metric_detail_sheet.dart';
import 'package:fjelia_core/models/strength_workout.dart'
    show builtInStrengthVariant, isStrengthSport, strengthContextKey;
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

    // No touches are simulated: the test binding marks each one with a
    // crosshair on screen. Lists are scrolled and buttons pressed directly.

    /// The vertical list inside [within], the innermost on top when several.
    ScrollPosition? listIn(Finder within) {
      for (final e in within.evaluate().toList().reversed) {
        final lists = find
            .descendant(
              of: find.byWidget(e.widget),
              matching: find.byType(Scrollable),
            )
            .hitTestable()
            .evaluate();
        for (final l in lists) {
          final position = (l as StatefulElement).state as ScrollableState;
          if (position.position.axis == Axis.vertical) return position.position;
        }
      }
      return null;
    }

    /// The vertical list on top that can scroll: the open sheet's, else the
    /// tab's.
    ScrollPosition? topList() {
      for (final e
          in find
              .byType(Scrollable)
              .hitTestable()
              .evaluate()
              .toList()
              .reversed) {
        final position =
            ((e as StatefulElement).state as ScrollableState).position;
        if (position.axis == Axis.vertical && position.maxScrollExtent > 0) {
          return position;
        }
      }
      return null;
    }

    /// Scrolls [position] by [dy] over [seconds], eased like a finger's swipe.
    Future<void> scrollBy(
      ScrollPosition position,
      double dy,
      double seconds,
    ) async {
      final from = position.pixels;
      final steps = math.max(1, (seconds * 30).round());
      for (var i = 1; i <= steps; i++) {
        final t = Curves.easeInOut.transform(i / steps);
        position.jumpTo(
          (from + dy * t).clamp(
            position.minScrollExtent,
            position.maxScrollExtent,
          ),
        );
        await tester.pump(const Duration(milliseconds: 33));
      }
    }

    /// Scrolls the list inside [within] by [dy] over [seconds], as a finger
    /// would, so the recording shows the movement.
    Future<void> glide(Finder within, double dy, double seconds) async {
      final position = listIn(within);
      if (position != null) await scrollBy(position, dy, seconds);
      await wait(.4);
    }

    /// Presses what [finder] shows: its own tap handler, as a finger's tap
    /// would reach it.
    Future<void> press(Finder finder) async {
      final element = finder.evaluate().first;
      if (element.widget is PopupMenuButton) {
        ((element as StatefulElement).state as PopupMenuButtonState)
            .showButtonMenu();
        return;
      }
      VoidCallback? action;
      bool look(Element e) {
        final w = e.widget;
        action = switch (w) {
          InkWell(:final onTap?) => onTap,
          GestureDetector(:final onTap?) => onTap,
          ButtonStyleButton(:final onPressed?) => onPressed,
          IconButton(:final onPressed?) => onPressed,
          _ => null,
        };
        return action == null;
      }

      if (look(element)) element.visitAncestorElements(look);
      if (action != null) {
        action!();
      } else {
        await tester.tap(finder.first);
      }
    }

    Future<void> tap(Finder finder) async {
      // A button below the fold is scrolled into view first.
      await Scrollable.ensureVisible(
        tester.element(finder.first),
        alignment: .5,
        duration: const Duration(milliseconds: 400),
      );
      await wait(.6);
      await press(finder);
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
      await press(find.byIcon(Icons.calendar_month_outlined).last);
      await container.read(planViewProvider.notifier).setView('list');
      await wait(2);

      // The hero story, played on a loop on the website: a ride in detail,
      // the load with its zones, power and thresholds, the week, the night
      // and a strength workout down to its Deadlift. Each chapter's second
      // in the video is logged for the website's chapter buttons.
      await scene('hero-training-story', () async {
        final clock = Stopwatch()..start();
        void chapter(String name) => debugPrint(
          'VIDEO chapter $name ${(clock.elapsedMilliseconds / 1000).toStringAsFixed(2)}',
        );
        // Scrolls [finder] into view as a finger would, near the top. A
        // list builds its cards only near the screen, so it is scrolled on
        // until the card exists.
        Future<void> reach(Finder finder, {double seconds = 1.4}) async {
          for (var i = 0; i < 25 && finder.evaluate().isEmpty; i++) {
            final position = topList();
            if (position == null) break;
            await scrollBy(position, 300, .4);
          }
          if (finder.evaluate().isEmpty) {
            debugPrint('VIDEO missing $finder');
            return;
          }
          await Scrollable.ensureVisible(
            tester.element(finder.first),
            alignment: .15,
            duration: Duration(milliseconds: (seconds * 1000).round()),
            curve: Curves.easeInOut,
          );
          await wait(.6);
        }

        chapter('activity');
        if (rides.isNotEmpty) {
          showAppSheet(home(), ActivityDetailSheet(activity: rides.first));
          await wait(2);
          await glide(find.byType(ActivityDetailSheet), 700, 3);
          await wait(1);
          await glide(find.byType(ActivityDetailSheet), 900, 3.5);
          await wait(1.2);
          await close();
        }

        chapter('load');
        await press(find.byIcon(Icons.bar_chart).last);
        await wait(1.5);
        await reach(find.text('ZONE POLARIZATION'), seconds: 2);
        await wait(1.5);
        final trends = find.byType(HrZoneTrendsTile);
        await reach(trends, seconds: .8);
        if (trends.evaluate().isNotEmpty) {
          await tap(trends);
          await wait(1.5);
          await glide(find.byType(HrZoneTrendsSheet), 600, 2.5);
          await wait(1.2);
          await close();
        }
        await reach(find.byType(PowerCurveCard));
        await wait(2.5);

        chapter('thresholds');
        showLoadSheet(home(), const ThresholdSheets(), height: .92);
        await wait(2.5);
        await glide(find.byType(ThresholdSheets), 500, 2);
        await wait(1.5);
        await close();

        chapter('week');
        await press(find.byIcon(Icons.calendar_month_outlined).last);
        await container.read(planViewProvider.notifier).setView('week');
        await wait(2);
        await glide(find.byType(HomeScreen), 700, 3);
        await wait(1);
        await glide(find.byType(HomeScreen), -700, 1.5);
        await container.read(planViewProvider.notifier).setView('list');

        chapter('hrv');
        await press(find.byIcon(Icons.favorite_border).last);
        await wait(1.5);
        MetricDetailSheet.show(home(), HealthMetric.hrv);
        await wait(2.5);
        await glide(find.byType(Scaffold).last, 500, 2);
        await wait(1);
        await close();

        chapter('sleep');
        showAppSheet(home(), const SleepScreen());
        await wait(2);
        await reach(find.text('SLEEP STAGES'), seconds: 1.8);
        await wait(3);
        await close();

        chapter('strength');
        if (strength.isNotEmpty) {
          showAppSheet(home(), PlanSessionSheet(session: strength.first));
          await wait(2);
          await glide(find.byType(PlanSessionSheet), 450, 2);
          await wait(1.5);
        }
        // Deadlift's own sheet, where its figure lifts large.
        final lift = builtInStrengthVariant('deadlift')!;
        showAppSheet(
          home(),
          StrengthExerciseSheet(
            variantId: lift.id,
            name: lift.name,
            equipment: lift.equipment,
            convention: lift.convention,
            contextKey: strengthContextKey(
              lift.id,
              lift.equipment,
              lift.convention,
            ),
          ),
        );
        await wait(7);
        await close();
        if (strength.isNotEmpty) await close();
        await press(find.byIcon(Icons.calendar_month_outlined).last);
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
            await Navigator.of(
              tester.element(find.byType(Scaffold).last),
            ).maybePop();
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
