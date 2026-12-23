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

  ProviderContainer makeContainer() {
    final c = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(c.dispose);
    return c;
  }

  test('reorder persists the new order and survives a reload', () async {
    final c = makeContainer();
    final before = (await c.read(sourcePriorityProvider.future))['activity']!;
    await c
        .read(sourcePriorityProvider.notifier)
        .reorder(SourceGroup.activity, 0, 2);
    final after = c.read(sourcePriorityProvider).requireValue['activity']!;
    expect(after, isNot(before));

    // A fresh provider reads the saved order back.
    final c2 = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(c2.dispose);
    expect((await c2.read(sourcePriorityProvider.future))['activity'], after);
  });

  test(
    'reorder and reset both redraw views by bumping the sync listener',
    () async {
      final c = makeContainer();
      await c.read(sourcePriorityProvider.future);
      final before = c.read(syncStatusListenerProvider);

      await c
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.body, 0, 2);
      expect(c.read(syncStatusListenerProvider), greaterThan(before));

      final afterReorder = c.read(syncStatusListenerProvider);
      await c.read(sourcePriorityProvider.notifier).reset();
      expect(c.read(syncStatusListenerProvider), greaterThan(afterReorder));
    },
  );

  Future<void> seedTwoDevices(DateTime day) async {
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(day),
        hrvLastNight: const Value(50),
        restingHeartRate: const Value(52),
        source: const Value('garmin_api'),
      ),
    );
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(day),
        hrvLastNight: const Value(60),
        restingHeartRate: const Value(45),
        source: const Value('whoop'),
      ),
    );
  }

  test(
    'reordering the sleep group re-picks the HRV and resting-HR winner',
    () async {
      final day = DateTime(2026, 12, 10);
      await seedTwoDevices(day);
      final winner0 = (await db.getMetricOrigins(
        'hrv_records',
        day,
      ))['resting_heart_rate']?.source;
      final other = winner0 == 'whoop' ? 'garmin_api' : 'whoop';
      final expectedRhr = other == 'whoop' ? 45 : 52;
      final expectedHrv = other == 'whoop' ? 60 : 50;

      final c = makeContainer();
      await c.read(sourcePriorityProvider.future);
      final order = c.read(sourcePriorityProvider).requireValue;
      await c
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.sleep, order['sleep']!.indexOf(other), 0);

      final origins = await db.getMetricOrigins('hrv_records', day);
      expect(origins['resting_heart_rate']?.source, other);
      expect(origins['hrv_last_night']?.source, other);
      final row = await db.getHrvForDate(day);
      expect(row!.restingHeartRate, expectedRhr);
      expect(row.hrvLastNight, expectedHrv);
    },
  );

  test('reordering the body group re-picks each day\'s values; steps go to '
      'the device with the most, whatever the order', () async {
    final day = DateTime(2026, 12, 11);
    await db.upsertWellness(
      WellnessRecordsCompanion(
        date: Value(day),
        steps: const Value(16235),
        activeCalories: const Value(640),
        source: const Value('garmin_api'),
      ),
    );
    await db.saveDeviceDay(day, 'whoop', {'steps': 17984});
    await db.saveDeviceDay(day, 'polar', {'active_calories': 710});
    await db.deriveWellnessDay(day);
    final c = makeContainer();
    await c.read(sourcePriorityProvider.future);
    final body = c.read(sourcePriorityProvider).requireValue['body']!;
    int calories(List<String> order) =>
        order.indexOf('garmin_api') < order.indexOf('polar') ? 640 : 710;
    Future<WellnessRecord?> stored() => db.getWellnessForDate(day);
    expect((await stored())?.activeCalories, calories(body));
    expect((await stored())?.steps, 17984);
    // The other one first.
    final other = calories(body) == 640 ? 'polar' : 'garmin_api';
    await c
        .read(sourcePriorityProvider.notifier)
        .reorder(SourceGroup.body, body.indexOf(other), 0);
    expect((await stored())?.activeCalories, calories(body) == 640 ? 710 : 640);
    expect((await stored())?.steps, 17984);
    await c.read(sourcePriorityProvider.notifier).reset();
    expect((await stored())?.activeCalories, calories(body));
  });

  test('reset re-picks the winner from the default order', () async {
    final day = DateTime(2026, 12, 10);
    await seedTwoDevices(day);
    final c = makeContainer();
    await c.read(sourcePriorityProvider.future);
    // Put Garmin first, then reset back to defaults.
    final sleep = c.read(sourcePriorityProvider).requireValue['sleep']!;
    await c
        .read(sourcePriorityProvider.notifier)
        .reorder(SourceGroup.sleep, sleep.indexOf('garmin_api'), 0);
    expect(
      (await db.getMetricOrigins(
        'hrv_records',
        day,
      ))['resting_heart_rate']?.source,
      'garmin_api',
    );
    await c.read(sourcePriorityProvider.notifier).reset();
    // Defaults rank the strap first, so it wins again.
    expect(
      (await db.getMetricOrigins(
        'hrv_records',
        day,
      ))['resting_heart_rate']?.source,
      'whoop',
    );
  });

  test(
    'a non-sleep reorder redraws but does not change HRV/RHR winners',
    () async {
      final day = DateTime(2026, 12, 10);
      await seedTwoDevices(day);
      final before = (await db.getMetricOrigins(
        'hrv_records',
        day,
      ))['resting_heart_rate']?.source;
      final c = makeContainer();
      await c.read(sourcePriorityProvider.future);
      final tick = c.read(syncStatusListenerProvider);
      await c
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.activity, 0, 2);
      // Views still redraw.
      expect(c.read(syncStatusListenerProvider), greaterThan(tick));
      // But the sleep-group metrics are untouched.
      expect(
        (await db.getMetricOrigins(
          'hrv_records',
          day,
        ))['resting_heart_rate']?.source,
        before,
      );
    },
  );

  test(
    'a priority change still redraws when the database re-pick fails',
    () async {
      // A closed database makes reapplyHrvNightPriority throw; the error must
      // be swallowed and the view still redrawn.
      final broken = AppDatabase(
        NativeDatabase.memory(),
        metricPriorityReader: priorityForGroup,
      );
      await broken.close();
      final c = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(broken)],
      );
      addTearDown(c.dispose);
      await c.read(sourcePriorityProvider.future);
      final before = c.read(syncStatusListenerProvider);
      await c.read(sourcePriorityProvider.notifier).reset();
      expect(c.read(syncStatusListenerProvider), greaterThan(before));
    },
  );
}
