import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:flutter_test/flutter_test.dart';

/// [local] as the manufacturer sends it: local time in UTC fields.
int wallClock(DateTime local) => DateTime.utc(
  local.year,
  local.month,
  local.day,
  local.hour,
  local.minute,
  local.second,
).millisecondsSinceEpoch;

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);

  test('a result time is the local wall clock, not UTC', () {
    final local = DateTime(2026, 12, 3, 16, 35, 32);
    expect(hiloResultTime(wallClock(local)), local.toUtc().toIso8601String());
    expect(hiloResultTime(null), isNull);
    expect(hiloResultTime('16:35'), isNull);
    expect(hiloResultTime(9223372036854775807), isNull);
  });

  test(
    'opening a version 1 archive corrects the stored result times',
    () async {
      final local = DateTime(2026, 12, 3, 16, 35, 32);
      final stamp = wallClock(local);
      final db = HiloArchiveDatabase(
        NativeDatabase.memory(
          setup: (raw) {
            raw.execute('''CREATE TABLE results (id TEXT PRIMARY KEY NOT NULL,
            owner_key TEXT NOT NULL, fetched_at TEXT NOT NULL, measured_at TEXT,
            systolic INTEGER, diastolic INTEGER, heart_rate INTEGER,
            payload_json TEXT NOT NULL)''');
            raw.execute('INSERT INTO results VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
              'r',
              'owner',
              '2026-12-03T15:40:00.000Z',
              DateTime.fromMillisecondsSinceEpoch(
                stamp,
                isUtc: true,
              ).toIso8601String(),
              137,
              76,
              58,
              jsonEncode({'dateTime': stamp, 'sys': 137}),
            ]);
            raw.execute('PRAGMA user_version = 1');
          },
        ),
      );
      addTearDown(db.close);
      final rows = await db.rows('SELECT measured_at FROM results');
      expect(rows.single['measured_at'], local.toUtc().toIso8601String());
    },
  );

  test('a version 2 archive gets the recording frames index, so forgetting '
      'old night frames does not hold the archive (22 Dec 2026)', () async {
    final db = HiloArchiveDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute('''CREATE TABLE recording_frames (
            recording_id TEXT NOT NULL, part INTEGER NOT NULL,
            session_id TEXT NOT NULL, frame_sequence INTEGER NOT NULL,
            start_byte INTEGER NOT NULL, end_byte INTEGER NOT NULL,
            PRIMARY KEY(recording_id, part))''');
          raw.execute('PRAGMA user_version = 2');
        },
      ),
    );
    addTearDown(db.close);
    final index = await db.rows(
      "SELECT name FROM sqlite_master WHERE type = 'index' "
      "AND name = 'recording_frames_event'",
    );
    expect(index, hasLength(1));
    // Version 4: the recordings' pulse features.
    final features = await db.rows(
      "SELECT name FROM sqlite_master WHERE type = 'table' "
      "AND name = 'recording_features'",
    );
    expect(features, hasLength(1));
  });

  test('a new archive has it from the start', () async {
    final db = HiloArchiveDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final plan = await db.rows(
      'EXPLAIN QUERY PLAN SELECT 1 FROM recording_frames '
      "WHERE session_id = 's' AND frame_sequence = 1",
    );
    expect(
      plan.map((r) => r['detail']).join(' '),
      contains('recording_frames_event'),
    );
  });
}
