import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/l10n/l10n_ext.dart';
import 'package:fjelia/services/ai_coach_client.dart';
import 'package:fjelia/services/ai_coach_settings.dart';
import 'package:fjelia/services/apple_coach_request.dart';
import 'package:fjelia/services/briefing_facts_text.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _settings = AiCoachSettings(
  provider: AiProvider.freeAi,
  model: 'default',
  enabled: true,
);

const _hrvLow = BriefingFacts(
  period: 'morning',
  verdict: 'off',
  markers: [
    BriefingFactMarker(
      id: 'hrv',
      value: 26,
      low: 33,
      high: 46,
      usual: 39,
      unit: 'ms',
      digits: 0,
    ),
  ],
  today: [BriefingSession('strength', 45)],
  tip: 'calmDay',
);

const _evening = BriefingFacts(
  period: 'evening',
  verdict: 'harder',
  done: [BriefingSession('running', 95)],
  tomorrow: [BriefingSession('strength', 45)],
  tip: 'bedEarlier:30',
);

AiCoachClient _client(String reply, List<AppleCoachRequest> seen) =>
    AiCoachClient(
      appleSender: (r) async {
        seen.add(r);
        return reply;
      },
      localModelFor: (_) => fail('No local model is chosen'),
      client: MockClient(
        (_) async => fail('An on-device briefing uses no HTTP'),
      ),
    );

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => setActiveLocale(const Locale('en')));

  test('the app writes the four lines itself, in German', () async {
    final l = await AppLocalizations.delegate.load(const Locale('de'));
    expect(_hrvLow.localText(l).split('\n'), [
      'Ein Wert liegt außerhalb deines Normalbereichs.',
      'HRV 26 ms (normal 33–46).',
      'Heute: Kraft 45 min',
      'Plane heute Pausen ein und iss und trink ausreichend.',
    ]);
    expect(_evening.localText(l).split('\n'), [
      'Heute war deutlich härter als geplant.',
      'Absolviert: Laufen 95 min.',
      'Morgen: Kraft 45 min',
      'Geh heute Abend etwa 30 min früher ins Bett.',
    ]);
  });

  test('every language has every line', () async {
    for (final locale in AppLocalizations.supportedLocales) {
      final l = await AppLocalizations.delegate.load(locale);
      final text = _hrvLow.localText(l);
      expect(text.split('\n'), hasLength(4), reason: locale.languageCode);
      expect(
        briefingLinesRejection(
          text,
          _hrvLow,
          languageCode: locale.languageCode,
        ),
        isNull,
        reason: '${locale.languageCode}: $text',
      );
    }
  });

  test('four good lines from the device model are shown', () async {
    setActiveLocale(const Locale('de'));
    const good =
        'Deine HRV liegt heute unter deinem Normalbereich.\n'
        'HRV 26 ms, normal sind für dich 33–46 ms.\n'
        'Heute steht Kraft 45 min im Plan.\n'
        'Plane heute Pausen ein und iss und trink ausreichend.';
    final seen = <AppleCoachRequest>[];
    String? source;
    final text = await _client(
      good,
      seen,
    ).sendCheckedBriefing(_settings, _hrvLow, onSource: (s) => source = s);
    expect(text, good);
    expect(source, 'Lokal · Apple Intelligence');
    // The model gets the facts only, not the health context.
    expect(seen.single.prompt, contains('sleep HRV 26 ms (normal 33-46 ms)'));
    expect(seen.single.prompt, isNot(contains('[Context')));
  });

  test('a paragraph with a diagnosis gives way to the app\'s lines', () async {
    setActiveLocale(const Locale('de'));
    const bad =
        'Deine Schlaf-HRV ist mit 26 ms unter deinem Wochenmittel – das zeigt '
        'funktionelle Überlastung an, reduziere die Intensität.';
    String? source;
    final text = await _client(
      bad,
      [],
    ).sendCheckedBriefing(_settings, _hrvLow, onSource: (s) => source = s);
    expect(source, briefingRulesSource);
    expect(text.split('\n'), hasLength(4));
    expect(text, isNot(contains('Überlastung')));
  });
}
