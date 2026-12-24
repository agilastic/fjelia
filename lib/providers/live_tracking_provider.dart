import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fjelia_core/models/activity_location.dart';
import 'package:fjelia_core/services/live/live_tracking.dart';
import 'package:fjelia_service/fjelia_service.dart' show createLiveTracking;
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../services/background_keychain.dart';
import 'activity_background_provider.dart';
import 'database_provider.dart';
import 'indoor_recording_provider.dart';

export 'package:fjelia_core/services/live/live_tracking.dart';
export 'package:fjelia_service_api/fjelia_service_api.dart'
    show
        LiveActivityDraft,
        LiveApiException,
        LiveBatch,
        LiveStatus,
        LiveTrackingClient,
        LiveTrackingSettings,
        LiveVisibility,
        PrivacyZone;

/// FjeliaPro live tracking; unavailable in builds without the private
/// package.
final liveTracking = createLiveTracking();

/// races.fjelia.com's live API over the app's HTTP client; track batches go
/// gzip-compressed.
final liveApiProvider = Provider<LiveTrackingClient>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return liveTracking.client((
    method,
    url, {
    headers = const {},
    body,
    gzip = false,
  }) async {
    final request = http.Request(method, url)..headers.addAll(headers);
    if (body != null) {
      request.bodyBytes = gzip ? GZipCodec().encode(body) : body;
      if (gzip) request.headers['Content-Encoding'] = 'gzip';
    }
    final r = await http.Response.fromStream(
      await client.send(request).timeout(const Duration(seconds: 30)),
    );
    return (status: r.statusCode, body: r.bodyBytes);
  });
});

// ── Profile and defaults ──────────────────────────────────────────────────

final liveSettingsProvider =
    AsyncNotifierProvider<LiveSettingsNotifier, LiveTrackingSettings>(
      LiveSettingsNotifier.new,
    );

/// Settings → Live Tracking Profile. The settings stay on the phone; the
/// profile's token, the only key to its activities on the server, is kept in
/// the keychain.
class LiveSettingsNotifier extends AsyncNotifier<LiveTrackingSettings> {
  static const _key = 'live_tracking_settings';
  static const _tokenKey = 'live_tracking_token';

  /// Read for every send, also with the phone locked.
  static const _storage = BackgroundKeychain();

  @override
  Future<LiveTrackingSettings> build() async {
    final raw = (await SharedPreferences.getInstance()).getString(_key);
    if (raw == null) return const LiveTrackingSettings();
    try {
      return LiveTrackingSettings.fromJson(jsonDecode(raw));
    } on FormatException {
      return const LiveTrackingSettings();
    }
  }

  Future<String?> token() => _storage.read(key: _tokenKey);

  Future<void> save(LiveTrackingSettings s) async {
    final before = state.valueOrNull;
    await (await SharedPreferences.getInstance()).setString(
      _key,
      jsonEncode(s.toJson()),
    );
    state = AsyncData(s);
    // The name and colour on the server follow the phone's.
    final token = await this.token();
    if (token != null &&
        before != null &&
        (before.displayName != s.displayName || before.color != s.color) &&
        s.displayName.trim().isNotEmpty) {
      await ref
          .read(liveApiProvider)
          .updateProfile(
            token,
            displayName: s.displayName.trim(),
            color: s.color ?? '',
          );
    }
  }

  /// The profile's token, creating the profile on the server first when
  /// there is none yet.
  Future<String> ensureProfile() async {
    final s = state.valueOrNull ?? await future;
    final existing = await token();
    if (existing != null && s.profileId != null) return existing;
    final name = s.displayName.trim();
    if (name.isEmpty) throw StateError('Set a display name first.');
    final created = await ref
        .read(liveApiProvider)
        .createProfile(name, color: s.color);
    await _storage.write(key: _tokenKey, value: created.token);
    await save(s.copyWith(profileId: created.id));
    return created.token;
  }

  Future<void> setAvatar(List<int> picture) async {
    final token = await ensureProfile();
    final url = await ref.read(liveApiProvider).uploadAvatar(token, picture);
    await save(state.requireValue.copyWith(avatarUrl: url));
  }

  Future<void> removeAvatar() async {
    final token = await this.token();
    if (token != null) await ref.read(liveApiProvider).deleteAvatar(token);
    await save(state.requireValue.copyWith(clearAvatar: true));
  }

  /// Deletes everything on the server: the profile, its avatar, every
  /// activity and track. A later publication starts a new profile.
  Future<void> deleteServerData() async {
    final token = await this.token();
    if (token != null) {
      try {
        await ref.read(liveApiProvider).deleteProfile(token);
      } on LiveApiException catch (e) {
        if (!e.gone) rethrow;
      }
    }
    await _storage.delete(key: _tokenKey);
    await ref.read(liveTrackerProvider.notifier).forget();
    await save(state.requireValue.copyWith(clearProfile: true));
  }
}

// ── The races of the day ──────────────────────────────────────────────────

final liveRaceOptionsProvider =
    FutureProvider.autoDispose<List<LiveRaceOption>>((ref) async {
      final db = ref.watch(databaseProvider);
      final goals = await db.select(db.raceGoals).get();
      final courses = {
        for (final c in await db.select(db.raceCourses).get())
          c.goalId: (courseJson: c.courseJson, libraryRaceId: c.libraryRaceId),
      };
      return liveRaceOptions(goals, courses, DateTime.now());
    });

// ── Publishing the current recording ──────────────────────────────────────

/// What the athlete chose to publish.
class LivePublishRequest {
  const LivePublishRequest({
    required this.name,
    required this.visibility,
    this.sport,
    this.description,
    this.race,
    this.route = const [],
    this.plannedM,
    this.expectedFinish,
  });
  final String name;

  /// The sport chosen on the record sheet, for a page made before the
  /// start; a race's own sport goes first.
  final String? sport;
  final String? description;
  final LiveVisibility visibility;
  final LiveRaceOption? race;
  final List<(double, double)> route;
  final double? plannedM;
  final DateTime? expectedFinish;

  /// The same with the record sheet's [sport], when it has none yet.
  LivePublishRequest withSport(String? sport) =>
      sport == null || this.sport != null
      ? this
      : LivePublishRequest(
          name: name,
          sport: sport,
          description: description,
          visibility: visibility,
          race: race,
          route: route,
          plannedM: plannedM,
          expectedFinish: expectedFinish,
        );
}

/// How sending goes, for the line under the switch.
enum LiveSync { off, waiting, sending, synced, offline, failed }

class LiveTrackerState {
  const LiveTrackerState({
    this.request,
    this.activityId,
    this.url,
    this.visibility,
    this.sync = LiveSync.off,
    this.lastSync,
    this.nextSync,
    this.error,
  });

  /// Chosen before the start; published when the recording begins.
  final LivePublishRequest? request;
  final String? activityId;
  final Uri? url;
  final LiveVisibility? visibility;
  final LiveSync sync;
  final DateTime? lastSync, nextSync;
  final String? error;

  bool get on => request != null || activityId != null;
}

final liveTrackerProvider =
    StateNotifierProvider<LiveTracker, LiveTrackerState>(LiveTracker.new);

/// Sends the running recording to races.fjelia.com. It reads the points the
/// recording already keeps, so there is no second GPS process; what it has
/// sent is remembered on the phone, so a dead spot, a crash or a restart
/// only delays the rest. Nothing it does can stop or change the recording.
class LiveTracker extends StateNotifier<LiveTrackerState>
    with WidgetsBindingObserver {
  LiveTracker(this.ref) : super(const LiveTrackerState()) {
    _recorder = ref.listen<IndoorRecorderState>(
      indoorRecorderProvider,
      (before, now) => _recorderChanged(before, now),
    );
    _locations = ref.read(activityBackgroundProvider).locations.listen((fix) {
      _lastFix = fix;
      _schedule?.observe(
        lat: fix.latitude,
        lng: fix.longitude,
        at: fix.at,
        speed: fix.speed,
      );
    });
    WidgetsBinding.instance.addObserver(this);
    unawaited(_load());
  }

  final Ref ref;
  static const _sessionKey = 'live_tracking_session';
  late final ProviderSubscription<IndoorRecorderState> _recorder;
  StreamSubscription<ActivityLocation>? _locations;
  Timer? _timer;
  LiveSchedule? _schedule;

  /// The page was made before the start; until the recording begins it has
  /// no capture.
  bool _ahead = false;
  Future<void>? _pending;
  bool _startBusy = false;
  DateTime? _startFailedAt, _madeAt;

  /// A page made ahead and not started in this long is taken down.
  static const _aheadFor = Duration(hours: 24);
  ActivityLocation? _lastFix;
  bool _sending = false;

  /// The recording the activity belongs to, and how far it was sent.
  String? _captureId;
  int? _sentUpTo;
  List<num?>? _lastSent;
  LiveStatus? _ended;

  // ── What the athlete does ──

  /// Publishes the recording. While it runs, the page shows it at once.
  /// Before the start, the page is made now, "not started yet", so its link
  /// can go out to spectators ahead (24 Dec 2026: the link came only with
  /// the start); the next GPS recording then fills it. Without a connection
  /// the page is made at the start instead.
  Future<void> publish(LivePublishRequest request) async {
    state = LiveTrackerState(request: request, sync: LiveSync.waiting);
    final rec = ref.read(indoorRecorderProvider);
    if (rec.capture != null &&
        rec.active &&
        rec.phase != IndoorPhase.starting) {
      await _create(rec.capture!, rec.phase);
      return;
    }
    final ahead = _createAhead(request);
    _pending = ahead;
    try {
      await ahead;
    } on Object catch (e) {
      if (state.request == request) {
        state = _copy(
          sync: e is LiveApiException ? LiveSync.failed : LiveSync.offline,
          error: '$e',
        );
      }
    } finally {
      if (_pending == ahead) _pending = null;
    }
  }

  Future<void> _createAhead(LivePublishRequest request) async {
    final settings = await ref.read(liveSettingsProvider.future);
    final token = await ref.read(liveSettingsProvider.notifier).ensureProfile();
    state = _copy(sync: LiveSync.sending);
    final id = await ref
        .read(liveApiProvider)
        .createActivity(token, _draft(request, settings, LiveStatus.created));
    if (!mounted) return;
    if (state.request != request) {
      // Switched off while it was being made.
      await _deleteQuietly(token, id);
      return;
    }
    _captureId = null;
    _ahead = true;
    _madeAt = DateTime.now();
    state = LiveTrackerState(
      request: request,
      activityId: id,
      url: ref.read(liveApiProvider).pageOf(id),
      visibility: request.visibility,
      sync: LiveSync.waiting,
    );
    await _persist();
  }

  LiveActivityDraft _draft(
    LivePublishRequest request,
    LiveTrackingSettings settings,
    LiveStatus status, {
    IndoorCapture? capture,
  }) => LiveActivityDraft(
    name: request.name,
    sport: request.race?.sport ?? capture?.activityType ?? request.sport ?? '',
    description: request.description,
    visibility: request.visibility,
    raceId: request.race?.libraryRaceId,
    raceName: request.race?.name,
    route: request.route,
    plannedM: request.plannedM,
    expectedFinish: request.expectedFinish,
    startedAt: capture?.startedAt,
    status: status,
    hideEndsM: settings.hideEndsM,
    retainDays: settings.retainDays,
  );

  /// Switches publishing off before the start: a page made ahead goes
  /// away, since nothing was ever on it.
  Future<void> cancel() async {
    final id = state.activityId;
    if (id != null && _ahead) {
      final token = await _token();
      if (token != null) await _deleteQuietly(token, id);
    }
    await _end();
  }

  Future<void> _deleteQuietly(String token, String id) async {
    try {
      await ref.read(liveApiProvider).deleteActivity(token, id);
    } on Object catch (e) {
      // Offline: the server ends an untouched page by itself.
      debugPrint('[Live] could not delete the page made ahead: $e');
    }
  }

  /// Stops publishing; the recording goes on. The page disappears for
  /// everyone at once (private); the athlete can delete it in settings.
  Future<void> stop() async {
    final id = state.activityId;
    final token = await _token();
    await _end();
    if (id != null && token != null) {
      try {
        await ref
            .read(liveApiProvider)
            .update(token, id, visibility: LiveVisibility.private);
      } on LiveApiException catch (e) {
        if (!e.gone) rethrow;
      }
    }
  }

  Future<void> setVisibility(LiveVisibility v) async {
    final id = state.activityId, token = await _token();
    if (id == null || token == null) return;
    await ref.read(liveApiProvider).update(token, id, visibility: v);
    state = _copy(visibility: v);
    await _persist();
  }

  /// Forgets the session without telling the server (its data is gone).
  Future<void> forget() => _end();

  // ── The recording ──

  void _recorderChanged(IndoorRecorderState? before, IndoorRecorderState now) {
    final capture = now.capture;
    final was = before?.phase;
    if (state.activityId == null || (_ahead && _captureId == null)) {
      if (_ahead &&
          state.activityId != null &&
          capture != null &&
          !capture.gpsEnabled &&
          now.phase == IndoorPhase.recording &&
          !_startBusy) {
        // Started without GPS after all: there is nothing to show.
        _startBusy = true;
        unawaited(cancel().whenComplete(() => _startBusy = false));
        return;
      }
      final failedAt = _startFailedAt;
      if (state.request != null &&
          capture != null &&
          capture.gpsEnabled &&
          now.phase == IndoorPhase.recording &&
          !_startBusy &&
          (failedAt == null ||
              DateTime.now().difference(failedAt) >=
                  const Duration(seconds: 30))) {
        _startBusy = true;
        unawaited(() async {
          try {
            // A page still being made ahead is waited for, not made twice.
            await _pending?.catchError((Object _) {});
            await _started(capture, now.phase);
            _startFailedAt = null;
          } on Object catch (e) {
            // Tried again with the recording's next change, 30 s on.
            _startFailedAt = DateTime.now();
            state = _copy(
              sync: e is LiveApiException ? LiveSync.failed : LiveSync.offline,
              error: '$e',
            );
          } finally {
            _startBusy = false;
          }
        }());
      }
      // Closing the record sheet forgets a choice not sent yet; a page made
      // ahead stays, its link may be out already.
      if (state.request != null &&
          state.activityId == null &&
          now.phase == IndoorPhase.idle &&
          was != null &&
          was != IndoorPhase.idle) {
        state = const LiveTrackerState();
      }
      return;
    }
    if (capture != null && capture.id != _captureId) return;
    if (was == IndoorPhase.recording && now.phase == IndoorPhase.paused) {
      _schedule?.event(LiveEvent.paused);
    } else if (was == IndoorPhase.paused &&
        now.phase == IndoorPhase.recording) {
      _schedule?.event(LiveEvent.resumed);
    } else if (now.phase == IndoorPhase.saved && was != IndoorPhase.saved) {
      _ended = LiveStatus.finished;
      _schedule?.event(LiveEvent.finished);
    } else if (now.phase == IndoorPhase.idle && was != IndoorPhase.idle) {
      // Discarded, or the saved recording was closed.
      _ended ??= LiveStatus.abandoned;
      _schedule?.event(LiveEvent.finished);
    } else {
      return;
    }
    unawaited(_tick(capture));
  }

  /// The recording began: it fills the page made ahead, or a new one.
  Future<void> _started(IndoorCapture capture, IndoorPhase phase) async {
    if (!mounted || state.request == null) return;
    if (state.activityId != null && _ahead && _captureId == null) {
      _attach(capture, state.request!.route);
      state = _copy(sync: LiveSync.waiting);
      await _persist();
      await _tick(capture);
      return;
    }
    if (state.activityId == null) await _create(capture, phase);
  }

  void _attach(IndoorCapture capture, List<(double, double)> route) {
    _captureId = capture.id;
    _sentUpTo = null;
    _lastSent = null;
    _ended = null;
    _startSchedule(capture.activityType, route);
  }

  Future<void> _create(IndoorCapture capture, IndoorPhase phase) async {
    final request = state.request;
    if (request == null || _captureId == capture.id) return;
    final settings = await ref.read(liveSettingsProvider.future);
    final token = await ref.read(liveSettingsProvider.notifier).ensureProfile();
    state = _copy(sync: LiveSync.sending);
    final id = await ref
        .read(liveApiProvider)
        .createActivity(
          token,
          _draft(
            request,
            settings,
            phase == IndoorPhase.paused ? LiveStatus.paused : LiveStatus.live,
            capture: capture,
          ),
        );
    if (!mounted) return;
    _ahead = false;
    _captureId = capture.id;
    _sentUpTo = null;
    _lastSent = null;
    _ended = null;
    _startSchedule(capture.activityType, request.route);
    state = LiveTrackerState(
      activityId: id,
      url: ref.read(liveApiProvider).pageOf(id),
      visibility: request.visibility,
      sync: LiveSync.waiting,
    );
    await _persist();
    await _tick(capture);
  }

  void _startSchedule(String sport, List<(double, double)> route) {
    _schedule = liveTracking.schedule(sport: sport, route: route)
      ..event(LiveEvent.started);
    _timer?.cancel();
    // Checks often, sends when the schedule says (every 300 m, 30 s to
    // 5 min apart): a check that just missed the due time would add a wait.
    // The recording keeps the app running in the background, so this fires
    // with the phone locked too.
    _timer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => unawaited(_tick(ref.read(indoorRecorderProvider).capture)),
    );
  }

  /// Sends what is new when the schedule says so.
  Future<void> _tick(IndoorCapture? capture) async {
    if (!mounted) return;
    final schedule = _schedule, id = state.activityId;
    if (schedule == null || id == null || _sending) return;
    if (!schedule.due(DateTime.now())) return;
    // Until its recording is back (after a restart it is resumed by hand),
    // there is nothing to send but the end.
    final ours = capture != null && capture.id == _captureId;
    if (!ours && _ended == null) return;
    _sending = true;
    state = _copy(sync: LiveSync.sending);
    try {
      final token = await _token();
      if (token == null) throw const LiveApiException(401);
      final settings = await ref.read(liveSettingsProvider.future);
      final rec = ref.read(indoorRecorderProvider);
      final status =
          _ended ??
          (rec.phase == IndoorPhase.paused
              ? LiveStatus.paused
              : LiveStatus.live);
      final route = ours ? capture.route : const <Map<String, num>>[];
      // Everything new, in batches of at most 5000 points.
      do {
        final batch = liveTracking.batch(
          route,
          after: _sentUpTo,
          zones: settings.zones,
          lastSent: _lastSent,
        );
        await ref
            .read(liveApiProvider)
            .sendTrack(
              token,
              id,
              batch: batch,
              status: status,
              distanceM: ours ? capture.distanceMeters : null,
              durationS: ours ? capture.elapsedMs ~/ 1000 : null,
              speed: _lastFix?.speed,
            );
        if (!mounted) return;
        _sentUpTo = batch.upTo ?? _sentUpTo;
        if (batch.points.isNotEmpty) _lastSent = batch.points.last;
        await _persist();
        if (batch.points.length < 5000) break;
      } while (true);
      final now = DateTime.now();
      schedule.sent(now);
      debugPrint(
        '[Live] sent up to $_sentUpTo (${_ended?.name ?? status.name}, '
        '${WidgetsBinding.instance.lifecycleState?.name})',
      );
      state = _copy(
        sync: LiveSync.synced,
        lastSync: now,
        nextSync: schedule.nextAt(now),
        error: null,
      );
      if (_ended != null) await _end(keepState: true);
    } on LiveApiException catch (e) {
      if (!mounted) return;
      if (e.gone) {
        await _end();
        state = LiveTrackerState(sync: LiveSync.failed, error: e.toString());
      } else {
        _failed(schedule, e);
      }
    } on Object catch (e) {
      _failed(schedule, e);
    } finally {
      _sending = false;
    }
    // An event that came while this batch was on its way (a finish right
    // after the pause before it) goes now, not with the next timer.
    final again = _schedule;
    if (mounted && again != null && again.due(DateTime.now())) {
      unawaited(_tick(ref.read(indoorRecorderProvider).capture));
    }
  }

  void _failed(LiveSchedule schedule, Object e) {
    if (!mounted) return;
    debugPrint('[Live] send failed: $e');
    final now = DateTime.now();
    schedule.failed(now);
    state = _copy(
      sync:
          e is SocketException ||
              e is TimeoutException ||
              e is http.ClientException
          ? LiveSync.offline
          : LiveSync.failed,
      nextSync: schedule.retryAt,
      error: '$e',
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back in the foreground the network may be back too.
    if (state == AppLifecycleState.resumed && this.state.activityId != null) {
      _schedule?.event(LiveEvent.reconnected);
      unawaited(_tick(ref.read(indoorRecorderProvider).capture));
    }
  }

  Future<String?> _token() => ref.read(liveSettingsProvider.notifier).token();

  Future<void> _end({bool keepState = false}) async {
    _timer?.cancel();
    _timer = null;
    _schedule = null;
    _captureId = null;
    _ahead = false;
    _madeAt = null;
    _sentUpTo = null;
    _lastSent = null;
    _ended = null;
    await (await SharedPreferences.getInstance()).remove(_sessionKey);
    state = keepState
        ? LiveTrackerState(
            url: state.url,
            sync: LiveSync.synced,
            lastSync: state.lastSync,
          )
        : const LiveTrackerState();
  }

  // ── Kept across restarts ──

  Future<void> _persist() async {
    final id = state.activityId;
    if (id == null) return;
    await (await SharedPreferences.getInstance()).setString(
      _sessionKey,
      jsonEncode({
        'activity_id': id,
        'capture_id': _captureId,
        'visibility': state.visibility?.name,
        'sent_up_to': _sentUpTo,
        'last_sent': _lastSent,
        if (_ahead && _captureId == null) ...{
          'ahead': true,
          'made_at': _madeAt?.millisecondsSinceEpoch,
          'name': state.request?.name,
          'sport': state.request?.sport ?? state.request?.race?.sport,
          'route': [
            for (final (lat, lng) in state.request?.route ?? const [])
              [lat, lng],
          ],
        },
      }),
    );
  }

  Future<void> _load() async {
    final raw = (await SharedPreferences.getInstance()).getString(_sessionKey);
    if (raw == null) return;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final id = j['activity_id'] as String;
      _captureId = j['capture_id'] as String?;
      _sentUpTo = j['sent_up_to'] as int?;
      _lastSent = (j['last_sent'] as List?)?.cast<num?>();
      if (j['ahead'] == true && _captureId == null) {
        // Made ahead, not started: waits for the recording again, for a
        // day.
        final visibility = LiveVisibility.parse(j['visibility']);
        _ahead = true;
        final made = j['made_at'] as int?;
        _madeAt = made == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(made);
        state = LiveTrackerState(
          request: LivePublishRequest(
            name: j['name'] as String? ?? '',
            sport: j['sport'] as String?,
            visibility: visibility,
            route: [
              for (final p in (j['route'] as List? ?? const []))
                (((p as List)[0] as num).toDouble(), (p[1] as num).toDouble()),
            ],
          ),
          activityId: id,
          url: ref.read(liveApiProvider).pageOf(id),
          visibility: visibility,
          sync: LiveSync.waiting,
        );
        if (_madeAt == null ||
            DateTime.now().difference(_madeAt!) > _aheadFor) {
          await cancel();
        }
        return;
      }
      state = LiveTrackerState(
        activityId: id,
        url: ref.read(liveApiProvider).pageOf(id),
        visibility: LiveVisibility.parse(j['visibility']),
        sync: LiveSync.waiting,
      );
      _startSchedule(
        ref.read(indoorRecorderProvider).capture?.activityType ?? '',
        const [],
      );
    } on Object {
      await (await SharedPreferences.getInstance()).remove(_sessionKey);
    }
  }

  LiveTrackerState _copy({
    LiveSync? sync,
    DateTime? lastSync,
    DateTime? nextSync,
    String? error,
    LiveVisibility? visibility,
  }) => LiveTrackerState(
    request: state.request,
    activityId: state.activityId,
    url: state.url,
    visibility: visibility ?? state.visibility,
    sync: sync ?? state.sync,
    lastSync: lastSync ?? state.lastSync,
    nextSync: nextSync ?? state.nextSync,
    error: error,
  );

  /// A send still on its way when the provider goes away changes nothing.
  @override
  set state(LiveTrackerState value) {
    if (mounted) super.state = value;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _recorder.close();
    unawaited(_locations?.cancel());
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
