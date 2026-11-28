import 'package:drift_flutter/drift_flutter.dart';
import 'package:fjelia_data/sync_debug.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart';
import '../services/source_priority_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  ref.keepAlive();
  final db = openAppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// The app database. The background workout check opens it from its own
/// engine too, so a writer waits for the other instead of failing.
///
/// [engine] tags concurrent-access debug output (`fjelia_data`
/// `sync_debug.dart`): `app` for the main engine, `healthBackground` for the
/// headless iOS workout check, etc. Concurrency instrumentation is
/// debug-only (`kDebugMode`) and changes no behavior; a separate engine has
/// its own counters on the same SQLite file.
AppDatabase openAppDatabase({String engine = 'app'}) {
  // Debug-only concurrent-DB-access instrumentation; no effect on behavior.
  syncDebugTag = engine;
  syncDebugEnabled = kDebugMode;
  // `dart:developer.log` goes to DevTools, not the `flutter run` console;
  // `debugPrint` shows in the same stream as `flutter:` lines.
  syncDebugSink = kDebugMode ? debugPrint : null;
  syncDebugLog(
    'openAppDatabase engine=$engine name=fjelia_db busy_timeout=5000',
  );
  return AppDatabase(
    driftDatabase(
      name: 'fjelia_db',
      native: const DriftNativeOptions(setup: _waitForLocks),
    ),
    metricPriorityReader: priorityForGroup,
  );
}

void _waitForLocks(dynamic db) => db.execute('PRAGMA busy_timeout = 5000;');
