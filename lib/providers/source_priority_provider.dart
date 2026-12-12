import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../config/build_features.dart';
import '../services/source_priority_service.dart';
// Unrestricted so the AppDatabase extension (reapplyHrvNightPriority) is in
// scope, not only the class.
import '../db/database.dart';
import '../services/ownoop_history_store.dart' show importOwnoopNights;
import 'ownoop_directory_provider.dart';
import 'database_provider.dart' show databaseProvider;
import 'day_data_provider.dart' show syncStatusListenerProvider;
export '../services/source_priority_service.dart';

const _storage = FlutterSecureStorage();
const _key = 'source_priority_v3';

// Without Apple Health (Android) its entry is not offered for ordering.
Map<String, List<String>> _deepCopy(Map<String, List<String>> m) => {
  for (final e in m.entries)
    e.key: [
      for (final s in e.value)
        if (systemHealthAvailable || s != 'health_connect') s,
    ],
};

class SourcePriorityNotifier extends AsyncNotifier<Map<String, List<String>>> {
  @override
  Future<Map<String, List<String>>> build() async {
    final raw = await _storage.read(key: _key);
    if (raw == null) return _deepCopy(defaultSourcePriorities);
    final saved = jsonDecode(raw) as Map<String, dynamic>;
    final result = <String, List<String>>{};
    for (final group in defaultSourcePriorities.keys) {
      final defaults = defaultSourcePriorities[group]!;
      final list = (saved[group] as List?)?.cast<String>() ?? defaults;
      // Keep only known sources, append new defaults the user hasn't seen.
      final merged = [
        ...list.where(defaults.contains),
        ...defaults.where((s) => !list.contains(s)),
      ];
      result[group] = merged;
    }
    return _deepCopy(result);
  }

  Future<void> reorder(SourceGroup group, int oldIndex, int newIndex) async {
    final current = _deepCopy(state.requireValue);
    final list = current[group.name]!;
    final item = list.removeAt(oldIndex);
    list.insert(newIndex > oldIndex ? newIndex - 1 : newIndex, item);
    await _storage.write(key: _key, value: jsonEncode(current));
    state = AsyncData(current);
    await _applyChange(group);
  }

  /// Moves the [from]th of the [shown] sources of [group] to place [to]
  /// among them; the sources not shown keep their places.
  Future<void> reorderShown(
    SourceGroup group,
    List<String> shown,
    int from,
    int to,
  ) async {
    final current = _deepCopy(state.requireValue);
    current[group.name] = moveAmongShown(current[group.name]!, shown, from, to);
    await _storage.write(key: _key, value: jsonEncode(current));
    state = AsyncData(current);
    await _applyChange(group);
  }

  Future<void> reset() async {
    await _storage.delete(key: _key);
    state = AsyncData(_deepCopy(defaultSourcePriorities));
    await _applyChange(null);
  }

  /// A priority change decides which device wins a metric. The stored summary
  /// keeps the previous winner, so re-pick it: HRV and resting heart rate from
  /// the per-source nights right away (no device re-sync needed), then redraw
  /// every view that reads merged data (Health Monitor, charts).
  Future<void> _applyChange(SourceGroup? group) async {
    if (group == null || group == SourceGroup.sleep) {
      try {
        final db = ref.read(databaseProvider);
        await db.reapplyHrvNightPriority();
      } catch (_) {
        // A busy or locked database must not block saving the new order.
      }
      unawaited(_reimportOwnoop());
    }
    ref.read(syncStatusListenerProvider.notifier).state++;
  }

  /// Reads the strap's archive again in the background and redraws once done;
  /// saving the new order never waits for it.
  Future<void> _reimportOwnoop() async {
    try {
      final db = ref.read(databaseProvider);
      await importOwnoopNights(db, await ref.read(ownoopDirectoryProvider)());
      ref.read(syncStatusListenerProvider.notifier).state++;
    } catch (_) {
      // No archive, or a disposed provider: nothing to re-pick.
    }
  }
}

final sourcePriorityProvider =
    AsyncNotifierProvider<SourcePriorityNotifier, Map<String, List<String>>>(
      SourcePriorityNotifier.new,
    );

/// The providers with data in this app, by canonical key: the data priority
/// page lists only these.
final providersWithDataProvider = FutureProvider<Set<String>>((ref) {
  ref.watch(syncStatusListenerProvider);
  return ref.watch(databaseProvider).providersWithData();
});
