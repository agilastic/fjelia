import 'package:fjelia/services/background_keychain.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_keychain.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const store = BackgroundKeychain();
  late FakeKeychain keychain;
  setUp(() => keychain = FakeKeychain()..install());
  tearDown(() => keychain.remove());

  // A key each: what is moved is remembered while the app runs.
  for (final legacy in [false, true]) {
    test('an entry from before${legacy ? ' by an older plugin' : ''} moves '
        'with its first read and is there with the phone locked', () async {
      final key = 'token-$legacy';
      keychain.entries[key] = Entry('abc', 'unlocked', legacy: legacy);
      expect(await store.read(key: key), 'abc');
      expect(keychain.entries[key]!.level, 'first_unlock');
      expect(keychain.entries, isNot(contains('$key.moving')));
      keychain.locked = true;
      expect(await store.read(key: key), 'abc');
    });

    test('not moved yet and locked: an error, never "no entry"'
        '${legacy ? ' (older plugin)' : ''}', () async {
      final key = 'identity-$legacy';
      keychain.entries[key] = Entry('me', 'unlocked', legacy: legacy);
      keychain.locked = true;
      await expectLater(
        store.read(key: key),
        throwsA(isA<PlatformException>()),
      );
      keychain.locked = false;
      expect(await store.read(key: key), 'me');
    });

    test('a new value over an entry from before'
        '${legacy ? ' (older plugin)' : ''}', () async {
      final key = 'new-$legacy';
      keychain.entries[key] = Entry('old', 'unlocked', legacy: legacy);
      await store.write(key: key, value: 'new');
      keychain.locked = true;
      expect(await store.read(key: key), 'new');
    });
  }

  test('a move cut short loses nothing', () async {
    keychain.entries['cut'] = const Entry('me', 'unlocked', legacy: true);
    keychain.failWrite = 'cut';
    expect(await store.read(key: 'cut'), 'me');
    expect(keychain.entries, isNot(contains('cut')));
    expect(await store.read(key: 'cut'), 'me', reason: 'from the copy');
    keychain.failWrite = null;
    expect(await store.read(key: 'cut'), 'me');
    expect(keychain.entries['cut']!.level, 'first_unlock');
    expect(keychain.entries, isNot(contains('cut.moving')));
  });

  test('a token renewed during the move stays the renewed one', () async {
    keychain.entries['race'] = const Entry('old', 'unlocked');
    final read = store.read(key: 'race');
    final write = store.write(key: 'race', value: 'renewed');
    expect(await read, 'old');
    await write;
    expect(await store.read(key: 'race'), 'renewed');
  });

  test('deleted is gone, the copy too', () async {
    await store.write(key: 'gone', value: 'x');
    await store.delete(key: 'gone');
    expect(await store.read(key: 'gone'), isNull);
  });
}
