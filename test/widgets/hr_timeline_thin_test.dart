import 'package:fjelia/widgets/hr_timeline_plot.dart';
import 'package:fjelia_core/models/chart_point.dart';
import 'package:flutter_test/flutter_test.dart';

/// The day's heart rate graph draws at most the lowest and highest value of
/// each pixel column: a strap's 66,000 per-second values made every scroll
/// frame take over 100 ms on the phone's GPU (16 Dec 2026).
void main() {
  final start = DateTime(2026, 12, 16);
  // A day of per-second values, a peak of 149 at noon, a low of 46 at 4.
  final day = [
    for (var s = 0; s < 86400; s++)
      ChartPoint(
        start.add(Duration(seconds: s)),
        s == 43200 ? 149 : s == 14400 ? 46 : 60.0 + s % 7,
      ),
  ];
  const width = 350.0;
  double xOf(ChartPoint p) =>
      p.at.difference(start).inSeconds / 86400 * width;

  test('a day of seconds becomes at most two points a column', () {
    final thin = thinToColumns(day, xOf);
    expect(thin.length, lessThanOrEqualTo(2 * (width + 1)));
    expect(thin.map((p) => p.value), contains(149), reason: 'peak kept');
    expect(thin.map((p) => p.value), contains(46), reason: 'low kept');
    for (var i = 1; i < thin.length; i++) {
      expect(thin[i].at.isAfter(thin[i - 1].at), isTrue, reason: 'by time');
    }
  });

  test('few points stay as they are, by time', () {
    final few = [
      ChartPoint(start.add(const Duration(hours: 9)), 70),
      ChartPoint(start.add(const Duration(hours: 3)), 50),
    ];
    expect(thinToColumns(few, xOf).map((p) => p.value), [50, 70]);
  });
}
