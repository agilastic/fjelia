import 'package:fjelia_views/coach/plan_records.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:health/health.dart';

import '../api/garmin_client.dart';
import '../db/database.dart' hide DailyBpSummary;

import 'package:fjelia_core/models/garmin_data.dart';
import 'package:fjelia_core/models/scores.dart';
import 'package:fjelia_core/services/activity_decoder.dart';
import 'package:fjelia_core/services/score_calculator.dart';
import 'package:fjelia_core/services/sleep_stage_estimate.dart';
import 'package:fjelia_views/coach/sleep_orientation_reader.dart';
import 'package:fjelia_core/services/training_form.dart';
import 'package:fjelia_views/fjelia_views.dart'
    show
        TrainingLoadSummary,
        buildBpSummaryFromRecords,
        readTrainingLoadHistory;
// The day's blood pressure summary is the core's, as on the computer.
export 'package:fjelia_views/fjelia_views.dart' show buildBpSummaryFromRecords;

import '../services/ecg_storage_service.dart';
import '../services/hilo_prv_import.dart';
import 'hilo_archive_provider.dart';

import 'package:fjelia_core/utils/log.dart';

import 'auth_provider.dart';
import 'health_connect_provider.dart';
import 'database_provider.dart';
import 'training_load_provider.dart';
import 'user_profile_provider.dart';
import 'week_start_provider.dart';

import 'package:fjelia_core/utils/week.dart';
import 'package:fjelia_core/utils/days.dart';

export 'package:fjelia_views/coach/plan_records.dart';

export 'package:fjelia_core/services/training_form.dart'
    show FormPoint, buildTrainingFormSeries;

/// The day shown on the dashboard.
final selectedDateProvider = StateProvider<DateTime>(
  (ref) => dayOf(DateTime.now()),
);

/// Bumped after every sync so data providers refetch.
final syncStatusListenerProvider = StateProvider<int>((ref) => 0);

/// Bumped after a full historic sync.
final fullSyncListenerProvider = StateProvider<int>((ref) => 0);

// ---------------------------------------------------------------------------
// Record → model conversion
// ---------------------------------------------------------------------------

WellnessData _wellnessFromRecord(WellnessRecord r) => WellnessData(
  date: r.date,
  steps: r.steps,
  activeCalories: r.activeCalories,
  totalCalories: r.totalCalories,
  averageStress: r.averageStress,
  bodyBatteryHighest: r.bodyBatteryHighest,
  bodyBatteryLowest: r.bodyBatteryLowest,
  floorsAscended: r.floorsAscended,
  intensityMinutes: r.intensityMinutes,
  fitnessAge: r.fitnessAge,
);

/// The night's heart rate per device that recorded it, from the same places
/// as the heart-rate chart on the Status page: the stored samples of every
/// source, the pulse of blood-pressure readings (Hilo) and, with access,
/// Apple Health per app that wrote it. For the stage estimate of a night
/// without a timeline.
Future<List<List<(DateTime, double)>>> _nightHeartRate(
  AppDatabase db,
  SleepRecord r, {
  bool health = false,
}) async {
  final from = r.sleepStart, to = r.sleepEnd;
  if (r.phasesJson != null || r.nightCurvesJson == null) return const [];
  if (from == null || to == null) return const [];
  final a = from.subtract(const Duration(minutes: 5));
  final b = to.add(const Duration(minutes: 5));
  final bySource = <String, List<(DateTime, double)>>{};
  for (final s in await db.getHeartRateSamples(a, b)) {
    if (s.bpm > 0) {
      (bySource[s.source] ??= []).add((s.measuredAt, s.bpm));
    }
  }
  final bp =
      await (db.select(db.bpMeasurements)..where(
            (t) =>
                t.measuredAt.isBiggerOrEqualValue(a) &
                t.measuredAt.isSmallerThanValue(b),
          ))
          .get();
  for (final m in bp) {
    if (m.heartRate > 0) {
      (bySource['bp'] ??= []).add((m.measuredAt, m.heartRate.toDouble()));
    }
  }
  if (health) {
    try {
      final h = Health();
      await h.configure();
      final points = await h.getHealthDataFromTypes(
        types: [HealthDataType.HEART_RATE],
        startTime: a,
        endTime: b,
      );
      final byApp = <String, List<(DateTime, double)>>{};
      for (final p in points) {
        final v = p.value;
        if (v is NumericHealthValue && v.numericValue > 0) {
          (byApp['health:${p.sourceName}'] ??= []).add((
            p.dateFrom,
            v.numericValue.toDouble(),
          ));
        }
      }
      if (byApp.isNotEmpty) {
        // The stored copy mixes all Apple Health apps in one series.
        bySource
          ..remove('health_connect')
          ..addAll(byApp);
      }
    } catch (e) {
      log('[Sleep] night heart rate from Apple Health: $e');
    }
  }
  return [
    for (final l in bySource.values) l..sort((x, y) => x.$1.compareTo(y.$1)),
  ];
}

SleepData sleepFromRecord(
  SleepRecord r, {
  List<List<(DateTime, double)>> heartRates = const [],
  String? stageSource,
}) {
  final phases = <SleepPhase>[];
  final json = r.phasesJson;
  if (json != null) {
    try {
      for (final p in (jsonDecode(json) as List).cast<Map<String, dynamic>>()) {
        phases.add(
          SleepPhase(
            DateTime.parse(p['s'] as String).toLocal(),
            DateTime.parse(p['e'] as String).toLocal(),
            p['p'] as String,
          ),
        );
      }
    } catch (_) {}
  }
  final hrvCurve = _curve(r.nightCurvesJson, 'hrv');
  final stressCurve = _curve(r.nightCurvesJson, 'stress');
  // No stage timeline from the watch (COROS): estimated from its night
  // curves, matching its stage totals.
  var estimated = false;
  if (phases.isEmpty && r.sleepStart != null && r.sleepEnd != null) {
    phases.addAll(
      estimateSleepStages(
        start: r.sleepStart!,
        end: r.sleepEnd!,
        deep: Duration(seconds: r.deepSleepSeconds),
        light: Duration(seconds: r.lightSleepSeconds),
        rem: Duration(seconds: r.remSleepSeconds),
        awake: Duration(seconds: r.awakeSleepSeconds),
        hrv: hrvCurve,
        stress: stressCurve,
        heartRates: heartRates,
      ),
    );
    estimated = phases.isNotEmpty;
  }
  return SleepData(
    date: r.date,
    totalSleep: Duration(seconds: r.totalSleepSeconds),
    deepSleep: Duration(seconds: r.deepSleepSeconds),
    remSleep: Duration(seconds: r.remSleepSeconds),
    lightSleep: Duration(seconds: r.lightSleepSeconds),
    awakeSleep: Duration(seconds: r.awakeSleepSeconds),
    sleepScore: r.sleepScore,
    sleepStart: r.sleepStart,
    sleepEnd: r.sleepEnd,
    phases: phases,
    avgOvernightHrv: r.avgOvernightHrv,
    sleepNeedSeconds: r.sleepNeedSeconds,
    hrvCurve: hrvCurve,
    stressCurve: stressCurve,
    phasesEstimated: estimated,
    source: stageSource ?? r.source,
  );
}

List<(DateTime, double)> _curve(String? json, String key) {
  if (json == null) return const [];
  try {
    return [
      for (final p in ((jsonDecode(json) as Map)[key] as List? ?? const []))
        if (p is List && p.length == 2)
          (
            DateTime.fromMillisecondsSinceEpoch((p[0] as num).toInt()),
            (p[1] as num).toDouble(),
          ),
    ];
  } catch (_) {
    return const [];
  }
}

HrvData _hrvFromRecord(HrvRecord r) => HrvData(
  date: r.date,
  lastNightAvg: r.hrvLastNight,
  weeklyAvg: r.hrvWeeklyAvg,
  restingHeartRate: r.restingHeartRate,
  spo2: r.spo2,
  respirationRate: r.respirationRate,
  skinTempDelta: r.skinTempDelta,
);

// ---------------------------------------------------------------------------
// Simple per-day lookups
// ---------------------------------------------------------------------------

final hrvForDateProvider = FutureProvider.family<HrvRecord?, DateTime>((
  ref,
  date,
) {
  ref.watch(syncStatusListenerProvider);
  // The H10 nights' HRV comes from the backfill: read again once it is done.
  ref.watch(savedEcgSleepSummaryBackfillProvider);
  return ref.watch(databaseProvider).getHrvForDate(date);
});

final wellnessForDateProvider =
    FutureProvider.family<WellnessRecord?, DateTime>((ref, date) {
      ref.watch(syncStatusListenerProvider);
      return ref.watch(databaseProvider).getWellnessForDate(date);
    });

final bpForDateProvider = FutureProvider.family<List<BpMeasurement>, DateTime>((
  ref,
  date,
) {
  ref.watch(syncStatusListenerProvider);
  return ref.watch(databaseProvider).getBpForDate(date);
});

final thresholdHistoryProvider = FutureProvider<List<ThresholdRecord>>(
  (ref) => ref.watch(databaseProvider).getAllThresholdRecords(),
);

final wellness7dProvider = FutureProvider<List<WellnessRecord>>((ref) {
  ref.watch(syncStatusListenerProvider);
  return ref.watch(databaseProvider).getWellnessRange(14);
});

final wellnessRangeProvider = FutureProvider.family<List<WellnessRecord>, int>((
  ref,
  days,
) {
  ref.watch(syncStatusListenerProvider);
  return ref.watch(databaseProvider).getWellnessRange(days);
});

final sleep30dProvider = FutureProvider<List<SleepRecord>>((ref) {
  ref.watch(syncStatusListenerProvider);
  return ref.watch(databaseProvider).getSleepRange(30);
});

final hrv30dProvider = FutureProvider<List<HrvRecord>>((ref) {
  ref.watch(syncStatusListenerProvider);
  return ref.watch(databaseProvider).getHrvRange(30);
});

/// The two weeks before [date] for its stress: only days whose stress came
/// from the same source as [date]'s (Garmin's and the strap's share a scale,
/// not its meaning).
final stressSameSourceHistoryProvider =
    FutureProvider.family<List<HrvRecord>, DateTime>((ref, date) async {
      ref.watch(syncStatusListenerProvider);
      final db = ref.watch(databaseProvider);
      final day = DateTime(date.year, date.month, date.day);
      return [
        for (final r in await db.withSameStressSource([
          ...await db.getHrvRange(15, until: day),
          ?await db.getHrvForDate(day),
        ]))
          if (r.date.isBefore(day)) r,
      ];
    });

/// The two weeks before [date] for its night HRV: only nights measured by
/// the same device as [date]'s, since devices measure HRV differently.
final hrvSameSourceHistoryProvider =
    FutureProvider.family<List<HrvRecord>, DateTime>((ref, date) async {
      ref.watch(syncStatusListenerProvider);
      ref.watch(savedEcgSleepSummaryBackfillProvider);
      final db = ref.watch(databaseProvider);
      final day = DateTime(date.year, date.month, date.day);
      return [
        for (final r in await db.withSameHrvSource(
          await db.getHrvRange(15, until: day),
        ))
          if (r.date.isBefore(day)) r,
      ];
    });

/// How long the archive stays unchanged before the nights are computed again.
final hiloPrvQuietProvider = Provider<Duration>(
  (_) => const Duration(seconds: 20),
);

/// The bracelet's night pulse variability, computed from its archive when
/// the app starts, after each sync and after the bracelet's transfers;
/// nights done are not computed again. A failure never blocks the HRV views.
final hiloPrvImportProvider = FutureProvider<void>((ref) async {
  ref.watch(syncStatusListenerProvider);
  final store = ref.read(hiloArchiveProvider);
  // Again once the bracelet's transfer is done (its writes have gone
  // quiet): the morning's windows end the night.
  Timer? quiet;
  void changed() {
    quiet?.cancel();
    quiet = Timer(ref.read(hiloPrvQuietProvider), ref.invalidateSelf);
  }

  store.addListener(changed);
  ref.onDispose(() {
    store.removeListener(changed);
    quiet?.cancel();
  });
  try {
    await importHiloPrv(store, ref.read(databaseProvider));
  } catch (e) {
    debugPrint('[HiloPrv] import failed: $e');
  }
});

/// Every device's own night HRV of the last year, oldest first: the
/// bracelet's pulse variability and the H10's ECG beside the watches'.
final hrvNightsBySourceProvider = FutureProvider<List<HrvNightSource>>((ref) {
  ref.watch(syncStatusListenerProvider);
  ref.watch(savedEcgSleepSummaryBackfillProvider);
  ref.watch(hiloPrvImportProvider);
  return ref.watch(databaseProvider).getHrvNightsBySource(400);
});

/// Each device's night resting heart rate (bpm), for the per-device chart.
final restingHrNightsBySourceProvider = FutureProvider<List<HrvNightSource>>((
  ref,
) {
  ref.watch(syncStatusListenerProvider);
  ref.watch(savedEcgSleepSummaryBackfillProvider);
  ref.watch(hiloPrvImportProvider);
  return ref.watch(databaseProvider).getRestingHrNightsBySource(400);
});

/// The device the night HRV of [date] came from; null without one.
final hrvNightSourceProvider = FutureProvider.family<String?, DateTime>((
  ref,
  date,
) async {
  final row = await ref.watch(hrvForDateProvider(date).future);
  if (row?.hrvLastNight == null) return null;
  final sources = await ref.watch(databaseProvider).hrvSourcesOfNights([row!]);
  return sources.values.firstOrNull;
});

/// The source behind each health-monitor metric of [date], as stored (e.g.
/// 'garmin_api', 'whoop'); the view turns it into a device name. Keys are the
/// grid's metric keys. The leading source only: no second device's value.
final healthMonitorSourcesProvider =
    FutureProvider.family<Map<String, String>, DateTime>((ref, date) async {
      ref.watch(syncStatusListenerProvider);
      final db = ref.watch(databaseProvider);
      final hrv = await ref.watch(hrvForDateProvider(date).future);
      final wellness = await ref.watch(wellnessForDateProvider(date).future);
      final origins = await db.getMetricOrigins('hrv_records', date);
      String? clean(String? s) =>
          s == null || s == 'unknown' || s == 'mixed' ? null : s;
      String? metric(String column) =>
          clean(origins[column]?.source) ?? clean(hrv?.source);
      final out = <String, String>{};
      void put(String key, String? source) {
        if (source != null) out[key] = source;
      }

      put('rhr', metric('resting_heart_rate'));
      put('hrv', metric('hrv_last_night'));
      put('spo2', metric('spo2'));
      put('resp', metric('respiration_rate'));
      put('stress', metric('stress_level'));
      put('skin_temp', metric('skin_temp_delta'));
      put('steps', clean(wellness?.source));
      return out;
    });

/// A separate Ownoop comparison for the selected night, without changing the
/// preferred summary value or starting imports from other device archives.
final ownoopHrvForDateProvider = FutureProvider.family<double?, DateTime>((
  ref,
  date,
) async {
  ref.watch(syncStatusListenerProvider);
  final db = ref.watch(databaseProvider);
  final day = DateTime(date.year, date.month, date.day);
  final next = DateTime(date.year, date.month, date.day + 1);
  final row =
      await (db.select(db.hrvNightSources)..where(
            (t) =>
                t.source.equals('whoop') &
                t.date.isBiggerOrEqualValue(day) &
                t.date.isSmallerThanValue(next),
          ))
          .getSingleOrNull();
  return row?.rmssd;
});

final hrvRangeProvider = FutureProvider.family<List<HrvRecord>, int>((
  ref,
  days,
) {
  ref.watch(syncStatusListenerProvider);
  ref.watch(savedEcgSleepSummaryBackfillProvider);
  return ref.watch(databaseProvider).getHrvRange(days);
});

/// Overnight HRV samples (ms) for [date], when the source provides them.
final hrvIntradayProvider =
    FutureProvider.family<List<({DateTime timestamp, int valueMs})>, DateTime>((
      ref,
      date,
    ) async {
      ref.watch(syncStatusListenerProvider);
      final hrv = await ref.watch(databaseProvider).getHrvForDate(date);
      final json = hrv?.hrvIntradayJson;
      if (json == null) return const [];
      try {
        final points =
            (jsonDecode(json) as List)
                .whereType<List>()
                .where((p) => p.length >= 2)
                .map(
                  (p) => (
                    timestamp: DateTime.fromMillisecondsSinceEpoch(
                      (p[0] as num).toInt(),
                    ),
                    valueMs: (p[1] as num).toInt(),
                  ),
                )
                .toList()
              ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
        return points;
      } catch (_) {
        return const [];
      }
    });

/// Sums up saved H10 sleep recordings not yet worked out by the current
/// version, from their saved model epochs (no ECG model inference); a
/// recording done is not read again.
final savedEcgSleepSummaryBackfillProvider = FutureProvider<void>((ref) async {
  try {
    await EcgStorageService(
      ref.read(databaseProvider),
    ).reprocessSavedSleepStageSummaries();
  } catch (e) {
    // A failed run (the device busy or locked) never blocks the sleep and
    // HRV views; it is tried again in a minute.
    debugPrint('[EcgSleep] summary backfill failed: $e');
    final retry = Timer(const Duration(minutes: 1), ref.invalidateSelf);
    ref.onDispose(retry.cancel);
  }
});

final sleepDataProvider = FutureProvider.family<SleepData?, DateTime>((
  ref,
  date,
) async {
  ref.watch(syncStatusListenerProvider);
  await ref.watch(savedEcgSleepSummaryBackfillProvider.future);
  final db = ref.watch(databaseProvider);
  final health =
      ref.watch(healthConnectPermissionProvider).valueOrNull ?? false;
  final record = await db.getSleepForDate(date);
  if (record == null) return null;
  final origins = await db.getMetricOrigins('sleep_records', record.date);
  String? sourceFor(String metric) {
    final source = origins[metric]?.source;
    return source == null || source == 'unknown' || source == 'mixed'
        ? null
        : source;
  }

  return sleepFromRecord(
    record,
    heartRates: await _nightHeartRate(db, record, health: health),
    stageSource:
        sourceFor('phases_json') ??
        sourceFor('total_sleep_seconds') ??
        record.source,
  );
});

// ---------------------------------------------------------------------------
// Blood pressure
// ---------------------------------------------------------------------------

/// Daily BP summary from stored readings; today's readings are refreshed
/// from Aktiia in the background.
/// Last background fetch per day, so a rebuild cannot trigger a request loop.
final _bpLastFetch = <DateTime, DateTime>{};

final bpSummaryForDateProvider =
    FutureProvider.family<DailyBpSummary?, DateTime>((ref, date) async {
      final readings = await ref.watch(bpForDateProvider(date).future);
      final today = dayOf(DateTime.now());
      if (!dayOf(date).isBefore(today)) {
        final aktiia = ref.read(aktiiaClientProvider);
        final last = _bpLastFetch[dayOf(date)];
        final throttled =
            last != null &&
            DateTime.now().difference(last) < const Duration(seconds: 30);
        if (!throttled && await aktiia.isLoggedIn) {
          _bpLastFetch[dayOf(date)] = DateTime.now();
          Future(() async {
            try {
              final from = dayOf(date);
              final fresh = await aktiia.getMeasurements(
                from,
                from.add(const Duration(days: 1)),
              );
              if (fresh.length > readings.length) {
                await ref
                    .read(databaseProvider)
                    .insertBpMeasurements(
                      fresh
                          .map(
                            (m) => BpMeasurementsCompanion.insert(
                              measuredAt: m.dateTime,
                              timezone: Value(m.timezone),
                              systolic: m.systolic,
                              diastolic: m.diastolic,
                              heartRate: m.heartRate,
                              measurementType: Value(m.measurementType),
                              dayNightTag: Value(m.dayNightTag),
                              isBedTime: Value(m.isBedTime),
                              isWakeUpTime: Value(m.isWakeUpTime),
                            ),
                          )
                          .toList(),
                    );
                ref.invalidate(bpForDateProvider(date));
              }
            } catch (_) {}
          });
        }
      }
      return buildBpSummaryFromRecords(date, readings);
    });

final aktiiasDailyBpProvider = FutureProvider.family<DailyBpSummary?, DateTime>(
  (ref, date) => ref.watch(bpSummaryForDateProvider(date).future),
);

final bpPeriodReadingsProvider =
    FutureProvider.family<
      List<BpMeasurement>,
      ({DateTime start, DateTime end})
    >((ref, range) {
      ref.watch(syncStatusListenerProvider);
      return ref.watch(databaseProvider).getBpInRange(range.start, range.end);
    });

/// Per-day summaries for the week starting [weekStart].
final bpWeekSummaryProvider =
    FutureProvider.family<List<DailyBpSummary>, DateTime>((
      ref,
      weekStart,
    ) async {
      ref.watch(syncStatusListenerProvider);
      final readings = await ref
          .watch(databaseProvider)
          .getBpForWeek(weekStart);
      final byDay = <DateTime, List<BpMeasurement>>{};
      for (final m in readings) {
        byDay.putIfAbsent(dayOf(m.measuredAt.toLocal()), () => []).add(m);
      }
      final days = byDay.keys.toList()..sort();
      return [for (final d in days) buildBpSummaryFromRecords(d, byDay[d]!)!];
    });

// ---------------------------------------------------------------------------
// Body battery
// ---------------------------------------------------------------------------

/// Garmin Body Battery for [date]; stored JSON first, then the API, then a
/// single point from the computed Energie score.
final bodyBatteryReportProvider =
    FutureProvider.family<BodyBatteryReport?, DateTime>((ref, date) async {
      ref.watch(syncStatusListenerProvider);
      final db = ref.watch(databaseProvider);
      final wellness = await db.getWellnessForDate(date);
      log('[BB] bodyBatteryJson present: ${wellness?.bodyBatteryJson != null}');
      final stored = wellness?.bodyBatteryJson;
      if (stored != null) {
        final report = BodyBatteryReport.fromStored(
          date,
          stored,
          charged: wellness?.bodyBatteryCharged,
          drained: wellness?.bodyBatteryDrained,
        );
        if (report != null) return report;
      }

      final garmin = ref.read(garminClientProvider);
      if (await garmin.isLoggedIn) {
        try {
          final report = await garmin.getBodyBattery(date);
          if (report != null && report.samples.isNotEmpty) {
            final json = jsonEncode(
              report.samples
                  .map((s) => [s.timestamp.millisecondsSinceEpoch, s.value])
                  .toList(),
            );
            await db.upsertWellness(
              WellnessRecordsCompanion(
                date: Value(dayOf(date)),
                source: const Value('garmin_api'),
                bodyBatteryJson: Value(json),
                bodyBatteryCharged: Value(report.charged),
                bodyBatteryDrained: Value(report.drained),
              ),
            );
            return report;
          }
        } catch (_) {}
      }

      final hrv = await db.getHrvForDate(date);
      final energie = hrv?.computedEnergie;
      if (energie != null && energie > 0) {
        log('[BB] using computedEnergie=$energie for $date');
        final sleep = await db.getSleepForDate(date);
        final at = sleep?.sleepEnd ?? DateTime.now();
        return BodyBatteryReport(
          date: date,
          samples: [BodyBatterySample(at.toUtc(), energie.round())],
        );
      }
      return null;
    });

// ---------------------------------------------------------------------------
// Scores & training load
// ---------------------------------------------------------------------------

final dayScoresProvider = FutureProvider.family<DayScores, DateTime>((
  ref,
  date,
) async {
  final db = ref.watch(databaseProvider);
  ref.watch(syncStatusListenerProvider);
  final day = dayOf(date);

  final hrv = await ref.watch(hrvForDateProvider(day).future);
  var sleep = await db.getSleepForDate(day);
  final bp = await ref.watch(bpSummaryForDateProvider(day).future);
  final wellness = await ref.watch(wellnessForDateProvider(day).future);
  final activities = await db.getActivitiesForDate(day);
  // Before last night's sleep has synced, fall back to the previous night.
  if (sleep == null && day == dayOf(DateTime.now())) {
    sleep = await db.getSleepForDate(day.subtract(const Duration(days: 1)));
  }

  final profile = await ref.watch(userProfileProvider.future);
  final age = profile.age?.round() ?? 30;
  final yesterday = await db.getScoreForDate(
    day.subtract(const Duration(days: 1)),
  );
  final sleepHistory = sleep == null
      ? const <SleepRecord>[]
      : await db.getSleepBefore(sleep.date);

  var scores = const ScoreCalculator().calculateAll(
    date: day,
    hrv: hrv == null ? null : _hrvFromRecord(hrv),
    sleep: sleep == null ? null : sleepFromRecord(sleep),
    bp: bp,
    wellness: wellness == null ? null : _wellnessFromRecord(wellness),
    activities: activities.map(decodeActivityRecord).toList(),
    previousLoad: yesterday?.strainScore ?? 0.0,
    sleepHistory: sleepHistory,
    sleepOrientation: sleep == null
        ? null
        : await loadSleepOrientation(db, sleep),
    userAge: age,
  );

  // Prefer stored values for days synced from other sources.
  final stored = await db.getScoreForDate(day);
  if (stored != null) {
    final storedStrain = (stored.strainScore ?? 0).clamp(0.0, 2000.0);
    scores = DayScores(
      date: day,
      recovery:
          scores.recovery ??
          (stored.recoveryScore == null
              ? null
              : RecoveryScore(
                  score: stored.recoveryScore,
                  recommendation: stored.recommendation ?? 'rest',
                )),
      sleep:
          scores.sleep ??
          (stored.sleepScore == null
              ? null
              : SleepScore(
                  score: stored.sleepScore!,
                  duration: Duration.zero,
                  need: const Duration(hours: 8),
                  deepPercent: 0,
                  remPercent: 0,
                  efficiency: 0,
                )),
      strain: StrainScore(
        score: activities.isNotEmpty
            ? activities.fold<double>(0, (sum, a) => sum + effectiveLoad(a))
            : storedStrain,
        zones: scores.strain.zones,
      ),
      bloodPressure: scores.bloodPressure,
    );
  }
  if (stored == null) {
    scores = DayScores(
      date: scores.date,
      recovery: scores.recovery,
      sleep: scores.sleep,
      strain: StrainScore(
        score: activities.fold<double>(0, (sum, a) => sum + effectiveLoad(a)),
        zones: scores.strain.zones,
      ),
      bloodPressure: scores.bloodPressure,
    );
  }
  return scores;
});

/// Acute/chronic load (ATL 7-day, CTL 42-day EWMA) and the athlete's
/// typical daily range, shared with the desktop app.
typedef TrainingLoadMetrics = TrainingLoadSummary;

final trainingLoadProvider = FutureProvider<TrainingLoadMetrics>((ref) async {
  ref.watch(syncStatusListenerProvider);
  ref.watch(fullSyncListenerProvider);
  return TrainingLoadSummary.of(
    await readTrainingLoadHistory(ref.watch(databaseProvider)),
  );
});

/// Highest single-day load ever recorded.
final peakLoadProvider = FutureProvider<double>((ref) async {
  ref.watch(syncStatusListenerProvider);
  final scores = await ref.read(databaseProvider).getAllScores();
  return scores.fold<double>(
    0,
    (m, s) => math.max(m, (s.strainScore ?? 0).clamp(0.0, 2000.0)),
  );
});

/// CTL/ATL/TSB from the first available load through today. The card independently
/// selects its display window (60 days by default), preserving all earlier load.
final trainingFormSeriesProvider = FutureProvider<List<FormPoint>>((ref) async {
  ref.watch(syncStatusListenerProvider);
  ref.watch(fullSyncListenerProvider);
  return (await readTrainingLoadHistory(ref.watch(databaseProvider))).points;
});

/// Dashboard training-monitor card.
class TrainingMonitorSummary {
  const TrainingMonitorSummary({
    required this.dayLoad,
    required this.ctl,
    required this.atl,
    required this.optimalLow,
    required this.optimalHigh,
    this.vo2max,
    this.vo2maxCycling,
    required this.weekHours,
    required this.previousWeekHours,
    required this.weekKm,
    required this.previousWeekKm,
    required this.weekLoad,
  });

  final double dayLoad;
  final double ctl;
  final double atl;
  final double optimalLow;
  final double optimalHigh;
  final double? vo2max;
  final double? vo2maxCycling;
  final double weekHours;
  final double previousWeekHours;
  final double weekKm;
  final double previousWeekKm;
  final double weekLoad;

  double get tsb => ctl - atl;
}

final trainingMonitorProvider =
    FutureProvider.family<TrainingMonitorSummary, DateTime>((ref, date) async {
      ref.watch(syncStatusListenerProvider);
      ref.watch(fullSyncListenerProvider);
      final db = ref.watch(databaseProvider);
      final scores = await ref.watch(dayScoresProvider(date).future);
      final load = await ref.watch(trainingLoadProvider.future);

      double? vo2, vo2Bike;
      for (final w in (await db.getWellnessRange(30)).reversed) {
        vo2 ??= w.vo2max;
        vo2Bike ??= w.vo2maxCycling;
      }

      final day = dayOf(date);
      final monday = weekStartOf(
        day,
        mondayFirst: ref.watch(weekStartsOnMondayProvider),
      );
      final prevMonday = monday.subtract(const Duration(days: 7));
      final nextMonday = monday.add(const Duration(days: 7));
      final activities = await db.getActivitiesInRange(28);
      var weekSec = 0.0,
          prevSec = 0.0,
          weekM = 0.0,
          prevM = 0.0,
          weekLoad = 0.0;
      for (final a in activities) {
        final d = dayOf(a.startDate);
        if (!d.isBefore(monday) && d.isBefore(nextMonday)) {
          weekSec += a.durationSeconds;
          weekM += a.distanceMeters ?? 0;
          weekLoad += effectiveLoad(a);
        } else if (!d.isBefore(prevMonday) && d.isBefore(monday)) {
          prevSec += a.durationSeconds;
          prevM += a.distanceMeters ?? 0;
        }
      }

      return TrainingMonitorSummary(
        dayLoad: scores.strain.score,
        ctl: load.ctl,
        atl: load.atl,
        optimalLow: load.optimalLow,
        optimalHigh: load.optimalHigh,
        vo2max: vo2,
        vo2maxCycling: vo2Bike,
        weekHours: weekSec / 3600,
        previousWeekHours: prevSec / 3600,
        weekKm: weekM / 1000,
        previousWeekKm: prevM / 1000,
        weekLoad: weekLoad,
      );
    });

// ---------------------------------------------------------------------------
// Garmin plan & calendar
// ---------------------------------------------------------------------------

final trainingPlanMetaProvider = FutureProvider<TrainingPlanMeta?>((ref) async {
  ref.watch(syncStatusListenerProvider);
  final garmin = ref.read(garminClientProvider);
  if (!await garmin.isLoggedIn) return null;
  try {
    return await garmin.getTrainingPlanMeta();
  } catch (_) {
    return null;
  }
});

final scheduledWorkoutsProvider = FutureProvider<List<ScheduledWorkout>>((
  ref,
) async {
  ref.watch(syncStatusListenerProvider);
  final rows = await ref.read(databaseProvider).getUpcomingWorkouts();
  return rows.map(scheduledWorkoutFromRecord).toList();
});

// ---------------------------------------------------------------------------
// Activity list (paginated)
// ---------------------------------------------------------------------------

class ActivityListState {
  const ActivityListState({
    this.activities = const [],
    this.isLoading = false,
    this.hasMore = true,
  });

  final List<GarminActivity> activities;
  final bool isLoading;
  final bool hasMore;

  ActivityListState copyWith({
    List<GarminActivity>? activities,
    bool? isLoading,
    bool? hasMore,
  }) => ActivityListState(
    activities: activities ?? this.activities,
    isLoading: isLoading ?? this.isLoading,
    hasMore: hasMore ?? this.hasMore,
  );
}

final activityListProvider =
    StateNotifierProvider<ActivityListNotifier, ActivityListState>(
      (ref) => ActivityListNotifier(ref),
    );

class ActivityListNotifier extends StateNotifier<ActivityListState> {
  ActivityListNotifier(this._ref) : super(const ActivityListState()) {
    _loadFirst();
    _ref.listen<int>(syncStatusListenerProvider, (_, _) => refresh());
    _ref.listen<int>(fullSyncListenerProvider, (_, _) => refresh());
  }

  final Ref _ref;
  int _page = 0;
  bool _loadingMore = false;

  static const _pageSize = 20;

  Future<void> _loadFirst() async {
    state = state.copyWith(isLoading: true);
    final rows = await _ref.read(databaseProvider).getActivitiesPaginated(0);
    if (!mounted) return;
    _page = 0;
    state = state.copyWith(
      activities: rows.map(decodeActivityRecord).toList(),
      isLoading: false,
      hasMore: rows.length >= _pageSize,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, hasMore: true);
    await _loadFirst();
  }

  Future<void> loadMore() async {
    if (_loadingMore || !state.hasMore) return;
    _loadingMore = true;
    state = state.copyWith(isLoading: true);
    try {
      final rows = await _ref
          .read(databaseProvider)
          .getActivitiesPaginated(_page + 1);
      if (!mounted) return;
      _page++;
      state = state.copyWith(
        activities: [...state.activities, ...rows.map(decodeActivityRecord)],
        isLoading: false,
        hasMore: rows.length >= _pageSize,
      );
    } finally {
      _loadingMore = false;
    }
  }
}
