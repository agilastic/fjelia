import 'package:fjelia_core/services/briefing_check.dart';

import '../l10n/app_localizations.dart';
import '../l10n/plan_text.dart' show absenceKindLabel;
import 'briefing_brief.dart' show briefSportName;

export 'package:fjelia_core/services/briefing_check.dart';
export 'package:fjelia_core/services/briefing_lines.dart';

/// The four lines in the app language: what the app shows when no model
/// writes them, and the reference a model's lines are checked against.
extension BriefingFactsText on BriefingFacts {
  String localText(AppLocalizations l) =>
      [verdictLine(l), ?reasonLine(l), planLine(l), tipLine(l)].join('\n');

  String verdictLine(AppLocalizations l) {
    final two = markers.length > 1;
    return switch (verdict) {
      'illness' => l.blIllness,
      'clearlyOff' => two ? l.blTwoClearly : l.blOneClearly,
      'off' => two ? l.blTwo : l.blOne,
      'combination' => l.blCombination,
      'trend' => two ? l.blTrendTwo : l.blTrend,
      'missed' => l.blMissed,
      'harder' => l.blHarder,
      _ => l.blOne,
    };
  }

  /// The markers against their range or usual value, or the sessions behind
  /// an evening verdict.
  String? reasonLine(AppLocalizations l) {
    if (markers.isNotEmpty) {
      return '${markers.map((m) {
        final name = markerName(l, m.id);
        if (m.weekMean) {
          return l.blMarkerWeek(name, m.valueText, m.unit, m.usualText);
        }
        return showsRange ? l.blMarkerRange(name, m.valueText, m.unit, m.lowText, m.highText) : l.blMarkerUsual(name, m.valueText, m.unit, m.usualText);
      }).join(' · ')}.';
    }
    if (verdict == 'missed' && missed.isNotEmpty) {
      return l.blPlanned(_sessions(l, missed));
    }
    if (verdict == 'harder' && done.isNotEmpty) {
      return l.blDone(_sessions(l, done));
    }
    return null;
  }

  String planLine(AppLocalizations l) {
    if (!evening) {
      if (away != null) return l.blTodayAway(absenceKindLabel(l, away!));
      if (today.isNotEmpty) return l.blToday(_sessions(l, today));
      return restToday ? l.blTodayRest : l.blTodayNothing;
    }
    final parts = <String>[
      if (swaps.isNotEmpty)
        l.blTodaySwap(
          _sessions(l, [for (final s in swaps) s.done]),
          _sessions(l, [for (final s in swaps) s.planned]),
        )
      else if (done.isNotEmpty && verdict != 'harder')
        l.blTodayDone(_sessions(l, done)),
      if (away != null)
        l.blTomorrowAway(absenceKindLabel(l, away!))
      else if (tomorrow.isNotEmpty)
        l.blTomorrow(_sessions(l, tomorrow))
      else if (restTomorrow)
        l.blTomorrowRest
      else
        l.blTomorrowNothing,
    ];
    return parts.join(' · ');
  }

  String tipLine(AppLocalizations l) {
    if (tip.startsWith('bedEarlier:')) {
      return l.blTipBedEarlier(tip.substring('bedEarlier:'.length));
    }
    return switch (tip) {
      'illness' => l.blTipIllness,
      'refuel' => l.blTipRefuel,
      'noCatchUp' => l.blTipNoCatchUp,
      'sleepRoutine' => l.blTipSleepRoutine,
      'listenToBody' => l.blTipListenToBody,
      _ => l.blTipCalmDay,
    };
  }

  static String _sessions(AppLocalizations l, List<BriefingSession> s) => s
      .map((e) => '${briefSportName(l, e.sport)} ${e.minutes} min')
      .join(' + ');
}

/// A marker's name in the app language.
String markerName(AppLocalizations l, String id) => switch (id) {
  'hrv' => l.blHrv,
  'rhr' => l.blRhr,
  'sleep' => l.blSleep,
  'resp' => l.blResp,
  'skinTemp' => l.blSkinTemp,
  'spo2' => l.blSpo2,
  'stress' => l.blStress,
  'systolic' => l.blSystolic,
  _ => id,
};
