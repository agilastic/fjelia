import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/health_monitor_trends_provider.dart';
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
    final sources = await db.hrvNightSources(rows);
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
}

class _Priorities extends SourcePriorityNotifier {
  @override
  Future<Map<String, List<String>>> build() async => {
    'sleep': ['garmin_api', 'fjelia_ecg'],
  };
}
