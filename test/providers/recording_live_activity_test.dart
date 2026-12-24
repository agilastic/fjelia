import 'package:fjelia/l10n/app_localizations_en.dart';
import 'package:fjelia/providers/indoor_recording_provider.dart';
import 'package:fjelia/providers/recording_live_activity.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Recorder extends IndoorRecorder {
  _Recorder(super.ref);
  void show(IndoorRecorderState s) => state = s;
}

IndoorRecorderState _state(
  IndoorPhase phase, {
  bool autoPaused = false,
  String type = 'running',
  double? meters = 3420,
  int elapsedMs = 1143000,
}) {
  final c = IndoorCapture(
    id: 'run',
    startedAt: DateTime.utc(2026, 12, 24),
    device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
    machine: FtmsMachine.treadmill,
    dataProtocol: 'manual',
    activityTypeOverride: type,
    name: 'Morning',
  )..elapsedMs = elapsedMs;
  if (meters != null) c.totals['d'] = meters;
  return IndoorRecorderState(
    phase: phase,
    capture: c,
    autoPaused: autoPaused,
    live: const {'spd': 2.68, 'hr': 142},
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l = AppLocalizationsEn();
  List<String> values(Map<String, Object> c) => [
    for (final f in c['figures']! as List) (f as Map)['value'] as String,
  ];

  test('time, pace, distance and heart rate; only what there is', () {
    final run = recordingLiveContent(_state(IndoorPhase.recording), l)!;
    expect(run['elapsed'], 1143);
    expect(run['running'], isTrue);
    expect(values(run), ['6:13', '3.42', '142']);
    final ride = recordingLiveContent(
      _state(IndoorPhase.recording, type: 'cycling'),
      l,
    )!;
    expect(values(ride).first, '9.6');
    final timeOnly = recordingLiveContent(
      _state(IndoorPhase.recording, meters: null),
      l,
    )!;
    expect(values(timeOnly), ['142']);
  });

  test('paused by hand or by itself the time stands', () {
    final paused = recordingLiveContent(_state(IndoorPhase.paused), l)!;
    expect((paused['running'], paused['status']), (false, 'Paused'));
    expect(values(paused).first, '--:--');
    final standing = recordingLiveContent(
      _state(IndoorPhase.recording, autoPaused: true),
      l,
    )!;
    expect((standing['running'], standing['status']), (false, 'Auto-paused'));
    expect(recordingLiveContent(_state(IndoorPhase.saved), l), isNull);
  });

  test('sent at once on a change, else every few seconds, and ended', () async {
    const channel = MethodChannel('fjelia/test_recording_activity');
    final calls = <String>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    late _Recorder recorder;
    final display = Provider(
      (ref) => RecordingLiveActivity(ref, channel: channel),
    );
    final container = ProviderContainer(
      overrides: [
        indoorRecorderProvider.overrideWith((ref) => recorder = _Recorder(ref)),
      ],
    );
    addTearDown(container.dispose);
    container.read(display);
    await pumpEventQueue();
    expect(calls, ['end'], reason: 'what an ended app left behind');
    recorder
      ..show(_state(IndoorPhase.recording))
      ..show(_state(IndoorPhase.recording, elapsedMs: 1144000))
      ..show(_state(IndoorPhase.recording, elapsedMs: 1145000));
    await pumpEventQueue();
    expect(calls, ['end', 'show']);
    recorder.show(_state(IndoorPhase.recording, autoPaused: true));
    recorder.show(_state(IndoorPhase.saved));
    recorder.show(const IndoorRecorderState());
    await pumpEventQueue();
    expect(calls, ['end', 'show', 'show', 'end']);
  });
}
