import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia_core/models/scores.dart';
import 'package:fjelia_views/fjelia_views.dart' show loadHealth;
import 'package:fjelia/services/ai_context_toon_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late ProviderContainer container;
  final day = DateTime(2025, 6, 15);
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
  Future<void> night(DateTime date, int minutes, {int? deviceNeed}) =>
      db.upsertSleep(
        SleepRecordsCompanion.insert(
          date: date,
          totalSleepSeconds: minutes * 60,
          deepSleepSeconds: 3600,
          remSleepSeconds: 5400,
          lightSleepSeconds: minutes * 60 - 9000,
          awakeSleepSeconds: 0,
          sleepNeedSeconds: Value(deviceNeed),
        ),
      );

  test('historical day excludes itself and all later nights', () async {
    for (var i = 1; i <= 14; i++) {
      await night(DateTime(day.year, day.month, day.day - i), 510);
    }
    await night(day, 360);
    await night(DateTime(day.year, day.month, day.day + 1), 720);
    await night(DateTime.now(), 720);
    final window = await db.getSleepBefore(day);
    expect(window, hasLength(14));
    expect(window.every((r) => r.date.isBefore(day)), isTrue);
    final score = await container.read(dayScoresProvider(day).future);
    expect(score.sleep!.need, const Duration(minutes: 510));
    expect(score.sleep!.needSource, SleepNeedSource.historyReference);
    expect(score.sleep!.referenceNights, 14);
  });

  test(
    'AI context carries the same automatic reference and its source',
    () async {
      final today = DateTime.now();
      final selected = DateTime(today.year, today.month, today.day);
      for (var i = 1; i <= 14; i++) {
        await night(
          DateTime(selected.year, selected.month, selected.day - i),
          510,
        );
      }
      await night(selected, 420);
      final score = await container.read(dayScoresProvider(selected).future);
      final context = await AiContextToonBuilder(
        db,
        now: () => today,
      ).build(null, '', null);
      expect(score.sleep!.need, const Duration(minutes: 510));
      expect(
        context,
        contains('Need:8.5h,NeedSource:historyReference,ReferenceNights:14'),
      );
    },
  );

  test(
    'own reference is primary and the device value remains in its source record',
    () async {
      await night(day, 420, deviceNeed: 9 * 3600);
      final score = await container.read(dayScoresProvider(day).future);
      expect(score.sleep!.need, const Duration(hours: 8));
      expect(score.sleep!.needSource, SleepNeedSource.defaultReference);
      expect((await db.getSleepForDate(day))!.sleepNeedSeconds, 9 * 3600);
    },
  );

  test(
    'shared health view uses the same history and retains provenance',
    () async {
      for (var i = 1; i <= 14; i++) {
        await night(DateTime(day.year, day.month, day.day - i), 510);
      }
      await night(day, 420);
      final mobile = await container.read(dayScoresProvider(day).future);
      final shared = (await loadHealth(db, now: day)).sleepNeed!;
      expect(shared.need, mobile.sleep!.need);
      expect(shared.needSource, SleepNeedSource.historyReference);
      expect(shared.referenceNights, 14);
    },
  );
}
