import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/widgets/activity_blood_pressure_card.dart';
import 'package:fjelia/widgets/activity_splits_card.dart';
import 'package:fjelia/providers/activity_blood_pressure_provider.dart';
import 'package:fjelia/providers/ecg_provider.dart';
import 'package:fjelia/providers/belt_speed_provider.dart';
import 'package:fjelia/providers/indoor_recording_provider.dart';
import 'package:fjelia/services/belt_speed_camera.dart';
import 'package:fjelia/services/ftms_device_service.dart'
    show IndoorHeartRateService;
import 'package:fjelia_core/models/spot_hrv.dart' show H10HeartRatePacket;
import 'package:fjelia_core/models/training_device.dart';
import 'package:fjelia_core/services/activity_splits.dart';
import 'package:fjelia/providers/polar_h10_provider.dart';
import 'package:fjelia/screens/activities/activities_screen.dart';
import 'package:fjelia/screens/ocr/manual_entry_sheet.dart';
import 'package:fjelia/screens/strain/activity_detail_sheet.dart';
import 'package:fjelia/services/ecg_storage_service.dart';
import 'package:fjelia/services/record_setup_store.dart';
import 'package:fjelia/theme/app_theme.dart';
import 'package:fjelia/theme/fjelia_style.dart';
import 'package:fjelia/widgets/ecg_sheet.dart';
import 'package:fjelia/widgets/manual_activity_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _PreviewIndoor extends IndoorRecorder {
  _PreviewIndoor(
    super.ref,
    IndoorCapture capture, {
    IndoorPhase phase = IndoorPhase.paused,
    BeltSpeedReading? camera,
  }) {
    state = IndoorRecorderState(
      phase: phase,
      device: capture.device,
      machine: capture.machine,
      capture: capture,
      connected: false,
      live: const {'spd': 2.68, 'hr': 142, 'incline': 3.5},
      camera: camera,
    );
  }
  @override
  Future<void> disconnectIdle() async {}

  double? incline;
  @override
  double? get manualIncline => incline;
  @override
  void setIncline(double percent) {
    incline = percent;
    // A fresh state, so the screen shows it.
    state = IndoorRecorderState(
      phase: state.phase,
      device: state.device,
      machine: state.machine,
      capture: state.capture,
      connected: false,
      live: {...state.live, 'incline': percent},
      camera: state.camera,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Real fonts only for preview screenshots, as in screen_views_test.
  setUpAll(() async {
    if (Platform.environment['FJELIA_UI_PREVIEW_DIR'] == null) return;
    final font = File('/System/Library/Fonts/Supplemental/Arial.ttf');
    if (font.existsSync()) {
      final loader = FontLoader('Roboto')
        ..addFont(Future.value(ByteData.sublistView(await font.readAsBytes())));
      await loader.load();
    }
    try {
      final icons = FontLoader('MaterialIcons')
        ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await icons.load();
    } catch (_) {}
  });
  late AppDatabase db;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() async {
    await db.close();
  });

  Widget app(
    Widget child, {
    List<Override> overrides = const [],
    Locale locale = const Locale('en'),
    H10Device? h10,
    bool light = false,
  }) => ProviderScope(
    overrides: [
      databaseProvider.overrideWithValue(db),
      polarH10PairedProvider.overrideWith((ref) async => h10),
      indoorPairedProvider.overrideWith((ref) async => null),
      indoorHeartRatePairedProvider.overrideWith((ref) async => null),
      ...overrides,
    ],
    child: MaterialApp(
      theme: light ? AppTheme.light() : AppTheme.dark(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: RepaintBoundary(
          key: const ValueKey('preview'),
          // The colour of the app's sheets, so previews look as on a phone.
          child: ColoredBox(color: const Color(0xFF111111), child: child),
        ),
      ),
    ),
  );

  Future<void> screenshot(WidgetTester tester, String name) async {
    final output = Platform.environment['FJELIA_UI_PREVIEW_DIR'];
    if (output == null) return;
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(const ValueKey('preview')),
    );
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: 2);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      final dir = await Directory(output).create(recursive: true);
      await File('${dir.path}/$name.png')
          .writeAsBytes(png!.buffer.asUint8List());
    });
  }

  testWidgets('plus menu exposes ECG and one place to record any activity', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(app(const ManualEntrySheet()));
    await tester.pumpAndSettle();
    await screenshot(tester, 'plus-menu');
    // One live entry on top, then the topics.
    expect(find.text('Start workout'), findsOneWidget);
    expect(find.text('Indoor Training'), findsNothing);
    for (final group in ['TRAINING', 'HEART & CIRCULATION', 'RECOVERY']) {
      await tester.scrollUntilVisible(find.text(group), 200);
      expect(find.text(group), findsOneWidget);
    }
    await tester.scrollUntilVisible(find.text('Record ECG'), -200);
    await tester.ensureVisible(find.text('Record ECG'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record ECG'));
    await tester.pumpAndSettle();
    expect(find.byType(EcgSheet), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('logging a workout shows its form in German too', (tester) async {
    await tester.pumpWidget(
      app(const ManualEntrySheet(), locale: const Locale('de')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Training nachtragen'));
    await tester.pumpAndSettle();
    // The form is looked up by its id, not by the translated label.
    expect(find.byType(TextField), findsNWidgets(5));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  Finder switchOf(String key) => find.descendant(
    of: find.byKey(ValueKey(key)),
    matching: find.byType(Switch),
  );
  VoidCallback? startAction(WidgetTester tester) => tester
      .widget<GestureDetector>(
        find
            .descendant(
              of: find.byKey(const ValueKey('record-start')),
              matching: find.byType(GestureDetector),
            )
            .first,
      )
      .onTap;
  Future<void> pickSport(WidgetTester tester, String sport) async {
    await tester.tap(find.byKey(const ValueKey('record-sport')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(sport).last);
    await tester.pumpAndSettle();
  }

  testWidgets('manual run setup exposes ECG and supports time-only recording', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(app(const ManualActivitySheet()));
    await tester.pumpAndSettle();
    await screenshot(tester, 'record-setup');
    expect(find.text('Running'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
    expect(find.text('ECG'), findsOneWidget);
    expect(find.text('Heart rate'), findsOneWidget);
    expect(find.text('GPS'), findsNWidgets(2));
    // Without an H10 or any sensor both are off, and the start is free.
    expect(tester.widget<Switch>(switchOf('record-ecg')).value, isFalse);
    expect(tester.widget<Switch>(switchOf('record-hr')).value, isFalse);
    expect(startAction(tester), isNotNull);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('heart rate: the wearables to choose from with their live '
      'pulse; another than the H10 switches the ECG off', (tester) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      app(
        const ManualActivitySheet(),
        h10: const H10Device('h10', 'Polar H10 1C4BC83B', 0),
        overrides: [
          indoorActionsProvider.overrideWith(_HrActions.new),
          indoorHeartRateFactoryProvider.overrideWithValue(_LiveHr.new),
        ],
      ),
    );
    await tester.pumpAndSettle();
    bool ecgOn() => tester.widget<Switch>(switchOf('record-ecg')).value;
    expect(ecgOn(), isTrue);
    // With the ECG on, the heart rate row still opens the choice.
    await tester.ensureVisible(find.byKey(const ValueKey('record-hr')));
    await tester.tap(find.text('Heart rate'));
    await tester.pumpAndSettle();
    expect(find.text('WHOOP 5.0'), findsOneWidget);
    expect(find.text('72 bpm'), findsNWidgets(2));
    expect(
      find.text('The ECG needs the H10: another device switches the ECG off.'),
      findsOneWidget,
    );
    await tester.tap(find.text('WHOOP 5.0'));
    await tester.pumpAndSettle();
    expect(ecgOn(), isFalse);
    expect(find.text('WHOOP 5.0'), findsOneWidget, reason: 'the row says it');
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('starts as last recorded: the sport, and each sport its own '
      'switches', (tester) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await saveRecordSetups((
      sport: 'walking',
      bySport: const {
        'walking': RecordSetup(gps: false, ecg: false, bp: false),
        'running': RecordSetup(),
      },
    ));
    await tester.pumpWidget(
      app(
        const ManualActivitySheet(),
        h10: const H10Device('h10', 'Polar H10', 0),
      ),
    );
    await tester.pumpAndSettle();
    bool on(String key) => tester.widget<Switch>(switchOf(key)).value;
    expect(find.text('Walking'), findsOneWidget);
    expect(
      (on('record-gps'), on('record-ecg'), on('record-hr'), on('record-bp')),
      (false, false, true, false),
    );
    await pickSport(tester, 'Running');
    expect(
      (on('record-gps'), on('record-ecg'), on('record-hr'), on('record-bp')),
      (true, true, true, true),
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('automatic laps and spoken times: chosen per sport, an example '
      'is said', (tester) async {
    tester.view.physicalSize = const Size(390, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final said = <String>[];
    const channel = MethodChannel('fjelia/speech');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      said.add((call.arguments as Map)['text'] as String);
      return null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await saveRecordSetups((
      sport: 'running',
      bySport: const {'cycling': RecordSetup(autoLapKm: 10)},
    ));
    await tester.pumpWidget(app(const ManualActivitySheet()));
    await tester.pumpAndSettle();
    bool on(String key) => tester.widget<Switch>(switchOf(key)).value;
    expect((on('record-autolap'), on('record-spoken')), (false, false));
    await tester.tap(switchOf('record-autolap'));
    await tester.pumpAndSettle();
    expect(find.text('A new lap every 1 km. Tap to change.'), findsOneWidget);
    await tester.tap(find.text('Automatic laps'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2 km'));
    await tester.pumpAndSettle();
    expect(find.text('A new lap every 2 km. Tap to change.'), findsOneWidget);
    await tester.tap(switchOf('record-spoken'));
    await tester.pumpAndSettle();
    expect(said.single, contains('Last kilometre: 5 minutes 42 seconds'));
    await screenshot(tester, 'record-options');
    await pickSport(tester, 'Cycling');
    expect(find.text('A new lap every 10 km. Tap to change.'), findsOneWidget);
    // Without a distance there is nothing to lap or to say.
    await tester.tap(switchOf('record-gps'));
    await tester.pumpAndSettle();
    expect(find.text('Automatic laps'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('automatic laps like the splits are not shown twice', (
    tester,
  ) async {
    Future<void> show(double meters) => tester.pumpWidget(
      app(
        SingleChildScrollView(
          child: ActivitySplitsView(
            splits: const [
              ActivitySplit(index: 0, meters: 1000, seconds: 312),
              ActivitySplit(index: 1, meters: 1000, seconds: 298),
            ],
            laps: [
              RecordedLap(index: 0, seconds: 312, meters: meters, auto: true),
              const RecordedLap(index: 1, seconds: 298, meters: 1000),
            ],
          ),
        ),
      ),
    );
    await show(1000);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('activity-splits')), findsOneWidget);
    expect(find.byKey(const ValueKey('activity-laps')), findsNothing);
    await show(500);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('activity-laps')), findsOneWidget);
  });

  testWidgets('kilometre times and laps of a run', (tester) async {
    tester.view.physicalSize = const Size(390, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      app(
        const SingleChildScrollView(
          child: ActivitySplitsView(
            splits: [
              ActivitySplit(
                index: 0,
                meters: 1000,
                seconds: 312,
                heartRate: 141,
                climb: 12,
              ),
              ActivitySplit(
                index: 1,
                meters: 1000,
                seconds: 298,
                heartRate: 152,
                climb: -8,
              ),
              ActivitySplit(
                index: 2,
                meters: 420,
                seconds: 130,
                heartRate: 158,
                climb: 0,
              ),
            ],
            laps: [
              RecordedLap(index: 0, seconds: 610, meters: 2000),
              RecordedLap(index: 1, seconds: 130, meters: 420),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await screenshot(tester, 'splits');
    for (final text in [
      '5:12/km',
      '4:58/km',
      '2.4',
      '+12 m',
      '10:10',
      '2.00 km',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('light: the options are a light card', (tester) async {
    Fjelia.style = FjeliaStyle.light;
    addTearDown(() => Fjelia.style = FjeliaStyle.dark);
    await tester.pumpWidget(app(const ManualActivitySheet(), light: true));
    await tester.pumpAndSettle();
    await screenshot(tester, 'record-setup-light');
    final cards = tester.widgetList<Container>(
      find.ancestor(
        of: find.byKey(const ValueKey('record-gps')),
        matching: find.byType(Container),
      ),
    );
    expect(
      cards.any(
        (c) =>
            c.decoration is BoxDecoration &&
            (c.decoration! as BoxDecoration).color == const Color(0xFFFFFFFF),
      ),
      isTrue,
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('a saved recording opens its activity and its share menu', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final start = DateTime.utc(2026, 12, 24, 9);
    final c = IndoorCapture(
      id: 'manual_saved',
      startedAt: start,
      device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
      machine: FtmsMachine.treadmill,
      dataProtocol: 'manual',
      activityTypeOverride: 'running',
      name: 'Running',
    );
    c.elapsedMs = 600000;
    await tester.runAsync(
      () => db
          .into(db.activityRecords)
          .insert(
            ActivityRecordsCompanion.insert(
              activityId: c.id,
              name: c.name,
              type: 'running',
              startDate: start,
              durationSeconds: 600,
            ),
          ),
    );
    await tester.pumpWidget(
      app(
        const ManualActivitySheet(),
        overrides: [
          indoorRecorderProvider.overrideWith(
            (ref) => _PreviewIndoor(ref, c, phase: IndoorPhase.saved),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await screenshot(tester, 'record-saved');
    Future<void> tap(String key) async {
      await tester.tap(find.byKey(ValueKey(key)));
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    await tap('record-share');
    expect(find.text('Share as FIT file'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tap('record-open');
    expect(find.byType(ActivityDetailSheet), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('a live run shows time, pace and distance big', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final c = IndoorCapture(
      id: 'run-preview',
      startedAt: DateTime.utc(2026, 11, 5),
      device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
      machine: FtmsMachine.treadmill,
      dataProtocol: 'manual',
      activityTypeOverride: 'running',
      name: 'Running',
      gpsEnabled: true,
    );
    c.totals['d'] = 3420;
    c.elapsedMs = 1143000;
    c.events.add({
      'type': 'lap',
      'ended_at': '2026-11-05T00:10:00Z',
      'timer_seconds': 600,
      'distance_m': 1800,
    });
    c.samples.addAll([
      for (var t = 0; t <= 1143; t++) {'timer': t, 'd': t * 3420 / 1143},
    ]);
    await tester.pumpWidget(
      app(
        const ManualActivitySheet(),
        overrides: [
          indoorRecorderProvider.overrideWith(
            (ref) => _PreviewIndoor(ref, c, phase: IndoorPhase.recording),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await screenshot(tester, 'record-live');
    expect(find.text('00:19:03'), findsOneWidget);
    // 2.68 m/s is 6:13 per kilometre.
    expect(find.text('6:13'), findsOneWidget);
    expect(find.text('3.42'), findsOneWidget);
    expect(find.text('142'), findsOneWidget);
    expect(find.byKey(const ValueKey('record-pause')), findsOneWidget);
    expect(find.byKey(const ValueKey('record-lap')), findsOneWidget);
    expect(find.text('Lap 2'), findsOneWidget);
    expect(find.text('9:03 · 1.62 km'), findsOneWidget);
    expect(find.text('5:34/km'), findsOneWidget);
    expect(find.byKey(const ValueKey('record-map')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets(
    'a run shows its pace big, and a tap switches it to km/h and back',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final c = IndoorCapture(
        id: 'treadmill-camera',
        startedAt: DateTime.utc(2026, 12, 6),
        device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
        machine: FtmsMachine.treadmill,
        dataProtocol: 'manual',
        activityTypeOverride: 'treadmill_running',
        name: 'Treadmill run',
      );
      await tester.pumpWidget(
        app(
          const ManualActivitySheet(),
          overrides: [
            indoorRecorderProvider.overrideWith(
              (ref) => _PreviewIndoor(
                ref,
                c,
                phase: IndoorPhase.recording,
                camera: const BeltSpeedReading(speed: 2.68, state: 'lap'),
              ),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      // 2.68 m/s: 6:13 per kilometre first, 9.6 km/h after a tap.
      expect(find.text('6:13'), findsOneWidget);
      expect(find.text('CAMERA MEASURING'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('record-primary-switch')));
      await tester.pumpAndSettle();
      expect(find.text('9.6'), findsOneWidget);
      expect(find.text('6:13'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('record-primary-switch')));
      await tester.pumpAndSettle();
      expect(find.text('6:13'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'a treadmill run the phone records takes its incline by hand: − and + '
    'by half a percent, a tap on it to type it',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final c = IndoorCapture(
        id: 'treadmill-incline',
        startedAt: DateTime.utc(2026, 12, 7),
        device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
        machine: FtmsMachine.treadmill,
        dataProtocol: 'manual',
        activityTypeOverride: 'treadmill_running',
        name: 'Treadmill run',
      );
      late _PreviewIndoor recorder;
      await tester.pumpWidget(
        app(
          const ManualActivitySheet(),
          overrides: [
            indoorRecorderProvider.overrideWith(
              (ref) => recorder = _PreviewIndoor(
                ref,
                c,
                phase: IndoorPhase.recording,
                camera: const BeltSpeedReading(speed: 0.67, state: 'lap'),
              ),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      final up = find.byKey(const ValueKey('record-incline-up'));
      await tester.ensureVisible(up);
      await tester.tap(up);
      await tester.pumpAndSettle();
      await tester.tap(up);
      await tester.pumpAndSettle();
      expect(recorder.incline, 1.0);
      expect(find.text('1.0%'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('record-incline-down')));
      await tester.pumpAndSettle();
      expect(recorder.incline, .5);
      await tester.tap(find.byKey(const ValueKey('record-incline')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('record-incline-field')),
        '7,5',
      );
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(recorder.incline, 7.5);
      expect(find.text('7.5%'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets('the camera that lost the belt says so', (tester) async {
    final c = IndoorCapture(
      id: 'treadmill-camera-lost',
      startedAt: DateTime.utc(2026, 12, 6),
      device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
      machine: FtmsMachine.treadmill,
      dataProtocol: 'manual',
      activityTypeOverride: 'treadmill_running',
      name: 'Treadmill run',
    );
    await tester.pumpWidget(
      app(
        const ManualActivitySheet(),
        overrides: [
          indoorRecorderProvider.overrideWith(
            (ref) => _PreviewIndoor(
              ref,
              c,
              phase: IndoorPhase.recording,
              camera: const BeltSpeedReading(
                speed: null,
                state: 'trackingLost',
              ),
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('CAMERA: BELT NOT IN VIEW'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets(
    'a treadmill run without a machine offers the iPhone camera where it '
    'has LiDAR, and only for a treadmill',
    (tester) async {
      await tester.pumpWidget(
        app(
          const ManualActivitySheet(),
          overrides: [
            beltSpeedAvailableProvider.overrideWith((ref) async => true),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('record-camera')), findsNothing);
      await pickSport(tester, 'Treadmill run');
      expect(find.byKey(const ValueKey('record-camera')), findsOneWidget);
      expect(find.text('Speed from the iPhone camera'), findsOneWidget);
      final camera = tester.widget<Switch>(switchOf('record-camera'));
      expect(camera.value, isFalse);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      // Without LiDAR, no such option.
      await tester.pumpWidget(
        app(
          const ManualActivitySheet(),
          overrides: [
            beltSpeedAvailableProvider.overrideWith((ref) async => false),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await pickSport(tester, 'Treadmill run');
      expect(find.byKey(const ValueKey('record-camera')), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets('a treadmill run offers the Bluetooth treadmill', (tester) async {
    await tester.pumpWidget(app(const ManualActivitySheet()));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('record-machine')), findsNothing);
    await pickSport(tester, 'Treadmill run');
    expect(find.byKey(const ValueKey('record-machine')), findsOneWidget);
    expect(
      find.text('Connect treadmill (Bluetooth, optional)'),
      findsOneWidget,
    );
    // No GPS indoors.
    final gps = tester.widget<Switch>(switchOf('record-gps'));
    expect(gps.value, isFalse);
    expect(gps.onChanged, isNull);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('indoor cycling waits for its machine before it starts', (
    tester,
  ) async {
    await tester.pumpWidget(app(const ManualActivitySheet()));
    await tester.pumpAndSettle();
    await pickSport(tester, 'Indoor cycling');
    expect(find.text('Choose equipment'), findsOneWidget);
    // ECG and heart rate are off without a sensor: only the machine is
    // missing.
    expect(startAction(tester), isNull);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  Future<EcgRecording> ecgRow(WidgetTester tester, {String? activityId}) async {
    late EcgRecording row;
    await tester.runAsync(() async {
      final repo = EcgStorageService(db);
      final id = await repo.begin(
        deviceId: 'h10',
        deviceName: 'Polar H10',
        rate: 130,
        resolution: 14,
        activityId: activityId,
      );
      await repo.append(
        id,
        [
          EcgChunk(
            offsetUs: 0,
            microvolts: [for (var i = 0; i < 1300; i++) i % 130 == 0 ? 900 : 0],
          ),
        ],
        0,
        count: 1300,
        durationMs: 10000,
        gaps: 0,
      );
      await repo.finish(id, interrupted: false);
      row = (await repo.recording(id))!;
    });
    return row;
  }

  testWidgets('blood pressure sits apart on its own time axis', (tester) async {
    final start = DateTime.utc(2026, 11, 5, 8);
    final c = IndoorCapture(
      id: 'bp-preview',
      startedAt: start,
      device: const TrainingDevice(id: 'phone', name: 'Fjelia'),
      machine: FtmsMachine.treadmill,
      dataProtocol: 'manual',
      activityTypeOverride: 'running',
      name: 'Running',
      includeBloodPressure: true,
    );
    c.event('start', start);
    c.samples.add({
      't': start.add(const Duration(minutes: 40)).millisecondsSinceEpoch,
    });
    BpMeasurement reading(int minutes, int sys) => BpMeasurement(
      sampleCount: 1,
      kind: 'measured',
      id: minutes,
      measuredAt: start.add(Duration(minutes: minutes)),
      timezone: 'UTC',
      systolic: sys,
      diastolic: 80,
      heartRate: 120,
      measurementType: 'POD',
    );
    Future<void> show(List<BpMeasurement> rows) async {
      // A fresh scope, so the override of the previous case does not stay.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        app(
          SingleChildScrollView(child: ActivityBloodPressureCard(capture: c)),
          overrides: [
            activityBloodPressureProvider.overrideWith(
              (ref, start) => Stream.value(rows),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
    }

    // During the activity: the chart and the reading.
    await show([reading(20, 142), reading(55, 130)]);
    expect(find.byKey(const ValueKey('activity-bp-chart')), findsOneWidget);
    expect(find.textContaining('142/80 mmHg'), findsOneWidget);
    // After the end it does not count.
    expect(find.textContaining('130/80'), findsNothing);
    // Nothing measured while moving: say why instead of an empty chart.
    await show([reading(55, 130)]);
    expect(find.byKey(const ValueKey('activity-bp-chart')), findsNothing);
    expect(find.textContaining('Cuffs often cannot measure'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('an ECG taken during an activity shows in its details', (
    tester,
  ) async {
    await ecgRow(tester, activityId: 'run-1');
    await tester.pumpWidget(
      app(
        const SingleChildScrollView(
          child: ActivityEcgCard(activityId: 'run-1'),
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(find.text('ECG'), findsOneWidget);
    expect(find.text('Polar H10'), findsOneWidget);
    expect(find.byType(EcgWaveform), findsOneWidget);
    // Another activity has none.
    await tester.pumpWidget(
      app(
        const SingleChildScrollView(
          child: ActivityEcgCard(activityId: 'other'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Polar H10'), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('an ECG of its own is an entry of the history', (tester) async {
    await ecgRow(tester);
    await ecgRow(tester, activityId: 'run-1');
    await tester.pumpWidget(
      app(
        const SingleChildScrollView(
          child: ActivityHistory(showHeader: false, monthMode: true),
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    // Only the one without an activity.
    expect(find.byType(EcgHistoryTile), findsOneWidget);
    expect(find.text('ECG · Polar H10'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets(
    'ECG waveform review supports zoom and horizontal navigation on a small phone',
    (tester) async {
      tester.view.physicalSize = const Size(320, 740);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final repo = EcgStorageService(db);
      late EcgRecording row;
      await tester.runAsync(() async {
        final id = await repo.begin(
          deviceId: 'h10',
          deviceName: 'Polar H10',
          rate: 130,
          resolution: 14,
        );
        final raw = [
          for (var i = 0; i < 1560; i++)
            (80 * math.sin(i / 8) +
                    (i % 130 == 25
                        ? 1000
                        : i % 130 == 27
                        ? -350
                        : 0))
                .round(),
        ];
        await repo.append(
          id,
          [EcgChunk(offsetUs: 0, microvolts: raw)],
          0,
          count: raw.length,
          durationMs: 12000,
          gaps: 0,
        );
        await repo.finish(id, interrupted: false);
        row = (await repo.recording(id))!;
      });
      await tester.pumpWidget(app(EcgDetailSheet(recording: row)));
      await tester.pumpAndSettle();
      expect(find.text('Export waveform (CSV)'), findsOneWidget);
      expect(find.text('100% sample coverage'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('ecg-zoom-in')));
      await tester.pumpAndSettle();
      final slider = tester.widget<Slider>(find.byType(Slider));
      slider.onChanged!(4);
      await tester.pump();
      expect(find.text('4.0–6.5 s · µV'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await screenshot(tester, 'ecg-review');
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'Matrix screen explains recording-only mode and omits equipment control',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final c = IndoorCapture(
        id: 'matrix-preview',
        startedAt: DateTime.utc(2026, 11, 5),
        device: const TrainingDevice(
          id: 'matrix',
          name: 'Matrix Performance TouchXL',
        ),
        machine: FtmsMachine.treadmill,
        name: 'Indoor endurance run',
        steps: const [
          IndoorStep(label: 'warmup', seconds: 300, zone: 1),
          IndoorStep(label: 'interval', seconds: 1200, zone: 2),
        ],
      );
      c.totals['d'] = 2350;
      c.elapsedMs = 900000;
      await tester.pumpWidget(
        app(
          const ManualActivitySheet(),
          overrides: [
            indoorRecorderProvider.overrideWith(
              (ref) => _PreviewIndoor(ref, c),
            ),
            indoorPendingProvider.overrideWith((ref) => Stream.value([])),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining('remote control has not been verified'),
        findsOneWidget,
      );
      expect(find.text('Allow equipment control'), findsNothing);
      expect(find.text('2.35'), findsOneWidget);
      expect(find.text('00:15:00'), findsOneWidget);
      // Paused: resume and finish as big buttons.
      expect(find.byKey(const ValueKey('record-resume')), findsOneWidget);
      expect(find.byKey(const ValueKey('record-finish')), findsOneWidget);
      expect(tester.takeException(), isNull);
      await screenshot(tester, 'matrix-indoor');
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );
}

class _HrActions extends IndoorActions {
  _HrActions(super.ref);
  @override
  Future<List<TrainingDevice>> scanHeartRate() async => const [
    TrainingDevice(id: 'ownoop:s', name: 'WHOOP 5.0'),
    TrainingDevice(id: 'h10', name: 'Polar H10 1C4BC83B'),
  ];
}

class _LiveHr implements IndoorHeartRateService {
  final _c = StreamController<H10HeartRatePacket>.broadcast();
  @override
  Stream<H10HeartRatePacket> get packets => _c.stream;
  @override
  Future<void> connect(TrainingDevice device) async =>
      scheduleMicrotask(() => _c.add(const H10HeartRatePacket(72, [], true)));
  @override
  Future<void> dispose() => _c.close();
}
