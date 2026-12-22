import 'dart:io';

import 'package:flutter/services.dart';

/// One reading of the treadmill belt's speed from the iPhone's LiDAR
/// camera.
class BeltSpeedReading {
  const BeltSpeedReading({
    required this.speed,
    required this.state,
    this.held = false,
    this.confidence = 0,
    this.details = const {},
  });

  /// Metres a second along the belt; null when the belt is not measured.
  final double? speed;

  /// The camera's state: calibrating, tracking, lap, held, trackingLost, …
  final String state;

  /// The last measured speed, kept between two passes of the belt's label.
  final bool held;
  final double confidence;

  /// What the camera sees (frames a second, distance to the belt, whether
  /// the measured patch fits in the picture, the light, errors), for the
  /// log.
  final Map<String, Object?> details;

  /// Whether the camera sees the belt well enough to give a speed.
  bool get measuring => speed != null;

  static BeltSpeedReading? fromMap(Object? event) {
    if (event is! Map) return null;
    final speed = event['speed'];
    return BeltSpeedReading(
      speed: speed is num ? speed.toDouble() : null,
      state: event['state'] as String? ?? 'initializing',
      held: event['held'] == true,
      confidence: (event['confidence'] as num?)?.toDouble() ?? 0,
      details: {
        for (final key in const [
          'fps',
          'belt',
          'patch',
          'prominence',
          'covered',
          'light',
          'error',
          'distance',
        ])
          key: event[key],
      },
    );
  }
}

/// The treadmill belt's speed measured by the iPhone's LiDAR camera
/// (ios/Runner/BeltSpeedChannel.swift): set up on a measuring screen, then
/// measured without a screen while a treadmill run records.
class BeltSpeedCamera {
  const BeltSpeedCamera({
    this.channel = const MethodChannel('fjelia/belt_speed'),
    this.events = const EventChannel('fjelia/belt_speed/readings'),
  });
  final MethodChannel channel;
  final EventChannel events;

  /// Whether this phone has a LiDAR camera.
  Future<bool> available() async {
    if (!Platform.isIOS) return false;
    try {
      return await channel.invokeMethod<bool>('available') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// The measuring screen: where the belt is measured is placed there.
  Future<void> setup() => channel.invokeMethod<void>('setup');

  /// Starts measuring for a recording; readings arrive on [readings].
  Future<void> start() => channel.invokeMethod<void>('start');

  Future<void> stop() => channel.invokeMethod<void>('stop');

  Stream<BeltSpeedReading> get readings => events
      .receiveBroadcastStream()
      .map(BeltSpeedReading.fromMap)
      .where((r) => r != null)
      .cast<BeltSpeedReading>();
}
