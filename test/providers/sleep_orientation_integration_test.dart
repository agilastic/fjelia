import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/services/ai_context_toon_builder.dart';
import 'package:fjelia_core/models/scores.dart';
import 'package:fjelia_core/services/sleep_orientation.dart';
import 'package:fjelia_views/coach/sleep_orientation_reader.dart';
import 'package:fjelia_views/fjelia_views.dart' show loadHealth;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late ProviderContainer container;
  final now = DateTime.now();
  final day = DateTime(now.year, now.month, now.day);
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

  Future<void> seed({bool awakeEvidence = true, bool phases = true}) async {
    for (var i = 65; i >= 0; i--) {
      final date = DateTime(day.year, day.month, day.day - i);
      final start = date.subtract(const Duration(hours: 2));
      final end = date.add(const Duration(hours: 6));
      await db.upsertSleep(
        SleepRecordsCompanion.insert(
          date: date,
          totalSleepSeconds: 8 * 3600,
          deepSleepSeconds: 3600,
          remSleepSeconds: 2 * 3600,
          lightSleepSeconds: 5 * 3600,
          awakeSleepSeconds: 0,
          sleepStart: Value(start),
          sleepEnd: Value(end),
          source: const Value('garmin_api'),
          sleepNeedSeconds: const Value(470 * 60),
          nightCurvesJson: phases
              ? const Value.absent()
              : Value(
                  jsonEncode({
                    'hrv': [
                      for (var minute = 0; minute <= 480; minute += 5)
                        [
                          start.millisecondsSinceEpoch + minute * 60000,
                          50 + minute % 3,
                        ],
                    ],
                  }),
                ),
          phasesJson: phases
              ? Value(
                  jsonEncode([
                    {
                      's': start.toIso8601String(),
                      'e': start
                          .add(const Duration(hours: 1))
                          .toIso8601String(),
                      'p': 'deep',
                    },
                    {
                      's': start
                          .add(const Duration(hours: 1))
                          .toIso8601String(),
                      'e': start
                          .add(const Duration(hours: 6))
                          .toIso8601String(),
                      'p': 'light',
                    },
                    {
                      's': start
                          .add(const Duration(hours: 6))
                          .toIso8601String(),
                      'e': end.toIso8601String(),
                      'p': 'rem',
                    },
                  ]),
                )
              : const Value.absent(),
        ),
      );
      await db.upsertHrv(
        HrvRecordsCompanion.insert(
          date: date,
          hrvLastNight: const Value(50),
          restingHeartRate: const Value(50),
          respirationRate: const Value(14),
          skinTempDelta: const Value(0),
          stressLevel: const Value(20),
          source: const Value('garmin_api'),
        ),
      );
      // Synthetic evidence for the loader test, not a suggested human routine.
      if (awakeEvidence) {
        for (var j = 0; j < 2; j++) {
          await db
              .into(db.activityRecords)
              .insert(
                ActivityRecordsCompanion.insert(
                  activityId: 'awake-$i-$j',
                  name: 'Synthetic awake interval',
                  type: 'cardio',
                  startDate: end.add(Duration(hours: j * 8)),
                  durationSeconds: 8 * 3600,
                  trainingLoad: const Value(20),
                ),
              );
        }
      }
    }
  }

  test(
    'day provider, shared health and AI use the same own model, retaining Garmin separately',
    () async {
      await seed();
      final record = (await db.getSleepForDate(day))!;
      final first = await loadSleepOrientation(db, record);
      expect(first.modelled, isTrue);
      expect(first.deviceSource, 'garmin_api');
      final mobile = (await container.read(
        dayScoresProvider(day).future,
      )).sleep!;
      expect(mobile.needSource, SleepNeedSource.homeostaticReference);
      expect(mobile.need, const Duration(hours: 8));
      expect(record.sleepNeedSeconds, 470 * 60);
      final shared = (await loadHealth(
        db,
        now: day.add(const Duration(hours: 12)),
      )).sleepNeed!;
      expect(shared.orientation!.toJson(), first.toJson());
      expect(shared.need, mobile.need);
      final context = await AiContextToonBuilder(
        db,
        now: () => day.add(const Duration(hours: 12)),
      ).build(null, '', null);
      expect(context, contains('NeedSource:homeostaticReference'));
      expect(context, contains('[SleepOrientation:Version:homeostatic-v1'));
      expect(context, contains('Modelled:true,Minutes:480'));
      expect((await loadSleepOrientation(db, record)).toJson(), first.toJson());
    },
  );

  test(
    'night-only Garmin data does not turn unobserved days into wakefulness',
    () async {
      await seed(awakeEvidence: false);
      final record = (await db.getSleepForDate(day))!;
      final result = await loadSleepOrientation(db, record);
      expect(result.modelled, isFalse);
      expect(result.coverage, closeTo(1 / 3, .001));
      final score = (await container.read(
        dayScoresProvider(day).future,
      )).sleep!;
      expect(score.needSource, SleepNeedSource.historyReference);
      expect(score.need, const Duration(hours: 8));
      expect(record.sleepNeedSeconds, 470 * 60);
      expect(
        score.orientation!.issues,
        contains(SleepOrientationIssue.uncertainTimeline),
      );
    },
  );

  test(
    'a generated stage chart from totals is not mistaken for classified history',
    () async {
      await seed(phases: false);
      final record = (await db.getSleepForDate(day))!;
      final displayed = sleepFromRecord(record);
      expect(displayed.phasesEstimated, isTrue);
      final model = await loadSleepOrientation(db, record);
      expect(model.modelled, isFalse);
      expect(model.calibrationNights, 0);
    },
  );

  test(
    'phase parser accepts known source classes and preserves unknown gaps',
    () {
      final start = DateTime.utc(2026, 1, 1);
      Map<String, Object> phase(String p) => {
        's': start.toIso8601String(),
        'e': start.add(const Duration(minutes: 1)).toIso8601String(),
        'p': p,
      };
      expect(decodeSleepWakeSpans('{bad'), isEmpty);
      expect(decodeSleepWakeSpans('{}'), isEmpty);
      final result = decodeSleepWakeSpans(
        jsonEncode([phase('awake'), phase('REM'), phase('unknown')]),
      );
      expect(result.map((s) => s.state), [
        SleepWakeState.awake,
        SleepWakeState.asleep,
        SleepWakeState.unknown,
      ]);
    },
  );
}
