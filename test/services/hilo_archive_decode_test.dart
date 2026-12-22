import 'dart:math' as math;
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:flutter_test/flutter_test.dart';

import 'hilo_archive_store_test.dart' show event;

/// A synthetic 30 s recording at 60 bpm in the band's framing: no real data.
List<Uint8List> _recordingFrames(DateTime start) {
  final payload = BytesBuilder()
    ..add(
      (ByteData(4)..setUint32(0, start.millisecondsSinceEpoch ~/ 1000)).buffer
          .asUint8List(),
    )
    ..add([0, 12, 0, 100, 1, 12]);
  for (var i = 0; i < 3000; i++) {
    final v =
        (20000 * math.pow(math.sin(math.pi * i / 100), 2)).round() & 0xffffff;
    payload.add([v >> 16, v >> 8 & 0xff, v & 0xff]);
  }
  payload.add(List.filled(13, 14));
  final bytes = payload.takeBytes();
  return [
    for (var o = 0; o < bytes.length; o += 241)
      Uint8List.fromList([
        o == 0 ? 0xc7 : 0x47,
        o ~/ 241,
        math.min(241, bytes.length - o),
        ...bytes.sublist(o, math.min(bytes.length, o + 241)),
      ]),
    Uint8List.fromList([0x47, 99, 5, 0x93, 0xce, 0x58, 0x0d, 0xde]),
  ];
}

/// [t] as the manufacturer sends it: this phone's local time in UTC fields.
int wallClock(DateTime t) {
  final l = t.toLocal();
  return DateTime.utc(
    l.year,
    l.month,
    l.day,
    l.hour,
    l.minute,
    l.second,
  ).millisecondsSinceEpoch;
}

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);
  late HiloArchiveStore store;
  setUp(
    () =>
        store = HiloArchiveStore(HiloArchiveDatabase(NativeDatabase.memory())),
  );
  tearDown(() => store.close());

  test('raw transfers become recordings with their pulse and the nearest '
      'Hilo result; decoding again keeps what is there', () async {
    final start = DateTime.utc(2026, 12, 2, 4, 5, 49);
    store.capture(event(0, 'start'));
    var seq = 1;
    for (final f in _recordingFrames(start)) {
      store.capture(event(seq++, 'frame', bytes: f));
    }
    store.capture(event(seq, 'end'));
    await store.saveResults('owner-A', [
      {
        // Hilo writes the local wall-clock time as if it were UTC, at the
        // middle of the 30 s recording.
        'dateTime': wallClock(start.add(const Duration(seconds: 15))),
        'sys': 120,
        'dia': 62,
        'hr': 54,
        'measurementType': 'POD',
      },
    ], fetchedAt: '2026-12-02T06:00:00Z');

    expect(await store.decodeRecordings(), 1);
    expect(await store.decodeRecordings(), 0);
    final list = await store.decodedRecordings();
    expect(list, hasLength(1));
    final d = list.single;
    expect(d.recording.start, start);
    expect(d.recording.samples, hasLength(3000));
    expect(d.pulse!.bpm, closeTo(60, 1.5));
    expect(d.nearest!.systolic, 120);
    expect(d.nearest!.type, 'POD');
    // Kept as a recording of the archive, so the exports carry it.
    final exported = await store.exportJson();
    final recording = (exported['recordings'] as List).single as Map;
    expect(recording['decoderVersion'], 'hilo-raw-1');
    expect((recording['parts'] as List), hasLength(38));
  });
}
