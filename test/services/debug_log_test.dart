import 'package:fjelia/services/debug_log.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mail addresses, tokens and passwords never reach the log', () {
    for (final (line, secret) in [
      ('[X] login: anna.berg+run@example.co.uk', 'example'),
      ('{"sessionkey":"s3cr3t"}', 's3cr3t'),
      ('{"access_token": "abc.def-1", "expires_in": 60}', 'abc.def'),
      ('refresh_token=r-99&grant=x', 'r-99'),
      ('Authorization: Bearer eyJhbGci.x.y', 'eyJ'),
      ('password: hunter2', 'hunter2'),
    ]) {
      final shown = DebugLog.withoutSecrets(line);
      expect(shown, isNot(contains(secret)), reason: line);
    }
  });
  test('what helps to find a fault stays', () {
    for (final line in [
      '[Garmin] → 200 (512 bytes)',
      '[AiCoach] total_tokens_est=812 cached=true',
      '[Coros] token expired — attempting silent relogin',
      '[Aktiia] getValidToken: token valid until 2026-12-24 10:00',
      '[Live] sent up to 1766570000000 (live, paused)',
    ]) {
      expect(DebugLog.withoutSecrets(line), line);
    }
  });
}
