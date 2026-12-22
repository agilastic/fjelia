import 'package:drift/drift.dart';
import 'package:fjelia/main.dart' as app;
import 'package:fjelia/providers/ai_coach_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/locale_provider.dart';
import 'package:fjelia/providers/plan_view_provider.dart';
import 'package:fjelia/providers/planner_providers.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia/screens/activities/hr_zone_trends_sheet.dart';
import 'package:fjelia/screens/activities/load_visuals.dart' show showLoadSheet;
import 'package:fjelia/screens/activities/lt2_test_sheet.dart';
import 'package:fjelia/screens/activities/threshold_sheets.dart';
import 'package:fjelia/screens/activities/training_monitor_card.dart';
import 'package:fjelia/screens/ai_coach/coach_memories_screen.dart';
import 'package:fjelia/screens/battery/battery_screen.dart';
import 'package:fjelia/screens/bloodpressure/bp_screen.dart';
import 'package:fjelia/screens/body/diary_sheet.dart';
import 'package:fjelia/screens/body/gear_sheet.dart';
import 'package:fjelia/screens/body/lab_tests_sheet.dart';
import 'package:fjelia/screens/home/home_screen.dart';
import 'package:fjelia/screens/ocr/manual_entry_sheet.dart';
import 'package:fjelia/screens/planner/plan_session_sheet.dart';
import 'package:fjelia/screens/races/race_course_sheet.dart';
import 'package:fjelia/screens/renpho/renpho_screen.dart';
import 'package:fjelia/screens/settings/ai_settings_tab.dart';
import 'package:fjelia/screens/settings/fjelia_pro_sheet.dart';
import 'package:fjelia/screens/settings/hr_zones_tab.dart';
import 'package:fjelia/screens/settings/settings_sheet.dart';
import 'package:fjelia/screens/settings/training_tab.dart';
import 'package:fjelia/screens/settings/training_windows_sheet.dart';
import 'package:fjelia/screens/settings/weather_location_tab.dart';
import 'package:fjelia/screens/sleep/sleep_screen.dart';
import 'package:fjelia/screens/strain/activity_detail_sheet.dart';
import 'package:fjelia/screens/weather/weather_screen.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/hr_timeline_card.dart';
import 'package:fjelia/widgets/metric_detail_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// A tour through the whole app for a screen recording, in English: every
/// tab scrolled from top to bottom, then the sheets and settings pages, each
/// view held still for [hold] so pictures can be cut from the video. It only
/// opens and scrolls; it presses no action (measure, sync, send, delete).
/// The athlete's language and debug tab are restored at the end.
///
/// Run on the iPhone while it records its screen:
/// `flutter run --profile -d DEVICE -t integration_test/app_tour_test.dart`
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('app tour', timeout: Timeout.none, (tester) async {
    Future<void> wait(double seconds) async {
      for (var i = 0; i < seconds * 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    // Exceptions of one view must not end the tour.
    final reported = FlutterError.onError;
    FlutterError.onError = (d) => debugPrint('TOUR error: ${d.exception}');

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
    final height =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;

    /// A still view for the cut.
    Future<void> hold() => wait(2.5);

    /// Holds the view, then scrolls the topmost list down a screen at a time
    /// and holds each step, up to [steps] or its end.
    Future<void> through({int steps = 8}) async {
      await hold();
      for (var i = 0; i < steps; i++) {
        final lists = find.byType(Scrollable).hitTestable();
        if (lists.evaluate().isEmpty) return;
        final state = tester.state<ScrollableState>(lists.first);
        final before = state.position.pixels;
        if (state.position.axis != Axis.vertical) return;
        await tester.drag(lists.first, Offset(0, -height * .62));
        await wait(1);
        if ((state.position.pixels - before).abs() < 4) return;
        await hold();
      }
    }

    Future<void> close() async {
      Navigator.of(home()).pop();
      await wait(1.5);
    }

    /// A sheet opened, toured and closed; a failure skips it.
    Future<void> sheet(
      String name,
      void Function() open, {
      int steps = 6,
    }) async {
      debugPrint('TOUR $name');
      try {
        open();
        await wait(2);
        await through(steps: steps);
      } catch (e) {
        debugPrint('TOUR $name failed: $e');
      }
      await close();
    }

    Future<void> tab(IconData? icon, {String? label}) async {
      final f = icon == null ? find.text(label!) : find.byIcon(icon);
      if (f.evaluate().isEmpty) return;
      await tester.tap(f.last);
      await wait(2);
      // Back to the top of the tab.
      final lists = find.byType(Scrollable).hitTestable();
      if (lists.evaluate().isNotEmpty) {
        await tester.drag(lists.first, Offset(0, height * 4));
        await wait(1.5);
      }
    }

    try {
      await container.read(languageProvider.notifier).set('en');
      await wait(2);
      container.invalidate(aiBriefingProvider);

      // The five tabs, top to bottom.
      await tab(Icons.favorite_border);
      await wait(15); // The briefing is written anew in English.
      await through(steps: 12);
      await tab(Icons.calendar_month_outlined);
      final view = container.read(planViewProvider.notifier);
      for (final v in ['list', 'week', 'month']) {
        await view.setView(v);
        await wait(1.5);
        await through(steps: v == 'list' ? 8 : 3);
      }
      await view.setView('list');
      await tab(Icons.bar_chart);
      await through(steps: 12);
      await tab(Icons.smart_toy_outlined);
      await through(steps: 6);
      await tab(null, label: 'COACH');
      await through(steps: 6);
      await tab(Icons.favorite_border);

      // Health.
      await sheet('sleep', () => showAppSheet(home(), const SleepScreen()));
      for (final m in [
        HealthMetric.hrv,
        HealthMetric.rhr,
        HealthMetric.spo2,
        HealthMetric.weight,
      ]) {
        await sheet(m.name, () => MetricDetailSheet.show(home(), m), steps: 3);
      }
      await sheet(
        'blood pressure',
        () => showAppSheet(home(), const BpScreen()),
      );
      await sheet(
        'heart rate',
        () => showAppSheet(home(), const HrTimelineScreen()),
        steps: 3,
      );
      await sheet('battery', () => showAppSheet(home(), const BatteryScreen()));
      await sheet('body', () => showAppSheet(home(), const RenphoScreen()));
      await sheet(
        'lab tests',
        () => showAppSheet(home(), const LabTestsSheet()),
      );
      await sheet('diary', () => showAppSheet(home(), const DiarySheet()));
      await sheet('weather', () => showAppSheet(home(), const WeatherScreen()));

      // Load: thresholds, zones, tests, the longest ride and run.
      await sheet(
        'thresholds',
        () => showLoadSheet(home(), const ThresholdSheets(), height: .92),
      );
      await sheet(
        'load zones',
        () => showLoadSheet(home(), const LoadZonesSheet(), height: .92),
      );
      await sheet(
        'zone trends',
        () => showLoadSheet(home(), const HrZoneTrendsSheet(), height: .92),
      );
      await sheet(
        'lt2 test',
        () => showLoadSheet(home(), const Lt2TestSheet(), height: .92),
        steps: 3,
      );
      final recent = await container
          .read(databaseProvider)
          .getRecentActivities(183);
      for (final kind in ['cycl', 'run']) {
        final outdoor =
            recent
                .where(
                  (a) =>
                      a.type.contains(kind) &&
                      !a.type.contains('indoor') &&
                      !a.type.contains('virtual') &&
                      a.gpxJson != null,
                )
                .toList()
              ..sort(
                (a, b) =>
                    (b.distanceMeters ?? 0).compareTo(a.distanceMeters ?? 0),
              );
        if (outdoor.isEmpty) continue;
        await sheet(
          'activity $kind',
          () => showAppSheet(
            home(),
            ActivityDetailSheet(activity: outdoor.first),
          ),
          steps: 10,
        );
      }
      await sheet('gear', () => showAppSheet(home(), const GearSheet()));

      // Plan: the next session and the next race's course.
      final db = container.read(databaseProvider);
      final today = DateTime.now();
      final sessions =
          await (db.select(db.trainingSessions)
                ..where(
                  (t) =>
                      t.athleteId.equals('self') &
                      t.sessionDate.isBiggerOrEqualValue(
                        DateTime(today.year, today.month, today.day),
                      ),
                )
                ..orderBy([(t) => OrderingTerm(expression: t.sessionDate)])
                ..limit(1))
              .get();
      if (sessions.isNotEmpty) {
        await sheet(
          'session',
          () => showAppSheet(home(), PlanSessionSheet(session: sessions.first)),
        );
      }
      final goals = await container.read(upcomingRaceGoalsProvider.future);
      if (goals.isNotEmpty) {
        await sheet(
          'race course',
          () => showAppSheet(home(), RaceCourseSheet(goal: goals.first)),
        );
      }

      // FjeliaAI and the add menu.
      await sheet(
        'memories',
        () => showAppSheet(home(), const CoachMemoriesScreen()),
        steps: 3,
      );
      await sheet(
        'add',
        () => showAppSheet(home(), const ManualEntrySheet()),
        steps: 3,
      );

      // Settings and their pages.
      await sheet('settings', () => SettingsSheet.show(home()));
      await sheet('training', () => showAppSheet(home(), const TrainingTab()));
      await sheet('hr zones', () => showAppSheet(home(), const HrZonesTab()));
      await sheet(
        'training windows',
        () => showAppSheet(home(), const TrainingWindowsSheet()),
        steps: 3,
      );
      await sheet('ai', () => showAppSheet(home(), const AiSettingsTab()));
      await sheet(
        'weather place',
        () => showAppSheet(home(), const WeatherLocationTab()),
        steps: 3,
      );
      await sheet('pro', () => showAppSheet(home(), const FjeliaProSheet()));
    } finally {
      await container.read(languageProvider.notifier).set(previous);
      if (profile.debugMode) await profiles.save(profile);
      FlutterError.onError = reported;
      debugPrint('TOUR done');
      await wait(2);
    }
  });
}
