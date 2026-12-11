import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/ownoop_bp.dart';

// The decode and estimate logic lives in fjelia_core (ownoopBpFromFrames,
// ownoopBpModelFile); fjelia_core must not touch the file system, so this
// file reads the archive here and runs the pure computation in an isolate.
export 'package:fjelia_core/services/ownoop_bp.dart'
    show ownoopBpFromFrames, ownoopBpModelFile;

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
