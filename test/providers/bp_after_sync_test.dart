import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/hilo_archive_provider.dart';
import 'package:fjelia/providers/hilo_sync_provider.dart';
import 'package:fjelia/providers/offline_bp_provider.dart';
import 'package:fjelia/providers/ownoop_bp_provider.dart';
import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:fjelia/services/offline_bp_service.dart';
import 'package:fjelia/services/hilo_prv_import.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs [body] with a Ref of [container].
final _probe = FutureProvider.family<void, Future<void> Function(Ref)>(
  (ref, body) => body(ref),
);

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  test('after a bracelet sync its blood pressure is estimated and stored, '
      'without the blood pressure page', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    addTearDown(db.close);
    addTearDown(store.close);
    var estimated = 0;
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        hiloArchiveProvider.overrideWith((ref) => store),
        offlineBpProvider.overrideWith((ref) async {
          estimated++;
          return OfflineBp.none;
        }),
      ],
    );
    addTearDown(container.dispose);
    await container.read(_probe(afterHiloSync).future);
    expect(estimated, 1);
    // Every sync again: new recordings.
    await container.read(_probe((ref) => afterHiloSync(ref)).future);
    expect(estimated, 2);
  });

  test('after a strap sync with new pulse windows its blood pressure is '
      'fitted and stored; without new windows nothing', () async {
    var fitted = 0, estimated = 0;
    final container = ProviderContainer(
      overrides: [
        ownoopBpFitProvider.overrideWith((ref) async {
          fitted++;
          return null;
        }),
        ownoopBpProvider.overrideWith((ref) async {
          await ref.watch(ownoopBpFitProvider.future);
          estimated++;
          return const [];
        }),
      ],
    );
    addTearDown(container.dispose);
    await container.read(
      _probe((ref) => estimateOwnoopBpAfterSync(ref, newWindows: 0)).future,
    );
    expect((fitted, estimated), (0, 0));
    await container.read(
      _probe((ref) => estimateOwnoopBpAfterSync(ref, newWindows: 3)).future,
    );
    expect((fitted, estimated), (1, 1));
  });

  test('a bracelet sync stores its blood pressure even when the nights '
      'fail, and estimates it before them', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    addTearDown(db.close);
    var estimated = 0;
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        // The archive closed under the nights: they fail.
        hiloArchiveProvider.overrideWith((ref) {
          unawaited(store.close());
          return store;
        }),
        offlineBpProvider.overrideWith((ref) async {
          estimated++;
          return OfflineBp.none;
        }),
      ],
    );
    addTearDown(container.dispose);
    await container.read(_probe(afterHiloSync).future);
    expect(estimated, 1);
  });

  test(
    'a run after a sync that never ends does not stop the next syncs',
    () async {
      final states = StreamController<HiloSyncState>.broadcast();
      addTearDown(states.close);
      var now = DateTime(2026, 12, 16, 7);
      var runs = 0;
      final sub = importAfterHiloSync(states.stream, () {
        runs++;
        return Completer<void>().future; // hangs, as on 16 Dec
      }, clock: () => now);
      addTearDown(sub.cancel);
      const done = HiloSyncState(status: HiloSyncStatus.done);
      states.add(done);
      await Future<void>.delayed(Duration.zero);
      expect(runs, 1);
      // A minute later the run counts as still going: this sync is in it.
      now = now.add(const Duration(minutes: 1));
      states.add(done);
      await Future<void>.delayed(Duration.zero);
      expect(runs, 1);
      // Past the limit it counts as stuck: the next sync runs again.
      now = now.add(const Duration(minutes: 15));
      states.add(done);
      await Future<void>.delayed(Duration.zero);
      expect(runs, 2);
    },
  );
}
