import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart'
    show aktiiaWallClock;

part 'hilo_archive_database.g.dart';

/// Separate research database. No migration or writes to fjelia_db, and no
/// registration with nearby/coach sync. SQL is explicit to keep the wire archive
/// independent of evolving application models.
@DriftDatabase(tables: [])
class HiloArchiveDatabase extends _$HiloArchiveDatabase {
  HiloArchiveDatabase(super.executor);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (_) async {
      for (final sql in _schema) {
        await customStatement(sql);
      }
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) await _correctResultTimes();
      if (from < 3) await _indexRecordingFrames();
      if (from < 4) await customStatement(_recordingFeatures);
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  /// Version 1 read the manufacturer's wall-clock time as UTC.
  Future<void> _correctResultTimes() async {
    for (final r in await rows('SELECT id, payload_json FROM results')) {
      final payload = jsonDecode(r['payload_json'] as String);
      await customStatement('UPDATE results SET measured_at = ? WHERE id = ?', [
        payload is Map ? hiloResultTime(payload['dateTime']) : null,
        r['id'],
      ]);
    }
  }

  /// Version 3: the frames of recordings found by their event. Deleting
  /// old night frames looked up every recording frame for every event (in
  /// its own query and for the foreign key) and held the archive for about
  /// a minute, so the bracelet's sync waited behind it (22 Dec 2026: 126 s
  /// on a copy, 0.03 s with the index).
  Future<void> _indexRecordingFrames() async {
    final table = await rows(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' "
      "AND name = 'recording_frames'",
    );
    if (table.isEmpty) return;
    await customStatement(_recordingFramesIndex);
  }

  Future<List<Map<String, dynamic>>> rows(
    String sql, [
    List<Variable> args = const [],
  ]) async => [
    for (final row in await customSelect(sql, variables: args).get()) row.data,
  ];
}

/// When a manufacturer result was measured, in UTC. Its `dateTime` is the
/// wall-clock time where it was taken, written as if it were UTC (a result
/// shown as 16:35 CET carries 16:35Z), so it is read as this phone's local
/// time. Null when missing or out of range.
String? hiloResultTime(Object? stamp) {
  if (stamp is! int) return null;
  try {
    return aktiiaWallClock(stamp).toUtc().toIso8601String();
  } on ArgumentError {
    return null;
  }
}

/// Recording frames by the event they come from (version 3).
const _recordingFramesIndex =
    '''CREATE INDEX IF NOT EXISTS recording_frames_event
    ON recording_frames(session_id, frame_sequence)''';

/// The pulse features of each recording, worked out once (version 4):
/// fjelia_core's `bpFeatureVersion` they were worked out with, the
/// recording's start and day or night, and the features as JSON. A row
/// without features marks a recording that is none (no valid header).
const _recordingFeatures = '''CREATE TABLE IF NOT EXISTS recording_features (
    recording_id TEXT PRIMARY KEY NOT NULL
      REFERENCES recordings(id) ON DELETE CASCADE,
    version INTEGER NOT NULL,
    start TEXT,
    night INTEGER,
    features_json TEXT
  )''';

const _schema = [
  '''CREATE TABLE sessions (
    id TEXT PRIMARY KEY NOT NULL,
    started_at TEXT NOT NULL,
    device_id TEXT NOT NULL,
    owner_key TEXT NOT NULL,
    metadata_json TEXT NOT NULL
  )''',
  '''CREATE TABLE events (
    session_id TEXT NOT NULL REFERENCES sessions(id),
    sequence INTEGER NOT NULL CHECK(sequence >= 0),
    received_at TEXT NOT NULL,
    elapsed_us INTEGER NOT NULL CHECK(elapsed_us >= 0),
    kind TEXT NOT NULL,
    transfer TEXT,
    service_uuid TEXT,
    characteristic_uuid TEXT,
    direction TEXT,
    bytes BLOB,
    metadata_json TEXT NOT NULL,
    PRIMARY KEY(session_id, sequence)
  )''',
  '''CREATE TABLE results (
    id TEXT PRIMARY KEY NOT NULL,
    owner_key TEXT NOT NULL,
    fetched_at TEXT NOT NULL,
    measured_at TEXT,
    systolic INTEGER,
    diastolic INTEGER,
    heart_rate INTEGER,
    payload_json TEXT NOT NULL
  )''',
  '''CREATE INDEX results_time ON results(owner_key, measured_at)''',
  '''CREATE TABLE calibrations (
    id TEXT PRIMARY KEY NOT NULL,
    owner_key TEXT NOT NULL,
    measured_at TEXT NOT NULL,
    systolic INTEGER NOT NULL CHECK(systolic > 0),
    diastolic INTEGER NOT NULL CHECK(diastolic > 0),
    heart_rate INTEGER,
    device TEXT NOT NULL,
    metadata_json TEXT NOT NULL
  )''',
  '''CREATE TABLE recordings (
    id TEXT PRIMARY KEY NOT NULL,
    session_id TEXT NOT NULL REFERENCES sessions(id),
    measured_at TEXT,
    decoder_version TEXT NOT NULL,
    completeness TEXT NOT NULL CHECK(completeness IN ('unknown','complete','partial')),
    calibration_id TEXT REFERENCES calibrations(id)
  )''',
  '''CREATE TABLE recording_frames (
    recording_id TEXT NOT NULL REFERENCES recordings(id) ON DELETE CASCADE,
    part INTEGER NOT NULL CHECK(part >= 0),
    session_id TEXT NOT NULL,
    frame_sequence INTEGER NOT NULL,
    start_byte INTEGER NOT NULL CHECK(start_byte >= 0),
    end_byte INTEGER NOT NULL CHECK(end_byte > start_byte),
    PRIMARY KEY(recording_id, part),
    FOREIGN KEY(session_id, frame_sequence) REFERENCES events(session_id, sequence)
  )''',
  _recordingFramesIndex,
  _recordingFeatures,
  '''CREATE TABLE measurement_links (
    recording_id TEXT NOT NULL REFERENCES recordings(id) ON DELETE CASCADE,
    result_id TEXT NOT NULL REFERENCES results(id),
    method TEXT NOT NULL,
    status TEXT NOT NULL CHECK(status IN ('candidate','confirmed','rejected')),
    notes TEXT NOT NULL,
    PRIMARY KEY(recording_id, result_id)
  )''',
];
