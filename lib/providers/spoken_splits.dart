import 'dart:async';

import 'package:fjelia_core/services/activity_splits.dart' show ActivitySplit;
import 'package:fjelia_core/services/split_announcer.dart';
import 'package:fjelia_core/services/step_announcer.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart' show tr;
import '../l10n/plan_text.dart' show recordedStepLabel;
import '../theme/activity_colors.dart';
import 'indoor_recording_provider.dart';

/// "3 kilometres. Time: 15 minutes 30 seconds. Last kilometre: 5 minutes 10
/// seconds. Heart rate: 145."; a ride hears its speed.
String spokenSplitText(
  SplitAnnouncement mark,
  String activityType,
  AppLocalizations l,
) {
  final split = mark.split, hr = split.heartRate;
  return [
    l.sayKilometres((mark.meters / 1000).round()),
    l.sayTime(_spokenTime(mark.seconds, l)),
    activityKind(activityType) == ActivityKind.cycling
        ? l.saySpeed(
            '${(split.meters / 1000).round()}',
            (split.meters / split.seconds * 3.6).fixed(1),
          )
        : l.sayLastKilometre(_spokenTime(split.secondsPerKm, l)),
    if (hr != null) l.sayHeartRate('${hr.round()}'),
  ].map((s) => '$s.').join(' ');
}

/// "Interval. 4 minutes. Heart rate 160 to 170."; ahead of time "In 10
/// seconds: Interval. 4 minutes."
String spokenStepText(StepAnnouncement said, AppLocalizations l) {
  final step = said.step;
  if (step == null) return '${l.indoorPlanComplete}.';
  final name = recordedStepLabel(l, step.label), meters = step.meters?.round();
  return [
    said.soon ? l.sayStepSoon('$stepNoticeSeconds', name) : name,
    if (step.seconds != null)
      _spokenTime(step.seconds!, l)
    else if (meters != null)
      meters % 1000 == 0
          ? l.sayKilometres(meters ~/ 1000)
          : l.sayMetres(meters),
    if (!said.soon) ?_spokenTarget(step, l),
  ].map((s) => '$s.').join(' ');
}

String? _spokenTarget(IndoorStep step, AppLocalizations l) {
  final zone = step.zone, target = step.target ?? '';
  final low = step.low, high = step.high ?? low;
  if (low == null || high == null) {
    return zone == null ? null : l.sayZone('$zone');
  }
  if (target.contains('heart')) {
    return l.sayHeartRateRange('${low.round()}', '${high.round()}');
  }
  if (target.contains('power')) {
    return l.sayWattRange('${low.round()}', '${high.round()}');
  }
  if (target.contains('pace') || target.contains('speed')) {
    // Metres per second; the slower pace first.
    return l.sayPaceRange(
      _spokenTime(1000 / low, l),
      _spokenTime(1000 / high, l),
    );
  }
  return null;
}

String _spokenTime(double seconds, AppLocalizations l) {
  final s = seconds.round(), hours = s ~/ 3600, minutes = s ~/ 60 % 60;
  return [
    if (hours > 0) l.sayHours(hours),
    if (minutes > 0) l.sayMinutes(minutes),
    if (s % 60 > 0 || s < 60) l.saySeconds(s % 60),
  ].join(' ');
}

/// The voice's language and region.
String _voice(String locale) => switch (locale.split('_').first) {
  'de' => 'de-DE',
  'fr' => 'fr-FR',
  'it' => 'it-IT',
  'es' => 'es-ES',
  'ca' => 'ca-ES',
  'nb' => 'nb-NO',
  'sk' => 'sk-SK',
  'fi' => 'fi-FI',
  'da' => 'da-DK',
  'nl' => 'nl-NL',
  'pl' => 'pl-PL',
  'pt' => 'pt-PT',
  _ => 'en-GB',
};

/// Reads the kilometre times and the planned steps of a recording aloud,
/// when switched on for it.
class SpokenSplits {
  SpokenSplits(
    this._ref, {
    this.channel = const MethodChannel('fjelia/speech'),
  }) {
    _ref.listen<IndoorRecorderState>(
      indoorRecorderProvider,
      (_, now) => _changed(now),
    );
  }

  final Ref _ref;
  final MethodChannel channel;
  final _announcer = SplitAnnouncer();
  final _steps = StepAnnouncer();

  void _changed(IndoorRecorderState state) {
    final capture = state.capture;
    if (capture == null ||
        !capture.spokenSplits ||
        state.phase != IndoorPhase.recording) {
      return;
    }
    // A step begins now: it does not wait for a kilometre time being read.
    final step = _steps.observe(capture);
    if (step != null) _say(spokenStepText(step, tr), now: !step.soon);
    final mark = _announcer.observe(capture);
    if (mark != null) _say(spokenSplitText(mark, capture.activityType, tr));
  }

  /// How it will sound, for the volume and the voice.
  void example(String activityType) {
    final ride = activityKind(activityType) == ActivityKind.cycling;
    _say(
      spokenSplitText(
        (
          split: ride
              ? const ActivitySplit(
                  index: 0,
                  meters: 5000,
                  seconds: 660,
                  heartRate: 138,
                )
              : const ActivitySplit(
                  index: 0,
                  meters: 1000,
                  seconds: 342,
                  heartRate: 138,
                ),
          seconds: ride ? 660 : 342,
          meters: ride ? 5000 : 1000,
        ),
        activityType,
        tr,
      ),
    );
  }

  void _say(String text, {bool now = false}) => unawaited(
    channel
        .invokeMethod<Object?>('speak', {
          'text': text,
          'language': _voice(tr.localeName),
          'now': now,
        })
        .then<void>(
          (_) {},
          // The recording never depends on it.
          onError: (Object e) => log('[Speech] ${e.runtimeType}'),
        ),
  );
}

final spokenSplitsProvider = Provider(SpokenSplits.new);
