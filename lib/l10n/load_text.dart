import 'package:fjelia_core/models/week_progress.dart';
import 'package:intl/intl.dart';

import 'app_localizations.dart';

/// The sentence about the week for the load chart in the app's language,
/// from fjelia_core's [WeeklyLoadSummary]; [unit] defaults to points.
String weeklyLoadText(AppLocalizations l, WeeklyLoadSummary s, {String? unit}) {
  final where = s.inProgress
      ? l.loadWeekDay('${s.weekNumber}', '${s.daysElapsed}')
      : l.loadWeekN('${s.weekNumber}');
  if (s.nothingYet) return l.loadNothingYet(where);
  final total = '${s.current} ${unit ?? l.loadPoints}';
  final amount = s.inProgress ? l.loadSoFar(total) : total;
  final change = s.changePercent;
  // "Pkt." ends the sentence itself: no second full stop.
  if (change == null) {
    final sentence = l.loadTotal(where, amount);
    return sentence.endsWith('..')
        ? sentence.substring(0, sentence.length - 1)
        : sentence;
  }
  if (s.aboutSame) {
    return s.inProgress
        ? l.loadSameSameDays(where, amount)
        : l.loadSameWeekBefore(where, amount);
  }
  final percent = NumberFormat.percentPattern(
    l.localeName,
  ).format(change.abs() / 100);
  return switch ((change > 0, s.inProgress)) {
    (true, true) => l.loadAboveSameDays(where, amount, percent),
    (true, false) => l.loadAboveWeekBefore(where, amount, percent),
    (false, true) => l.loadBelowSameDays(where, amount, percent),
    (false, false) => l.loadBelowWeekBefore(where, amount, percent),
  };
}
