import 'dart:async';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/models/spot_hrv.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/activity_background_provider.dart';
import 'package:fjelia/providers/belt_speed_provider.dart';
import 'package:fjelia_core/models/activity_location.dart';
import 'package:fjelia/providers/ecg_provider.dart';
import 'package:fjelia/providers/indoor_recording_provider.dart';
import 'package:fjelia/services/belt_speed_camera.dart';
import 'package:fjelia/services/ecg_ble_service.dart';
import 'package:fjelia/services/ftms_device_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_activity_background.dart';

class _H10 extends EcgDeviceService {
  final data = StreamController<EcgFrame>.broadcast();
  final hr = StreamController<H10HeartRatePacket>.broadcast();
  final entered = Completer<void>();
  Completer<void>? connecting;
  Completer<void>? stopping;
  bool fail = false, closed = false;
  @override
  Stream<EcgFrame> get frames => data.stream;
  @override
  Stream<H10HeartRatePacket> get heartRate => hr.stream;
  @override
  Future<void> connect(
    TrainingDevice device, {
    bool withAcceleration = false,
  }) async {
    entered.complete();
    await connecting?.future;
    if (fail) throw StateError('Sensor unavailable');
  }

  @override
  Future<void> start({bool withAcceleration = false}) async {
    data.add(EcgFrame(1000000000, List.filled(130, 50)));
    hr.add(H10HeartRatePacket.decode([0, 145]));
  }

  @override
  Future<void> stop() async {
    await stopping?.future;
  }

  @override
  Future<void> dispose() async {
    if (closed) return;
    closed = true;
    await data.close();
    await hr.close();
  }
}

class _Treadmill extends FtmsDeviceService {
  final data = StreamController<Map<String, num>>.broadcast();
  final statuses = StreamController<String>.broadcast();
  bool closed = false;
  @override
  Stream<Map<String, num>> get measurements => data.stream;
  @override
  Stream<String> get status => statuses.stream;
  @override
  Future<void> connect(TrainingDevice device, {FtmsMachine? preferred}) async {
    // A PM5 with old firmware: a rower whose erg type is unknown.
    concept2 = device.name.startsWith('PM5');
    machine = concept2 ? FtmsMachine.rower : FtmsMachine.treadmill;
  }

  @override
  Future<void> dispose() async {
    if (closed) return;
    closed = true;
    await data.close();
    await statuses.close();
  }
}

class _Hr extends IndoorHeartRateService {
  /// Out of reach for this many more tries.
  static int away = 0;
  final data = StreamController<H10HeartRatePacket>.broadcast();
  bool closed = false;
  @override
  Stream<H10HeartRatePacket> get packets => data.stream;
  @override
  Future<void> connect(TrainingDevice device) async {
    if (away > 0) {
      away--;
      throw StateError('Out of reach.');
    }
    data.add(const H10HeartRatePacket(151, [], true));
  }

  @override
  Future<void> dispose() async {
    if (closed) return;
    closed = true;
    await data.close();
  }
}

/// The iPhone camera, its readings sent by the test.
class _Camera implements BeltSpeedCamera {
  final controller = StreamController<BeltSpeedReading>.broadcast();
  int starts = 0, stops = 0;
  @override
  Stream<BeltSpeedReading> get readings => controller.stream;
  @override
  Future<void> start() async => starts++;
  @override
  Future<void> stop() async => stops++;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late ProviderContainer container;
  late IndoorRecorder recorder;
  late FakeActivityBackground background;
  late _Camera camera;
  final sensors = <_H10>[];
  final hrSensors = <_Hr>[];
  final treadmills = <_Treadmill>[];
  const strap = TrainingDevice(id: 'h10', name: 'Polar H10');
  _H10? next;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    _Hr.away = 0;
    db = AppDatabase(NativeDatabase.memory());
    sensors.clear();
    hrSensors.clear();
    treadmills.clear();
    next = null;
    background = FakeActivityBackground();
    camera = _Camera();
    container = ProviderContainer(
      overrides: [
        beltSpeedCameraProvider.overrideWithValue(camera),
        databaseProvider.overrideWithValue(db),
        activityBackgroundProvider.overrideWithValue(background),
        ftmsDeviceFactoryProvider.overrideWithValue(() {
          final machine = _Treadmill();
          treadmills.add(machine);
          return machine;
        }),
        indoorHeartRateFactoryProvider.overrideWithValue(() {
          final sensor = _Hr();
          hrSensors.add(sensor);
          return sensor;
        }),
        ecgDeviceFactoryProvider.overrideWithValue(() {
          final sensor = next ?? _H10();
          next = null;
          sensors.add(sensor);
          return sensor;
        }),
      ],
    );
    recorder = container.read(indoorRecorderProvider.notifier);
  });
  tearDown(() async {
    if (container.read(indoorRecorderProvider).active) await recorder.discard();
    container.dispose();
    await Future<void>.delayed(Duration.zero);
    await background.dispose();
    await db.close();
  });
  test(
    'a treadmill run takes its speed from the iPhone camera; a reading '
    'without one adds nothing, and the camera stops with the recording',
    () async {
      await recorder.startManual(
        type: 'treadmill_running',
        name: 'Treadmill',
        cameraSpeed: true,
      );
      final started = container.read(indoorRecorderProvider);
      expect(started.phase, IndoorPhase.recording);
      expect(camera.starts, 1);
      expect(
        started.capture!.events.map((e) => e['type']),
        contains('camera_speed'),
      );
      for (var i = 0; i < 3; i++) {
        camera.controller.add(
          const BeltSpeedReading(speed: 2.5, state: 'lap', confidence: .9),
        );
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      var state = container.read(indoorRecorderProvider);
      expect(state.live['spd'], 2.5);
      expect(state.camera!.measuring, isTrue);
      expect(state.capture!.distanceMeters, closeTo(2.5 * .4, .2));
      final before = state.capture!.distanceMeters;
      // The belt out of view: no speed, the distance stays.
      camera.controller.add(
        const BeltSpeedReading(speed: null, state: 'trackingLost'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
      state = container.read(indoorRecorderProvider);
      expect(state.camera!.measuring, isFalse);
      expect(state.capture!.distanceMeters, before);
      await recorder.discard();
      expect(camera.stops, 1);
      expect(container.read(indoorRecorderProvider).camera, isNull);
    },
  );

  test('a phone-recorded treadmill run takes its incline by hand: in every '
      'sample, and the distance climbs', () async {
    await recorder.startManual(
      type: 'treadmill_running',
      name: 'Treadmill',
      cameraSpeed: true,
    );
    expect(recorder.manualIncline, isNull);
    recorder.setIncline(7);
    expect(recorder.manualIncline, 7);
    expect(container.read(indoorRecorderProvider).live['incline'], 7);
    for (var i = 0; i < 6; i++) {
      camera.controller.add(
        const BeltSpeedReading(speed: 2.0, state: 'lap', confidence: .9),
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    final capture = container.read(indoorRecorderProvider).capture!;
    expect(capture.distanceMeters, greaterThan(1.5));
    // 7 % over the distance: sin(atan(0.07)) of it is climbed.
    expect(
      capture.totals['ascent'],
      closeTo(capture.distanceMeters * .0698, .01),
    );
    recorder.setIncline(40);
    expect(recorder.manualIncline, 25);
  });

  test('the incline by hand is for a phone-recorded treadmill only', () async {
    await recorder.startManual(type: 'running', name: 'Run');
    recorder.setIncline(5);
    expect(recorder.manualIncline, isNull);
  });

  test('the camera measures a treadmill only', () async {
    await expectLater(
      recorder.startManual(type: 'running', name: 'Run', cameraSpeed: true),
      throwsArgumentError,
    );
    expect(camera.starts, 0);
  });

  test('a timed run starts without equipment, a watch, or Bluetooth', () async {
    await recorder.startManual(type: 'running', name: 'Run');
    expect(container.read(indoorRecorderProvider).phase, IndoorPhase.recording);
    expect(container.read(indoorRecorderProvider).capture!.isManual, isTrue);
    expect(sensors, isEmpty);
    expect(container.read(deviceRecordingOwnerProvider), 'indoor');
  });
  test(
    'run and ECG save linked with HR from the same H10 connection',
    () async {
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        ecgDevice: strap,
      );
      await Future<void>.delayed(const Duration(milliseconds: 1150));
      await recorder.pause();
      recorder.manualDistance(5200);
      final id = await recorder.finish();
      expect(id, isNotNull);
      expect(sensors, hasLength(1));
      final activity = await db.getActivityById(id!);
      expect(activity!.type, 'running');
      expect(activity.source, 'manual_recording');
      expect(activity.distanceMeters, 5200);
      expect(activity.avgHeartRate, 145);
      expect(activity.movingDurationSeconds, isNull);
      final ecg = (await db.select(db.ecgRecordings).get()).single;
      expect(ecg.activityId, id);
      expect(ecg.sampleCount, 130);
      expect(ecg.status, 'complete');
      expect(container.read(deviceRecordingOwnerProvider), isNull);
    },
  );
  test(
    'a Bluetooth treadmill records with the H10 ECG and blood pressure',
    () async {
      const machine = TrainingDevice(id: 'tm', name: 'Treadmill');
      await recorder.connect(machine, preferred: FtmsMachine.treadmill);
      expect(container.read(indoorRecorderProvider).connected, isTrue);
      await recorder.start(ecgDevice: strap, includeBloodPressure: true);
      final state = container.read(indoorRecorderProvider);
      expect(state.phase, IndoorPhase.recording);
      expect(state.capture!.isManual, isFalse);
      expect(state.capture!.ecgDevice!.id, strap.id);
      expect(state.capture!.includeBloodPressure, isTrue);
      expect(container.read(ecgRecorderProvider).active, isTrue);
      // Machine counters count from the first reading after a (re)start.
      treadmills.single.data.add({'spd': 3.0, 'machine_distance': 100});
      treadmills.single.data.add({'spd': 3.0, 'machine_distance': 500});
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      await recorder.pause();
      expect(container.read(ecgRecorderProvider).active, isFalse);
      await recorder.resume();
      // Time goes on at once, the sensor follows.
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(container.read(ecgRecorderProvider).active, isTrue);
      treadmills.last.data.add({'spd': 3.0, 'machine_distance': 500});
      treadmills.last.data.add({'spd': 3.0, 'machine_distance': 900});
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      final id = await recorder.finish();
      expect(id, isNotNull);
      final activity = await db.getActivityById(id!);
      expect(activity!.type, 'treadmill_running');
      expect(activity.source, 'ftms');
      expect(activity.distanceMeters, 800);
      final recordings = await db.select(db.ecgRecordings).get();
      expect(recordings, hasLength(2));
      expect(recordings.every((r) => r.activityId == id), isTrue);
    },
  );
  test('a SkiErg chosen before saves as Nordic skiing on any PM5', () async {
    const pm5 = TrainingDevice(id: 'pm5', name: 'PM5 430000000');
    await recorder.connect(pm5, preferred: FtmsMachine.rower);
    await recorder.start(activityType: 'nordic_skiing');
    final capture = container.read(indoorRecorderProvider).capture!;
    expect(capture.activityType, 'nordic_skiing');
    expect(capture.dataProtocol, 'concept2');
    expect(capture.name, 'SkiErg (Fjelia)');
    treadmills.single.data.add({'pace_500m': 130, 'machine_distance': 100});
    treadmills.single.data.add({'pace_500m': 130, 'machine_distance': 350});
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    final id = await recorder.finish();
    final activity = await db.getActivityById(id!);
    expect(activity!.type, 'nordic_skiing');
    expect(activity.distanceMeters, 250);
  });

  test('pause and resume create ECG segments for one activity', () async {
    await recorder.startManual(
      type: 'treadmill_running',
      name: 'Treadmill',
      ecgDevice: strap,
    );
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await recorder.pause();
    expect(container.read(deviceRecordingOwnerProvider), 'indoor');
    expect(container.read(ecgRecorderProvider).active, isFalse);
    await recorder.resume();
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    final id = await recorder.finish();
    expect(id, isNotNull);
    final recordings = await db.select(db.ecgRecordings).get();
    expect(recordings, hasLength(2));
    expect(recordings.every((r) => r.activityId == id), isTrue);
    final saved = await container.read(indoorStorageProvider).load(id!);
    expect(saved!.ecgRecordingIds, hasLength(2));
    expect(saved.ecgDevice!.id, strap.id);
    expect(saved.activityType, 'treadmill_running');
    expect(saved.isManual, isTrue);
  });
  test(
    'an ECG failure leaves the run timer available and allows a new segment',
    () async {
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        ecgDevice: strap,
      );
      sensors.single.data.addError(StateError('Disconnected'));
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(
        container.read(indoorRecorderProvider).phase,
        IndoorPhase.recording,
      );
      expect(container.read(ecgRecorderProvider).active, isFalse);
      await recorder.restartActivityEcg();
      expect(sensors, hasLength(2));
      expect(
        container.read(indoorRecorderProvider).capture!.ecgRecordingIds,
        hasLength(2),
      );
    },
  );
  test('discarding the run retains unlinked ECG in history', () async {
    await recorder.startManual(type: 'running', name: 'Run', ecgDevice: strap);
    await recorder.discard();
    expect(await db.select(db.activityRecords).get(), isEmpty);
    final ecg = (await db.select(db.ecgRecordings).get()).single;
    expect(ecg.sampleCount, 130);
    expect(ecg.activityId, isNull);
    expect(container.read(deviceRecordingOwnerProvider), isNull);
  });
  test(
    'cancelling while the H10 connects cannot start a late activity',
    () async {
      final blocked = _H10()..connecting = Completer<void>();
      next = blocked;
      final pending = recorder.startManual(
        type: 'running',
        name: 'Run',
        ecgDevice: strap,
      );
      await blocked.entered.future;
      await recorder.discard();
      blocked.connecting!.complete();
      await pending;
      expect(container.read(indoorRecorderProvider).phase, IndoorPhase.idle);
      expect(container.read(ecgRecorderProvider).active, isFalse);
      expect(container.read(deviceRecordingOwnerProvider), isNull);
      expect(await db.select(db.activityRecords).get(), isEmpty);
    },
  );
  test(
    'failed ECG startup does not leave an activity or a recording lease',
    () async {
      next = _H10()..fail = true;
      await expectLater(
        recorder.startManual(type: 'running', name: 'Run', ecgDevice: strap),
        throwsStateError,
      );
      expect(container.read(indoorRecorderProvider).active, isFalse);
      expect(container.read(deviceRecordingOwnerProvider), isNull);
      expect(await db.select(db.activityRecords).get(), isEmpty);
    },
  );
  test(
    'switching apps and locking preserve the run and ECG until explicit pause',
    () async {
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        ecgDevice: strap,
      );
      recorder.didChangeAppLifecycleState(AppLifecycleState.paused);
      container
          .read(ecgRecorderProvider.notifier)
          .didChangeAppLifecycleState(AppLifecycleState.paused);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(
        container.read(indoorRecorderProvider).phase,
        IndoorPhase.recording,
      );
      expect(container.read(ecgRecorderProvider).active, isTrue);
      sensors.single.data.add(EcgFrame(2000000000, List.filled(130, 60)));
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(container.read(ecgRecorderProvider).count, 260);
      recorder.didChangeAppLifecycleState(AppLifecycleState.resumed);
      expect(
        container.read(indoorRecorderProvider).phase,
        IndoorPhase.recording,
      );
      expect(sensors, hasLength(1));
      await recorder.pause();
      expect(container.read(indoorRecorderProvider).phase, IndoorPhase.paused);
      expect(container.read(ecgRecorderProvider).active, isFalse);
    },
  );
  test(
    'continuous time includes screen-off time and excludes an explicit pause',
    () async {
      background.clock = 10000;
      await recorder.startManual(type: 'running', name: 'Run');
      recorder.didChangeAppLifecycleState(AppLifecycleState.paused);
      background.clock = 1810000;
      await recorder.pause();
      expect(
        container.read(indoorRecorderProvider).capture!.elapsedMs,
        1800000,
      );
      expect(background.owners, isEmpty);
      background.clock = 2410000;
      recorder.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await recorder.resume();
      background.clock = 2710000;
      await recorder.pause();
      expect(
        container.read(indoorRecorderProvider).capture!.elapsedMs,
        2100000,
      );
    },
  );
  test(
    'GPS callbacks continue in the background and stop contributing on pause',
    () async {
      background.clock = 10000;
      await recorder.startManual(type: 'running', name: 'Run', recordGps: true);
      recorder.didChangeAppLifecycleState(AppLifecycleState.paused);
      final capture = container.read(indoorRecorderProvider).capture!;
      background.fixes.add(
        ActivityLocation(
          at: capture.startedAt,
          latitude: 52,
          longitude: 9,
          accuracy: 5,
          speed: 3,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      background.fixes.add(
        ActivityLocation(
          at: capture.startedAt.add(const Duration(seconds: 1)),
          latitude: 52.00005,
          longitude: 9,
          accuracy: 5,
          speed: 3,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      background.clock = 12000;
      await recorder.pause();
      expect(capture.route, hasLength(2));
      expect(capture.distanceMeters, closeTo(5.56, .1));
      background.fixes.add(
        ActivityLocation(
          at: capture.startedAt.add(const Duration(seconds: 2)),
          latitude: 52.0001,
          longitude: 9,
          accuracy: 5,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(capture.route, hasLength(2));
      expect(background.owners, isEmpty);
      expect(() => recorder.manualDistance(100), throwsStateError);
      final id = await recorder.finish();
      expect((await db.getActivityById(id!))!.gpxJson, contains('52.00005'));
    },
  );

  /// A fix [second]s into the run, [metres] north of its start.
  void fix(IndoorCapture capture, int second, double metres, double speed) =>
      background.fixes.add(
        ActivityLocation(
          at: capture.startedAt.add(Duration(seconds: second)),
          latitude: 52 + metres / 111195,
          longitude: 9,
          accuracy: 5,
          speed: speed,
        ),
      );

  test('auto-pause: standing still stops time, distance and samples, moving '
      'goes on; a pause by hand on top is one pause', () async {
    background.clock = 10000;
    await recorder.startManual(
      type: 'running',
      name: 'Run',
      recordGps: true,
      autoPause: true,
    );
    IndoorRecorderState now() => container.read(indoorRecorderProvider);
    final capture = now().capture!;
    for (var s = 0; s < 5; s++) {
      fix(capture, s, s * 3, 3);
      await pumpEventQueue();
    }
    background.clock = 20000;
    for (var s = 5; s < 11; s++) {
      fix(capture, s, 12, 0);
      await pumpEventQueue();
    }
    expect(now().autoPaused, isTrue);
    expect(now().phase, IndoorPhase.recording, reason: 'GPS stays on');
    expect(background.owners['activity']!.gps, isTrue);
    expect(capture.elapsedMs, 10000);
    final distance = capture.distanceMeters, samples = capture.samples.length;
    background.clock = 80000;
    recorder.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await pumpEventQueue();
    expect(capture.elapsedMs, 10000);
    expect(capture.samples, hasLength(samples));
    // The first steps.
    for (final (i, m) in [16.0, 19.0, 22.0].indexed) {
      fix(capture, 11 + i, m, 3);
      await pumpEventQueue();
    }
    expect(now().autoPaused, isFalse);
    expect(capture.distanceMeters, closeTo(distance, 4));
    background.clock = 85000;
    await recorder.pause();
    expect(capture.elapsedMs, 15000);
    expect(
      [for (final e in capture.events) e['type']],
      ['start', 'pause', 'resume', 'pause'],
    );
    // Standing, then paused by hand: still one pause.
    background.clock = 90000;
    await recorder.resume();
    for (var s = 20; s < 27; s++) {
      fix(capture, s, 22, 0);
      await pumpEventQueue();
    }
    expect(now().autoPaused, isTrue);
    await recorder.pause();
    expect(now().phase, IndoorPhase.paused);
    expect(now().autoPaused, isFalse);
    expect(capture.events.where((e) => e['type'] == 'pause'), hasLength(3));
  });

  test('without the auto-pause a stop at the lights counts', () async {
    background.clock = 10000;
    await recorder.startManual(type: 'running', name: 'Run', recordGps: true);
    final capture = container.read(indoorRecorderProvider).capture!;
    for (var s = 0; s < 12; s++) {
      fix(capture, s, 0, 0);
      await pumpEventQueue();
    }
    expect(container.read(indoorRecorderProvider).autoPaused, isFalse);
  });

  test('laps are kept with the activity', () async {
    background.clock = 10000;
    await recorder.startManual(type: 'running', name: 'Run');
    recorder.lap();
    background.clock = 70000;
    recorder.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await pumpEventQueue();
    recorder
      ..lap()
      ..lap();
    background.clock = 100000;
    await recorder.pause();
    recorder.lap();
    final id = await recorder.finish();
    final laps = await container.read(recordedLapsProvider(id!).future);
    expect([for (final l in laps) l.seconds], [60, 30]);
  });

  test('automatic laps from GPS are kept with the activity', () async {
    background.clock = 10000;
    await recorder.startManual(
      type: 'running',
      name: 'Run',
      recordGps: true,
      autoLapMeters: 10,
      spokenSplits: true,
    );
    final capture = container.read(indoorRecorderProvider).capture!;
    expect(capture.spokenSplits, isTrue);
    // Fixes more than two seconds ahead of the phone's clock are refused, so
    // the 24 metres are fast; the recording's time is the test's own.
    for (var i = 0; i <= 6; i++) {
      background.clock = 10000 + i * 5000;
      background.fixes.add(
        ActivityLocation(
          at: capture.startedAt.add(Duration(milliseconds: i * 300)),
          latitude: 52 + i * 4 / 111195,
          longitude: 9,
          accuracy: 5,
          speed: 13,
        ),
      );
      await pumpEventQueue();
      recorder.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await pumpEventQueue();
    }
    await recorder.pause();
    final id = await recorder.finish();
    final laps = await container.read(recordedLapsProvider(id!).future);
    expect([for (final l in laps) l.auto], [true, true, false]);
    expect([for (final l in laps) l.meters.round()], [10, 10, 4]);
    expect(laps.first.seconds, closeTo(12.5, .1));
  });

  test('a paused outdoor recording stays awake with the phone locked, until '
      'it goes on or ends', () async {
    background.canRestAwake = true;
    background.clock = 10000;
    await recorder.startManual(type: 'running', name: 'Run', recordGps: true);
    background.clock = 20000;
    await recorder.pause();
    expect(background.awake, {'activity'});
    expect(background.owners['activity']!.gps, isFalse);
    await recorder.resume();
    expect(background.awake, isEmpty);
    expect(background.owners['activity']!.gps, isTrue);
    background.clock = 30000;
    await recorder.finish();
    expect(background.owners, isEmpty);
    // Indoors nothing needs it, and the location may not be allowed.
    recorder.newRecording();
    await recorder.startManual(type: 'treadmill_running', name: 'Run');
    await recorder.pause();
    expect(background.owners, isEmpty);
  });

  test(
    'failure to start native background recording releases the capture lease',
    () async {
      background.failStart = true;
      await expectLater(
        recorder.startManual(type: 'running', name: 'Run'),
        throwsStateError,
      );
      expect(container.read(indoorRecorderProvider).active, false);
      expect(container.read(deviceRecordingOwnerProvider), isNull);
      expect(background.owners, isEmpty);
    },
  );
  test(
    'cancelling during the location permission prompt cannot start later',
    () async {
      background.preparing = Completer<void>();
      final start = recorder.startManual(
        type: 'running',
        name: 'Run',
        recordGps: true,
      );
      await background.entered.future;
      await recorder.discard();
      background.preparing!.complete();
      await start;
      expect(container.read(indoorRecorderProvider).phase, IndoorPhase.idle);
      expect(background.owners, isEmpty);
      expect(container.read(deviceRecordingOwnerProvider), isNull);
    },
  );
  test(
    'Android notification Pause stops the run without saving or discarding it',
    () async {
      background.clock = 10000;
      await recorder.startManual(type: 'running', name: 'Run');
      background.clock = 20000;
      background.commands.add('pause');
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(container.read(indoorRecorderProvider).phase, IndoorPhase.paused);
      expect(await db.select(db.activityRecords).get(), isEmpty);
      expect(background.owners, isEmpty);
    },
  );
  test(
    'HR-only activity saves actual strap readings without an ECG session',
    () async {
      background.clock = 10000;
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        heartRateDevice: strap,
      );
      await Future<void>.delayed(Duration.zero);
      expect(container.read(indoorRecorderProvider).live['hr'], 151);
      expect(sensors, isEmpty);
      expect(background.owners.keys, ['activity']);
      background.clock = 15000;
      await recorder.pause();
      expect(hrSensors.single.closed, true);
      final id = await recorder.finish();
      expect((await db.getActivityById(id!))!.avgHeartRate, 151);
      expect(await db.select(db.ecgRecordings).get(), isEmpty);
    },
  );
  group('a sensor that drops out comes back by itself', () {
    IndoorRecorderState state() => container.read(indoorRecorderProvider);
    Future<void> seconds(double s) =>
        Future<void>.delayed(Duration(milliseconds: (s * 1000).round()));

    test('the heart rate, tried again until it is in reach', () async {
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        heartRateDevice: strap,
      );
      _Hr.away = 1;
      hrSensors.single.data.addError(StateError('Disconnected'));
      await seconds(.1);
      expect(state().heartRateConnected, isFalse);
      expect(state().phase, IndoorPhase.recording);
      await seconds(2.2);
      expect(hrSensors, hasLength(2), reason: 'the first try fails');
      expect(state().heartRateConnected, isFalse);
      await seconds(5.2);
      expect(hrSensors, hasLength(3));
      expect(state().heartRateConnected, isTrue);
      expect(state().live['hr'], 151);
    });

    test('the ECG, as a new segment of the same activity', () async {
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        ecgDevice: strap,
      );
      sensors.single.data.addError(StateError('Disconnected'));
      await seconds(2.3);
      expect(sensors, hasLength(2));
      expect(container.read(ecgRecorderProvider).active, isTrue);
      expect(state().capture!.ecgRecordingIds, hasLength(2));
    });

    test('not while paused', () async {
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        heartRateDevice: strap,
      );
      hrSensors.single.data.addError(StateError('Disconnected'));
      await seconds(.1);
      await recorder.pause();
      await seconds(2.3);
      expect(hrSensors, hasLength(1));
    });

    test(
      'a run goes on without a sensor out of reach, which follows',
      () async {
        await recorder.startManual(
          type: 'running',
          name: 'Run',
          heartRateDevice: strap,
        );
        await recorder.pause();
        _Hr.away = 1;
        await recorder.resume();
        expect(state().phase, IndoorPhase.recording);
        await seconds(2.3);
        expect(state().heartRateConnected, isTrue);
      },
    );
  });
  test(
    'Stop waits for an already-running Pause to flush ECG before saving',
    () async {
      background.clock = 10000;
      await recorder.startManual(
        type: 'running',
        name: 'Run',
        ecgDevice: strap,
      );
      sensors.single.stopping = Completer<void>();
      background.clock = 15000;
      final pausing = recorder.pause();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      var saved = false;
      final finishing = recorder.finish().then((value) {
        saved = true;
        return value;
      });
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(saved, false);
      sensors.single.stopping!.complete();
      await pausing;
      final id = await finishing;
      expect(
        (await db.select(db.indoorRecordings).getSingle()).status,
        'saved',
      );
      expect((await db.select(db.ecgRecordings).getSingle()).activityId, id);
      expect(background.owners, isEmpty);
    },
  );
  test('Android notification Stop saves the activity and releases background resources', () async {
    background.clock = 10000;
    await recorder.startManual(type: 'running', name: 'Run');
    background.clock = 20000;
    background.commands.add('stop');
    await Future<void>.delayed(const Duration(milliseconds: 80));
    expect(container.read(indoorRecorderProvider).phase, IndoorPhase.saved);
    expect(await db.select(db.activityRecords).get(), hasLength(1));
    expect(background.owners, isEmpty);
    expect(container.read(deviceRecordingOwnerProvider), isNull);
  });
}
