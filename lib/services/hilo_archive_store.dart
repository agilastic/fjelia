import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:fjelia_core/services/hilo/bp_features.dart';
import 'package:fjelia_core/services/hilo/hilo_raw.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart' show BpRecording;
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/foundation.dart';

import '../db/hilo_archive_database.dart';

String _canonical(Object? value) {
  Object? ordered(Object? v) => switch (v) {
    Map v => {
      for (final k in v.keys.cast<String>().toList()..sort()) k: ordered(v[k]),
    },
    List v => v.map(ordered).toList(),
    _ => v,
  };
  return jsonEncode(ordered(value));
}

String _text(Map<String, dynamic> map, String key) {
  final value = map[key];
  if (value is! String || value.isEmpty) throw FormatException('Missing $key');
  return value;
}

String _time(String value) {
  if (!RegExp(r'(Z|[+-]\d\d:\d\d)$').hasMatch(value)) {
    throw const FormatException('Timestamp needs UTC or a timezone offset');
  }
  return DateTime.parse(value).toUtc().toIso8601String();
}

Uint8List _unhex(String hex) {
  if (hex.length.isOdd || !RegExp(r'^[0-9a-fA-F]*$').hasMatch(hex)) {
    throw const FormatException('Invalid HEX');
  }
  return Uint8List.fromList([
    for (var i = 0; i < hex.length; i += 2)
      int.parse(hex.substring(i, i + 2), radix: 16),
  ]);
}

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

/// A recording decoded for the archive page.
class HiloDecodedRecording {
  const HiloDecodedRecording(this.id, this.recording, this.pulse, this.nearest);
  final String id;
  final HiloRecording recording;
  final HiloPulse? pulse;
  final ({
    DateTime at,
    int? systolic,
    int? diastolic,
    int? heartRate,
    String? type,
  })?
  nearest;
}

/// A passive, bounded write queue. Capture failures are visible here but never
/// change production sync. This deliberately does NOT guarantee archive-before-
/// erase: the production upload/erase policy was explicitly kept unchanged.
class HiloArchiveStore extends ChangeNotifier {
  HiloArchiveStore(this.db);
  final HiloArchiveDatabase db;
  final _pending = <Map<String, dynamic>>[];
  Future<void>? _draining;
  Timer? _timer;
  bool _closed = false;
  bool _closeStarted = false;
  bool _notifierDisposed = false;
  String? lastError;
  int droppedEvents = 0;

  void capture(Map<String, dynamic> event) {
    if (_closed) return;
    if (_pending.length >= 8192) {
      droppedEvents++;
      lastError =
          'Archive queue full; capture is incomplete ($droppedEvents dropped).';
      return;
    }
    // Own the input: BLE buffers may be reused after this callback returns.
    _pending.add({
      ...event,
      'bytes': event['bytes'] == null
          ? null
          : Uint8List.fromList((event['bytes'] as List).cast<int>()),
      'metadata': jsonDecode(jsonEncode(event['metadata'] ?? {})),
    });
    _timer ??= Timer(const Duration(milliseconds: 250), () {
      _timer = null;
      unawaited(flush());
    });
    if ((_pending.length >= 128 || event['kind'] == 'end') &&
        _draining == null) {
      unawaited(flush());
    }
  }

  void captureResults(String ownerKey, List<Map<String, dynamic>> results) {
    // The same queue serializes responses with frame batches, so export can
    // flush both without a race. Original response entries are immutable.
    capture({
      'kind': '_results',
      'metadata': {
        'ownerKey': ownerKey,
        'results': results,
        'fetchedAt': DateTime.now().toUtc().toIso8601String(),
      },
    });
  }

  Future<void> flush() async {
    _timer?.cancel();
    _timer = null;
    if (_draining case final Future<void> current) {
      await current;
      if (_pending.isNotEmpty) await flush();
      return;
    }
    final done = Completer<void>();
    _draining = done.future;
    // Listeners hear of a write or a failure, not of a flush with nothing to
    // do: a reader that flushes first would otherwise wake itself again.
    var changed = false;
    try {
      while (_pending.isNotEmpty) {
        final batch = _pending.take(128).toList();
        try {
          await db.transaction(() async {
            for (final event in batch) {
              if (event['kind'] == '_results') {
                final m = event['metadata'] as Map<String, dynamic>;
                await saveResults(
                  _text(m, 'ownerKey'),
                  (m['results'] as List).cast<Map<String, dynamic>>(),
                  fetchedAt: _text(m, 'fetchedAt'),
                );
              } else {
                await _saveEvent(event);
              }
            }
          });
          _pending.removeRange(0, batch.length);
          changed = true;
        } catch (e) {
          changed = true;
          // Retain the batch for retry; never let a background failure escape.
          lastError =
              'Archive write failed: ${e.runtimeType}. Pending data retained for retry.';
          break;
        }
      }
    } finally {
      _draining = null;
      done.complete();
      if (!_closed && changed) notifyListeners();
    }
  }

  Future<void> _saveEvent(
    Map<String, dynamic> e, {
    bool verifyExisting = false,
  }) async {
    final session = _text(e, 'sessionId');
    final kind = _text(e, 'kind');
    final time = _time(_text(e, 'receivedAt'));
    final metadata = (e['metadata'] as Map).cast<String, dynamic>();
    if (kind == 'start') {
      await db.customStatement(
        'INSERT OR IGNORE INTO sessions VALUES (?, ?, ?, ?, ?)',
        [
          session,
          time,
          _text(metadata, 'deviceId'),
          _text(metadata, 'ownerKey'),
          _canonical(metadata),
        ],
      );
    }
    final bytes = e['bytes'] as Uint8List?;
    final values = <Object?>[
      session,
      e['sequence'],
      time,
      e['elapsedUs'],
      kind,
      e['transfer'],
      e['service'],
      e['characteristic'],
      e['direction'],
      bytes,
      _canonical(metadata),
    ];
    if (verifyExisting) {
      final old = await db.rows(
        'SELECT * FROM events WHERE session_id = ? AND sequence = ?',
        [Variable(session), Variable(e['sequence'] as int)],
      );
      if (old.isNotEmpty) {
        final existing = _eventJson(old.single);
        final incoming = {
          ...e,
          'receivedAt': time,
          'hex': bytes == null ? null : _hex(bytes),
        }..remove('bytes');
        if (_canonical(existing) != _canonical(incoming)) {
          throw const FormatException('Conflicting frame identity');
        }
        return;
      }
    }
    await db.customStatement(
      'INSERT INTO events VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
      values,
    );
    if (kind == 'calibration_cuff') {
      final calibration = (metadata['calibration'] as Map)
          .cast<String, dynamic>();
      final owners = await db.rows(
        'SELECT owner_key FROM sessions WHERE id = ?',
        [Variable(session)],
      );
      if (owners.isEmpty ||
          owners.single['owner_key'] != calibration['ownerKey']) {
        throw const FormatException('Calibration owner mismatch');
      }
      if (calibration['systolic'] is! int ||
          calibration['diastolic'] is! int ||
          (calibration['systolic'] as int) <=
              (calibration['diastolic'] as int)) {
        throw const FormatException('Invalid calibration pressure order');
      }
      await saveCalibration(calibration);
    } else if (kind == 'calibration_recording') {
      await _saveCalibrationAcquisition(session, metadata);
    }
  }

  /// A directly observed protocol round, not an inferred waveform/BP match.
  /// Missing archive frames leave a partial group and never poison the queue.
  Future<void> _saveCalibrationAcquisition(
    String session,
    Map<String, dynamic> metadata,
  ) async {
    final recording = Map<String, dynamic>.from(metadata['recording'] as Map);
    if (recording['sessionId'] != session) {
      throw const FormatException('Calibration recording session mismatch');
    }
    final expected = (recording['parts'] as List).cast<Map<String, dynamic>>();
    final frames = {
      for (final frame in await db.rows(
        'SELECT sequence, bytes, direction, transfer FROM events WHERE session_id = ?',
        [Variable(session)],
      ))
        frame['sequence']: frame,
    };
    final parts = <Map<String, dynamic>>[];
    for (final part in expected) {
      final frame = frames[part['sequence']];
      final bytes = frame?['bytes'] as Uint8List?;
      if (frame == null ||
          bytes == null ||
          frame['direction'] != 'rx_notification' ||
          frame['transfer'] != 'raw' ||
          part['start'] is! int ||
          part['end'] is! int ||
          (part['start'] as int) < 0 ||
          (part['end'] as int) <= (part['start'] as int) ||
          (part['end'] as int) > bytes.length) {
        continue;
      }
      parts.add(part);
    }
    // Original events and any cuff result remain available.
    if (parts.isEmpty) {
      return;
    }
    recording['parts'] = parts;
    if (parts.length != expected.length) recording['completeness'] = 'partial';
    final calibrationId = recording['calibrationId'];
    if (calibrationId != null) {
      final known = await db.rows('SELECT id FROM calibrations WHERE id = ?', [
        Variable(calibrationId as String),
      ]);
      if (known.isEmpty) recording['calibrationId'] = null;
    }
    await saveRecording(recording);
  }

  Future<void> saveResults(
    String ownerKey,
    List<Map<String, dynamic>> payloads, {
    String? fetchedAt,
  }) async {
    if (ownerKey.isEmpty) throw const FormatException('Missing result owner');
    for (final payload in payloads) {
      final json = _canonical(payload);
      final id = sha256.convert(utf8.encode('$ownerKey\n$json')).toString();
      // An out-of-range timestamp stays in payload_json as received.
      final measured = hiloResultTime(payload['dateTime']);
      // Malformed/unknown payloads are still archived, without invented labels.
      int? integer(String k) => payload[k] is int ? payload[k] as int : null;
      await db.customStatement(
        'INSERT OR IGNORE INTO results VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
        [
          id,
          ownerKey,
          _time(fetchedAt ?? DateTime.now().toUtc().toIso8601String()),
          measured,
          integer('sys'),
          integer('dia'),
          integer('hr'),
          json,
        ],
      );
    }
  }

  /// Explicitly reconstructed groups; no inferred frame/BP boundaries. Ranges
  /// use [start, end) byte offsets and must refer to RX raw/context frames.
  Future<void> saveRecording(
    Map<String, dynamic> recording,
  ) => db.transaction(() async {
    final id = _text(recording, 'id');
    final session = _text(recording, 'sessionId');
    final sessions = await db.rows(
      'SELECT owner_key FROM sessions WHERE id = ?',
      [Variable(session)],
    );
    if (sessions.isEmpty) throw const FormatException('Unknown session');
    final owner = sessions.single['owner_key'];
    final parts = (recording['parts'] as List).cast<Map<String, dynamic>>();
    if (parts.isEmpty) throw const FormatException('Recording needs frames');
    final frames = {
      for (final frame in await db.rows(
        'SELECT sequence, bytes, direction, transfer FROM events WHERE session_id = ?',
        [Variable(session)],
      ))
        frame['sequence']: frame,
    };
    for (final part in parts) {
      final frame = frames[part['sequence']];
      if (frame == null) throw const FormatException('Unknown frame');
      final bytes = frame['bytes'] as Uint8List?;
      final start = part['start'] as int;
      final end = part['end'] as int;
      if (frame['direction'] != 'rx_notification' ||
          !['raw', 'context'].contains(frame['transfer']) ||
          bytes == null ||
          start < 0 ||
          end <= start ||
          end > bytes.length) {
        throw const FormatException('Invalid recording byte range');
      }
    }
    final calibration = recording['calibrationId'] as String?;
    if (calibration != null) {
      final rows = await db.rows(
        'SELECT owner_key FROM calibrations WHERE id = ?',
        [Variable(calibration)],
      );
      if (rows.isEmpty || rows.single['owner_key'] != owner) {
        throw const FormatException('Calibration owner mismatch');
      }
    }
    final existing = await db.rows(
      'SELECT session_id FROM recordings WHERE id = ?',
      [Variable(id)],
    );
    if (existing.isNotEmpty && existing.single['session_id'] != session) {
      throw const FormatException('Recording session cannot change');
    }
    await db.customStatement(
      '''INSERT INTO recordings VALUES (?, ?, ?, ?, ?, ?)
      ON CONFLICT(id) DO UPDATE SET measured_at=excluded.measured_at,
      decoder_version=excluded.decoder_version, completeness=excluded.completeness,
      calibration_id=excluded.calibration_id''',
      [
        id,
        session,
        recording['measuredAt'] == null
            ? null
            : _time(recording['measuredAt'] as String),
        _text(recording, 'decoderVersion'),
        _text(recording, 'completeness'),
        calibration,
      ],
    );
    await db.customStatement(
      'DELETE FROM recording_frames WHERE recording_id = ?',
      [id],
    );
    for (var i = 0; i < parts.length; i++) {
      final part = parts[i];
      await db.customStatement(
        'INSERT INTO recording_frames VALUES (?, ?, ?, ?, ?, ?)',
        [id, i, session, part['sequence'], part['start'], part['end']],
      );
    }
    await db.customStatement(
      'DELETE FROM measurement_links WHERE recording_id = ?',
      [id],
    );
    for (final link
        in (recording['links'] as List? ?? []).cast<Map<String, dynamic>>()) {
      final result = _text(link, 'resultId');
      final rows = await db.rows('SELECT owner_key FROM results WHERE id = ?', [
        Variable(result),
      ]);
      if (rows.isEmpty || rows.single['owner_key'] != owner) {
        throw const FormatException('BP result owner mismatch');
      }
      await db.customStatement(
        'INSERT INTO measurement_links VALUES (?, ?, ?, ?, ?)',
        [
          id,
          result,
          _text(link, 'method'),
          _text(link, 'status'),
          link['notes'] as String? ?? '',
        ],
      );
    }
  });

  Future<void> saveCalibration(Map<String, dynamic> c) async {
    final old = await db.rows('SELECT * FROM calibrations WHERE id = ?', [
      Variable(_text(c, 'id')),
    ]);
    if (old.isNotEmpty) {
      final row = old.single;
      if (row['owner_key'] != c['ownerKey'] ||
          row['measured_at'] != _time(_text(c, 'measuredAt')) ||
          row['systolic'] != c['systolic'] ||
          row['diastolic'] != c['diastolic'] ||
          row['heart_rate'] != c['heartRate'] ||
          row['device'] != c['device'] ||
          row['metadata_json'] != _canonical(c['metadata'] ?? {})) {
        throw const FormatException('Calibration is immutable; use a new ID');
      }
      return;
    }
    await db.customStatement(
      '''INSERT INTO calibrations VALUES (?, ?, ?, ?, ?, ?, ?, ?)
      ON CONFLICT(id) DO UPDATE SET metadata_json=excluded.metadata_json''',
      [
        _text(c, 'id'),
        _text(c, 'ownerKey'),
        _time(_text(c, 'measuredAt')),
        c['systolic'] as int,
        c['diastolic'] as int,
        c['heartRate'] as int?,
        _text(c, 'device'),
        _canonical(c['metadata'] ?? {}),
      ],
    );
  }

  Future<Map<String, dynamic>> exportJson() async {
    await flush();
    if (_pending.isNotEmpty) {
      throw StateError(lastError ?? 'Uncommitted archive data');
    }
    return db.transaction(() async {
      final recordings = await db.rows('SELECT * FROM recordings ORDER BY id');
      return {
        'format': 'fjelia-hilo-archive',
        'version': 1,
        'sessions': await db.rows(
          'SELECT * FROM sessions ORDER BY started_at, id',
        ),
        'events': [
          for (final e in await db.rows(
            'SELECT * FROM events ORDER BY session_id, sequence',
          ))
            _eventJson(e),
        ],
        'results': await db.rows('SELECT * FROM results ORDER BY id'),
        'calibrations': [
          for (final c in await db.rows(
            'SELECT * FROM calibrations ORDER BY id',
          ))
            {
              'id': c['id'],
              'ownerKey': c['owner_key'],
              'measuredAt': c['measured_at'],
              'systolic': c['systolic'],
              'diastolic': c['diastolic'],
              'heartRate': c['heart_rate'],
              'device': c['device'],
              'metadata': jsonDecode(c['metadata_json'] as String),
            },
        ],
        'recordings': [
          for (final r in recordings)
            {
              'id': r['id'],
              'sessionId': r['session_id'],
              'measuredAt': r['measured_at'],
              'decoderVersion': r['decoder_version'],
              'completeness': r['completeness'],
              'calibrationId': r['calibration_id'],
              'parts': [
                for (final p in await db.rows(
                  'SELECT * FROM recording_frames WHERE recording_id = ? ORDER BY part',
                  [Variable(r['id'] as String)],
                ))
                  {
                    'sequence': p['frame_sequence'],
                    'start': p['start_byte'],
                    'end': p['end_byte'],
                  },
              ],
              'links': [
                for (final l in await db.rows(
                  'SELECT * FROM measurement_links WHERE recording_id = ? ORDER BY result_id',
                  [Variable(r['id'] as String)],
                ))
                  {
                    'resultId': l['result_id'],
                    'method': l['method'],
                    'status': l['status'],
                    'notes': l['notes'],
                  },
              ],
            },
        ],
      };
    });
  }

  Map<String, dynamic> _eventJson(Map<String, dynamic> e) => {
    'sessionId': e['session_id'],
    'sequence': e['sequence'],
    'receivedAt': e['received_at'],
    'elapsedUs': e['elapsed_us'],
    'kind': e['kind'],
    'transfer': e['transfer'],
    'service': e['service_uuid'],
    'characteristic': e['characteristic_uuid'],
    'direction': e['direction'],
    'hex': e['bytes'] == null ? null : _hex(e['bytes'] as Uint8List),
    'metadata': jsonDecode(e['metadata_json'] as String),
  };

  /// Explicit local import/restore. Immutable event identities cannot overwrite
  /// bytes; annotation changes are atomic. Nothing goes into normal BP history.
  Future<void> importJson(Map<String, dynamic> archive) async {
    if (archive['format'] != 'fjelia-hilo-archive' || archive['version'] != 1) {
      throw const FormatException('Unsupported Hilo archive');
    }
    await flush();
    if (_pending.isNotEmpty) {
      throw StateError('Flush pending capture before import');
    }
    await db.transaction(() async {
      for (final e
          in (archive['events'] as List).cast<Map<String, dynamic>>()) {
        await _saveEvent(
          {...e, 'bytes': e['hex'] == null ? null : _unhex(e['hex'] as String)}
            ..remove('hex'),
          verifyExisting: true,
        );
      }
      for (final r
          in (archive['results'] as List).cast<Map<String, dynamic>>()) {
        await saveResults(_text(r, 'owner_key'), [
          (jsonDecode(_text(r, 'payload_json')) as Map).cast<String, dynamic>(),
        ], fetchedAt: _text(r, 'fetched_at'));
      }
      for (final c
          in (archive['calibrations'] as List).cast<Map<String, dynamic>>()) {
        await saveCalibration(c);
      }
      for (final r
          in (archive['recordings'] as List).cast<Map<String, dynamic>>()) {
        await saveRecording(r);
      }
    });
    notifyListeners();
  }

  /// The context transfer's frames of every capture, each capture's in the
  /// order received (see fjelia_core's hilo_context.dart).
  /// What the bracelet has sent of the data the night computations read
  /// (context and raw): how much and the latest. Unchanged, there is
  /// nothing new to compute.
  Future<String> signalKey() async {
    await flush();
    final rows = await db.rows(
      """SELECT COUNT(*) AS n, MAX(received_at) AS t FROM events
      WHERE transfer IN ('context', 'raw') AND direction = 'rx_notification'""",
    );
    final r = rows.isEmpty ? const <String, dynamic>{} : rows.first;
    return '${r['n'] ?? 0}/${r['t'] ?? ''}';
  }

  Future<List<List<Uint8List>>> contextFrames() async {
    await flush();
    final bySession = <String, List<Uint8List>>{};
    for (final e in await db.rows('''SELECT session_id, bytes FROM events
      WHERE transfer = 'context' AND direction = 'rx_notification'
      AND bytes IS NOT NULL ORDER BY session_id, sequence''')) {
      (bySession[e['session_id'] as String] ??= []).add(
        e['bytes'] as Uint8List,
      );
    }
    return bySession.values.toList();
  }

  /// The cuff readings of calibrations and research measurements, oldest
  /// first; they are kept only here.
  Future<List<({DateTime at, int systolic, int diastolic})>>
  cuffReadings() async {
    await flush();
    return [
      for (final r in await db.rows(
        'SELECT measured_at, systolic, diastolic FROM calibrations ORDER BY measured_at',
      ))
        (
          at: DateTime.parse(r['measured_at'] as String),
          systolic: r['systolic'] as int,
          diastolic: r['diastolic'] as int,
        ),
    ];
  }

  /// Keeps the pulse features of [recordings], worked out with
  /// [bpFeatureVersion], and marks [notRecordings] (no valid header) so
  /// neither is measured again.
  Future<void> saveRecordingFeatures(
    List<BpRecording> recordings, {
    List<String> notRecordings = const [],
  }) async {
    if (recordings.isEmpty && notRecordings.isEmpty) return;
    await db.transaction(() async {
      for (final r in recordings) {
        await db.customStatement(
          '''INSERT OR REPLACE INTO recording_features
          (recording_id, version, start, night, features_json)
          VALUES (?, ?, ?, ?, ?)''',
          [
            r.id,
            bpFeatureVersion,
            r.start.toUtc().toIso8601String(),
            r.night ? 1 : 0,
            jsonEncode(bpFeaturesToJson(r)),
          ],
        );
      }
      for (final id in notRecordings) {
        await db.customStatement(
          '''INSERT OR REPLACE INTO recording_features
          (recording_id, version, start, night, features_json)
          VALUES (?, ?, NULL, NULL, NULL)''',
          [id, bpFeatureVersion],
        );
      }
    });
  }

  /// When the pod took its 30-second recordings between [from] and [to]:
  /// it was worn then, whether or not a pulse could be read from them.
  Future<List<DateTime>> recordingTimes(DateTime from, DateTime to) async {
    await flush();
    return [
      for (final r in await db.rows(
        'SELECT measured_at FROM recordings '
        'WHERE measured_at >= ? AND measured_at < ? ORDER BY measured_at',
        [
          Variable(from.toUtc().toIso8601String()),
          Variable(to.toUtc().toIso8601String()),
        ],
      ))
        ?DateTime.tryParse(r['measured_at'] as String),
    ];
  }

  /// Cuff measurements taken for research, kept on the phone only.
  Future<int> researchMeasurementCount() async {
    await flush();
    final rows = await db.rows(
      "SELECT COUNT(*) AS n FROM calibrations WHERE json_extract(metadata_json, '\$.source') = 'research-cuff'",
    );
    return rows.single['n'] as int;
  }

  /// Forgets the bracelet's night data (its context frames) received before
  /// [before]: the nights worked out of it are saved in the app's database
  /// and final 12 hours after they end. The pulse-wave recordings stay,
  /// whole: the bracelet's calibration is fitted to them. Returns how many
  /// frames went.
  Future<int> forgetContext({required DateTime before}) async {
    await flush();
    final cut = before.toUtc().toIso8601String();
    final rows = await db.rows(
      '''SELECT COUNT(*) AS n FROM events WHERE transfer = 'context'
      AND received_at < ? AND NOT EXISTS (SELECT 1 FROM recording_frames p
      WHERE p.session_id = events.session_id
      AND p.frame_sequence = events.sequence)''',
      [Variable(cut)],
    );
    final n = rows.single['n'] as int;
    if (n == 0) return 0;
    await db.customStatement(
      '''DELETE FROM events WHERE transfer = 'context' AND received_at < ?
      AND NOT EXISTS (SELECT 1 FROM recording_frames p
      WHERE p.session_id = events.session_id
      AND p.frame_sequence = events.sequence)''',
      [cut],
    );
    notifyListeners();
    await compactIfSparse();
    return n;
  }

  /// Gives the space of forgotten frames back: SQLite keeps deleted pages
  /// in the file, so the archive never shrank (22 Dec 2026: 34 of 87 MB
  /// free). Only when at least [share] of the file and [minFreeBytes] are
  /// free, so it runs about once after a night is forgotten, not after
  /// every sync; it takes a second or two. Returns whether it ran.
  Future<bool> compactIfSparse({
    double share = .25,
    int minFreeBytes = 4 * 1024 * 1024,
  }) async {
    int pragma(List<Map<String, dynamic>> rows) => rows.single.values.first;
    final free = pragma(await db.rows('PRAGMA freelist_count'));
    final pages = pragma(await db.rows('PRAGMA page_count'));
    final size = pragma(await db.rows('PRAGMA page_size'));
    if (pages == 0 || free < pages * share || free * size < minFreeBytes) {
      return false;
    }
    await flush();
    await db.customStatement('VACUUM');
    log(
      '[HiloArchive] compacted: ${(free * size / 1048576).toStringAsFixed(1)} '
      'of ${(pages * size / 1048576).toStringAsFixed(1)} MB were free',
    );
    return true;
  }

  /// How many received frames with bytes of [transfer] ('raw' or 'context')
  /// of [session] are written; 0 while anything captured is still unwritten.
  /// An offline sync erases the bracelet only once this covers every frame
  /// it read: the archive is then the data's only copy.
  Future<int> archivedFrames(String session, String transfer) async {
    await flush();
    if (_pending.isNotEmpty) return 0;
    final rows = await db.rows(
      '''SELECT COUNT(*) AS n FROM events WHERE session_id = ?
      AND transfer = ? AND direction = 'rx_notification'
      AND bytes IS NOT NULL AND length(bytes) > 0''',
      [Variable(session), Variable(transfer)],
    );
    return rows.single['n'] as int;
  }

  /// Finds the recordings in every capture's raw frames and keeps each as a
  /// recording with its frames ([hiloRawDecoderVersion]); ones already kept,
  /// with their links, stay as they are. Returns how many were added.
  Future<int> decodeRecordings() async {
    await flush();
    final known = {
      for (final r in await db.rows('SELECT id FROM recordings')) r['id'],
    };
    final frames = <String, List<HiloRawFrame>>{};
    for (final e in await db.rows(
      '''SELECT session_id, sequence, bytes FROM events
      WHERE transfer = 'raw' AND direction = 'rx_notification'
      AND bytes IS NOT NULL ORDER BY session_id, sequence''',
    )) {
      (frames[e['session_id'] as String] ??= []).add(
        HiloRawFrame(e['sequence'] as int, e['bytes'] as Uint8List),
      );
    }
    var added = 0;
    for (final MapEntry(key: session, value: raw) in frames.entries) {
      for (final t in splitHiloRaw(raw)) {
        final r = HiloRecording.parse(t.payload);
        if (r == null) continue;
        final id = '$session-${r.start.millisecondsSinceEpoch ~/ 1000}';
        if (known.contains(id)) continue;
        await saveRecording({
          'id': id,
          'sessionId': session,
          'measuredAt': r.start.toIso8601String(),
          'decoderVersion': hiloRawDecoderVersion,
          'completeness': r.samples.length >= r.sampleRateHz * 30
              ? 'complete'
              : 'partial',
          'parts': [
            for (final p in t.parts)
              {'sequence': p.sequence, 'start': p.start, 'end': p.end},
          ],
        });
        added++;
      }
    }
    if (added > 0) notifyListeners();
    return added;
  }

  /// The kept recordings, newest first, each decoded with its pulse and the
  /// manufacturer's result nearest in time (within [within]); the nearest is
  /// a hint, not a link.
  Future<List<HiloDecodedRecording>> decodedRecordings({
    Duration within = const Duration(minutes: 30),
  }) async {
    final results = await db.rows(
      'SELECT * FROM results WHERE measured_at IS NOT NULL',
    );
    final found = <HiloDecodedRecording>[];
    for (final row in await db.rows(
      'SELECT id, measured_at FROM recordings ORDER BY measured_at DESC',
    )) {
      final r = HiloRecording.parse(await recordingBytes(row['id'] as String));
      if (r == null) continue;
      Map<String, dynamic>? nearest;
      var gap = within;
      for (final x in results) {
        final d = DateTime.parse(
          x['measured_at'] as String,
        ).difference(r.start);
        if (d.abs() <= gap) {
          gap = d.abs();
          nearest = x;
        }
      }
      found.add(
        HiloDecodedRecording(
          row['id'] as String,
          r,
          r.pulse,
          nearest == null
              ? null
              : (
                  at: DateTime.parse(nearest['measured_at'] as String),
                  systolic: nearest['systolic'] as int?,
                  diastolic: nearest['diastolic'] as int?,
                  heartRate: nearest['heart_rate'] as int?,
                  type:
                      (jsonDecode(nearest['payload_json'] as String)
                              as Map)['measurementType']
                          as String?,
                ),
        ),
      );
    }
    return found;
  }

  Future<Uint8List> recordingBytes(String id) async {
    final parts = await db.rows(
      '''SELECT e.bytes, p.start_byte, p.end_byte
      FROM recording_frames p JOIN events e ON e.session_id=p.session_id AND e.sequence=p.frame_sequence
      WHERE p.recording_id = ? ORDER BY p.part''',
      [Variable(id)],
    );
    if (parts.isEmpty) throw const FormatException('Unknown recording');
    return Uint8List.fromList([
      for (final p in parts)
        ...(p['bytes'] as Uint8List).sublist(
          p['start_byte'] as int,
          p['end_byte'] as int,
        ),
    ]);
  }

  Future<String> exportMarkdown() async {
    final a = await exportJson();
    String cell(Object? value) => (value?.toString() ?? '—')
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('|', '&#124;')
        .replaceAll('\r', '')
        .replaceAll('\n', '<br>');
    final out = StringBuffer('# Hilo HEX / BP / HR archive\n\n');
    out.writeln(
      'Experimental archive. No local BP calculation. Only explicit recording links are shown; candidate links are not confirmed labels.\n',
    );
    final events = (a['events'] as List).cast<Map<String, dynamic>>();
    final calibrations = {
      for (final c in (a['calibrations'] as List).cast<Map<String, dynamic>>())
        c['id']: c,
    };
    final results = {
      for (final r in (a['results'] as List).cast<Map<String, dynamic>>())
        r['id']: r,
    };
    out.writeln(
      '| Recording | Session | Measurement time | Frame ranges [start,end) | HEX (one line per part) | SBP mmHg | DBP mmHg | HR bpm | Link | Calibration |',
    );
    out.writeln('|---|---|---|---|---|---:|---:|---:|---|---|');
    for (final r in (a['recordings'] as List).cast<Map<String, dynamic>>()) {
      final parts = (r['parts'] as List).cast<Map<String, dynamic>>();
      final hex = <String>[];
      for (final p in parts) {
        final e = events.firstWhere(
          (e) =>
              e['sessionId'] == r['sessionId'] &&
              e['sequence'] == p['sequence'],
        );
        hex.add(
          (e['hex'] as String).substring(
            (p['start'] as int) * 2,
            (p['end'] as int) * 2,
          ),
        );
      }
      final links = (r['links'] as List).cast<Map<String, dynamic>>();
      for (final link in links.isEmpty ? <Map<String, dynamic>>[{}] : links) {
        final result = results[link['resultId']];
        final cuff = calibrations[r['calibrationId']];
        out.writeln(
          '| ${[r['id'], r['sessionId'], r['measuredAt'], parts.map((p) => "${p['sequence']} [${p['start']},${p['end']})").join(', '), hex.join('\n'), result?['systolic'] ?? cuff?['systolic'], result?['diastolic'] ?? cuff?['diastolic'], result?['heart_rate'] ?? cuff?['heartRate'], link.isEmpty ? (cuff == null ? 'unassigned' : 'cuff reference: same calibration acquisition') : "${link['status']}: ${link['method']}", r['calibrationId']].map(cell).join(' | ')} |',
        );
      }
    }
    out.writeln(
      '\n## Original frames\n\n| Session | Sequence | Received UTC | Transfer | Direction | Characteristic | HEX |\n|---|---:|---|---|---|---|---|',
    );
    for (final e in events.where((e) => e['hex'] != null)) {
      out.writeln(
        '| ${[e['sessionId'], e['sequence'], e['receivedAt'], e['transfer'], e['direction'], e['characteristic'], e['hex']].map(cell).join(' | ')} |',
      );
    }
    out.writeln(
      '\n## Unassigned manufacturer results\n\n| Result ID | Owner | Measurement UTC | SBP mmHg | DBP mmHg | HR bpm |\n|---|---|---|---:|---:|---:|',
    );
    final assigned = {
      for (final r in (a['recordings'] as List).cast<Map<String, dynamic>>())
        for (final l in r['links'] as List) l['resultId'],
    };
    for (final r in results.values.where((r) => !assigned.contains(r['id']))) {
      out.writeln(
        '| ${[r['id'], r['owner_key'], r['measured_at'], r['systolic'], r['diastolic'], r['heart_rate']].map(cell).join(' | ')} |',
      );
    }
    out.writeln(
      '\n## Session completeness\n\n| Session | Sync status | Archive sequence |\n|---|---|---|',
    );
    for (final s in a['sessions'] as List) {
      final rows = events.where((e) => e['sessionId'] == s['id']).toList();
      final ended = rows.isNotEmpty && rows.last['kind'] == 'end';
      final contiguous = List.generate(
        rows.length,
        (i) => rows[i]['sequence'] == i,
      ).every((v) => v);
      out.writeln(
        '| ${cell(s['id'])} | ${cell(ended ? rows.last['metadata']['status'] : 'interrupted / ongoing')} | ${ended && contiguous ? 'complete event sequence' : 'incomplete / unclosed'} |',
      );
    }
    return out.toString();
  }

  @override
  void dispose() {
    if (!_notifierDisposed) {
      _notifierDisposed = true;
      super.dispose();
    }
    unawaited(close());
  }

  Future<void> close() async {
    if (_closeStarted) return;
    _closeStarted = true;
    _closed = true;
    _timer?.cancel();
    await flush();
    await db.close();
    dispose();
  }
}
