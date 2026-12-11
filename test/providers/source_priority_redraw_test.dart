import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/source_priority_provider.dart';
import 'package:fjelia/services/source_priority_service.dart'
    show priorityForGroup;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    // The app's database reads the same priority store the provider writes.
    db = AppDatabase(
      NativeDatabase.memory(),
      metricPriorityReader: priorityForGroup,
    );
  });
  tearDown(() => db.close());

  test(
    'changing a data priority redraws views by bumping the sync listener',
    () async {
      final container = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);
      await container.read(sourcePriorityProvider.future);
      final before = container.read(syncStatusListenerProvider);

      await container
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.body, 0, 2);
      expect(container.read(syncStatusListenerProvider), greaterThan(before));

      final afterReorder = container.read(syncStatusListenerProvider);
      await container.read(sourcePriorityProvider.notifier).reset();
      expect(
        container.read(syncStatusListenerProvider),
        greaterThan(afterReorder),
      );
    },
  );

  test(
    'reordering the sleep group re-picks the winning device for the Health Monitor',
    () async {
      final day = DateTime(2026, 12, 10);
      // Two devices recorded the same night's resting heart rate.
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(day),
          restingHeartRate: const Value(52),
          source: const Value('garmin_api'),
        ),
      );
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(day),
          restingHeartRate: const Value(45),
          source: const Value('whoop'),
        ),
      );
      // Whichever currently wins, the other device can be promoted.
      final winner0 = (await db.getMetricOrigins(
        'hrv_records',
        day,
      ))['resting_heart_rate']?.source;
      final other = winner0 == 'whoop' ? 'garmin_api' : 'whoop';
      final expectedBpm = other == 'whoop' ? 45 : 52;

      final container = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);
      await container.read(sourcePriorityProvider.future);
      // Move the other device to the top of the sleep group.
      final order = container.read(sourcePriorityProvider).requireValue;
      await container
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.sleep, order['sleep']!.indexOf(other), 0);

      // The re-pick must now prefer the promoted device.
      final origins1 = await db.getMetricOrigins('hrv_records', day);
      expect(origins1['resting_heart_rate']?.source, other);
      expect((await db.getHrvForDate(day))!.restingHeartRate, expectedBpm);
    },
  );
}
