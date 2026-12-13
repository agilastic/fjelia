import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/ownoop_directory_provider.dart';
import 'package:fjelia/services/ownoop_ble_transport.dart';
import 'package:fjelia/services/ownoop_history_store.dart';
import 'package:fjelia/services/ownoop_sync_service.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';

import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// An iPhone keychain: items stored with their accessibility; while
/// [locked], only those readable after the first unlock answer, the others
/// fail as iOS does (-25308).
class _Keychain extends FlutterSecureStoragePlatform {
  final items = <String, ({String value, String access})>{};
  bool locked = false;

  static const _afterUnlock = 'first_unlock_this_device';
  String _access(Map<String, String> o) => o['accessibility'] ?? 'unlocked';
  void _check(String access) {
    if (locked && access != _afterUnlock) {
      throw PlatformException(
        code: 'Unexpected security result code',
        message: 'Code: -25308',
      );
    }
  }

  @override
  Future<String?> read({
    required String key,
    required Map<String, String> options,
  }) async {
    final item = items[key];
    if (item == null) return null;
    _check(item.access);
    return item.value;
  }

  @override
  Future<void> write({
    required String key,
    required String value,
    required Map<String, String> options,
  }) async {
    _check(items[key]?.access ?? _access(options));
    _check(_access(options));
    items[key] = (value: value, access: _access(options));
  }

  @override
  Future<void> delete({
    required String key,
    required Map<String, String> options,
  }) async {
    if (items[key] case final item?) _check(item.access);
    items.remove(key);
  }

  @override
  Future<bool> containsKey({
    required String key,
    required Map<String, String> options,
  }) async => items.containsKey(key);

  @override
  Future<Map<String, String>> readAll({
    required Map<String, String> options,
  }) async => {for (final e in items.entries) e.key: e.value.value};

  @override
  Future<void> deleteAll({required Map<String, String> options}) async =>
      items.clear();
}

class _Transport implements OwnoopTransport {
  @override
  Stream<OwnoopNotification> get notifications => const Stream.empty();
  @override
  Future<void> connect(OwnoopDevice device) async {}
  @override
  Future<void> close() async {}
  @override
  Future<List<OwnoopDevice>> scan() async => [];
  @override
  Future<void> write(List<int> frame) async {}
}

class _Sink implements OwnoopHistorySink {
  @override
  Future<int> save(OwnoopDevice d, List<OwnoopPacket> p, DateTime n) async => 0;
}

class _Service extends OwnoopSyncService {
  _Service() : super(_Transport(), _Sink());
  final optical = <bool?>[];
  @override
  Future<void> sync(
    OwnoopDevice device, {
    bool enableDeepData = false,
    bool discard = false,
    int? r22,
    bool? optical,
    bool? opticalStream,
    bool readAfe = false,
    bool checkFirst = false,
  }) async => this.optical.add(optical);
}

/// The around-the-clock windows sync the strap with the display off: its
/// pairing must be readable then, and the keychain never stops a sync.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Keychain keychain;
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    SharedPreferences.setMockInitialValues({});
    keychain = _Keychain();
    FlutterSecureStoragePlatform.instance = keychain;
  });
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('a pairing from before moves once, unlocked, and is then readable '
      'locked', () async {
    keychain.items['whoop_pairing_v1'] = (
      value: '{"id":"s","name":"WHOOP 5.0","family":"whoop5"}',
      access: 'unlocked',
    );
    final unlocked = ProviderContainer();
    expect((await unlocked.read(ownoopPairedProvider.future))?.id, 's');
    unlocked.dispose();
    expect(
      keychain.items['whoop_pairing_v1']!.access,
      'first_unlock_this_device',
    );

    keychain.locked = true;
    final locked = ProviderContainer();
    addTearDown(locked.dispose);
    expect((await locked.read(ownoopPairedProvider.future))?.id, 's');
  });

  test('locked before the move: no crash, the pairing waits', () async {
    keychain.items['whoop_pairing_v1'] = (
      value: '{"id":"s","name":"WHOOP 5.0","family":"whoop5"}',
      access: 'unlocked',
    );
    keychain.locked = true;
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(await c.read(ownoopPairedProvider.future), isNull);
    expect(await c.read(ownoopLastSyncProvider.future), isNull);
    expect(keychain.items['whoop_pairing_v1']!.access, 'unlocked');
  });

  test('locked with a keychain item from before, the window still switches '
      'the optical data off', () async {
    keychain.items['whoop_last_sync_v1'] = (
      value: '2026-12-13T10:00:00.000',
      access: 'unlocked',
    );
    SharedPreferences.setMockInitialValues({
      'ownoop_optical_experiment': false,
      'ownoop_optical_started': true,
    });
    keychain.locked = true;
    final service = _Service();
    final archive = await Directory.systemTemp.createTemp('ownoop-locked-');
    final db = AppDatabase(NativeDatabase.memory());
    final c = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        ownoopDirectoryProvider.overrideWithValue(() async => archive),
        ownoopServiceProvider.overrideWith((ref) async => service),
      ],
    );
    addTearDown(() async {
      c.dispose();
      await service.dispose();
      await db.close();
      await archive.delete(recursive: true);
    });
    await c
        .read(ownoopActionsProvider)
        .sync(
          const OwnoopDevice(
            id: 's',
            name: 'Ownoop',
            family: DeviceFamily.ownoop5,
          ),
        );
    expect(service.optical, [false]);
  });
}
