import 'package:flutter/widgets.dart';
import 'package:location/location.dart';

class CurrentLocationData {
  const CurrentLocationData({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
  });

  final double latitude;
  final double longitude;
  final DateTime timestamp;
}

class LocationService {
  LocationService({
    Location? location,
    bool Function()? foreground,
    DateTime Function()? now,
  }) : _location = location ?? Location(),
       _foreground = foreground ?? _appInForeground,
       _now = now ?? DateTime.now;

  final Location _location;
  final bool Function() _foreground;
  final DateTime Function() _now;
  CurrentLocationData? _last;

  /// How long a position is reused instead of asking for a new one.
  static const reuse = Duration(minutes: 10);

  static bool _appInForeground() {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null ||
        state == AppLifecycleState.resumed ||
        state == AppLifecycleState.inactive;
  }

  /// Current position, or null without permission or a fix within 8 s. A
  /// position under [reuse] old is given again. In the background (a sync,
  /// a Bluetooth wake-up) only the last position: iOS gives no fix there and
  /// would keep location running for the request.
  Future<CurrentLocationData?> getCurrentLocation() async {
    final last = _last;
    if (!_foreground()) return last;
    if (last != null && _now().difference(last.timestamp) < reuse) return last;
    try {
      final permission = await _location.requestPermission();
      if (permission != PermissionStatus.granted &&
          permission != PermissionStatus.grantedLimited) {
        return null;
      }
      final data = await _location.getLocation().timeout(
        const Duration(seconds: 8),
      );
      return _last = CurrentLocationData(
        latitude: data.latitude,
        longitude: data.longitude,
        timestamp: _now(),
      );
    } catch (_) {
      // The plugin occasionally fails right after the permission prompt.
      await Future.delayed(const Duration(seconds: 2));
      return null;
    }
  }
}
