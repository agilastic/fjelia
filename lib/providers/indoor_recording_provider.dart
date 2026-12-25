import 'package:fjelia_core/services/btwop_protocol.dart' show BtwopDevice;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../db/database.dart' show ActivityRecord, TrainingSession;

import 'package:fjelia_core/models/concept2.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_core/models/ftms.dart';
import 'package:fjelia_core/models/indoor_recording.dart';
import 'package:fjelia_core/models/activity_location.dart';
import 'package:fjelia_core/models/rowing_stroke_average.dart';
import 'package:fjelia_core/services/auto_pause.dart';

import '../services/belt_speed_camera.dart';
import '../services/ftms_device_service.dart';
import '../services/btwop_heart_rate_source.dart';
import 'btwop_provider.dart' show btwopPairedProvider, btwopServiceProvider;
import '../services/indoor_fit_export.dart';
import '../services/indoor_recording_service.dart';
import '../services/training_ble.dart';
import '../services/activity_background.dart';
import 'activity_background_provider.dart';
import 'belt_speed_provider.dart';
import '../theme/activity_colors.dart';
import 'database_provider.dart';
import 'day_data_provider.dart';
import 'ecg_provider.dart';
import 'hrv_reminder_provider.dart' show hrvCaptureActiveProvider;
import 'hr_zones_provider.dart';
import 'hrv_training_provider.dart';
import 'planner_providers.dart';
import 'sync_provider.dart';

export 'package:fjelia_core/models/ftms.dart';
export 'package:fjelia_core/models/indoor_recording.dart';
export 'package:fjelia_core/models/rowing_stroke_average.dart';

export '../services/training_ble.dart' show TrainingDevice;

final indoorStorageProvider = Provider(
  (ref) => IndoorRecordingService(
    ref.watch(databaseProvider),
    journals: () async => Directory(
      '${(await getApplicationSupportDirectory()).path}/recordings',
    ),
  ),
);
final indoorPendingProvider = StreamProvider(
  (ref) => ref.watch(indoorStorageProvider).watchPending(),
);
final manualRecordingPendingProvider = StreamProvider(
  (ref) => ref.watch(indoorStorageProvider).watchPending(manual: true),
);
final ftmsDeviceFactoryProvider = Provider<FtmsDeviceService Function()>(
  (ref) => FtmsDeviceService.new,
);

/// An activity's heart-rate sensor: a standard Bluetooth one, or the Btwop
/// strap live when it is the chosen device.
final indoorHeartRateFactoryProvider =
    Provider<IndoorHeartRateService Function()>(
      (ref) =>
          () => RoutingHeartRateService(
            strap: () => ref.read(btwopPairedProvider.future),
            service: () => ref.read(btwopServiceProvider.future),
          ),
    );
final indoorPairedProvider = FutureProvider((ref) async {
  final raw = await const FlutterSecureStorage().read(key: 'ftms_equipment_v1');
  if (raw == null) return null;
  try {
    return TrainingDevice.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});
final indoorActionsProvider = Provider(IndoorActions.new);
final indoorHeartRatePairedProvider = FutureProvider((ref) async {
  final raw = await const FlutterSecureStorage().read(
    key: 'ftms_heart_rate_v1',
  );
  if (raw == null) return null;
  try {
    return TrainingDevice.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
});

/// The laps taken while Fjelia recorded the activity; they stay with the
/// recording.
final recordedLapsProvider = FutureProvider.autoDispose
    .family<List<RecordedLap>, String>(
      (ref, id) async =>
          (await ref.watch(indoorStorageProvider).load(id))?.laps ?? const [],
    );

class IndoorActions {
  IndoorActions(this.ref);
  final Ref ref;
  Future<List<TrainingDevice>> scanEquipment() => scanTrainingDevices(
    // A Concept2 PM5 advertises its own service, with or without FTMS.
    serviceUuids: ['1826', '1814', concept2DiscoveryService],
  );

  Future<List<TrainingDevice>> scanAllEquipment() => scanTrainingDevices();

  /// The heart-rate sensors in reach, and the paired Btwop strap first.
  Future<List<TrainingDevice>> scanHeartRate() async {
    BtwopDevice? strap;
    try {
      strap = await ref.read(btwopPairedProvider.future);
    } catch (_) {
      // Without the strap's service it is simply not offered.
    }
    final sensors = await scanTrainingDevices(serviceUuid: '180d');
    return [if (strap != null) btwopHeartRateDevice(strap), ...sensors];
  }

  Future<void> remember(TrainingDevice device) async {
    await const FlutterSecureStorage().write(
      key: 'ftms_equipment_v1',
      value: jsonEncode(device.toJson()),
    );
    ref.invalidate(indoorPairedProvider);
  }

  Future<void> forgetEquipment() async {
    if (ref.read(indoorRecorderProvider).active) {
      throw StateError('Finish the recording before forgetting this machine.');
    }
    await ref.read(indoorRecorderProvider.notifier).disconnectIdle();
    await const FlutterSecureStorage().delete(key: 'ftms_equipment_v1');
    ref.invalidate(indoorPairedProvider);
  }

  /// The activity a recording was saved as; null once deleted.
  Future<ActivityRecord?> savedActivity(String id) =>
      ref.read(databaseProvider).getActivityById(id);

  Future<String> exportFit(String id) async {
    final capture = await ref.read(indoorStorageProvider).load(id);
    if (capture == null) {
      throw StateError('This indoor recording no longer exists.');
    }
    final bp = await ref.read(indoorStorageProvider).bloodPressure(capture);
    final bytes = indoorFit(capture, bloodPressure: bp);
    final dir = await getTemporaryDirectory();
    final file = await File('${dir.path}/fjelia_$id.fit')
        .writeAsBytes(bytes, flush: true);
    return file.path;
  }
}

enum IndoorPhase {
  idle,
  connecting,
  ready,
  starting,
  recording,
  paused,
  saving,
  saved,
}

class IndoorRecorderState {
  const IndoorRecorderState({
    this.phase = IndoorPhase.idle,
    this.device,
    this.machine,
    this.connected = false,
    this.capture,
    this.live = const {},
    this.rowing = const RowingLiveMetrics(),
    this.error,
    this.heartRateDevice,
    this.heartRateConnected = false,
    this.preferExternal = false,
    this.authorized = false,
    this.automaticPower = false,
    this.ranges = const {},
    this.reconnecting = false,
    this.camera,
    this.autoPaused = false,
  });
  final IndoorPhase phase;
  final TrainingDevice? device, heartRateDevice;
  final FtmsMachine? machine;
  final bool connected,
      heartRateConnected,
      preferExternal,
      authorized,
      automaticPower,
      reconnecting;
  final IndoorCapture? capture;

  /// Still recording, but the athlete stands still: time and distance wait.
  final bool autoPaused;
  final Map<String, num> live;

  /// The iPhone camera's last reading, when it measures the treadmill's
  /// speed; null without it.
  final BeltSpeedReading? camera;
  final RowingLiveMetrics rowing;
  final Map<FtmsTarget, FtmsRange> ranges;
  final String? error;
  bool get active =>
      phase == IndoorPhase.starting ||
      phase == IndoorPhase.recording ||
      phase == IndoorPhase.paused ||
      phase == IndoorPhase.saving;
}

final indoorRecorderProvider =
    StateNotifierProvider<IndoorRecorder, IndoorRecorderState>(
      IndoorRecorder.new,
    );

class IndoorRecorder extends StateNotifier<IndoorRecorderState>
    with WidgetsBindingObserver {
  IndoorRecorder(this.ref) : super(const IndoorRecorderState()) {
    _background = ref.read(activityBackgroundProvider);
    _locations = _background.locations.listen((fix) {
      if (state.phase == IndoorPhase.recording) _observeStanding(fix);
      if (_capture?.ingestLocation(
            fix,
            DateTime.now().toUtc(),
            recording: state.phase == IndoorPhase.recording && !_autoPaused,
          ) ??
          false) {
        unawaited(_tick());
      }
    });
    _backgroundErrors = _background.errors.listen(
      (error) => _publish(error: error),
    );
    _backgroundActions = _background.actions.listen((action) {
      if (!state.active) return;
      if (state.phase == IndoorPhase.starting &&
          {'pause', 'stop'}.contains(action)) {
        unawaited(discard());
        return;
      }
      if (action == 'stop') unawaited(finish());
      if (action == 'pause' || action == 'interrupted') unawaited(pause());
    });
    WidgetsBinding.instance.addObserver(this);
  }
  final Ref ref;
  late final ActivityBackground _background;
  StreamSubscription<dynamic>? _locations;
  StreamSubscription<String>? _backgroundActions, _backgroundErrors;
  FtmsDeviceService? _machine;
  IndoorHeartRateService? _heartRate;
  StreamSubscription<Map<String, num>>? _measurements;
  StreamSubscription<String>? _status;
  StreamSubscription<dynamic>? _hrPackets;
  IndoorCapture? _capture;
  final _clock = Stopwatch();
  int _baseMs = 0, _generation = 0, _lastCheckpoint = 0;
  int? _nativeStartedMs;
  bool _tickBusy = false;
  DateTime? _lastTickAt;
  Timer? _ticker;
  Future<void> _writes = Future.value();
  Future<void>? _pausing;
  Future<String?>? _finishing;

  /// The auto-pause of an outdoor recording; null without it.
  AutoPause? _auto;
  bool _autoPaused = false;
  Future<void> _autoChange = Future.value();

  /// How long a paused recording keeps the app running with the phone
  /// locked: a long rest in an ultra, not a pause forgotten for days.
  static const _awakeFor = Duration(hours: 4);
  Timer? _awake;
  bool _reconnecting = false, _autoBusy = false;
  int? _lastPowerStep;
  Object? _writeError;
  static const _notSaved =
      'Could not save a recording checkpoint. Pause and try saving again.';
  Map<String, num> _equipmentLive = {};

  /// The iPhone camera measuring a treadmill run's speed.
  StreamSubscription<BeltSpeedReading>? _beltSpeed;
  BeltSpeedReading? _camera;
  bool _cameraOn = false;

  /// The treadmill's incline in percent as entered by hand, for a run the
  /// phone records: no machine reports it.
  double? get manualIncline => _manualIncline;
  double? _manualIncline;
  final _equipmentTimes = <String, DateTime>{};
  bool _foreground = true;
  ProviderSubscription<EcgRecorderState>? _activityEcgSubscription;
  EcgRecorder? _activityEcg;
  bool _ownsActivityEcg = false;
  ({int bpm, DateTime at, bool? contact})? _lastExternal;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _foreground = false;
      // Leaving the UI relinquishes machine control, never recording.
      manualOverride();
      if (this.state.active) _checkpoint(this.state.phase.name);
    }
    if (state == AppLifecycleState.resumed) {
      _foreground = true;
      unawaited(_tick(force: true));
    }
  }

  void newRecording() {
    if (state.phase != IndoorPhase.saved) return;
    _capture = null;
    _baseMs = 0;
    _equipmentLive = {};
    _equipmentTimes.clear();
    state = const IndoorRecorderState();
    _lastExternal = null;
  }

  Future<void> disconnectIdle() async {
    if (state.active) return;
    ++_generation;
    await _closeDevices();
    if (!mounted) return;
    _capture = null;
    _equipmentLive = {};
    _equipmentTimes.clear();
    _lastExternal = null;
    state = const IndoorRecorderState();
  }

  void _publish({
    IndoorPhase? phase,
    bool? connected,
    String? error,
    TrainingDevice? device,
    TrainingDevice? heartRate,
    bool? hrConnected,
    bool? preferExternal,
    bool? automaticPower,
  }) {
    _publishLater?.cancel();
    _publishLater = null;
    _sincePublished
      ..reset()
      ..start();
    final at = DateTime.now().toUtc();
    final live = _capture?.live(at) ?? _freshEquipment(at);
    if (_capture == null && (preferExternal ?? state.preferExternal)) {
      live.remove('hr');
      final external = _lastExternal;
      if (external != null &&
          external.contact != false &&
          at.difference(external.at).inMilliseconds <= 5000) {
        live['hr'] = external.bpm;
        live['hr_source'] = 1;
      }
    }
    state = IndoorRecorderState(
      phase: phase ?? state.phase,
      device: device ?? state.device,
      machine: _machine?.machine ?? _capture?.machine ?? state.machine,
      connected: connected ?? state.connected,
      capture: _capture,
      live: Map.unmodifiable(live),
      rowing: _capture?.rowing.live(at) ?? const RowingLiveMetrics(),
      error: error,
      heartRateDevice: heartRate ?? state.heartRateDevice,
      heartRateConnected: hrConnected ?? state.heartRateConnected,
      camera: _camera,
      preferExternal:
          preferExternal ??
          _capture?.preferExternalHeartRate ??
          state.preferExternal,
      authorized: _machine?.authorized ?? false,
      ranges: Map.unmodifiable(_machine?.ranges ?? {}),
      automaticPower: automaticPower ?? state.automaticPower,
      reconnecting: _reconnecting,
      autoPaused: _autoPaused,
    );
  }

  final _sincePublished = Stopwatch();
  Timer? _publishLater;

  /// A machine's packet: shown at most twice a second. A rowing monitor
  /// sends many, and each redrew the whole recording screen, for an hour on
  /// end. The newest of those in between follows.
  void _publishLive() {
    const every = Duration(milliseconds: 500);
    final wait = every - _sincePublished.elapsed;
    if (!_sincePublished.isRunning || wait <= Duration.zero) {
      _publish();
    } else {
      _publishLater ??= Timer(wait, () {
        if (mounted) _publish();
      });
    }
  }

  Map<String, num> _freshEquipment(DateTime at) => {
    for (final e in _equipmentLive.entries)
      if (_equipmentTimes[e.key] != null &&
          at.difference(_equipmentTimes[e.key]!).inMilliseconds <= 5000)
        e.key: e.value,
  };

  Future<void> connect(TrainingDevice device, {FtmsMachine? preferred}) async {
    if (state.phase == IndoorPhase.connecting ||
        state.phase == IndoorPhase.saving) {
      return;
    }
    if (state.active && _capture?.device.id != device.id) {
      throw StateError('Finish this recording before changing equipment.');
    }
    final generation = ++_generation;
    final phase = state.active ? state.phase : IndoorPhase.ready;
    _publish(
      phase: IndoorPhase.connecting,
      connected: false,
      device: device,
      automaticPower: false,
    );
    try {
      await _measurements?.cancel();
      await _status?.cancel();
      await _machine?.dispose();
      final service = ref.read(ftmsDeviceFactoryProvider)();
      _machine = service;
      _measurements = service.measurements.listen((m) {
        final now = DateTime.now().toUtc();
        _equipmentLive = {..._equipmentLive, ...m};
        for (final key in m.keys) {
          _equipmentTimes[key] = now;
        }
        _capture?.ingest(
          m,
          now,
          recording: state.phase == IndoorPhase.recording,
        );
        unawaited(_tick());
        _publishLive();
      });
      _status = service.status.listen((status) {
        if (status == 'disconnected') {
          unawaited(_disconnected());
        } else if (status == 'manual') {
          _publish(automaticPower: false);
        } else if (status == 'invalid_packet') {
          _publish(
            error: 'A machine packet was invalid. Waiting for fresh data.',
          );
        }
      });
      await service.connect(device, preferred: preferred ?? _capture?.machine);
      if (generation != _generation) {
        await service.dispose();
        return;
      }
      _capture?.clearContinuity();
      _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
      _publish(phase: phase, connected: true, device: device);
      _sensorLost();
      await ref.read(indoorActionsProvider).remember(device);
    } catch (e) {
      if (generation != _generation) return;
      if (_capture != null && phase == IndoorPhase.recording) {
        _clock.stop();
        _baseMs += _clock.elapsedMilliseconds;
        _clock.reset();
        _capture!.elapsedMs = _baseMs;
      }
      _publish(
        phase:
            _capture != null &&
                (phase == IndoorPhase.recording || phase == IndoorPhase.paused)
            ? IndoorPhase.paused
            : IndoorPhase.idle,
        connected: false,
        error: e.toString(),
      );
    }
  }

  /// Records the connected machine. With [ecgDevice] an H10 records the ECG
  /// alongside, as in a phone-recorded activity; [includeBloodPressure] links
  /// the cuff readings taken during the session.
  /// [activityType] is the sport the athlete chose when it is not the
  /// machine's own, such as Nordic skiing on a Concept2 SkiErg.
  Future<void> start({
    TrainingSession? session,
    String? activityType,
    TrainingDevice? ecgDevice,
    bool includeBloodPressure = false,
    int? autoLapMeters,
    bool spokenSplits = false,
  }) async {
    if (state.phase != IndoorPhase.ready ||
        !state.connected ||
        _machine?.machine == null) {
      return;
    }
    if (!_foreground) return;
    if (ref.read(deviceRecordingOwnerProvider) != null ||
        ref.read(hrvCaptureActiveProvider)) {
      throw StateError('Finish the other device recording first.');
    }
    ref.read(deviceRecordingOwnerProvider.notifier).state = 'indoor';
    final generation = _generation;
    _publish(phase: IndoorPhase.starting);
    try {
      if (session != null &&
          activityKind(session.sport) !=
              activityKind(
                activityType ??
                    _machine!.activityTypeOverride ??
                    _machine!.machine!.activityType,
              )) {
        throw StateError('Connect equipment that matches the planned sport.');
      }
      final planSteps = await _planSteps(session);
      if (!_foreground) {
        throw StateError('Keep Fjelia open to start recording.');
      }
      final now = DateTime.now().toUtc();
      _capture = IndoorCapture(
        id: 'ftms_${const Uuid().v4()}',
        startedAt: now,
        device: state.device!,
        machine: _machine!.machine!,
        dataProtocol: _machine!.concept2
            ? 'concept2'
            : _machine!.runningSpeedOnly
            ? 'rsc'
            : 'ftms',
        activityTypeOverride: activityType ?? _machine!.activityTypeOverride,
        name:
            session?.title ??
            '${(activityType ?? _machine!.activityTypeOverride) == 'nordic_skiing' ? 'SkiErg' : _machine!.machine!.label} (Fjelia)',
        sessionId: session?.id,
        plannedStepsJson: session == null ? null : jsonEncode(planSteps),
        plannedDurationSeconds: session == null
            ? null
            : session.plannedDurationMin * 60,
        steps: indoorSteps(planSteps),
        includeBloodPressure: includeBloodPressure,
        autoLapMeters: autoLapMeters,
        spokenSplits: spokenSplits,
      );
      _capture!.heartRateDevice = ecgDevice ?? state.heartRateDevice;
      _capture!.preferExternalHeartRate =
          ecgDevice != null || state.preferExternal;
      _capture!.ecgDevice = ecgDevice;
      final external = _lastExternal;
      if (external != null) {
        _capture!.externalHeartRate(
          external.bpm,
          external.at,
          contact: external.contact,
        );
      }
      _capture!.event('start', now);
      _baseMs = 0;
      _writeError = null;
      _lastCheckpoint = 0;
      _lastPowerStep = null;
      await ref.read(indoorStorageProvider).checkpoint(_capture!, 'recording');
      if (!_foreground) {
        _publish(phase: IndoorPhase.paused);
        await ref.read(indoorStorageProvider).checkpoint(_capture!, 'paused');
        return;
      }
      await _background.prepare(gps: false, bluetooth: true);
      await _background.start(
        'activity',
        gps: false,
        bluetooth: true,
        name: _capture!.name,
      );
      if (ecgDevice != null) {
        await _startActivityEcg(ecgDevice);
        if (generation != _generation) return;
      }
      if (!await _startClock(generation)) return;
      _capture!.ingest(_freshEquipment(now), now, recording: true);
      _publish(
        phase: IndoorPhase.recording,
        preferExternal: _capture!.preferExternalHeartRate,
      );
    } catch (_) {
      await _stopActivityEcg();
      await _background.stop('activity');
      ref.read(deviceRecordingOwnerProvider.notifier).state = null;
      _publish(
        phase: _capture == null
            ? (state.connected ? IndoorPhase.ready : IndoorPhase.idle)
            : IndoorPhase.paused,
      );
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> _planSteps(
    TrainingSession? session,
  ) async => session == null
      ? const []
      : (await ref.read(trainingPlanServiceProvider).prepareWorkout(session.id))
            .steps;

  /// A phone-recorded activity with optional GPS, ECG and HR. No watch
  /// needed. With a [session] it follows the planned steps and completes it.
  Future<void> startManual({
    required String type,
    required String name,
    TrainingSession? session,
    TrainingDevice? ecgDevice,
    TrainingDevice? heartRateDevice,
    bool recordGps = false,
    bool includeBloodPressure = false,
    bool cameraSpeed = false,
    bool autoPause = false,
    int? autoLapMeters,
    bool spokenSplits = false,
  }) async {
    if (state.active || !_foreground) return;
    if (!{
      'running',
      'walking',
      'cycling',
      'treadmill_running',
    }.contains(type)) {
      throw ArgumentError('Unsupported activity type.');
    }
    if (type == 'treadmill_running' && recordGps) {
      throw ArgumentError('Turn off GPS for an indoor treadmill activity.');
    }
    if (cameraSpeed && type != 'treadmill_running') {
      throw ArgumentError('The camera measures a treadmill only.');
    }
    if (ref.read(deviceRecordingOwnerProvider) != null ||
        ref.read(hrvCaptureActiveProvider)) {
      throw StateError('Finish the other device recording first.');
    }
    final generation = ++_generation;
    ref.read(deviceRecordingOwnerProvider.notifier).state = 'indoor';
    _capture = null;
    _manualIncline = null;
    _equipmentLive = {};
    _equipmentTimes.clear();
    _lastExternal = null;
    _publish(phase: IndoorPhase.starting, connected: false);
    try {
      final planSteps = await _planSteps(session);
      if (generation != _generation) return;
      await _closeDevices();
      if (generation != _generation) return;
      await _background.prepare(
        gps: recordGps,
        bluetooth: ecgDevice != null || heartRateDevice != null,
      );
      if (generation != _generation) return;
      if (!_foreground) {
        throw StateError('Keep Fjelia open until recording starts.');
      }
      await _background.start(
        'activity',
        gps: recordGps,
        everyFix: recordGps && autoPause,
        bluetooth: ecgDevice != null || heartRateDevice != null,
        name: name,
      );
      if (generation != _generation) {
        await _background.stop('activity');
        return;
      }
      final ecgId = ecgDevice == null
          ? null
          : await _startActivityEcg(ecgDevice);
      if (generation != _generation) return;
      if (ecgDevice == null && heartRateDevice != null) {
        await connectHeartRate(heartRateDevice);
      }
      if (generation != _generation) return;
      final now = DateTime.now().toUtc();
      _capture =
          IndoorCapture(
              id: 'manual_${const Uuid().v4()}',
              startedAt: now,
              device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
              machine: type == 'cycling'
                  ? FtmsMachine.bike
                  : FtmsMachine.treadmill,
              dataProtocol: 'manual',
              activityTypeOverride: type,
              name: session?.title ?? name,
              sessionId: session?.id,
              plannedStepsJson: session == null ? null : jsonEncode(planSteps),
              plannedDurationSeconds: session == null
                  ? null
                  : session.plannedDurationMin * 60,
              steps: indoorSteps(planSteps),
              gpsEnabled: recordGps,
              includeBloodPressure: includeBloodPressure,
              autoPause: recordGps && autoPause,
              autoLapMeters: autoLapMeters,
              spokenSplits: spokenSplits,
            )
            ..ecgDevice = ecgDevice
            ..heartRateDevice = ecgDevice ?? heartRateDevice
            ..preferExternalHeartRate =
                ecgDevice != null || heartRateDevice != null;
      if (ecgId != null) _capture!.ecgRecordingIds.add(ecgId);
      final hr = _lastExternal;
      if (hr != null) {
        _capture!.externalHeartRate(hr.bpm, hr.at, contact: hr.contact);
      }
      if (cameraSpeed) {
        await _startCamera();
        if (generation != _generation) return;
        _capture!.event('camera_speed', now);
      }
      _capture!.event('start', now);
      _baseMs = 0;
      _writeError = null;
      _lastCheckpoint = 0;
      await ref.read(indoorStorageProvider).checkpoint(_capture!, 'recording');
      if (generation != _generation) return;
      if (!await _startClock(generation)) return;
      _ticker ??= Timer.periodic(
        const Duration(seconds: 1),
        (_) => unawaited(_tick()),
      );
      _publish(
        phase: IndoorPhase.recording,
        connected: false,
        preferExternal: ecgDevice != null || heartRateDevice != null,
      );
    } catch (_) {
      if (generation != _generation) return;
      await _stopCamera();
      await _stopActivityEcg();
      await _background.stop('activity');
      if (ref.read(deviceRecordingOwnerProvider) == 'indoor') {
        ref.read(deviceRecordingOwnerProvider.notifier).state = null;
      }
      _publish(phase: _capture == null ? IndoorPhase.idle : IndoorPhase.paused);
      rethrow;
    }
  }

  /// The iPhone camera as the treadmill's speed: each reading with a speed
  /// goes into the recording as a machine's would, and the distance grows
  /// from it; a reading without one (the belt not seen) adds nothing.
  Future<void> _startCamera() async {
    final camera = ref.read(beltSpeedCameraProvider);
    await _beltSpeed?.cancel();
    var logged = DateTime(0);
    _beltSpeed = camera.readings.listen((r) {
      final now = DateTime.now();
      if (now.difference(logged).inSeconds >= 2 ||
          r.measuring != _camera?.measuring) {
        logged = now;
        log(
          '[Camera] ${r.state} speed=${r.speed?.toStringAsFixed(2)} '
          'held=${r.held} ${r.details}',
        );
      }
      _camera = r;
      final speed = r.speed;
      if (speed != null && speed >= 0) {
        // With the incline, the distance it adds also climbs.
        _capture?.ingest(
          {'spd': speed, 'incline': ?_manualIncline},
          DateTime.now().toUtc(),
          recording: state.phase == IndoorPhase.recording,
        );
      }
      _publish();
    });
    log('[Camera] start');
    try {
      await camera.start();
    } catch (e) {
      log('[Camera] start failed: $e');
      rethrow;
    }
    _cameraOn = true;
  }

  /// Sets the treadmill's incline by hand, −5 to 25 %, for a treadmill run
  /// the phone records; ignored otherwise.
  void setIncline(double percent) {
    final capture = _capture;
    if (capture == null ||
        !capture.isManual ||
        capture.activityType != 'treadmill_running') {
      return;
    }
    _manualIncline = percent.clamp(-5.0, 25.0);
    _ingestIncline(DateTime.now().toUtc());
    _publish();
  }

  void _ingestIncline(DateTime at) {
    final incline = _manualIncline;
    if (incline == null) return;
    _capture?.ingest(
      {'incline': incline},
      at,
      recording: state.phase == IndoorPhase.recording,
    );
  }

  Future<void> _stopCamera() async {
    await _beltSpeed?.cancel();
    _beltSpeed = null;
    _camera = null;
    if (!_cameraOn) return;
    _cameraOn = false;
    log('[Camera] stop');
    await ref.read(beltSpeedCameraProvider).stop();
  }

  Future<String?> _startActivityEcg(TrainingDevice device) async {
    final generation = _generation;
    _activityEcgSubscription?.close();
    final recorder = ref.read(ecgRecorderProvider.notifier);
    _activityEcg = recorder;
    _ownsActivityEcg = true;
    _activityEcgSubscription = ref.listen(ecgRecorderProvider, (_, current) {
      if (!_ownsActivityEcg || !mounted) return;
      if (current.heartRate != null && current.heartRateAt != null) {
        _lastExternal = (
          bpm: current.heartRate!,
          at: current.heartRateAt!,
          contact: current.contact,
        );
        _capture?.externalHeartRate(
          current.heartRate!,
          current.heartRateAt!,
          contact: current.contact,
        );
        if (current.phase == EcgPhase.recording) _sensorTries = 0;
      }
      _publish(
        hrConnected: current.phase == EcgPhase.recording,
        error: current.error,
      );
      if (!current.active) _sensorLost();
      unawaited(_tick());
    });
    await recorder.start(device, parentOwner: 'indoor');
    if (generation != _generation) return null;
    final current = ref.read(ecgRecorderProvider);
    if (current.phase != EcgPhase.recording) {
      throw StateError(current.error ?? 'The ECG recording could not start.');
    }
    final id = current.recordingId;
    if (id != null &&
        _capture != null &&
        !_capture!.ecgRecordingIds.contains(id)) {
      _capture!.ecgRecordingIds.add(id);
    }
    return id;
  }

  Future<void> _stopActivityEcg() async {
    if (!_ownsActivityEcg) return;
    _ownsActivityEcg = false;
    _activityEcgSubscription?.close();
    _activityEcgSubscription = null;
    final recorder = _activityEcg;
    _activityEcg = null;
    await recorder?.stop();
    _lastExternal = null;
    if (mounted) _publish(hrConnected: false);
  }

  Future<void> restartActivityEcg() async {
    final capture = _capture;
    if (capture == null ||
        capture.ecgDevice == null ||
        state.phase != IndoorPhase.recording) {
      return;
    }
    _sensorRetry?.cancel();
    _sensorRetry = null;
    try {
      await _stopActivityEcg();
      // Paused meanwhile: going on brings it back.
      if (_capture != capture || state.phase != IndoorPhase.recording) return;
      await _startActivityEcg(capture.ecgDevice!);
      _checkpoint('recording');
    } finally {
      _sensorLost();
    }
  }

  /// How long to wait before each new try for a lost sensor; the last one
  /// repeats until the recording ends or the sensor is back.
  static const _sensorWaits = [2, 5, 10, 20, 30];
  Timer? _sensorRetry;
  int _sensorTries = 0;
  bool _sensorBusy = false;

  bool get _sensorMissing {
    final capture = _capture;
    return mounted &&
        capture != null &&
        (capture.ecgDevice ?? capture.heartRateDevice) != null &&
        state.phase == IndoorPhase.recording &&
        !state.heartRateConnected;
  }

  /// The heart rate or ECG sensor of a running recording is gone: it is
  /// connected again by itself, also with the phone locked. It used to stay
  /// away until the athlete saw it (25 Dec 2026). Nothing while it is there.
  void _sensorLost() {
    if (_sensorRetry != null || _sensorBusy || !_sensorMissing) return;
    final wait = _sensorWaits[_sensorTries.clamp(0, _sensorWaits.length - 1)];
    _sensorTries++;
    _sensorRetry = Timer(Duration(seconds: wait), () async {
      _sensorRetry = null;
      await _connectSensor();
    });
  }

  Future<void> _connectSensor() async {
    if (_sensorBusy || !_sensorMissing) return;
    _sensorBusy = true;
    final capture = _capture!;
    try {
      if (capture.ecgDevice != null) {
        await restartActivityEcg();
      } else {
        await connectHeartRate(capture.heartRateDevice!);
      }
    } catch (e) {
      log('[Record] sensor not back yet: ${e.runtimeType}');
    } finally {
      _sensorBusy = false;
    }
    _sensorLost();
  }

  void manualDistance(double? meters) {
    if (_capture?.isManual != true || state.phase != IndoorPhase.paused) {
      throw StateError(
        'Pause the activity before entering its final distance.',
      );
    }
    if (_capture!.gpsEnabled) {
      throw StateError('This activity uses its recorded GPS distance.');
    }
    if (meters != null &&
        (!meters.isFinite || meters < 0 || meters > 1000000)) {
      throw ArgumentError('Check the distance and units.');
    }
    if (meters == null) {
      _capture!.totals.remove('d');
    } else {
      _capture!.totals['d'] = meters;
    }
    _publish();
    _checkpoint('paused');
  }

  /// Standing still pauses an outdoor recording and moving goes on with it;
  /// GPS and sensors stay on, unlike a pause by hand.
  void _observeStanding(ActivityLocation fix) {
    final change = _auto?.observe(fix);
    if (change == null || _pausing != null) return;
    final generation = _generation;
    _autoChange = _autoChange
        .then((_) => _setAutoPaused(change, generation))
        .catchError((Object e) => log('[Record] auto-pause: $e'));
  }

  Future<void> _setAutoPaused(bool on, int generation) async {
    bool gone() =>
        !mounted ||
        generation != _generation ||
        state.phase != IndoorPhase.recording ||
        _capture == null;
    if (gone() || on == _autoPaused) return;
    final now = DateTime.now().toUtc();
    if (on) {
      final elapsed = await _activeMilliseconds();
      if (gone()) return;
      _autoPaused = true;
      _baseMs = elapsed;
      _nativeStartedMs = null;
      _clock
        ..stop()
        ..reset();
      _capture!
        ..snapshot(now, elapsed)
        ..event('pause', now)
        ..clearContinuity();
    } else {
      if (!await _startClock(generation) || gone()) return;
      _capture!.event('resume', now);
      _autoPaused = false;
    }
    _publish();
    _checkpoint('recording');
  }

  /// Ends the lap here.
  void lap() {
    if (state.phase != IndoorPhase.recording ||
        !(_capture?.lap(DateTime.now().toUtc()) ?? false)) {
      return;
    }
    _publish();
    _checkpoint('recording');
  }

  Future<bool> _startClock(int generation) async {
    _auto = _capture?.autoPause == true
        ? _auto ?? AutoPause(_capture!.activityType)
        : null;
    final origin = await _background.monotonicMilliseconds();
    if (!mounted || generation != _generation) return false;
    _nativeStartedMs = origin;
    _clock
      ..reset()
      ..start();
    _lastTickAt = null;
    return true;
  }

  Future<int> _activeMilliseconds() async {
    final base = _baseMs, origin = _nativeStartedMs;
    final fallback = base + _clock.elapsedMilliseconds;
    if (origin == null) return fallback;
    final now = await _background.monotonicMilliseconds();
    return now == null || now < origin ? fallback : base + now - origin;
  }

  Future<void> _tick({bool force = false}) async {
    if (_tickBusy || !mounted) return;
    final now = DateTime.now().toUtc();
    final since = _lastTickAt == null
        ? null
        : now.difference(_lastTickAt!).inMilliseconds;
    if (!force && since != null && since >= 0 && since < 1000) return;
    _lastTickAt = now;
    _tickBusy = true;
    final generation = _generation;
    try {
      final capture = _capture;
      if (state.phase == IndoorPhase.recording &&
          capture != null &&
          !_autoPaused) {
        final elapsed = await _activeMilliseconds();
        if (!mounted ||
            generation != _generation ||
            _autoPaused ||
            state.phase != IndoorPhase.recording) {
          return;
        }
        // Kept fresh, so every sample carries it.
        _ingestIncline(DateTime.now().toUtc());
        capture.snapshot(DateTime.now().toUtc(), elapsed);
        if (capture.elapsedMs - _lastCheckpoint >= 5000) {
          _lastCheckpoint = capture.elapsedMs;
          _checkpoint('recording', progress: true);
        }
        if (state.automaticPower &&
            state.authorized &&
            _lastPowerStep != capture.stepIndex) {
          unawaited(_applyPower());
        }
      }
      _publish(
        error: _writeError != null
            ? _notSaved
            // A later save went through: it holds everything.
            : state.error == _notSaved
            ? null
            : state.error,
      );
    } finally {
      _tickBusy = false;
    }
  }

  /// Saves all of the recording; with [progress] only what is new, for the
  /// saves every few seconds.
  void _checkpoint(String status, {bool progress = false}) {
    final capture = _capture;
    if (capture == null) return;
    _writes = _writes
        .then((_) {
          final storage = ref.read(indoorStorageProvider);
          return progress
              ? storage.progress(capture)
              : storage.checkpoint(capture, status);
        })
        .then<void>(
          (_) => _writeError = null,
          onError: (Object e) => _writeError = e,
        );
  }

  Future<void> _disconnected() async {
    if (_reconnecting || !state.connected) return;
    _capture?.disconnects++;
    _capture?.clearContinuity();
    _machine?.manualOverride();
    _publish(
      connected: false,
      error: 'Connection lost. Reconnecting; recording time continues.',
      automaticPower: false,
    );
    if (!state.active || state.phase == IndoorPhase.saving) return;
    _checkpoint(state.phase.name);
    _reconnecting = true;
    final generation = _generation;
    for (var attempt = 0; attempt < 3; attempt++) {
      await Future<void>.delayed(Duration(seconds: 2 << attempt));
      if (generation != _generation ||
          !state.active ||
          state.phase == IndoorPhase.saving) {
        break;
      }
      try {
        await _machine!.connect(state.device!, preferred: _capture?.machine);
        if (generation != _generation) break;
        _reconnecting = false;
        _capture?.clearContinuity();
        _publish(connected: true, automaticPower: false);
        return;
      } catch (_) {
        /* Keep the local session; another attempt may succeed. */
      }
    }
    _reconnecting = false;
    if (generation == _generation && state.active) {
      _publish(
        connected: false,
        error: 'Reconnect the machine or finish and save the available data.',
      );
    }
  }

  Future<void> pause() {
    if (_pausing != null) return _pausing!;
    late final Future<void> pending;
    pending = _pause().whenComplete(() {
      if (identical(_pausing, pending)) _pausing = null;
    });
    _pausing = pending;
    return pending;
  }

  Future<void> _pause() async {
    if (state.phase != IndoorPhase.recording) return;
    // An auto-pause on its way ends first: both set the time.
    await _autoChange;
    if (state.phase != IndoorPhase.recording) return;
    _clock.stop();
    _baseMs = await _activeMilliseconds();
    _nativeStartedMs = null;
    _clock.reset();
    // Paused by itself already: the pause goes on.
    if (!_autoPaused) {
      _capture!.snapshot(DateTime.now().toUtc(), _baseMs);
      _capture!.event('pause', DateTime.now().toUtc());
      _capture!.clearContinuity();
    }
    _autoPaused = false;
    _auto = null;
    _sensorRetry?.cancel();
    _sensorRetry = null;
    manualOverride();
    _publish(phase: IndoorPhase.paused);
    await _rest();
    await _stopActivityEcg();
    if (_capture!.isManual) {
      await _hrPackets?.cancel();
      _hrPackets = null;
      await _heartRate?.dispose();
      _heartRate = null;
      _lastExternal = null;
      _publish(hrConnected: false);
    }
    _checkpoint('paused');
    await _writes;
  }

  /// The background session of a paused recording. With the phone locked iOS
  /// suspended the app at the pause, and the live page stood still until it
  /// was opened again (24 Dec 2026). An outdoor recording now stays awake on
  /// a coarse location whose fixes nobody gets, for [_awakeFor].
  Future<void> _rest() async {
    final capture = _capture;
    if (capture != null &&
        capture.gpsEnabled &&
        _background.canRestAwake &&
        _finishing == null &&
        !_discarding) {
      try {
        await _background.start(
          'activity',
          gps: false,
          bluetooth: false,
          keepAlive: true,
          name: capture.name,
        );
        _awake?.cancel();
        _awake = Timer(
          _awakeFor,
          () => unawaited(_background.stop('activity')),
        );
        return;
      } catch (e) {
        log('[Record] not awake while paused: ${e.runtimeType}');
      }
    }
    await _background.stop('activity');
  }

  bool _discarding = false;

  Future<void> resume() async {
    if (state.phase != IndoorPhase.paused || !_foreground) return;
    var generation = _generation;
    final capture = _capture!;
    await _background.prepare(
      gps: _capture!.gpsEnabled,
      bluetooth: !_capture!.isManual || _capture!.heartRateDevice != null,
    );
    if (generation != _generation || !_foreground) return;
    await _background.start(
      'activity',
      gps: _capture!.gpsEnabled,
      everyFix: _capture!.autoPause,
      bluetooth: !_capture!.isManual || _capture!.heartRateDevice != null,
      name: _capture!.name,
    );
    _awake?.cancel();
    if (generation != _generation || _capture != capture) return;
    try {
      if (!_capture!.isManual && !state.connected) {
        await connect(_capture!.device, preferred: _capture!.machine);
        if (_capture != capture) return;
        if (!state.connected) {
          await _background.stop('activity');
          return;
        }
        generation = _generation;
      }
      _capture!.clearContinuity();
      _capture!.event('resume', DateTime.now().toUtc());
      if (!await _startClock(generation)) return;
      _publish(phase: IndoorPhase.recording, automaticPower: false);
      _checkpoint('recording');
      // Time runs first: a sensor out of reach must not hold up the run.
      _sensorTries = 0;
      unawaited(_connectSensor());
    } catch (_) {
      await _background.stop('activity');
      await _stopActivityEcg();
      rethrow;
    }
  }

  Future<void> restore(String id) async {
    if (state.active || ref.read(deviceRecordingOwnerProvider) != null) {
      throw StateError('Finish the active recording first.');
    }
    final capture = await ref.read(indoorStorageProvider).load(id);
    if (capture == null) return;
    await _closeDevices();
    _capture = capture;
    _baseMs = capture.elapsedMs;
    _clock.reset();
    _writeError = null;
    _lastCheckpoint = capture.elapsedMs;
    ref.read(deviceRecordingOwnerProvider.notifier).state = 'indoor';
    _publish(
      phase: IndoorPhase.paused,
      connected: false,
      device: capture.device,
      heartRate: capture.heartRateDevice,
      hrConnected: false,
      automaticPower: false,
    );
    _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  Future<void> connectHeartRate(TrainingDevice device) async {
    final generation = _generation;
    final owner = ref.read(deviceRecordingOwnerProvider);
    if (ref.read(hrvCaptureActiveProvider) ||
        (owner != null && owner != 'indoor')) {
      throw StateError('Finish the other device measurement first.');
    }
    _sensorRetry?.cancel();
    _sensorRetry = null;
    final running = state.phase == IndoorPhase.recording;
    await _hrPackets?.cancel();
    await _heartRate?.dispose();
    // Paused or ended meanwhile: going on brings it back.
    if (!mounted || running && state.phase != IndoorPhase.recording) return;
    final sensor = ref.read(indoorHeartRateFactoryProvider)();
    _heartRate = sensor;
    _hrPackets = sensor.packets.listen(
      (packet) {
        // Not the generation: that also changes when a machine reconnects.
        if (!mounted || _heartRate != sensor) return;
        _sensorTries = 0;
        _lastExternal = (
          bpm: packet.bpm,
          at: DateTime.now().toUtc(),
          contact: packet.contact,
        );
        _capture?.externalHeartRate(
          packet.bpm,
          DateTime.now().toUtc(),
          contact: packet.contact,
        );
        _publish(hrConnected: true);
        unawaited(_tick());
      },
      onError: (Object error) {
        if (!mounted || _heartRate != sensor) return;
        _lastExternal = null;
        _capture?.clearExternalHeartRate();
        _publish(hrConnected: false, error: error.toString());
        _sensorLost();
      },
    );
    try {
      await sensor.connect(device);
      if (generation != _generation || _heartRate != sensor) {
        await sensor.dispose();
        return;
      }
      final preferred = await const FlutterSecureStorage().read(
        key: 'ftms_prefer_external_hr',
      );
      if (generation != _generation || _heartRate != sensor) {
        await sensor.dispose();
        return;
      }
      final useExternal = _capture?.isManual == true || preferred != 'false';
      _capture?.heartRateDevice = device;
      _capture?.preferExternalHeartRate = useExternal;
      _publish(
        heartRate: device,
        hrConnected: true,
        preferExternal: useExternal,
      );
      await const FlutterSecureStorage().write(
        key: 'ftms_heart_rate_v1',
        value: jsonEncode(device.toJson()),
      );
      ref.invalidate(indoorHeartRatePairedProvider);
    } catch (_) {
      await sensor.dispose();
      if (_heartRate == sensor) _heartRate = null;
      _sensorLost();
      rethrow;
    }
  }

  void preferExternal(bool value) {
    _capture?.preferExternalHeartRate = value;
    _publish(preferExternal: value);
    unawaited(
      const FlutterSecureStorage()
          .write(key: 'ftms_prefer_external_hr', value: '$value')
          .catchError((Object _) {}),
    );
  }

  void nextStep() {
    _capture?.nextStep(DateTime.now().toUtc());
    _publish();
    _checkpoint(state.phase.name);
  }

  Future<void> authorize() async {
    if (state.phase != IndoorPhase.recording || !state.connected) {
      throw StateError('Start recording with a connected machine first.');
    }
    await _machine!.authorize();
    _publish();
  }

  void manualOverride() {
    _machine?.manualOverride();
    _lastPowerStep = null;
    _publish(automaticPower: false);
  }

  Future<void> target(
    FtmsTarget target,
    double value, {
    bool treadmillConfirmed = false,
  }) async {
    if (state.phase != IndoorPhase.recording || !state.connected) {
      throw StateError('The machine is not ready for control.');
    }
    if (state.machine == FtmsMachine.treadmill &&
        (target == FtmsTarget.speed || target == FtmsTarget.incline)) {
      final current = target == FtmsTarget.speed
          ? state.live['spd']?.toDouble()
          : state.live['incline']?.toDouble();
      final reference = target == FtmsTarget.speed && current != null
          ? current * 3.6
          : current;
      if (!treadmillConfirmed ||
          reference == null ||
          (value - reference).abs() >
              (target == FtmsTarget.speed ? .5 : 1) + .0001) {
        throw StateError(
          'Use the machine controls for larger changes. Fjelia needs a fresh reading and confirmation for changes up to 0.5 km/h or 1% incline.',
        );
      }
    }
    await _machine!.setTarget(target, value);
    _publish();
  }

  Future<void> automaticPower(bool value) async {
    if (value &&
        (!state.authorized ||
            state.machine != FtmsMachine.bike ||
            !state.ranges.containsKey(FtmsTarget.power))) {
      throw StateError('Authorize a bike with target-power support first.');
    }
    _lastPowerStep = null;
    _publish(automaticPower: value);
    if (value) await _applyPower();
  }

  Future<void> _applyPower() async {
    if (_autoBusy || !state.automaticPower || !state.authorized) return;
    final capture = _capture, step = _capture?.currentStep;
    if (capture == null ||
        step == null ||
        !(step.target?.contains('power') ?? false) ||
        step.low == null) {
      return;
    }
    _autoBusy = true;
    try {
      final range = state.ranges[FtmsTarget.power]!;
      final desired = (step.low! + (step.high ?? step.low!)) / 2;
      final value =
          range.min +
          ((desired - range.min) / range.increment).round() * range.increment;
      if (!range.accepts(value)) {
        throw StateError(
          'This interval exceeds the machine’s supported power range.',
        );
      }
      await target(FtmsTarget.power, value);
      _lastPowerStep = capture.stepIndex;
    } catch (e) {
      manualOverride();
      _publish(error: e.toString(), automaticPower: false);
    } finally {
      _autoBusy = false;
    }
  }

  Future<String?> finish() {
    if (_finishing != null) return _finishing!;
    late final Future<String?> pending;
    pending = _finish().whenComplete(() {
      if (identical(_finishing, pending)) _finishing = null;
    });
    _finishing = pending;
    return pending;
  }

  Future<String?> _finish() async {
    if (state.phase == IndoorPhase.saving || _capture == null) return null;
    if (state.phase == IndoorPhase.saved) return _capture!.id;
    await pause();
    ++_generation;
    manualOverride();
    _publish(phase: IndoorPhase.saving);
    try {
      await _writes;
      await ref.read(hrZonesProvider.notifier).loaded;
      final zones = ref.read(hrZonesProvider);
      final id = await ref
          .read(indoorStorageProvider)
          .save(
            _capture!,
            // The zones of the session's day (the history's).
            zones: zones.forActivity(
              _capture!.machine == FtmsMachine.bike ? 'cycling' : 'running',
              _capture!.startedAt,
            ),
          );
      _publish(phase: IndoorPhase.saved, connected: false);
      ref.read(deviceRecordingOwnerProvider.notifier).state = null;
      ref.read(syncStatusListenerProvider.notifier).state++;
      ref.read(hrvActivitiesChangedProvider.notifier).state++;
      final start = _capture!.startedAt.toLocal();
      unawaited(
        ref
            .read(syncServiceProvider)
            .recalculateEnergie(DateTime(start.year, start.month, start.day))
            .catchError((Object _) {}),
      );
      await _closeDevices();
      return id;
    } catch (e) {
      _publish(phase: IndoorPhase.paused, error: e.toString());
      return null;
    }
  }

  Future<void> discard() async {
    if (state.phase == IndoorPhase.saving) return;
    _discarding = true;
    try {
      await pause();
    } finally {
      _discarding = false;
    }
    ++_generation;
    if (_capture != null) {
      await _writes;
      await ref.read(indoorStorageProvider).discard(_capture!.id);
    }
    await _closeDevices();
    _capture = null;
    _baseMs = 0;
    if (ref.read(deviceRecordingOwnerProvider) == 'indoor') {
      ref.read(deviceRecordingOwnerProvider.notifier).state = null;
    }
    state = const IndoorRecorderState();
  }

  Future<void> _closeDevices({bool stopEcg = true}) async {
    _publishLater?.cancel();
    _publishLater = null;
    _awake?.cancel();
    _sensorRetry?.cancel();
    _sensorRetry = null;
    _auto = null;
    _autoPaused = false;
    await _background.stop('activity');
    await _stopCamera();
    if (stopEcg) await _stopActivityEcg();
    _activityEcgSubscription?.close();
    _activityEcgSubscription = null;
    _ticker?.cancel();
    _ticker = null;
    _clock.stop();
    _nativeStartedMs = null;
    await _measurements?.cancel();
    await _status?.cancel();
    await _hrPackets?.cancel();
    _measurements = null;
    _status = null;
    _hrPackets = null;
    await _machine?.dispose();
    await _heartRate?.dispose();
    _machine = null;
    _heartRate = null;
  }

  @override
  void dispose() {
    ++_generation;
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    _clock.stop();
    unawaited(_locations?.cancel());
    unawaited(_backgroundActions?.cancel());
    unawaited(_backgroundErrors?.cancel());
    unawaited(_closeDevices(stopEcg: false));
    super.dispose();
  }
}
