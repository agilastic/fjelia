import 'package:fjelia/models/strength_workout.dart';
import 'package:fjelia/services/notifications/local_notification_gateway.dart';
import 'package:fjelia/services/strength/strength_records.dart';
import 'package:fjelia/services/strength/strength_rest_alert.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_notification_gateway.dart';

const _barbell = StrengthConvention(loadKind: StrengthLoadKind.external);

StrengthSetResult _set(
  String id,
  double kg,
  int reps, {
  StrengthSetStatus status = StrengthSetStatus.completed,
  StrengthSetKind kind = StrengthSetKind.working,
}) => StrengthSetResult(
  id: id,
  kind: kind,
  status: status,
  reps: reps,
  load: StrengthLoad(kg),
);

void main() {
  test('a record beats every earlier set: heaviest, estimated 1RM or set '
      'volume, each on its own', () {
    final earlier = [_set('a', 100, 5), _set('b', 80, 10)];
    final bests = strengthBests(earlier, _barbell);
    expect(bests.heaviestKg, 100);
    expect(bests.volumeKg, 800);
    // Best estimated 1RM so far: 100 × 5, about 115 kg.
    expect(bests.oneRmKg, closeTo(114.6, .1));
    // Heavier but only 3 reps: heaviest, its 1RM (about 113) is lower.
    expect(strengthRecordsOf(_set('x', 105, 3), _barbell, bests), {
      StrengthRecordKind.heaviest,
    });
    // 110 × 3: heaviest and 1RM (about 119), not volume.
    expect(strengthRecordsOf(_set('h', 110, 3), _barbell, bests), {
      StrengthRecordKind.heaviest,
      StrengthRecordKind.oneRm,
    });
    // Lighter, more reps: volume only.
    expect(strengthRecordsOf(_set('y', 85, 10), _barbell, bests), {
      StrengthRecordKind.volume,
    });
    // Equal is no record.
    expect(strengthRecordsOf(_set('z', 100, 5), _barbell, bests), isEmpty);
  });

  test('only completed working or back-off sets with more-is-harder load '
      'count, and a first session celebrates nothing', () {
    final bests = strengthBests([_set('a', 100, 5)], _barbell);
    for (final s in [
      _set('w', 140, 5, kind: StrengthSetKind.warmup),
      _set('f', 140, 5, status: StrengthSetStatus.failed),
      _set('p', 140, 5, status: StrengthSetStatus.partial),
    ]) {
      expect(strengthRecordsOf(s, _barbell, bests), isEmpty, reason: s.id);
    }
    const assisted = StrengthConvention(loadKind: StrengthLoadKind.assisted);
    expect(
      strengthRecordsOf(
        _set('as', 140, 5),
        assisted,
        strengthBests([_set('a', 100, 5)], assisted),
      ),
      isEmpty,
    );
    expect(
      strengthSessionRecords(const [], [_set('n', 200, 5)], _barbell),
      isEmpty,
    );
  });

  test('today\'s sets beat earlier sessions and each other in order', () {
    final records = strengthSessionRecords(
      [_set('a', 100, 5)],
      [_set('t1', 102.5, 5), _set('t2', 102.5, 5), _set('t3', 105, 5)],
      _barbell,
    );
    expect(records.keys, ['t1', 't3']);
  });

  test(
    'the rest alert is scheduled only with permission, and cancelled',
    () async {
      final gateway = FakeNotificationGateway();
      final alert = StrengthRestAlert(gateway);
      final at = DateTime.utc(2026, 12, 8, 18, 1, 30);
      await alert.schedule(at, 'Bench press');
      final n = gateway.scheduled.single;
      expect(n.id, strengthRestAlertId);
      expect(n.at, at);
      expect(n.feature, NotificationFeature.strengthRest);
      expect(n.title, 'Rest is over');
      expect(n.body, 'Next: Bench press');
      await alert.cancel();
      expect(gateway.cancelled, [strengthRestAlertId]);

      gateway.state = NotificationPermission.denied;
      await alert.schedule(at, 'Bench press');
      expect(gateway.scheduled, hasLength(1));
    },
  );
}
