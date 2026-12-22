import 'package:fjelia_views/activity_import.dart' as shared;

import '../db/database.dart';
import 'dfa_alpha1_service.dart';
import 'hr_zone_history.dart';

export 'package:fjelia_views/activity_import.dart'
    hide ActivityFileImportService;

/// The shared import ([shared.ActivityFileImportService]) with the phone's
/// own work on a file's beat-to-beat intervals: its DFA alpha1.
class ActivityFileImportService extends shared.ActivityFileImportService {
  ActivityFileImportService(this._db) : super(_db);
  final AppDatabase _db;

  @override
  Future<bool> import(
    shared.ActivityFilePreview preview, {
    required ZonesAt zonesAt,
    Future<void> Function(shared.ActivityFile file)? onBeats,
  }) => super.import(
    preview,
    zonesAt: zonesAt,
    onBeats:
        onBeats ??
        (file) => DfaAlpha1Service(_db).save(
          file.activityId,
          start: file.start,
          rrIntervals: file.rrIntervals,
          samples: file.samples,
        ),
  );
}
