import 'dart:async';
import 'dart:io';

/// Whether there is internet: any of a few servers answers. One alone said
/// "offline" wherever a network blocks it, as many company and hotel
/// networks do with a foreign DNS server, and every online sync was left
/// out (24 Dec 2026).
Future<bool> hasInternet({
  List<(String, int)> servers = const [
    ('8.8.8.8', 53),
    ('www.fjelia.com', 443),
    ('www.apple.com', 443),
  ],
  Future<void> Function(String host, int port) reach = _connect,
  Duration timeout = const Duration(seconds: 3),
}) {
  final answer = Completer<bool>();
  var open = servers.length;
  for (final (host, port) in servers) {
    // The name's lookup is not part of the socket's own timeout.
    reach(host, port)
        .timeout(timeout)
        .then(
          (_) {
            if (!answer.isCompleted) answer.complete(true);
          },
          onError: (Object _) {
            if (--open == 0 && !answer.isCompleted) answer.complete(false);
          },
        );
  }
  return answer.future;
}

Future<void> _connect(String host, int port) async => (await Socket.connect(
  host,
  port,
  timeout: const Duration(seconds: 3),
)).destroy();
