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
import 'package:fjelia/services/hilo_prv_import.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Runs [body] with a Ref of [container].
final _probe = FutureProvider.family<void, Future<void> Function(Ref)>(
  (ref, body) => body(ref),
);

/// What [body] prints (the log).
Future<List<String>> _printed(Future<void> Function() body) async {
  final lines = <String>[];
  await runZoned(
    body,
    zoneSpecification: ZoneSpecification(
      print: (_, _, _, line) => lines.add(line),
    ),
  );
  return lines;
}

bool _estimated(String line) =>
    line.contains('[OfflineBp] ') && line.contains('recordings') ||
    line.contains('[OfflineBp] failed');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('after a bracelet sync its blood pressure is estimated and stored, '
      'without the blood pressure page', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    addTearDown(db.close);
    addTearDown(store.close);
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        hiloArchiveProvider.overrideWith((ref) => store),
      ],
    );
    addTearDown(container.dispose);
    final lines = await _printed(() async {
      await container.read(_probe(afterHiloSync).future);
      // Every sync again: new recordings.
      await container.read(_probe((ref) => afterHiloSync(ref)).future);
    });
    expect(lines.where(_estimated), hasLength(2));
  });

  test('a sync waits for no provider: the archive changing during the '
      'estimate never leaves the run after it hanging', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    addTearDown(db.close);
    addTearDown(store.close);
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        hiloArchiveProvider.overrideWith((ref) => store),
      ],
    );
    addTearDown(container.dispose);
    // The page shows it: the provider follows the archive.
    final sub = container.listen(offlineBpProvider, (_, _) {});
    addTearDown(sub.close);
    final run = container.read(_probe(afterHiloSync).future);
    store.notifyListeners();
    await run.timeout(const Duration(seconds: 20));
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

  test('a bracelet sync with a broken archive still tries its blood '
      'pressure and ends', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    addTearDown(db.close);
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        hiloArchiveProvider.overrideWith((ref) => store),
      ],
    );
    addTearDown(container.dispose);
    // The archive is gone: the estimate is tried all the same, and the
    // run ends.
    await store.db.close();
    final lines = await _printed(
      () => container.read(_probe(afterHiloSync).future),
    );
    final estimate = lines.indexWhere(_estimated);
    expect(estimate, isNonNegative);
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

  test('the archive changing while the blood pressure is worked out builds '
      'it anew without the old run failing', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final store = HiloArchiveStore(
      HiloArchiveDatabase(NativeDatabase.memory()),
    );
    addTearDown(db.close);
    addTearDown(store.close);
    final printed = <String>[];
    await runZoned(
      () async {
        final container = ProviderContainer(
          overrides: [
            databaseProvider.overrideWithValue(db),
            hiloArchiveProvider.overrideWith((ref) => store),
          ],
        );
        addTearDown(container.dispose);
        final sub = container.listen(offlineBpProvider, (_, _) {});
        addTearDown(sub.close);
        final first = container.read(offlineBpProvider.future);
        // A bracelet transfer writes to the archive meanwhile.
        store.notifyListeners();
        await first;
        await container.read(offlineBpProvider.future);
        await Future<void>.delayed(const Duration(milliseconds: 50));
      },
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, line) => printed.add(line),
      ),
    );
    expect(printed.where((l) => l.contains('[OfflineBp] failed')), isEmpty);
  });
}
