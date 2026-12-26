import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart' show Value;
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/pulse_shape.dart';
import 'package:fjelia_core/services/btwop_bp.dart';
import 'package:fjelia_core/services/btwop_bp_fit.dart';
import 'package:fjelia_core/utils/log.dart';

import '../db/database.dart';
import 'blood_pressure_chart_data.dart' show bpCuffTypes;
import 'offline_bp_readings.dart' show bpOfflineType;

// The decode and fit live in fjelia_core (btwopBpRecordings, btwopBpFit);
// fjelia_core must not touch the file system, so this file reads the archive
// and the readings here and runs the pure computation in an isolate.

/// How far back the strap's fit reads, and its pulse windows are kept.
const btwopBpDays = 21;

/// Raised whenever how the strap's pulse windows are worked out changes: a
/// new version reads the raw history still on the phone once more, and the
/// windows of an earlier version go: their features are not comparable.
/// 2: the pulse template finer than 25 Hz ([pulseTemplateOf]).
const btwopPulseWindowsVersion = 2;

/// How far before where the last read ended the next one starts: a window
/// (a few minutes of optical data) may span two files.
const btwopPulseWindowsOverlap = Duration(minutes: 10);

/// The strap's source key and the mark of how far its raw files were read
/// for pulse windows.
const _source = 'whoop';
const btwopPulseWindowsMark = 'bp_windows';

/// Up to where the strap's raw files were read for pulse windows.
Future<DateTime?> btwopPulseWindowsThrough(AppDatabase db) async =>
    (await db.derivationMark(_source, btwopPulseWindowsMark))?.inputThrough;

/// Reads the pulse windows ([btwopBpRecordings]) of the strap's raw files
/// of device [deviceKey] not read yet into the [PulseWindows] table, so the
/// raw files may leave the phone; windows older than [days] days go. Only
/// files indexed by the night import, from [btwopPulseWindowsOverlap]
/// before where the last read ended. Returns how many windows were
/// saved.
Future<int> updateBtwopPulseWindows(
  AppDatabase db,
  Directory archive,
  String deviceKey, {
  required DateTime now,
  int days = btwopBpDays,
}) {
  // The strap's sync and the blood pressure view ask at the same moment:
  // the second waits for the read under way instead of reading the same
  // files again.
  final running = _windowsRunning;
  if (running != null) return running;
  late final Future<int> run;
  run = _updatePulseWindows(db, archive, deviceKey, now: now, days: days)
      .whenComplete(() {
        if (identical(_windowsRunning, run)) _windowsRunning = null;
      });
  _windowsRunning = run;
  return run;
}

Future<int>? _windowsRunning;

Future<int> _updatePulseWindows(
  AppDatabase db,
  Directory archive,
  String deviceKey, {
  required DateTime now,
  required int days,
}) async {
  final since = now.subtract(Duration(days: days));
  final mark = await db.derivationMark(_source, btwopPulseWindowsMark);
  final through = mark?.algoVersion == btwopPulseWindowsVersion
      ? mark?.inputThrough
      : null;
  if (mark != null && mark.algoVersion != btwopPulseWindowsVersion) {
    final gone = await db.forgetPulseWindows(_source, DateTime.utc(9999));
    log('[BtwopBP] $gone pulse windows of version ${mark.algoVersion} removed');
  }
  final files = [
    for (final f in await db.archiveFilesOf(_source))
      if (f.name.startsWith('$deviceKey/') && f.lastAt != null) f,
  ];
  if (through != null && !files.any((f) => f.lastAt!.isAfter(through))) {
    return 0;
  }
  DateTime? oldest;
  for (final f in files) {
    if (f.firstAt case final t? when oldest == null || t.isBefore(oldest)) {
      oldest = t;
    }
  }
  // Never before the oldest raw file still here: windows it cannot read
  // again stay as they are.
  var from = through?.subtract(btwopPulseWindowsOverlap) ?? since;
  if (oldest != null && from.isBefore(oldest)) from = oldest;
  if (from.isBefore(since)) from = since;
  final read = [
    for (final f in files)
      if (!f.lastAt!.isBefore(from)) f,
  ];
  final paths = [for (final f in read) '${archive.path}/${f.name}'];
  final windows = await Isolate.run(() {
    final frames = <List<int>>[];
    for (final path in paths) {
      final file = File(path);
      if (!file.existsSync()) continue;
      final doc = jsonDecode(
        utf8.decode(gzip.decode(file.readAsBytesSync())),
      ) as Map<String, dynamic>;
      if (doc['family'] != 'whoop5') continue;
      for (final encoded in doc['frames'] as List) {
        frames.add(base64Decode(encoded as String));
      }
    }
    return [
      for (final slot in const ['A', 'B'])
        for (final w in btwopBpRecordings(frames, slot: slot))
          if (!w.start.isBefore(from)) (slot, w.start, w.shape!, w.prv),
    ];
  });
  await db.savePulseWindows(_source, from, [
    for (final (slot, start, s, prv) in windows)
      PulseWindowsCompanion.insert(
        source: _source,
        slot: slot,
        start: start,
        heartRate: s.heartRate,
        upSlope: s.upSlope,
        peakTime: s.peakTime,
        width50: s.width50,
        width75: s.width75,
        beats: s.beats,
        clarity: s.clarity,
        prvRmssd: Value(prv),
      ),
  ]);
  await db.forgetPulseWindows(_source, since);
  DateTime? last = through;
  for (final f in files) {
    if (last == null || f.lastAt!.isAfter(last)) last = f.lastAt;
  }
  await db.saveDerivationMark(
    _source,
    btwopPulseWindowsMark,
    algoVersion: btwopPulseWindowsVersion,
    inputThrough: last,
  );
  log('[BtwopBP] ${windows.length} pulse windows from ${read.length} files');
  return windows.length;
}

/// The strap's 30-second pulse-wave windows of the last [days] days, per
/// optical slot (A, B), from the [PulseWindows] table, after reading what
/// is new in the archive ([updateBtwopPulseWindows]).
Future<Map<String, List<BpRecording>>> loadBtwopBpWindows(
  AppDatabase db,
  Directory archive,
  String deviceKey, {
  required DateTime now,
  int days = btwopBpDays,
}) async {
  await updateBtwopPulseWindows(db, archive, deviceKey, now: now, days: days);
  final bySlot = <String, List<BpRecording>>{'A': [], 'B': []};
  for (final w in await db.pulseWindowsOf(
    _source,
    now.subtract(Duration(days: days)),
  )) {
    (bySlot[w.slot] ??= []).add(
      BpRecording(
        id: 'ownoop-${w.slot}-${w.start.millisecondsSinceEpoch}',
        start: w.start,
        night: false,
        prv: w.prvRmssd,
        shape: PulseShape(
          heartRate: w.heartRate,
          upSlope: w.upSlope,
          peakTime: w.peakTime,
          width50: w.width50,
          width75: w.width75,
          beats: w.beats,
          clarity: w.clarity,
        ),
      ),
    );
  }
  return bySlot;
}

/// A monitor stamps its reading when the cuff is done. While it is inflated,
/// a strap on that arm has no usable pulse wave, so such a reading is held
/// against the strap this long before: at rest, just before it inflated.
const btwopMonitorLead = Duration(seconds: 75);

/// The bracelet's readings (the pod's own and the offline estimate) and the
/// cuff readings (any cuff in the readings, and the Hilo cuff's rounds the
/// bracelet's archive keeps) since [since]: what the strap's fit learns from.
Future<({List<BpReading> teacher, List<BpReading> cuff})> btwopBpReferences(
  AppDatabase db, {
  required DateTime since,
  required DateTime now,
  List<({DateTime at, int systolic, int diastolic})> archiveCuffs = const [],
}) async {
  final teacher = <BpReading>[];
  final cuff = <BpReading>[];
  for (final r in await db.getBpInRange(
    since,
    now.add(const Duration(minutes: 1)),
  )) {
    final v = BpValue(
      r.systolic.toDouble(),
      r.diastolic.toDouble(),
      heartRate: r.heartRate > 0 ? r.heartRate.toDouble() : null,
    );
    if (r.measurementType == bpOfflineType || r.measurementType == 'POD') {
      teacher.add(BpReading(r.measuredAt, v));
    } else if (bpCuffTypes.contains(r.measurementType)) {
      final monitor = const {
        'OMRON',
        'BLE_STANDARD',
      }.contains(r.measurementType);
      cuff.add(
        BpReading(
          monitor ? r.measuredAt.subtract(btwopMonitorLead) : r.measuredAt,
          v,
        ),
      );
    }
  }
  for (final c in archiveCuffs) {
    if (c.at.isBefore(since)) continue;
    // The same round may be in the readings too: counted once.
    final twin = cuff.any(
      (x) =>
          x.at.difference(c.at).abs() < const Duration(minutes: 3) &&
          x.value.systolic == c.systolic &&
          x.value.diastolic == c.diastolic,
    );
    if (!twin) {
      cuff.add(
        BpReading(c.at, BpValue(c.systolic.toDouble(), c.diastolic.toDouble())),
      );
    }
  }
  cuff.sort((a, b) => a.at.compareTo(b.at));
  return (teacher: teacher, cuff: cuff);
}

/// The strap's research blood pressure, fitted on the phone ([btwopBpFit]);
/// none while it may not be drawn. Logs where the fit stands.
List<OfflineBpEstimate> drawableBtwopFit(BtwopBpFit? fit) {
  if (fit == null) {
    log(
      '[BtwopBP] no fit yet: too few bracelet or cuff readings with the strap',
    );
    return const [];
  }
  log(
    '[BtwopBP] slot ${fit.slot}: ${fit.teacherPairs} bracelet pairs, '
    '${fit.cuffPairs} cuff pairs, ${fit.checks.length} checks, '
    '${fit.estimates.length} estimates${fit.showable ? '' : ' (not drawn)'}'
    '${fit.score == null ? '' : ', checks off by ${_mmHg(fit.score!.estimate)}'
              ' mmHg, cuff mean alone ${_mmHg(fit.score!.baseline)} mmHg'}'
    '${fit.cuffTaught ? ', taught by the cuff' : ''}',
  );
  return fit.showable ? fit.estimates : const [];
}

String _mmHg(BpValue v) =>
    '${v.systolic.toStringAsFixed(1)}/${v.diastolic.toStringAsFixed(1)}';
