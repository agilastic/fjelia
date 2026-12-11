import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/source_priority_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test(
    'changing a data priority redraws views by bumping the sync listener',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await container.read(sourcePriorityProvider.future);
      final before = container.read(syncStatusListenerProvider);

      await container
          .read(sourcePriorityProvider.notifier)
          .reorder(SourceGroup.body, 0, 2);
      expect(container.read(syncStatusListenerProvider), greaterThan(before));

      final afterReorder = container.read(syncStatusListenerProvider);
      await container.read(sourcePriorityProvider.notifier).reset();
      expect(
        container.read(syncStatusListenerProvider),
        greaterThan(afterReorder),
      );
    },
  );
}
