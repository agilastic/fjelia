import 'dart:async';
import 'dart:convert';

import 'package:fjelia/services/ai_coach_client.dart';
import 'package:fjelia/services/ai_coach_settings.dart';
import 'package:fjelia_core/models/chat_message.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a long chat reaches a cloud model with older answers cut', () async {
    FlutterSecureStorage.setMockInitialValues({
      'ai_coach_api_key_openai': 'test-key',
    });
    late String body;
    final client = AiCoachClient(
      client: MockClient((request) async {
        body = request.body;
        return http.Response('{}', 200);
      }),
    );
    const detail = 'Further detail on sleep and load. ';
    final oldAnswer = 'Train easy today. ${detail * 30}';
    final lines = <String>[];
    try {
      await runZoned(
        () => client.send(
          const AiCoachSettings(
            provider: AiProvider.openai,
            model: 'test-model',
            hasApiKey: true,
            enabled: true,
            consentMode: AiConsentMode.session,
          ),
          [
            for (var i = 0; i < 8; i++) ...[
              ChatMessage(text: 'Question $i?', isUser: true),
              ChatMessage(text: oldAnswer, isUser: false),
            ],
            const ChatMessage(text: 'And tomorrow?', isUser: true),
          ],
          '[Context:V4]',
        ),
        zoneSpecification: ZoneSpecification(
          print: (_, _, _, line) => lines.add(line),
        ),
      );
    } catch (_) {
      // Only the request matters.
    }
    final messages = (jsonDecode(body)['messages'] as List)
        .cast<Map<String, dynamic>>()
        .skip(1)
        .toList();
    expect(messages.last['content'], 'And tomorrow?');
    expect(messages[1]['content'], startsWith('Train easy today.'));
    expect(messages[1]['content'], endsWith('…'));
    // The latest answers go as written.
    expect(messages[messages.length - 2]['content'], oldAnswer);
    // The debug log tells the sizes before and after.
    final compact = lines.singleWhere((l) => l.contains('[AiCompact]'));
    expect(compact, contains('history messages=17->${messages.length}'));
    expect(compact, matches(RegExp(r'tokens_est=\d+->\d+ saved=[1-9]\d*%')));
    expect(
      lines.singleWhere((l) => l.contains('[AiSize]')),
      matches(RegExp(r'kind=chat context chars=12 tokens_est=3 history')),
    );
  });
}
