import 'package:drift/drift.dart' show Value;
import 'package:fjelia_core/services/hilo/hilo_context.dart';
import 'package:fjelia_core/utils/log.dart';

import '../db/database.dart';
import 'hilo_archive_store.dart';

/// The source name of nights the Hilo bracelet saw.
const hiloSleepSource = 'hilo_ble';

/// Whether [night] is over at [now]: the bracelet saw you awake after it,
/// or it ended over an hour ago (the bracelet taken off on waking). A night
/// still ending at the last window may go on.
bool hiloNightOver(
  HiloSleepNight night,
  List<HiloActivityWindow> windows,
  DateTime now,
) =>
    now.difference(night.end) >= const Duration(hours: 1) ||
    windows.any(
      (w) => w.end.isAfter(night.end) && !w.end.isAfter(now) && !w.mostlyAsleep,
    );

/// Fills the nights no other source has with the Hilo bracelet's own sleep
/// detection, from the context data in the research archive: when it fell
/// asleep and woke, the time asleep and awake. The bracelet records no
/// stages, so the time asleep is stored as light sleep, as Apple Health
/// nights without stages are. A watch's night is never replaced: it has
/// stages. Returns how many nights were written.
Future<int> importHiloSleep(
  HiloArchiveStore store,
  AppDatabase db, {
  DateTime? now,
}) async {
  final records = [
    for (final frames in await store.contextFrames())
      ...parseHiloContext(frames),
  ];
  final windows = hiloActivityWindows(records);
  final nights = hiloSleepNights(windows);
  final clock = now ?? DateTime.now();
  var written = 0;
  for (final n in nights) {
    if (!hiloNightOver(n, windows, clock)) continue;
    final woke = n.end.toLocal();
    final day = DateTime(woke.year, woke.month, woke.day);
    final stored = await db.getSleepForDate(day);
    if (stored != null &&
        stored.source != hiloSleepSource &&
        stored.totalSleepSeconds > 0) {
      continue;
    }
    await db.upsertSleep(
      SleepRecordsCompanion(
        date: Value(day),
        totalSleepSeconds: Value(n.asleepSeconds),
        deepSleepSeconds: const Value(0),
        remSleepSeconds: const Value(0),
        lightSleepSeconds: Value(n.asleepSeconds),
        awakeSleepSeconds: Value(n.awakeSeconds),
        sleepStart: Value(n.start),
        sleepEnd: Value(n.end),
        source: const Value(hiloSleepSource),
      ),
    );
    written++;
  }
  if (written > 0) log('[HiloSleep] $written nights from the bracelet');
  return written;
}
