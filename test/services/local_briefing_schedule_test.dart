import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fjelia/l10n/l10n_ext.dart';
import 'package:fjelia/services/ai_coach_client.dart';
import 'package:fjelia/services/ai_coach_settings.dart';
import 'package:fjelia/services/apple_coach_request.dart';
import 'package:fjelia/services/briefing_brief.dart';
import 'package:fjelia/services/local_model_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

/// The on-device model that writes briefings, with a fixed reply.
class _Reply {
  _Reply(this.reply);
  final String reply;
  AppleCoachRequest? request;

  /// The request as chat messages, the shape the MLX fixture expects.
  List<Map<String, String>>? get messages => request == null
      ? null
      : [
          {'role': 'system', 'content': request!.instructions},
          {'role': 'user', 'content': request!.prompt},
        ];

  Future<String> send(AppleCoachRequest request) async {
    this.request = request;
    return reply;
  }
}

// Briefings by Apple Intelligence, the chat answered by the cloud.
const _settings = AiCoachSettings(
  provider: AiProvider.freeAi,
  model: 'default',
  enabled: true,
);
const _brief = BriefingBrief(
  readiness: 'yellow',
  findings: ['sleepShort'],
  done: ['walking/20'],
  today: ['running/45', 'strength/30'],
  tomorrow: ['cycling_road/60'],
);

String _context() {
  final today = DateTime.now().toIso8601String().split('T').first;
  return '[Context:V4][Today:$today,Weekday:Thu,TimeNow:10:00]\n'
      '${_brief.toLine()}\n'
      '[TodayWorkout:Status:planned,Source:plan,SessionCount:2,GarminScheduled:0,PlanSessions:2]';
}

AiCoachClient _client(_Reply model) => AiCoachClient(
  appleSender: model.send,
  localModelFor: (_) => fail('No local model is chosen'),
  client: MockClient(
    (_) async => fail('An on-device briefing must not use HTTP'),
  ),
);

void main() {
  tearDown(() => setActiveLocale(const Locale('en')));

  test(
    'an on-device briefing cannot omit two still planned sessions',
    () async {
      setActiveLocale(const Locale('de'));
      final rawPath = Platform.environment['FJELIA_QWEN_SCHEDULE_REPLY'];
      final raw = rawPath == null
          ? 'Heute hast du keine Trainingsabsicht. Nutze den Tag zur Erholung.'
          : File(rawPath).readAsStringSync();
      final model = _Reply(raw);
      final reply = await _client(model).sendBriefing(_settings, _context());
      expect(reply, contains('Für heute sind 2 Einheiten geplant.'));
      expect(reply, isNot(contains('keine Trainingsabsicht')));
      expect(
        model.messages!.first['content'],
        contains('Für heute sind 2 Einheiten geplant.'),
      );
      expect(model.messages!.last['content'], contains('2 scheduled sessions'));
      expect(
        model.messages!.last['content'],
        contains('running 45 min and strength 30 min'),
      );
      expect(
        model.messages!.last['content'],
        contains('Done today: walking 20 min'),
      );
      final fixture = Platform.environment['FJELIA_QWEN_SCHEDULE_FIXTURE'];
      if (fixture != null) {
        File(fixture).writeAsStringSync(
          jsonEncode({
            'messages': model.messages,
            'expectedSentence': tr.briefPlannedTodayCount(2),
          }),
        );
      }
    },
  );

  test('a model reply that preserves the plan can be displayed', () async {
    setActiveLocale(const Locale('de'));
    const text =
        'Dein Schlaf war kurz. Für heute sind 2 Einheiten geplant. '
        'Halte beide locker und füge keine zusätzliche Intensität hinzu.';
    expect(
      await _client(_Reply(text)).sendBriefing(_settings, _context()),
      text,
    );
  });

  test(
    'a reply that rephrases the plan keeps its text and gains the count',
    () async {
      setActiveLocale(const Locale('de'));
      const text =
          'Dein Schlaf war kurz. Halte den Lauf und das Krafttraining locker';
      String? source;
      final reply = await _client(
        _Reply(text),
      ).sendBriefing(_settings, _context(), onSource: (s) => source = s);
      expect(reply, '$text. Für heute sind 2 Einheiten geplant.');
      expect(source, isNot(briefingRulesSource));
    },
  );

  test('a reply that denies training today is still replaced', () async {
    for (final (locale, text) in [
      ('de', 'Dein Schlaf war kurz. Heute ist ein Ruhetag.'),
      ('nl', 'Je slaap was kort. Vandaag is een rustdag.'),
      ('pl', 'Spałeś krótko. Dziś dzień odpoczynku.'),
      ('pt', 'Dormiste pouco. Hoje é dia de descanso.'),
      ('fr', 'Tu as peu dormi. Aujourd\'hui, jour de repos.'),
    ]) {
      setActiveLocale(Locale(locale));
      String? source;
      final reply = await _client(
        _Reply(text),
      ).sendBriefing(_settings, _context(), onSource: (s) => source = s);
      expect(reply, isNot(contains(text)), reason: locale);
      expect(reply, contains(tr.briefPlannedTodayCount(2)), reason: locale);
      expect(source, briefingRulesSource, reason: locale);
    }
  });

  test('an easy session "zur Erholung" is training: the reply is shown '
      '(22 Dec 2026)', () async {
    setActiveLocale(const Locale('de'));
    const text =
        'Dein Schlaf war kurz. Für heute sind 2 Einheiten geplant. '
        'Lauf locker zur Erholung und halte das Krafttraining kurz.';
    expect(
      await _client(_Reply(text)).sendBriefing(_settings, _context()),
      text,
    );
  });

  test('a reply turned down names the rule in the log, never its text '
      '(22 Dec 2026)', () async {
    setActiveLocale(const Locale('de'));
    const text = 'Dein Schlaf war kurz. Heute ist ein Ruhetag.';
    final lines = <String>[];
    await runZoned(
      () => _client(_Reply(text)).sendBriefing(_settings, _context()),
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, line) => lines.add(line),
      ),
    );
    final fallback = lines.lastWhere((l) => l.contains('fallback kind='));
    expect(fallback, contains('rule=denies_training:ruhetag'));
    expect(fallback, contains('words=8'));
    expect(fallback, isNot(contains('Schlaf')));
  });

  test('Apple gets one firmer try before the rule text stands in', () async {
    setActiveLocale(const Locale('de'));
    const good =
        'Dein Schlaf war kurz. Für heute sind 2 Einheiten geplant. '
        'Halte beide locker.';
    final requests = <AppleCoachRequest>[];
    final client = AiCoachClient(
      appleSender: (request) async {
        requests.add(request);
        return requests.length == 1
            ? 'Dein Schlaf war kurz. Heute ist ein Ruhetag.'
            : good;
      },
      localModelFor: (_) => fail('No local model is chosen'),
      client: MockClient((_) async => fail('No HTTP for an on-device brief')),
    );
    String? source;
    final reply = await client.sendBriefing(
      _settings,
      _context(),
      onSource: (s) => source = s,
    );
    expect(reply, good);
    expect(source, 'Lokal · Apple Intelligence');
    expect(requests, hasLength(2));
  });

  test('briefingDeniesTraining spots rest wording, not plain advice', () {
    expect(briefingDeniesTraining('Take a rest day today.'), isTrue);
    expect(briefingDeniesTraining('Kein Training heute.'), isTrue);
    expect(briefingDeniesTraining('Keep both sessions easy.'), isFalse);
    expect(briefingDeniesTraining('Halte beide Einheiten locker.'), isFalse);
  });

  test(
    'the plan remains correct in every app language when the model omits it',
    () async {
      for (final locale in [
        'en',
        'de',
        'fr',
        'it',
        'es',
        'ca',
        'nb',
        'sk',
        'fi',
        'da',
      ]) {
        setActiveLocale(Locale(locale));
        final reply = await _client(
          _Reply('Rest today.'),
        ).sendBriefing(_settings, _context());
        expect(reply, contains(tr.briefPlannedTodayCount(2)), reason: locale);
      }
    },
  );

  group('a local model chosen in the settings', () {
    const qwen = AiCoachSettings(
      provider: AiProvider.localQwen,
      model: localQwenModelId,
      enabled: true,
      localModelAvailable: true,
      localModelInstalled: true,
    );
    const good =
        'Heute war ein ruhiger Tag. Für heute sind 2 Einheiten geplant, '
        'nimm sie locker und schlaf früh.';

    test('writes the briefing, labelled with its name', () async {
      setActiveLocale(const Locale('de'));
      final apple = _Reply('Apple schreibt das nicht.');
      final local = _Local(good);
      String? source;
      final reply = await AiCoachClient(
        appleSender: apple.send,
        localModelFor: (_) => local,
        client: MockClient((_) async => fail('no HTTP')),
      ).sendBriefing(qwen, _context(), onSource: (s) => source = s);
      expect(reply, good);
      expect(source, 'Lokal · Qwen3.5-2B');
      expect(apple.request, isNull);
      expect(local.calls, 1);
    });

    test('a reply in lower case goes to Apple Intelligence instead', () async {
      setActiveLocale(const Locale('de'));
      final apple = _Reply(good);
      String? source;
      final reply = await AiCoachClient(
        appleSender: apple.send,
        localModelFor: (_) => _Local(good.toLowerCase()),
        client: MockClient((_) async => fail('no HTTP')),
      ).sendBriefing(qwen, _context(), onSource: (s) => source = s);
      expect(reply, good);
      expect(source, 'Lokal · Apple Intelligence');
    });
  });
}

class _Local extends LocalModelService {
  _Local(this.reply);
  final String reply;
  var calls = 0;
  @override
  Future<String> generate(
    List<Map<String, String>> messages, {
    int maxTokens = 512,
  }) async {
    calls++;
    return reply;
  }
}
