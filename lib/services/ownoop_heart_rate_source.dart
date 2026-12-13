import 'dart:async';

import 'package:fjelia_core/models/spot_hrv.dart' show H10HeartRatePacket;
import 'package:fjelia_core/models/training_device.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart' show OwnoopDevice;

import 'ftms_device_service.dart';
import 'ownoop_sync_service.dart';

/// The prefix of an Ownoop strap's id among the heart-rate devices an
/// activity can record with.
const ownoopHeartRatePrefix = 'ownoop:';

/// The Ownoop strap as an activity's heart-rate device.
TrainingDevice ownoopHeartRateDevice(OwnoopDevice strap) => TrainingDevice(
  id: '$ownoopHeartRatePrefix${strap.id}',
  name: strap.displayName,
);

/// An activity's heart rate: from the Ownoop strap live ([OwnoopSyncService.
/// startLive]) when it is the chosen device, else from a standard Bluetooth
/// heart-rate sensor. The strap's realtime heart rate goes off again when
/// the recording ends, to spare its battery.
class RoutingHeartRateService implements IndoorHeartRateService {
  RoutingHeartRateService({
    required this.strap,
    required this.service,
    IndoorHeartRateService Function()? standard,
  }) : _standard = standard ?? IndoorHeartRateService.new;

  /// The paired strap and its session; null without one.
  final Future<OwnoopDevice?> Function() strap;
  final Future<OwnoopSyncService> Function() service;
  final IndoorHeartRateService Function() _standard;

  final _packets = StreamController<H10HeartRatePacket>.broadcast();
  IndoorHeartRateService? _other;
  StreamSubscription<Object?>? _sub;
  OwnoopSyncService? _ownoop;

  @override
  Stream<H10HeartRatePacket> get packets => _packets.stream;

  @override
  Future<void> connect(TrainingDevice device) async {
    if (!device.id.startsWith(ownoopHeartRatePrefix)) {
      final other = _other = _standard();
      _sub = other.packets.listen(_packets.add, onError: _packets.addError);
      return other.connect(device);
    }
    final paired = await strap();
    if (paired == null) throw StateError('No Ownoop strap paired.');
    final ownoop = _ownoop = await service();
    DateTime? last;
    _sub = ownoop.states.listen((s) {
      final bpm = s.heartRate;
      if (bpm == null || bpm <= 0) return;
      // One packet per new reading: the session's state also changes for
      // the battery and the transfer.
      final now = DateTime.now();
      if (last != null && now.difference(last!).inMilliseconds < 500) return;
      last = now;
      _packets.add(H10HeartRatePacket(bpm, s.rrMs, true));
    });
    // The live session runs until dispose; a lost connection ends it.
    unawaited(
      // At once: the history follows with the next sync.
      ownoop.startLive(paired, history: false).catchError((Object e) {
        if (!_packets.isClosed) _packets.addError(e);
      }),
    );
  }

  @override
  Future<void> dispose() async {
    _ownoop?.stopLive();
    await _sub?.cancel();
    await _other?.dispose();
    await _packets.close();
  }
}
