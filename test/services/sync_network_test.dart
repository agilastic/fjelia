import 'dart:async';

import 'package:fjelia/api/garmin_client.dart';
import 'package:fjelia/services/sync_network.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const _short = Duration(milliseconds: 40);
final _url = Uri.parse('https://example.com/data');
final _silence = Completer<http.Response>().future;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(SyncNetwork.takeLog);

  test('a request without an answer ends', () async {
    final c = TimeLimitedClient(
      'Garmin',
      limit: _short,
      inner: MockClient((_) => _silence),
    );
    await expectLater(c.get(_url), throwsA(isA<TimeoutException>()));
  });

  test('so does an answer that stops half way', () async {
    final body = StreamController<List<int>>()..add([1, 2]);
    final c = TimeLimitedClient(
      'Garmin',
      limit: _short,
      inner: MockClient.streaming(
        (_, _) async => http.StreamedResponse(body.stream, 200),
      ),
    );
    await expectLater(c.get(_url), throwsA(isA<TimeoutException>()));
    expect(body.hasListener, isFalse);
  });

  test('an answer comes through whole', () async {
    final c = TimeLimitedClient(
      'Garmin',
      inner: MockClient(
        (_) async => http.Response('yes', 201, headers: {'a': 'b'}),
      ),
    );
    final r = await c.get(_url);
    expect((r.body, r.statusCode, r.headers['a']), ('yes', 201, 'b'));
  });

  test('silent once, left out for the rest of the sync only', () async {
    var asked = 0;
    final silent = TimeLimitedClient(
      'Garmin',
      limit: _short,
      inner: MockClient((_) {
        asked++;
        return _silence;
      }),
    );
    final other = TimeLimitedClient(
      'Polar',
      inner: MockClient((_) async => http.Response('', 200)),
    );
    final network = SyncNetwork();
    await network.run(() async {
      for (var i = 0; i < 3; i++) {
        await expectLater(silent.get(_url), throwsA(isA<TimeoutException>()));
      }
      expect((await other.get(_url)).statusCode, 200);
      expect(() => SyncNetwork.check('Garmin'), throwsA(anything));
      SyncNetwork.check('Polar');
    });
    expect(asked, 1);
    expect(network.silent, {'Garmin'});
    await expectLater(silent.get(_url), throwsA(anything));
    expect(asked, 2);
  });

  test('all services together have the budget; afterwards none', () async {
    final slow = TimeLimitedClient(
      'Garmin',
      inner: MockClient((_) => _silence),
    );
    final late = TimeLimitedClient(
      'Polar',
      inner: MockClient((_) async => http.Response('', 200)),
    );
    final clock = Stopwatch()..start();
    await SyncNetwork(budget: _short).run(() async {
      SyncNetwork.current!.startBudget();
      await expectLater(slow.get(_url), throwsA(isA<TimeoutException>()));
      await expectLater(late.get(_url), throwsA(isA<TimeoutException>()));
      SyncNetwork.current!.endBudget();
    });
    expect(clock.elapsed, lessThan(const Duration(seconds: 5)));
  });

  test('a login being renewed is not cut by the budget', () async {
    final c = TimeLimitedClient(
      'Polar',
      inner: MockClient((_) async {
        await Future<void>.delayed(_short * 3);
        return http.Response('new', 200);
      }),
    );
    await SyncNetwork(budget: _short).run(() async {
      SyncNetwork.current!.startBudget();
      final r = await c.post(Uri.parse('https://example.com/v1/polar/refresh'));
      expect(r.body, 'new');
    });
  });

  test('the load log says what the sync waits for, then how it went', () async {
    final answer = Completer<http.Response>();
    final c = TimeLimitedClient(
      'Garmin',
      inner: MockClient((_) => answer.future),
    );
    final sync = (SyncNetwork()..online = true).run(() => c.get(_url));
    await pumpEventQueue();
    expect(SyncNetwork.takeLog(), ['sync:0s:online:waits=Garmin']);
    answer.complete(http.Response('', 200));
    await sync;
    expect(SyncNetwork.takeLog(), ['synced:0s:online']);
    expect(SyncNetwork.takeLog(), isEmpty);
  });

  group('Garmin login', () {
    GarminClient expired(Future<http.Response> Function() refresh) {
      FlutterSecureStorage.setMockInitialValues({
        'garmin_access_token': 'old',
        'garmin_refresh_token': 'renew',
        'garmin_expires_at': '1',
      });
      return GarminClient(client: MockClient((_) => refresh()));
    }

    test('no answer to the renewal is no refused login', () async {
      final c = expired(() => throw http.ClientException('connection lost'));
      await expectLater(
        c.listWorkoutIds(),
        throwsA(isNot(isA<GarminAuthException>())),
      );
      expect(await c.isLoggedIn, isTrue);
    });

    test('nor is a problem at Garmin', () async {
      final c = expired(() async => http.Response('', 503));
      await expectLater(c.listWorkoutIds(), throwsA(isA<GarminApiException>()));
      expect(await c.isLoggedIn, isTrue);
    });

    test('a refused one still signs out', () async {
      final c = expired(() async => http.Response('', 401));
      await expectLater(
        c.listWorkoutIds(),
        throwsA(isA<GarminAuthException>()),
      );
      expect(await c.isLoggedIn, isFalse);
    });

    test('the calendar without an answer is not an empty one', () async {
      FlutterSecureStorage.setMockInitialValues({'garmin_access_token': 'a'});
      final c = GarminClient(
        client: MockClient((_) => throw http.ClientException('lost')),
      );
      await expectLater(c.getScheduledWorkouts(), throwsA(anything));
    });
  });
}
