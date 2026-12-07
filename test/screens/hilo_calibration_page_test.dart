import 'dart:async';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/hilo_sync_provider.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia/screens/bloodpressure/offline_bp_change_test_page.dart';
import 'package:fjelia/screens/settings/hilo_auto_calibration_page.dart';
import 'package:fjelia/screens/settings/hilo_calibration_page.dart';
import 'package:fjelia/screens/settings/hilo_measure_now_page.dart';
import 'package:fjelia/services/hilo_research_series.dart';
import 'package:fjelia/services/offline_bp_calibration_store.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeCalibration implements HiloCalibrationService {
  var state = const HiloCalibrationState();
  Future<void>? cancellationWait;
  final events = StreamController<HiloCalibrationState>.broadcast();
  int starts = 0, researchStarts = 0, cancels = 0;

  /// The first so many research measurements find the devices held by a
  /// sync.
  int busy = 0;

  /// Research measurements run until the test completes one of these with
  /// the cuff's reading, as the real service's do; otherwise they return
  /// while measuring.
  bool finish = false;
  final pending = <Completer<(int, int)>>[];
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
    if (!finish) return;
    final done = Completer<(int, int)>();
    pending.add(done);
    final (systolic, diastolic) = await done.future;
    emit(
      HiloCalibrationState(
        phase: HiloCalibrationPhase.complete,
        round: 1,
        systolic: systolic,
        diastolic: diastolic,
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
    OfflineBp bp = OfflineBp.none,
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
          offlineBpProvider.overrideWith((ref) async => bp),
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
    'the settings entry shows the offline calibration and the devices; its '
    'buttons open Measure now and the 24 h measurement; there is no Hilo '
    'cloud calibration',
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
      expect(
        find.byKey(const ValueKey('offline-bp-calibration')),
        findsOneWidget,
      );
      expect(find.text('Not calibrated yet.'), findsOneWidget);
      expect(find.byKey(const ValueKey('hilo-devices')), findsOneWidget);
      expect(find.byKey(const ValueKey('hilo-hub-now')), findsNothing);
      expect(find.textContaining('Standard calibration'), findsNothing);
      expect(find.textContaining('sent to Hilo'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('offline-bp-measure-now')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloMeasureNowPage), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('offline-bp-24h')));
      await tester.pumpAndSettle();
      expect(find.byType(HiloAutoCalibrationPage), findsOneWidget);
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
    'Measure now takes two measurements a minute apart, kept on the phone, '
    'and shows them with their average',
    (tester) async {
      final s = FakeCalibration()..finish = true;
      addTearDown(s.events.close);
      final pause = Completer<void>();
      final waits = <Duration>[];
      await pump(
        tester,
        s,
        home: HiloMeasureNowPage(
          delay: (d) {
            waits.add(d);
            return d == hiloMeasurePause
                ? pause.future
                : Completer<void>().future;
          },
        ),
      );
      expect(text(tester, 'hilo-now-idle'), 'Ready to measure.');
      expect(find.text('Stored on this phone: 3'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
      await settle(tester);
      expect(s.researchStarts, 1);
      expect(s.starts, 0);
      expect(text(tester, 'hilo-now-round'), 'Measurement 1 of 2');
      expect(
        text(tester, 'hilo-now-step'),
        startsWith('The cuff inflates while the pod measures'),
      );

      s.pending.last.complete((131, 82));
      await settle(tester);
      // A minute's rest before the second, counted down.
      expect(waits, [hiloMeasurePause]);
      expect(
        text(tester, 'hilo-now-pause'),
        matches(
          RegExp(
            r'^Second measurement in (59|60) s\. Sit still, arm '
            r'relaxed\.$',
          ),
        ),
      );
      expect(text(tester, 'hilo-now-results'), '131/82 mmHg');
      expect(find.byKey(const ValueKey('hilo-now-cancel')), findsOneWidget);
      expect(s.researchStarts, 1);

      pause.complete();
      await settle(tester);
      expect(s.researchStarts, 2);
      expect(text(tester, 'hilo-now-round'), 'Measurement 2 of 2');
      s.pending.last.complete((127, 80));
      await settle(tester);
      expect(text(tester, 'hilo-now-idle'), 'Saved on this phone.');
      expect(text(tester, 'hilo-now-results'), '131/82 · 127/80 mmHg');
      expect(text(tester, 'hilo-now-average'), 'Average 129/81 mmHg');
      final again = tester.widget<FilledButton>(
        find.byKey(const ValueKey('hilo-research-start')),
      );
      expect(again.onPressed, isNotNull);
    },
  );

  testWidgets(
    'the change test measures at rest, waits out the wall sit, measures '
    'again and keeps when both started',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final s = FakeCalibration()..finish = true;
      addTearDown(s.events.close);
      final sit = Completer<void>();
      final waits = <Duration>[];
      await pump(
        tester,
        s,
        home: OfflineBpChangeTestPage(
          delay: (d) {
            waits.add(d);
            return d == offlineBpWallSit
                ? sit.future
                : Completer<void>().future;
          },
        ),
      );
      expect(text(tester, 'change-test-step'), 'Ready to measure.');
      expect(
        find.textContaining('Skip it with high blood pressure'),
        findsOneWidget,
      );
      final before = DateTime.now();
      await tester.tap(find.byKey(const ValueKey('change-test-start')));
      await settle(tester);
      expect(s.researchStarts, 1);
      expect(text(tester, 'change-test-step'), 'Measuring at rest…');

      s.pending.last.complete((121, 79));
      await settle(tester);
      expect(waits, [offlineBpWallSit]);
      expect(
        text(tester, 'change-test-step'),
        startsWith('Wall sit: back against the wall, knees bent.'),
      );
      expect(text(tester, 'change-test-readings'), '121/79 mmHg');
      expect(s.researchStarts, 1);

      sit.complete();
      await settle(tester);
      expect(s.researchStarts, 2);
      expect(
        text(tester, 'change-test-step'),
        'Sit down, arm still: measuring right away…',
      );
      s.pending.last.complete((140, 90));
      for (var i = 0; i < 5; i++) {
        await settle(tester);
      }
      expect(text(tester, 'change-test-step'), 'Saved on this phone.');
      expect(text(tester, 'change-test-readings'), '121/79 → 140/90 mmHg');
      expect(text(tester, 'change-test-cuff'), 'Cuff +19/+11 mmHg');
      // No estimate yet: the archive is not computed again in a test.
      expect(
        text(tester, 'change-test-result'),
        startsWith("The offline estimate's change appears"),
      );
      final marks = await const OfflineBpCalibrationStore().changeMarks();
      expect(marks, hasLength(1));
      expect(marks.single.rest.isBefore(before), isFalse);
      expect(marks.single.raised.isAfter(marks.single.rest), isTrue);
    },
  );

  testWidgets(
    'cancel in the pause keeps the first measurement and takes no second',
    (tester) async {
      final s = FakeCalibration()..finish = true;
      addTearDown(s.events.close);
      final pause = Completer<void>();
      await pump(
        tester,
        s,
        home: HiloMeasureNowPage(
          delay: (d) =>
              d == hiloMeasurePause ? pause.future : Completer<void>().future,
        ),
      );
      await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
      await settle(tester);
      s.pending.last.complete((131, 82));
      await settle(tester);
      await tester.tap(find.byKey(const ValueKey('hilo-now-cancel')));
      await settle(tester);
      expect(find.byKey(const ValueKey('hilo-now-pause')), findsNothing);
      expect(s.cancels, 0);
      pause.complete();
      await settle(tester);
      expect(s.researchStarts, 1);
      expect(text(tester, 'hilo-now-results'), '131/82 mmHg');
      expect(find.byKey(const ValueKey('hilo-now-average')), findsNothing);
    },
  );

  testWidgets('a failed first measurement takes no second', (tester) async {
    final s = FakeCalibration()..finish = true;
    addTearDown(s.events.close);
    final waits = <Duration>[];
    await pump(
      tester,
      s,
      home: HiloMeasureNowPage(
        delay: (d) {
          waits.add(d);
          return Completer<void>().future;
        },
      ),
    );
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await settle(tester);
    // The pod's signal was poor: the service ends the run as failed.
    s.pending.removeLast();
    s.emit(
      const HiloCalibrationState(
        phase: HiloCalibrationPhase.failed,
        problem: HiloCalibrationProblem.signalQuality,
        research: true,
      ),
    );
    await settle(tester);
    expect(waits, isEmpty);
    expect(s.researchStarts, 1);
    expect(find.byKey(const ValueKey('hilo-now-results')), findsNothing);
  });

  testWidgets('back waits for cancellation cleanup before closing the page', (
    tester,
  ) async {
    final service = FakeCalibration();
    final stopped = Completer<void>();
    service.cancellationWait = stopped.future;
    addTearDown(service.events.close);
    await pump(tester, service);
    await tester.tap(find.byKey(const ValueKey('offline-bp-measure-now')));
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
    'leaving the 24 h measurement does not stop it, and Measure now waits '
    'while it runs',
    (tester) async {
      final s = FakeCalibration();
      addTearDown(s.events.close);
      await pump(tester, s);
      await tester.tap(find.byKey(const ValueKey('offline-bp-24h')));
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
      s.emit(
        const HiloCalibrationState(
          phase: HiloCalibrationPhase.complete,
          round: 1,
          research: true,
        ),
      );
      await settle(tester);
      await tester.tap(find.byKey(const ValueKey('offline-bp-measure-now')));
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
