import 'dart:async';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/health_connect_provider.dart'
    show BoolToggleNotifier;
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:fjelia/screens/settings/hilo_measure_now_page.dart';
import 'package:fjelia/services/hilo_research_series.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart' show OwnoopDevice;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'hilo_calibration_page_test.dart' show FakeCalibration;

/// "Measure blood pressure": any cuff, typed in, with the wearables chosen
/// measuring along.
void main() {
  const strap = OwnoopDevice(
    id: 'strap',
    name: 'Ownoop',
    family: DeviceFamily.ownoop5,
  );

  Future<AppDatabase> pump(
    WidgetTester tester,
    FakeCalibration service, {
    required HiloDevices devices,
    OwnoopDevice? paired,
    List<String>? syncs,
  }) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1200, 3000);
    addTearDown(tester.view.resetPhysicalSize);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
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
          ownoopPairedProvider.overrideWith((ref) async => paired),
          ownoopOpticalExperimentProvider.overrideWith(
            (_) => BoolToggleNotifier(ownoopOpticalExperimentKey, true),
          ),
          ownoopActionsProvider.overrideWith(
            (ref) => _Actions(ref, syncs ?? []),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: HiloMeasureNowPage(delay: (_) async {}),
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
    expect(syncs, ['strap'], reason: 'its pulse wave comes with a sync');
    final rows = await tester.runAsync(
      () => db.select(db.bpMeasurements).get(),
    );
    expect(rows!.single.systolic, 131);
  });
}

class _Actions extends OwnoopActions {
  _Actions(super.ref, this.syncs);
  final List<String> syncs;
  @override
  Future<void> sync(OwnoopDevice device) async => syncs.add(device.id);
}
