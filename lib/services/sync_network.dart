import 'dart:async';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'package:fjelia_core/utils/log.dart';

/// How the online services answer during one sync. On a weak connection the
/// check for internet still passes, and then every request waited on its own,
/// one after the other: the sync ran for minutes (26 Dec 2026). A service
/// that does not answer once is left out for the rest of that sync, and all
/// online services together have [budget].
///
/// It is found through the zone the sync runs in, so what the athlete does
/// meanwhile (sign in, send a workout) is not held to it.
class SyncNetwork {
  SyncNetwork({this.budget = const Duration(seconds: 60)});

  final Duration budget;

  static const _key = #fjeliaSyncNetwork;

  /// The sync this code runs in; null outside of one and once it is over.
  static SyncNetwork? get current {
    final n = Zone.current[_key];
    return n is SyncNetwork && !n._over ? n : null;
  }

  static SyncNetwork? _running;
  static final _finished = <String>[];

  final _clock = Stopwatch()..start();
  final _waiting = <String, int>{};
  Duration? _until;
  bool _over = false;

  /// Whether there was internet when the sync began; null before the check.
  bool? online;

  /// Services that did not answer in time.
  final silent = <String>{};

  /// [silent], and those whose connection failed: what they said about the
  /// login does not count.
  final unreachable = <String>{};

  Future<T> run<T>(Future<T> Function() body) async {
    _running = this;
    try {
      return await runZoned(body, zoneValues: {_key: this});
    } finally {
      _over = true;
      if (identical(_running, this)) _running = null;
      _finished.add(_describe('synced'));
      // Nobody reads it where the load is not recorded.
      if (_finished.length > 10) _finished.removeAt(0);
      log('[Sync] network: ${_finished.last}');
    }
  }

  void startBudget() => _until = _clock.elapsed + budget;
  void endBudget() => _until = null;

  /// What is left for the online services; null while nothing limits them.
  Duration? get remaining {
    final until = _until;
    if (until == null) return null;
    final left = until - _clock.elapsed;
    return left.isNegative ? Duration.zero : left;
  }

  /// Throws when [service] did not answer earlier in this sync. Also asked
  /// before something is stored that a missing answer would leave incomplete.
  static void check(String service) {
    if (current?.silent.contains(service) ?? false) {
      throw TimeoutException('$service did not answer', Duration.zero);
    }
  }

  String _describe(String what) => [
    what,
    '${_clock.elapsed.inSeconds}s',
    if (online case final o?) o ? 'online' : 'offline',
    if (!_over && _waiting.isNotEmpty) 'waits=${_waiting.keys.join('+')}',
    if (silent.isNotEmpty) 'silent=${silent.join('+')}',
  ].join(':');

  /// For the load log: the syncs that ended since the last call, and the one
  /// running, with the services it waits for.
  static List<String> takeLog() {
    final lines = [..._finished, ?_running?._describe('sync')];
    _finished.clear();
    return lines;
  }
}

/// Whether [error] says that no answer came, rather than a refusal.
bool isNoAnswer(Object error) =>
    error is TimeoutException ||
    error is http.ClientException ||
    '$error'.contains('SocketException');

/// An HTTP client for one online [service] whose requests end: after [limit]
/// without an answer (or without more of it) they fail with a
/// [TimeoutException]. During a sync it keeps to [SyncNetwork].
class TimeLimitedClient extends http.BaseClient {
  TimeLimitedClient(
    this.service, {
    http.Client? inner,
    this.limit = const Duration(seconds: 20),
    bool Function(http.BaseRequest)? seeThrough,
  }) : _inner = inner ?? http.Client(),
       _seeThrough = seeThrough ?? renewsLogin;

  final String service;
  final Duration limit;
  final http.Client _inner;

  /// Requests that must not be given up half way: the service may have acted
  /// on them. They get [longLimit], and the sync's budget does not cut them.
  final bool Function(http.BaseRequest) _seeThrough;
  static const longLimit = Duration(seconds: 60);

  /// A renewed login replaces the old one: without its answer the athlete
  /// would be signed out.
  static bool renewsLogin(http.BaseRequest r) =>
      r.url.path.contains(RegExp('token|refresh|oauth'));

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final network = SyncNetwork.current;
    SyncNetwork.check(service);
    final whole = _seeThrough(request);
    if (network?.remaining == Duration.zero) {
      network!.silent.add(service);
      network.unreachable.add(service);
      throw TimeoutException('$service: no time left', network.budget);
    }
    Duration wait() {
      if (whole) return limit > longLimit ? limit : longLimit;
      final left = network?.remaining;
      return left == null || left > limit ? limit : left;
    }

    network?._waiting.update(service, (n) => n + 1, ifAbsent: () => 1);
    final answer = _inner.send(request);
    StreamIterator<List<int>>? body;
    try {
      final response = await answer.timeout(wait());
      body = StreamIterator(response.stream);
      final bytes = BytesBuilder(copy: false);
      while (await body.moveNext().timeout(wait())) {
        bytes.add(body.current);
      }
      return http.StreamedResponse(
        http.ByteStream.fromBytes(bytes.takeBytes()),
        response.statusCode,
        contentLength: response.contentLength,
        request: response.request,
        headers: response.headers,
        isRedirect: response.isRedirect,
        persistentConnection: response.persistentConnection,
        reasonPhrase: response.reasonPhrase,
      );
    } on TimeoutException {
      network?.silent.add(service);
      network?.unreachable.add(service);
      // An answer that still comes is let go, with its connection.
      if (body case final b?) {
        unawaited(b.cancel().then((_) {}, onError: (_) {}));
      } else {
        unawaited(
          answer.then<void>(
            (r) => r.stream.listen(null, onError: (_) {}).cancel(),
            onError: (_) {},
          ),
        );
      }
      log('[Net] $service did not answer in time');
      rethrow;
    } catch (_) {
      network?.unreachable.add(service);
      rethrow;
    } finally {
      if (network != null) {
        final n = (network._waiting[service] ?? 1) - 1;
        n > 0
            ? network._waiting[service] = n
            : network._waiting.remove(service);
      }
    }
  }

  @override
  void close() => _inner.close();
}
