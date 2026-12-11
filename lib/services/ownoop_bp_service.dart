import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/pulse_shape.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_framing.dart';

/// A personal research model lives only in app-private storage. It is never
/// bundled with the app or promoted to measured BP in the main database.
const ownoopBpModelFile = 'ownoop_bp_research_model.json';

Future<List<OfflineBpEstimate>> loadOwnoopBp(
  Directory archive,
  String deviceKey,
) async {
  final file = File('${archive.parent.path}/$ownoopBpModelFile');
  if (!await file.exists()) return const [];
  final model = await file.readAsString();
  final path = '${archive.path}/$deviceKey';
  return Isolate.run(
    () => ownoopBpFromArchive(Directory(path), model, deviceKey),
  );
}

/// Reads only complete immutable archive chunks; sync may add newer files.
List<OfflineBpEstimate> ownoopBpFromArchive(
  Directory directory,
  String modelJson,
  String deviceKey,
) {
  final frozen = jsonDecode(modelJson) as Map<String, dynamic>;
  if (frozen['version'] != 1 ||
      frozen['device_key'] != deviceKey ||
      frozen['block'] != 0 ||
      frozen['sample_rate_hz'] != 25 ||
      !const ['A', 'B'].contains(frozen['slot'])) {
    throw const FormatException('Unsupported Ownoop BP research model');
  }
  final model = OfflineBpModel.fromJson(
    (frozen['model'] as Map).cast<String, dynamic>(),
  );
  if (model.version != OfflineBpVersion.v1) {
    throw const FormatException('Ownoop night-mode semantics are unresolved');
  }
  final cutoff = DateTime.parse(frozen['fit_cutoff_utc'] as String);
  final slot = frozen['slot'] as String;
  if (!directory.existsSync()) return const [];
  final records = <int, List<int>>{};
  final conflicts = <int>{};
  final hr = <int, List<int>>{};
  bool sameRecord(List<int> a, List<int> b) {
    for (var i = 9; i < a.length - 4; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  for (final file in directory.listSync().whereType<File>()) {
    if (!file.path.endsWith('.json.gz')) continue;
    final doc = jsonDecode(
      utf8.decode(gzip.decode(file.readAsBytesSync())),
    ) as Map<String, dynamic>;
    if (doc['family'] != 'whoop5') continue;
    for (final encoded in doc['frames'] as List) {
      final b = base64Decode(encoded as String);
      if (b.length < 26 || !const [43, 47].contains(b[8])) continue;
      if (!verifyFrame(b, family: DeviceFamily.ownoop5).ok) continue;
      final t = ownoopU32(b, 15);
      if (b[8] == 47 && b[9] == 18 && b[22] >= 20 && b[22] <= 250) {
        hr.putIfAbsent(t, () => []).add(b[22]);
      }
      if (b[9] != 20 || b.length != 2140) continue;
      final previous = records[t];
      if (previous != null && !sameRecord(previous, b)) conflicts.add(t);
      records[t] = b;
    }
  }
  double median(List<num> x) {
    final s = x.map((v) => v.toDouble()).toList()..sort();
    return s.length.isOdd
        ? s[s.length ~/ 2]
        : (s[s.length ~/ 2 - 1] + s[s.length ~/ 2]) / 2;
  }

  bool sameConfig(List<int> a, List<int> b) {
    for (var i = 26; i < 47; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  final estimates = <OfflineBpEstimate>[];
  var run = <List<int>>[];
  void flush() {
    for (var offset = 0; offset + 30 <= run.length; offset += 30) {
      final frames = run.sublist(offset, offset + 30);
      final start = DateTime.fromMillisecondsSinceEpoch(
        ownoopU32(frames.first, 15) * 1000,
        isUtc: true,
      );
      if (start.isBefore(cutoff)) continue;
      final samples = <int>[];
      final reference = <double>[];
      for (final b in frames) {
        final values = hr[ownoopU32(b, 15)];
        if (values != null) reference.add(median(values));
        final data = ByteData.sublistView(Uint8List.fromList(b));
        for (var i = 0; i < 25; i++) {
          samples.add(
            data.getInt32(47 + (slot == 'B' ? 200 : 0) + 4 * i, Endian.little),
          );
        }
      }
      if (reference.length < 24) continue;
      final shape = pulseShapeOf(samples, 25), pulse = pulseOf(samples, 25);
      final ref = median(reference);
      if (shape == null ||
          pulse == null ||
          shape.beats < 6 ||
          shape.clarity < .3 ||
          (shape.heartRate - ref).abs() > 7 ||
          (pulse.bpm - ref).abs() > 7) {
        continue;
      }
      final recording = BpRecording(
        id: 'ownoop-$slot-${start.millisecondsSinceEpoch}',
        start: start,
        night: false,
        shape: shape,
      );
      final value = model.estimate(recording);
      if (value != null &&
          value.systolic.isFinite &&
          value.diastolic.isFinite &&
          value.systolic > value.diastolic) {
        estimates.add(OfflineBpEstimate(recording, value));
      }
    }
    run = [];
  }

  final times = records.keys.toList()..sort();
  for (final t in times) {
    final b = records[t]!;
    if (conflicts.contains(t) || b[26] != 25) {
      flush();
      continue;
    }
    if (run.isNotEmpty &&
        (t != ownoopU32(run.last, 15) + 1 || !sameConfig(run.last, b))) {
      flush();
    }
    run.add(b);
  }
  flush();
  return estimates;
}
