import 'package:fjelia/widgets/hr_timeline_plot.dart';
import 'package:fjelia_core/models/chart_point.dart';
import 'package:flutter_test/flutter_test.dart';

/// The day's heart rate graph draws one mean per 3 pixels, the lowest and
/// highest as a band: a strap's 66,000 per-second values were a zigzag of
/// every beat and made the details stutter (16 and 17 Dec 2026).
void main() {
  final start = DateTime(2026, 12, 16);
  // A day of per-second values, a peak of 149 at noon, a low of 46 at 4.
  final day = [
    for (var s = 0; s < 86400; s++)
      ChartPoint(
        start.add(Duration(seconds: s)),
        s == 43200
            ? 149
            : s == 14400
            ? 46
            : 60.0 + s % 7,
      ),
  ];
  const width = 350.0;
  double xOf(ChartPoint p) => p.at.difference(start).inSeconds / 86400 * width;

  test('a day of seconds becomes one bucket per 3 pixels, by time', () {
    final buckets = bucketHr(day, xOf);
    expect(buckets.length, lessThanOrEqualTo(width / 3 + 1));
    for (var i = 1; i < buckets.length; i++) {
      expect(buckets[i].at.isAfter(buckets[i - 1].at), isTrue);
    }
  });

  test('the line is the mean, the band keeps peak and low', () {
    final buckets = bucketHr(day, xOf);
    expect(buckets.map((b) => b.high), contains(149), reason: 'peak kept');
    expect(buckets.map((b) => b.low), contains(46), reason: 'low kept');
    // 60..66 evenly: a mean of about 63, not the 149 of one second.
    final noon = buckets.firstWhere((b) => b.high == 149);
    expect(noon.mean, closeTo(63, 1));
  });

  test('few points stay as they are, by time', () {
    final few = [
      ChartPoint(start.add(const Duration(hours: 9)), 70),
      ChartPoint(start.add(const Duration(hours: 3)), 50),
    ];
    expect(bucketHr(few, xOf).map((b) => b.mean), [50, 70]);
  });
}
