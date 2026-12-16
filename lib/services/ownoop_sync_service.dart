import 'dart:async';

import 'package:fjelia_core/models/spot_hrv.dart';
import 'package:fjelia_core/services/ownoop5_config.dart';
import 'package:fjelia_core/services/ownoop_framing.dart';
import 'package:fjelia_core/services/ownoop_gaps.dart';
import 'package:fjelia_core/services/ownoop_device_family.dart';
import 'package:fjelia_core/services/ownoop_protocol.dart';
import 'package:fjelia_core/services/ownoop_window_check.dart';
import 'package:fjelia_core/utils/log.dart';

import 'ownoop_ble_transport.dart';
import 'ownoop_history_store.dart';

export 'ownoop_ble_transport.dart' show OwnoopDevice, DeviceFamily;

enum OwnoopPhase { idle, scanning, connecting, syncing, complete, failed }

class OwnoopSyncState {
  const OwnoopSyncState({
    this.phase = OwnoopPhase.idle,
    this.frames = 0,
    this.samples = 0,
    this.chunks = 0,
    this.heartRate,
    this.battery,
    this.rrMs = const [],
    this.lastSync,
  });
  final OwnoopPhase phase;
  final int frames, samples, chunks;
  final int? heartRate, battery;
  final List<double> rrMs;
  final DateTime? lastSync;
  bool get busy => [
    OwnoopPhase.scanning,
    OwnoopPhase.connecting,
    OwnoopPhase.syncing,
  ].contains(phase);
}

/// A foreground, single-strap session. Every frame runs through one async queue:
/// an END cannot overtake the records before it, and ACK cannot overtake storage.
class OwnoopSyncService {
  OwnoopSyncService(
    this.transport,
    this.sink, {
    this.onConnected,
    this.onStored,
    DateTime Function()? clock,
    this.idleTimeout = const Duration(seconds: 45),
    this.clockTimeout = const Duration(seconds: 3),
  }) : _clock = clock ?? DateTime.now;
  final OwnoopTransport transport;
  final OwnoopHistorySink sink;
  final Future<void> Function(OwnoopDevice)? onConnected;

  /// Notify once after transfer cleanup if any chunk was persisted, including
  /// partial progress before failure or cancellation. Never for discard mode.
  final void Function()? onStored;
  final DateTime Function() _clock;
  final Duration idleTimeout, clockTimeout;
  final _states = StreamController<OwnoopSyncState>.broadcast();
  Stream<OwnoopSyncState> get states => _states.stream;
  OwnoopSyncState state = const OwnoopSyncState();
  final _assemblers = <String, OwnoopReassembler>{};
  final _chunk = <OwnoopPacket>[];
  Future<void> _queue = Future.value();
  Future<void>? _operation;
  StreamSubscription<OwnoopNotification>? _subscription;
  Completer<void>? _complete;
  Completer<int>? _clockReply;
  Timer? _idle;
  OwnoopDevice? _device;
  int _seq = 0, _generation = 0, _chunkBytes = 0;
  int? _deviceClock;
  DateTime? _clockAt, _lastRecordAt;
  Object? _failure;
  bool _active = false, _disposed = false, _discard = false;
  bool _memFaultLogged = false, _stored = false;

  /// The chunks since the last summary line ([_logChunks]).
  var _run = _ChunkSummary();

  /// The strap's own log text not yet ended by a newline.
  String _console = '';

  void _emit({
    OwnoopPhase? phase,
    int? frames,
    int? samples,
    int? chunks,
    int? heartRate,
    int? battery,
    List<double>? rrMs,
    DateTime? lastSync,
  }) {
    if (_disposed) return;
    state = OwnoopSyncState(
      phase: phase ?? state.phase,
      frames: frames ?? state.frames,
      samples: samples ?? state.samples,
      chunks: chunks ?? state.chunks,
      heartRate: heartRate ?? state.heartRate,
      battery: battery ?? state.battery,
      rrMs: rrMs ?? state.rrMs,
      lastSync: lastSync ?? state.lastSync,
    );
    _states.add(state);
  }

  Future<List<OwnoopDevice>> scan() async {
    if (_disposed || state.busy) return [];
    _emit(phase: OwnoopPhase.scanning);
    try {
      final found = await transport.scan();
      log(
        '[Ownoop] scan: ${found.length} found'
        '${found.isEmpty ? '' : ' (${found.map((d) => '${d.displayName} ${d.rssi} dBm').join(', ')})'}',
      );
      _emit(phase: OwnoopPhase.idle);
      return found;
    } catch (e) {
      log('[Ownoop] scan failed: $e');
      _emit(phase: OwnoopPhase.failed);
      rethrow;
    }
  }

  /// [r22]: an experiment, the raw-data switches (`enable_r22…`) only,
  /// with this ASCII value: '1' may let the strap collect raw optical data
  /// where the official app's '2' leaves it without ("No active optical
  /// data collection sources" in its log).
  ///
  /// [discard]: confirm the strap's history without keeping any of it, so
  /// the strap forgets it, e.g. a previous owner's. Only the documented
  /// offload and its acknowledgement; the strap has no erase command anyone
  /// knows to be safe.
  Future<void> sync(
    OwnoopDevice device, {
    bool enableDeepData = false,
    bool discard = false,
    int? r22,
    bool? optical,
    bool? opticalStream,
    bool readAfe = false,
    bool checkFirst = false,
  }) {
    // A live session (an activity's heart rate) holds the strap: its
    // history comes with the sync after it.
    if (_live case final live? when !live.isCompleted && _operation != null) {
      log('[Ownoop] live heart rate on — sync skipped');
      return Future.value();
    }
    if (_operation case final running?) return running;
    if (_disposed || state.phase == OwnoopPhase.scanning) {
      return Future.error(StateError('Ownoop session unavailable'));
    }
    final running = _sync(
      device,
      enableDeepData,
      discard,
      r22,
      optical,
      opticalStream,
      readAfe,
      checkFirst,
    );
    _operation = running;
    running.whenComplete(() => _operation = null).ignore();
    return running;
  }

  /// The sync running now, if any: a new [sync] call joins it.
  Future<void>? get running => _operation;

  /// What the last sync's check said ([sync]'s `checkFirst`); null when it
  /// made none.
  OwnoopWindowCheck? get windowCheck => _windowCheck;
  OwnoopWindowCheck? _windowCheck;

  /// The strap's per-second records of this sync, for the check.
  final _seconds = <List<int>>[];

  /// While the strap streams its heart rate live (an activity is recorded):
  /// completed by [stopLive].
  Completer<void>? _live;

  /// Whether the strap streams its heart rate live now.
  bool get live => _live != null && !_live!.isCompleted;

  /// Syncs the strap and keeps the connection open afterwards with its
  /// realtime heart rate on, for an activity's recording: [state] carries
  /// each beat's heart rate and RR intervals. Ends with [stopLive] (or a
  /// lost connection), which switches the realtime heart rate off again to
  /// spare the strap's battery.
  ///
  /// Without the history first ([history] false), the heart rate comes
  /// within seconds (a preview, or an activity starting at once); the
  /// history then comes with the next sync.
  Future<void> startLive(OwnoopDevice device, {bool history = true}) async {
    if (live || _pendingLive != null) return _operation ?? Future.value();
    final session = _pendingLive = Completer<void>();
    // A sync running now (e.g. an around-the-clock window) ends first, as
    // it is: it must not turn into the live session.
    if (_operation case final running?) {
      try {
        await running;
      } catch (_) {
        // Its failure is its own.
      }
    }
    _pendingLive = null;
    if (session.isCompleted) return;
    _live = session;
    _liveOnly = !history;
    try {
      await sync(device);
    } finally {
      _live = null;
      _liveOnly = false;
    }
  }

  /// A live session waiting for the sync running before it.
  Completer<void>? _pendingLive;

  /// The live session skips the history ([startLive]).
  bool _liveOnly = false;

  /// Ends the live heart rate: switched off on the strap, then disconnected.
  void stopLive() {
    for (final session in [_live, _pendingLive]) {
      if (session != null && !session.isCompleted) session.complete();
    }
  }

  Future<void> _send(int command, [List<int> payload = const [0]]) async {
    if (_failure != null || _disposed) {
      throw StateError('Ownoop session stopped');
    }
    await transport.write(
      ownoopCommand(command, ++_seq, family: _device!.family, payload: payload),
    );
  }

  void _check(int generation) {
    if (_disposed || generation != _generation || _failure != null) {
      throw StateError('Ownoop session stopped');
    }
  }

  Future<int?> _readClock() async {
    final reply = Completer<int>();
    _clockReply = reply;
    try {
      await _send(11, []);
      return await reply.future.timeout(clockTimeout);
    } on TimeoutException {
      return null;
    } finally {
      _clockReply = null;
    }
  }

  Future<void> _sync(
    OwnoopDevice device,
    bool deepData,
    bool discard,
    int? r22,
    bool? optical,
    bool? opticalStream,
    bool readAfe,
    bool checkFirst,
  ) async {
    final generation = ++_generation;
    _windowCheck = null;
    _seconds.clear();
    // Optical data on after a check: only once the history says the strap is
    // worn and still (an around-the-clock window), see below.
    final opticalLater =
        checkFirst && optical == true && device.family == DeviceFamily.ownoop5;
    _device = device;
    _discard = discard;
    _console = '';
    _memFaultLogged = false;
    _failure = null;
    _seq = 0;
    _deviceClock = null;
    _clockAt = null;
    _lastRecordAt = null;
    _assemblers.clear();
    _chunk.clear();
    _chunkBytes = 0;
    _stored = false;
    _run = _ChunkSummary();
    _complete = Completer<void>();
    _complete!.future.ignore();
    state = const OwnoopSyncState();
    _emit(phase: OwnoopPhase.connecting);
    log(
      '[Ownoop] ${discard ? 'clearing' : 'syncing'} ${device.displayName} '
      '(${device.family.storageName}${deepData ? ', additional data on' : ''})',
    );
    _subscription = transport.notifications.listen((notification) {
      if (generation != _generation || _disposed || _failure != null) return;
      _queue = _queue
          .then<void>((_) async {
            if (generation == _generation && _failure == null && !_disposed) {
              await _receive(notification);
            }
          })
          .catchError((Object error, StackTrace stack) => _fail(error));
    }, onError: (Object error, StackTrace stack) => _fail(error));
    try {
      await transport.connect(device);
      log('[Ownoop] connected');
      _check(generation);
      await onConnected?.call(device);
      _check(generation);
      if (device.family == DeviceFamily.ownoop5) {
        await transport.write(device.family.clientHello!);
        _seq = 1;
      } else {
        await _send(35);
        await _send(76);
      }
      _check(generation);
      final clock = device.family == DeviceFamily.ownoop4
          ? await _readClock()
          : null;
      _check(generation);
      final now = _clock().toUtc();
      final seconds = now.millisecondsSinceEpoch ~/ 1000;
      if (clock == null || (clock - seconds).abs() > 5) {
        log(
          '[Ownoop] setting clock (strap '
          '${clock == null ? 'unknown' : '${clock - seconds} s off'})',
        );
        await _send(10, [...ownoopLe32(seconds), 0, 0, 0, 0]);
        // Ownoop 4 firmware 41.17 requires the legacy ninth byte; other firmware
        // accepts the eight-byte form. Both specify exactly the same UTC second.
        if (device.family == DeviceFamily.ownoop4) {
          await _send(10, [...ownoopLe32(seconds), 0, 0, 0, 0, 0]);
        }
        await _readClock();
      }
      _check(generation);
      if (device.family == DeviceFamily.ownoop4) {
        await _send(63, [0]); // Avoid the unsolicited high-rate raw stream.
        await _send(26);
        await _send(34);
      }
      await _send(3, [1]);
      if (device.family == DeviceFamily.ownoop5 && deepData) {
        // Explicit opt-in only: these are persistent sensor feature flags.
        for (final flag in Ownoop5Config.enableR22Sequence) {
          _check(generation);
          await transport.write(Ownoop5Config.frame(flag, ++_seq & 255));
          await Future<void>.delayed(const Duration(milliseconds: 60));
        }
      }
      // Developer experiment: ENABLE_OPTICAL_DATA (107) with [rev 1, on/off],
      // the official app's documented start of PPG collection. On its own, no
      // reboot. Sent before the history request so this session already
      // carries any new optical records.
      if (device.family == DeviceFamily.ownoop5 &&
          optical != null &&
          !opticalLater) {
        log('[Ownoop] optical data ${optical ? 'on' : 'off'} (command 107)');
        await _send(107, [1, optical ? 1 : 0]);
        await Future<void>.delayed(const Duration(milliseconds: 60));
      }
      // Developer experiment: SEND_OPTICAL_DATA_STREAM (108), the app's live
      // optical path, distinct from 107's session storage. Live frames may
      // arrive as realtime packets (type 43), not history; those are logged
      // and archived too (see below).
      if (device.family == DeviceFamily.ownoop5 && opticalStream != null) {
        log('[Ownoop] optical stream ${opticalStream ? 'on' : 'off'} (108)');
        await _send(108, [1, opticalStream ? 1 : 0]);
        await Future<void>.delayed(const Duration(milliseconds: 60));
      }
      // Developer experiment, read-only: GET_AFE_CONFIG (62), setting 1 of
      // channels 1–6. Body is three u32 LE: channel, setting, 0. It reads,
      // never writes; the strap's answer is logged raw by _logReply. No
      // frequency meaning is assumed for any returned value.
      if (device.family == DeviceFamily.ownoop5 && readAfe) {
        // Setting 1 is the per-channel LED drive / gain. Read settings 1–4 of
        // each channel, read-only, to see whether another setting is the
        // sample rate; no value is assumed to be a frequency.
        log('[Ownoop] reading AFE config, channels 1-6, settings 1-4 (62)');
        for (var channel = 1; channel <= 6; channel++) {
          for (var setting = 1; setting <= 4; setting++) {
            _check(generation);
            await _send(62, [
              ...ownoopLe32(channel),
              ...ownoopLe32(setting),
              0,
              0,
              0,
              0,
            ]);
            await Future<void>.delayed(const Duration(milliseconds: 100));
          }
        }
      }
      if (device.family == DeviceFamily.ownoop5 && r22 != null) {
        log('[Ownoop] raw-data switches to ${String.fromCharCode(r22)}');
        for (final flag in Ownoop5Config.enableR22Sequence) {
          if (!flag.name.startsWith('enable_r22')) continue;
          _check(generation);
          await transport.write(
            Ownoop5Config.frame(Ownoop5Flag(flag.name, r22), ++_seq & 255),
          );
          await Future<void>.delayed(const Duration(milliseconds: 60));
        }
      }
      _check(generation);
      _active = true;
      _emit(phase: OwnoopPhase.syncing);
      if (_liveOnly) {
        log('[Ownoop] live heart rate first; history at the next sync');
        _emit(phase: OwnoopPhase.complete);
      } else {
        log('[Ownoop] requesting history');
        _armIdle();
        await _send(22);
        await _complete!.future;
        _check(generation);
        if (opticalLater) {
          final check = ownoopWindowCheck(
            _seconds,
            now: _clock(),
            explain: (detail) => log('[Ownoop] window check: $detail'),
          );
          _windowCheck = check;
          if (check == OwnoopWindowCheck.go) {
            log('[Ownoop] optical data on (command 107)');
            await _send(107, [1, 1]);
            await Future<void>.delayed(const Duration(milliseconds: 60));
          } else {
            log('[Ownoop] optical data left off: ${check.name}');
          }
        }
        _emit(phase: OwnoopPhase.complete, lastSync: _clock());
      }
      _logChunks();
      log(
        '[Ownoop] done: ${state.chunks} chunks, ${state.frames} frames '
        '${discard ? 'discarded' : 'saved, ${state.samples} heart-rate samples'}'
        '${state.battery == null ? '' : ', battery ${state.battery}%'}',
      );
      // Live: the connection stays, the realtime heart rate (on since the
      // start of the sync) keeps coming until the recording ends.
      if (_live case final live?) {
        // No history arrives any more: nothing may re-arm the idle timeout.
        _active = false;
        _idle?.cancel();
        log('[Ownoop] live heart rate on');
        await live.future;
        _check(generation);
        await _send(3, [0]);
        log('[Ownoop] live heart rate off');
      }
    } catch (error) {
      _fail(error);
      rethrow;
    } finally {
      _active = false;
      _idle?.cancel();
      await _subscription?.cancel();
      _subscription = null;
      try {
        await transport.close();
        await _queue;
      } finally {
        _chunk.clear();
        _chunkBytes = 0;
        if (_stored) onStored?.call();
      }
    }
  }

  void _armIdle() {
    _idle?.cancel();
    _idle = Timer(
      idleTimeout,
      () => _fail(TimeoutException('Ownoop history paused')),
    );
  }

  Future<void> _receive(OwnoopNotification notification) async {
    if (notification.channel == 'heart') {
      final heart = H10HeartRatePacket.decode(notification.bytes);
      if (heart.bpm >= 20 && heart.bpm <= 250) {
        _emit(heartRate: heart.bpm, rrMs: heart.rrMs);
      }
      return;
    }
    if (notification.channel == 'battery') {
      if (notification.bytes.length == 1 && notification.bytes.single <= 100) {
        _emit(battery: notification.bytes.single);
      }
      return;
    }
    // The strap's memory-fault channel is the strap's own diagnostics, not
    // sensor history and not an Ownoop protocol stream. Keep it out of the
    // history reassembler and its end-of-chunk completeness check; log a
    // little, once, so it is not lost silently.
    if (notification.channel ==
        _device!.family.memFaultCharacteristicUuidString) {
      if (!_memFaultLogged) {
        _memFaultLogged = true;
        final head = notification.bytes
            .take(16)
            .map((x) => x.toRadixString(16).padLeft(2, '0'));
        log(
          '[Ownoop] memory-fault channel: ${notification.bytes.length} bytes, '
          '${head.join(' ')} (ignored)',
        );
      }
      return;
    }
    final assembler = _assemblers.putIfAbsent(
      notification.channel,
      () => OwnoopReassembler(_device!.family),
    );
    final rejected = assembler.rejectedFrames;
    final frames = assembler.feed(notification.bytes);
    if (assembler.rejectedFrames != rejected) {
      // The fragment that tripped the reassembler: its first bytes name the
      // record type and version, so a repeated failure is identifiable.
      final b = notification.bytes;
      final head = b.take(12).map((x) => x.toRadixString(16).padLeft(2, '0'));
      log(
        '[Ownoop] rejected frame on ${notification.channel}: ${b.length} bytes, '
        '${head.join(' ')}${b.length > 12 ? ' …' : ''}',
      );
      throw const FormatException(
        'Corrupt Ownoop stream; history not acknowledged',
      );
    }
    for (final frame in frames) {
      if (_failure != null || _disposed) return;
      final packet = OwnoopPacket.decode(frame, _device!.family);
      if (packet.isResponse) _logReply(packet);
      if (packet.type == 50) _logConsole(packet);
      if (packet.batteryPercent case final int battery) _emit(battery: battery);
      if (packet.clockSeconds case final int seconds) {
        _deviceClock = seconds;
        _clockAt = _clock();
        if (_clockReply case final reply? when !reply.isCompleted) {
          reply.complete(seconds);
        }
      }
      if (packet.type == 40) {
        final record = packet.sensor(
          now: _clock(),
          clockSeconds: _deviceClock,
          clockAt: _clockAt,
        );
        if (record?.heartRate case final int heart) {
          _emit(
            heartRate: heart,
            rrMs: record!.rrMs.map((r) => r.toDouble()).toList(),
          );
        }
      }
      // Realtime raw (43) is the live optical path (command 108). Keep it with
      // the chunk so it is saved; it carries no history end.
      if (!_active || !(packet.isOffload || packet.type == 43)) continue;
      _armIdle();
      if (packet.type == 47 && packet.sequence == 18) {
        _seconds.add(packet.bytes);
        if (_seconds.length > 4000) _seconds.removeRange(0, 1000);
      }
      _chunk.add(packet);
      _chunkBytes += frame.length;
      if (_chunkBytes > 16 * 1024 * 1024) {
        throw StateError('Ownoop chunk exceeds memory limit; no ACK sent');
      }
      if (packet.isMetadata && packet.code == 2) {
        if (_assemblers.values.any((a) => a.hasPendingBytes)) {
          throw const FormatException(
            'Incomplete Ownoop notification at chunk end',
          );
        }
        final endData = packet.historyEndData;
        if (endData == null) {
          throw const FormatException('Truncated Ownoop history boundary');
        }
        await _saveChunk();
        if (!_active || _failure != null || _disposed) return;
        await _send(23, [1, ...endData]);
        _emit(chunks: state.chunks + 1);
      } else if (packet.isMetadata && packet.code == 3) {
        if (_assemblers.values.any((a) => a.hasPendingBytes)) {
          throw const FormatException(
            'Incomplete Ownoop notification at history end',
          );
        }
        await _saveChunk();
        if (!_active || _failure != null || _disposed) return;
        _active = false;
        _idle?.cancel();
        if (!_complete!.isCompleted) _complete!.complete();
      }
    }
  }

  /// What the strap answered: on an Ownoop 5 the request's sequence and a
  /// result (0 failure, 1 success, 2 pending, 3 unsupported) come first;
  /// the hello's final answer carries the firmware version.
  void _logReply(OwnoopPacket packet) {
    final p = packet.payload;
    if (packet.family != DeviceFamily.ownoop5 || p.length < 2) {
      log('[Ownoop] reply to ${packet.code}');
      return;
    }
    final result = switch (p[1]) {
      0 => 'failure',
      1 => 'success',
      2 => 'pending',
      3 => 'unsupported',
      final other => 'result $other',
    };
    var detail = '';
    if (packet.code == 145 && p[1] == 1 && p.length >= 2 + 98) {
      final v = p.sublist(2 + 91, 2 + 98);
      detail = ', firmware ${v[0]}.${v[1]}.${v[2]}.${ownoopU32(v, 3)}';
    }
    if (packet.code == 62) {
      final body = p.take(40).map((x) => x.toRadixString(16).padLeft(2, '0'));
      detail = ', body ${body.join(' ')}';
    }
    // The strap acknowledges each history chunk (23): counted in the chunk
    // summary, logged only when it did not succeed.
    if (packet.code == 23 && p[1] == 1) {
      _run.acks++;
      return;
    }
    log('[Ownoop] reply to ${packet.code} (request ${p[0]}): $result$detail');
  }

  /// The strap's log, in pieces of a line each; its sensor and command
  /// lines go to the app's log. Text starts after a 13-byte header.
  void _logConsole(OwnoopPacket packet) {
    if (packet.family != DeviceFamily.ownoop5) return;
    final b = packet.bytes;
    const start = 21;
    if (b.length <= start + 4) return;
    var text = b.sublist(start, b.length - 4);
    final nul = text.indexOf(0);
    if (nul >= 0) text = text.sublist(0, nul);
    final lines = (_console + String.fromCharCodes(text)).split('\n');
    _console = lines.removeLast();
    if (_console.length > 2000) _console = '';
    for (final line in lines) {
      final at = line.indexOf(RegExp(r'(SENSORS|BLE_CMD):'));
      if (at >= 0) log('[Ownoop] strap: ${line.substring(at).trim()}');
    }
  }

  Future<void> _saveChunk() async {
    _idle?.cancel();
    final packets = List<OwnoopPacket>.unmodifiable(_chunk);
    final samples = _discard ? 0 : await sink.save(_device!, packets, _clock());
    if (!_discard && packets.isNotEmpty) _stored = true;
    _chunk.clear();
    _chunkBytes = 0;
    if (!_active || _failure != null || _disposed) return;
    // History records (type 47) by version: the extra data shows as v20/v21.
    final types = <String, int>{};
    var v20values = 0;
    final opticalCounts = <String, int>{};
    int? firstOpticalSecond, lastOpticalSecond;
    for (final p in packets) {
      final key = p.type == 47 ? '47v${p.sequence}' : '${p.type}';
      types[key] = (types[key] ?? 0) + 1;
      // Each R20 block's count applies to EACH of its two physical slots.
      // Counts and strap time distinguish populated block 0 from old history;
      // total scalar values across frames do not establish a sampling rate.
      if (_device!.family == DeviceFamily.ownoop5 &&
          (p.type == 47 || p.type == 43) &&
          p.sequence == 20 &&
          p.bytes.length == 2140) {
        final counts = [
          for (var blk = 0; blk < 5; blk++) p.bytes[26 + blk * 422],
        ];
        final pattern =
            '${p.type == 47 ? 'history' : 'live'}[${counts.join(',')}]';
        opticalCounts[pattern] = (opticalCounts[pattern] ?? 0) + 1;
        v20values += 2 * counts.reduce((a, b) => a + b);
        final second = ownoopU32(p.bytes, 15);
        if (firstOpticalSecond == null || second < firstOpticalSecond) {
          firstOpticalSecond = second;
        }
        if (lastOpticalSecond == null || second > lastOpticalSecond) {
          lastOpticalSecond = second;
        }
      }
    }
    _logCoverage(packets);
    _run.chunks++;
    _run.frames += packets.length;
    _run.samples += samples;
    _run.v20values += v20values;
    types.forEach((k, v) => _run.types[k] = (_run.types[k] ?? 0) + v);
    opticalCounts.forEach(
      (k, v) => _run.patterns[k] = (_run.patterns[k] ?? 0) + v,
    );
    if (firstOpticalSecond case final f?
        when _run.firstOptical == null || f < _run.firstOptical!) {
      _run.firstOptical = f;
    }
    if (lastOpticalSecond case final l?
        when _run.lastOptical == null || l > _run.lastOptical!) {
      _run.lastOptical = l;
    }
    // One line for every [_ChunkSummary.every] chunks, not three for each
    // (a night came to 70 chunks and over 200 lines).
    if (_run.chunks >= _ChunkSummary.every) _logChunks();
    _emit(
      frames: state.frames + packets.length,
      samples: state.samples + samples,
    );
    _armIdle();
  }

  /// The strap time this chunk covers, and every stretch in it (or since the
  /// chunk before) in which the strap delivered nothing: tells a strap that
  /// did not record, e.g. off the wrist, from records lost on the way.
  void _logCoverage(List<OwnoopPacket> packets) {
    final now = _clock();
    final records = [
      for (final p in packets)
        if (p.type == 47 || p.type == 40)
          ?p.sensor(now: now, clockSeconds: _deviceClock, clockAt: _clockAt),
    ];
    if (records.isEmpty) return;
    records.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    String t(DateTime d) {
      final l = d.toLocal();
      String two(int v) => v.toString().padLeft(2, '0');
      return '${two(l.month)}-${two(l.day)} ${two(l.hour)}:${two(l.minute)}';
    }

    _run.first ??= records.first.timestamp;
    _run.last = records.last.timestamp;
    _run.records += records.length;
    final before = _lastRecordAt;
    final all = [
      if (before != null)
        OwnoopSensorRecord(timestamp: before, heartRate: null, rrMs: const []),
      ...records,
    ];
    for (final gap in ownoopGaps(all)) {
      log(
        '[Ownoop] no records from ${t(gap.from)} to ${t(gap.to)} '
        '(${gap.to.difference(gap.from).inMinutes} min): the strap sent none',
      );
    }
    _lastRecordAt = records.last.timestamp;
  }

  /// Logs what the chunks since the last line brought, then starts anew:
  /// their frames and heart-rate samples, the strap time they
  /// cover, their record types and optical (R20) blocks, and the strap's
  /// acknowledgements.
  void _logChunks() {
    final r = _run;
    if (r.chunks == 0) return;
    String t(DateTime d) {
      final l = d.toLocal();
      String two(int v) => v.toString().padLeft(2, '0');
      return '${two(l.month)}-${two(l.day)} ${two(l.hour)}:${two(l.minute)}';
    }

    String utc(int seconds) => DateTime.fromMillisecondsSinceEpoch(
      seconds * 1000,
      isUtc: true,
    ).toIso8601String();
    log(
      '[Ownoop] history: ${r.frames} frames '
      '${_discard ? 'discarded' : 'saved, ${r.samples} heart-rate samples'}'
      '${r.first == null ? '' : ', covers ${t(r.first!)} to ${t(r.last!)} (${r.records} records)'}'
      ', ${r.acks} acknowledged'
      ' (types ${r.types.entries.map((e) => '${e.key}×${e.value}').join(' ')}'
      '${r.patterns.isEmpty ? '' : ', R20 scalar values ${r.v20values}'})',
    );
    if (r.patterns.isNotEmpty) {
      log(
        '[Ownoop] R20 per-slot counts: '
        '${r.patterns.entries.take(4).map((e) => '${e.key}×${e.value}').join(' ')}'
        '${r.patterns.length > 4 ? ' (${r.patterns.length} patterns total)' : ''}'
        ' · strap UTC ${utc(r.firstOptical!)} to ${utc(r.lastOptical!)}',
      );
    }
    _run = _ChunkSummary();
  }

  void _fail(Object error) {
    if (_failure != null) return;
    _failure = error;
    // A cancel with no session running is not news.
    if (_operation != null) log('[Ownoop] stopped: $error');
    _active = false;
    _idle?.cancel();
    _emit(phase: OwnoopPhase.failed);
    if (_complete case final done? when !done.isCompleted) {
      done.completeError(error);
    }
    // A lost connection ends the live session it carried (not one waiting
    // for this sync to end).
    if (_live case final live? when !live.isCompleted) live.complete();
    // Close promptly even if a transport operation is awaiting its own timeout.
    transport.close().catchError((Object _) {}).ignore();
  }

  Future<void> cancel() async {
    _generation++;
    _fail(StateError('Ownoop sync cancelled'));
    await transport.close();
    try {
      await _operation;
    } catch (_) {
      /* Caller receives its own failure. */
    }
    _emit(phase: OwnoopPhase.idle);
  }

  Future<void> dispose() async {
    _disposed = true;
    await cancel();
    await _states.close();
  }
}

/// What a run of history chunks brought, for one log line.
class _ChunkSummary {
  /// Chunks to a line.
  static const every = 20;

  int chunks = 0, frames = 0, samples = 0, records = 0, acks = 0;
  int v20values = 0;
  DateTime? first, last;
  int? firstOptical, lastOptical;
  final types = <String, int>{};
  final patterns = <String, int>{};
}
