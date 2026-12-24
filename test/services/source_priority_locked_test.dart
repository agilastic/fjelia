import 'dart:convert';

import 'package:fjelia/services/source_priority_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The keychain as iOS has it: unreadable while the phone is locked.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  String? saved;
  var locked = false;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    saved = null;
    locked = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (locked) {
            throw PlatformException(code: 'Unexpected security result code');
          }
          return call.method == 'read' ? saved : null;
        });
  });
  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null),
  );

  test('locked, the order last read stands in', () async {
    saved = jsonEncode({
      'body': ['whoop', 'garmin_api'],
    });
    expect(await priorityForGroup(SourceGroup.body), ['whoop', 'garmin_api']);
    await pumpEventQueue();
    locked = true;
    expect(await priorityForGroup(SourceGroup.body), ['whoop', 'garmin_api']);
  });

  test('locked before it was ever read: the defaults, no error', () async {
    locked = true;
    expect(
      await priorityForGroup(SourceGroup.body),
      defaultSourcePriorities['body'],
    );
  });

  test('reset to the defaults, the copy goes too', () async {
    saved = jsonEncode({
      'body': ['whoop', 'garmin_api'],
    });
    await priorityForGroup(SourceGroup.body);
    await pumpEventQueue();
    saved = null;
    await priorityForGroup(SourceGroup.body);
    await pumpEventQueue();
    locked = true;
    expect(
      await priorityForGroup(SourceGroup.body),
      defaultSourcePriorities['body'],
    );
  });
}
