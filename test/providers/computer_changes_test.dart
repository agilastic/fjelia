import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/computer_changes.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart'
    show fullSyncListenerProvider, syncStatusListenerProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [followComputerChanges] with a provider's ref, as the relay calls it.
final _follow = Provider<void Function(String, int)>(
  (ref) =>
      (origin, after) => followComputerChanges(ref, origin, afterSeq: after),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('changes from the computer, through the relay too: the screens read '
      'again', () async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    final status = container.read(syncStatusListenerProvider);
    final full = container.read(fullSyncListenerProvider);
    container.read(_follow)('relay:mac', 0);
    expect(container.read(syncStatusListenerProvider), status + 1);
    expect(container.read(fullSyncListenerProvider), full + 1);
  });
}
