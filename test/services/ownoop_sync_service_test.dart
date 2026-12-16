import 'package:fjelia/services/ftms_device_service.dart'
    show IndoorHeartRateService;
import 'package:fjelia/services/ownoop_heart_rate_source.dart';
import 'package:fjelia_core/models/spot_hrv.dart' show H10HeartRatePacket;
import 'package:fjelia_core/models/training_device.dart';
import 'dart:async';
import 'dart:io';

import 'package:fjelia/services/ownoop_ble_transport.dart';
import 'package:fjelia/services/ownoop_history_store.dart';
import 'package:fjelia/services/ownoop_sync_service.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_framing.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';
import 'package:fjelia_core/services/ownoop_window_check.dart';
import 'package:flutter_test/flutter_test.dart';

import 'ownoop_protocol_test.dart'
    show ownoopTestNow, ownoopTestHistory, ownoopTestMetadata;

class _Strap implements OwnoopTransport {
  _Strap(this.family);
  final DeviceFamily family;
  final stream = StreamController<OwnoopNotification>.broadcast();
  final commands = <OwnoopPacket>[];
  bool corrupt = false, finish = true, sendData = true;

  /// Sent with the history, before it.
  List<List<int>> console = [];

  /// More history records, after the first.
  List<List<int>> more = [];
  int connections = 0;
  @override
  Stream<OwnoopNotification> get notifications => stream.stream;
  @override
  Future<List<OwnoopDevice>> scan() async => [];
  @override
  Future<void> connect(OwnoopDevice device) async {
    connections++;
  }

  void emit(List<int> frame) => stream.add(OwnoopNotification('data', frame));
  @override
  Future<void> write(List<int> frame) async {
    final packet = OwnoopPacket.decode(frame, family);
    commands.add(packet);
    if (packet.code == 11) {
      emit(
        ownoopFrame([
          36,
          packet.sequence,
          11,
          0,
          0,
          ...ownoopLe32(ownoopTestNow.millisecondsSinceEpoch ~/ 1000),
        ], family: family),
      );
    }
    if (packet.code == 22 && sendData) {
      console.forEach(emit);
      emit(ownoopTestMetadata(family, 1));
      final history = ownoopTestHistory(family);
      if (corrupt) history[history.length - 1] ^= 1;
      emit(history);
      more.forEach(emit);
      emit(ownoopTestMetadata(family, 2));
    }
    if (packet.code == 23 && finish) emit(ownoopTestMetadata(family, 3));
  }

  @override
  Future<void> close() async {}
}

class _StandardHr implements IndoorHeartRateService {
  String? connected;
  bool disposed = false;
  final _c = StreamController<H10HeartRatePacket>.broadcast();
  @override
  Stream<H10HeartRatePacket> get packets => _c.stream;
  @override
  Future<void> connect(TrainingDevice device) async => connected = device.id;
  @override
  Future<void> dispose() async {
    disposed = true;
    await _c.close();
  }
}

class _Sink implements OwnoopHistorySink {
  final saved = <List<OwnoopPacket>>[];
  final started = Completer<void>();
  Completer<void>? release;
  bool fail = false;
  @override
  Future<int> save(
    OwnoopDevice device,
    List<OwnoopPacket> packets,
    DateTime now,
  ) async {
    if (!started.isCompleted) started.complete();
    if (release != null) await release!.future;
    if (fail) throw const FileSystemException('Disk full');
    saved.add(packets);
    return packets.where((p) => p.sensor(now: now)?.heartRate != null).length;
  }
}

OwnoopDevice _device(DeviceFamily family) =>
    OwnoopDevice(id: 'test-strap', name: 'Ownoop', family: family);

void main() {
  test(
    'the chunks of a sync are logged as a summary, not line by line',
    () async {
      const family = DeviceFamily.ownoop5;
      final strap = _Strap(family);
      final service = OwnoopSyncService(
        strap,
        _Sink(),
        clock: () => ownoopTestNow,
      );
      final lines = <String>[];
      await runZoned(
        () => service.sync(_device(family)),
        zoneSpecification: ZoneSpecification(
          print: (_, _, _, line) => lines.add(line),
        ),
      );
      expect(
        lines.where((l) => l.contains('[Ownoop] history: ')),
        hasLength(1),
      );
      expect(lines.where((l) => l.contains('[Ownoop] chunk ')), isEmpty);
      expect(lines.where((l) => l.contains('[Ownoop] covers ')), isEmpty);
      expect(
        lines.where((l) => l.contains('[Ownoop] done: 1 chunks')),
        hasLength(1),
      );
      await service.dispose();
      await strap.stream.close();
    },
  );

  for (final family in DeviceFamily.values) {
    test(
      '$family persists every record before acknowledging its trim block',
      () async {
        final strap = _Strap(family);
        final sink = _Sink()..release = Completer<void>();
        final service = OwnoopSyncService(
          strap,
          sink,
          clock: () => ownoopTestNow,
        );
        final running = service.sync(_device(family));
        await sink.started.future;
        expect(strap.commands.where((p) => p.code == 23), isEmpty);
        sink.release!.complete();
        await running;
        final ack = strap.commands.singleWhere((p) => p.code == 23);
        expect(ack.payload.take(9), [
          1,
          ...ownoopLe32(1234),
          ...ownoopLe32(5678),
        ]);
        expect(sink.saved.expand((s) => s).any((p) => p.type == 47), isTrue);
        expect(service.state.samples, 1);
        expect(service.state.chunks, 1);
        expect(service.state.phase, OwnoopPhase.complete);
        expect(strap.commands.where((p) => p.code == 120), isEmpty);
        expect(strap.commands.where((p) => p.code == 22), hasLength(1));
        await service.dispose();
        await strap.stream.close();
      },
    );

    test(
      '$family clearing a strap acknowledges its history and keeps none',
      () async {
        final strap = _Strap(family);
        final sink = _Sink();
        var stored = 0;
        final service = OwnoopSyncService(
          strap,
          sink,
          clock: () => ownoopTestNow,
          onStored: () => stored++,
        );
        await service.sync(_device(family), discard: true);
        expect(strap.commands.where((p) => p.code == 23), hasLength(1));
        expect(sink.saved, isEmpty);
        expect(stored, 0);
        expect(service.state.samples, 0);
        expect(service.state.frames, greaterThan(0));
        expect(service.state.phase, OwnoopPhase.complete);
        await service.dispose();
        await strap.stream.close();
      },
    );

    test('$family storage failure never ACKs or marks sync complete', () async {
      final strap = _Strap(family);
      final sink = _Sink()..fail = true;
      final service = OwnoopSyncService(
        strap,
        sink,
        clock: () => ownoopTestNow,
      );
      await expectLater(
        service.sync(_device(family)),
        throwsA(isA<FileSystemException>()),
      );
      expect(strap.commands.where((p) => p.code == 23), isEmpty);
      expect(service.state.phase, OwnoopPhase.failed);
      expect(service.state.lastSync, isNull);
      await service.dispose();
      await strap.stream.close();
    });

    test('$family corrupted history is not acknowledged', () async {
      final strap = _Strap(family)..corrupt = true;
      final sink = _Sink();
      final service = OwnoopSyncService(
        strap,
        sink,
        clock: () => ownoopTestNow,
      );
      await expectLater(service.sync(_device(family)), throwsFormatException);
      expect(strap.commands.where((p) => p.code == 23), isEmpty);
      expect(sink.saved, isEmpty);
      await service.dispose();
      await strap.stream.close();
    });
  }

  test(
    'concurrent requests share one connection and one history request',
    () async {
      final strap = _Strap(DeviceFamily.ownoop5);
      final sink = _Sink()..release = Completer<void>();
      final service = OwnoopSyncService(
        strap,
        sink,
        clock: () => ownoopTestNow,
      );
      final first = service.sync(_device(strap.family));
      final second = service.sync(_device(strap.family));
      expect(identical(first, second), isTrue);
      await sink.started.future;
      sink.release!.complete();
      await first;
      expect(strap.connections, 1);
      await service.dispose();
      await strap.stream.close();
    },
  );

  test(
    'multiple saved chunks refresh once after transfer completion',
    () async {
      final strap = _Strap(DeviceFamily.ownoop5)..finish = false;
      final sink = _Sink();
      var refreshed = 0;
      final service = OwnoopSyncService(
        strap,
        sink,
        clock: () => ownoopTestNow,
        onStored: () => refreshed++,
      );
      final running = service.sync(_device(strap.family));
      Future<void> waitForAcks(int count) async {
        for (var i = 0; i < 100; i++) {
          if (strap.commands.where((p) => p.code == 23).length >= count) return;
          await Future<void>.delayed(const Duration(milliseconds: 1));
        }
        fail('history block was not acknowledged');
      }

      await waitForAcks(1);
      expect(refreshed, 0);
      strap.emit(ownoopTestMetadata(strap.family, 1));
      strap.emit(ownoopTestHistory(strap.family));
      strap.emit(ownoopTestMetadata(strap.family, 2));
      await waitForAcks(2);
      expect(sink.saved, hasLength(2));
      expect(refreshed, 0);
      strap.emit(ownoopTestMetadata(strap.family, 3));
      await running;
      expect(refreshed, 1);
      await service.dispose();
      await strap.stream.close();
    },
  );

  test(
    'cancellation during storage suppresses ACK after storage completes',
    () async {
      final strap = _Strap(DeviceFamily.ownoop5);
      final sink = _Sink()..release = Completer<void>();
      var refreshed = 0;
      final service = OwnoopSyncService(
        strap,
        sink,
        clock: () => ownoopTestNow,
        onStored: () => refreshed++,
      );
      final running = service.sync(_device(strap.family));
      final failed = expectLater(running, throwsStateError);
      await sink.started.future;
      final cancel = service.cancel();
      sink.release!.complete();
      await cancel;
      await failed;
      expect(strap.commands.where((p) => p.code == 23), isEmpty);
      expect(service.state.lastSync, isNull);
      expect(sink.saved, hasLength(1));
      expect(refreshed, 1);
      await service.dispose();
      await strap.stream.close();
    },
  );

  test('the memory-fault channel never fails a sync', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final sink = _Sink();
    final service = OwnoopSyncService(strap, sink, clock: () => ownoopTestNow);
    final running = service.sync(_device(strap.family));
    await Future<void>.delayed(Duration.zero);
    // Bytes that are not an Ownoop frame, on the memory-fault characteristic.
    strap.stream.add(
      OwnoopNotification(
        DeviceFamily.ownoop5.memFaultCharacteristicUuidString!,
        [0x48, 0xad, 0x02, 0x42, 0x71, 0x59, 0x51, 0x58],
      ),
    );
    await running;
    expect(service.state.phase, OwnoopPhase.complete);
    expect(strap.commands.where((p) => p.code == 23), isNotEmpty);
    await service.dispose();
    await strap.stream.close();
  });

  test('live: realtime heart rate on after the sync, off when the '
      'recording ends', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final sink = _Sink();
    final service = OwnoopSyncService(
      strap,
      sink,
      clock: () => ownoopTestNow,
      idleTimeout: const Duration(milliseconds: 25),
    );
    final running = service.startLive(_device(strap.family));
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(service.live, isTrue, reason: 'idle timeout must not end it');
    expect(sink.saved, isNotEmpty, reason: 'history synced first');
    final realtime = strap.commands.where((p) => p.code == 3).toList();
    expect(realtime.map((p) => p.payload.first), [1]);
    // A sync meanwhile does not interrupt the live session.
    await service.sync(_device(strap.family));
    expect(service.live, isTrue);
    service.stopLive();
    await running;
    expect(service.live, isFalse);
    expect(
      strap.commands.where((p) => p.code == 3).map((p) => p.payload.first),
      [1, 0],
      reason: 'switched off to spare the battery',
    );
    await service.dispose();
    await strap.stream.close();
  });

  test('an activity with the strap as heart-rate device gets its pulse '
      'live, and switches it off at the end', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final service = OwnoopSyncService(
      strap,
      _Sink(),
      clock: () => ownoopTestNow,
    );
    final device = _device(strap.family);
    final source = RoutingHeartRateService(
      strap: () async => device,
      service: () async => service,
      standard: () => throw StateError('no standard sensor wanted'),
    );
    final beats = <int>[];
    source.packets.listen((p) => beats.add(p.bpm));
    await source.connect(ownoopHeartRateDevice(device));
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(service.live, isTrue);
    strap.stream.add(const OwnoopNotification('heart', [0, 72]));
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(beats, contains(72));
    await source.dispose();
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(service.live, isFalse);
    expect(
      strap.commands.where((p) => p.code == 3).map((p) => p.payload.first),
      [1, 0],
    );
    await service.dispose();
    await strap.stream.close();
  });

  test('another heart-rate device goes the standard way', () async {
    final standard = _StandardHr();
    final source = RoutingHeartRateService(
      strap: () async => null,
      service: () async => throw StateError('no strap wanted'),
      standard: () => standard,
    );
    await source.connect(const TrainingDevice(id: 'h10', name: 'Polar H10'));
    expect(standard.connected, 'h10');
    await source.dispose();
    expect(standard.disposed, isTrue);
  });

  test('live without the history: the heart rate at once, no history '
      'request, no last sync', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final service = OwnoopSyncService(
      strap,
      _Sink(),
      clock: () => ownoopTestNow,
    );
    final running = service.startLive(_device(strap.family), history: false);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(service.live, isTrue);
    expect(strap.commands.where((p) => p.code == 22), isEmpty);
    service.stopLive();
    await running;
    expect(service.state.lastSync, isNull);
    await service.dispose();
    await strap.stream.close();
  });

  test('live started during a sync waits for it, then goes live', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final sink = _Sink()..release = Completer<void>();
    final service = OwnoopSyncService(strap, sink, clock: () => ownoopTestNow);
    final syncing = service.sync(_device(strap.family));
    await sink.started.future;
    final running = service.startLive(_device(strap.family), history: false);
    sink.release!.complete();
    await syncing;
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(service.live, isTrue);
    expect(strap.connections, 2, reason: 'its own session after the sync');
    service.stopLive();
    await running;
    await service.dispose();
    await strap.stream.close();
  });

  test('live HR traffic does not keep a stalled history sync alive', () async {
    final strap = _Strap(DeviceFamily.ownoop5)..sendData = false;
    final service = OwnoopSyncService(
      strap,
      _Sink(),
      clock: () => ownoopTestNow,
      idleTimeout: const Duration(milliseconds: 25),
    );
    final timer = Timer.periodic(
      const Duration(milliseconds: 5),
      (_) => strap.stream.add(const OwnoopNotification('heart', [0, 70])),
    );
    await expectLater(
      service.sync(_device(strap.family)),
      throwsA(isA<TimeoutException>()),
    );
    timer.cancel();
    expect(service.state.lastSync, isNull);
    await service.dispose();
    await strap.stream.close();
  });

  test('persistent Ownoop 5 feature flags require explicit opt-in', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final service = OwnoopSyncService(
      strap,
      _Sink(),
      clock: () => ownoopTestNow,
    );
    await service.sync(_device(strap.family), enableDeepData: true);
    expect(strap.commands.where((p) => p.code == 120), hasLength(15));
    await service.dispose();
    await strap.stream.close();
  });

  test('a window\'s sync switches the optical data on only after the '
      'history, and only when the strap is worn and still', () async {
    for (final worn in [true, false]) {
      final strap = _Strap(DeviceFamily.ownoop5);
      if (!worn) {
        strap.more = [
          for (var s = 1; s <= 60; s++)
            ownoopTestHistory(
              DeviceFamily.ownoop5,
              heartRate: 0,
              at: ownoopTestNow.subtract(Duration(seconds: s)),
            ),
        ];
      }
      final service = OwnoopSyncService(
        strap,
        _Sink(),
        clock: () => ownoopTestNow,
      );
      await service.sync(
        _device(strap.family),
        optical: true,
        checkFirst: true,
      );
      final codes = [for (final p in strap.commands) p.code];
      if (worn) {
        expect(service.windowCheck, OwnoopWindowCheck.go);
        expect(codes.indexOf(107), greaterThan(codes.indexOf(22)));
      } else {
        expect(service.windowCheck, OwnoopWindowCheck.notWorn);
        expect(codes, isNot(contains(107)));
      }
      await service.dispose();
      await strap.stream.close();
    }
  });

  test(
    'the optical experiment sends command 107 with [rev 1, on/off]',
    () async {
      for (final on in [true, false]) {
        final strap = _Strap(DeviceFamily.ownoop5);
        final service = OwnoopSyncService(
          strap,
          _Sink(),
          clock: () => ownoopTestNow,
        );
        await service.sync(_device(strap.family), optical: on);
        final cmd = strap.commands.singleWhere((p) => p.code == 107);
        expect(cmd.payload.take(2), [1, on ? 1 : 0]);
        await service.dispose();
        await strap.stream.close();
      }
    },
  );

  test(
    'the optical experiments send 107 and 108 with [rev 1, on/off]',
    () async {
      for (final on in [true, false]) {
        final strap = _Strap(DeviceFamily.ownoop5);
        final service = OwnoopSyncService(
          strap,
          _Sink(),
          clock: () => ownoopTestNow,
        );
        await service.sync(
          _device(strap.family),
          optical: on,
          opticalStream: on,
        );
        expect(
          strap.commands.singleWhere((p) => p.code == 107).payload.take(2),
          [1, on ? 1 : 0],
        );
        expect(
          strap.commands.singleWhere((p) => p.code == 108).payload.take(2),
          [1, on ? 1 : 0],
        );
        await service.dispose();
        await strap.stream.close();
      }
    },
  );

  test(
    'the AFE read sends 62 for channels 1-6, settings 1-4, read-only',
    () async {
      final strap = _Strap(DeviceFamily.ownoop5);
      final service = OwnoopSyncService(
        strap,
        _Sink(),
        clock: () => ownoopTestNow,
      );
      await service.sync(_device(strap.family), readAfe: true);
      final afe = strap.commands.where((p) => p.code == 62).toList();
      expect(afe, hasLength(24));
      for (var i = 0; i < 24; i++) {
        final channel = i ~/ 4 + 1, setting = i % 4 + 1;
        expect(afe[i].payload.take(9), [channel, 0, 0, 0, setting, 0, 0, 0, 0]);
      }
      await service.dispose();
      await strap.stream.close();
    },
  );

  test('the raw-data experiment writes only the R22 switches', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final service = OwnoopSyncService(
      strap,
      _Sink(),
      clock: () => ownoopTestNow,
    );
    await service.sync(_device(strap.family), r22: 0x31);
    final writes = strap.commands.where((p) => p.code == 120).toList();
    expect(writes, hasLength(7));
    for (final w in writes) {
      // Revision, a 32-byte name, then the value.
      final name = String.fromCharCodes(
        w.payload.sublist(1, 33).takeWhile((c) => c != 0),
      );
      expect(name, startsWith('enable_r22'));
      expect(w.payload[33], 0x31);
    }
    await service.dispose();
    await strap.stream.close();
  });

  test('the strap\'s sensor and command log lines reach the app log', () async {
    final strap = _Strap(DeviceFamily.ownoop5);
    final lines = <String>[];
    await runZoned(
      () async {
        final service = OwnoopSyncService(
          strap,
          _Sink(),
          clock: () => ownoopTestNow,
        );
        List<int> console(String text) => ownoopFrame([
          50,
          2,
          2,
          0,
          0x8c,
          0xce,
          0x1a,
          0x6b,
          0x99,
          0x79,
          0x34,
          0,
          1,
          ...text.codeUnits,
          0,
        ], family: strap.family);
        strap.console = [
          console('  6, 3213159: SENSORS: No active opt'),
          console('ical data collection sources.\n  6, 1: BLE Conn: x\n'),
        ];
        await service.sync(_device(strap.family));
        await service.dispose();
      },
      zoneSpecification: ZoneSpecification(
        print: (self, parent, zone, line) => lines.add(line),
      ),
    );
    expect(lines.where((l) => l.contains('[Ownoop] strap:')), [
      contains('SENSORS: No active optical data collection sources.'),
    ]);
    await strap.stream.close();
  });

  test(
    'the log says what time a sync covers and where the strap sent none',
    () async {
      final strap = _Strap(DeviceFamily.ownoop5);
      final first = ownoopTestNow.subtract(const Duration(hours: 9));
      strap.more = [
        ownoopTestHistory(
          strap.family,
          at: first.add(const Duration(seconds: 1)),
        ),
        // Nine hours of nothing, then the morning.
        ownoopTestHistory(strap.family, at: ownoopTestNow),
      ];
      final lines = <String>[];
      await runZoned(
        () async {
          final service = OwnoopSyncService(
            strap,
            _Sink(),
            clock: () => ownoopTestNow.add(const Duration(minutes: 1)),
          );
          await service.sync(_device(strap.family));
          await service.dispose();
        },
        zoneSpecification: ZoneSpecification(
          print: (self, parent, zone, line) => lines.add(line),
        ),
      );
      // The time covered is in the history's summary line.
      expect(
        lines.where(
          (l) => l.contains('[Ownoop] history: ') && l.contains('covers'),
        ),
        hasLength(1),
      );
      final gaps = lines.where((l) => l.contains('the strap sent none'));
      expect(gaps, hasLength(1));
      expect(gaps.single, contains('(539 min)'));
      await strap.stream.close();
    },
  );
}
