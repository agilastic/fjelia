import 'dart:isolate';

import 'package:fjelia_core/services/hilo/hilo_context.dart';
import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/pulse_rate_variability.dart';
import 'package:fjelia_core/utils/log.dart';

import '../db/database.dart';
import 'hilo_archive_store.dart';
import 'hilo_sleep_import.dart';

/// Saves each night's pulse rate variability (PRV) from the bracelet's
/// recordings while it saw you asleep, as the bracelet's own night HRV
/// beside the other devices' ([AppDatabase.saveHrvNight]). An estimate from
/// the pulse at the wrist: never merged into the night's HRV, which stays
/// with the devices that measure it. Nights already saved are not computed
/// again, except the last two days'. Returns how many nights were saved.
Future<int> importHiloPrv(
  HiloArchiveStore store,
  AppDatabase db, {
  DateTime? now,
}) async {
  final clock = now ?? DateTime.now();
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
  final recent = DateTime(clock.year, clock.month, clock.day - 1);
  final nights = [
    for (final n in hiloSleepNights(hiloActivityWindows(records)))
      // The last window may still be open: only nights over an hour ago.
      if (clock.difference(n.end) >= const Duration(hours: 1))
        (night: n, day: _day(n.end.toLocal())),
  ].where((n) => !done.contains(n.day) || !n.day.isBefore(recent)).toList();
  if (nights.isEmpty) return 0;

  await store.decodeRecordings();
  final byNight = <DateTime, List<({List<int> samples, int rate})>>{};
  for (final row in await store.db.rows(
    'SELECT id FROM recordings ORDER BY measured_at',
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
  if (byNight.isEmpty) return 0;
  final results = await Isolate.run(
    () => {
      for (final e in byNight.entries)
        e.key: nightlyPrv([
          for (final r in e.value) pulseRateOf(r.samples, r.rate),
        ]),
    },
  );
  var saved = 0;
  for (final e in results.entries) {
    final prv = e.value;
    if (prv == null) continue;
    await db.saveHrvNight(
      e.key,
      hiloSleepSource,
      prv.rmssd,
      coverage: prv.coverage,
    );
    saved++;
  }
  if (saved > 0) log('[HiloPrv] $saved nights of pulse variability');
  return saved;
}

DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);
