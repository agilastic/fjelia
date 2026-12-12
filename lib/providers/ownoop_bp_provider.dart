import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/ownoop_bp_service.dart';
import 'database_provider.dart';
import '../services/ownoop_history_store.dart';
import 'ownoop_provider.dart';

/// Recompute after a completed sync, not after every incoming BLE chunk.
/// Keep experimental estimates separate from measured BP and source priority.
final ownoopBpProvider = FutureProvider<List<OfflineBpEstimate>>((ref) async {
  final synced = ref.watch(ownoopLastSyncProvider).valueOrNull;
  if (synced == null) return const [];
  final device = await ref.read(ownoopPairedProvider.future);
  if (device == null) return const [];
  try {
    final values = await loadOwnoopBp(
      await ownoopHistoryDirectory(),
      sha256.convert(utf8.encode(device.id)).toString(),
    );
    log('[OwnoopBP] ${values.length} research estimates from frozen model');
    return await drawableOwnoopBp(ref.read(databaseProvider), values);
  } catch (e) {
    log('[OwnoopBP] unavailable: ${e.runtimeType}');
    return const [];
  }
});
