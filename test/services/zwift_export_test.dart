import 'dart:io';

import 'package:fjelia/services/zwift_export.dart';
import 'package:fjelia_core/models/prepared_workout.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('zwo'));
  tearDown(() => dir.deleteSync(recursive: true));

  PreparedWorkout ride(String title, {String sport = 'indoor_cycling'}) =>
      PreparedWorkout(
        sessionId: 's',
        title: title,
        date: DateTime(2026, 12, 9),
        sport: sport,
        steps: [
          {
            'stepType': {'stepTypeKey': 'interval'},
            'endCondition': {'conditionTypeKey': 'time'},
            'endConditionValue': 3600,
            'zoneNumber': 2,
          },
        ],
        description: '',
      );

  test('a planned ride is written as a .zwo file named after it', () async {
    final file = await writeZwiftWorkoutFile(
      ride('Endurance: 60 min / Z2'),
      dir,
    );
    expect(file.path.split('/').last, 'Endurance 60 min  Z2.zwo');
    expect(
      await file.readAsString(),
      contains('<SteadyState Duration="3600" Power="0.66"/>'),
    );
  });

  test('a run is refused, and nothing is written', () async {
    await expectLater(
      writeZwiftWorkoutFile(ride('Easy', sport: 'running'), dir),
      throwsA(isA<ZwiftUnsupportedWorkout>()),
    );
    expect(dir.listSync(), isEmpty);
  });
}
