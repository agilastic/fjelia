import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/services/ownoop_history_store.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/ownoop_archive.dart';
import 'ownoop_protocol_test.dart' show ownoopTestHistory;

/// The strap's nights are not worked out again from the whole archive after
/// every sync: final nights stay, only new files and the open nights are
/// read.
void main() {
  late AppDatabase db;
  late Directory root, folder, device;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    root = await Directory.systemTemp.createTemp('ownoop-incremental-');
    folder = Directory('${root.path}/history');
    final key = sha256.convert(utf8.encode(ownoopArchiveDevice.id)).toString();
    device = Directory('${folder.path}/$key')..createSync(recursive: true);
  });
  tearDown(() async {
    await db.close();
    await root.delete(recursive: true);
  });

  /// Night [n] (0 = 9 to 10 Dec) as its own archive file.
  final bed = DateTime.utc(2026, 12, 9, 22);
  DateTime bedOf(int n) => bed.add(Duration(days: n));
  void addNight(int n) =>
      File('${device.path}/night$n.json.gz').writeAsBytesSync(
        gzip.encode(
          utf8.encode(
            jsonEncode({
              'family': 'whoop5',
              'frames': [
                for (final f in ownoopStillFrames(
                  bedOf(n),
                  const Duration(hours: 7),
                  50 + n,
                ))
                  base64Encode(f),
              ],
            }),
          ),
        ),
      );

  /// A file no reader can decode: reading it would throw.
  void spoil(int n) =>
      File('${device.path}/night$n.json.gz').writeAsBytesSync([1, 2, 3]);
  DateTime after(int n) => bedOf(n).add(const Duration(hours: 20));
  Future<Set<DateTime>> strapDays() async => {
    for (final r in await (db.select(
      db.hrvNightSources,
    )..where((t) => t.source.equals('whoop'))).get())
      r.date,
  };

  test('without new files nothing is read or written', () async {
    addNight(0);
    expect(await importOwnoopNights(db, folder, now: after(0)), 1);
    spoil(0);
    // The file is not read again: no error, nothing saved.
    expect(await importOwnoopNights(db, folder, now: after(0)), 0);
    expect(await strapDays(), hasLength(1));
  });

  test(
    'a new night reads only the files from the last final night on',
    () async {
      addNight(0);
      addNight(1);
      expect(await importOwnoopNights(db, folder, now: after(1)), 2);
      // The first night is final and before the open range: its file is not
      // read for the third night.
      spoil(0);
      addNight(2);
      expect(
        await importOwnoopNights(db, folder, now: after(2)),
        greaterThan(0),
      );
      expect(await strapDays(), hasLength(3));
    },
  );

  test(
    'a day without a night is done once the record passes its end',
    () async {
      addNight(0);
      await importOwnoopNights(db, folder, now: after(0));
      // Two days awake (no sleep state), each its own file: no night.
      void addAwake(int n) =>
          File('${device.path}/awake$n.json.gz').writeAsBytesSync(
            gzip.encode(
              utf8.encode(
                jsonEncode({
                  'family': 'whoop5',
                  'frames': [
                    for (var m = 0; m < 120; m++)
                      base64Encode(
                        ownoopTestHistory(
                          ownoopArchiveFamily,
                          at: bedOf(n).add(Duration(hours: 6, minutes: m)),
                        ),
                      ),
                  ],
                }),
              ),
            ),
          );
      addAwake(1);
      await importOwnoopNights(db, folder, now: after(1));
      addAwake(2);
      await importOwnoopNights(db, folder, now: after(2));
      // Without a night since the first, the first night's file is still not
      // read: the days after it are done.
      spoil(0);
      addAwake(3);
      await importOwnoopNights(db, folder, now: after(3));
      expect(await strapDays(), hasLength(1));
    },
  );

  test('callers at the same time share one run', () async {
    addNight(0);
    final before = ownoopImportRuns;
    final both = await Future.wait([
      importOwnoopNights(db, folder, now: after(0)),
      importOwnoopNights(db, folder, now: after(0)),
    ]);
    // One run saved the night; the second caller got its result, it did not
    // read and save it again.
    expect(both, [1, 1]);
    expect(ownoopImportRuns - before, 1, reason: 'the archive read once');
    expect(await strapDays(), hasLength(1));
    // Once done, a new call runs again (nothing new: nothing saved).
    expect(await importOwnoopNights(db, folder, now: after(0)), 0);
  });

  test('history that arrives late opens its own nights again', () async {
    addNight(1);
    expect(await importOwnoopNights(db, folder, now: after(1)), 1);
    addNight(0);
    await importOwnoopNights(db, folder, now: after(1));
    expect(await strapDays(), hasLength(2));
  });

  test('forced, or with a file gone, everything is read once more', () async {
    addNight(0);
    addNight(1);
    await importOwnoopNights(db, folder, now: after(1));
    spoil(0);
    await expectLater(
      importOwnoopNights(db, folder, now: after(1), force: true),
      throwsA(anything),
    );
    // A file removed (e.g. data before a date deleted): read all again.
    File('${device.path}/night0.json.gz').deleteSync();
    await importOwnoopNights(db, folder, now: after(1));
    final mark = await db.derivationMark('whoop', 'nights');
    expect(mark?.algoVersion, ownoopNightsAlgoVersion);
    expect(mark?.finalThrough, isNotNull);
  });

  test(
    'the skin baseline of nights not read comes from what was saved',
    () async {
      for (var n = 0; n < 4; n++) {
        addNight(n);
      }
      await importOwnoopNights(db, folder, now: after(3));
      final whole = {
        for (final r in await db.select(db.hrvNightSources).get())
          r.date: r.skinTempC,
      };
      expect(whole.values, everyElement(isNotNull));
      // A fifth night, read alone: its shift is against the saved four.
      for (var n = 0; n < 3; n++) {
        spoil(n);
      }
      addNight(4);
      await importOwnoopNights(db, folder, now: after(4));
      final fifth = (await db.getHrvForDate(
        DateTime(2026, 12, 14),
      ))?.skinTempDelta;
      expect(fifth, isNotNull);
    },
  );

  test('raw history older than 30 days leaves the phone once its nights are '
      'in; the nights stay, also when everything is read again', () async {
    addNight(0);
    addNight(1);
    await importOwnoopNights(db, folder, now: after(1));
    final saved = await strapDays();
    expect(saved, hasLength(2));

    // Not yet 30 days: nothing goes.
    expect(await pruneOwnoopRaw(db, folder, now: after(1)), 0);

    // 30 days on, a new night: the old files go, out of the index too.
    addNight(31);
    await importOwnoopNights(db, folder, now: after(31));
    expect(await pruneOwnoopRaw(db, folder, now: after(31)), 2);
    expect(File('${device.path}/night0.json.gz').existsSync(), isFalse);
    expect(File('${device.path}/night31.json.gz').existsSync(), isTrue);
    expect(await db.archiveFilesOf('whoop'), hasLength(1));

    // The next import does not take them for lost files, and even a full
    // read keeps the nights worked out from them.
    await importOwnoopNights(db, folder, now: after(31));
    await importOwnoopNights(db, folder, now: after(31), force: true);
    expect(await strapDays(), containsAll(saved));
    expect(await strapDays(), hasLength(3));
  });

  test('raw history is not removed before its nights are worked out', () async {
    addNight(0);
    // Never imported: no final mark, nothing goes however old.
    expect(await pruneOwnoopRaw(db, folder, now: after(60)), 0);
    expect(File('${device.path}/night0.json.gz').existsSync(), isTrue);
  });

  test("the strap's steps are kept per day, its own and under the priority, "
      "but not those of the day its record began in", () async {
    final start = DateTime(2026, 12, 10, 20);
    File('${device.path}/steps.json.gz').writeAsBytesSync(
      gzip.encode(
        utf8.encode(
          jsonEncode({
            'family': 'whoop5',
            'frames': [
              // A record a minute with ten steps each, until 2:00 on the 12th.
              for (var m = 0; m <= 30 * 60; m++)
                base64Encode(
                  ownoopTestHistory(
                    ownoopArchiveFamily,
                    at: start.add(Duration(minutes: m)).toUtc(),
                    steps: 500 + 10 * m,
                  ),
                ),
            ],
          }),
        ),
      ),
    );
    await importOwnoopNights(db, folder, now: DateTime(2026, 12, 12, 2, 1));
    final own = {
      for (final r in await db.select(db.deviceDayValues).get())
        r.date: (r.source, r.metric, r.value),
    };
    expect(own, {
      DateTime(2026, 12, 11): ('whoop', 'steps', 14400.0),
      DateTime(2026, 12, 12): ('whoop', 'steps', 1210.0),
    });
    expect((await db.getWellnessForDate(DateTime(2026, 12, 11)))?.steps, 14400);
  });

  test("the strap's blood oxygen of a night: the geometric mean of its spot "
      'measurements and the lowest, as its own night', () async {
    final bed = DateTime.utc(2026, 12, 10, 22);
    // Seven hours asleep; a spot measurement of five seconds every 20 min.
    const spots = [
      96,
      97,
      95,
      94,
      96,
      97,
      93,
      95,
      96,
      97,
      95,
      96,
      94,
      92,
      96,
      97,
      95,
      96,
      95,
      96,
      97,
    ];
    File('${device.path}/spo2.json.gz').writeAsBytesSync(
      gzip.encode(
        utf8.encode(
          jsonEncode({
            'family': 'whoop5',
            'frames': [
              for (var s = 0; s < 7 * 3600; s++)
                base64Encode(
                  ownoopTestHistory(
                    ownoopArchiveFamily,
                    at: bed.add(Duration(seconds: s)),
                    heartRate: 52,
                    sleepState: 2,
                    spo2: s % 1200 < 5 && s ~/ 1200 < spots.length
                        ? spots[s ~/ 1200]
                        : s % 1200 == 5
                        ? 160
                        : 0,
                  ),
                ),
            ],
          }),
        ),
      ),
    );
    await importOwnoopNights(
      db,
      folder,
      now: bed.add(const Duration(hours: 9)),
    );
    final [night] = await (db.select(
      db.hrvNightSources,
    )..where((t) => t.source.equals('whoop'))).get();
    var log = 0.0;
    for (final v in spots) {
      log += math.log(v);
    }
    expect(night.spo2, closeTo(math.exp(log / spots.length), 1e-9));
    expect(night.spo2Min, 92);
    expect((await db.getHrvForDate(night.date))?.spo2, closeTo(95.4, .1));
  });

  test("the strap's own stress of a day: its calm blocks against its own "
      'nights, shown under the priority', () async {
    final day = DateTime(2026, 12, 11);
    // Three earlier nights: resting 45 bpm.
    for (var n = 1; n <= 3; n++) {
      await db.saveDeviceNight(DateTime(2026, 12, 10 - n), 'whoop', {
        'resting_heart_rate': 45,
        'hrv_last_night': 40,
      });
    }
    // Their raw history has left the phone: the nights stay as saved.
    await db.saveDerivationMark(
      'whoop',
      'raw_pruned',
      algoVersion: 1,
      finalThrough: DateTime(2026, 12, 9, 12),
    );
    // Garmin's stress of the day, ranked after the strap.
    await db.upsertHrv(
      HrvRecordsCompanion(
        date: Value(day),
        stressLevel: const Value(21),
        source: const Value('garmin_api'),
      ),
    );
    // Half an hour awake and still at 60 bpm.
    final start = DateTime(2026, 12, 11, 10).toUtc();
    File('${device.path}/day.json.gz').writeAsBytesSync(
      gzip.encode(
        utf8.encode(
          jsonEncode({
            'family': 'whoop5',
            'frames': [
              for (var s = 0; s < 30 * 60; s++)
                base64Encode(
                  ownoopTestHistory(
                    ownoopArchiveFamily,
                    at: start.add(Duration(seconds: s)),
                    heartRate: 60,
                  ),
                ),
            ],
          }),
        ),
      ),
    );
    await importOwnoopNights(db, folder, now: DateTime(2026, 12, 11, 12));
    final own = await (db.select(
      db.hrvNightSources,
    )..where((t) => t.source.equals('whoop') & t.date.equals(day))).getSingle();
    expect(own.stressLevel, closeTo(100 * (15 / 45) / 1.2, .01));
    expect((await db.getHrvForDate(day))?.stressLevel, closeTo(27.8, .1));
  });
}
