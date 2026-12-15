import 'package:fjelia/api/garmin_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('details keep cadence in steps a minute and the air temperature', () {
    final samples = GarminClient.samplesFromDetails({
      'metricDescriptors': [
        {'key': 'directTimestamp', 'metricsIndex': 0},
        {'key': 'sumDistance', 'metricsIndex': 1},
        {'key': 'directHeartRate', 'metricsIndex': 2},
        {'key': 'directRunCadence', 'metricsIndex': 3},
        {'key': 'directDoubleCadence', 'metricsIndex': 4},
        {'key': 'directAirTemperature', 'metricsIndex': 5},
      ],
      'activityDetailMetrics': [
        {
          'metrics': [1765800000000, 0.0, 140.0, 86.0, 172.0, 7.5],
        },
        {
          'metrics': [1765800005000, 15.0, 142.0, 87.0, 174.0, -1.0],
        },
      ],
    });
    expect([for (final s in samples) s.cadence], [172, 174]);
    expect([for (final s in samples) s.temperature], [7.5, -1]);
  });

  test('a ride takes its crank cadence; no temperature, none kept', () {
    final samples = GarminClient.samplesFromDetails({
      'metricDescriptors': [
        {'key': 'directTimestamp', 'metricsIndex': 0},
        {'key': 'directBikeCadence', 'metricsIndex': 1},
      ],
      'activityDetailMetrics': [
        {
          'metrics': [1765800000000, 92.0],
        },
      ],
    });
    expect(samples.single.cadence, 92);
    expect(samples.single.temperature, isNull);
  });
}
