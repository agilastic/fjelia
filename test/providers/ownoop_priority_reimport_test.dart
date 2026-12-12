import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/ownoop_directory_provider.dart';
import 'package:fjelia/providers/source_priority_provider.dart';
import 'package:fjelia/services/ownoop_history_store.dart';
import 'package:fjelia/services/source_priority_service.dart'
    show priorityForGroup;
import 'package:fjelia/widgets/health_monitor_grid.dart';
import 'package:fjelia/widgets/metric_card.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/l10n/metric_text.dart';
import 'package:fjelia_core/models/health_metric.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/ownoop_archive.dart';

/// The strap's own sleep follows the data priority: when it moves to the top
/// its night shows, when another device moves above it that one's does, and
/// the strap's archive is never touched by any of it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late Directory root;
  final bed = DateTime.utc(2026, 12, 10, 23);
  final wake = bed.add(const Duration(hours: 7)).toLocal();
  final wakeDay = DateTime(wake.year, wake.month, wake.day);

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(
      NativeDatabase.memory(),
      metricPriorityReader: priorityForGroup,
    );
    root = await Directory.systemTemp.createTemp('ownoop-prio-');
  });
  tearDown(() async {
    await db.close();
    await root.delete(recursive: true);
  });

  ProviderContainer container(Directory archive) {
    final c = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        ownoopDirectoryProvider.overrideWithValue(() async => archive),
        savedEcgSleepSummaryBackfillProvider.overrideWith((_) async {}),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  Future<void> garminNight() => db.upsertSleep(
    SleepRecordsCompanion(
      date: Value(wakeDay),
      totalSleepSeconds: const Value(400 * 60),
      deepSleepSeconds: const Value(80 * 60),
      remSleepSeconds: const Value(90 * 60),
      lightSleepSeconds: const Value(230 * 60),
      awakeSleepSeconds: const Value(0),
      sleepStart: Value(bed),
      sleepEnd: Value(bed.add(const Duration(hours: 7))),
      phasesJson: const Value('[]'),
      source: const Value('garmin_api'),
    ),
  );

  Future<void> waitFor(Future<bool> Function() done) async {
    for (var i = 0; i < 200; i++) {
      if (await done()) return;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    fail('the change never showed');
  }

  Future<Directory> archive7h() => writeOwnoopArchive(
    Directory('${root.path}/history'),
    ownoopStillFrames(bed, const Duration(hours: 7), 52),
  );

  test(
    'moving the strap to the top of the sleep priority shows its night',
    () async {
      final folder = await archive7h();
      // Garmin ranks first: the strap's import does not overwrite its night.
      final c = container(folder);
      await c.read(sourcePriorityProvider.future);
      final order = c.read(sourcePriorityProvider).requireValue['sleep']!;
      await c
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.sleep, order.indexOf('garmin_api'), 0);
      await garminNight();
      await importOwnoopNights(
        db,
        folder,
        now: bed.add(const Duration(hours: 10)),
      );
      expect((await db.getSleepForDate(wakeDay))!.totalSleepSeconds, 400 * 60);

      final before = c.read(syncStatusListenerProvider);
      final now = c.read(sourcePriorityProvider).requireValue['sleep']!;
      await c
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.sleep, now.indexOf('whoop'), 0);

      // Read in the background: the strap's night takes the day.
      await waitFor(
        () async => (await db.getSleepForDate(wakeDay))!.source == 'whoop',
      );
      final sleep = (await db.getSleepForDate(wakeDay))!;
      expect(sleep.totalSleepSeconds, isNot(400 * 60));
      expect(sleep.deepSleepSeconds, 0, reason: 'three classes only');
      // And the views redraw once more when it is in.
      await waitFor(
        () async => c.read(syncStatusListenerProvider) > before + 1,
      );
    },
  );

  test('the same night is what the sleep page reads', () async {
    final folder = await archive7h();
    final c = container(folder);
    await c.read(sourcePriorityProvider.future);
    final order = c.read(sourcePriorityProvider).requireValue['sleep']!;
    await c
        .read(sourcePriorityProvider.notifier)
        .reorder(SourceGroup.sleep, order.indexOf('whoop'), 0);
    await garminNight();
    await importOwnoopNights(
      db,
      folder,
      now: bed.add(const Duration(hours: 10)),
    );
    final data = await c.read(sleepDataProvider(wakeDay).future);
    expect(data, isNotNull);
    expect(data!.deepSleep, Duration.zero);
    expect(data.phases, isNotEmpty);
    expect(data.phases.map((p) => p.phase), isNot(contains('deep')));
    // Let the permission lookup the page starts finish before teardown.
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });

  test('a change of priority leaves the strap\'s archive as it was', () async {
    final folder = await archive7h();
    final before = ownoopArchiveFingerprint(folder);
    final c = container(folder);
    await c.read(sourcePriorityProvider.future);
    await c
        .read(sourcePriorityProvider.notifier)
        .reorder(SourceGroup.sleep, 1, 0);
    await c.read(sourcePriorityProvider.notifier).reset();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    expect(ownoopArchiveFingerprint(folder), before);
  });

  group('an archive that is missing or empty', () {
    test('takes back nothing already saved', () async {
      await garminNight();
      await db.upsertSleep(
        SleepRecordsCompanion(
          date: Value(wakeDay),
          totalSleepSeconds: const Value(440 * 60),
          deepSleepSeconds: const Value(0),
          remSleepSeconds: const Value(60 * 60),
          lightSleepSeconds: const Value(380 * 60),
          awakeSleepSeconds: const Value(0),
          sleepStart: Value(bed),
          sleepEnd: Value(bed.add(const Duration(hours: 7))),
          phasesJson: const Value('[]'),
          source: const Value('whoop'),
        ),
      );
      final missing = Directory('${root.path}/nothing-here');
      await importOwnoopNights(
        db,
        missing,
        now: bed.add(const Duration(days: 1)),
      );
      expect(await db.getSleepForDate(wakeDay), isNotNull);
      expect(missing.existsSync(), isFalse, reason: 'it is not created either');
    });

    test('is not read as "no night", but as no strap data', () async {
      // An archive folder with nothing in it: every saved night of the strap
      // is the strap's own record of the past, and stays until it is shown
      // wrong by data, not by silence.
      final empty = Directory('${root.path}/empty')..createSync();
      await db.saveHrvNight(wakeDay, 'whoop', 40, coverage: .5);
      await importOwnoopNights(
        db,
        empty,
        now: bed.add(const Duration(days: 1)),
      );
      expect((await db.select(db.hrvNightSources).get()).map((n) => n.source), [
        'whoop',
      ]);
    });
  });

  test(
    'the Health Monitor names the device that now leads, each way',
    () async {
      final folder = await archive7h();
      final c = container(folder);
      await c.read(sourcePriorityProvider.future);
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(wakeDay),
          hrvLastNight: const Value(50),
          restingHeartRate: const Value(52),
          source: const Value('garmin_api'),
        ),
      );
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(wakeDay),
          hrvLastNight: const Value(60),
          restingHeartRate: const Value(45),
          source: const Value('whoop'),
        ),
      );
      Future<void> lead(String source) async {
        final order = c.read(sourcePriorityProvider).requireValue['sleep']!;
        await c
            .read(sourcePriorityProvider.notifier)
            .reorder(SourceGroup.sleep, order.indexOf(source), 0);
      }

      for (final (first, rhr, hrv) in [
        ('whoop', 45, 60),
        ('garmin_api', 52, 50),
        ('whoop', 45, 60),
      ]) {
        await lead(first);
        final sources = await c.read(
          healthMonitorSourcesProvider(wakeDay).future,
        );
        expect(sources['rhr'], first);
        expect(sources['hrv'], first);
        final row = (await db.getHrvForDate(wakeDay))!;
        expect(row.restingHeartRate, rhr);
        expect(row.hrvLastNight, hrv);
      }
    },
  );

  testWidgets(
    'the Health Monitor cards show the leading device, and switch with the order',
    (tester) async {
      tester.view.physicalSize = const Size(393, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final folder = await tester.runAsync(archive7h) as Directory;
      // Both devices hold a night; the Garmin one also has what the strap
      // does not measure.
      await tester.runAsync(() async {
        await db.upsertHrv(
          HrvRecordsCompanion(
            date: Value(wakeDay),
            hrvLastNight: const Value(50),
            restingHeartRate: const Value(58),
            skinTempDelta: const Value(.1),
            spo2: const Value(97),
            source: const Value('garmin_api'),
          ),
        );
        await db.upsertHrv(
          HrvRecordsCompanion(
            date: Value(wakeDay),
            hrvLastNight: const Value(60),
            restingHeartRate: const Value(45),
            skinTempDelta: const Value(.4),
            source: const Value('whoop'),
          ),
        );
      });
      final c = container(folder);
      await tester.runAsync(() => c.read(sourcePriorityProvider.future));
      c.read(selectedDateProvider.notifier).state = wakeDay;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale('en'),
            home: Scaffold(
              body: SingleChildScrollView(child: HealthMonitorGrid()),
            ),
          ),
        ),
      );
      Future<void> lead(String source) async {
        await tester.runAsync(() async {
          final order = c.read(sourcePriorityProvider).requireValue['sleep']!;
          await c
              .read(sourcePriorityProvider.notifier)
              .reorder(SourceGroup.sleep, order.indexOf(source), 0);
          await Future<void>.delayed(const Duration(milliseconds: 300));
        });
        for (var i = 0; i < 30; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          await tester.pump();
        }
      }

      MetricCard card(String label) => tester.widget<MetricCard>(
        find.byWidgetPredicate((w) => w is MetricCard && w.label == label),
      );
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      final labels = {
        for (final m in HealthMetric.values) m: healthMetricLabel(en, m),
      };

      for (final (first, name) in [
        ('whoop', 'Ownoop'),
        ('garmin_api', 'Garmin'),
        ('whoop', 'Ownoop'),
      ]) {
        await lead(first);
        // The leader's own night, as its device row holds it (the strap's
        // is read again from its archive on every change of order).
        final own = (await tester.runAsync(
          () => (db.select(
            db.hrvNightSources,
          )..where((t) => t.source.equals(first))).getSingle(),
        ))!;
        for (final (metric, value) in [
          (HealthMetric.rhr, '${own.restingHr!.round()}'),
          (HealthMetric.hrv, '${own.rmssd!.round()}'),
          (HealthMetric.skinTemperature, '+${own.skinTempDelta}'),
        ]) {
          final shown = card(labels[metric]!);
          expect(shown.value, value, reason: '$metric with $first leading');
          expect(shown.helper, name, reason: '$metric with $first leading');
        }
      }
      // What the strap does not measure comes from the next device that has
      // it: Garmin's SpO2, named as Garmin's.
      expect(card(labels[HealthMetric.spo2]!).value, '97');
      expect(card(labels[HealthMetric.spo2]!).helper, 'Garmin');
    },
  );
}
