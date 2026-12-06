import 'dart:async';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/hilo_sync_provider.dart';
import 'package:fjelia/screens/settings/hilo_auto_calibration_page.dart';
import 'package:fjelia/screens/settings/hilo_calibration_page.dart';
import 'package:fjelia/screens/settings/hilo_measure_now_page.dart';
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

  /// The first so many research measurements find the devices held by a
  /// sync.
  int busy = 0;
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
    if (busy > 0) {
      busy--;
      emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.failed,
          problem: HiloCalibrationProblem.busy,
          research: true,
        ),
      );
      return;
    }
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

/// Paired devices only; everything else a sync needs is never called.
class FakeBle implements HiloBleService {
  FakeBle({this.pod, this.cuff});
  final String? pod, cuff;
  @override
  Future<String?> getPairedMac() async => pod == null ? null : 'AA';
  @override
  Future<String?> getPairedName() async => pod;
  @override
  Future<String?> getCuffMac() async => cuff == null ? null : 'BB';
  @override
  Future<String?> getCuffName() async => cuff;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  Future<void> pump(
    WidgetTester tester,
    HiloCalibrationService service, {
    HiloDevices devices = (pod: 'Hilo 1234', cuff: 'Hilo Cuff'),
    Widget home = const HiloCalibrationPage(),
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
          hiloDevicesProvider.overrideWith((ref) async => devices),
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

  String text(WidgetTester tester, String key) =>
      tester.widget<Text>(find.byKey(ValueKey(key))).data!;

  testWidgets(
    'the settings entry opens the 24 h measurement and Measure now, both '
    'offline; there is no Hilo cloud calibration',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(
        tester,
        s,
        home: const Scaffold(body: HiloCalibrationSettingsTile()),
      );
      expect(find.text('BP measurement (offline)'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('hilo-calibration-settings')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloCalibrationPage), findsOneWidget);
      expect(find.text('24 h BP measurement (offline)'), findsOneWidget);
      expect(find.text('Measure now (offline)'), findsOneWidget);
      expect(find.byKey(const ValueKey('hilo-devices')), findsOneWidget);
      expect(find.textContaining('Standard calibration'), findsNothing);
      expect(find.textContaining('sent to Hilo'), findsNothing);
      // The 24 h measurement comes first.
      expect(
        tester.getTopLeft(find.text('24 h BP measurement (offline)')).dy,
        lessThan(tester.getTopLeft(find.text('Measure now (offline)')).dy),
      );
      await tester.tap(find.byKey(const ValueKey('hilo-hub-now')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloMeasureNowPage), findsOneWidget);
      expect(find.byKey(const ValueKey('hilo-devices')), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('hilo-hub-auto')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloAutoCalibrationPage), findsOneWidget);
      expect(find.byKey(const ValueKey('hilo-devices')), findsOneWidget);
      expect(s.starts + s.researchStarts, 0);
    },
  );

  testWidgets('each page shows which pod and cuff a measurement pairs', (
    tester,
  ) async {
    final s = FakeCalibration();
    addTearDown(s.events.close);
    for (final home in const [
      HiloCalibrationPage(),
      HiloMeasureNowPage(),
      HiloAutoCalibrationPage(),
    ]) {
      await pump(tester, s, home: home);
      final pod = find.byKey(const ValueKey('hilo-device-pod'));
      final cuff = find.byKey(const ValueKey('hilo-device-cuff'));
      expect(
        find.descendant(of: pod, matching: find.text('Hilo 1234')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: cuff, matching: find.text('Hilo Cuff')),
        findsOneWidget,
      );
      expect(
        find.textContaining(
          'the pod records the pulse wave, the cuff '
          'measures the pressure',
        ),
        findsOneWidget,
      );
    }
  });

  testWidgets('without a cuff nothing can start, and the cuff says so', (
    tester,
  ) async {
    final s = FakeCalibration();
    addTearDown(s.events.close);
    const devices = (pod: 'Hilo 1234', cuff: null);
    await pump(tester, s, devices: devices, home: const HiloMeasureNowPage());
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('hilo-device-cuff')),
        matching: find.text('Not paired'),
      ),
      findsOneWidget,
    );
    expect(
      text(tester, 'hilo-now-idle'),
      'Pair the pod and the cuff in Connections first.',
    );
    final now = tester.widget<FilledButton>(
      find.byKey(const ValueKey('hilo-research-start')),
    );
    expect(now.onPressed, isNull);
    await pump(
      tester,
      s,
      devices: devices,
      home: const HiloAutoCalibrationPage(),
    );
    final day = tester.widget<FilledButton>(
      find.byKey(const ValueKey('hilo-research-series-start')),
    );
    expect(day.onPressed, isNull);
  });

  test(
    'a measurement needs the pod and the cuff, but no Hilo account',
    () async {
      Future<bool> ready(FakeBle ble) async {
        final c = ProviderContainer(
          overrides: [hiloBleServiceProvider.overrideWithValue(ble)],
        );
        addTearDown(c.dispose);
        final sub = c.listen(hiloCalibrationReadyProvider, (_, _) {});
        addTearDown(sub.close);
        return c.read(hiloCalibrationReadyProvider.future);
      }

      expect(await ready(FakeBle(pod: 'Hilo', cuff: 'Cuff')), isTrue);
      expect(await ready(FakeBle(pod: 'Hilo')), isFalse);
      expect(await ready(FakeBle(cuff: 'Cuff')), isFalse);
    },
  );

  testWidgets(
    'Measure now takes one measurement, kept on the phone, and shows it',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s, home: const HiloMeasureNowPage());
      expect(text(tester, 'hilo-now-idle'), 'Ready to measure.');
      expect(find.text('Stored on this phone: 3'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
      await settle(tester);
      expect(s.researchStarts, 1);
      expect(s.starts, 0);
      expect(
        text(tester, 'hilo-now-step'),
        startsWith('The cuff inflates while the pod measures'),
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
      expect(text(tester, 'hilo-now-idle'), 'Saved on this phone.');
      expect(find.text('131/82 mmHg'), findsOneWidget);
    },
  );

  testWidgets('back waits for cancellation cleanup before closing the page', (
    tester,
  ) async {
    final service = FakeCalibration();
    final stopped = Completer<void>();
    service.cancellationWait = stopped.future;
    addTearDown(service.events.close);
    await pump(tester, service);
    await tester.tap(find.byKey(const ValueKey('hilo-hub-now')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await settle(tester);
    await tester.pageBack();
    await tester.pump();
    expect(service.cancels, 1);
    expect(find.byType(HiloMeasureNowPage), findsOneWidget);
    stopped.complete();
    await tester.pumpAndSettle();
    expect(find.byType(HiloMeasureNowPage), findsNothing);
    expect(find.byType(HiloCalibrationPage), findsOneWidget);
  });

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
      HiloMeasureNowPage(),
    ]) {
      await pump(tester, s, scale: 1.5, home: home);
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.failed,
          problem: HiloCalibrationProblem.invalidCuffData,
          research: true,
        ),
      );
      await settle(tester);
      await tester.drag(find.byType(ListView), const Offset(0, -2000));
      await tester.pump();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets(
    'the 24 h measurement starts at once, counts down to the next one and stops',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s, home: const HiloAutoCalibrationPage());
      expect(text(tester, 'hilo-auto-idle'), 'Not running. Start it below.');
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
      expect(
        text(tester, 'hilo-auto-countdown'),
        matches(RegExp(r'^Next measurement in \d+:\d\d$')),
      );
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
    'the overview shows the countdown, leaving the day does not stop it, and '
    'Measure now waits while it runs',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s);
      expect(
        find.text('Pod and cuff every hour for 24 hours, kept on this phone'),
        findsOneWidget,
      );
      expect(
        find.text('One measurement with pod and cuff, kept on this phone'),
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
      await tester.tap(find.byKey(const ValueKey('hilo-hub-now')));
      await tester.pumpAndSettle();
      final now = tester.widget<FilledButton>(
        find.byKey(const ValueKey('hilo-research-start')),
      );
      expect(now.onPressed, isNull);
    },
  );

  testWidgets(
    'Measure now counts down while a sync holds the devices, then measures; '
    'cancel ends the waiting',
    (tester) async {
      final s = FakeCalibration()..busy = 1;
      addTearDown(s.events.close);
      final next = Completer<void>();
      await pump(
        tester,
        s,
        home: HiloMeasureNowPage(delay: (_) => next.future),
      );
      await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
      await settle(tester);
      expect(s.researchStarts, 1);
      expect(
        text(tester, 'hilo-now-wait'),
        matches(
          RegExp(
            r'^Hilo is busy, probably syncing\. Trying again in '
            r'(19|20) s\.$',
          ),
        ),
      );
      expect(find.byKey(const ValueKey('hilo-now-cancel')), findsOneWidget);
      next.complete();
      await settle(tester);
      expect(s.researchStarts, 2);
      expect(find.byKey(const ValueKey('hilo-now-wait')), findsNothing);
      expect(find.byKey(const ValueKey('hilo-now-step')), findsOneWidget);

      final t = FakeCalibration()..busy = 5;
      addTearDown(t.events.close);
      await pump(
        tester,
        t,
        home: HiloMeasureNowPage(delay: (_) => Completer<void>().future),
      );
      await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
      await settle(tester);
      await tester.tap(find.byKey(const ValueKey('hilo-now-cancel')));
      await settle(tester);
      expect(find.byKey(const ValueKey('hilo-now-wait')), findsNothing);
      expect(t.researchStarts, 1);
      expect(t.cancels, 0);
    },
  );
}
