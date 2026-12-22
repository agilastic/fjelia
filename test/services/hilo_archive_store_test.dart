import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:fjelia_core/services/hilo/bp_features.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart' show BpRecording;
import 'package:flutter_test/flutter_test.dart';

// Synthetic transport fixtures only. No physiological meaning is claimed.
Map<String, dynamic> event(
  int sequence,
  String kind, {
  List<int>? bytes,
  String? transfer = 'raw',
}) => {
  'sessionId': 'session-A',
  'sequence': sequence,
  'receivedAt': '2026-12-01T10:00:00.000Z',
  'elapsedUs': sequence * 1000,
  'kind': kind,
  'transfer': transfer,
  'service': 'service',
  'characteristic': 'characteristic',
  'direction': bytes == null ? null : 'rx_notification',
  'bytes': bytes,
  'metadata': kind == 'start'
      ? {
          'deviceId': 'band-A',
          'ownerKey': 'owner-A',
          'deviceInfo': {'firmwareRevision': 'fixture'},
        }
      : kind == 'end'
      ? {'status': 'complete'}
      : <String, dynamic>{},
};

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);
  late HiloArchiveDatabase db;
  late HiloArchiveStore store;
  setUp(() {
    db = HiloArchiveDatabase(NativeDatabase.memory());
    store = HiloArchiveStore(db);
  });
  tearDown(() => store.close());

  Future<void> capture() async {
    store.capture(event(0, 'start'));
    store.capture(event(1, 'frame', bytes: [0, 10, 11, 12]));
    store.capture(event(2, 'frame', bytes: [0, 10, 11, 12]));
    store.capture(event(3, 'frame', bytes: [0x93, 0xce, 0x58, 0x0d, 0xde]));
    store.capture(event(4, 'frame', transfer: 'context', bytes: [2, 5]));
    store.capture(event(5, 'end'));
    await store.flush();
  }

  test(
    'listeners hear of a write, not of a flush with nothing to do',
    () async {
      var heard = 0;
      store.addListener(() => heard++);
      await store.flush();
      expect(heard, 0);
      // A reader that flushes first, such as the research count, stays quiet.
      expect(await store.researchMeasurementCount(), 0);
      expect(heard, 0);
      store.capture(event(0, 'start'));
      await store.flush();
      expect(heard, greaterThan(0));
    },
  );

  Future<String> result({String owner = 'owner-A'}) async {
    await store.saveResults(owner, [
      {
        'dateTime': 1796119200000,
        'sys': 121,
        'dia': 77,
        'hr': 58,
        'extra': {'quality': 3},
      },
    ], fetchedAt: '2026-12-01T11:00:00Z');
    final rows = await db.rows('SELECT id FROM results');
    return rows.single['id'] as String;
  }

  Map<String, dynamic> recording(String resultId) => {
    'id': 'recording-A',
    'sessionId': 'session-A',
    'measuredAt': '2026-12-01T09:00:00Z',
    'decoderVersion': 'manual-fixture-v1',
    'completeness': 'unknown',
    'calibrationId': null,
    'parts': [
      {'sequence': 1, 'start': 1, 'end': 4},
      {'sequence': 2, 'start': 1, 'end': 3},
    ],
    'links': [
      {
        'resultId': resultId,
        'method': 'manual fixture',
        'status': 'candidate',
        'notes': '',
      },
    ],
  };

  test('counts a session\'s written frames per transfer for an offline '
      'sync, which erases the bracelet only after them', () async {
    await capture();
    // Two frames and the end marker; the context frame on its own.
    expect(await store.archivedFrames('session-A', 'raw'), 3);
    expect(await store.archivedFrames('session-A', 'context'), 1);
    expect(await store.archivedFrames('session-B', 'raw'), 0);
  });

  test(
    'night data goes after a week; recordings and newer nights stay',
    () async {
      await capture();
      // A context frame that is part of a recording stays too.
      store.capture(event(6, 'frame', transfer: 'context', bytes: [3, 4]));
      await store.flush();
      final id = await result();
      final r = recording(id);
      r['parts'] = [
        {'sequence': 1, 'start': 1, 'end': 4},
        {'sequence': 6, 'start': 0, 'end': 2},
      ];
      await store.saveRecording(r);
      // Before the frames came: nothing goes.
      expect(await store.forgetContext(before: DateTime.utc(2026, 12, 1)), 0);
      // A week later: the plain context frame goes, nothing else.
      expect(await store.forgetContext(before: DateTime.utc(2026, 12, 8)), 1);
      expect(await store.archivedFrames('session-A', 'context'), 1);
      expect(await store.archivedFrames('session-A', 'raw'), 3);
      expect(await store.recordingBytes('recording-A'), isNotEmpty);
    },
  );

  test(
    'preserves ordered repeated frames, markers, context and buffer ownership',
    () async {
      final buffer = Uint8List.fromList([0, 10, 11, 12]);
      store.capture(event(0, 'start'));
      store.capture(event(1, 'frame', bytes: buffer));
      buffer[1] = 99;
      store.capture(event(2, 'frame', bytes: [0, 10, 11, 12]));
      store.capture(event(3, 'frame', bytes: [0x93, 0xce, 0x58, 0x0d, 0xde]));
      store.capture(event(4, 'frame', transfer: 'context', bytes: [2, 5]));
      store.capture(event(5, 'end'));
      final archive = await store.exportJson();
      final events = archive['events'] as List;
      expect(events.map((e) => e['sequence']), [0, 1, 2, 3, 4, 5]);
      expect(events[1]['hex'], '000a0b0c');
      expect(events[2]['hex'], '000a0b0c');
      expect(events[3]['hex'], '93ce580dde');
      expect(events[4]['transfer'], 'context');
      expect(archive['recordings'], isEmpty);
    },
  );

  test(
    'groups multiple frames, retains candidate status and exports BP/HR',
    () async {
      await capture();
      final id = await result();
      await store.saveRecording(recording(id));
      expect(await store.recordingBytes('recording-A'), [10, 11, 12, 10, 11]);
      final markdown = await store.exportMarkdown();
      expect(markdown, contains('0a0b0c<br>0a0b'));
      expect(markdown, contains('121 | 77 | 58 | candidate: manual fixture'));
      expect(markdown, contains('complete event sequence'));
    },
  );

  test(
    'unassigned manufacturer values never become inferred frame labels',
    () async {
      await capture();
      await result();
      final archive = await store.exportJson();
      expect(archive['recordings'], isEmpty);
      final markdown = await store.exportMarkdown();
      expect(markdown, contains('Unassigned manufacturer results'));
      expect(markdown, contains('121 | 77 | 58'));
      final results = archive['results'] as List;
      expect(results.single['payload_json'], contains('quality'));
    },
  );

  test(
    'full archive roundtrip is lossless and reimport is idempotent',
    () async {
      await capture();
      final id = await result();
      await store.saveCalibration({
        'id': 'cal-A',
        'ownerKey': 'owner-A',
        'measuredAt': '2026-12-01T08:00:00Z',
        'systolic': 125,
        'diastolic': 80,
        'heartRate': 60,
        'device': 'fixture cuff',
        'metadata': {},
      });
      await store.saveRecording({...recording(id), 'calibrationId': 'cal-A'});
      final archive = await store.exportJson();
      final other = HiloArchiveStore(
        HiloArchiveDatabase(NativeDatabase.memory()),
      );
      addTearDown(other.close);
      await other.importJson(archive);
      await other.importJson(archive);
      expect(await other.exportJson(), archive);
      expect(await other.recordingBytes('recording-A'), [10, 11, 12, 10, 11]);
    },
  );

  test(
    'invalid annotation import rolls back frames and results atomically',
    () async {
      await capture();
      final id = await result();
      final archive = await store.exportJson();
      archive['recordings'] = [
        {
          ...recording(id),
          'parts': [
            {'sequence': 1, 'start': 0, 'end': 500},
          ],
        },
      ];
      final other = HiloArchiveStore(
        HiloArchiveDatabase(NativeDatabase.memory()),
      );
      addTearDown(other.close);
      await expectLater(other.importJson(archive), throwsFormatException);
      expect((await other.exportJson())['events'], isEmpty);
      expect((await other.exportJson())['results'], isEmpty);
    },
  );

  test(
    'conflicting bytes cannot overwrite an existing event identity',
    () async {
      await capture();
      final archive = await store.exportJson();
      (archive['events'] as List)[1]['hex'] = 'ff';
      await expectLater(store.importJson(archive), throwsFormatException);
      expect(
        ((await store.exportJson())['events'] as List)[1]['hex'],
        '000a0b0c',
      );
    },
  );

  test('cross-owner BP links and calibration reuse are rejected', () async {
    await capture();
    final id = await result(owner: 'owner-B');
    await expectLater(
      store.saveRecording(recording(id)),
      throwsFormatException,
    );
    expect((await store.exportJson())['recordings'], isEmpty);
  });

  test('interrupted sessions and frame gaps are visible in exports', () async {
    store.capture(event(0, 'start'));
    store.capture(event(2, 'frame', bytes: [1, 2]));
    expect(await store.exportMarkdown(), contains('interrupted / ongoing'));
    store.capture(event(3, 'end'));
    expect(await store.exportMarkdown(), contains('incomplete / unclosed'));
  });

  test(
    'storage failure does not escape capture, preserves queue for retry',
    () async {
      await db.rows('SELECT * FROM sessions');
      await db.customStatement('PRAGMA query_only = ON');
      store.capture(event(0, 'start'));
      await store.flush();
      expect(store.lastError, contains('Archive write failed'));
      await expectLater(store.exportJson(), throwsStateError);
      await db.customStatement('PRAGMA query_only = OFF');
      await store.flush();
      expect((await store.exportJson())['events'], hasLength(1));
    },
  );

  test(
    'invalid result payloads remain archived without invented values',
    () async {
      await store.saveResults('owner-A', [
        {'sys': 'unknown', 'quality': 0, 'dateTime': 9223372036854775807},
      ]);
      final results = (await store.exportJson())['results'] as List;
      expect(results.single['systolic'], isNull);
      expect(results.single['heart_rate'], isNull);
      expect(results.single['payload_json'], contains('unknown'));
    },
  );

  test('forgetting a week of night frames gives their space back '
      '(22 Dec 2026)', () async {
    store.capture(event(0, 'start'));
    for (var i = 1; i <= 3000; i++) {
      store.capture(
        event(
          i,
          'frame',
          transfer: 'context',
          bytes: List.filled(2000, i % 256),
        ),
      );
    }
    store.capture(event(3001, 'end'));
    await store.flush();
    Future<int> free() async =>
        (await db.rows('PRAGMA freelist_count')).single.values.first as int;
    // Nothing forgotten yet: nothing to give back.
    expect(await store.compactIfSparse(minFreeBytes: 0), isFalse);
    expect(await store.forgetContext(before: DateTime.utc(2026, 12, 8)), 3000);
    // 6 MB forgotten: forgetContext compacted on its own, no free pages
    // are left.
    expect(await free(), 0);
    expect(await store.archivedFrames('session-A', 'context'), 0);
  });

  test('pulse features are kept per recording and go with it '
      '(22 Dec 2026)', () async {
    await capture();
    await store.saveRecording(recording(await result()));
    final kept = BpRecording(
      id: 'recording-A',
      start: DateTime.utc(2026, 12, 1, 9),
      night: true,
      shape: null,
      prv: 31.5,
    );
    await store.saveRecordingFeatures([kept]);
    var rows = await db.rows('SELECT * FROM recording_features');
    expect(rows.single['version'], bpFeatureVersion);
    expect(rows.single['night'], 1);
    final back = bpRecordingFromJson(
      id: 'recording-A',
      start: DateTime.parse(rows.single['start'] as String),
      night: true,
      features:
          jsonDecode(rows.single['features_json'] as String)
              as Map<String, Object?>,
    );
    expect(back.prv, 31.5);
    expect(back.start, kept.start);
    // Deleting the recording deletes its features.
    await db.customStatement("DELETE FROM recordings WHERE id = 'recording-A'");
    rows = await db.rows('SELECT * FROM recording_features');
    expect(rows, isEmpty);
  });
}
