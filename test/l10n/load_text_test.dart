import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/l10n/load_text.dart';
import 'package:fjelia_core/models/week_progress.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

/// The week's sentence in the app's language (17 Dec 2026: "Week 43: 0 pts."
/// in the German app).
void main() {
  final de = lookupAppLocalizations(const Locale('de'));
  final en = lookupAppLocalizations(const Locale('en'));
  const running = WeeklyLoadSummary(
    weekNumber: 51,
    inProgress: true,
    daysElapsed: 4,
    current: 240,
    changePercent: 20,
  );
  test('German, a week running and higher than the same days', () {
    expect(
      weeklyLoadText(de, running),
      // 20 and % joined by a no-break space, as German writes it.
      'Woche 51, Tag 4 von 7: 240 Pkt. bisher, 20\u00A0% mehr als an denselben '
      'Tagen der Vorwoche.',
    );
  });
  test('English, a finished week without comparison; nothing yet', () {
    expect(
      weeklyLoadText(
        en,
        const WeeklyLoadSummary(
          weekNumber: 43,
          inProgress: false,
          daysElapsed: 7,
          current: 310,
        ),
      ),
      'Week 43: 310 pts.',
    );
    expect(
      weeklyLoadText(
        de,
        const WeeklyLoadSummary(
          weekNumber: 51,
          inProgress: true,
          daysElapsed: 2,
          current: 0,
        ),
      ),
      'Woche 51, Tag 2 von 7: noch keine Aktivität erfasst.',
    );
  });

  test('German: an abbreviation ends the sentence once', () {
    expect(
      weeklyLoadText(
        de,
        const WeeklyLoadSummary(
          weekNumber: 43,
          inProgress: false,
          daysElapsed: 7,
          current: 0,
        ),
      ),
      'Woche 43: 0 Pkt.',
    );
  });
}
