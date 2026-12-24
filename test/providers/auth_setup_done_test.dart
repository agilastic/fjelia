import 'dart:convert';

import 'package:fjelia/api/garmin_client.dart';
import 'package:fjelia/api/renpho_client.dart';
import 'package:fjelia/providers/auth_provider.dart';
import 'package:fjelia/providers/locked_start_provider.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_keychain.dart';

class _NoAktiia implements AktiiaClient {
  @override
  Future<bool> get isLoggedIn async => false;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoGarmin extends GarminClient {
  @override
  Future<bool> get isLoggedIn async => false;
}

Future<AuthNotifier> _start() async {
  final auth = AuthNotifier(_NoAktiia(), _NoGarmin(), RenphoClient());
  for (var i = 0; i < 50 && auth.state.status == LoginStatus.loading; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  return auth;
}

void main() {
  test('finishing setup without an account is kept across starts', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final first = await _start();
    expect(first.state.status, LoginStatus.needsOnboarding);

    await first.skipGarmin();
    expect(first.state.status, LoginStatus.loggedIn);

    final next = await _start();
    expect(next.state.status, LoginStatus.loggedIn);
  });

  group('started with the phone locked', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late FakeKeychain keychain;
    var front = false;
    setUp(() {
      front = false;
      keychain = FakeKeychain()
        ..entries['setup_finished_v1'] = const Entry('true', 'unlocked')
        ..locked = true
        ..install();
    });
    tearDown(() => keychain.remove());
    AuthNotifier start() => AuthNotifier(
      _NoAktiia(),
      _NoGarmin(),
      RenphoClient(),
      inFront: () => front,
      retryAfter: Duration.zero,
    );

    test('never setup; logged in once it is opened', () async {
      final auth = start();
      addTearDown(auth.dispose);
      await pumpEventQueue();
      expect(
        (auth.state.status, auth.state.unreadable),
        (LoginStatus.loading, true),
      );
      keychain.locked = false;
      front = true;
      await auth.recheck();
      expect(
        (auth.state.status, auth.state.unreadable),
        (LoginStatus.loggedIn, false),
      );
    });

    test('a keychain that never answers does not hold the start', () async {
      front = true;
      final auth = start();
      addTearDown(auth.dispose);
      await pumpEventQueue(times: 200);
      expect(
        (auth.state.status, auth.state.unreadable),
        (LoginStatus.loading, false),
      );
    });

    test('the profile is read again, not left failed', () async {
      keychain.entries['user_profile_v1'] = Entry(
        jsonEncode(const UserProfile(waistCm: 81).toJson()),
        'unlocked',
      );
      final container = ProviderContainer();
      addTearDown(container.dispose);
      container.listen(userProfileProvider, (_, _) {});
      await pumpEventQueue();
      expect(container.read(userProfileProvider).hasError, isTrue);
      keychain.locked = false;
      container.read(rereadAfterLockProvider)();
      expect((await container.read(userProfileProvider.future)).waistCm, 81);
    });
  });
}
