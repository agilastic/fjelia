import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/activity_background_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/indoor_recording_provider.dart';
import 'package:fjelia/providers/live_tracking_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_activity_background.dart';
import '../support/fake_keychain.dart';

/// races.fjelia.com as the app sees it: every request, and a switch for a
/// dead spot.
class _Server {
  final requests =
      <({String method, String path, Map<String, dynamic> body})>[];
  bool offline = false;
  int lastT = 0;

  Future<({int status, List<int> body})> call(
    String method,
    Uri url, {
    Map<String, String> headers = const {},
    List<int>? body,
    bool gzip = false,
  }) async {
    if (offline) throw const SocketException('No route to host');
    // The app's HTTP call compresses; this one takes the plain body.
    final raw = body;
    final json = raw == null
        ? <String, dynamic>{}
        : jsonDecode(utf8.decode(raw)) as Map<String, dynamic>;
    requests.add((method: method, path: url.path, body: json));
    String answer = '{}';
    if (url.path == '/v1/live/profiles') answer = '{"id":"p1","token":"tok"}';
    if (url.path == '/v1/live/activities') answer = '{"id":"a1"}';
    return (status: 200, body: utf8.encode(answer));
  }

  List<({String method, String path, Map<String, dynamic> body})> get tracks =>
      requests.where((r) => r.path.endsWith('/track')).toList();

  /// Every point's time, in the order the server got them.
  List<int> get sentTimes => [
    for (final r in tracks)
      for (final p in r.body['points'] as List) (p as List).first as int,
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Live tracking is FjeliaPro, in the private package only.
  group('live tracking', skip: !liveTracking.isAvailable, () {
    late AppDatabase db;
    late ProviderContainer container;
    late FakeActivityBackground background;
    late IndoorRecorder recorder;
    late _Server server;

    Future<void> settle() => pumpEventQueue(times: 50);

    setUp(() async {
      FlutterSecureStorage.setMockInitialValues({});
      SharedPreferences.setMockInitialValues({
        'live_tracking_settings': jsonEncode(
          const LiveTrackingSettings(
            displayName: 'Anna Berg',
            consented: true,
            zones: [PrivacyZone(lat: 52, lng: 9, radiusM: 100)],
          ).toJson(),
        ),
      });
      db = AppDatabase(NativeDatabase.memory());
      background = FakeActivityBackground();
      server = _Server();
      container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          activityBackgroundProvider.overrideWithValue(background),
          liveApiProvider.overrideWithValue(liveTracking.client(server.call)),
        ],
      );
      recorder = container.read(indoorRecorderProvider.notifier);
    });

    tearDown(() async {
      if (container.read(indoorRecorderProvider).active)
        await recorder.discard();
      container.dispose();
      await Future<void>.delayed(Duration.zero);
      await background.dispose();
      await db.close();
    });

    /// A point of the recording [metres] north of home, [seconds] after its
    /// start. Straight into the recording's track: which fixes it keeps is the
    /// recorder's business, tested there.
    Future<void> move(int seconds, double metres) async {
      final capture = container.read(indoorRecorderProvider).capture!;
      capture.route.add({
        't': capture.startedAt
            .add(Duration(seconds: seconds))
            .millisecondsSinceEpoch,
        'lat': 52 + metres / 111195,
        'lng': 9,
        'accuracy': 5,
        'segment': 0,
      });
      await settle();
    }

    test(
      'a run published before the start goes out at once, on pause, after '
      'a dead spot and at the finish; nothing twice, nothing from home',
      () async {
        final tracker = container.read(liveTrackerProvider.notifier);
        await tracker.publish(
          const LivePublishRequest(
            name: 'Morning run',
            sport: 'running',
            visibility: LiveVisibility.public,
          ),
        );
        // The page is there before the start, its link can go out.
        final ahead = container.read(liveTrackerProvider);
        expect(ahead.url.toString(), 'https://races.fjelia.com/activity/a1');
        expect(ahead.sync, LiveSync.waiting);
        final create = server.requests.singleWhere(
          (r) => r.path == '/v1/live/activities',
        );
        expect(create.body['name'], 'Morning run');
        expect(create.body['visibility'], 'public');
        expect(create.body['sport'], 'running');
        expect(create.body['status'], 'created');
        expect(create.body['started_at'], isNull);
        expect(server.tracks, isEmpty);

        background.clock = 10000;
        await recorder.startManual(
          type: 'running',
          name: 'Run',
          recordGps: true,
        );
        await settle();
        // The start fills that page: no second one, live at once.
        expect(
          server.requests.where((r) => r.path == '/v1/live/activities'),
          hasLength(1),
        );
        expect(server.tracks, hasLength(1));
        expect(server.tracks.single.body['status'], 'live');
        final live = container.read(liveTrackerProvider);
        expect(live.url.toString(), 'https://races.fjelia.com/activity/a1');
        expect(live.sync, LiveSync.synced);

        // Leaving home (the first 100 m is a privacy zone) …
        for (var i = 1; i <= 8; i++) {
          await move(i, i * 30.0);
        }
        // … and a pause sends right away.
        await recorder.pause();
        await settle();
        expect(server.tracks.last.body['status'], 'paused');
        expect(server.sentTimes, hasLength(5)); // 120 m to 240 m
        for (final r in server.tracks) {
          for (final p in r.body['points'] as List) {
            expect((p as List)[1] as num, greaterThan(52 + 100 / 111195));
          }
        }

        // A dead spot: resuming cannot send; the points wait on the phone.
        server.offline = true;
        await recorder.resume();
        await settle();
        for (var i = 9; i <= 12; i++) {
          await move(i, i * 30.0);
        }
        expect(container.read(liveTrackerProvider).sync, LiveSync.offline);
        expect(
          container.read(indoorRecorderProvider).phase,
          IndoorPhase.recording,
        );

        // Back in coverage.
        server.offline = false;
        tracker.didChangeAppLifecycleState(AppLifecycleState.resumed);
        await settle();
        expect(server.tracks.last.body['status'], 'live');

        await move(13, 13 * 30.0);
        // The recording's own clock: 30 s, enough to save.
        background.clock = 40000;
        await recorder.finish();
        await settle();
        expect(server.tracks.last.body['status'], 'finished');
        final times = server.sentTimes;
        expect(times.toSet(), hasLength(times.length), reason: 'nothing twice');
        final route = container.read(indoorRecorderProvider).capture!.route;
        expect(times, [
          for (final p in route)
            if (p['lat']! > 52 + 100 / 111195) p['t']!.toInt(),
        ]);
        expect(times, hasLength(10));
        expect(container.read(liveTrackerProvider).activityId, isNull);
      },
    );

    test('sends go on with the phone locked, the token from before the '
        'update included', () async {
      final keychain = FakeKeychain()
        ..entries['live_tracking_token'] = const Entry(
          'tok',
          'unlocked',
          legacy: true,
        )
        ..install();
      addTearDown(keychain.remove);
      await container
          .read(liveSettingsProvider.notifier)
          .save(
            const LiveTrackingSettings(
              displayName: 'Anna Berg',
              consented: true,
              profileId: 'p1',
            ),
          );
      await container
          .read(liveTrackerProvider.notifier)
          .publish(
            const LivePublishRequest(
              name: 'Run',
              visibility: LiveVisibility.unlisted,
            ),
          );
      await recorder.startManual(type: 'running', name: 'Run', recordGps: true);
      await settle();
      final before = server.tracks.length;
      keychain.locked = true;
      await move(1, 30);
      await recorder.pause();
      await settle();
      expect(server.tracks.length, greaterThan(before));
      expect(server.tracks.last.body['points'], isNotEmpty);
      expect(container.read(liveTrackerProvider).sync, LiveSync.synced);
    });

    test('stopping hides the page at once and the recording goes on', () async {
      final tracker = container.read(liveTrackerProvider.notifier);
      await recorder.startManual(type: 'running', name: 'Run', recordGps: true);
      await tracker.publish(
        const LivePublishRequest(
          name: 'Run',
          visibility: LiveVisibility.unlisted,
        ),
      );
      await settle();
      expect(container.read(liveTrackerProvider).activityId, 'a1');
      await tracker.stop();
      final hide = server.requests.last;
      expect(hide.method, 'PATCH');
      expect(hide.body, {'visibility': 'private'});
      expect(container.read(liveTrackerProvider).on, isFalse);
      expect(
        container.read(indoorRecorderProvider).phase,
        IndoorPhase.recording,
      );
    });

    test('an indoor recording is never published; the page made ahead '
        'goes away', () async {
      final tracker = container.read(liveTrackerProvider.notifier);
      await tracker.publish(
        const LivePublishRequest(
          name: 'Run',
          visibility: LiveVisibility.public,
        ),
      );
      await recorder.startManual(type: 'running', name: 'Run');
      await settle();
      expect(server.tracks, isEmpty);
      expect(server.requests.last.method, 'DELETE');
      expect(server.requests.last.path, '/v1/live/activities/a1');
      expect(container.read(liveTrackerProvider).on, isFalse);
      await recorder.discard();
      await settle();
      expect(container.read(liveTrackerProvider).on, isFalse);
    });

    test(
      'switched off before the start: the page made ahead is deleted',
      () async {
        final tracker = container.read(liveTrackerProvider.notifier);
        await tracker.publish(
          const LivePublishRequest(
            name: 'Run',
            visibility: LiveVisibility.unlisted,
          ),
        );
        expect(container.read(liveTrackerProvider).url, isNotNull);
        await tracker.cancel();
        expect(server.requests.last.method, 'DELETE');
        expect(container.read(liveTrackerProvider).on, isFalse);
      },
    );

    test('offline when publishing: the page is made at the start', () async {
      final tracker = container.read(liveTrackerProvider.notifier);
      server.offline = true;
      await tracker.publish(
        const LivePublishRequest(
          name: 'Run',
          visibility: LiveVisibility.public,
        ),
      );
      final waiting = container.read(liveTrackerProvider);
      expect(
        (waiting.on, waiting.url, waiting.sync),
        (true, null, LiveSync.offline),
      );
      server.offline = false;
      await recorder.startManual(type: 'running', name: 'Run', recordGps: true);
      await settle();
      final create = server.requests.singleWhere(
        (r) => r.path == '/v1/live/activities',
      );
      expect(create.body['status'], 'live');
      expect(create.body['sport'], 'running');
      expect(container.read(liveTrackerProvider).url, isNotNull);
    });

    test(
      'a page made ahead survives a restart and is filled at the start',
      () async {
        await container
            .read(liveTrackerProvider.notifier)
            .publish(
              const LivePublishRequest(
                name: 'Race',
                sport: 'running',
                visibility: LiveVisibility.public,
              ),
            );
        container.dispose();
        container = ProviderContainer(
          overrides: [
            databaseProvider.overrideWithValue(db),
            activityBackgroundProvider.overrideWithValue(background),
            liveApiProvider.overrideWithValue(liveTracking.client(server.call)),
          ],
        );
        recorder = container.read(indoorRecorderProvider.notifier);
        container.read(liveTrackerProvider);
        await settle();
        final restored = container.read(liveTrackerProvider);
        expect(restored.activityId, 'a1');
        expect(restored.request?.name, 'Race');
        await recorder.startManual(
          type: 'running',
          name: 'Run',
          recordGps: true,
        );
        await settle();
        expect(
          server.requests.where((r) => r.path == '/v1/live/activities'),
          hasLength(1),
        );
        expect(server.tracks.single.body['status'], 'live');
      },
    );
  });
}
