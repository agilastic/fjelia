import 'dart:io';

import 'package:fjelia_core/models/prepared_workout.dart';
import 'package:fjelia_core/services/zwift_workout.dart';

export 'package:fjelia_core/services/zwift_workout.dart'
    show ZwiftUnsupportedWorkout, zwiftSports;

/// The `.zwo` file of a planned ride in [dir], named after the workout, for
/// Zwift, Incyclist or MyWhoosh ([buildZwiftWorkout]). Throws
/// [ZwiftUnsupportedWorkout] for a workout such a file cannot hold.
Future<File> writeZwiftWorkoutFile(
  PreparedWorkout workout,
  Directory dir, {
  int? ftp,
}) async {
  final content = buildZwiftWorkout(workout, ftp: ftp);
  final name = workout.title
      .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]'), '')
      .trim();
  final file = File('${dir.path}/${name.isEmpty ? 'Workout' : name}.zwo');
  await file.writeAsString(content, flush: true);
  return file;
}
