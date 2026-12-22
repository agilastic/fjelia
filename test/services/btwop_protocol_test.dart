import 'dart:convert';
import 'dart:typed_data';

import 'package:fjelia_core/services/btwop5_config.dart';
import 'package:fjelia_core/services/btwop_device_family.dart';
import 'package:fjelia_core/services/btwop_framing.dart';
import 'package:fjelia_core/services/btwop_protocol.dart';
import 'package:flutter_test/flutter_test.dart';

final btwopTestNow = DateTime.utc(2026, 12, 1, 12);

List<int> btwopTestHistory(
  DeviceFamily family, {
  int? version,
  int heartRate = 65,
  DateTime? at,
  List<int> rr = const [920, 925],
  int sleepState = 0,
  int? steps,
  int spo2 = 0,
}) {
  final header = btwopHeaderSize(family);
  final bytes = Uint8List(116);
  final data = ByteData.sublistView(bytes);
  final five = family == DeviceFamily.btwop5;
  bytes[0] = 47;
  bytes[1] = version ?? (five ? 18 : 24);
  data.setUint32(
    (five ? 15 : 11) - header,
    (at ?? btwopTestNow).millisecondsSinceEpoch ~/ 1000,
    Endian.little,
  );
  bytes[(five ? 22 : 21) - header] = heartRate;
  bytes[(five ? 23 : 22) - header] = rr.length;
  final rrAt = (five ? 24 : 23) - header;
  for (var i = 0; i < rr.length; i++) {
    data.setUint16(rrAt + 2 * i, rr[i], Endian.little);
  }
  if (five) bytes[81 - header] = sleepState << 4;
  if (five && steps != null) data.setUint16(57 - header, steps, Endian.little);
  if (five) bytes[82 - header] = spo2;
  final gravity = (five ? 45 : 40) - header;
  data.setFloat32(gravity, 0, Endian.little);
  data.setFloat32(gravity + 4, 0, Endian.little);
  data.setFloat32(gravity + 8, 1, Endian.little);
  data.setUint16((five ? 73 : 72) - header, 3100, Endian.little);
  return btwopFrame(bytes, family: family);
}

List<int> btwopTestMetadata(DeviceFamily family, int kind) => btwopFrame([
  family == DeviceFamily.btwop4 ? 49 : 56,
  0,
  kind,
  if (kind == 2) ...[
    ...btwopLe32(btwopTestNow.millisecondsSinceEpoch ~/ 1000),
    0,
    0,
    ...btwopLe32(0),
    ...btwopLe32(1234),
    ...btwopLe32(5678),
  ],
], family: family);

void main() {
  test(
    'device branding handles old names without changing device identity',
    () {
      for (final name in ['WHOOP 4.0', 'NOOP 4.0', 'WHOOP 4.0']) {
        final device = BtwopDevice(
          id: 'stable-id',
          name: name,
          family: DeviceFamily.btwop4,
        );
        expect(device.displayName, 'WHOOP 4.0');
        expect(device.id, 'stable-id');
        expect(device.name, name);
      }
      expect(DeviceFamily.fromStorageName('whoop4'), DeviceFamily.btwop4);
      expect(DeviceFamily.fromStorageName('ownoop5'), DeviceFamily.btwop5);
    },
  );
  test('CRC algorithms agree with independent standard check vectors', () {
    final bytes = ascii.encode('123456789');
    expect(crc8(bytes), 0xf4);
    expect(crc16Modbus(bytes), 0x4b37);
    expect(crc32(bytes), 0xcbf43926);
  });

  test('WHOOP 5 hello matches the documented wire bytes', () {
    expect(
      btwopCommand(145, 1, family: DeviceFamily.btwop5, payload: [1]),
      DeviceFamily.btwop5.clientHello,
    );
    expect(
      verifyFrame(
        DeviceFamily.btwop5.clientHello!,
        family: DeviceFamily.btwop5,
      ).ok,
      isTrue,
    );
  });

  for (final family in DeviceFamily.values) {
    test('$family checks exact length and both checksums', () {
      final frame = btwopCommand(22, 9, family: family);
      expect(verifyFrame(frame, family: family).ok, isTrue);
      expect(verifyFrame([...frame, 0], family: family).ok, isFalse);
      expect(
        verifyFrame(frame.sublist(0, frame.length - 1), family: family).ok,
        isFalse,
      );
      final badBody = List.of(frame)..[btwopHeaderSize(family) + 1] ^= 1;
      expect(verifyFrame(badBody, family: family).ok, isFalse);
      final badHeader = List.of(frame)..[2] ^= 1;
      expect(verifyFrame(badHeader, family: family).ok, isFalse);
      expect(verifyFrame([0xaa, -1, 0, 0], family: family).ok, isFalse);
    });

    test('$family reassembles every split boundary and consecutive frames', () {
      final frame = btwopTestHistory(family);
      for (var split = 1; split < frame.length; split++) {
        final assembler = BtwopReassembler(family);
        expect(assembler.feed(frame.sublist(0, split)), isEmpty);
        expect(assembler.feed(frame.sublist(split)), [frame]);
      }
      final assembler = BtwopReassembler(family);
      expect(assembler.feed([0, 1, 2, ...frame, ...frame]), [frame, frame]);
      expect(assembler.hasPendingBytes, isFalse);
    });

    test(
      '$family rejects corrupt lengths without blocking the next good frame',
      () {
        final frame = btwopTestHistory(family);
        final garbage = List.of(frame)..[1] = 0xff;
        final assembler = BtwopReassembler(family);
        expect(assembler.feed([...garbage, ...frame]), [frame]);
        expect(assembler.rejectedFrames, greaterThan(0));
      },
    );

    test(
      '$family historical layout decodes HR/RR/gravity at its own offsets',
      () {
        final packet = BtwopPacket.decode(btwopTestHistory(family), family);
        final record = packet.sensor(now: btwopTestNow)!;
        expect(record.timestamp, btwopTestNow);
        expect(record.heartRate, 65);
        // An Btwop 5 counts in 1/1024 s.
        expect(
          record.rrMs,
          family == DeviceFamily.btwop5 ? [898, 903] : [920, 925],
        );
        expect(record.gravity, [0, 0, 1]);
        expect(record.skinTemperatureRaw, 3100);
      },
    );

    test(
      '$family metadata returns the exact trim block, not a rebuilt cursor',
      () {
        final packet = BtwopPacket.decode(
          btwopTestMetadata(family, 2),
          family,
        );
        expect(packet.historyEndData, [
          ...btwopLe32(1234),
          ...btwopLe32(5678),
        ]);
        final short = BtwopPacket.decode(
          btwopFrame([49, 0, 2, 0], family: family),
          family,
        );
        expect(short.historyEndData, isNull);
      },
    );

    test(
      '$family unmapped firmware is retained without guessing a sensor layout',
      () {
        final packet = BtwopPacket.decode(
          btwopTestHistory(family, version: 99),
          family,
        );
        expect(packet.sensor(now: btwopTestNow), isNull);
        expect(packet.bytes, isNotEmpty);
      },
    );

    test(
      '$family historical timestamps are not relabeled to the current day',
      () {
        final packet = BtwopPacket.decode(btwopTestHistory(family), family);
        expect(packet.sensor(now: DateTime.utc(2026, 11, 1)), isNull);
      },
    );
  }

  test(
    'WHOOP 5 config frames use an eight-byte header and four-byte padding',
    () {
      for (final frame in Btwop5Config.enableSequenceFrames()) {
        expect(verifyFrame(frame, family: DeviceFamily.btwop5).ok, isTrue);
        final packet = BtwopPacket.decode(frame, DeviceFamily.btwop5);
        expect(packet.type, 35);
        expect(packet.code, 120);
        expect((frame.length - 12) % 4, 0);
      }
    },
  );
}
