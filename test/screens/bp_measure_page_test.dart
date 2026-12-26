import 'dart:async';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/bp_monitor_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/health_connect_provider.dart'
    show BoolToggleNotifier;
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/hilo_sync_provider.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/providers/omron_ble_provider.dart';
import 'package:fjelia/services/bp_monitor_registry.dart';
import 'package:fjelia/services/omron_ble_service.dart';
import 'package:fjelia/providers/btwop_bp_provider.dart';
import 'package:fjelia/providers/btwop_provider.dart';
import 'package:fjelia/providers/btwop_pulse_schedule_provider.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart'
    show BpValue, OfflineBpScore;
import 'package:fjelia_core/services/btwop_bp_fit.dart' show BtwopBpProgress;
import 'package:fjelia/screens/settings/hilo_measure_now_page.dart';
import 'package:fjelia/services/hilo_research_series.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia_core/services/btwop_device_family.dart';
import 'package:fjelia_core/services/btwop_protocol.dart' show BtwopDevice;
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'hilo_calibration_page_test.dart' show FakeBle, FakeCalibration;

/// "Measure blood pressure": any cuff, typed in, with the wearables chosen
/// measuring along.
void main() {
  const strap = BtwopDevice(
    id: 'strap',
    name: 'WHOOP',
    family: DeviceFamily.btwop5,
  );

  Future<AppDatabase> pump(
    WidgetTester tester,
    FakeCalibration service, {
    required HiloDevices devices,
    BtwopDevice? paired,
    List<String>? syncs,
    List<BpMonitor> monitors = const [],
    OmronBleService? omron,
    bool optical = true,
    BtwopBpProgress? progress,
    List<String>? windows,
    _Cuff? hiloCuff,
    Future<void> Function(Duration)? delay,
  }) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1200, 6000);
    addTearDown(tester.view.resetPhysicalSize);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        // A fresh page each time.
        key: UniqueKey(),
        overrides: [
          databaseProvider.overrideWithValue(db),
          hiloCalibrationServiceProvider.overrideWith((ref) => service),
          hiloDevicesProvider.overrideWith((ref) async => devices),
          hiloResearchCountProvider.overrideWith((ref) async => 0),
          offlineBpProvider.overrideWith((ref) async => OfflineBp.none),
          hiloAutoProvider.overrideWith(
            (ref) => HiloAutoNotifier(
              service,
              auto: HiloAutoMeasurement(
                service,
                delay: (_) => Completer<void>().future,
              ),
            ),
          ),
          btwopPairedProvider.overrideWith((ref) async => paired),
          bpMonitorsProvider.overrideWith((ref) async => monitors),
          btwopBpProgressProvider.overrideWith((ref) async => progress),
          // Windows that never wait: the test sees them start and stop.
          btwopPulseProvider.overrideWith(
            (ref) => BtwopPulseNotifier(
              ref,
              schedule: BtwopPulseSchedule(
                cycle: () async {
                  windows?.add('window');
                  return true;
                },
                delay: (_) => Completer<void>().future,
              ),
            ),
          ),
          if (hiloCuff != null)
            hiloBleServiceProvider.overrideWithValue(hiloCuff),
          if (omron != null) omronBleServiceProvider.overrideWithValue(omron),
          btwopOpticalExperimentProvider.overrideWith(
            (_) => BoolToggleNotifier(btwopOpticalExperimentKey, optical),
          ),
          btwopActionsProvider.overrideWith(
            (ref) => _Actions(ref, syncs ?? []),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: HiloMeasureNowPage(delay: delay ?? (_) async {}),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return db;
  }

  Future<void> enter(WidgetTester tester, int sys, int dia) async {
    await tester.enterText(
      find.byKey(const ValueKey('bp-measure-sys')),
      '$sys',
    );
    await tester.enterText(
      find.byKey(const ValueKey('bp-measure-dia')),
      '$dia',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('bp-measure-save')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }

  testWidgets('no description of measuring pod and cuff twice: the page '
      'says each choice\'s rounds itself', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    await pump(tester, service, devices: (pod: 'Hilo 1234', cuff: 'Hilo Cuff'));
    expect(find.textContaining('measure together twice'), findsNothing);
    expect(find.textContaining('a minute apart'), findsNothing);
  });

  testWidgets('another cuff with the pod along: three rounds, typed in', (
    tester,
  ) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final db = await pump(
      tester,
      service,
      devices: (pod: 'Hilo 1234', cuff: 'Hilo Cuff'),
    );
    await tester.tap(find.text('Other cuff (type in)'));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    for (var round = 1; round <= 3; round++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
      expect(service.podStarts, round, reason: 'the pod alone records');
      expect(find.byKey(const ValueKey('bp-measure-now')), findsOneWidget);
      await enter(tester, 120 + round, 78);
    }
    final rows = await tester.runAsync(
      () => db.select(db.bpMeasurements).get(),
    );
    expect(rows!.map((r) => r.systolic), [121, 122, 123]);
    expect(rows.map((r) => (r.measurementType, r.source)).toSet(), {
      ('MANUAL', 'manual'),
    });
    expect(service.researchStarts, 0, reason: 'the Hilo cuff stays out');
    expect(find.byKey(const ValueKey('hilo-now-average')), findsOneWidget);
  });

  testWidgets('another cuff with only the strap: measure at once, it syncs', (
    tester,
  ) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final syncs = <String>[];
    final db = await pump(
      tester,
      service,
      devices: (pod: null, cuff: null),
      paired: strap,
      syncs: syncs,
    );
    expect(find.byKey(const ValueKey('bp-measure-pod')), findsNothing);
    expect(find.byKey(const ValueKey('bp-measure-strap')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.pump();
    expect(find.byKey(const ValueKey('bp-measure-now')), findsOneWidget);
    await enter(tester, 131, 84);
    expect(service.podStarts, 0);
    // Before the first round (the strap takes its optical data on), and
    // after it (its pulse wave comes with that sync).
    expect(syncs, ['strap', 'strap']);
    final rows = await tester.runAsync(
      () => db.select(db.bpMeasurements).get(),
    );
    expect(rows!.single.systolic, 131);
  });

  testWidgets('the optical data the page switched on go off after it', (
    tester,
  ) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final syncs = <String>[];
    await pump(
      tester,
      service,
      devices: (pod: null, cuff: null),
      paired: strap,
      syncs: syncs,
      optical: false,
    );
    final scope = ProviderScope.containerOf(
      tester.element(find.byType(HiloMeasureNowPage)),
    );
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(scope.read(btwopOpticalExperimentProvider), isTrue);
    // A cuff with the strap along calibrates it: three rounds.
    for (var round = 1; round <= 3; round++) {
      await enter(tester, 130 + round, 84);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }
    // Once before the first round, so the strap records it too, and after
    // each round.
    expect(syncs, [
      'strap',
      'strap',
      'strap',
      'strap',
    ], reason: 'synced while on');
    expect(scope.read(btwopOpticalExperimentProvider), isFalse);
  });

  testWidgets('after a run with the strap, the calibration says what is '
      'still needed', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    await pump(
      tester,
      service,
      devices: (pod: null, cuff: null),
      paired: strap,
      progress: const BtwopBpProgress(
        teacherPairs: 3,
        cuffPairs: 3,
        checks: 0,
        showable: false,
        cuffTaught: false,
      ),
    );
    expect(find.byKey(const ValueKey('bp-btwop-calibration')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    for (var round = 1; round <= 3; round++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
      await enter(tester, 120 + round, 80);
    }
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hilo-now-average')), findsOneWidget);
    expect(
      // Checks on three days: the level now, then each day once.
      find.text('3 more measurements with cuff and strap, each on its own day'),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('bp-btwop-teacher')),
      findsOneWidget,
      reason: '3 of 8 bracelet pairs',
    );
  });

  testWidgets('a strap without a Hilo bracelet: only the measurements with '
      'cuff and strap, no bracelet pairs', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    await pump(
      tester,
      service,
      devices: (pod: null, cuff: null),
      paired: strap,
      progress: const BtwopBpProgress(
        teacherPairs: 0,
        cuffPairs: 3,
        checks: 0,
        showable: false,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    for (var round = 1; round <= 3; round++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
      await enter(tester, 120 + round, 80);
    }
    await tester.pumpAndSettle();
    expect(
      find.text('3 more measurements with cuff and strap, each on its own day'),
      findsOneWidget,
      reason: 'two to teach the remaining five pairs, one to check',
    );
    expect(find.byKey(const ValueKey('bp-btwop-teacher')), findsNothing);
  });

  testWidgets('a checked strap no closer than the cuff mean says so, with '
      'both errors', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    await pump(
      tester,
      service,
      devices: (pod: null, cuff: null),
      paired: strap,
      progress: const BtwopBpProgress(
        teacherPairs: 40,
        cuffPairs: 10,
        checks: 7,
        showable: false,
        score: OfflineBpScore(
          count: 7,
          estimate: BpValue(9, 6),
          baseline: BpValue(7, 5),
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    for (var round = 1; round <= 3; round++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
      await enter(tester, 120 + round, 80);
    }
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('bp-btwop-not-better')), findsOneWidget);
    expect(
      find.text(
        "Off by 9/6 mmHg on average in 7 checks; your cuff's mean alone: "
        '7/5 mmHg.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('shown on but saved off: the strap still gets its optical data '
      'before round one', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final syncs = <String>[];
    // The switch shows on (optical: true) but nothing is saved: what the
    // strap's sync goes by is off.
    await pump(
      tester,
      service,
      devices: (pod: null, cuff: null),
      paired: strap,
      syncs: syncs,
    );
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(btwopOpticalExperimentKey), isNull);
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(prefs.getBool(btwopOpticalExperimentKey), isTrue);
    expect(syncs, ['strap'], reason: 'synced before the first round');
  });

  testWidgets('an Omron with the pod along: the reading is fetched, three '
      'rounds', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final monitor = _Monitor();
    final db = await pump(
      tester,
      service,
      devices: (pod: 'Hilo 1234', cuff: null),
      monitors: const [
        BpMonitor(
          kind: 'memory',
          id: '11:22',
          name: 'BLESmart_0000',
          model: 'HEM-7600T',
        ),
      ],
      omron: monitor,
    );
    // The monitor is the cuff chosen by default without the Hilo cuff.
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    for (var round = 1; round <= 3; round++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
      expect(find.text('Measurement $round of 3'), findsOneWidget);
      expect(find.text('Measure with BLESmart_0000 now'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('bp-measure-fetch')));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }
    expect(monitor.reads, 3);
    expect(service.podStarts, 3);
    final rows = await tester.runAsync(
      () => db.select(db.bpMeasurements).get(),
    );
    expect(rows!.map((r) => r.systolic), [125, 126, 127]);
    expect(rows.map((r) => r.measurementType).toSet(), {'OMRON'});
  });

  testWidgets('Hilo cuff, pod and strap: the wearables first, then the cuff, '
      'paired by the time the pod recorded', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final order = <String>[];
    service.events.stream.listen((s) {
      if (s.phase == HiloCalibrationPhase.complete) order.add('pod');
    });
    final cuff = _Cuff(order);
    final db = await pump(
      tester,
      service,
      devices: (pod: 'Hilo 1234', cuff: 'Hilo Cuff'),
      paired: strap,
      hiloCuff: cuff,
    );
    expect(
      find.textContaining('First Hilo 1234 + WHOOP at rest, then the cuff'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    for (var round = 1; round <= 3; round++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
      expect(
        find.byKey(const ValueKey('bp-measure-cuff-running')),
        findsOneWidget,
      );
      cuff.answer.complete((
        systolic: 120 + round,
        diastolic: 80,
        heartRate: 60,
      ));
      cuff.answer = Completer();
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(order, ['pod', 'cuff', 'pod', 'cuff', 'pod', 'cuff']);
    expect(service.researchStarts, 0, reason: 'never both at once');
    final rows = await tester.runAsync(
      () => db.select(db.bpMeasurements).get(),
    );
    expect(rows!.map((r) => r.systolic), [121, 122, 123]);
    // Kept by itself, the pod's estimate still finds it.
    final others = await tester.runAsync(
      () => otherCuffReadings(db, DateTime.now()),
    );
    expect(others, hasLength(3));
  });

  testWidgets('without the strap, pod and Hilo cuff measure together', (
    tester,
  ) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    await pump(
      tester,
      service,
      devices: (pod: 'Hilo 1234', cuff: 'Hilo Cuff'),
      paired: strap,
    );
    await tester.tap(find.byKey(const ValueKey('bp-measure-strap')));
    await tester.pump();
    expect(find.byKey(const ValueKey('bp-measure-order')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.pump();
    expect(service.researchStarts, 1);
    expect(service.podStarts, 0);
  });

  testWidgets('strap and cuff only: the strap records at rest first, and a '
      'cuff without a reading says so', (tester) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    final order = <String>[];
    final cuff = _Cuff(order);
    final quiet = Completer<void>();
    final waits = <Duration>[];
    await pump(
      tester,
      service,
      devices: (pod: null, cuff: 'Hilo Cuff'),
      paired: strap,
      hiloCuff: cuff,
      delay: (d) {
        waits.add(d);
        return quiet.future;
      },
    );
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(waits, [strapQuiet]);
    expect(find.byKey(const ValueKey('bp-measure-quiet')), findsOneWidget);
    expect(order, isEmpty);
    quiet.complete();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(order, ['cuff']);
    cuff.answer.completeError(StateError('Cuff not found'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    expect(find.textContaining('The cuff gave no reading'), findsOneWidget);
  });

  testWidgets('one device alone measures once: the pod, or a cuff', (
    tester,
  ) async {
    final service = FakeCalibration();
    addTearDown(service.events.close);
    await pump(tester, service, devices: (pod: 'Hilo 1234', cuff: null));
    await tester.tap(find.byKey(const ValueKey('bp-measure-cuff-none')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(service.podStarts, 1, reason: 'one recording, nothing to calibrate');
    expect(find.byKey(const ValueKey('bp-measure-now')), findsNothing);

    // A cuff alone (typed in, no wearable): one reading.
    final s2 = FakeCalibration();
    addTearDown(s2.events.close);
    final db = await pump(tester, s2, devices: (pod: null, cuff: null));
    await tester.tap(find.byKey(const ValueKey('hilo-research-start')));
    await tester.pump();
    expect(find.text('Measurement 1 of 1'), findsOneWidget);
    await enter(tester, 128, 80);
    final rows = await tester.runAsync(
      () => db.select(db.bpMeasurements).get(),
    );
    expect(rows!.single.systolic, 128);
  });
}

class _Cuff extends FakeBle {
  _Cuff(this.order) : super(cuff: 'Hilo Cuff');
  final List<String> order;
  var answer = Completer<({int systolic, int diastolic, int heartRate})>();
  @override
  Future<({int diastolic, int heartRate, int systolic})>
  triggerCuffMeasurement() {
    order.add('cuff');
    return answer.future;
  }
}

class _Monitor extends OmronBleService {
  int reads = 0;
  @override
  Future<List<OmronBpRecord>> readRecords({
    required String deviceId,
    String? model,
    required bool authorizeFirstPairing,
    void Function(String status)? onStatus,
  }) async {
    reads++;
    return [
      // An old reading, and the one just taken.
      OmronBpRecord(
        measuredAt: DateTime(2026, 1, 1),
        systolic: 150,
        diastolic: 90,
        heartRate: 70,
      ),
      OmronBpRecord(
        measuredAt: DateTime.now(),
        systolic: 124 + reads,
        diastolic: 79,
        heartRate: 61,
      ),
    ];
  }
}

class _Actions extends BtwopActions {
  _Actions(super.ref, this.syncs);
  final List<String> syncs;
  @override
  Future<void> sync(BtwopDevice device) async => syncs.add(device.id);
}
