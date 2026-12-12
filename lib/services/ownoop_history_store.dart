import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:fjelia_core/models/heart_rate.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_framing.dart';
import 'package:fjelia_core/services/ownoop_night_hrv.dart';
import 'package:fjelia_core/services/ownoop_sleep.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../db/database.dart';

Future<Directory> ownoopHistoryDirectory() async => Directory(
  p.join((await getApplicationSupportDirectory()).path, 'whoop_history'),
);

abstract class OwnoopHistorySink {
  /// Completion means raw bytes and decoded samples are durable, so an ACK is safe.
  Future<int> save(
    OwnoopDevice device,
    List<OwnoopPacket> packets,
    DateTime now,
  );
}

/// Raw history is kept losslessly in app-private storage, including unknown
/// firmware layouts, R-R intervals, optical registers and motion. No speculative
/// SpO2/sleep/recovery calculation is performed on raw registers.
class OwnoopHistoryStore implements OwnoopHistorySink {
  OwnoopHistoryStore(this.db, this.directory);
  final AppDatabase db;
  final Directory directory;

  @override
  Future<int> save(
    OwnoopDevice device,
    List<OwnoopPacket> packets,
    DateTime now,
  ) async {
    if (packets.isEmpty) return 0;
    final deviceKey = sha256.convert(utf8.encode(device.id)).toString();
    final dir = Directory(p.join(directory.path, deviceKey));
    await dir.create(recursive: true);
    final frames = [for (final packet in packets) base64Encode(packet.bytes)];
    final encoded = utf8.encode(
      jsonEncode({
        'version': 1,
        'device': device.id,
        'family': device.family.storageName,
        'frames': frames,
      }),
    );
    final hash = sha256.convert(encoded).toString();
    final target = File(p.join(dir.path, '$hash.json.gz'));
    if (!await target.exists()) {
      final pending = File('${target.path}.pending');
      await pending.writeAsBytes(gzip.encode(encoded), flush: true);
      await pending.rename(target.path);
    }
    // Archive comes first: even if a DB operation fails, nothing is ACKed and
    // the original packet bytes are available for replay after a decoder update.
    final samples = <TimedHeartRate>[];
    for (final packet in packets) {
      final record = packet.sensor(now: now);
      if (record?.heartRate case final int hr) {
        samples.add(TimedHeartRate(record!.timestamp, hr.toDouble(), 'whoop'));
      }
    }
    await db.saveHeartRateSamples(samples);
    return samples.length;
  }
}

/// Removes what a strap recorded before [cutoff]: its heart rate and the
/// raw records on this phone, e.g. a second-hand strap's earlier owner's
/// that a first sync brought along. A chunk with later records keeps those;
/// one with none left goes. Returns the heart-rate values removed.
Future<int> deleteOwnoopDataBefore(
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
    // A history record's own time: Ownoop 5 at byte 15, Ownoop 4 at 11.
    int? recorded(List<int> b) {
      final at = family == DeviceFamily.ownoop5 ? 15 : 11;
      return b.length > at + 4 && b[ownoopHeaderSize(family)] == 47
          ? ownoopU32(b, at)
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

/// Saves each finished night the strap saw ([ownoopNights]): its HRV as the
/// strap's own night HRV beside the other devices'
/// ([AppDatabase.saveHrvNight]), its resting heart rate and skin
/// temperature against the nights before. Where another device's night
/// ranks higher, that one's values stay. Nights already saved are not
/// computed again, except the last two days'. Returns how many nights were
/// saved.
Future<int> importOwnoopNights(
  AppDatabase db,
  Directory directory, {
  DateTime? now,
}) async {
  final clock = now ?? DateTime.now();
  final done = {
    for (final n in await (db.select(
      db.hrvNightSources,
    )..where((t) => t.source.equals('whoop'))).get())
      n.date,
  };
  final recent = DateTime(clock.year, clock.month, clock.day - 1);
  final nights = await readOwnoopNights(directory, now: clock);
  final sleeps = await readOwnoopSleep(directory, now: clock);
  // What the strap's record says now is the truth: a night saved earlier that
  // it no longer shows (found to be a short still spell, or filed under the
  // wrong day) is taken back, so the next device's night can stand.
  // Only against an archive that holds something: a missing or emptied
  // folder says nothing about the nights saved from it.
  if (_hasArchive(directory)) {
    await _forgetStaleOwnoop(db, nights, sleeps);
  }
  var saved = 0;
  for (final n in nights) {
    final hrv = n.hrv;
    if (hrv == null && n.restingHr == null && n.skinTempDelta == null) {
      continue;
    }
    if (done.contains(n.day) && n.day.isBefore(recent)) continue;
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(n.day),
        hrvLastNight: Value.absentIfNull(hrv?.rmssd),
        restingHeartRate: Value.absentIfNull(n.restingHr?.round()),
        skinTempDelta: Value.absentIfNull(n.skinTempDelta),
        source: const Value('whoop'),
      ),
    );
    if (hrv != null) {
      await db.saveHrvNight(n.day, 'whoop', hrv.rmssd, coverage: hrv.coverage);
    }
    log(
      '[Ownoop] night ${n.day.toIso8601String().substring(0, 10)}: '
      'HRV ${hrv?.rmssd.toStringAsFixed(0) ?? '–'} ms, resting '
      '${n.restingHr?.toStringAsFixed(0) ?? '–'} bpm, skin '
      '${n.skinTempC?.toStringAsFixed(2) ?? '–'} °C'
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
        source: const Value('whoop'),
      ),
    );
    log(
      '[Ownoop] sleep ${d.date.toIso8601String().substring(0, 10)}: '
      '${d.totalSleep.inMinutes} min (REM ${d.remSleep.inMinutes}, '
      'NREM ${d.lightSleep.inMinutes}, awake ${d.awakeSleep.inMinutes})',
    );
  }
  return saved;
}

bool _hasArchive(Directory directory) =>
    directory.existsSync() &&
    directory
        .listSync(recursive: true)
        .any((e) => e is File && e.path.endsWith('.json.gz'));

/// Takes back the strap's saved nights that [nights] and [sleeps] (what the
/// record shows now) no longer contain, then re-picks the winners.
Future<void> _forgetStaleOwnoop(
  AppDatabase db,
  List<OwnoopNight> nights,
  List<OwnoopSleep> sleeps,
) async {
  final nightDays = {
    for (final n in nights)
      if (n.hrv != null || n.restingHr != null) n.day,
  };
  final saved = await (db.select(
    db.hrvNightSources,
  )..where((t) => t.source.equals('whoop'))).get();
  var changed = false;
  for (final row in saved) {
    if (nightDays.contains(row.date)) continue;
    await db.deleteHrvNightSource(row.date, 'whoop');
    changed = true;
  }
  final sleepDays = {for (final s in sleeps) s.data.date};
  final origins =
      await (db.select(db.summaryMetricOrigins)..where(
            (t) =>
                t.summaryTable.equals('sleep_records') &
                t.metric.equals('total_sleep_seconds') &
                t.source.equals('whoop'),
          ))
          .get();
  for (final o in origins) {
    if (sleepDays.contains(o.date)) continue;
    await db.clearSleepNightFrom(o.date, 'whoop');
  }
  if (changed) await db.reapplyHrvNightPriority();
}

/// Source-specific night metrics for comparisons, independent of priority.
Future<List<OwnoopNight>> readOwnoopNights(
  Directory directory, {
  DateTime? now,
}) async {
  final clock = now ?? DateTime.now();
  final path = directory.path;
  return Isolate.run(() {
    final records = <OwnoopSensorRecord>[];
    final dir = Directory(path);
    if (!dir.existsSync()) return const <OwnoopNight>[];
    for (final entry in dir.listSync(recursive: true)) {
      if (entry is! File || !entry.path.endsWith('.json.gz')) continue;
      final json =
          jsonDecode(utf8.decode(gzip.decode(entry.readAsBytesSync())))
              as Map<String, dynamic>;
      final family = DeviceFamily.fromStorageName(json['family'] as String);
      for (final f in json['frames'] as List) {
        final bytes = base64Decode(f as String);
        // Only the per-second records carry beats.
        if (bytes.length <= ownoopHeaderSize(family) ||
            bytes[ownoopHeaderSize(family)] != 47) {
          continue;
        }
        final packet = OwnoopPacket.decode(bytes, family);
        if (packet.sensor(now: clock) case final r?) records.add(r);
      }
    }
    // A strap with no sleep state (the 4.0) has nights where its movement
    // says it slept.
    final windows = records.any((r) => r.sleepState != null)
        ? const <(DateTime, DateTime)>[]
        : [for (final s in ownoopSleep(records, now: clock)) (s.start, s.end)];
    return ownoopNights(records, now: clock, windows: windows);
  });
}

/// The strap's staged nights (wake/NREM/REM), decoded off the main isolate.
Future<List<OwnoopSleep>> readOwnoopSleep(
  Directory directory, {
  DateTime? now,
}) async {
  final clock = now ?? DateTime.now();
  final path = directory.path;
  return Isolate.run(() {
    final records = <OwnoopSensorRecord>[];
    final dir = Directory(path);
    if (!dir.existsSync()) return const <OwnoopSleep>[];
    for (final entry in dir.listSync(recursive: true)) {
      if (entry is! File || !entry.path.endsWith('.json.gz')) continue;
      final json =
          jsonDecode(utf8.decode(gzip.decode(entry.readAsBytesSync())))
              as Map<String, dynamic>;
      final family = DeviceFamily.fromStorageName(json['family'] as String);
      for (final f in json['frames'] as List) {
        final bytes = base64Decode(f as String);
        if (bytes.length <= ownoopHeaderSize(family) ||
            bytes[ownoopHeaderSize(family)] != 47) {
          continue;
        }
        final packet = OwnoopPacket.decode(bytes, family);
        if (packet.sensor(now: clock) case final r?) records.add(r);
      }
    }
    return ownoopSleep(records, now: clock);
  });
}
