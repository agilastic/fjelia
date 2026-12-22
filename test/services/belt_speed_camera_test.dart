import 'package:fjelia/providers/belt_speed_provider.dart';
import 'package:fjelia/screens/settings/belt_speed_prototype_tile.dart';
import 'package:fjelia/services/belt_speed_camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('fjelia/belt_speed_test');
  final calls = <String>[];
  setUp(() {
    calls.clear();
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call.method);
      return null;
    });
  });
  tearDown(
    () =>
        binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null),
  );

  Future<void> pump(WidgetTester tester, {required bool available}) =>
      tester.pumpWidget(
        ProviderScope(
          overrides: [
            beltSpeedCameraProvider.overrideWithValue(
              const BeltSpeedCamera(channel: channel),
            ),
            beltSpeedAvailableProvider.overrideWith((ref) async => available),
          ],
          child: const MaterialApp(
            home: Scaffold(body: BeltSpeedPrototypeTile()),
          ),
        ),
      );

  testWidgets('the LiDAR treadmill prototype opens its measuring screen', (
    tester,
  ) async {
    await pump(tester, available: true);
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('belt-speed-prototype')));
    await tester.pump();
    expect(calls, ['setup']);
  });

  testWidgets('a phone without LiDAR does not offer it', (tester) async {
    await pump(tester, available: false);
    await tester.pump();
    expect(find.byKey(const ValueKey('belt-speed-prototype')), findsNothing);
  });

  test('off iOS, or without the native side, it is not available', () async {
    expect(await const BeltSpeedCamera(channel: channel).available(), isFalse);
  });
}
