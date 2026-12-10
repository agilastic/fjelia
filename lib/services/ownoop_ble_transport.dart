import 'dart:async';
import 'dart:io';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';
import 'package:fjelia_core/services/ownoop_framing.dart';

export 'package:fjelia_core/services/ownoop_protocol.dart' show OwnoopDevice;
export 'package:fjelia_core/services/ownoop_device_family.dart'
    show DeviceFamily;

class OwnoopNotification {
  const OwnoopNotification(this.channel, this.bytes);
  final String channel;
  final List<int> bytes;
}

/// Kept separate from the protocol/session so tests can model a strap without a radio.
abstract class OwnoopTransport {
  Stream<OwnoopNotification> get notifications;
  Future<List<OwnoopDevice>> scan();

  /// Connect, bond, then enable notifications. No history is requested here.
  Future<void> connect(OwnoopDevice device);
  Future<void> write(List<int> frame);
  Future<void> close();
}

class OwnoopBleTransport implements OwnoopTransport {
  final _notifications = StreamController<OwnoopNotification>.broadcast();
  final _subscriptions = <StreamSubscription<List<int>>>[];
  StreamSubscription<BluetoothConnectionState>? _connection;
  BluetoothDevice? _device;
  BluetoothCharacteristic? _command;
  bool _closing = false, _ownsScan = false;
  int _generation = 0;
  @override
  Stream<OwnoopNotification> get notifications => _notifications.stream;

  @override
  Future<List<OwnoopDevice>> scan() async {
    final generation = _generation;
    if (Platform.isAndroid) {
      await [Permission.bluetoothScan, Permission.bluetoothConnect].request();
      if ((await DeviceInfoPlugin().androidInfo).version.sdkInt < 31) {
        await Permission.locationWhenInUse.request();
      }
    }
    await _bluetoothOn();
    if (FlutterBluePlus.isScanningNow) {
      throw StateError('Bluetooth scan already running');
    }
    final found = <String, OwnoopDevice>{};
    final sub = FlutterBluePlus.onScanResults.listen((rows) {
      for (final row in rows) {
        final services = row.advertisementData.serviceUuids;
        DeviceFamily? family;
        for (final candidate in DeviceFamily.values) {
          if (services.contains(Guid(candidate.serviceUuidString))) {
            family = candidate;
          }
        }
        // A service match is required: names can be changed by the owner.
        if (family == null) continue;
        final name = row.advertisementData.advName.isEmpty
            ? row.device.platformName
            : row.advertisementData.advName;
        found[row.device.remoteId.str] = OwnoopDevice(
          id: row.device.remoteId.str,
          name: name.isEmpty ? 'Ownoop' : name,
          family: family,
          rssi: row.rssi,
        );
      }
    });
    try {
      if (generation != _generation) return [];
      _ownsScan = true;
      await FlutterBluePlus.startScan(
        withServices: [
          for (final family in DeviceFamily.values)
            Guid(family.serviceUuidString),
        ],
        timeout: const Duration(seconds: 10),
      );
      await FlutterBluePlus.isScanning.firstWhere((scanning) => !scanning);
      return found.values.toList()..sort((a, b) => b.rssi.compareTo(a.rssi));
    } finally {
      await sub.cancel();
      if (_ownsScan && generation == _generation) {
        _ownsScan = false;
        await FlutterBluePlus.stopScan();
      }
    }
  }

  /// Right after launch CoreBluetooth reports "unknown" for a moment, and a
  /// connection then fails at once; wait until it knows.
  Future<void> _bluetoothOn() async {
    if (!await FlutterBluePlus.isSupported) {
      throw StateError('Bluetooth unavailable');
    }
    final adapter = await FlutterBluePlus.adapterState
        .firstWhere((s) => s != BluetoothAdapterState.unknown)
        .timeout(const Duration(seconds: 8));
    if (adapter != BluetoothAdapterState.on) {
      throw StateError('Bluetooth is off');
    }
  }

  @override
  Future<void> connect(OwnoopDevice found) async {
    await close();
    _closing = false;
    final generation = _generation;
    if (Platform.isAndroid) await Permission.bluetoothConnect.request();
    await _bluetoothOn();
    final device = BluetoothDevice.fromId(found.id);
    _device = device;
    void check() {
      if (_closing || generation != _generation) {
        throw StateError('Connection cancelled');
      }
    }

    try {
      check();
      await device.connect(
        autoConnect: false,
        mtu: 247,
        timeout: const Duration(seconds: 20),
      );
      check();
      _connection = device.connectionState.listen((state) {
        if (!_closing && state == BluetoothConnectionState.disconnected) {
          _notifications.addError(StateError('Ownoop disconnected'));
        }
      });
      // Android exposes bonding explicitly; CoreBluetooth triggers it through
      // the confirmed write below, before any encrypted subscriptions.
      if (Platform.isAndroid) await device.createBond(timeout: 30);
      check();
      final services = await device.discoverServices().timeout(
        const Duration(seconds: 15),
      );
      check();
      final service = services
          .where((s) => s.uuid == Guid(found.family.serviceUuidString))
          .firstOrNull;
      if (service == null) throw StateError('Ownoop service unavailable');
      _command = service.characteristics
          .where(
            (c) =>
                c.uuid == Guid(found.family.commandCharacteristicUuidString) &&
                c.properties.write,
          )
          .firstOrNull;
      if (_command == null) {
        throw StateError('Ownoop confirmed writes unavailable');
      }
      await write(found.family.clientHello ?? ownoopCommand(26, 0));
      check();
      for (final characteristic in service.characteristics) {
        if (found.family.characteristicUuidStrings
                .skip(1)
                .contains(characteristic.uuid.str.toLowerCase()) &&
            (characteristic.properties.notify ||
                characteristic.properties.indicate)) {
          await _subscribe(
            characteristic,
            characteristic.uuid.str.toLowerCase(),
          );
          check();
        }
      }
      if (_subscriptions.isEmpty) {
        throw StateError('Ownoop notifications unavailable');
      }
      for (final service in services) {
        for (final characteristic in service.characteristics) {
          if (service.uuid == Guid('180d') &&
              characteristic.uuid == Guid('2a37') &&
              (characteristic.properties.notify ||
                  characteristic.properties.indicate)) {
            await _subscribe(characteristic, 'heart');
            check();
          }
          // Ownoop 4's standard battery characteristic may always report 100.
          if (found.family == DeviceFamily.ownoop5 &&
              service.uuid == Guid('180f') &&
              characteristic.uuid == Guid('2a19') &&
              characteristic.properties.read) {
            try {
              final value = await characteristic.read();
              check();
              _notifications.add(OwnoopNotification('battery', value));
            } catch (_) {
              check();
            }
          }
        }
      }
    } catch (_) {
      await close();
      rethrow;
    }
  }

  Future<void> _subscribe(BluetoothCharacteristic c, String channel) async {
    _subscriptions.add(
      c.onValueReceived.listen(
        (bytes) {
          if (!_closing && bytes.isNotEmpty) {
            _notifications.add(OwnoopNotification(channel, List.of(bytes)));
          }
        },
        onError: (Object error, StackTrace stack) {
          if (!_closing) _notifications.addError(error, stack);
        },
      ),
    );
    await c.setNotifyValue(true).timeout(const Duration(seconds: 15));
  }

  @override
  Future<void> write(List<int> frame) async {
    final c = _command;
    if (_closing || c == null) throw StateError('Ownoop is not connected');
    await c.write(frame, withoutResponse: false, timeout: 15);
  }

  @override
  Future<void> close() async {
    _closing = true;
    _generation++;
    if (_ownsScan) {
      _ownsScan = false;
      await FlutterBluePlus.stopScan();
    }
    final device = _device;
    _device = null;
    _command = null;
    await _connection?.cancel();
    _connection = null;
    final subscriptions = List.of(_subscriptions);
    _subscriptions.clear();
    for (final sub in subscriptions) {
      await sub.cancel();
    }
    try {
      await device?.disconnect();
    } catch (_) {
      /* Already disconnected. */
    }
  }

  Future<void> dispose() async {
    await close();
    await _notifications.close();
  }
}
