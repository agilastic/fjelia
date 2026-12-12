import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/screens/settings/other_cuff_calibration_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'hilo_calibration_page_test.dart' show FakeCalibration;

void main() {
  testWidgets(
    'three rounds: the pod records, the typed reading is saved at its time',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final service = FakeCalibration();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            hiloCalibrationServiceProvider.overrideWithValue(service),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: OtherCuffCalibrationPage(delay: (_) async {}),
          ),
        ),
      );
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
}
