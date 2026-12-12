import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:flutter_test/flutter_test.dart';

// Synthetic protocol events. Kept independent of the optional private package.
const stamp = '2026-12-01T10:00:00.000Z';
Map<String, dynamic> fixture(
  String session,
  int sequence,
  String kind, {
  List<int>? bytes,
  Map<String, dynamic> metadata = const {},
}) => {
  'sessionId': session,
  'sequence': sequence,
  'kind': kind,
  'receivedAt': stamp,
  'elapsedUs': sequence * 1000,
  'bytes': bytes,
  'transfer': bytes == null ? null : 'raw',
  'service': bytes == null ? null : 'service',
  'characteristic': bytes == null ? null : 'characteristic',
  'direction': bytes == null ? null : 'rx_notification',
  'metadata': metadata,
};
List<Map<String, dynamic>> acquisition(
  String session, {
  bool quality = false,
}) => [
  fixture(
    session,
    0,
    'start',
    metadata: {
      'ownerKey': 'fixture-owner',
      'deviceId': 'pod',
      'captureType': 'calibration',
      'phase': quality ? 1 : 2,
      'round': quality ? 0 : 1,
    },
  ),
  fixture(session, 1, 'frame', bytes: [0, 10, 11]),
  fixture(session, 2, 'frame', bytes: [0, 10, 11]),
  fixture(session, 3, 'frame', bytes: [0x93, 0xce, 0x58, 0x0d, 0xde]),
  if (!quality)
    fixture(
      session,
      4,
      'calibration_cuff',
      metadata: {
        'calibration': {
          'id': '$session:cuff',
          'ownerKey': 'fixture-owner',
          'measuredAt': stamp,
          'systolic': 125,
          'diastolic': 80,
          'heartRate': 62,
          'device': 'cuff',
          'metadata': {
            'source': 'calibration-cuff',
            'sessionId': session,
            'phase': 2,
            'round': 1,
            'meanPressure': 95,
            'acceptance': 'not-yet-known',
          },
        },
      },
    ),
  fixture(
    session,
    5,
    'calibration_recording',
    metadata: {
      'recording': {
        'id': '$session:acquisition',
        'sessionId': session,
        'measuredAt': stamp,
        'decoderVersion': 'calibration-acquisition-v1',
        'completeness': 'unknown',
        'calibrationId': quality ? null : '$session:cuff',
        'parts': [
          {'sequence': 1, 'start': 0, 'end': 3},
          {'sequence': 2, 'start': 0, 'end': 3},
        ],
        'links': <Object>[],
      },
    },
  ),
  fixture(session, 6, 'end', metadata: {'status': 'cancelled'}),
];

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
  Future<void> persist(List<Map<String, dynamic>> events) async {
    for (final e in events) {
      store.capture(e);
    }
    await store.flush();
    expect(store.lastError, isNull);
  }

  test(
    'automatically stores original bytes, cuff BP HR and same-round frame links',
    () async {
      await persist(acquisition('round-1'));
      await persist(acquisition('round-2'));
      final archive = await store.exportJson();
      final cuff = (archive['calibrations'] as List).first as Map;
      expect(
        [cuff['systolic'], cuff['diastolic'], cuff['heartRate']],
        [125, 80, 62],
      );
      expect((cuff['metadata'] as Map)['meanPressure'], 95);
      final rows = await db.rows(
        'SELECT session_id,calibration_id FROM recordings ORDER BY id',
      );
      expect(rows, [
        {'session_id': 'round-1', 'calibration_id': 'round-1:cuff'},
        {'session_id': 'round-2', 'calibration_id': 'round-2:cuff'},
      ]);
      expect(await store.recordingBytes('round-1:acquisition'), [
        0,
        10,
        11,
        0,
        10,
        11,
      ]);
      expect(
        (archive['events'] as List).where((e) => e['hex'] == '93ce580dde'),
        hasLength(2),
      );
      expect(await db.rows('SELECT * FROM results'), isEmpty);
      final markdown = await store.exportMarkdown();
      expect(markdown, contains('000a0b'));
      expect(markdown, contains('125 | 80 | 62'));
      expect(
        markdown,
        contains('cuff reference: same calibration acquisition'),
      );
    },
  );

  test(
    'quality and cancelled partial acquisitions retain evidence without BP invention',
    () async {
      await persist(acquisition('quality', quality: true));
      final partial = acquisition('partial');
      ((partial.firstWhere(
                  (e) => e['kind'] == 'calibration_recording',
                )['metadata']
                as Map)['recording']
            as Map)
        ..['completeness'] = 'partial'
        ..['calibrationId'] = null;
      await persist(partial);
      final records = await db.rows(
        'SELECT completeness,calibration_id FROM recordings ORDER BY id',
      );
      expect(records, [
        {'completeness': 'partial', 'calibration_id': null},
        {'completeness': 'unknown', 'calibration_id': null},
      ]);
      expect(await db.rows('SELECT * FROM calibrations'), hasLength(1));
      expect(
        (await store.exportJson())['events'],
        contains(
          predicate<Map>(
            (e) =>
                e['kind'] == 'end' &&
                (e['metadata'] as Map)['status'] == 'cancelled',
          ),
        ),
      );
    },
  );

  test(
    'dropped frame or cuff event leaves explicit partial data and queue keeps draining',
    () async {
      await persist(
        acquisition('gap')..removeWhere(
          (e) => e['sequence'] == 2 || e['kind'] == 'calibration_cuff',
        ),
      );
      final recording = (await db.rows('SELECT * FROM recordings')).single;
      expect(recording['completeness'], 'partial');
      expect(recording['calibration_id'], isNull);
      expect(await store.recordingBytes('gap:acquisition'), [0, 10, 11]);
      await persist(acquisition('next'));
      expect(await db.rows('SELECT * FROM recordings'), hasLength(2));
    },
  );

  test(
    'cuff-only interrupted round is retained even without pod frames',
    () async {
      await persist(
        acquisition('cuff-only')..removeWhere(
          (e) => e['kind'] == 'frame' || e['kind'] == 'calibration_recording',
        ),
      );
      final cuff = (await db.rows('SELECT * FROM calibrations')).single;
      expect(
        [cuff['systolic'], cuff['diastolic'], cuff['heart_rate']],
        [125, 80, 62],
      );
      expect(await db.rows('SELECT * FROM recordings'), isEmpty);
      expect(await db.rows('SELECT * FROM results'), isEmpty);
    },
  );

  test(
    'JSON roundtrip preserves calibration bytes, values, evidence and links',
    () async {
      await persist(acquisition('round-1'));
      final exported =
          jsonDecode(jsonEncode(await store.exportJson()))
              as Map<String, dynamic>;
      final restored = HiloArchiveStore(
        HiloArchiveDatabase(NativeDatabase.memory()),
      );
      addTearDown(restored.close);
      await restored.importJson(exported);
      await restored.importJson(exported);
      expect(await restored.exportJson(), exported);
      expect(await restored.recordingBytes('round-1:acquisition'), [
        0,
        10,
        11,
        0,
        10,
        11,
      ]);
    },
  );
}
