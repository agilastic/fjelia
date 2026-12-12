import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/ownoop_bp.dart';
import 'package:fjelia_core/utils/log.dart';

import '../db/database.dart';
import 'blood_pressure_chart_data.dart' show bpCuffTypes;

// The decode and estimate logic lives in fjelia_core (ownoopBpFromFrames,
// ownoopBpModelFile); fjelia_core must not touch the file system, so this
// file reads the archive here and runs the pure computation in an isolate.
export 'package:fjelia_core/services/ownoop_bp.dart'
    show ownoopBpFromFrames, ownoopBpModelFile, ownoopBpShowable;

/// The frozen research model's estimates for a device's archive, computed in a
/// background isolate. Empty when no model is stored. See [ownoopBpFromFrames].
Future<List<OfflineBpEstimate>> loadOwnoopBp(
  Directory archive,
  String deviceKey,
) async {
  final file = File('${archive.parent.path}/$ownoopBpModelFile');
  if (!await file.exists()) return const [];
  final model = await file.readAsString();
  final path = '${archive.path}/$deviceKey';
  return Isolate.run(() {
    final directory = Directory(path);
    if (!directory.existsSync()) return const <OfflineBpEstimate>[];
    final frames = <List<int>>[];
    for (final f in directory.listSync().whereType<File>()) {
      if (!f.path.endsWith('.json.gz')) continue;
      final doc =
          jsonDecode(utf8.decode(gzip.decode(f.readAsBytesSync())))
              as Map<String, dynamic>;
      if (doc['family'] != 'whoop5') continue;
      for (final encoded in doc['frames'] as List) {
        frames.add(base64Decode(encoded as String));
      }
    }
    return ownoopBpFromFrames(frames, model, deviceKey);
  });
}

/// [values] when they may be drawn, else none: they must vary like blood
/// pressure and three cuff readings after the model was frozen must check
/// them ([ownoopBpShowable]). The estimates are never stored as readings.
Future<List<OfflineBpEstimate>> drawableOwnoopBp(
  AppDatabase db,
  List<OfflineBpEstimate> values,
) async {
  if (values.isEmpty) return values;
  final starts = values.map((e) => e.recording.start).toList()..sort();
  final cuff = [
    for (final r in await db.getBpInRange(
      starts.first.subtract(const Duration(minutes: 10)),
      starts.last.add(const Duration(minutes: 10)),
    ))
      if (bpCuffTypes.contains(r.measurementType)) r.measuredAt,
  ];
  if (ownoopBpShowable(values, cuff)) return values;
  log('[OwnoopBP] not drawn: flat or not checked by a cuff');
  return const [];
}
