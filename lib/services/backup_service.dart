import '../l10n/l10n_ext.dart';

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'package:fjelia_data/sync.dart';

import '../db/database.dart';

import 'package:fjelia_core/models/backup_restore.dart';
import 'package:fjelia_core/utils/log.dart';

import 'media_service.dart';
import 'ownoop_history_store.dart' show ownoopRawKeep;

// Decompression and JSON parsing must not block the progress indicator.
Map<String, dynamic> _decodeBackup(List<int> bytes) =>
    _decodeArchive(ZipDecoder().decodeBytes(bytes));

/// Same for a backup on disk: entries are read as needed, so the photos and
/// videos in it never have to fit into memory.
Map<String, dynamic> _decodeBackupFile(String path) {
  final input = InputFileStream(path);
  try {
    return _decodeArchive(ZipDecoder().decodeStream(input));
  } finally {
    input.closeSync();
  }
}

/// The photos and videos of a backup (`media/…`), written into [folder] one
/// by one. [source] is the backup's path or its bytes. Returns the count.
int _extractMedia((Object source, String folder) job) {
  final (source, folder) = job;
  final input = source is String
      ? InputFileStream(source)
      : InputMemoryStream(source as List<int>);
  try {
    var count = 0;
    for (final entry in ZipDecoder().decodeStream(input)) {
      final name = entry.name;
      if (!entry.isFile || !name.startsWith('media/')) continue;
      final base = name.substring('media/'.length);
      // Only plain file names: nothing may land outside the media folder.
      if (base.isEmpty || base.contains('/') || base.contains('..')) continue;
      final output = OutputFileStream('$folder/$base');
      entry.writeContent(output);
      output.closeSync();
      count++;
    }
    return count;
  } finally {
    input.closeSync();
  }
}

Map<String, dynamic> _decodeArchive(Archive archive) {
  final json = archive.findFile('backup.json');
  if (json != null) {
    final hilo = archive.findFile(_hiloArchivePath);
    return {
      'payload': jsonDecode(utf8.decode(json.content as List<int>)),
      if (hilo != null)
        'hilo': jsonDecode(utf8.decode(hilo.content as List<int>)),
    };
  }
  final sqlite = archive.findFile('alzora_db.sqlite');
  final settings = archive.findFile('fjelia_settings.json');
  if (sqlite == null || settings == null) {
    throw FormatException(tr.thisZipIsNotA);
  }
  return {
    'sqlite': sqlite.content as List<int>,
    'settings': jsonDecode(utf8.decode(settings.content as List<int>)),
  };
}

// Device/chunk names are content hashes. Never accept arbitrary archive paths.
final _ownoopArchivePath = RegExp(
  r'^whoop/([0-9a-f]{64})/([0-9a-f]{64}\.json\.gz)$',
);

int _extractOwnoopHistory((Object source, String folder) job) {
  final (source, folder) = job;
  final input = source is String
      ? InputFileStream(source)
      : InputMemoryStream(source as List<int>);
  try {
    var count = 0;
    for (final entry in ZipDecoder().decodeStream(input)) {
      final match = _ownoopArchivePath.firstMatch(entry.name);
      if (!entry.isFile || match == null) continue;
      final device = Directory('$folder/${match[1]}')
        ..createSync(recursive: true);
      final output = OutputFileStream('${device.path}/${match[2]}');
      entry.writeContent(output);
      output.closeSync();
      count++;
    }
    return count;
  } finally {
    input.closeSync();
  }
}

/// The Hilo research archive's full export (frames, results, recordings).
const _hiloArchivePath = 'hilo/archive.json';

/// Portable data/settings backup. Credentials and provider API keys are excluded.
/// Oldest backup schema that restores into the current database.
const _oldestRestorableSchema = 44;

/// Tables added after the oldest restorable schema, with the schema that
/// added them. A backup older than that has no such table, and none is owed.
const _tableAddedIn = {
  'lab_tests': 76,
  'race_courses': 77,
  'gear': 75,
  'activity_gear': 75,
  'coach_messages': 74,
  'strength_exercise_notes': 73,
  'hr_zone_definitions': 72,
  'hr_zone_summaries': 72,
  'absences': 70,
  'activity_sports': 69,
  'pro_reports': 66,
  'coach_memories': 65,
  'plan_adjustments': 64,
  'ecg_recordings': 63,
  'ecg_sample_chunks': 63,
  'indoor_recordings': 63,
  'activity_titles': 60,
  'deleted_activities': 58,
  'waist_measurements': 57,
  'media_items': 56,
  'dfa_alpha1_results': 55,
  'strength_proposal_decisions': 53,
  'strength_exercise_variants': 52,
  'strength_equipment_increments': 52,
  'strength_plan_revisions': 52,
  'strength_plan_heads': 52,
  'strength_activity_logs': 52,
  'strength_performed_exercises': 52,
  'strength_performed_sets': 52,
  'nutrition_records': 51,
  'nutrition_reminder_records': 51,
  'plan_goals': 47,
  'provider_cleanups': 48,
  'workout_deliveries': 48,
  'hrv_training_episodes': 49,
  'hrv_episode_aliases': 49,
  'hrv_episode_measurements': 49,
  'hrv_episode_feedback': 49,
  'hrv_reminder_preferences': 49,
  'hrv_post_reminders': 49,
  'hrv_notification_operations': 49,
  'hrv_notification_action_receipts': 49,
  'hrv_native_cleanups': 49,
};

/// Data that belongs to this installation and its operating system: pending
/// request ids, outbox operations, handled actions and the cleanup journal.
/// Exported as empty tables so the format stays complete, never restored.
const _installationLocal = {
  'nutrition_reminder_records',
  'hrv_post_reminders',
  'hrv_notification_operations',
  'hrv_notification_action_receipts',
  'hrv_native_cleanups',
};

/// Settings of this installation that a restore never switches on: the
/// reminder is off after a restore until the athlete turns it on again here.
const _reminderPreferences = 'hrv_reminder_preferences';

class BackupService {
  BackupService(
    this.db, {
    this.beforeRestore,
    this.afterRestore,
    this.mediaRoot,
    this.ownoopHistoryDirectory,
    this.hiloArchiveExport,
    this.hiloArchiveImport,
    this.onRestored,
  });
  final AppDatabase db;

  /// Runs at the very end of a restore, once the database, the photos and
  /// the strap's and Hilo's raw archives are all back: the app reloads what
  /// it shows and works out (the data were written behind its back).
  final Future<void> Function()? onRestored;

  /// Where the media folder lives; the app's support folder unless given.
  final Directory? mediaRoot;

  /// Raw strap history must travel in backups: acknowledged data may already
  /// have been released by the strap. Supplied by the app's backup provider.
  final Future<Directory> Function()? ownoopHistoryDirectory;

  /// The Hilo archive lives in its own database: its full export goes into
  /// the backup, and a restore merges it in, keeping what was captured since.
  final Future<Map<String, dynamic>> Function()? hiloArchiveExport;
  final Future<void> Function(Map<String, dynamic>)? hiloArchiveImport;

  MediaService get _media => MediaService(db, root: mediaRoot);

  /// Runs once a restore has committed, for work outside the database such as
  /// removing stale operating-system notifications.
  final Future<void> Function()? afterRestore;
  final Future<void> Function()? beforeRestore;
  static const _storage = FlutterSecureStorage();
  static bool _include(String key) =>
      key == 'user_profile_v1' ||
      key.startsWith('custom_hr_zones_') ||
      key == 'source_priority_v3' ||
      key.startsWith('visibility_') ||
      key == 'ai_coach_enabled' ||
      key == 'ai_coach_provider' ||
      key == 'ai_coach_model' ||
      key == 'ai_coach_briefing_mode';

  /// Writes the backup ZIP: the data as `backup.json` and the photos and
  /// videos under `media/`, streamed from disk. Without [includeVideos] the
  /// video files are left out, without [includePhotos] the photo files; their
  /// entries stay, so a restore on this phone keeps them ([_replaceMedia]).
  /// The strap's raw history goes in for the last [ownoopRawKeep] only:
  /// what was worked out from older history is in the tables already.
  Future<File> export({
    Directory? directory,
    bool includeVideos = true,
    bool includePhotos = true,
    DateTime? now,
  }) async {
    final tables = <String, Object?>{};
    await db.transaction(() async {
      for (final table in db.allTables) {
        final name = table.actualTableName;
        if (_installationLocal.contains(name)) {
          tables[name] = <Object?>[];
          continue;
        }
        tables[name] = (await db.customSelect('SELECT * FROM "$name"').get())
            .map((r) => r.data)
            .toList();
      }
      // The epoch and the switch are this installation's, not portable.
      for (final row in (tables[_reminderPreferences] as List?) ?? const []) {
        (row as Map<String, Object?>)
          ..['opted_in'] = 0
          ..['enabled_since_utc'] = null
          ..['installation_epoch'] = '';
      }
    });
    final settings = {
      for (final e in (await _storage.readAll()).entries)
        if (_include(e.key)) e.key: e.value,
    };
    final prefs = await SharedPreferences.getInstance();
    final preferences = {
      for (final key in prefs.getKeys())
        if (key == 'plan_default_view' ||
            key.startsWith('visible_') ||
            key.startsWith('heat_acclimation_') ||
            key.endsWith('_write_health_enabled'))
          key: prefs.get(key),
    };
    final content = utf8.encode(
      jsonEncode({
        'format': 'fjelia-backup',
        'version': 1,
        'schema': db.schemaVersion,
        'tables': tables,
        'settings': settings,
        'preferences': preferences,
        // The ids the other devices know the records by: a restore keeps
        // them, so a paired computer gets no second copy.
        'syncRowIds': await db.syncRowIdsForBackup(),
      }),
    );
    final dir = directory ?? await getTemporaryDirectory();
    final path =
        '${dir.path}/fjelia_backup_${DateTime.now().millisecondsSinceEpoch}.zip';
    final encoder = ZipFileEncoder()..create(path);
    try {
      encoder.addArchiveFile(
        ArchiveFile('backup.json', content.length, content),
      );
      final media = ((tables['media_items'] as List?) ?? const []).cast<Map>();
      if (media.isNotEmpty) {
        final folder = await _media.folder();
        for (final row in media) {
          final video = row['kind'] == 'video';
          if (video ? !includeVideos : !includePhotos) continue;
          for (final name in [row['file_name'], row['thumb_name']]) {
            if (name is! String) continue;
            final file = File('${folder.path}/$name');
            if (!await file.exists()) continue;
            // Photos and videos are compressed already: stored as they are.
            encoder.addArchiveFile(
              ArchiveFile.stream('media/$name', InputFileStream(file.path))
                ..compression = CompressionType.none,
            );
          }
        }
      }
      final ownoop = await ownoopHistoryDirectory?.call();
      if (ownoop != null && await ownoop.exists()) {
        // Only the last days of raw history: an indexed file whose records
        // all ended before goes no more; one not indexed yet always does.
        final since = (now ?? DateTime.now()).subtract(ownoopRawKeep);
        final ended = {
          for (final f in await db.archiveFilesOf('whoop'))
            if (f.lastAt case final last? when last.isBefore(since)) f.name,
        };
        await for (final file in ownoop.list(
          recursive: true,
          followLinks: false,
        )) {
          if (file is! File) continue;
          final relative = file.path
              .substring(ownoop.path.length + 1)
              .replaceAll('\\', '/');
          final name = 'whoop/$relative';
          if (!_ownoopArchivePath.hasMatch(name)) continue;
          if (ended.contains(relative)) continue;
          encoder.addArchiveFile(
            ArchiveFile.stream(name, InputFileStream(file.path))
              ..compression = CompressionType.none,
          );
        }
      }
      if (hiloArchiveExport case final export?) {
        try {
          final bytes = utf8.encode(jsonEncode(await export()));
          encoder.addArchiveFile(
            ArchiveFile(_hiloArchivePath, bytes.length, bytes),
          );
        } catch (e) {
          // The rest of the backup still matters more than this part.
          log('[Backup] Hilo archive left out: $e');
        }
      }
    } finally {
      await encoder.close();
    }
    return File(path);
  }

  /// Videos that a backup would include, for asking before the export.
  /// How many photos and videos there are and how much room they take: the
  /// backup asks whether to include them.
  Future<({int count, int bytes})> mediaSummary() async {
    final row = await db
        .customSelect(
          'SELECT COUNT(*) AS n, COALESCE(SUM(bytes), 0) AS b FROM media_items',
          readsFrom: {db.mediaItems},
        )
        .getSingle();
    return (count: row.read<int>('n'), bytes: row.read<int>('b'));
  }

  /// Like [restore], reading the backup from [path] instead of memory, so a
  /// backup with videos restores without loading it whole.
  Future<BackupRestoreResult> restoreFile(
    String path, {
    void Function(BackupRestoreProgress)? onProgress,
  }) async {
    onProgress?.call(BackupRestoreProgress(tr.openingBackupZip, 0.02));
    final decoded = await compute(_decodeBackupFile, path);
    return _restoreDecoded(decoded, path, onProgress);
  }

  Future<BackupRestoreResult> restore(
    List<int> bytes, {
    void Function(BackupRestoreProgress)? onProgress,
  }) async {
    onProgress?.call(BackupRestoreProgress(tr.openingBackupZip, 0.02));
    final decoded = await compute(_decodeBackup, bytes);
    return _restoreDecoded(decoded, bytes, onProgress);
  }

  Future<BackupRestoreResult> _restoreDecoded(
    Map<String, dynamic> decoded,
    Object zip,
    void Function(BackupRestoreProgress)? onProgress,
  ) async {
    await beforeRestore?.call();
    AppDatabase? source;
    Directory? temporary;
    try {
      Map<String, dynamic> payload;
      if (decoded.containsKey('sqlite')) {
        onProgress?.call(
          BackupRestoreProgress(tr.migratingOriginalAppBackup, 0.08),
        );
        temporary = await Directory.systemTemp.createTemp('fjelia-restore-');
        final file = File('${temporary.path}/original.sqlite');
        await file.writeAsBytes(decoded['sqlite'] as List<int>);
        source = AppDatabase(NativeDatabase.createInBackground(file));
        // Opening a private copy applies the normal database migrations. Never
        // replace the live database file while its connection is open.
        final check = await source.customSelect('PRAGMA integrity_check').get();
        if (check.length != 1 || check.single.data.values.single != 'ok') {
          throw FormatException(tr.theBackupDatabaseIsDamaged);
        }
        final actual =
            (await source
                    .customSelect(
                      "SELECT name FROM sqlite_master WHERE type = 'table'",
                    )
                    .get())
                .map((r) => r.read<String>('name'))
                .toSet();
        final expected = db.allTables.map((t) => t.actualTableName).toSet();
        if (!actual.containsAll(expected)) {
          throw FormatException(tr.theOriginalBackupIsMissing);
        }
        payload = {
          'format': 'fjelia-backup',
          'version': 1,
          'schema': db.schemaVersion,
          'settings': decoded['settings'],
        };
      } else {
        payload = Map<String, dynamic>.from(decoded['payload'] as Map);
      }
      final result = await _restorePayload(
        payload,
        source: source,
        onProgress: onProgress,
      );
      await _replaceMedia(zip);
      final ownoop = await ownoopHistoryDirectory?.call();
      if (ownoop != null) {
        // Content-addressed chunks are merged, preserving raw history collected
        // on this phone since the backup was made. Pairings are not restored.
        await compute(_extractOwnoopHistory, (zip, ownoop.path));
      }
      if ((decoded['hilo'], hiloArchiveImport) case (
        final Map hilo,
        final import?,
      )) {
        try {
          await import(hilo.cast<String, dynamic>());
        } catch (e) {
          log('[Backup] Hilo archive not restored: $e');
        }
      }
      try {
        await onRestored?.call();
      } catch (e) {
        log('[Backup] reload after restore failed: $e');
      }
      return result;
    } finally {
      await source?.close();
      if (temporary != null) await temporary.delete(recursive: true);
    }
  }

  /// The restored data replaced every media entry: the backup's files come
  /// in beside the ones on this phone (a backup without photos or videos
  /// keeps those here), then what no entry names goes, and an entry whose
  /// file is on neither goes too. A failure here leaves the data restored.
  Future<void> _replaceMedia(Object zip) async {
    try {
      final folder = await _media.folder();
      final count = await compute(_extractMedia, (zip, folder.path));
      final rows = await db.select(db.mediaItems).get();
      final named = {
        for (final r in rows) ...[r.fileName, ?r.thumbName],
      };
      await for (final entity in folder.list()) {
        final name = entity.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
        if (!named.contains(name)) await entity.delete(recursive: true);
      }
      for (final r in rows) {
        if (!await File('${folder.path}/${r.fileName}').exists()) {
          await (db.delete(
            db.mediaItems,
          )..where((t) => t.id.equals(r.id))).go();
        }
      }
      log('[Backup] restored $count media files');
    } catch (e) {
      log('[Backup] media not restored: $e');
    }
  }

  Future<BackupRestoreResult> _restorePayload(
    Map<String, dynamic> payload, {
    AppDatabase? source,
    void Function(BackupRestoreProgress)? onProgress,
  }) async {
    // A backup from the previous schema restores: the later versions only
    // added columns, which an older row simply leaves empty. Anything older
    // or newer than that is refused.
    final schema = payload['schema'];
    if (payload['format'] != 'fjelia-backup' ||
        payload['version'] != 1 ||
        schema is! int ||
        schema < _oldestRestorableSchema ||
        schema > db.schemaVersion) {
      throw FormatException(tr.backupFormatOrDatabaseVersion);
    }
    final raw = payload['tables'];
    if (source == null && raw is! Map) {
      throw FormatException(tr.invalidBackupData);
    }
    final names = db.allTables.map((t) => t.actualTableName).toSet();
    if (source == null &&
        ((raw as Map).keys.toSet().difference(names).isNotEmpty ||
            names
                .difference(raw.keys.cast<String>().toSet())
                .where((n) => (_tableAddedIn[n] ?? 0) <= schema)
                .isNotEmpty)) {
      throw FormatException(tr.backupTablesDoNotMatch);
    }
    final settings = Map<String, dynamic>.from(payload['settings'] as Map);
    final preferences = Map<String, dynamic>.from(
      payload['preferences'] as Map? ?? {},
    );
    final counts = <String, int>{};
    for (final name in names) {
      counts[name] = source != null
          ? (await source
                    .customSelect('SELECT COUNT(*) AS n FROM "$name"')
                    .getSingle())
                .read<int>('n')
          : (((raw as Map)[name] as List?)?.length ?? 0);
    }
    final total = counts.values.fold(0, (a, b) => a + b);
    var completed = 0;
    log(
      '[Backup] restore validated: ${counts['activity_records']} activities, '
      '${counts['training_sessions']} planned sessions, $total records',
    );
    onProgress?.call(
      BackupRestoreProgress(tr.restoringRecords, 0.15, total: total),
    );
    await db.transaction(() async {
      // Native ids of requests that may still be pending on this phone. The
      // tables that know them are about to be replaced, so they are kept in
      // the cleanup journal until the platform confirmed their removal.
      final owedIds = <int>{};
      final epoch =
          (await db
                  .customSelect(
                    'SELECT installation_epoch AS e FROM hrv_reminder_preferences LIMIT 1',
                  )
                  .getSingleOrNull())
              ?.read<String>('e');
      for (final q in const [
        'SELECT native_notification_id AS id FROM hrv_post_reminders',
        'SELECT native_notification_id AS id FROM hrv_notification_operations',
      ]) {
        for (final r in await db.customSelect(q).get()) {
          owedIds.add(r.read<int>('id'));
        }
      }
      for (final name in names) {
        if (name == 'hrv_native_cleanups') continue; // the journal stays
        await db.customStatement('DELETE FROM "$name"');
      }
      for (final id in owedIds) {
        await db.customStatement(
          'INSERT OR IGNORE INTO hrv_native_cleanups '
          '(native_notification_id, installation_epoch, created_at_utc) '
          'VALUES (?, ?, ?)',
          [
            id,
            epoch ?? '',
            DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000,
          ],
        );
      }
      for (final name in names) {
        if (_installationLocal.contains(name)) continue;
        final columns =
            (await db.customSelect('PRAGMA table_info("$name")').get())
                .map((r) => r.read<String>('name'))
                .toSet();
        for (var offset = 0; offset < counts[name]!; offset += 100) {
          final rows = source != null
              ? (await source
                        .customSelect(
                          'SELECT * FROM "$name" LIMIT 100 OFFSET $offset',
                        )
                        .get())
                    .map((r) => r.data)
                    .toList()
              : ((raw as Map)[name] as List).skip(offset).take(100).toList();
          for (final row in rows) {
            final values = Map<String, dynamic>.from(row as Map);
            if (values.isEmpty ||
                values.keys.any((k) => !columns.contains(k))) {
              throw FormatException(tr.invalidBackupColumns);
            }
            final cols = values.keys.map((k) => '"$k"').join(',');
            await db.customStatement(
              'INSERT INTO "$name" ($cols) VALUES (${List.filled(values.length, '?').join(',')})',
              values.values.toList(),
            );
            completed++;
          }
          onProgress?.call(
            BackupRestoreProgress(
              'Restoring ${name.replaceAll('_', ' ')}',
              0.15 + 0.75 * (total == 0 ? 1 : completed / total),
              completed: completed,
              total: total,
            ),
          );
          // Allow frames to paint between batches, even with a local executor.
          await Future<void>.delayed(Duration.zero);
        }
      }
      // A restored reminder preference is never switched on, and gets a new
      // epoch so an old notification cannot act on this data.
      await db.customStatement(
        'UPDATE hrv_reminder_preferences SET opted_in = 0, '
        'enabled_since_utc = NULL, installation_epoch = ?, '
        'revision = revision + 1',
        [const Uuid().v4()],
      );
      // Raw SQL bypasses Drift's automatic table notifications. Publish these
      // updates as part of the transaction so open views see committed data.
      db.markTablesUpdated(db.allTables);
    });
    // The records keep the sync ids of the backup (one without them, or a
    // database file, gives new ones); routes and samples of an older backup
    // are packed as this version stores them.
    final ids = payload['syncRowIds'];
    if (ids is List) {
      await db.keepSyncRowIds([
        for (final r in ids) Map<String, Object?>.from(r as Map),
      ]);
    }
    await db.packActivitySeries();
    onProgress?.call(
      BackupRestoreProgress(
        tr.restoringSettings,
        0.93,
        completed: completed,
        total: total,
      ),
    );
    for (final e in settings.entries) {
      if (_include(e.key) && e.value is String) {
        await _storage.write(key: e.key, value: e.value as String);
      }
    }
    final prefs = await SharedPreferences.getInstance();
    for (final e in preferences.entries) {
      if (!(e.key == 'plan_default_view' ||
          e.key.startsWith('visible_') ||
          e.key.startsWith('heat_acclimation_') ||
          e.key.endsWith('_write_health_enabled'))) {
        continue;
      }
      final v = e.value;
      if (v is bool) {
        await prefs.setBool(e.key, v);
      } else if (v is double) {
        await prefs.setDouble(e.key, v);
      } else if (v is int) {
        await prefs.setInt(e.key, v);
      } else if (v is String) {
        await prefs.setString(e.key, v);
      }
    }
    // An older backup has no stable ids for its HRV readings yet.
    await db.ensureHrvIdentity();
    try {
      await afterRestore?.call();
    } catch (e) {
      log('[Backup] after-restore cleanup failed: $e');
    }
    log(
      '[Backup] restore complete: ${counts['activity_records']} activities, '
      '${counts['training_sessions']} planned sessions',
    );
    onProgress?.call(
      BackupRestoreProgress(
        tr.restoreComplete,
        1,
        completed: completed,
        total: total,
      ),
    );
    return BackupRestoreResult(Map.unmodifiable(counts));
  }
}
