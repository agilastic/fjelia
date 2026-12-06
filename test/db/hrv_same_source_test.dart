import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia_core/models/health_metric.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/health_monitor_trends_provider.dart';
import 'package:fjelia/providers/metric_history_provider.dart';
import 'package:fjelia/providers/source_priority_provider.dart';
import 'package:fjelia/widgets/data_source_label.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  final today = DateTime.now();
  final day = DateTime(today.year, today.month, today.day);
  DateTime ago(int days) => DateTime(day.year, day.month, day.day - days);

  setUp(() async {
    db = AppDatabase(
      NativeDatabase.memory(),
      metricPriorityReader: (_) async => ['garmin_api', 'fjelia_ecg'],
    );
    // A watch around 40 ms for a week, then the H10 around 28 ms.
    for (var i = 9; i >= 3; i--) {
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(ago(i)),
          hrvLastNight: Value(40.0 + i % 3),
          source: const Value('garmin_api'),
        ),
      );
    }
    for (final (i, v) in [(2, 29.0), (1, 27.0), (0, 26.0)]) {
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(ago(i)),
          hrvLastNight: Value(v),
          source: const Value('fjelia_ecg'),
        ),
      );
    }
  });
  tearDown(() => db.close());

  test('a night is compared only with nights of its own device', () async {
    final rows = await db.getHrvRange(15);
    final sources = await db.hrvSourcesOfNights(rows);
    expect(sources[ago(0)], 'fjelia_ecg');
    expect(sources[ago(5)], 'garmin_api');
    final same = await db.withSameHrvSource(rows);
    final kept = [
      for (final r in same)
        if (r.hrvLastNight != null) r.hrvLastNight,
    ];
    expect(kept, unorderedEquals([29.0, 27.0, 26.0]));
    // From the watch's point of view, the H10 nights are left out.
    final older = await db.withSameHrvSource([
      for (final r in rows)
        if (r.date.isBefore(ago(2))) r,
    ]);
    expect(older.where((r) => r.hrvLastNight != null), hasLength(7));
  });

  test(
    'the health monitor arrow and source line use the same device',
    () async {
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          sourcePriorityProvider.overrideWith(_Priorities.new),
        ],
      );
      addTearDown(container.dispose);
      // The H10 backfill first: the readers read again once it is done.
      await container.read(savedEcgSleepSummaryBackfillProvider.future);
      await container.read(hrvForDateProvider(day).future);
      await container.read(hrvRangeProvider(15).future);
      await container.read(hrvSameSourceHistoryProvider(day).future);
      final trends = container.read(healthMonitorTrendsProvider(day));
      // 26 against the H10's 28 (29 and 27), not against the watch's ~41.
      expect(trends.hrv, closeTo(-2, .01));
      expect(
        await container.read(hrvNightSourceProvider(day).future),
        'fjelia_ecg',
      );
    },
  );

  test('the source line names the device', () {
    expect(dataSourceName('fjelia_ecg'), 'Polar H10');
    expect(dataSourceName('garmin_api'), 'Garmin');
    expect(dataSourceName('hilo_ble'), 'Hilo / Aktiia');
    expect(dataSourceName('health_connect'), 'Apple Health');
  });

  test('each device keeps its own night, also the one that loses', () async {
    // Garmin ranks first: it takes the night, the H10's value stays its own.
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(ago(0)),
        hrvLastNight: const Value(38),
        source: const Value('garmin_api'),
      ),
    );
    expect((await db.getHrvForDate(ago(0)))!.hrvLastNight, 38);
    final today = {
      for (final n in await db.getHrvNightsBySource(30))
        if (n.date == ago(0)) n.source: n.rmssd,
    };
    expect(today, {'fjelia_ecg': 26.0, 'garmin_api': 38.0});
    final all = await db.getHrvNightsBySource(30);
    expect(all.where((n) => n.source == 'garmin_api'), hasLength(8));
  });

  test('an older database keeps its nights under their device', () async {
    final file = File(
      '${Directory.systemTemp.createTempSync().path}/db.sqlite',
    );
    final old = AppDatabase(NativeDatabase(file));
    await old.upsertHrv(
      HrvRecordsCompanion(
        date: Value(ago(1)),
        hrvLastNight: const Value(41),
        source: const Value('mixed'),
      ),
      metricSources: const {'hrv_last_night': 'garmin_api'},
    );
    await old.upsertHrv(
      HrvRecordsCompanion(
        date: Value(ago(2)),
        hrvLastNight: const Value(35),
        source: const Value('coros'),
      ),
    );
    await old.customStatement('DROP TABLE hrv_night_sources');
    await old.customStatement('PRAGMA user_version = 78');
    await old.close();

    final migrated = AppDatabase(NativeDatabase(file));
    addTearDown(migrated.close);
    final nights = {
      for (final n in await migrated.getHrvNightsBySource(30))
        n.source: n.rmssd,
    };
    expect(nights, {'garmin_api': 41.0, 'coros': 35.0});
  });

  test('the HRV history and its averages are the latest night\'s device '
      'alone', () async {
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    final points = await container.read(
      metricHistoryProvider(HealthMetric.hrv).future,
    );
    expect(points.map((p) => p.value), unorderedEquals([29.0, 27.0, 26.0]));
  });
}

class _Priorities extends SourcePriorityNotifier {
  @override
  Future<Map<String, List<String>>> build() async => {
    'sleep': ['garmin_api', 'fjelia_ecg'],
  };
}
