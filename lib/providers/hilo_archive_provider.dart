import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/hilo_archive_database.dart';
import '../services/hilo_archive_store.dart';

/// Separate app-private SQLite file; never part of production health queries or
/// automatic coaching/nearby sync. Full JSON export is its explicit backup.
final hiloArchiveProvider = ChangeNotifierProvider<HiloArchiveStore>((ref) {
  return HiloArchiveStore(
    HiloArchiveDatabase(driftDatabase(name: 'hilo_archive')),
  );
});
