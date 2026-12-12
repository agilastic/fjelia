import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/health_connect_provider.dart'
    show BoolToggleNotifier;
import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart' show OwnoopDevice;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fjelia/screens/settings/other_cuff_calibration_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'hilo_calibration_page_test.dart' show FakeCalibration;

void main() {
  testWidgets(
    'three rounds: the pod records, the typed reading is saved at its time',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final service = FakeCalibration();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            hiloCalibrationServiceProvider.overrideWithValue(service),
            hiloPodReadyProvider.overrideWith((_) async => true),
            ownoopPairedProvider.overrideWith((_) async => null),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: OtherCuffCalibrationPage(delay: (_) async {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (var round = 1; round <= 3; round++) {
        await tester.tap(find.byKey(const ValueKey('other-cuff-start')));
        // The pod's recording, and the database, take their time.
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();
        expect(service.podStarts, round, reason: 'no Hilo cuff needed');
        await tester.enterText(
          find.byKey(const ValueKey('other-cuff-sys')),
          '${120 + round}',
        );
        await tester.enterText(
          find.byKey(const ValueKey('other-cuff-dia')),
          '78',
        );
        await tester.pump();
        await tester.tap(find.byKey(const ValueKey('other-cuff-save')));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();
      }
      expect(find.byKey(const ValueKey('other-cuff-done')), findsOneWidget);
      final rows = await tester.runAsync(
        () => db.select(db.bpMeasurements).get(),
      );
      expect(rows!.map((r) => r.systolic), [121, 122, 123]);
      expect(rows.map((r) => (r.measurementType, r.source)).toSet(), {
        ('MANUAL', 'manual'),
      });
      expect(service.researchStarts, 0);
    },
  );

  testWidgets(
    'with the strap alone: measure at once, save, and the strap syncs',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        ownoopOpticalExperimentKey: true,
      });
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final service = FakeCalibration();
      final syncs = <String>[];
      const strap = OwnoopDevice(
        id: 'strap',
        name: 'Ownoop',
        family: DeviceFamily.ownoop5,
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            hiloCalibrationServiceProvider.overrideWithValue(service),
            hiloPodReadyProvider.overrideWith((_) async => false),
            ownoopPairedProvider.overrideWith((_) async => strap),
            ownoopOpticalExperimentProvider.overrideWith(
              (_) => BoolToggleNotifier(ownoopOpticalExperimentKey, true),
            ),
            ownoopActionsProvider.overrideWith((ref) => _Actions(ref, syncs)),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: OtherCuffCalibrationPage(delay: (_) async {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Measuring along: Ownoop'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('other-cuff-start')));
      await tester.pump();
      expect(service.podStarts, 0, reason: 'no pod');
      expect(find.text('Measure with your cuff now'), findsOneWidget);
      await tester.enterText(
        find.byKey(const ValueKey('other-cuff-sys')),
        '131',
      );
      await tester.enterText(
        find.byKey(const ValueKey('other-cuff-dia')),
        '84',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('other-cuff-save')));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
      final rows = await tester.runAsync(
        () => db.select(db.bpMeasurements).get(),
      );
      expect(rows!.single.systolic, 131);
      expect(syncs, ['strap'], reason: 'its pulse wave comes with a sync');
    },
  );
}

class _Actions extends OwnoopActions {
  _Actions(super.ref, this.syncs);
  final List<String> syncs;
  @override
  Future<void> sync(OwnoopDevice device) async => syncs.add(device.id);
}
