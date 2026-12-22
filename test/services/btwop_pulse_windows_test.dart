import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/btwop_bp_service.dart';
import 'package:fjelia/services/btwop_history_store.dart';
import 'package:fjelia_core/services/btwop_device_family.dart';
import 'package:fjelia_core/services/btwop_framing.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/btwop_archive.dart';

/// The strap's pulse windows are read once into the table, so its raw
/// history may leave the phone after a day without the blood pressure fit
/// losing them.
void main() {
  late AppDatabase db;
  late Directory root, folder, device;
  final key = sha256.convert(utf8.encode(btwopArchiveDevice.id)).toString();
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    root = await Directory.systemTemp.createTemp('ownoop-windows-');
    folder = Directory('${root.path}/history');
    device = Directory('${folder.path}/$key')..createSync(recursive: true);
  });
  tearDown(() async {
    await db.close();
    await root.delete(recursive: true);
  });

  /// A minute of optical raw data (two windows a slot) from [start].
  void addMinute(String name, DateTime start) {
    final frames = <List<int>>[];
    final first = start.millisecondsSinceEpoch ~/ 1000;
    for (var second = 0; second < 60; second++) {
      final record = Uint8List(2128);
      final d = ByteData.sublistView(record);
      record[0] = 47;
      record[1] = 20;
      d.setUint32(3, second, Endian.little);
      d.setUint32(7, first + second, Endian.little);
      record[18] = 25;
      record[19] = 1;
      for (var i = 0; i < 25; i++) {
        final value = (-1000 * math.cos(2 * math.pi * i / 25)).round();
        d.setInt32(39 + 4 * i, value, Endian.little);
        d.setInt32(239 + 4 * i, value, Endian.little);
      }
      frames.add(btwopFrame(record, family: DeviceFamily.btwop5));
      final hr = Uint8List(82);
      final h = ByteData.sublistView(hr);
      hr[0] = 47;
      hr[1] = 18;
      h.setUint32(7, first + second, Endian.little);
      hr[14] = 60;
      frames.add(btwopFrame(hr, family: DeviceFamily.btwop5));
    }
    File('${device.path}/$name.json.gz').writeAsBytesSync(
      gzip.encode(
        utf8.encode(
          jsonEncode({
            'family': 'whoop5',
            'frames': [for (final f in frames) base64Encode(f)],
          }),
        ),
      ),
    );
  }

  final t0 = DateTime.utc(2026, 12, 12, 10);
  final now = DateTime.utc(2026, 12, 13, 12);
  Future<List<DateTime>> starts() async => [
    for (final w in (await loadBtwopBpWindows(
      db,
      folder,
      key,
      now: now,
    ))['B']!)
      w.start.toUtc(),
  ];

  test('windows stay in the table once their raw file is gone, and only '
      'new files are read', () async {
    addMinute('a', t0);
    await importBtwopNights(db, folder, now: now);
    expect(await updateBtwopPulseWindows(db, folder, key, now: now), 4);
    expect(
      (await btwopPulseWindowsThrough(db))?.toUtc(),
      t0.add(const Duration(seconds: 59)),
    );
    // Nothing new: nothing read.
    expect(await updateBtwopPulseWindows(db, folder, key, now: now), 0);

    // The raw file leaves the phone; a new one comes two hours later.
    File('${device.path}/a.json.gz').deleteSync();
    await db.updateArchiveFiles('whoop', gone: ['$key/a.json.gz']);
    final later = t0.add(const Duration(hours: 2));
    addMinute('b', later);
    await importBtwopNights(db, folder, now: now);
    expect(await starts(), [
      t0,
      t0.add(const Duration(seconds: 30)),
      later,
      later.add(const Duration(seconds: 30)),
    ]);
    final [w, ...] = (await loadBtwopBpWindows(
      db,
      folder,
      key,
      now: now,
    ))['B']!;
    expect(w.shape!.heartRate, closeTo(60, 2));
  });

  test('windows older than the fit reads go', () async {
    addMinute('a', t0);
    await importBtwopNights(db, folder, now: now);
    await updateBtwopPulseWindows(db, folder, key, now: now);
    expect(
      await loadBtwopBpWindows(
        db,
        folder,
        key,
        now: t0.add(const Duration(days: btwopBpDays + 1)),
      ),
      {'A': isEmpty, 'B': isEmpty},
    );
  });

  test('raw history goes a day after its nights and windows are in, not '
      'before its windows were read', () async {
    addMinute('a', t0);
    // The night import's final mark beyond the file.
    await db.saveDerivationMark(
      'whoop',
      'nights',
      algoVersion: btwopNightsAlgoVersion,
      finalThrough: now,
    );
    await importBtwopNights(db, folder, now: now);
    final dayLater = t0.add(const Duration(hours: 25));
    // Windows not read yet: the file stays.
    expect(await pruneBtwopRaw(db, folder, now: dayLater), 0);
    await updateBtwopPulseWindows(db, folder, key, now: now);
    final through = await btwopPulseWindowsThrough(db);
    // Not a day old yet.
    expect(
      await pruneBtwopRaw(
        db,
        folder,
        now: t0.add(const Duration(hours: 23)),
        pulseWindowsThrough: through,
      ),
      0,
    );
    expect(
      await pruneBtwopRaw(
        db,
        folder,
        now: dayLater,
        pulseWindowsThrough: through,
      ),
      1,
    );
    expect(File('${device.path}/a.json.gz').existsSync(), isFalse);
    expect(await starts(), hasLength(2));
  });

  test('windows worked out by an earlier version go: their features are not '
      'comparable', () async {
    final old = t0.subtract(const Duration(days: 3));
    await db.savePulseWindows('whoop', old, [
      PulseWindowsCompanion.insert(
        source: 'whoop',
        slot: 'B',
        start: old,
        heartRate: 60,
        upSlope: 5,
        peakTime: .3,
        width50: .5,
        width75: .3,
        beats: 20,
        clarity: .9,
      ),
    ]);
    await db.saveDerivationMark(
      'whoop',
      btwopPulseWindowsMark,
      algoVersion: btwopPulseWindowsVersion - 1,
      inputThrough: old,
    );
    addMinute('a', t0);
    await importBtwopNights(db, folder, now: now);
    await updateBtwopPulseWindows(db, folder, key, now: now);
    expect(await starts(), [t0, t0.add(const Duration(seconds: 30))]);
  });

  test('two reads at the same moment read the files once', () async {
    addMinute('a', t0);
    await importBtwopNights(db, folder, now: now);
    final first = updateBtwopPulseWindows(db, folder, key, now: now);
    final second = updateBtwopPulseWindows(db, folder, key, now: now);
    // The second is the first's run, not a read of its own.
    expect(identical(first, second), isTrue);
    expect(await second, 4);
    expect(await updateBtwopPulseWindows(db, folder, key, now: now), 0);
  });
}
