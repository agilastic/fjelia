import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_core/services/ownoop_window_check.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/ownoop_ble_transport.dart';
import 'ownoop_bp_provider.dart' show ownoopBpFitProvider, ownoopBpProvider;
import '../services/ownoop_bp_service.dart'
    show ownoopBpDays, ownoopPulseWindowsThrough, updateOwnoopPulseWindows;
import '../services/ownoop_history_store.dart';
import '../services/ownoop_sync_service.dart';
import 'database_provider.dart';
import 'ownoop_directory_provider.dart';
import 'day_data_provider.dart';
import 'health_connect_provider.dart' show BoolToggleNotifier;

export '../services/ownoop_sync_service.dart'
    show OwnoopPhase, OwnoopSyncState, OwnoopDevice, DeviceFamily;

/// Readable while the phone is locked (after its first unlock): the
/// around-the-clock windows sync the strap with the display off.
const _storage = FlutterSecureStorage(
  iOptions: IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
    synchronizable: false,
  ),
  mOptions: MacOsOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
    synchronizable: false,
  ),
);

/// Where the pairing was before: readable only while unlocked.
const _lockedStorage = FlutterSecureStorage();
const _pairingKey = 'whoop_pairing_v1';
const _lastSyncKey = 'whoop_last_sync_v1';
const _keychainMovedKey = 'ownoop_keychain_after_first_unlock';

/// Once, while the phone is unlocked: the pairing and last sync move to
/// [_storage]. Locked, it fails and is tried again next time.
Future<void> _moveKeychain() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_keychainMovedKey) ?? false) return;
    for (final key in [_pairingKey, _lastSyncKey]) {
      final value = await _lockedStorage.read(key: key);
      if (value == null) continue;
      await _lockedStorage.delete(key: key);
      await _storage.write(key: key, value: value);
    }
    await prefs.setBool(_keychainMovedKey, true);
  } catch (e) {
    log('[Ownoop] keychain move later: ${e.runtimeType}');
  }
}

/// A keychain write that must never stop a sync.
Future<void> _remember(String key, String value) async {
  try {
    await _storage.write(key: key, value: value);
  } catch (e) {
    log('[Ownoop] could not remember $key: ${e.runtimeType}');
  }
}

final ownoopTransportProvider = Provider<OwnoopTransport>((ref) {
  final transport = OwnoopBleTransport();
  ref.onDispose(() => unawaited(transport.dispose()));
  return transport;
});

final ownoopHistoryStoreProvider = FutureProvider<OwnoopHistorySink>((
  ref,
) async {
  final db = ref.watch(databaseProvider);
  return OwnoopHistoryStore(db, await ref.read(ownoopDirectoryProvider)());
});

/// Tells the views about the strap's newly stored data at most every
/// [OwnoopStoredRefresh.every] during a sync, and once at its end
/// ([OwnoopStoredRefresh.flush]): after every chunk (about every 5 s) each
/// view watching the syncs reloaded, the heart rate graph the day's 66,000
/// per-second values on the UI's isolate, and the app lagged through the
/// sync (16 Dec 2026).
class OwnoopStoredRefresh {
  OwnoopStoredRefresh(this._bump, {this.every = defaultEvery});
  final void Function() _bump;
  final Duration every;
  Timer? _pending;

  static const defaultEvery = Duration(seconds: 20);

  void stored() => _pending ??= Timer(every, flush);

  /// The views told now when anything is pending.
  void flush() {
    final pending = _pending;
    if (pending == null) return;
    pending.cancel();
    _pending = null;
    _bump();
  }

  void dispose() => _pending?.cancel();
}

final ownoopStoredRefreshProvider = Provider<OwnoopStoredRefresh>((ref) {
  final refresh = OwnoopStoredRefresh(
    () => ref.read(syncStatusListenerProvider.notifier).state++,
  );
  ref.onDispose(refresh.dispose);
  return refresh;
});

final ownoopServiceProvider = FutureProvider<OwnoopSyncService>((ref) async {
  var alive = true;
  OwnoopSyncService? created;
  ref.onDispose(() {
    alive = false;
    if (created case final service?) unawaited(service.dispose());
  });
  final transport = ref.watch(ownoopTransportProvider);
  final sink = await ref.watch(ownoopHistoryStoreProvider.future);
  if (!alive) throw StateError('Ownoop provider disposed');
  final service = OwnoopSyncService(
    transport,
    sink,
    onConnected: (device) async {
      await _remember(
        _pairingKey,
        jsonEncode({
          'id': device.id,
          'name': device.name,
          'family': device.family.storageName,
        }),
      );
      if (alive) ref.invalidate(ownoopPairedProvider);
    },
    onStored: () {
      if (alive) ref.read(ownoopStoredRefreshProvider).stored();
    },
  );
  created = service;
  return service;
});

final ownoopStateProvider = StreamProvider<OwnoopSyncState>((ref) async* {
  final service = await ref.watch(ownoopServiceProvider.future);
  yield service.state;
  yield* service.states;
});

final ownoopPairedProvider = FutureProvider<OwnoopDevice?>((ref) async {
  await _moveKeychain();
  final String? raw;
  try {
    raw = await _storage.read(key: _pairingKey);
  } catch (e) {
    log('[Ownoop] pairing not readable: ${e.runtimeType}');
    return null;
  }
  if (raw == null) return null;
  try {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final family = DeviceFamily.fromStorageName(json['family'] as String);
    return OwnoopDevice(
      id: json['id'] as String,
      name: json['name'] as String,
      family: family,
    );
  } on Object {
    return null;
  }
});

final ownoopLastSyncProvider = FutureProvider<DateTime?>((ref) async {
  try {
    return DateTime.tryParse(await _storage.read(key: _lastSyncKey) ?? '');
  } catch (_) {
    return null;
  }
});

final ownoopActionsProvider = Provider<OwnoopActions>(OwnoopActions.new);

/// Developer experiment: the strap's raw-data switches at '1' instead of
/// the official app's '2'. Written once at the next sync; off writes '2'
/// back.
const ownoopR22ExperimentKey = 'ownoop_r22_experiment';
const _r22WrittenKey = 'ownoop_r22_written';
final ownoopR22ExperimentProvider =
    StateNotifierProvider<BoolToggleNotifier, bool>(
      (ref) => BoolToggleNotifier(ownoopR22ExperimentKey, false),
    );

/// Developer experiment: ENABLE_OPTICAL_DATA (command 107). On, the next
/// sync sends it to start the strap's PPG collection and keeps sending it so
/// the strap stays collecting; off, the next sync sends the stop once. Only
/// the two documented payload bytes [rev 1, on/off] go out.
const ownoopOpticalExperimentKey = 'ownoop_optical_experiment';
const _opticalStartedKey = 'ownoop_optical_started';
final ownoopOpticalExperimentProvider =
    StateNotifierProvider<BoolToggleNotifier, bool>(
      (ref) => BoolToggleNotifier(ownoopOpticalExperimentKey, false),
    );

/// Developer experiment: SEND_OPTICAL_DATA_STREAM (command 108), the live
/// optical path. Same once-on/once-off handling as 107.
const ownoopOpticalStreamKey = 'ownoop_optical_stream';
const _opticalStreamStartedKey = 'ownoop_optical_stream_started';
final ownoopOpticalStreamProvider =
    StateNotifierProvider<BoolToggleNotifier, bool>(
      (ref) => BoolToggleNotifier(ownoopOpticalStreamKey, false),
    );

/// Developer experiment, read-only: read the strap's AFE config (command 62,
/// channels 1-6) once at the next sync, then switch off by itself. Never
/// writes a setting.
const ownoopDeepDataKey = 'ownoop_deep_data';

/// Developer switch: the next sync writes the official app's persistent
/// sensor flags to the strap once, then the switch turns itself off.
final ownoopDeepDataProvider = StateNotifierProvider<BoolToggleNotifier, bool>(
  (ref) => BoolToggleNotifier(ownoopDeepDataKey, false),
);
const ownoopReadAfeKey = 'ownoop_read_afe';
final ownoopReadAfeProvider = StateNotifierProvider<BoolToggleNotifier, bool>(
  (ref) => BoolToggleNotifier(ownoopReadAfeKey, false),
);

class OwnoopActions {
  OwnoopActions(this.ref);
  final Ref ref;
  int _generation = 0;
  Future<List<OwnoopDevice>> scan() async {
    final generation = _generation;
    final service = await ref.read(ownoopServiceProvider.future);
    if (generation != _generation) return [];
    final devices = await service.scan();
    return generation == _generation ? devices : [];
  }

  Future<void> sync(OwnoopDevice device) => _syncWith(device);

  /// After a sync that was to switch the optical data on failed: whether
  /// the strap got the command is not known, so the next sync switches it
  /// off once rather than leaving it collecting.
  Future<void> opticalMayBeOn() async {
    await ref.read(ownoopOpticalExperimentProvider.notifier).set(false);
    await (await SharedPreferences.getInstance()).setBool(
      _opticalStartedKey,
      true,
    );
  }

  /// The sync that opens an around-the-clock window: the history first,
  /// then the optical data on only if the strap's latest records say it is
  /// worn and still ([ownoopWindowCheck]). What the check said; null when
  /// none was made (an Ownoop 4, or the optical data not wanted).
  Future<OwnoopWindowCheck?> windowSync(OwnoopDevice device) async {
    final service = await ref.read(ownoopServiceProvider.future);
    await _syncWith(device, checkFirst: true);
    return service.windowCheck;
  }

  Future<void> _syncWith(OwnoopDevice device, {bool checkFirst = false}) async {
    final generation = _generation;
    final service = await ref.read(ownoopServiceProvider.future);
    if (generation != _generation) return;
    final prefs = await SharedPreferences.getInstance();
    final written = prefs.getString(_r22WrittenKey);
    final wanted = prefs.getBool(ownoopR22ExperimentKey) ?? false
        ? '1'
        : written == '1'
        ? '2'
        : null;
    // Optical: on → start and keep collecting; off → stop once, then nothing.
    final opticalOn = prefs.getBool(ownoopOpticalExperimentKey) ?? false;
    final started = prefs.getBool(_opticalStartedKey) ?? false;
    final optical = opticalOn
        ? true
        : started
        ? false
        : null;
    final streamOn = prefs.getBool(ownoopOpticalStreamKey) ?? false;
    final streamStarted = prefs.getBool(_opticalStreamStartedKey) ?? false;
    final opticalStream = streamOn
        ? true
        : streamStarted
        ? false
        : null;
    final readAfe = prefs.getBool(ownoopReadAfeKey) ?? false;
    final enableDeepData = prefs.getBool(ownoopDeepDataKey) ?? false;
    // A sync that carries a command must not join one already running
    // without it (e.g. optical data on for a blood-pressure window started
    // during the app's own sync): wait for that one, then send.
    final carries =
        optical != null ||
        opticalStream != null ||
        readAfe ||
        enableDeepData ||
        (wanted != null && wanted != written);
    if (carries && service.running != null && !service.live) {
      try {
        await service.running;
      } catch (_) {
        // The other sync's failure is its own; this one goes on.
      }
      if (generation != _generation) return;
    }
    await service.sync(
      device,
      enableDeepData: enableDeepData,
      readAfe: readAfe,
      // The additional data write '2' to these switches as well; the
      // experiment's '1' then goes again, after them.
      r22: wanted == null || (wanted == written && !enableDeepData)
          ? null
          : wanted.codeUnitAt(0),
      optical: optical,
      opticalStream: opticalStream,
      checkFirst: checkFirst,
    );
    if (generation != _generation) return;
    if (wanted != null) await prefs.setString(_r22WrittenKey, wanted);
    if (optical != null) {
      // Left off by the check: the strap was never switched on.
      final leftOff =
          checkFirst &&
          service.windowCheck != null &&
          service.windowCheck != OwnoopWindowCheck.go;
      await prefs.setBool(_opticalStartedKey, opticalOn && !leftOff);
    }
    if (opticalStream != null) {
      await prefs.setBool(_opticalStreamStartedKey, streamOn);
    }
    // A single read: clear the request so it does not repeat.
    if (readAfe) {
      await prefs.setBool(ownoopReadAfeKey, false);
      ref.invalidate(ownoopReadAfeProvider);
    }
    if (enableDeepData) {
      await prefs.setBool(ownoopDeepDataKey, false);
      ref.invalidate(ownoopDeepDataProvider);
    }
    await _remember(_lastSyncKey, DateTime.now().toIso8601String());
    ref.invalidate(ownoopLastSyncProvider);
    // The morning's sync ends the night.
    final nights = await importOwnoopNights(
      ref.read(databaseProvider),
      await ref.read(ownoopDirectoryProvider)(),
    );
    // The new raw files' pulse windows into the table, then the raw history
    // goes once its nights, steps and windows are in the tables.
    try {
      final db = ref.read(databaseProvider);
      final directory = await ref.read(ownoopDirectoryProvider)();
      final windows = await updateOwnoopPulseWindows(
        db,
        directory,
        sha256.convert(utf8.encode(device.id)).toString(),
        now: DateTime.now(),
        days: ownoopBpDays,
      );
      unawaited(estimateOwnoopBpAfterSync(ref, newWindows: windows));
      await pruneOwnoopRaw(
        db,
        directory,
        pulseWindowsThrough: await ownoopPulseWindowsThrough(db),
      );
    } catch (e) {
      log('[Ownoop] raw history not pruned: ${e.runtimeType}');
    }
    // What the chunks stored reaches the views now, the nights with it.
    final refresh = ref.read(ownoopStoredRefreshProvider);
    if (nights > 0) refresh.stored();
    refresh.flush();
  }

  /// Lets the strap forget everything it holds without keeping any of it,
  /// e.g. a second-hand strap's earlier owner. Pairs it when it is new.
  Future<void> clearStrap(OwnoopDevice device) async {
    final generation = _generation;
    final service = await ref.read(ownoopServiceProvider.future);
    if (generation != _generation) return;
    await service.sync(device, discard: true);
  }

  /// Removes the strap's heart rate and raw history on this phone from
  /// before [cutoff], e.g. a second-hand strap's earlier owner's. Returns
  /// the heart-rate values removed.
  Future<int> deleteBefore(DateTime cutoff) async {
    await cancel();
    final removed = await deleteOwnoopDataBefore(
      ref.read(databaseProvider),
      await ref.read(ownoopDirectoryProvider)(),
      cutoff,
    );
    if (removed > 0) ref.read(syncStatusListenerProvider.notifier).state++;
    return removed;
  }

  /// Runs locally, including when the cloud sync has no internet connection.
  Future<void> syncSaved() async {
    final generation = _generation;
    final device = await ref.read(ownoopPairedProvider.future);
    if (device != null && generation == _generation) await sync(device);
  }

  Future<void> cancel() async {
    _generation++;
    if (!ref.exists(ownoopServiceProvider)) return;
    final service = ref.read(ownoopServiceProvider).valueOrNull;
    await service?.cancel();
  }

  Future<void> forget() async {
    await cancel();
    for (final storage in [_storage, _lockedStorage]) {
      await storage.delete(key: _pairingKey);
      await storage.delete(key: _lastSyncKey);
    }
    ref.invalidate(ownoopPairedProvider);
    ref.invalidate(ownoopLastSyncProvider);
  }
}

/// After a strap sync that brought [newWindows] pulse windows: its blood
/// pressure fitted again and the new estimates stored, so the Status card
/// shows them without the blood pressure page opened. Without new windows
/// there is nothing new to fit.
Future<void> estimateOwnoopBpAfterSync(
  Ref ref, {
  required int newWindows,
}) async {
  if (newWindows <= 0) return;
  try {
    // The fit again with the new windows; the estimates follow it.
    await ref.refresh(ownoopBpFitProvider.future);
    await ref.read(ownoopBpProvider.future);
  } catch (e) {
    log('[OwnoopBP] estimates after sync: ${e.runtimeType}');
  }
}
