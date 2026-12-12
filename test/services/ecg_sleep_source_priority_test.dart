import 'dart:math' as math;
import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia_core/models/ecg_sleep_staging.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/source_priority_provider.dart';
import 'package:fjelia/services/ecg_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  late AppDatabase db;
  late EcgStorageService ecg;
  var order = <String>[];
  final night = DateTime(2026, 11, 10);
  // 23:00 to 01:00: the H10 night belongs to the 11th, like Garmin's.
  final start = DateTime(2026, 11, 10, 23);
  final day = DateTime(2026, 11, 11);

  Future<List<String>> reader(SourceGroup _) async => order;

  setUp(() async {
    order = ['garmin_api', 'fjelia_ecg'];
    db = AppDatabase(NativeDatabase.memory(), metricPriorityReader: reader);
    ecg = EcgStorageService(db);
    final estimate = EcgSleepStageEstimate(
      createdAt: night,
      epochs: [
        for (var i = 0; i < 240; i++)
          EcgSleepStageEpoch(
            startOffsetSeconds: i * 30,
            stage: i < 120 ? 3 : 2,
            confidence: .9,
          ),
      ],
    );
    await db
        .into(db.ecgRecordings)
        .insert(
          EcgRecordingsCompanion.insert(
            recordingId: 'h10',
            recordedAt: start,
            source: 'polar_h10',
            deviceName: 'Polar H10',
            kind: 'waveform',
            status: 'complete',
            sampleRateHz: const Value(130),
            metadataJson: Value(
              jsonEncode({
                'capture_purpose': 'sleep',
                'sleep_stage_estimate': estimate.toJson(),
              }),
            ),
          ),
        );
    await db.upsertSleep(
      SleepRecordsCompanion(
        date: Value(day),
        totalSleepSeconds: const Value(7 * 3600),
        deepSleepSeconds: const Value(3600),
        remSleepSeconds: const Value(5400),
        lightSleepSeconds: const Value(5 * 3600 - 1800),
        awakeSleepSeconds: const Value(600),
        sleepScore: const Value(81),
        sleepStart: Value(DateTime(2026, 11, 10, 22, 50)),
        sleepEnd: Value(DateTime(2026, 11, 11, 6, 10)),
        phasesJson: const Value('[{"p":"garmin"}]'),
        source: const Value('garmin_api'),
      ),
    );
  });
  tearDown(() => db.close());

  test('a night replaced by the H10 comes back when Garmin ranks first '
      'again', () async {
    // Below Garmin, the H10 summary leaves Garmin's night alone.
    await ecg.reprocessSavedSleepStageSummaries();
    var stored = (await db.getSleepForDate(day))!;
    expect(stored.totalSleepSeconds, 7 * 3600);
    expect(stored.source, 'garmin_api');

    // Ranked first, it replaces the night's stages.
    order = ['fjelia_ecg', 'garmin_api'];
    await db.reapplyHrvNightPriority();
    stored = (await db.getSleepForDate(day))!;
    expect(stored.totalSleepSeconds, 2 * 3600);
    expect(stored.phasesJson, isNot('[{"p":"garmin"}]'));
    // The score was never the H10's.
    expect(stored.sleepScore, 81);

    // Back down: Garmin's night returns without a Garmin sync.
    order = ['garmin_api', 'fjelia_ecg'];
    await db.reapplyHrvNightPriority();
    stored = (await db.getSleepForDate(day))!;
    expect(stored.totalSleepSeconds, 7 * 3600);
    expect(stored.deepSleepSeconds, 3600);
    expect(stored.phasesJson, '[{"p":"garmin"}]');
    expect(stored.sleepEnd, DateTime(2026, 11, 11, 6, 10));
    expect(stored.source, 'garmin_api');
    final origins = await db.getMetricOrigins('sleep_records', day);
    expect(origins['total_sleep_seconds']!.source, 'garmin_api');
    expect(origins['phases_json']!.source, 'garmin_api');

    // A later Garmin night still replaces it normally.
    await db.upsertSleep(
      SleepRecordsCompanion(
        date: Value(day),
        totalSleepSeconds: const Value(6 * 3600),
        deepSleepSeconds: const Value(1800),
        remSleepSeconds: const Value(3600),
        lightSleepSeconds: const Value(4 * 3600 + 1800),
        awakeSleepSeconds: const Value(300),
        source: const Value('garmin_api'),
      ),
    );
    expect((await db.getSleepForDate(day))!.totalSleepSeconds, 6 * 3600);
  });

  test('a night an older version kept in the recording goes back to its '
      'device', () async {
    // As an older version left it: the day shows the H10 night, Garmin's
    // night only in the recording's metadata, not under Garmin.
    order = ['fjelia_ecg', 'garmin_api'];
    await ecg.reprocessSavedSleepStageSummaries();
    await db.delete(db.deviceSleepNights).go();
    final row = await (db.select(
      db.ecgRecordings,
    )..where((t) => t.recordingId.equals('h10'))).getSingle();
    final metadata = jsonDecode(row.metadataJson) as Map<String, dynamic>
      ..['displaced_night'] = {
        'source': 'garmin_api',
        'values': {
          'total_sleep_seconds': 7 * 3600,
          'deep_sleep_seconds': 3600,
          'rem_sleep_seconds': 5400,
          'light_sleep_seconds': 5 * 3600 - 1800,
          'awake_sleep_seconds': 600,
          'phases_json': '[{"p":"garmin"}]',
        },
        'origins': {},
      }
      ..remove('sleep_stage_summary_priority');
    await (db.update(
      db.ecgRecordings,
    )..where((t) => t.recordingId.equals('h10'))).write(
      EcgRecordingsCompanion(metadataJson: Value(jsonEncode(metadata))),
    );

    order = ['garmin_api', 'fjelia_ecg'];
    // An older version's recording: not summed up by this one yet.
    await db.clearDerivationMarks('polar_h10');
    await ecg.reprocessSavedSleepStageSummaries();
    final nights = {
      for (final n in await db.select(db.deviceSleepNights).get()) n.source: n,
    };
    expect(nights['garmin_api']!.totalSleepSeconds, 7 * 3600);
    expect(nights['fjelia_ecg']!.totalSleepSeconds, 2 * 3600);
    final stored = (await db.getSleepForDate(day))!;
    expect(stored.phasesJson, '[{"p":"garmin"}]');
    final kept =
        jsonDecode(
              (await (db.select(
                    db.ecgRecordings,
                  )..where((t) => t.recordingId.equals('h10'))).getSingle())
                  .metadataJson,
            )
            as Map<String, dynamic>;
    expect(kept.containsKey('displaced_night'), isFalse);
  });

  /// Ten minutes of synthetic ECG from the start of the night (no real
  /// data): R waves with intervals of 950 and 1050 ms in turn, so an RMSSD
  /// of 100 ms.
  Future<void> heartbeats() async {
    const hz = 130.0;
    final beats = <double>[];
    for (var t = .5; t < 600; t += beats.length.isEven ? .95 : 1.05) {
      beats.add(t);
    }
    final samples = <int>[];
    for (var i = 0; i < 600 * hz; i++) {
      final t = i / hz;
      var v = 0.0;
      for (final b in beats) {
        final d = t - b;
        if (d.abs() > .5) continue;
        v +=
            1500 * math.exp(-math.pow(d / .012, 2)) +
            250 * math.exp(-math.pow((d - .25) / .05, 2));
      }
      samples.add(v.round());
    }
    for (var c = 0; c * 73 < samples.length; c++) {
      final part = samples.sublist(
        c * 73,
        math.min(samples.length, c * 73 + 73),
      );
      await db
          .into(db.ecgSampleChunks)
          .insert(
            EcgSampleChunksCompanion.insert(
              recordingId: 'h10',
              sequence: c,
              dataJson: jsonEncode({
                'offset_us': (c * 73 / hz * 1e6).round(),
                'uv': part,
              }),
            ),
          );
    }
  }

  test('a recording summed up once is not read again', () async {
    expect(await ecg.reprocessSavedSleepStageSummaries(), 1);
    expect(await ecg.reprocessSavedSleepStageSummaries(), 0);
    // Nor after a change of order: that only picks the night shown.
    order = ['fjelia_ecg', 'garmin_api'];
    expect(await ecg.reprocessSavedSleepStageSummaries(), 0);
    await db.reapplyHrvNightPriority();
    expect((await db.getSleepForDate(day))!.totalSleepSeconds, 2 * 3600);
  });

  test(
    'the H10 night gives the night HRV, unless a watch ranks first',
    () async {
      await heartbeats();
      order = ['fjelia_ecg', 'garmin_api'];
      await ecg.reprocessSavedSleepStageSummaries();
      final hrv = (await db.getHrvForDate(day))!;
      expect(hrv.hrvLastNight, closeTo(100, 10));
      expect(hrv.source, 'fjelia_ecg');

      // Garmin first: Garmin's own value replaces it, a later H10 one stays out.
      order = ['garmin_api', 'fjelia_ecg'];
      await db.upsertHrv(
        HrvRecordsCompanion(
          date: Value(day),
          hrvLastNight: const Value(38),
          source: const Value('garmin_api'),
        ),
      );
      await ecg.reprocessSavedSleepStageSummaries();
      expect((await db.getHrvForDate(day))!.hrvLastNight, 38);
    },
  );

  test('the H10 night is kept whole under the H10, whoever leads', () async {
    await heartbeats();
    // Garmin leads: the H10's own HRV and resting heart rate still stay
    // under the H10, as derived from its ECG.
    order = ['garmin_api', 'fjelia_ecg'];
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(day),
        hrvLastNight: const Value(38),
        restingHeartRate: const Value(49),
        source: const Value('garmin_api'),
      ),
    );
    await ecg.reprocessSavedSleepStageSummaries();
    final nights = {
      for (final n in await db.select(db.hrvNightSources).get()) n.source: n,
    };
    final h10 = nights['fjelia_ecg']!;
    expect(h10.rmssd, closeTo(100, 10));
    expect(h10.restingHr, isNotNull, reason: 'derived from the ECG');
    expect(h10.kind, 'derived');
    expect(nights['garmin_api']!.rmssd, 38);
    expect(nights['garmin_api']!.restingHr, 49);
    expect(nights['garmin_api']!.kind, 'measured');
  });

  test('the HRV tile alone starts the backfill and shows the H10 night, '
      'with the order already loaded', () async {
    await heartbeats();
    order = ['fjelia_ecg', 'garmin_api'];
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        sourcePriorityProvider.overrideWith(
          () => _Priorities({'sleep': order}),
        ),
      ],
    );
    addTearDown(container.dispose);
    final seen = <double?>[];
    container.listen(
      hrvForDateProvider(day),
      (_, next) => seen.add(next.valueOrNull?.hrvLastNight),
      fireImmediately: true,
    );
    // Nothing but the HRV reader is watched: it reads again once done.
    for (var i = 0; i < 300 && seen.whereType<double>().isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(seen.whereType<double>().single, closeTo(100, 10));
  });
}

class _Priorities extends SourcePriorityNotifier {
  _Priorities(this.groups);
  final Map<String, List<String>> groups;
  @override
  Future<Map<String, List<String>>> build() async => groups;
}
