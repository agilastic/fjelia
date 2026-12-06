import 'dart:io';

import 'package:flutter/services.dart';

/// Prototype: the treadmill belt's speed measured by the iPhone's LiDAR
/// camera, on a native measuring screen (ios/Runner/BeltSpeedChannel.swift).
/// Not yet part of recording.
class BeltSpeedPrototype {
  const BeltSpeedPrototype([
    this.channel = const MethodChannel('fjelia/belt_speed'),
  ]);
  final MethodChannel channel;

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

  Future<void> open() => channel.invokeMethod<void>('open');
}
