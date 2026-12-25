import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/hr_zones_provider.dart';
import 'package:fjelia/providers/lt1_drift_provider.dart';
import 'package:fjelia/providers/planner_providers.dart';
import 'package:fjelia/providers/threshold_overview_provider.dart';
import 'package:fjelia/screens/activities/threshold_overview_section.dart';
import 'package:fjelia/services/threshold_choice_store.dart';
import 'package:fjelia_views/fjelia_views.dart' show refreshTrainedFitness;

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    // COROS reported 165 bpm at 4:30 /km; nothing else is known.
    FlutterSecureStorage.setMockInitialValues({
      'device_thresholds_v1': jsonEncode({
        'coros': {
          'source': 'coros',
          'date': DateTime.now()
              .subtract(const Duration(days: 3))
              .toIso8601String(),
          'lt2': 165,
          'lt2Pace': 270,
        },
      }),
    });
    db = AppDatabase(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    // Keeps the auto-disposed overview alive between reads, as a screen does.
    container.listen(thresholdOverviewProvider, (_, _) {});
  });
  tearDown(() async {
    container.dispose();
    await db.close();
  });

  Future<void> trained(String kind, int bpm) => db.customStatement(
    'INSERT INTO trained_thresholds VALUES (?, ?, ?, ?, ?, ?, ?)',
    [
      kind,
      bpm,
      bpm - 4,
      bpm + 4,
      12,
      DateTime.now().millisecondsSinceEpoch,
      kind == 'lt2' ? 285 : null,
    ],
  );

  test('what the training shows comes first; an LT2 below the one in use '
      'is no news', () async {
    await refreshTrainedFitness(db);
    await trained('lt1', 143);
    await trained('lt2', 169);
    ThresholdRow row(ThresholdOverview o, ThresholdKind kind) =>
        o.rows.firstWhere((r) => r.kind == kind);
    final o = await container.read(thresholdOverviewProvider.future);
    expect(row(o, ThresholdKind.lt1).proposal!.source, 'training');
    final lt2 = row(o, ThresholdKind.lt2).proposal!;
    expect((lt2.source, lt2.value, lt2.paceSecPerKm), ('training', 169, 285));
    expect(lt2.sessions, 12);

    await container
        .read(athleteThresholdsServiceProvider)
        .save(const AthleteThresholdsCompanion(thresholdHrBpm: Value(174)));
    container.invalidate(thresholdOverviewProvider);
    final after = await container.read(thresholdOverviewProvider.future);
    expect(
      row(
        after,
        ThresholdKind.lt2,
      ).candidates.where((c) => c.source == 'training'),
      isEmpty,
    );
  });

  test('a run too easy, or drifting, sets no LT1', () async {
    await refreshTrainedFitness(db);
    await trained('lt1', 143);
    Future<ActivityRecord> run(String id, double bpm, double rise) async {
      final start = DateTime.now().subtract(const Duration(days: 1));
      await db
          .into(db.activityRecords)
          .insert(
            ActivityRecordsCompanion.insert(
              activityId: id,
              name: id,
              type: 'running',
              startDate: start,
              durationSeconds: 3600,
              metricsJson: Value(
                jsonEncode([
                  for (var t = 0; t < 3600; t += 5)
                    {'d': t * 3.0, 'spd': 3.0, 'hr': bpm + rise * t / 3600},
                ]),
              ),
            ),
          );
      return (await db.activityWithoutSeries(id))!;
    }

    final test = container.read(lt1DriftProvider.notifier);
    expect(await test.calculate(await run('jog', 122, 0)), contains('139'));
    expect(await test.calculate(await run('race', 150, 40)), contains('%'));
    expect(await db.select(db.thresholdRecords).get(), isEmpty);
    expect(await test.calculate(await run('fits', 142, 2)), isNull);
  });

  test('a COROS threshold is proposed and applied on confirmation', () async {
    final overview = await container.read(thresholdOverviewProvider.future);
    final lt2 = overview.rows.firstWhere((r) => r.kind == ThresholdKind.lt2);
    expect(lt2.inUse, isNull);
    expect(lt2.proposal!.source, 'coros');
    // LT1 falls back to the max-HR formula only when nothing else exists.
    final lt1 = overview.rows.firstWhere((r) => r.kind == ThresholdKind.lt1);
    expect(lt1.candidates.where((c) => c.source == 'coros'), isEmpty);

    await container.read(thresholdActionsProvider).apply(lt2.proposal!);

    final saved = await container.read(athleteThresholdsServiceProvider).get();
    expect(saved!.thresholdHrBpm, 165);
    expect(1000 / saved.thresholdPaceMps!, closeTo(270, 0.5));
    // Zones were rebuilt on the new LTHR and Garmin sync won't undo them.
    // Zone 5 starts at the new LTHR.
    expect(container.read(hrZonesProvider).running.bounds.last, 165);
    expect(
      runZonesFollowDevice(await const ThresholdChoiceStore().applied()),
      isFalse,
    );
    final after = await container.read(thresholdOverviewProvider.future);
    expect(
      after.rows.firstWhere((r) => r.kind == ThresholdKind.lt2).proposal,
      isNull,
    );
  });

  test('applying LT2 keeps an LT1 the athlete applied', () async {
    final actions = container.read(thresholdActionsProvider);
    await actions.apply(
      const ThresholdCandidate(
        kind: ThresholdKind.lt1,
        source: 'dfa',
        value: 142,
      ),
    );
    expect(container.read(hrZonesProvider).running.bounds[2], 142);
    final overview = await container.read(thresholdOverviewProvider.future);
    await actions.apply(
      overview.rows.firstWhere((r) => r.kind == ThresholdKind.lt2).proposal!,
    );
    final bounds = container.read(hrZonesProvider).running.bounds;
    expect(bounds[2], 142);
    expect(bounds[4], 165);
  });

  test('keeping the current value hides the proposal', () async {
    final overview = await container.read(thresholdOverviewProvider.future);
    final proposal = overview.rows
        .firstWhere((r) => r.kind == ThresholdKind.lt2)
        .proposal!;
    await container.read(thresholdActionsProvider).keep(proposal);
    final after = await container.read(thresholdOverviewProvider.future);
    expect(
      after.rows.firstWhere((r) => r.kind == ThresholdKind.lt2).proposal,
      isNull,
    );
    expect(
      await container.read(athleteThresholdsServiceProvider).get(),
      isNull,
    );
  });

  testWidgets('the overview shows the proposal with its source', (
    tester,
  ) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(child: ThresholdOverviewSection()),
          ),
        ),
      ),
    );
    // Real async work (database, storage); the loading bar never settles.
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    expect(
      find.textContaining('Suggested: 165 bpm · 4:30 /km'),
      findsOneWidget,
    );
    expect(find.text('Apply'), findsWidgets);
    expect(find.text('Keep current'), findsWidgets);
  });
}
