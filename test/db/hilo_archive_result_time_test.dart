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
}
