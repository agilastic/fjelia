import 'package:fjelia/services/location_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:location/location.dart';

/// Counts the fixes asked for.
class _FakeLocation implements Location {
  int fixes = 0;

  @override
  Future<PermissionStatus> requestPermission() async =>
      PermissionStatus.granted;

  @override
  Future<LocationData> getLocation() async {
    fixes++;
    return LocationData.fromMap({'latitude': 52.52, 'longitude': 13.40});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('in the background no fix is asked for, only the last position '
      'is given; a recent position is reused', () async {
    final location = _FakeLocation();
    var foreground = false;
    var now = DateTime(2026, 12, 9, 8);
    final service = LocationService(
      location: location,
      foreground: () => foreground,
      now: () => now,
    );

    // A sync in the background before any position: nothing, no request.
    expect(await service.getCurrentLocation(), isNull);
    expect(location.fixes, 0);

    foreground = true;
    expect((await service.getCurrentLocation())!.latitude, 52.52);
    expect(location.fixes, 1);

    // Within 10 min, and in the background, the same position again.
    now = now.add(const Duration(minutes: 9));
    expect(await service.getCurrentLocation(), isNotNull);
    foreground = false;
    now = now.add(const Duration(hours: 2));
    expect((await service.getCurrentLocation())!.longitude, 13.40);
    expect(location.fixes, 1);

    // Back in the foreground and older: a new fix.
    foreground = true;
    await service.getCurrentLocation();
    expect(location.fixes, 2);
  });
}
