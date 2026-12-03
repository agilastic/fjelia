import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:fjelia_core/models/heart_rate.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';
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
