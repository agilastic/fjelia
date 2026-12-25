import 'package:fjelia/l10n/app_localizations_de.dart';
import 'package:fjelia/l10n/app_localizations_en.dart';
import 'package:fjelia/providers/indoor_recording_provider.dart';
import 'package:fjelia/providers/spoken_splits.dart';
import 'package:fjelia_core/services/activity_splits.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Recorder extends IndoorRecorder {
  _Recorder(super.ref);
  void show(IndoorRecorderState s) => state = s;
}

final _start = DateTime.utc(2026, 12, 25);

IndoorCapture _capture({bool spoken = true}) => IndoorCapture(
  id: 'run',
  startedAt: _start,
  device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
  machine: FtmsMachine.treadmill,
  dataProtocol: 'manual',
  activityTypeOverride: 'running',
  name: 'Run',
  spokenSplits: spoken,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a run hears time, last kilometre and heart rate', () {
    const mark = (
      split: ActivitySplit(
        index: 11,
        meters: 1000,
        seconds: 310,
        heartRate: 145.4,
      ),
      seconds: 3661.0,
      meters: 12000.0,
    );
    expect(
      spokenSplitText(mark, 'running', AppLocalizationsEn()),
      '12 kilometres. Time: 1 hour 1 minute 1 second. '
      'Last kilometre: 5 minutes 10 seconds. Heart rate: 145.',
    );
    expect(
      spokenSplitText(mark, 'running', AppLocalizationsDe()),
      '12 Kilometer. Zeit: 1 Stunde 1 Minute 1 Sekunde. '
      'Letzter Kilometer: 5 Minuten 10 Sekunden. Puls: 145.',
    );
  });

  test('a ride hears its speed; no heart rate, no word of it', () {
    const mark = (
      split: ActivitySplit(index: 0, meters: 5000, seconds: 600),
      seconds: 600.0,
      meters: 5000.0,
    );
    expect(
      spokenSplitText(mark, 'cycling', AppLocalizationsEn()),
      '5 kilometres. Time: 10 minutes. '
      'Last 5 kilometres: 30.0 kilometres per hour.',
    );
  });

  test('a planned step: its name, amount and target; ahead without target', () {
    const step = IndoorStep(
      label: 'interval',
      seconds: 270,
      target: 'heart.rate.zone',
      low: 160,
      high: 170,
      zone: 4,
    );
    final en = AppLocalizationsEn(), de = AppLocalizationsDe();
    expect(
      spokenStepText((step: step, soon: false), en),
      'Interval. 4 minutes 30 seconds. Heart rate 160 to 170.',
    );
    expect(
      spokenStepText((step: step, soon: true), de),
      'In 10 Sekunden: Intervall. 4 Minuten 30 Sekunden.',
    );
    expect(
      spokenStepText((
        step: const IndoorStep(label: 'recovery', meters: 400, zone: 1),
        soon: false,
      ), en),
      'Recovery. 400 metres. Zone 1.',
    );
    expect(
      spokenStepText((
        step: const IndoorStep(
          label: 'interval',
          meters: 2000,
          target: 'pace.zone',
          low: 3.7037,
          high: 4,
        ),
        soon: false,
      ), en),
      'Interval. 2 kilometres. '
      'Pace from 4 minutes 30 seconds to 4 minutes 10 seconds.',
    );
    expect(
      spokenStepText((step: null, soon: false), en),
      'Planned intervals complete.',
    );
  });

  test('said once a kilometre, only while recording and switched on', () async {
    const channel = MethodChannel('fjelia/test_speech');
    final said = <String>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      said.add((call.arguments as Map)['text'] as String);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    Future<void> run(IndoorCapture c) async {
      late _Recorder recorder;
      final spoken = Provider((ref) => SpokenSplits(ref, channel: channel));
      final container = ProviderContainer(
        overrides: [
          indoorRecorderProvider.overrideWith(
            (ref) => recorder = _Recorder(ref),
          ),
        ],
      );
      container.read(spoken);
      container.read(indoorRecorderProvider);
      void at(int seconds, double meters) {
        c.totals['d'] = meters;
        c.snapshot(_start.add(Duration(seconds: seconds)), seconds * 1000);
        recorder.show(
          IndoorRecorderState(phase: IndoorPhase.recording, capture: c),
        );
      }

      at(0, 0);
      at(299, 990);
      at(302, 1001);
      at(303, 1004);
      recorder.show(IndoorRecorderState(phase: IndoorPhase.paused, capture: c));
      await pumpEventQueue();
      container.dispose();
    }

    await run(_capture(spoken: false));
    expect(said, isEmpty);
    await run(_capture());
    expect(said, hasLength(1));
    expect(said.single, startsWith('1 kilometre.'));
  });
}
