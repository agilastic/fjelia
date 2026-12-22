import 'dart:async';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter_test/flutter_test.dart';

class _Memory implements SecretStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
  @override
  Future<void> delete(String key) async => values.remove(key);
}

/// The messages provider may go while its relay still waits for the
/// server (a slow network, the end of a test): it stops there quietly
/// instead of reading the closed container.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() => MessagesNotifier.relayTransport = null);

  test('a relay finishing after the provider went does not touch the closed '
      'container', () async {
    final store = _Memory();
    await PersonIdentity.create(
      store,
      deviceName: 'Ana phone',
      platform: 'ios',
    );
    FlutterSecureStorage.setMockInitialValues(store.values);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final answer = Completer<(int, Object?)>();
    var asked = 0;
    MessagesNotifier.relayTransport = (method, url, body, headers) {
      asked++;
      return answer.future;
    };
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    final notifier = container.read(messagesProvider.notifier);
    // A relay under way, waiting for the server.
    final running = notifier.relay();
    for (var i = 0; i < 100 && asked == 0; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(asked, greaterThan(0), reason: 'it reached the server');
    container.dispose();
    answer.complete((503, null));
    // Before: StateError, the container was read after it was disposed.
    await expectLater(running, completes);
    await expectLater(notifier.relay(), completes);
  });
}
