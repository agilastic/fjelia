import 'dart:async';
import 'dart:io' show Platform;

import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart' show tr;
import '../theme/activity_colors.dart';
import 'indoor_recording_provider.dart';

/// What the Lock Screen shows of the recording (iOS Live Activity): the time,
/// and pace or speed, distance and heart rate as far as there are any. Null
/// without a recording.
Map<String, Object>? recordingLiveContent(
  IndoorRecorderState state,
  AppLocalizations l,
) {
  final capture = state.capture;
  if (capture == null ||
      (state.phase != IndoorPhase.recording &&
          state.phase != IndoorPhase.paused)) {
    return null;
  }
  final running = state.phase == IndoorPhase.recording && !state.autoPaused;
  final sport = capture.activityType;
  final kind = activityKind(sport);
  final strokes = kind == ActivityKind.rowing || sport == 'nordic_skiing';
  final speed = running ? state.live['spd'] : null;
  final hr = state.live['hr'];
  final hasDistance = capture.totals['d'] != null || capture.gpsEnabled;
  Map<String, String> figure(String label, String value) => {
    'label': label,
    'value': value,
  };
  return {
    'name': capture.name,
    'symbol': switch (kind) {
      ActivityKind.walking => 'figure.walk',
      ActivityKind.cycling => 'figure.outdoor.cycle',
      ActivityKind.rowing => 'figure.rower',
      _ when sport == 'nordic_skiing' => 'figure.skiing.crosscountry',
      ActivityKind.running => 'figure.run',
      _ => 'figure.mixed.cardio',
    },
    'elapsed': capture.elapsedMs / 1000,
    'running': running,
    'status': state.autoPaused
        ? l.recAutoPaused
        : running
        ? l.recLive
        : l.recordingPaused,
    'figures': [
      if (kind == ActivityKind.cycling)
        figure(l.recSpeedKmh, speed == null ? '–' : (speed * 3.6).fixed(1))
      else if (hasDistance)
        figure(
          strokes ? l.recPace500 : l.recPace,
          paceText(speed, per: strokes ? 500 : 1000),
        ),
      if (hasDistance)
        figure(l.recDistanceKm, (capture.distanceMeters / 1000).fixed(2)),
      if (hr != null) figure(l.recHeartRate, '${hr.round()}'),
    ],
  };
}

/// Keeps the Lock Screen in step with the recorder: at once when it starts,
/// pauses, goes on or ends, else every few seconds; the time counts there by
/// itself.
class RecordingLiveActivity {
  RecordingLiveActivity(
    this._ref, {
    this.channel = const MethodChannel('fjelia/recording_activity'),
    this.every = const Duration(seconds: 5),
  }) {
    // One left behind by an app that was ended in the middle of a recording.
    _send('end');
    _ref.listen<IndoorRecorderState>(
      indoorRecorderProvider,
      (_, now) => _changed(now),
    );
  }

  final Ref _ref;
  final MethodChannel channel;
  final Duration every;
  DateTime? _sentAt;
  String? _mode;

  void _changed(IndoorRecorderState state) {
    final content = recordingLiveContent(state, tr);
    if (content == null) {
      // Saving is on its way to the end.
      if (_mode != null && state.phase != IndoorPhase.connecting) {
        _mode = null;
        _sentAt = null;
        _send('end');
      }
      return;
    }
    final now = DateTime.now(), sent = _sentAt;
    final mode = '${state.capture!.id} ${content['status']}';
    if (mode == _mode && sent != null && now.difference(sent) < every) return;
    _mode = mode;
    _sentAt = now;
    _send('show', content);
  }

  void _send(String method, [Object? arguments]) => unawaited(
    channel
        .invokeMethod<Object?>(method, arguments)
        .then<void>(
          (_) {},
          // Only a display: the recording never depends on it.
          onError: (Object e) =>
              log('[LiveActivity] $method: ${e.runtimeType}'),
        ),
  );
}

/// Null where there are no Live Activities.
final recordingLiveActivityProvider = Provider<RecordingLiveActivity?>(
  (ref) => Platform.isIOS ? RecordingLiveActivity(ref) : null,
);
