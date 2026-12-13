import 'dart:developer' show log;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/activity_export_service.dart';
import '../services/backup_service.dart';
import '../services/data_wipe_service.dart';
import '../services/ownoop_history_store.dart' show ownoopHistoryDirectory;
import 'ownoop_provider.dart';
import 'day_data_provider.dart'
    show syncStatusListenerProvider, fullSyncListenerProvider;
import 'offline_bp_provider.dart'
    show offlineBpProvider, archiveCuffReadingsProvider;
import 'ownoop_bp_provider.dart' show ownoopBpStatusProvider;
import 'hilo_archive_provider.dart';
import 'connection_actions_provider.dart';
import 'database_provider.dart';
import 'nearby_sync_provider.dart' show nearbySyncProvider;
import 'hrv_reminder_provider.dart';
import 'nutrition_provider.dart';
import 'strength_provider.dart';
import 'ecg_provider.dart';
import 'indoor_recording_provider.dart';
import '../l10n/l10n_ext.dart';

final activityExportProvider = Provider<ActivityExportService>(
  (ref) => ActivityExportService(ref.watch(databaseProvider)),
);
final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(
    ref.watch(databaseProvider),
    ownoopHistoryDirectory: ownoopHistoryDirectory,
    hiloArchiveExport: () => ref.read(hiloArchiveProvider).exportJson(),
    hiloArchiveImport: (a) => ref.read(hiloArchiveProvider).importJson(a),
    // Everything shown or worked out from the data reloads: the days, the
    // blood pressure (stored readings, the Hilo and Ownoop estimates).
    onRestored: () async {
      ref.invalidate(ownoopBpStatusProvider);
      ref.invalidate(offlineBpProvider);
      ref.invalidate(archiveCuffReadingsProvider);
      ref.invalidate(ownoopLastSyncProvider);
      ref.read(syncStatusListenerProvider.notifier).update((v) => v + 1);
      ref.read(fullSyncListenerProvider.notifier).update((v) => v + 1);
    },
    beforeRestore: () async {
      if (ref.read(deviceRecordingOwnerProvider) != null) {
        throw StateError(tr.recordingBeforeRestore);
      }
      await ref.read(ownoopActionsProvider).cancel();
    },
    // The data was replaced: remove what the old data left on the phone,
    // then work out the new associations without any reminder.
    afterRestore: () async {
      await ref.read(ecgStorageProvider).recoverInterrupted();
      ref.invalidate(ecgChunksProvider);
      ref.invalidate(recordingActivitiesProvider);
      ref.invalidate(ecgRecorderProvider);
      ref.invalidate(indoorRecorderProvider);
      final coordinator = ref.read(hrvReminderCoordinatorProvider);
      await coordinator.runCleanups();
      await coordinator.reconcile(historical: true);
      ref.invalidate(nutritionPreferencesProvider);
      ref.invalidate(nutritionLogProvider);
      ref.invalidate(nutritionPlanProvider);
      ref.invalidate(nutritionSavedPlanProvider);
      ref.invalidate(nutritionLinkedPlanProvider);
      invalidateStrength(ref.invalidate);
      await ref.read(nutritionReminderProvider).reconcile();
    },
  ),
);

/// Settings → System → Delete all data: signs out of every service, so
/// their push registrations are removed on the servers too (one that cannot
/// be reached does not stop it), then deletes everything on this phone.
final dataWipeProvider = Provider<Future<void> Function()>(
  (ref) => () async {
    await ref.read(ownoopActionsProvider).cancel();
    final actions = ref.read(connectionActionsProvider);
    for (final type in ConnectionType.values) {
      if (type == ConnectionType.health) continue;
      try {
        await actions.disconnect(type).timeout(const Duration(seconds: 10));
      } catch (e) {
        log('[Wipe] ${type.name} not signed out: $e');
      }
    }
    await ref.read(nearbySyncProvider.notifier).unpairAll();
    // Close the separate research DB before the wipe removes its files.
    if (ref.exists(hiloArchiveProvider)) {
      await ref.read(hiloArchiveProvider).close();
      ref.invalidate(hiloArchiveProvider);
    }
    await DataWipeService(ref.read(databaseProvider)).wipe();
  },
);
