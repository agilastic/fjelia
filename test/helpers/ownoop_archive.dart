import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart' show OwnoopDevice;

import '../services/ownoop_protocol_test.dart' show ownoopTestHistory;

const ownoopArchiveFamily = DeviceFamily.ownoop5;
const ownoopArchiveDevice = OwnoopDevice(
  id: 'mine',
  name: 'Ownoop',
  family: ownoopArchiveFamily,
);

/// [length] of one-second history records from [from]: wrist still, the
/// strap's sleep state set, a heart rate of [hr].
List<List<int>> ownoopStillFrames(DateTime from, Duration length, int hr) => [
  for (var s = 0; s < length.inSeconds; s++)
    ownoopTestHistory(
      ownoopArchiveFamily,
      at: from.add(Duration(seconds: s)),
      heartRate: hr,
      sleepState: 2,
    ),
];

/// Writes [frames] as the strap's archive in [folder], replacing what was
/// there; returns [folder].
Future<Directory> writeOwnoopArchive(
  Directory folder,
  List<List<int>> frames,
) async {
  final key = sha256.convert(utf8.encode(ownoopArchiveDevice.id)).toString();
  final dir = Directory('${folder.path}/$key');
  await dir.create(recursive: true);
  for (final f in dir.listSync()) {
    f.deleteSync();
  }
  await File('${dir.path}/night.json.gz').writeAsBytes(
    gzip.encode(
      utf8.encode(
        jsonEncode({
          'family': 'whoop5',
          'frames': [for (final f in frames) base64Encode(f)],
        }),
      ),
    ),
  );
  return folder;
}

/// Every file in [folder] with its size, to compare before and after.
Map<String, int> ownoopArchiveFingerprint(Directory folder) => {
  if (folder.existsSync())
    for (final f in folder.listSync(recursive: true).whereType<File>())
      f.path: f.lengthSync(),
};
