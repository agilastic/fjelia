import 'package:drift/drift.dart';

part 'hilo_archive_database.g.dart';

/// Separate research database. No migration or writes to fjelia_db, and no
/// registration with nearby/coach sync. SQL is explicit to keep the wire archive
/// independent of evolving application models.
@DriftDatabase(tables: [])
class HiloArchiveDatabase extends _$HiloArchiveDatabase {
  HiloArchiveDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (_) async {
      for (final sql in _schema) {
        await customStatement(sql);
      }
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  Future<List<Map<String, dynamic>>> rows(
    String sql, [
    List<Variable> args = const [],
  ]) async => [
    for (final row in await customSelect(sql, variables: args).get()) row.data,
  ];
}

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
  '''CREATE TABLE measurement_links (
    recording_id TEXT NOT NULL REFERENCES recordings(id) ON DELETE CASCADE,
    result_id TEXT NOT NULL REFERENCES results(id),
    method TEXT NOT NULL,
    status TEXT NOT NULL CHECK(status IN ('candidate','confirmed','rejected')),
    notes TEXT NOT NULL,
    PRIMARY KEY(recording_id, result_id)
  )''',
];
