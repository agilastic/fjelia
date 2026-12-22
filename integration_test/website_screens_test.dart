import 'package:fjelia/main.dart' as app;
import 'package:fjelia/providers/ai_coach_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/locale_provider.dart';
import 'package:fjelia/providers/plan_view_provider.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia/screens/activities/load_visuals.dart' show showLoadSheet;
import 'package:fjelia/screens/activities/threshold_sheets.dart';
import 'package:fjelia/screens/bloodpressure/bp_screen.dart';
import 'package:fjelia/screens/home/home_screen.dart';
import 'package:fjelia/screens/onboarding/ai_coach_onboarding_screen.dart';
import 'package:fjelia/screens/onboarding/connect_devices_screen.dart';
import 'package:fjelia/screens/sleep/sleep_screen.dart';
import 'package:fjelia/screens/strain/activity_detail_sheet.dart';
import 'package:fjelia/screens/weather/weather_radar.dart';
import 'package:fjelia/screens/weather/weather_screen.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/metric_detail_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Walks the real app on a device through the screens shown on the website,
/// in English, and prints `STORE_SHOT en <file>` when a screen is ready; the
/// Mac takes the screenshot (`store-screenshots.sh --website`). Each name is
/// the picture's file name under docs/img. The athlete's language and debug
/// tab are restored at the end.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('website screens', timeout: Timeout.none, (tester) async {
    Future<void> wait(double seconds) async {
      for (var i = 0; i < seconds * 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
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

    Future<void> shot(String name) async {
      await wait(2.5);
      debugPrint('STORE_SHOT en $name');
      // The Mac takes the screenshot in about a second.
      await wait(3);
    }

    Future<void> tab(IconData icon) async {
      await tester.tap(find.byIcon(icon).last);
      await wait(1.5);
    }

    Future<void> close() async {
      Navigator.of(home()).pop();
      await wait(1.5);
    }

    /// Scrolls the scrollable inside [within] until [finder] is on screen.
    Future<void> reveal(Finder within, Finder finder) async {
      final list = find.descendant(
        of: within,
        matching: find.byType(Scrollable),
      );
      for (var i = 0; i < 25 && finder.evaluate().isEmpty; i++) {
        await tester.drag(list.first, const Offset(0, -350));
        await wait(.4);
      }
      if (finder.evaluate().isEmpty) return;
      await Scrollable.ensureVisible(
        tester.element(finder.first),
        alignment: .1,
      );
      await wait(1);
    }

    Future<void> page(String name, Widget child) async {
      // Home is offstage under the page, so keep its navigator.
      final navigator = Navigator.of(home());
      navigator.push(MaterialPageRoute<void>(builder: (_) => child));
      await shot(name);
      navigator.pop();
      await wait(1.5);
    }

    try {
      await container.read(languageProvider.notifier).set('en');
      await wait(2);
      container.invalidate(aiBriefingProvider);

      // Health: the day at a glance, written anew in English meanwhile.
      await tab(Icons.favorite_border);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
      await wait(20);
      await shot('screen-overview');

      showAppSheet(home(), const SleepScreen());
      await shot('screen-sleep');
      await close();

      MetricDetailSheet.show(home(), HealthMetric.hrv);
      await wait(1.5);
      final month = find.text('30 Days');
      if (month.evaluate().isNotEmpty) await tester.tap(month.first);
      await shot('screen-hrv');
      await close();

      showAppSheet(home(), const BpScreen());
      await shot('screen-blood-pressure');
      await close();

      showLoadSheet(home(), const ThresholdSheets(), height: .92);
      await shot('screen-threshold-lt1-lt2');
      await reveal(find.byType(ThresholdSheets), find.text('FTP'));
      await shot('screen-threshold-ftp');
      await close();

      // The longest ride outside in half a year: its summary, then its chart.
      final rides =
          (await container.read(databaseProvider).getRecentActivities(183))
              .where(
                (a) =>
                    (a.type.contains('cycl') || a.type.contains('bik')) &&
                    !a.type.contains('indoor') &&
                    !a.type.contains('virtual') &&
                    a.gpxJson != null,
              )
              .toList()
            ..sort(
              (a, b) =>
                  (b.distanceMeters ?? 0).compareTo(a.distanceMeters ?? 0),
            );
      if (rides.isNotEmpty) {
        showAppSheet(home(), ActivityDetailSheet(activity: rides.first));
        await shot('screen-activity');
        await reveal(find.byType(ActivityDetailSheet), find.text('Fullscreen'));
        if (find.text('Fullscreen').evaluate().isNotEmpty) {
          await tester.tap(find.text('Fullscreen').first);
          await shot('screen-performance');
          await close();
        }
        await close();
      }

      await page('screen-connections', const ConnectDevicesScreen());
      await page('screen-ai-choice', const AiCoachOnboardingScreen());

      // Plan: the races unfolded, then the week and the month.
      await tab(Icons.calendar_month_outlined);
      final view = container.read(planViewProvider.notifier);
      await view.setView('list');
      await wait(1.5);
      final goals = find.byKey(const Key('goals-header'));
      if (goals.evaluate().isNotEmpty) {
        await tester.tap(goals.first);
        await wait(1.5);
      }
      await shot('plan-goals-real');
      if (goals.evaluate().isNotEmpty) await tester.tap(goals.first);
      await view.setView('week');
      await shot('plan-week-progress');
      await view.setView('month');
      await shot('plan-month-real');
      await view.setView('list');

      showAppSheet(home(), const WeatherScreen());
      await shot('screen-weather-day');
      await tester.tap(find.byIcon(Icons.date_range_outlined).last);
      await shot('screen-weather-forecast');
      await tester.tap(find.byIcon(Icons.today_outlined).last);
      await wait(1);
      await reveal(find.byType(WeatherScreen), find.byType(WeatherRadar));
      await shot('screen-weather-radar');
      await close();
    } finally {
      await container.read(languageProvider.notifier).set(previous);
      if (profile.debugMode) await profiles.save(profile);
      debugPrint('STORE_SHOT done done');
      await wait(2);
    }
  });
}
