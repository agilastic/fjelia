import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:fjelia_core/models/heart_rate.dart';
import 'package:fjelia_core/services/btwop_device_family.dart';
import 'package:fjelia_core/services/btwop_framing.dart';
import 'package:fjelia_core/services/btwop_night_hrv.dart';
import 'package:fjelia_core/services/btwop_sleep.dart';
import 'package:fjelia_core/services/btwop_steps.dart';
import 'package:fjelia_core/services/wear_timeline.dart' show stepsSlotMetric;
import 'package:fjelia_core/services/btwop_stress.dart';
import 'package:fjelia_core/services/btwop_protocol.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../db/database.dart';

Future<Directory> btwopHistoryDirectory() async => Directory(
  p.join((await getApplicationSupportDirectory()).path, 'whoop_history'),
);

abstract class BtwopHistorySink {
  /// Completion means raw bytes and decoded samples are durable, so an ACK is safe.
  Future<int> save(BtwopDevice device, List<BtwopPacket> packets, DateTime now);
}

/// Raw history is kept losslessly in app-private storage, including unknown
/// firmware layouts, R-R intervals, optical registers and motion. No speculative
/// SpO2/sleep/recovery calculation is performed on raw registers.
class BtwopHistoryStore implements BtwopHistorySink {
  BtwopHistoryStore(this.db, this.directory);
  final AppDatabase db;
  final Directory directory;

  @override
  Future<int> save(
    BtwopDevice device,
    List<BtwopPacket> packets,
    DateTime now,
  ) async {
    if (packets.isEmpty) return 0;
    final deviceKey = sha256.convert(utf8.encode(device.id)).toString();
    final dir = Directory(p.join(directory.path, deviceKey));
    await dir.create(recursive: true);
    // Encoding, hashing, packing and decoding about 1,200 frames every few
    // seconds of a sync, off the UI's isolate: on it the app stuttered
    // through a strap's catch-up (16 Dec 2026).
    final id = device.id, family = device.family.storageName;
    final (:hash, :packed, :samples) = await Isolate.run(() {
      final encoded = utf8.encode(
        jsonEncode({
          'version': 1,
          'device': id,
          'family': family,
          'frames': [for (final packet in packets) base64Encode(packet.bytes)],
        }),
      );
      return (
        hash: sha256.convert(encoded).toString(),
        packed: gzip.encode(encoded),
        samples: [
          for (final packet in packets)
            if (packet.sensor(now: now) case final record?
                when record.heartRate != null)
              TimedHeartRate(
                record.timestamp,
                record.heartRate!.toDouble(),
                'whoop',
              ),
        ],
      );
    });
    final target = File(p.join(dir.path, '$hash.json.gz'));
    if (!await target.exists()) {
      final pending = File('${target.path}.pending');
      await pending.writeAsBytes(packed, flush: true);
      await pending.rename(target.path);
    }
    // Archive comes first: even if a DB operation fails, nothing is ACKed and
    // the original packet bytes are available for replay after a decoder update.
    await db.saveHeartRateSamples(samples);
    return samples.length;
  }
}

/// Removes what a strap recorded before [cutoff]: its heart rate and the
/// raw records on this phone, e.g. a second-hand strap's earlier owner's
/// that a first sync brought along. A chunk with later records keeps those;
/// one with none left goes. Returns the heart-rate values removed.
Future<int> deleteBtwopDataBefore(
  AppDatabase db,
  Directory directory,
  DateTime cutoff,
) async {
  final removed =
      await (db.delete(db.heartRateSamples)..where(
            (t) =>
                t.source.equals('whoop') &
                t.measuredAt.isSmallerThanValue(cutoff),
          ))
          .go();
  if (!await directory.exists()) return removed;
  final before = cutoff.millisecondsSinceEpoch ~/ 1000;
  await for (final entry in directory.list(recursive: true)) {
    if (entry is! File || !entry.path.endsWith('.json.gz')) continue;
    final json =
        jsonDecode(utf8.decode(gzip.decode(await entry.readAsBytes())))
            as Map<String, dynamic>;
    final family = DeviceFamily.fromStorageName(json['family'] as String);
    final frames = [
      for (final f in json['frames'] as List) base64Decode(f as String),
    ];
    // A history record's own time: Btwop 5 at byte 15, Btwop 4 at 11.
    int? recorded(List<int> b) {
      final at = family == DeviceFamily.btwop5 ? 15 : 11;
      return b.length > at + 4 && b[btwopHeaderSize(family)] == 47
          ? btwopU32(b, at)
          : null;
    }

    final keep = [
      for (final f in frames)
        if ((recorded(f) ?? before) >= before) f,
    ];
    if (keep.length == frames.length) continue;
    if (keep.any((f) => recorded(f) != null)) {
      final encoded = utf8.encode(
        jsonEncode({...json, 'frames': keep.map(base64Encode).toList()}),
      );
      final target = File(
        p.join(entry.parent.path, '${sha256.convert(encoded)}.json.gz'),
      );
      final pending = File('${target.path}.pending');
      await pending.writeAsBytes(gzip.encode(encoded), flush: true);
      await pending.rename(target.path);
    }
    await entry.delete();
  }
  return removed;
}

/// Raised whenever how the strap's nights are worked out changes: a new
/// version computes every night once more. 2: the strap's steps per day.
/// 3: its blood oxygen per night. 4: its stress per day. 5: its breathing
/// rate per night, and a night ends 10 min after the staged wake-up. 6: a
/// day's stress and steps from that day's records, calm outside the staged
/// sleep.
const btwopNightsAlgoVersion = 6;

const _source = 'whoop';
const _derivation = 'nights';

/// The mark of how far the strap's raw history was removed from the phone.
const _pruned = 'raw_pruned';

/// Saves each finished night the strap saw ([btwopNights]): its HRV,
/// resting heart rate and skin temperature as the strap's own night, and its
/// staged sleep, each under the strap beside the other devices'.
///
/// Final nights are not computed again: the archive is indexed by the time
/// span of each file, and only files from the last final night on (or from
/// the earliest new file, for history that arrives late) are read. Without
/// new files nothing is read. A new [btwopNightsAlgoVersion], removed files
/// or [force] compute everything once more. Returns how many nights were
/// saved.
/// How long the strap's raw history stays on the phone and in a backup once
/// everything is worked out from it: its nights, steps and pulse windows
/// are in the tables then.
const btwopRawKeep = Duration(hours: 24);

/// Raw history older than this goes even when something was not worked out
/// from it (a failing read must not fill the phone).
const btwopRawMaxDays = 30;

/// Removes the strap's raw history files whose records all ended more than
/// [keep] ago, once the nights' import is final beyond them and their pulse
/// windows were read ([pulseWindowsThrough]); after [btwopRawMaxDays] once
/// the nights are final. So nothing that was not worked out yet goes. They
/// leave the archive index with them, so the next import does not take
/// them for lost files. Returns how many went.
Future<int> pruneBtwopRaw(
  AppDatabase db,
  Directory directory, {
  DateTime? now,
  Duration keep = btwopRawKeep,
  DateTime? pulseWindowsThrough,
}) async {
  final finalThrough = (await db.derivationMark(
    _source,
    _derivation,
  ))?.finalThrough;
  if (finalThrough == null) return 0;
  final clock = now ?? DateTime.now();
  final before = clock.subtract(keep);
  final latest = clock.subtract(const Duration(days: btwopRawMaxDays));
  final windows = pulseWindowsThrough;
  final old = [
    for (final f in await db.archiveFilesOf(_source))
      if (f.lastAt case final last?
          when last.isBefore(finalThrough) &&
              (last.isBefore(latest) ||
                  (last.isBefore(before) &&
                      windows != null &&
                      !last.isAfter(windows))))
        (name: f.name, last: last),
  ];
  if (old.isEmpty) return 0;
  for (final f in old) {
    final file = File(p.join(directory.path, f.name));
    if (file.existsSync()) await file.delete();
  }
  await db.updateArchiveFiles(_source, gone: [for (final f in old) f.name]);
  // How far raw history is gone: the nights up to there are never taken
  // back by a later import (they were worked out from these files).
  var through = (await db.derivationMark(_source, _pruned))?.finalThrough;
  for (final f in old) {
    if (through == null || f.last.isAfter(through)) through = f.last;
  }
  await db.saveDerivationMark(
    _source,
    _pruned,
    algoVersion: 1,
    finalThrough: through,
  );
  log('[Btwop] raw history worked out removed: ${old.length} files');
  return old.length;
}

Future<int> importBtwopNights(
  AppDatabase db,
  Directory directory, {
  DateTime? now,
  bool force = false,
}) {
  // Callers that share one strap sync (the automatic one, a blood pressure
  // round, the app's start) would each read the same files at once: they
  // wait for the run under way instead.
  final running = _importRunning;
  if (running != null && !force) return running;
  final run = _importNights(db, directory, now: now, force: force);
  _importRunning = run;
  return run.whenComplete(() {
    if (identical(_importRunning, run)) _importRunning = null;
  });
}

Future<int>? _importRunning;

/// How many imports have read the archive; for tests.
@visibleForTesting
int btwopImportRuns = 0;

Future<int> _importNights(
  AppDatabase db,
  Directory directory, {
  DateTime? now,
  required bool force,
}) async {
  btwopImportRuns++;
  final clock = now ?? DateTime.now();
  final index = await _indexArchive(db, directory);
  final mark = await db.derivationMark(_source, _derivation);
  final full =
      force ||
      index.gone > 0 ||
      mark == null ||
      mark.algoVersion != btwopNightsAlgoVersion ||
      mark.finalThrough == null;
  if (!full && index.added.isEmpty) {
    log('[Btwop] nights: nothing new in the archive');
    return 0;
  }
  // Read from the noon before the last final night, or before the earliest
  // new record, whichever is first.
  DateTime? from;
  if (!full) {
    from = _noonBefore(mark.finalThrough!);
    for (final f in index.added) {
      if (f.firstAt case final t? when t.isBefore(from!)) from = _noonBefore(t);
    }
  }
  // A day's own values (steps, stress) need that whole day: they are read
  // from the midnight before [from]. From noon on, each import after the
  // morning's night was final read today from 12:00 and kept today's steps
  // and stress as they were at noon (23 Dec 2026: 458 steps after a run).
  final dayFrom = from == null
      ? null
      : DateTime(from.toLocal().year, from.toLocal().month, from.toLocal().day);
  final paths = [
    for (final f in index.files)
      if (f.lastAt != null && (dayFrom == null || !f.lastAt!.isBefore(dayFrom)))
        p.join(directory.path, f.name),
  ];
  final open = from == null
      ? null
      : DateTime(from.toLocal().year, from.toLocal().month, from.toLocal().day);
  bool inOpen(DateTime day) => open == null || day.isAfter(open);
  // Raw history worked out is removed from the phone
  // ([pruneBtwopRaw]): a night up to the day after the last removed record
  // was worked out (partly) from files that are gone, and stays as saved.
  final pruned = (await db.derivationMark(_source, _pruned))?.finalThrough;
  final kept = pruned == null
      ? null
      : DateTime(
          pruned.toLocal().year,
          pruned.toLocal().month,
          pruned.toLocal().day + 1,
        );
  bool inCovered(DateTime day) =>
      inOpen(day) && (kept == null || day.isAfter(kept));
  // A day's own values (stress, steps) need only that day's records: only
  // the day of the last removed record is partly gone. The night rule above
  // also kept out the day after, so today, every day anew as the removal
  // moved on, had no stress and no steps from the strap (23 Dec 2026).
  final prunedDay = pruned == null
      ? null
      : DateTime(
          pruned.toLocal().year,
          pruned.toLocal().month,
          pruned.toLocal().day,
        );
  bool dayCovered(DateTime day) =>
      (dayFrom == null || !day.isBefore(dayFrom)) &&
      (prunedDay == null || day.isAfter(prunedDay));
  final prior = open == null
      ? const <double>[]
      : [
          for (final r
              in await (db.select(db.hrvNightSources)
                    ..where(
                      (t) =>
                          t.source.equals(_source) &
                          t.date.isSmallerOrEqualValue(open) &
                          t.skinTempC.isNotNull(),
                    )
                    ..orderBy([(t) => OrderingTerm.asc(t.date)]))
                  .get())
            r.skinTempC!,
        ];
  final read = await _readNights(
    paths,
    clock,
    from,
    prior,
    dayFrom: dayFrom,
    // The night into that day, as saved: where its calm blocks were sleep.
    knownSleeps: dayFrom == null
        ? const []
        : [
            for (final n
                in await (db.select(db.deviceSleepNights)..where(
                      (t) =>
                          t.source.equals(_source) &
                          t.sleepEnd.isBiggerOrEqualValue(dayFrom) &
                          t.sleepStart.isNotNull(),
                    ))
                    .get())
              (n.sleepStart!, n.sleepEnd!),
          ],
  );
  final nights = [
    for (final n in read.nights)
      if (inOpen(n.day)) n,
  ];
  final sleeps = [
    for (final s in read.sleeps)
      if (inOpen(s.data.date)) s,
  ];
  log(
    '[Btwop] nights: read ${paths.length} of ${index.files.length} files'
    '${full ? ' (all)' : ''}',
  );
  // What the strap's record says now is the truth: a night saved earlier
  // that it no longer shows (found to be a short still spell, or filed under
  // the wrong day) is taken back, so the next device's night can stand. Only
  // in the open range, and only against an archive that holds something: a
  // missing or emptied folder says nothing about the nights saved from it.
  if (index.files.isNotEmpty) {
    await _forgetStaleBtwop(db, nights, sleeps, inCovered);
  }
  var saved = 0;
  var finalThrough = mark?.finalThrough;
  void reached(DateTime end) {
    if (finalThrough == null || end.isAfter(finalThrough!)) finalThrough = end;
  }

  for (final n in nights) {
    reached(n.end);
    final hrv = n.hrv;
    if (hrv == null &&
        n.restingHr == null &&
        n.skinTempDelta == null &&
        n.spo2 == null &&
        n.respiration == null) {
      continue;
    }
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(n.day),
        hrvLastNight: Value.absentIfNull(hrv?.rmssd),
        restingHeartRate: Value.absentIfNull(n.restingHr?.round()),
        skinTempDelta: Value.absentIfNull(n.skinTempDelta),
        spo2: Value.absentIfNull(n.spo2),
        respirationRate: Value.absentIfNull(n.respiration),
        source: const Value(_source),
      ),
    );
    if (hrv != null) {
      await db.saveHrvNight(n.day, _source, hrv.rmssd, coverage: hrv.coverage);
    }
    if (n.skinTempC case final c?) {
      await db.saveDeviceNight(n.day, _source, {'skin_temp_c': c});
    }
    if (n.spo2Min case final low?) {
      await db.saveDeviceNight(n.day, _source, {'spo2_min': low});
    }
    // Breathing rate from the beat intervals (rsa_respiration.dart).
    if (n.respiration case final breaths?) {
      await db.saveDeviceNight(n.day, _source, {'respiration_rate': breaths});
    }
    log(
      '[Btwop] night ${n.day.toIso8601String().substring(0, 10)}: '
      'HRV ${hrv?.rmssd.toStringAsFixed(0) ?? '–'} ms, resting '
      '${n.restingHr?.toStringAsFixed(0) ?? '–'} bpm, skin '
      '${n.skinTempC?.toStringAsFixed(2) ?? '–'} °C, SpO2 '
      '${n.spo2?.toStringAsFixed(1) ?? '–'} % (lowest '
      '${n.spo2Min?.toStringAsFixed(0) ?? '–'}), breathing '
      '${n.respiration?.toStringAsFixed(1) ?? '–'}/min'
      '${n.skinTempDelta == null ? '' : ' (${n.skinTempDelta! >= 0 ? '+' : ''}${n.skinTempDelta!.toStringAsFixed(2)})'}',
    );
    saved++;
  }

  // Sleep phases (wake/NREM/REM), saved as the strap's own night under the
  // data-source priority. No deep/light split: the open method gives three
  // classes only.
  for (final s in sleeps) {
    final d = s.data;
    if (d.sleepStart == null || d.sleepEnd == null) continue;
    reached(d.sleepEnd!);
    await db.upsertSleep(
      SleepRecordsCompanion(
        date: Value(d.date),
        totalSleepSeconds: Value(d.totalSleep.inSeconds),
        deepSleepSeconds: Value(d.deepSleep.inSeconds),
        remSleepSeconds: Value(d.remSleep.inSeconds),
        lightSleepSeconds: Value(d.lightSleep.inSeconds),
        awakeSleepSeconds: Value(d.awakeSleep.inSeconds),
        sleepStart: Value(d.sleepStart),
        sleepEnd: Value(d.sleepEnd),
        phasesJson: Value(
          jsonEncode([
            for (final p in d.phases)
              {
                's': p.start.toUtc().toIso8601String(),
                'e': p.end.toUtc().toIso8601String(),
                'p': p.phase,
              },
          ]),
        ),
        source: const Value(_source),
      ),
    );
    log(
      '[Btwop] sleep ${d.date.toIso8601String().substring(0, 10)}: '
      '${d.totalSleep.inMinutes} min (REM ${d.remSleep.inMinutes}, '
      'NREM ${d.lightSleep.inMinutes}, awake ${d.awakeSleep.inMinutes})',
    );
  }
  // Stress per day, the strap's own: its calm blocks against its own nights
  // before the day, with the variability of the optical windows in them.
  final calmByDay = <DateTime, List<({DateTime start, double heartRate})>>{};
  for (final b in read.calm) {
    final local = b.start.toLocal();
    (calmByDay[DateTime(local.year, local.month, local.day)] ??= []).add(b);
  }
  for (final e in calmByDay.entries) {
    if (!dayCovered(e.key)) continue;
    final day = e.key, next = DateTime(day.year, day.month, day.day + 1);
    final nights =
        await (db.select(db.hrvNightSources)
              ..where(
                (t) =>
                    t.source.equals(_source) & t.date.isSmallerThanValue(day),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.date)]))
            .get();
    final base = btwopStressBaseline([
      for (final n in nights) (restingHr: n.restingHr, rmssd: n.rmssd),
    ]);
    final resting = base.restingHr;
    if (resting == null) continue;
    final windows = [
      for (final w in await db.pulseWindowsOf(_source, day))
        if (w.start.isBefore(next) && w.prvRmssd != null)
          (start: w.start, rmssd: w.prvRmssd!),
    ];
    final stress = btwopDayStress(
      calm: e.value,
      windows: windows,
      restingHr: resting,
      nightRmssd: base.rmssd,
    );
    if (stress == null) continue;
    await db.saveDeviceNight(day, _source, {'stress_level': stress.stress});
    await db.deriveHrvNight(day);
    log(
      '[Btwop] stress ${day.toIso8601String().substring(0, 10)}: '
      '${stress.stress.toStringAsFixed(0)} from ${stress.blocks} calm blocks '
      '(${stress.withPrv} with variability)',
    );
  }

  // Steps per day, the strap's own, under the body priority. Read from
  // the start of the archive, its first day began before the record did.
  final first = read.firstAt?.toLocal();
  final firstDay = from != null || first == null
      ? null
      : DateTime(first.year, first.month, first.day);
  for (final e in read.steps.entries) {
    if (!dayCovered(e.key) || e.key == firstDay) continue;
    // With the steps of each slot: the day is stitched from the devices
    // worn in it ([stitchDaySteps]).
    await db.saveDeviceDay(e.key, _source, {
      'steps': e.value.toDouble(),
      for (final s in (read.slotSteps[e.key] ?? const <int, int>{}).entries)
        stepsSlotMetric(s.key): s.value.toDouble(),
    });
    await db.deriveWellnessDay(e.key);
  }
  if (read.steps.isNotEmpty) {
    log('[Btwop] steps: ${read.steps.length} days');
  }

  DateTime? inputThrough;
  for (final f in index.files) {
    if (f.lastAt case final t?
        when inputThrough == null || t.isAfter(inputThrough)) {
      inputThrough = t;
    }
  }
  // A noon-to-noon day the record has passed the end of is done, with or
  // without a night: from the noon of the latest day on is what is open.
  if (inputThrough != null) reached(_noonBefore(inputThrough));
  await db.saveDerivationMark(
    _source,
    _derivation,
    algoVersion: btwopNightsAlgoVersion,
    finalThrough: finalThrough,
    inputThrough: inputThrough,
  );
  return saved;
}

/// Local noon at or before [t] in the noon-to-noon day it belongs to: the
/// start of the stretch that holds the night ending at [t].
DateTime _noonBefore(DateTime t) {
  final local = t.toLocal().subtract(const Duration(hours: 12));
  return DateTime(local.year, local.month, local.day, 12);
}

typedef _Indexed = ({String name, DateTime? firstAt, DateTime? lastAt});

/// Brings the index of the archive's files up to date: new files are read
/// once for the time span of their records, files no longer there leave it.
Future<({List<_Indexed> files, List<_Indexed> added, int gone})> _indexArchive(
  AppDatabase db,
  Directory directory,
) async {
  final known = {
    for (final f in await db.archiveFilesOf(_source))
      f.name: (name: f.name, firstAt: f.firstAt, lastAt: f.lastAt),
  };
  final root = directory.path;
  final present = !directory.existsSync()
      ? const <String>[]
      : [
          for (final e in directory.listSync(recursive: true))
            if (e is File && e.path.endsWith('.json.gz'))
              p.relative(e.path, from: root),
        ];
  final fresh = [
    for (final n in present)
      if (!known.containsKey(n)) n,
  ];
  final added = fresh.isEmpty
      ? const <_Indexed>[]
      : await Isolate.run(() => [for (final n in fresh) _spanOf(root, n)]);
  final presentSet = present.toSet();
  final gone = [
    for (final n in known.keys)
      if (!presentSet.contains(n)) n,
  ];
  if (added.isNotEmpty || gone.isNotEmpty) {
    await db.updateArchiveFiles(_source, added: added, gone: gone);
  }
  return (
    files: [
      for (final n in present) known[n] ?? added.firstWhere((a) => a.name == n),
    ],
    added: added,
    gone: gone.length,
  );
}

/// The first and last record time of one archive file; null for a file
/// without per-second records.
_Indexed _spanOf(String root, String name) {
  final json =
      jsonDecode(
            utf8.decode(
              gzip.decode(File(p.join(root, name)).readAsBytesSync()),
            ),
          )
          as Map<String, dynamic>;
  final family = DeviceFamily.fromStorageName(json['family'] as String);
  final at = family == DeviceFamily.btwop5 ? 15 : 11;
  int? first, last;
  for (final f in json['frames'] as List) {
    final b = base64Decode(f as String);
    if (b.length <= at + 4 || b[btwopHeaderSize(family)] != 47) continue;
    final t = btwopU32(b, at);
    if (first == null || t < first) first = t;
    if (last == null || t > last) last = t;
  }
  DateTime? time(int? s) => s == null
      ? null
      : DateTime.fromMillisecondsSinceEpoch(s * 1000, isUtc: true);
  return (name: name, firstAt: time(first), lastAt: time(last));
}

/// The strap's nights and staged sleep from the files at [paths], records
/// from [from] on, and its steps and calm blocks from [dayFrom] on (whole
/// days; [knownSleeps] are the saved nights before [from]), decoded off the
/// main isolate.
Future<
  ({
    List<BtwopNight> nights,
    List<BtwopSleep> sleeps,
    Map<DateTime, int> steps,
    Map<DateTime, Map<int, int>> slotSteps,
    List<({DateTime start, double heartRate})> calm,
    DateTime? firstAt,
  })
>
_readNights(
  List<String> paths,
  DateTime clock,
  DateTime? from,
  List<double> priorSkins, {
  DateTime? dayFrom,
  List<(DateTime, DateTime)> knownSleeps = const [],
}) => Isolate.run(() {
  final dayRecords = <BtwopSensorRecord>[];
  for (final path in paths) {
    final json =
        jsonDecode(utf8.decode(gzip.decode(File(path).readAsBytesSync())))
            as Map<String, dynamic>;
    final family = DeviceFamily.fromStorageName(json['family'] as String);
    for (final f in json['frames'] as List) {
      final bytes = base64Decode(f as String);
      // Only the per-second records carry beats.
      if (bytes.length <= btwopHeaderSize(family) ||
          bytes[btwopHeaderSize(family)] != 47) {
        continue;
      }
      final packet = BtwopPacket.decode(bytes, family);
      if (packet.sensor(now: clock) case final r?) {
        if (dayFrom == null || !r.timestamp.isBefore(dayFrom)) {
          dayRecords.add(r);
        }
      }
    }
  }
  final records = [
    for (final r in dayRecords)
      if (from == null || !r.timestamp.isBefore(from)) r,
  ];
  final sleeps = btwopSleep(records, now: clock);
  // A strap with no sleep state (the 4.0) has nights where its movement
  // says it slept.
  final windows = records.any((r) => r.sleepState != null)
      ? const <(DateTime, DateTime)>[]
      : [for (final s in sleeps) (s.start, s.end)];
  return (
    nights: btwopNights(
      records,
      now: clock,
      windows: windows,
      // The staged wake-ups end a night the strap's state still holds.
      wakes: [for (final s in sleeps) s.data.sleepEnd ?? s.end],
      priorSkins: priorSkins.length > btwopSkinBaselineNights
          ? priorSkins.sublist(priorSkins.length - btwopSkinBaselineNights)
          : priorSkins,
    ),
    sleeps: sleeps,
    steps: btwopDailySteps(dayRecords),
    slotSteps: btwopSlotSteps(dayRecords),
    // Awake is outside the staged nights, not the strap's own state.
    calm: btwopCalmBlocks(
      dayRecords,
      sleeps: [
        ...knownSleeps,
        for (final s in sleeps)
          (s.data.sleepStart ?? s.start, s.data.sleepEnd ?? s.end),
      ],
    ),
    firstAt: records.isEmpty
        ? null
        : records
              .map((r) => r.timestamp)
              .reduce((a, b) => a.isBefore(b) ? a : b),
  );
});

/// Takes back the strap's saved nights of the open days ([inOpen]) that
/// [nights] and [sleeps] (what the record shows now) no longer contain,
/// then re-picks the winners.
Future<void> _forgetStaleBtwop(
  AppDatabase db,
  List<BtwopNight> nights,
  List<BtwopSleep> sleeps,
  bool Function(DateTime day) inOpen,
) async {
  final nightDays = {
    for (final n in nights)
      if (n.hrv != null || n.restingHr != null) n.day,
  };
  final saved = await (db.select(
    db.hrvNightSources,
  )..where((t) => t.source.equals(_source))).get();
  var changed = false;
  for (final row in saved) {
    if (!inOpen(row.date) || nightDays.contains(row.date)) continue;
    await db.deleteHrvNightSource(row.date, _source);
    changed = true;
  }
  final sleepDays = {for (final s in sleeps) s.data.date};
  for (final n in await (db.select(
    db.deviceSleepNights,
  )..where((t) => t.source.equals(_source))).get()) {
    if (!inOpen(n.date) || sleepDays.contains(n.date)) continue;
    await db.clearSleepNightFrom(n.date, _source);
  }
  if (changed) await db.reapplyHrvNightPriority();
}
