import 'dart:convert';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/l10n/app_localizations_en.dart';
import 'package:fjelia/services/oauth_token_store.dart';
import 'package:fjelia/services/platform_problem.dart';
import 'package:fjelia/services/polar_service.dart';
import 'package:fjelia/services/suunto_service.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Signer implements SuuntoRequestSigner {
  @override
  bool get isAvailable => true;
  @override
  String totp(String salt) => '1';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l = AppLocalizationsEn();
  late AppDatabase db;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  test('the platforms without an answer are told once, together', () {
    final polar = l.syncSignInAgain('Polar');
    final lines = syncErrorLines(
      l,
      ['Garmin sync error: x', 'Activity sync error: y', polar],
      silent: {'BrightSky', 'Renpho', 'Garmin'},
    );
    expect(lines, [l.syncWeakConnection('Garmin, Renpho'), polar]);
    // Also when the calls themselves reported nothing.
    expect(syncErrorLines(l, const [], silent: {'Suunto'}), hasLength(1));
    expect(syncErrorLines(l, const [], silent: {'BrightSky'}), isEmpty);
  });

  test('one value missing is not reported, nothing at all is', () {
    expect(platformProblem(l, 'X', error: 'sleep: 404', got: 3), isNull);
    expect(platformProblem(l, 'X', error: 'HTTP 500'), contains('X'));
    expect(platformProblem(l, 'X'), isNull);
    expect(platformProblem(l, 'X', signIn: true, got: 3), contains('sign in'));
  });

  test('both messages name the platform in every language', () async {
    for (final locale in AppLocalizations.supportedLocales) {
      final t = await AppLocalizations.delegate.load(locale);
      expect(t.syncSignInAgain('Polar'), startsWith('Polar'));
      expect(t.syncSignInAgain('Polar'), contains(t.connections));
      expect(t.syncSignInAgain('Polar'), contains(t.settings));
      expect(t.syncPlatformFailed('Polar'), startsWith('Polar'));
    }
  });

  group('Polar', () {
    Future<PolarSyncResult> sync(
      http.Response Function(http.Request) answer, {
      bool expired = false,
    }) async {
      FlutterSecureStorage.setMockInitialValues({
        'polar_auth_v1': '{"userId":"42"}',
      });
      await oauthTokenStore.save(
        'polar',
        OAuthToken(
          accessToken: 'a',
          refreshToken: 'r',
          expiresAt: DateTime.now().add(Duration(days: expired ? -1 : 1)),
        ),
      );
      return PolarService(
        db,
        client: MockClient((r) async => answer(r)),
      ).sync(days: 7);
    }

    test('a refused login asks to sign in again', () async {
      final r = await sync((_) => http.Response('', 401));
      expect(polarProblem(l, r), l.syncSignInAgain('Polar'));
    });
    test('data not shared (403) does not', () async {
      final r = await sync(
        (r) => r.url.path.contains('sleep')
            ? http.Response('', 403)
            : http.Response('[]', 200),
      );
      expect(polarProblem(l, r), isNull);
    });
    test('nothing new is no problem', () async {
      final r = await sync((_) => http.Response('[]', 200));
      expect(polarProblem(l, r), isNull);
    });
  });

  group('Suunto', () {
    SuuntoService service(int status, {int daysOld = 1}) {
      FlutterSecureStorage.setMockInitialValues({
        'suunto_auth_v1': jsonEncode({
          'sessionKey': 's',
          'email': null,
          'phoneNumber': '+49',
          'timestampMs': DateTime.now()
              .subtract(Duration(days: daysOld))
              .millisecondsSinceEpoch,
        }),
      });
      return SuuntoService(
        db,
        client: MockClient((_) async => http.Response('[]', status)),
        signer: _Signer(),
      );
    }

    test('refused, failed and fine', () async {
      expect(
        suuntoProblem(l, await service(401).sync()),
        l.syncSignInAgain('Suunto'),
      );
      expect(
        suuntoProblem(l, await service(500).sync()),
        l.syncPlatformFailed('Suunto'),
      );
      expect(suuntoProblem(l, await service(200).sync()), isNull);
    });
    test('a session that ran out is said for a week, not for ever', () async {
      expect(await service(200, daysOld: 5).expiredLately, isFalse);
      expect(await service(200, daysOld: 31).expiredLately, isTrue);
      expect(await service(200, daysOld: 60).expiredLately, isFalse);
    });
  });
}
