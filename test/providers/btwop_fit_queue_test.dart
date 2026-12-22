import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/hilo_archive_provider.dart';
import 'package:fjelia/providers/hilo_calibration_provider.dart';
import 'package:fjelia/providers/btwop_directory_provider.dart';
import 'package:fjelia/providers/btwop_bp_provider.dart';
import 'package:fjelia/providers/btwop_provider.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../services/hilo_archive_store_test.dart' show event;

class ProbeDb extends AppDatabase {
  ProbeDb() : super(NativeDatabase.memory());
  int starts = 0;
  final gate = Completer<void>();
  @override
  Future<List<BpMeasurement>> getBpInRange(DateTime start, DateTime end) async {
    starts++;
    if (starts > 1) await gate.future;
    return [];
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'unrelated archive packets after sync do not repeat the strap fit',
    () async {
      final dir = await Directory.systemTemp.createTemp('bp_test');
      final db = ProbeDb();
      final store = HiloArchiveStore(
        HiloArchiveDatabase(NativeDatabase.memory()),
      );
      const device = BtwopDevice(
        id: 'test',
        name: 'test',
        family: DeviceFamily.btwop5,
      );
      final c = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          hiloArchiveProvider.overrideWith((ref) => store),
          hiloDevicesProvider.overrideWith(
            (ref) async => throw StateError('no Hilo'),
          ),
          btwopDirectoryProvider.overrideWithValue(() async => dir),
          btwopPairedProvider.overrideWith((ref) async => device),
          btwopLastSyncProvider.overrideWith((ref) async => DateTime.now()),
        ],
      );
      addTearDown(() async {
        if (!db.gate.isCompleted) db.gate.complete();
        c.dispose();
        await store.close();
        await db.close();
        await dir.delete(recursive: true);
      });
      await c.read(btwopLastSyncProvider.future);
      final probe = FutureProvider<void>(
        (ref) => estimateBtwopBpAfterSync(ref, newWindows: 1),
      );

      await c.read(probe.future).timeout(const Duration(seconds: 5));
      expect(db.starts, 1);

      for (int i = 0; i < 7; i++) {
        store.capture(
          event(i, i == 0 ? 'start' : 'packet', bytes: i == 0 ? null : [1, 2]),
        );
        await store.flush();
        expect(store.lastError, isNull);
        expect(await store.cuffReadings(), isEmpty);
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
      expect(db.starts, 1);
      // Repeated explicit refits while one read is blocked coalesce.
      c.invalidate(btwopBpStatusProvider);
      final sub = c.listen(btwopBpStatusProvider, (_, _) {});
      for (int i = 0; i < 100 && db.starts < 2; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(db.starts, 2);
      for (int i = 0; i < 5; i++) {
        c.invalidate(btwopBpStatusProvider);
        await Future<void>.delayed(const Duration(milliseconds: 15));
      }
      expect(db.starts, 2);
      db.gate.complete();
      expect(
        await c
            .read(btwopBpStatusProvider.future)
            .timeout(const Duration(seconds: 5)),
        isNotNull,
      );
      expect(db.starts, 3);
      sub.close();
      // A real subsequent strap import must trigger precisely one new fit.
      await c.refresh(probe.future).timeout(const Duration(seconds:5));
      expect(db.starts,4);
    },
  );
}
