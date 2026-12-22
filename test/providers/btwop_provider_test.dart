import 'package:shared_preferences/shared_preferences.dart';
import 'package:fjelia/providers/btwop_directory_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/db/database.dart';
import 'package:drift/native.dart';
import 'dart:io';
import 'dart:async';
import 'dart:convert';

import 'package:fjelia/providers/btwop_provider.dart';
import 'package:fjelia/providers/btwop_pulse_schedule_provider.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart'
    show hiloPodReadyProvider;
import 'package:fjelia/services/btwop_ble_transport.dart';
import 'package:fjelia/services/btwop_history_store.dart';
import 'package:fjelia/services/btwop_sync_service.dart';
import 'package:fjelia_core/services/btwop_protocol.dart';
import 'package:fjelia_core/services/btwop_window_check.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

const device = BtwopDevice(
  id: 'test',
  name: 'WHOOP',
  family: DeviceFamily.btwop5,
);

class _Transport implements BtwopTransport {
  @override
  Stream<BtwopNotification> get notifications => const Stream.empty();
  @override
  Future<void> connect(BtwopDevice device) async {}
  @override
  Future<void> close() async {}
  @override
  Future<List<BtwopDevice>> scan() async => [];
  @override
  Future<void> write(List<int> frame) async {}
}

class _Sink implements BtwopHistorySink {
  @override
  Future<int> save(
    BtwopDevice device,
    List<BtwopPacket> packets,
    DateTime now,
  ) async => 0;
}

class _Service extends BtwopSyncService {
  _Service() : super(_Transport(), _Sink());
  int syncs = 0;
  final deepData = <bool>[];
  final optical = <bool?>[];
  final checks = <bool>[];

  /// A window's sync fails (the strap out of reach).
  bool failWindow = false;

  /// What the strap's check says at a window's sync.
  BtwopWindowCheck check = BtwopWindowCheck.go;
  BtwopWindowCheck? _said;
  @override
  BtwopWindowCheck? get windowCheck => _said;

  /// A sync already running (the app's own), until completed.
  Completer<void>? busy;
  @override
  Future<void>? get running =>
      busy == null || busy!.isCompleted ? null : busy!.future;
  @override
  Future<void> sync(
    BtwopDevice device, {
    bool enableDeepData = false,
    bool discard = false,
    int? r22,
    bool? optical,
    bool? opticalStream,
    bool readAfe = false,
    bool checkFirst = false,
  }) async {
    // Joining the running sync would drop this call's commands.
    if (running != null) return running!;
    if (failWindow && checkFirst) throw StateError('connect timed out');
    syncs++;
    deepData.add(enableDeepData);
    this.optical.add(optical);
    checks.add(checkFirst);
    _said = checkFirst && optical == true ? check : null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test(
    'existing pairing and last sync remain readable after renaming',
    () async {
      FlutterSecureStorage.setMockInitialValues({
        'whoop_pairing_v1': jsonEncode({
          'id': 'existing-device',
          'name': 'WHOOP 5.0',
          'family': 'whoop5',
        }),
        'whoop_last_sync_v1': '2026-12-01T10:00:00.000Z',
      });
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final paired = await container.read(btwopPairedProvider.future);
      expect(paired?.id, 'existing-device');
      expect(paired?.family, DeviceFamily.btwop5);
      expect(paired?.displayName, 'WHOOP 5.0');
      expect(paired?.family.storageName, 'whoop5');
      expect(
        await container.read(btwopLastSyncProvider.future),
        DateTime.utc(2026, 12, 1, 10),
      );
      await container.read(btwopActionsProvider).forget();
      expect(await container.read(btwopPairedProvider.future), isNull);
      expect(await container.read(btwopLastSyncProvider.future), isNull);
      expect(container.exists(btwopTransportProvider), isFalse);
    },
  );

  test(
    'an unpaired phone does not initialize Bluetooth during normal sync or cancel',
    () async {
      final container = ProviderContainer(
        overrides: [btwopPairedProvider.overrideWith((ref) async => null)],
      );
      addTearDown(container.dispose);
      final actions = container.read(btwopActionsProvider);
      await actions.syncSaved();
      await actions.cancel();
      expect(container.exists(btwopServiceProvider), isFalse);
      expect(container.exists(btwopTransportProvider), isFalse);
    },
  );

  test(
    'forget cancels a sync awaiting service initialization before it can connect',
    () async {
      final pending = Completer<BtwopSyncService>();
      final initializing = Completer<void>();
      final service = _Service();
      final container = ProviderContainer(
        overrides: [
          btwopPairedProvider.overrideWith((ref) async => device),
          btwopServiceProvider.overrideWith((ref) {
            initializing.complete();
            return pending.future;
          }),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await service.dispose();
      });
      final actions = container.read(btwopActionsProvider);
      final running = actions.syncSaved();
      await initializing.future;
      await actions.forget();
      pending.complete(service);
      await running;
      expect(service.syncs, 0);
      expect(
        await const FlutterSecureStorage().read(key: 'whoop_last_sync_v1'),
        isNull,
      );
    },
  );

  test(
    'the developer switch writes the sensor flags once, then turns off',
    () async {
      SharedPreferences.setMockInitialValues({'ownoop_deep_data': true});
      final service = _Service();
      final archive = await Directory.systemTemp.createTemp('ownoop-deep-');
      final db = AppDatabase(NativeDatabase.memory());
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          btwopDirectoryProvider.overrideWithValue(() async => archive),
          btwopServiceProvider.overrideWith((ref) async => service),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await service.dispose();
        await db.close();
        await archive.delete(recursive: true);
      });
      final actions = container.read(btwopActionsProvider);
      container.read(btwopDeepDataProvider);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(container.read(btwopDeepDataProvider), isTrue);
      await actions.sync(device);
      await actions.sync(device);
      expect(service.deepData, [true, false]);
      expect(container.read(btwopDeepDataProvider), isFalse);
      expect(
        (await SharedPreferences.getInstance()).getBool('ownoop_deep_data'),
        isFalse,
      );
    },
  );

  test('optical data on is sent even when the app is syncing already: '
      'after that sync, not joined to it', () async {
    SharedPreferences.setMockInitialValues({'ownoop_optical_experiment': true});
    final service = _Service()..busy = Completer<void>();
    final archive = await Directory.systemTemp.createTemp('ownoop-opt-');
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        btwopDirectoryProvider.overrideWithValue(() async => archive),
        btwopServiceProvider.overrideWith((ref) async => service),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await service.dispose();
      await db.close();
      await archive.delete(recursive: true);
    });
    final window = container.read(btwopActionsProvider).sync(device);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(service.syncs, 0, reason: 'waits for the running sync');
    service.busy!.complete();
    await window;
    expect(service.optical, [true]);
  });

  test('a window the check leaves out switches nothing on, and the app\'s '
      'next syncs do not either', () async {
    SharedPreferences.setMockInitialValues({'ownoop_optical_experiment': true});
    final service = _Service()..check = BtwopWindowCheck.moving;
    final archive = await Directory.systemTemp.createTemp('ownoop-check-');
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        btwopDirectoryProvider.overrideWithValue(() async => archive),
        btwopServiceProvider.overrideWith((ref) async => service),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await service.dispose();
      await db.close();
      await archive.delete(recursive: true);
    });
    final actions = container.read(btwopActionsProvider);
    expect(await actions.windowSync(device), BtwopWindowCheck.moving);
    expect(service.checks, [true]);
    final prefs = await SharedPreferences.getInstance();
    // Never switched on: nothing to switch off.
    expect(prefs.getBool('ownoop_optical_started'), isFalse);
    await prefs.setBool('ownoop_optical_experiment', false);
    await actions.sync(device);
    expect(service.optical, [true, null]);
    // Worn and still: on, and off once afterwards.
    service.check = BtwopWindowCheck.go;
    await prefs.setBool('ownoop_optical_experiment', true);
    expect(await actions.windowSync(device), BtwopWindowCheck.go);
    expect(prefs.getBool('ownoop_optical_started'), isTrue);
  });

  test('a window whose sync fails leaves the optical data to be switched '
      'off by the next sync, never on by every later one', () async {
    SharedPreferences.setMockInitialValues({});
    final service = _Service()..failWindow = true;
    final archive = await Directory.systemTemp.createTemp('ownoop-fail-');
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        btwopDirectoryProvider.overrideWithValue(() async => archive),
        btwopServiceProvider.overrideWith((ref) async => service),
        btwopPairedProvider.overrideWith((ref) async => device),
        hiloPodReadyProvider.overrideWith((ref) async => false),
        btwopPulseProvider.overrideWith(
          (ref) => BtwopPulseNotifier(
            ref,
            schedule: BtwopPulseSchedule(cycle: () async => true),
          ),
        ),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await service.dispose();
      await db.close();
      await archive.delete(recursive: true);
    });
    await expectLater(
      container.read(btwopPulseProvider.notifier).window(),
      throwsStateError,
    );
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('ownoop_optical_experiment'), isFalse);
    // The app's next syncs: off once, then nothing.
    await container.read(btwopActionsProvider).sync(device);
    await container.read(btwopActionsProvider).sync(device);
    expect(service.optical, [false, null]);
  });
}
