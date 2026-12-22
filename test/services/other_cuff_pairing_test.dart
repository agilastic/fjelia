import 'package:fjelia/services/offline_bp_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Any cuff's reading pairs with the pod recording taken with it, by time.
void main() {
  final t = DateTime.utc(2026, 12, 12, 20);
  ({String id, String session, DateTime start}) rec(
    String id,
    int minutes, {
    String? session,
  }) => (
    id: id,
    session: session ?? 's-$id',
    start: t.add(Duration(minutes: minutes)),
  );
  OtherCuffReading cuff(int minutes, int sys) => (
    at: t.add(Duration(minutes: minutes)),
    systolic: sys,
    diastolic: 80,
    heartRate: null,
  );

  test('a reading pairs with the nearest recording within three minutes', () {
    final pairs = pairOtherCuffs(
      [rec('a', 0), rec('b', 2), rec('c', 30)],
      const {},
      [cuff(1, 125), cuff(31, 130), cuff(60, 140)],
    );
    expect(pairs.keys, unorderedEquals(['a', 'c']));
    expect(pairs['a']!.systolic, 125);
    expect(pairs['c']!.systolic, 130);
  });

  test('a recording with its own Hilo cuff, or taken, is not paired again', () {
    final pairs = pairOtherCuffs(
      [rec('hilo', 0), rec('pod', 1)],
      const {'s-hilo'},
      [cuff(0, 125), cuff(1, 126)],
    );
    // The first reading takes the pod recording; the second finds none left.
    expect(pairs.keys, ['pod']);
    expect(pairs['pod']!.systolic, 125);
  });
}
