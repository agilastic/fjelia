import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late ProviderContainer container;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
  });
  tearDown(() async {
    container.dispose();
    await db.close();
  });

  Future<void> run(DateTime at) => db
      .into(db.activityRecords)
      .insert(
        ActivityRecordsCompanion.insert(
          activityId: '$at',
          name: 'Run',
          type: 'running',
          startDate: at,
          durationSeconds: 3600,
          distanceMeters: const Value(10000),
        ),
      );

  // 23 March 2026 is a Monday; the clock changes in Europe on the 29th.
  for (final (name, monday) in [
    ('months back', DateTime(2025, 6, 2)),
    ('after a week with a clock change', DateTime(2026, 3, 30)),
  ]) {
    test(
      'the week $name has its figures and those of the week before',
      () async {
        DateTime day(int n, [int h = 9]) =>
            DateTime(monday.year, monday.month, monday.day + n, h);
        await run(day(-8)); // two weeks before
        await run(day(-7)); // Monday before
        await run(day(-1, 23)); // Sunday night
        await run(day(0, 0)); // this Monday, midnight
        await run(day(6, 23));
        await run(day(7, 0)); // the next week
        final m = await container.read(
          trainingMonitorProvider(day(3, 0)).future,
        );
        expect((m.previousWeekHours, m.previousWeekKm), (2, 20));
        expect((m.weekHours, m.weekKm), (2, 20));
      },
    );
  }
}
