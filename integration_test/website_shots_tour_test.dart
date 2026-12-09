import 'package:fjelia/main.dart' as app;
import 'package:fjelia/providers/ecg_provider.dart';
import 'package:fjelia/providers/locale_provider.dart';
import 'package:fjelia/providers/plan_view_provider.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia/screens/home/home_screen.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/ecg_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// The website's pictures that need a view arranged first, for a screen
/// recording as in app_tour_test.dart: the plan with its race goals unfolded,
/// the week scrolled to its plan, and the latest ECG with its trace. Each
/// view is held still for the cut.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('website shots tour', timeout: Timeout.none, (tester) async {
    Future<void> wait(double seconds) async {
      for (var i = 0; i < seconds * 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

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
    Future<void> hold() => wait(3);

    /// Scrolls the visible list until [finder] shows, then puts it near the
    /// top.
    Future<void> reveal(Finder finder) async {
      for (var i = 0; i < 20 && finder.evaluate().isEmpty; i++) {
        await tester.drag(
          find.byType(Scrollable).hitTestable().first,
          const Offset(0, -300),
        );
        await wait(.4);
      }
      if (finder.evaluate().isEmpty) return;
      await Scrollable.ensureVisible(
        tester.element(finder.first),
        alignment: .02,
      );
      await wait(1.2);
    }

    try {
      await container.read(languageProvider.notifier).set('en');
      await wait(3);

      // The plan with its race goals unfolded.
      await tester.tap(find.byIcon(Icons.calendar_month_outlined).last);
      await wait(2);
      final view = container.read(planViewProvider.notifier);
      await view.setView('list');
      await wait(1.5);
      final goals = find.byKey(const Key('goals-header'));
      if (goals.evaluate().isNotEmpty) {
        await tester.tap(goals.first);
        await wait(1.5);
      }
      await hold();
      // And a little further, the goals filling the screen.
      await reveal(goals);
      await hold();
      if (goals.evaluate().isNotEmpty) {
        await tester.tap(goals.first);
        await wait(1.5);
      }

      // The week, scrolled to its plan.
      await view.setView('week');
      await wait(2);
      await reveal(find.text('WEEKLY PLAN'));
      await hold();
      await tester.drag(
        find.byType(Scrollable).hitTestable().first,
        const Offset(0, -260),
      );
      await wait(1);
      await hold();
      await view.setView('list');
      await wait(1.5);

      // The latest ECG: its trace, then further down.
      final ecgs = await container.read(ecgStorageProvider).history();
      if (ecgs.isNotEmpty) {
        showAppSheet(home(), EcgDetailSheet(recording: ecgs.first));
        await wait(3);
        await hold();
        for (var i = 0; i < 4; i++) {
          await tester.drag(
            find.byType(Scrollable).hitTestable().first,
            const Offset(0, -420),
          );
          await wait(1);
          await hold();
        }
        Navigator.of(home()).pop();
        await wait(1.5);
      }
    } finally {
      await container.read(languageProvider.notifier).set(previous);
      if (profile.debugMode) await profiles.save(profile);
      FlutterError.onError = reported;
      debugPrint('TOUR done');
      await wait(2);
    }
  });
}
