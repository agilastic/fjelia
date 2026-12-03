import 'dart:async';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/screens/settings/hilo_calibration_page.dart';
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
  /// The list builds its last card lazily, so its length is known only
  /// once it is reached: drag to the end until the target is on screen.
  Future<void> scrollTo(WidgetTester tester, Finder target) async {
    for (var i = 0; i < 5; i++) {
      await tester.pumpAndSettle();
      if (tester.getRect(target).bottom <= 600) return;
      await tester.drag(find.byType(ListView), const Offset(0, -400));
    }
  }

  Future<void> pump(
    WidgetTester tester,
    HiloCalibrationService service, {
    bool ready = true,
    bool tile = false,
    double scale = 1,
  }) async {
    // Both cards on one screen, unless a test chose its own size.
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
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: tile
              ? const Scaffold(body: HiloCalibrationSettingsTile())
              : const HiloCalibrationPage(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets(
    'settings entry pushes a separate calibration page and shows prerequisites',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s, ready: false, tile: true);
      await tester.tap(find.byKey(const ValueKey('hilo-calibration-settings')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloCalibrationPage), findsOneWidget);
      expect(
        find.text(
          'Connect your Hilo account, pod and cuff in Connections first.',
        ),
        findsOneWidget,
      );
      final button = tester.widget<FilledButton>(
        find.byKey(const ValueKey('hilo-calibration-start')),
      );
      expect(button.onPressed, isNull);
      expect(s.starts, 0);
    },
  );
  testWidgets('start, progress and cancellation stay on the page', (
    tester,
  ) async {
    final s = FakeCalibration();
    addTearDown(s.events.close);
    await pump(tester, s);
    await tester.ensureVisible(
      find.byKey(const ValueKey('hilo-calibration-start')),
    );
    await tester.tap(find.byKey(const ValueKey('hilo-calibration-start')));
    await tester.pump();
    await tester.pump();
    expect(s.starts, 1);
    expect(find.text('Measurement 1 of 3'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await tester.ensureVisible(find.text('Cancel'));
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    await tester.pump();
    expect(s.cancels, 1);
    expect(find.text('Calibration stopped.'), findsOneWidget);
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
      await tester.pump();
      await tester.pump();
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
    await pump(tester, s, scale: 1.5);
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    s.emit(
      const HiloCalibrationState(
        phase: HiloCalibrationPhase.failed,
        problem: HiloCalibrationProblem.invalidCuffData,
      ),
    );
    await tester.pump();
    await tester.pump();
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('hilo-calibration-start')),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('back waits for cancellation cleanup before closing the page', (
    tester,
  ) async {
    final service = FakeCalibration();
    final stopped = Completer<void>();
    service.cancellationWait = stopped.future;
    addTearDown(service.events.close);
    await pump(tester, service, tile: true);
    await tester.tap(find.byKey(const ValueKey('hilo-calibration-settings')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.byKey(const ValueKey('hilo-calibration-start')),
    );
    await tester.tap(find.byKey(const ValueKey('hilo-calibration-start')));
    await tester.pump();
    await tester.pump();
    await tester.pageBack();
    await tester.pump();
    expect(service.cancels, 1);
    expect(find.byType(HiloCalibrationPage), findsOneWidget);
    stopped.complete();
    await tester.pumpAndSettle();
    expect(find.byType(HiloCalibrationPage), findsNothing);
  });
  testWidgets(
    'a research measurement stays on the phone and is not a calibration round',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s);
      expect(find.text('Stored on this phone: 3'), findsOneWidget);
      final start = find.byKey(const ValueKey('hilo-research-start'));
      await scrollTo(tester, start);
      await tester.tap(start);
      await tester.pump();
      await tester.pump();
      expect(s.researchStarts, 1);
      expect(s.starts, 0);
      expect(find.text('Measurement 1 of 3'), findsNothing);
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.complete,
          round: 1,
          systolic: 131,
          diastolic: 82,
          research: true,
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.text('Saved on this phone.'), findsOneWidget);
      expect(find.text('131/82 mmHg'), findsOneWidget);
      expect(find.text('Hilo accepted the calibration.'), findsNothing);
    },
  );
  testWidgets('a day of automatic measurements starts and can be stopped', (
    tester,
  ) async {
    final s = FakeCalibration();
    addTearDown(s.events.close);
    await pump(tester, s);
    final start = find.byKey(const ValueKey('hilo-research-series-start'));
    await scrollTo(tester, start);
    await tester.tap(start);
    await tester.pump();
    await tester.pump();
    // The first pair starts at once, without a button on the cuff.
    expect(s.researchStarts, 1);
    expect(
      find.byKey(const ValueKey('hilo-research-series-active')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('hilo-research-progress')), findsOneWidget);
    // A pair by hand waits while the day runs.
    final now = tester.widget<FilledButton>(
      find.byKey(const ValueKey('hilo-research-start')),
    );
    expect(now.onPressed, isNull);
    // A measurement is under way, its progress bar never settles.
    final stop = find.byKey(const ValueKey('hilo-research-series-stop'));
    await tester.ensureVisible(stop);
    await tester.pump();
    await tester.tap(stop);
    await tester.pump();
    await tester.pump();
    expect(s.cancels, 1);
    expect(start, findsOneWidget);
  });
}
