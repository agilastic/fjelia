import 'dart:async';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/screens/settings/hilo_auto_calibration_page.dart';
import 'package:fjelia/screens/settings/hilo_calibration_page.dart';
import 'package:fjelia/screens/settings/hilo_standard_calibration_page.dart';
import 'package:fjelia/services/hilo_research_series.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeCalibration implements HiloCalibrationService {
  var state = const HiloCalibrationState();
  Future<void>? cancellationWait;
  final events = StreamController<HiloCalibrationState>.broadcast();
  int starts = 0, researchStarts = 0, cancels = 0;
  @override
  bool get calibrationAvailable => true;
  @override
  HiloCalibrationState get calibrationState => state;
  @override
  Stream<HiloCalibrationState> get calibrationStates => events.stream;
  void emit(HiloCalibrationState value) {
    state = value;
    events.add(value);
  }

  @override
  Future<void> startCalibration() async {
    starts++;
    emit(
      const HiloCalibrationState(
        phase: HiloCalibrationPhase.measuring,
        round: 1,
      ),
    );
  }

  @override
  Future<void> startResearchMeasurement() async {
    researchStarts++;
    emit(
      const HiloCalibrationState(
        phase: HiloCalibrationPhase.measuring,
        round: 1,
        research: true,
      ),
    );
  }

  @override
  Future<void> cancelCalibration() async {
    cancels++;
    await cancellationWait;
    emit(const HiloCalibrationState(phase: HiloCalibrationPhase.cancelled));
  }
}

void main() {
  Future<void> pump(
    WidgetTester tester,
    HiloCalibrationService service, {
    bool ready = true,
    Widget home = const HiloStandardCalibrationPage(),
    double scale = 1,
  }) async {
    // Every card on one screen, unless a test chose its own size.
    if (tester.view.physicalSize == const Size(2400, 1800)) {
      tester.view.physicalSize = const Size(2400, 6000);
      addTearDown(tester.view.resetPhysicalSize);
    }
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          hiloCalibrationServiceProvider.overrideWith((ref) => service),
          hiloCalibrationReadyProvider.overrideWith((ref) async => ready),
          hiloResearchCountProvider.overrideWith((ref) async => 3),
          // The day's waits never end in a test; stop ends the day.
          hiloAutoProvider.overrideWith(
            (ref) => HiloAutoNotifier(
              service,
              auto: HiloAutoMeasurement(
                service,
                delay: (_) => Completer<void>().future,
              ),
            ),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: home,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump();
  }

  String status(WidgetTester tester) => tester
      .widget<Text>(find.byKey(const ValueKey('hilo-calibration-status')))
      .data!;

  testWidgets(
    'the settings entry opens both calibrations, each on its own page',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(
        tester,
        s,
        ready: false,
        home: const Scaffold(body: HiloCalibrationSettingsTile()),
      );
      await tester.tap(find.byKey(const ValueKey('hilo-calibration-settings')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloCalibrationPage), findsOneWidget);
      expect(find.text('24 h calibration'), findsOneWidget);
      expect(find.text('Standard calibration'), findsOneWidget);
      // The 24 h calibration comes first.
      expect(
        tester.getTopLeft(find.text('24 h calibration')).dy,
        lessThan(tester.getTopLeft(find.text('Standard calibration')).dy),
      );
      await tester.tap(find.byKey(const ValueKey('hilo-hub-standard')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloStandardCalibrationPage), findsOneWidget);
      expect(
        status(tester),
        'Connect your Hilo account, pod and cuff in Connections first.',
      );
      final button = tester.widget<FilledButton>(
        find.byKey(const ValueKey('hilo-calibration-start')),
      );
      expect(button.onPressed, isNull);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('hilo-hub-auto')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloAutoCalibrationPage), findsOneWidget);
      expect(s.starts + s.researchStarts, 0);
    },
  );

  testWidgets('the standard calibration tells each step with its countdown', (
    tester,
  ) async {
    final s = FakeCalibration();
    addTearDown(s.events.close);
    await pump(tester, s);
    expect(status(tester), startsWith('Ready. Takes about 4 min'));
    await tester.tap(find.byKey(const ValueKey('hilo-calibration-start')));
    await settle(tester);
    expect(s.starts, 1);
    expect(find.text('Measurement 1 of 3'), findsOneWidget);
    expect(
      status(tester),
      startsWith('The cuff inflates while the pod measures'),
    );
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, isNotNull);
    s.emit(
      const HiloCalibrationState(
        phase: HiloCalibrationPhase.countdown,
        round: 2,
        secondsRemaining: 7,
      ),
    );
    await settle(tester);
    expect(
      status(tester),
      'Measurement 2 of 3 starts in 7 s. Sit still, arm relaxed.',
    );
    s.emit(
      const HiloCalibrationState(phase: HiloCalibrationPhase.qualityRecording),
    );
    await settle(tester);
    expect(status(tester), startsWith('The pod records your pulse: 30 s left'));
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(s.cancels, 1);
    expect(status(tester), 'Calibration stopped.');
  });

  testWidgets(
    'server attention is not presented as calibrated; unavailable stub cannot start',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s);
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.attention,
          round: 3,
          coachingCode: 15,
        ),
      );
      await settle(tester);
      expect(find.text('Hilo accepted the calibration.'), findsNothing);
      expect(find.text('Hilo response: 15'), findsOneWidget);
      await pump(tester, const UnavailableHiloCalibrationService());
      final button = tester.widget<FilledButton>(
        find.byKey(const ValueKey('hilo-calibration-start')),
      );
      expect(button.onPressed, isNull);
    },
  );

  testWidgets('small screen and large text scroll without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final s = FakeCalibration();
    addTearDown(s.events.close);
    for (final home in const [
      HiloCalibrationPage(),
      HiloAutoCalibrationPage(),
      HiloStandardCalibrationPage(),
    ]) {
      await pump(tester, s, scale: 1.5, home: home);
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.failed,
          problem: HiloCalibrationProblem.invalidCuffData,
        ),
      );
      await settle(tester);
      await tester.drag(find.byType(ListView), const Offset(0, -2000));
      await tester.pump();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('back waits for cancellation cleanup before closing the page', (
    tester,
  ) async {
    final service = FakeCalibration();
    final stopped = Completer<void>();
    service.cancellationWait = stopped.future;
    addTearDown(service.events.close);
    await pump(tester, service, home: const HiloCalibrationPage());
    await tester.tap(find.byKey(const ValueKey('hilo-hub-standard')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('hilo-calibration-start')));
    await settle(tester);
    await tester.pageBack();
    await tester.pump();
    expect(service.cancels, 1);
    expect(find.byType(HiloStandardCalibrationPage), findsOneWidget);
    stopped.complete();
    await tester.pumpAndSettle();
    expect(find.byType(HiloStandardCalibrationPage), findsNothing);
    expect(find.byType(HiloCalibrationPage), findsOneWidget);
  });

  testWidgets(
    'a single 24 h measurement stays on the phone and is not a calibration',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s, home: const HiloAutoCalibrationPage());
      expect(find.text('Stored on this phone: 3'), findsOneWidget);
      expect(
        find.text('Not running. Start it below or measure once.'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
      await settle(tester);
      expect(s.researchStarts, 1);
      expect(s.starts, 0);
      expect(find.text('Measurement 1 of 3'), findsNothing);
      expect(
        find.textContaining('The cuff inflates while the pod measures'),
        findsOneWidget,
      );
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.complete,
          round: 1,
          systolic: 131,
          diastolic: 82,
          research: true,
        ),
      );
      await settle(tester);
      expect(find.text('Saved on this phone.'), findsOneWidget);
      expect(find.text('131/82 mmHg'), findsOneWidget);
      // The standard calibration does not claim it.
      await pump(tester, s);
      expect(status(tester), startsWith('Ready.'));
      expect(find.text('131/82 mmHg'), findsNothing);
    },
  );

  testWidgets(
    'the 24 h calibration starts at once, counts down to the next one and stops',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s, home: const HiloAutoCalibrationPage());
      await tester.tap(
        find.byKey(const ValueKey('hilo-research-series-start')),
      );
      await settle(tester);
      // The first pair starts at once, without a button on the cuff.
      expect(s.researchStarts, 1);
      expect(find.byKey(const ValueKey('hilo-auto-step')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('hilo-research-series-active')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('hilo-research-progress')),
        findsOneWidget,
      );
      // A pair by hand waits while the day runs.
      final now = tester.widget<FilledButton>(
        find.byKey(const ValueKey('hilo-research-start')),
      );
      expect(now.onPressed, isNull);
      // Between measurements the status counts down to the next one.
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.complete,
          round: 1,
          systolic: 128,
          diastolic: 77,
          research: true,
        ),
      );
      await settle(tester);
      final countdown = tester
          .widget<Text>(find.byKey(const ValueKey('hilo-auto-countdown')))
          .data!;
      expect(countdown, matches(RegExp(r'^Next measurement in \d+:\d\d$')));
      await tester.tap(find.byKey(const ValueKey('hilo-research-series-stop')));
      await settle(tester);
      expect(
        find.byKey(const ValueKey('hilo-research-series-start')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('hilo-auto-countdown')), findsNothing);
    },
  );

  testWidgets(
    'the overview shows the countdown, and leaving the day does not stop it',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s, home: const HiloCalibrationPage());
      expect(
        find.text('Pod and cuff every hour, kept on this phone'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('hilo-hub-auto')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('hilo-research-series-start')),
      );
      await settle(tester);
      await tester.pageBack();
      await settle(tester);
      await tester.pumpAndSettle();
      expect(s.cancels, 0);
      expect(find.byType(HiloCalibrationPage), findsOneWidget);
      expect(
        find.textContaining('The cuff inflates while the pod measures'),
        findsOneWidget,
      );
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.complete,
          round: 1,
          research: true,
        ),
      );
      await settle(tester);
      expect(find.textContaining('Next measurement in '), findsOneWidget);
      expect(find.text('Three measurements, sent to Hilo'), findsOneWidget);
    },
  );
}
