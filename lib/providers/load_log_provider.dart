import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../services/load_log.dart';
import '../services/sync_network.dart';
import 'activity_background_provider.dart';
import 'ecg_provider.dart';
import 'indoor_recording_provider.dart';
import 'sync_provider.dart';

/// The app's record of its own load; null where it cannot be measured.
final loadLogProvider = Provider<LoadLog?>((ref) {
  if (!Platform.isIOS) return null;
  final loadLog = LoadLog(
    file: () async =>
        File('${(await getApplicationSupportDirectory()).path}/load_log.csv'),
    context: () {
      final recorder = ref.read(indoorRecorderProvider);
      return [
        WidgetsBinding.instance.lifecycleState?.name ?? 'unknown',
        if (recorder.active)
          'rec:${recorder.capture?.activityType}/${recorder.phase.name}',
        if (ref.read(ecgRecorderProvider).active) 'ecg',
        ...SyncNetwork.takeLog(),
        if (ref.read(historicSyncProvider).running) 'history',
        if (ref.read(activityBackgroundProvider).activeOwners case final owners
            when owners.isNotEmpty)
          'bg:${owners.join('+')}',
      ].join(' ');
    },
  )..start();
  ref.onDispose(loadLog.stop);
  return loadLog;
});
