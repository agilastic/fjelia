import 'dart:developer' show log;

import 'package:drift/drift.dart' show Variable;
import 'package:fjelia_data/sync.dart';

import '../db/database.dart';
import 'training_plan_service.dart';
import 'workout_providers/workout_providers.dart';

/// Sessions a computer changed reach the phone by sync, past the planner
/// that would update the watch calendars. This does it afterwards: a
/// skipped or deleted session comes off, a moved or edited one goes up
/// again, and new sessions of the active plan go out as after any other
/// change.
class SyncedPlanFollowUp {
  SyncedPlanFollowUp(this._db, this._plans, this._providers);

  final AppDatabase _db;
  final TrainingPlanService _plans;
  final WorkoutProviders _providers;

  /// The transport commits each page independently. Keep the original local
  /// log position across failures and process restarts, including a retry
  /// which receives zero rows. The caller serializes exchanges per peer.
  Future<T> nearby<T>(
    String device,
    Future<T> Function() exchange, {
    required void Function() onChanged,
  }) async {
    // Like the sync log, this is local to this database and excluded from
    // backups. A new log epoch starts with a new checkpoint.
    await _db.customStatement(
      'CREATE TABLE IF NOT EXISTS sync_plan_followups ('
      'device TEXT PRIMARY KEY, epoch TEXT NOT NULL, after_seq INTEGER NOT NULL)',
    );
    final epoch = await _db.syncLogEpoch();
    await _db.customStatement(
      'INSERT INTO sync_plan_followups (device, epoch, after_seq) VALUES (?, ?, ?) '
      'ON CONFLICT(device) DO UPDATE SET epoch = excluded.epoch, '
      'after_seq = excluded.after_seq WHERE epoch != excluded.epoch',
      [device, epoch, await _db.syncHeadSeq()],
    );
    final before =
        (await _db
                .customSelect(
                  'SELECT after_seq FROM sync_plan_followups WHERE device = ?',
                  variables: [Variable(device)],
                )
                .getSingle())
            .read<int>('after_seq');
    try {
      return await exchange();
    } finally {
      // Even if only the final response failed, the earlier pages are
      // already on the phone. Follow them without waiting for reconnection.
      try {
        // A computer can forward rows from another device. Refresh those
        // screens too. Only its own edits drive the export lookup in run().
        final changed = await _db
            .customSelect(
              'SELECT 1 FROM sync_changes WHERE seq > ? AND origin_device IS NOT NULL LIMIT 1',
              variables: [Variable(before)],
            )
            .getSingleOrNull();
        if (changed != null) {
          onChanged();
          await run(device, afterSeq: before);
        }
        await _db.customStatement(
          'DELETE FROM sync_plan_followups WHERE device = ? AND epoch = ?',
          [device, epoch],
        );
      } catch (e) {
        // Keep the checkpoint. Preserve the transport's result or error.
        log('[NearbySync] plan follow-up pending: $e');
      }
    }
  }

  /// Follows up on the sessions [fromDevice] changed after log position
  /// [afterSeq]. Best effort: a platform out of reach is tried again with
  /// the next change.
  Future<void> run(String fromDevice, {required int afterSeq}) async {
    final keys = await _db.syncKeysFrom(
      'training_sessions',
      fromDevice,
      afterSeq: afterSeq,
    );
    if (keys.isEmpty) return;
    // Sessions deleted on the computer were queued for removal from the
    // platforms as the sync deleted them; take them off now.
    try {
      await _providers.retryCleanup();
    } catch (e) {
      log('[NearbySync] cleanup failed: $e');
    }
    for (final key in keys) {
      final s = await (_db.select(
        _db.trainingSessions,
      )..where((t) => t.id.equals('${key.first}'))).getSingleOrNull();
      // Deleted on the computer: what was sent for it stays until the
      // platform's own cleanup, as the ids went with the row.
      if (s == null) continue;
      if (s.status == 'skipped') {
        await _providers.releaseEverywhere(s);
        continue;
      }
      if (!['planned', 'adapted'].contains(s.status)) continue;
      for (final p in await _providers.deliveredTo(s)) {
        try {
          // Puts it on its new day, or sends the new content.
          await _plans.deliver(s.id, p);
        } catch (e) {
          log('[NearbySync] ${p.label} update failed for ${s.id}: $e');
        }
      }
    }
    try {
      await _plans.deliverPlan('self');
    } catch (e) {
      log('[NearbySync] new sessions not sent: $e');
    }
  }
}
