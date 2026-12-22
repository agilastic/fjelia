import 'dart:convert';

import 'package:fjelia/services/ai_coach_client.dart';
import 'package:fjelia/services/ai_coach_settings.dart';
import 'package:fjelia/services/apple_coach_request.dart';
import 'package:fjelia_core/models/chat_message.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

/// The on-device request is sized by the model's own token count, and a
/// section is chosen with its entries.
void main() {
  final question = [
    const ChatMessage(text: 'How should I train tomorrow?', isUser: true),
  ];
  // Four hundred activities under their section, and more sections.
  final context = [
    '[Context:V4][Today:2026-12-13,Weekday:Sun,TimeNow:18:00]',
    '[HRV:Latest:2026-12-13,Night:52,Weekly7d:55]',
    '[Activities:]',
    for (var d = 1; d <= 400; d++)
      '- [D:2026-11-${(d % 28 + 1).toString().padLeft(2, '0')},Type:running,'
          'Dur:${30 + d}min,AvgHR:${130 + d % 20},Src:garmin]',
    '[Weather:TempNow:4,WindKmh:12]',
  ].join('\n');

  AppleCoachRequest build(int budget) =>
      AppleCoachRequest.build(question, context, budget: budget);

  /// A tokenizer of three bytes a token, with a window of [window].
  AppleTokenCounter counter(int window, {List<int>? calls}) => (r) async {
    calls?.add(r.inputBytes);
    return (
      instructions: (utf8.encode(r.instructions).length / 3).ceil(),
      prompt: (utf8.encode(r.prompt).length / 3).ceil(),
      contextSize: window,
    );
  };

  int tokens(AppleCoachRequest r) =>
      (utf8.encode(r.instructions).length / 3).ceil() +
      (utf8.encode(r.prompt).length / 3).ceil();

  test(
    'the window is filled by the model\'s own count, never overfilled',
    () async {
      final fitted = await fitAppleRequest(
        build,
        budget: 3000,
        count: counter(4096),
      );
      expect(fitted.inputBytes, greaterThan(build(3000).inputBytes));
      expect(tokens(fitted), lessThanOrEqualTo(4096 - 400 - 120));
      // A larger window takes more of the data.
      final larger = await fitAppleRequest(
        build,
        budget: 3000,
        count: counter(8192),
      );
      expect(larger.inputBytes, greaterThan(fitted.inputBytes));
      expect(tokens(larger), lessThanOrEqualTo(8192 - 400 - 120));
    },
  );

  test('without a count it is the byte budget, as before', () async {
    final r = await fitAppleRequest(
      build,
      budget: 3000,
      count: (_) async => null,
    );
    expect(r.prompt, build(3000).prompt);
  });

  test('a fixed part beyond the byte guess still fits by the count', () async {
    // 1200 bytes leave no room for the instructions: the byte guess alone
    // gives up, the model's count does not.
    expect(() => build(1200), throwsA(isA<AiCoachException>()));
    final r = await fitAppleRequest(build, budget: 1200, count: counter(4096));
    expect(tokens(r), lessThanOrEqualTo(4096 - 520));
    // Without counting, the same message as before.
    await expectLater(
      fitAppleRequest(build, budget: 1200, count: (_) async => null),
      throwsA(isA<AiCoachException>()),
    );
  });

  test('entries come with their section, as a table, never alone', () {
    final r = build(6000);
    final data = r.prompt.split('Recent chat:').first;
    final lines = data.split('\n');
    final rows = lines.indexWhere((l) => l.startsWith('- [Rows:'));
    expect(rows, greaterThan(0));
    expect(lines[rows - 1], '[Activities:]');
    expect(
      lines[rows],
      '- [Rows:D|Dur|AvgHR|Year=2026|Type=running|Src=garmin]',
    );
    expect(lines[rows + 1], startsWith('  11-02|31min|'));
    expect(r.instructions, contains('[Rows:a|b] heads a table'));
    expect(data, isNot(contains('- [D:')));
  });

  for (final failure in [
    'exceededContextWindowSize',
    // The plugin's own cap on the prompt's length.
    'PlatformException(promptTooLong(10925), FoundationModelsError)',
  ]) {
    test('the app sizes Apple\'s request by its count, and falls back to the '
        'byte budget after $failure', () async {
      final sent = <int>[];
      var calls = 0;
      final client = AiCoachClient(
        appleSender: (r) async {
          sent.add(r.inputBytes);
          if (calls++ == 0) throw Exception(failure);
          return 'Keep tomorrow easy: your HRV of 52 is below its average.';
        },
        appleTokenCounter: counter(4096),
        client: MockClient((_) async => fail('no HTTP')),
      );
      await client.send(
        const AiCoachSettings(
          provider: AiProvider.appleIntelligence,
          enabled: true,
        ),
        question,
        context,
      );
      expect(sent, hasLength(2));
      expect(sent.first, greaterThan(build(3000).inputBytes));
      expect(sent.last, lessThanOrEqualTo(2200));
    });
  }
}
