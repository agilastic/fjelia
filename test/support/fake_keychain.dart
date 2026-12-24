import 'package:fjelia/services/background_keychain.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

/// The iOS keychain behind flutter_secure_storage 11: entries saved for the
/// unlocked phone cannot be read while it is [locked], and one an older
/// plugin wrote ([Entry.legacy]) is found only at its own level, but still
/// blocks a new one of the same name.
class FakeKeychain {
  static const _channel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final entries = <String, Entry>{};
  bool locked = false;

  /// Lets the next writes to this key fail.
  String? failWrite;

  late FlutterSecureStoragePlatform _before;

  void install() {
    BackgroundKeychain.restart();
    // setMockInitialValues stands in for the whole plugin and would leave
    // this unasked.
    _before = FlutterSecureStoragePlatform.instance;
    FlutterSecureStoragePlatform.instance = MethodChannelFlutterSecureStorage();
    // Tests run as Android, whose options have no access level.
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, _call);
  }

  void remove() {
    FlutterSecureStoragePlatform.instance = _before;
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  }

  Future<Object?> _call(MethodCall call) async {
    final args = call.arguments as Map;
    final key = args['key'] as String;
    final level = (args['options'] as Map)['accessibility'] as String;
    final entry = entries[key];
    final hidden = entry != null && entry.legacy && entry.level != level;
    switch (call.method) {
      case 'read':
        if (entry == null || hidden) return null;
        if (locked && entry.level == 'unlocked') {
          throw PlatformException(code: '-25308');
        }
        return entry.value;
      case 'write':
        if (hidden || failWrite == key) {
          throw PlatformException(code: '-25299');
        }
        entries[key] = Entry(args['value'] as String, level);
      case 'delete':
        entries.remove(key);
    }
    return null;
  }
}

class Entry {
  const Entry(this.value, this.level, {this.legacy = false});
  final String value, level;
  final bool legacy;
}
