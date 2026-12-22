import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:fjelia/providers/nearby_sync_provider.dart';
import 'package:fjelia_core/services/sync/sync_tables.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

/// Messages without the relay: only what was asked of it.
class _Messages extends MessagesNotifier {
  final relayed = <bool>[];

  @override
  MessagesState build() => const MessagesState();

  @override
  Future<void> relay({bool data = false}) async => relayed.add(data);

  @override
  void changed() {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the computer out of reach nearby: the training goes on through the '
      'relay', () async {
    // Paired: the computer's secret is kept.
    FlutterSecureStorage.setMockInitialValues({
      'fjelia.sync.secret.mac': 's' * 64,
    });
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final messages = _Messages();
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        messagesProvider.overrideWith(() => messages),
      ],
    );
    addTearDown(container.dispose);
    final mac = SyncPeer(
      deviceId: 'mac',
      name: 'Studio Mac',
      fingerprint: 'f' * 64,
      pairedAt: DateTime(2026, 11, 25),
      categories: {SyncCategory.activities},
      address: '127.0.0.1:9', // nothing listens there
    );
    await container.read(nearbySyncProvider.notifier).sync(mac);
    expect(
      container.read(nearbySyncProvider)['mac'],
      isA<NearbySyncFailed>().having(
        (f) => f.problem,
        'problem',
        NearbySyncProblem.unreachable,
      ),
    );
    expect(messages.relayed, contains(true));
  });
}
