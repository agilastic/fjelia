import 'dart:async';
import 'dart:io';

import 'package:fjelia/services/online_check.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const servers = [('dns', 53), ('one', 443), ('two', 443)];
  Future<bool> check(Set<String> open, {Set<String> silent = const {}}) =>
      hasInternet(
        servers: servers,
        timeout: const Duration(milliseconds: 30),
        reach: (host, _) => silent.contains(host)
            ? Completer<void>().future
            : open.contains(host)
            ? Future.value()
            : Future.error(const SocketException('blocked')),
      );

  test('a network that blocks one server is still online', () async {
    expect(await check({'one'}), isTrue);
    expect(await check({'two'}, silent: {'dns', 'one'}), isTrue);
  });
  test('none answers: offline, also when they stay silent', () async {
    expect(await check({}), isFalse);
    expect(await check({}, silent: {'dns', 'one', 'two'}), isFalse);
  });
}
