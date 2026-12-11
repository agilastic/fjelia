import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fjelia/services/ownoop_bp_service.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/hilo/pulse_shape.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_framing.dart';
import 'package:flutter_test/flutter_test.dart';

const startSecond = 1796932800;

void main() {
  late Directory folder;
  late String frozen;
  late List<List<int>> frames;
  setUp(() async {
    folder = await Directory.systemTemp.createTemp('ownoop-bp-test-');
    final teacher = [
      for (var i = 0; i < 8; i++)
        (
          BpRecording(
            id: '$i',
            start: DateTime.utc(2026, 12, 9, i),
            night: false,
            shape: PulseShape(
              heartRate: 60 + i.toDouble(),
              upSlope: 4,
              peakTime: .2 + .01 * i,
              width50: .4 + .01 * i,
              width75: .2 + .005 * i,
              beats: 20,
              clarity: .8,
            ),
          ),
          BpValue(120 + i.toDouble(), 75 + i * .5),
        ),
    ];
    final model = OfflineBpModel.fit(teacher: teacher, cuff: [teacher.first])!;
    frozen = jsonEncode({
      'version': 1,
      'device_key': 'test',
      'slot': 'B',
      'block': 0,
      'sample_rate_hz': 25,
      'fit_cutoff_utc': DateTime.fromMillisecondsSinceEpoch(
        (startSecond + 30) * 1000,
        isUtc: true,
      ).toIso8601String(),
      'model': model.toJson(),
    });
    frames = [];
    for (var second = 0; second < 60; second++) {
      final record = Uint8List(2128);
      final d = ByteData.sublistView(record);
      record[0] = 47;
      record[1] = 20;
      d.setUint32(3, second, Endian.little);
      d.setUint32(7, startSecond + second, Endian.little);
      record[18] = 25;
      record[19] = 1;
      for (var i = 0; i < 25; i++) {
        // Cross zero so an unsigned reading would create discontinuities.
        final value = (-1000 * math.cos(2 * math.pi * i / 25)).round();
        d.setInt32(39 + 4 * i, value, Endian.little);
        d.setInt32(239 + 4 * i, value, Endian.little);
      }
      frames.add(ownoopFrame(record, family: DeviceFamily.ownoop5));
      final live = Uint8List.fromList(record)..[0] = 43;
      frames.add(ownoopFrame(live, family: DeviceFamily.ownoop5));
      final hr = Uint8List(82);
      final h = ByteData.sublistView(hr);
      hr[0] = 47;
      hr[1] = 18;
      h.setUint32(7, startSecond + second, Endian.little);
      hr[14] = 60;
      frames.add(ownoopFrame(hr, family: DeviceFamily.ownoop5));
    }
  });
  tearDown(() => folder.delete(recursive: true));
  Future<void> save() => File('${folder.path}/chunk.json.gz').writeAsBytes(
    gzip.encode(
      utf8.encode(
        jsonEncode({
          'family': 'whoop5',
          'frames': frames.map(base64Encode).toList(),
        }),
      ),
    ),
  );

  test('signed R20 values, live/history deduplication and fit cutoff give one future window', () async {
    final bad = List<int>.from(frames.first)..[50] ^= 1;
    frames.add(bad);
    await save();
    final values = ownoopBpFromArchive(folder, frozen, 'test');
    expect(values, hasLength(1));
    expect(
      values.single.recording.start.millisecondsSinceEpoch ~/ 1000,
      startSecond + 30,
    );
    expect(values.single.recording.shape!.heartRate, closeTo(60, 2));
    expect(values.single.value.systolic.isFinite, isTrue);
  });

  test('missing seconds cannot be bridged into a pulse window', () async {
    frames.removeWhere(
      (b) => b.length == 2140 && ownoopU32(b, 15) == startSecond + 45,
    );
    await save();
    expect(ownoopBpFromArchive(folder, frozen, 'test'), isEmpty);
  });

  test('contradictory samples at one timestamp exclude that second', () async {
    final frame = frames.firstWhere(
      (b) => b.length == 2140 && ownoopU32(b, 15) == startSecond + 45,
    );
    final body = List<int>.from(frame.sublist(8, frame.length - 4))..[239] ^= 1;
    frames.add(ownoopFrame(body, family: DeviceFamily.ownoop5));
    await save();
    expect(ownoopBpFromArchive(folder, frozen, 'test'), isEmpty);
  });

  test('a personal model never applies to another paired strap', () async {
    await save();
    expect(
      () => ownoopBpFromArchive(folder, frozen, 'other'),
      throwsFormatException,
    );
  });
}
