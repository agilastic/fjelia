import 'dart:async';
import 'dart:isolate';

import 'package:drift/drift.dart' show Value, Variable;
import 'package:fjelia_core/services/hilo/hilo_context.dart';
import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/pulse_rate_variability.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';

import '../db/database.dart';
import 'hilo_archive_store.dart';
import 'hilo_sleep_import.dart';

/// Raised whenever how the bracelet's night pulse variability is worked out
/// changes: a new version computes the open nights once more.
const hiloPrvAlgoVersion = 1;
const _derivation = 'prv';

/// How long the bracelet's night data stays in the archive after it came:
/// well past [hiloNightFinalAfter], so every night is final before it goes.
const hiloContextKept = Duration(days: 7);

/// How long after a night's end its saved pulse variability may still change.
const hiloNightFinalAfter = Duration(hours: 12);

/// Saves each night's pulse rate variability (PRV) from the bracelet's
/// recordings while it saw you asleep, as the bracelet's own night HRV
/// beside the other devices' ([AppDatabase.saveHrvNight]). It is the
/// night's HRV where no source ranked above the bracelet has one (the
/// sleep order). Nights already saved are not computed again, except the
/// last two days'. Returns how many nights were saved.
Future<int> importHiloPrv(
  HiloArchiveStore store,
  AppDatabase db, {
  DateTime? now,
}) async {
  final clock = now ?? DateTime.now();
  // Nothing new from the bracelet since a run that left no night open:
  // nothing to compute.
  final key = await store.signalKey();
  final mark = await db.derivationMark(hiloSleepSource, _derivation);
  if (mark != null &&
      mark.algoVersion == hiloPrvAlgoVersion &&
      mark.inputKey == key) {
    return 0;
  }
  // A night not over yet may end by the clock alone (an hour after it):
  // then the next run must look again, even without new data.
  var open = false;
  Future<void> marked() => db.saveDerivationMark(
    hiloSleepSource,
    _derivation,
    algoVersion: hiloPrvAlgoVersion,
    inputKey: open ? null : key,
  );
  final records = [
    for (final frames in await store.contextFrames())
      ...parseHiloContext(frames),
  ];
  final done = {
    for (final n in await (db.select(
      db.hrvNightSources,
    )..where((t) => t.source.equals(hiloSleepSource))).get())
      n.date,
  };
  final windows = hiloActivityWindows(records);
  open = hiloSleepNights(windows).any((n) => !hiloNightOver(n, windows, clock));
  final nights =
      [
            for (final n in hiloSleepNights(windows))
              if (hiloNightOver(n, windows, clock))
                (night: n, day: _day(n.end.toLocal())),
          ]
          // A saved night is final once the bracelet has had time to send all of
          // it: its recordings come with the next transfers, not days later.
          .where(
            (n) =>
                !done.contains(n.day) ||
                clock.difference(n.night.end) < hiloNightFinalAfter,
          )
          .toList();
  if (nights.isEmpty) {
    await marked();
    return 0;
  }

  await store.decodeRecordings();
  // Only the recordings of the nights still to compute.
  final since = nights
      .map((n) => n.night.start)
      .reduce((a, b) => a.isBefore(b) ? a : b)
      .toUtc()
      .toIso8601String();
  final byNight = <DateTime, List<({List<int> samples, int rate})>>{};
  for (final row in await store.db.rows(
    'SELECT id FROM recordings WHERE measured_at IS NULL OR measured_at >= ? '
    'ORDER BY measured_at',
    [Variable(since)],
  )) {
    final r = HiloRecording.parse(
      await store.recordingBytes(row['id'] as String),
    );
    if (r == null) continue;
    for (final n in nights) {
      if (!r.start.isBefore(n.night.start) && r.start.isBefore(n.night.end)) {
        (byNight[n.day] ??= []).add((samples: r.samples, rate: r.sampleRateHz));
      }
    }
  }
  if (byNight.isEmpty) {
    await marked();
    return 0;
  }
  final results = await _prvOff(byNight);
  var saved = 0;
  for (final e in results.entries) {
    final prv = e.value;
    if (prv == null) continue;
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(e.key),
        hrvLastNight: Value(prv.rmssd),
        source: const Value(hiloSleepSource),
      ),
    );
    await db.saveHrvNight(
      e.key,
      hiloSleepSource,
      prv.rmssd,
      coverage: prv.coverage,
    );
    saved++;
  }
  if (saved > 0) log('[HiloPrv] $saved nights of pulse variability');
  await marked();
  return saved;
}

/// The bracelet's own nights, its sleep and its pulse variability, from its
/// archive: they need no cloud and no watch. Returns whether any was saved.
Future<bool> importHiloNights(
  HiloArchiveStore store,
  AppDatabase db, {
  DateTime? now,
}) async {
  final slept = await importHiloSleep(store, db, now: now);
  final prv = await importHiloPrv(store, db, now: now);
  // Its night data once worked out and final: the archive stays small.
  final gone = await store.forgetContext(
    before: (now ?? DateTime.now()).subtract(hiloContextKept),
  );
  if (gone > 0) log('[HiloNights] forgot $gone night frames');
  return slept + prv > 0;
}

/// Runs [import] after each of the bracelet's syncs, whether or not it
/// uploaded to the cloud: the morning's windows end the night. One run at
/// a time; a sync done while one runs is covered by it. A run still going
/// after [stuckAfter] counts as stuck: the next sync starts a new one, so
/// one run that never ends cannot stop the blood pressure and the nights
/// of every later sync (it did: 16 Dec 2026, nothing after 22:46).
StreamSubscription<HiloSyncState> importAfterHiloSync(
  Stream<HiloSyncState> states,
  Future<void> Function() import, {
  Duration stuckAfter = const Duration(minutes: 5),
  DateTime Function() clock = DateTime.now,
}) {
  Future<void>? running;
  DateTime? started;
  return states.where((s) => s.status == HiloSyncStatus.done).listen((_) {
    if (running != null) {
      final age = clock().difference(started!);
      if (age < stuckAfter) {
        log('[HiloNights] after-sync work still running: this sync is in it');
        return;
      }
      log(
        '[HiloNights] after-sync work stuck for ${age.inMinutes} min: '
        'starting again',
      );
    }
    started = clock();
    late final Future<void> run;
    run = import()
        .catchError((Object e) => log('[HiloNights] import failed: $e'))
        .whenComplete(() {
          if (identical(running, run)) running = null;
        });
    running = run;
  });
}

DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);

/// Each night's pulse variability from its recordings, off the main
/// isolate. Its own function, so the isolate gets the recordings only.
Future<Map<DateTime, NightlyPrv?>> _prvOff(
  Map<DateTime, List<({List<int> samples, int rate})>> byNight,
) => Isolate.run(
  () => {
    for (final e in byNight.entries)
      e.key: nightlyPrv([
        for (final r in e.value) pulseRateOf(r.samples, r.rate),
      ]),
  },
);
