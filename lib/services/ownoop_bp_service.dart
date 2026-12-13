import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/ownoop_bp.dart';
import 'package:fjelia_core/services/ownoop_bp_fit.dart';
import 'package:fjelia_core/utils/log.dart';

import '../db/database.dart';
import 'blood_pressure_chart_data.dart' show bpCuffTypes;
import 'offline_bp_readings.dart' show bpOfflineType;

// The decode and fit live in fjelia_core (ownoopBpRecordings, ownoopBpFit);
// fjelia_core must not touch the file system, so this file reads the archive
// and the readings here and runs the pure computation in an isolate.

/// The strap's 30-second pulse-wave windows of the last [days] days, per
/// optical slot (A, B), read off the main isolate from the archive files
/// whose records reach into that time ([indexed] by the night import; all
/// files without an index).
Future<Map<String, List<BpRecording>>> loadOwnoopBpWindows(
  Directory archive,
  String deviceKey, {
  required DateTime now,
  List<RawArchiveFile> indexed = const [],
  int days = 21,
}) {
  final since = now.subtract(Duration(days: days));
  final path = '${archive.path}/$deviceKey';
  final known = {
    for (final f in indexed)
      if (f.name.startsWith('$deviceKey/'))
        f.name.substring(deviceKey.length + 1): f.lastAt,
  };
  return Isolate.run(() {
    final directory = Directory(path);
    if (!directory.existsSync()) return const <String, List<BpRecording>>{};
    final frames = <List<int>>[];
    for (final f in directory.listSync().whereType<File>()) {
      final name = f.uri.pathSegments.last;
      if (!name.endsWith('.json.gz')) continue;
      // A file whose records all ended before the window is not read.
      if (known.containsKey(name)) {
        final last = known[name];
        if (last == null || last.isBefore(since)) continue;
      }
      final doc =
          jsonDecode(utf8.decode(gzip.decode(f.readAsBytesSync())))
              as Map<String, dynamic>;
      if (doc['family'] != 'whoop5') continue;
      for (final encoded in doc['frames'] as List) {
        frames.add(base64Decode(encoded as String));
      }
    }
    return {
      for (final slot in const ['A', 'B'])
        slot: [
          for (final w in ownoopBpRecordings(frames, slot: slot))
            if (!w.start.isBefore(since)) w,
        ],
    };
  });
}

/// The bracelet's readings (the pod's own and the offline estimate) and the
/// cuff readings (any cuff in the readings, and the Hilo cuff's rounds the
/// bracelet's archive keeps) since [since]: what the strap's fit learns from.
Future<({List<BpReading> teacher, List<BpReading> cuff})> ownoopBpReferences(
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
      cuff.add(BpReading(r.measuredAt, v));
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

/// The strap's research blood pressure, fitted on the phone ([ownoopBpFit]);
/// none while it may not be drawn. Logs where the fit stands.
List<OfflineBpEstimate> drawableOwnoopFit(OwnoopBpFit? fit) {
  if (fit == null) {
    log(
      '[OwnoopBP] no fit yet: too few bracelet or cuff readings with the strap',
    );
    return const [];
  }
  log(
    '[OwnoopBP] slot ${fit.slot}: ${fit.teacherPairs} bracelet pairs, '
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
