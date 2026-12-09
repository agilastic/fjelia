import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/widgets/garmin_push_status.dart';
import 'package:fjelia_service/fjelia_service.dart' show GarminPushState;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<String?> line(WidgetTester tester, GarminPushState state) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: GarminPushStatusLine(state: ValueNotifier(state))),
      ),
    );
    final text = find.descendant(
      of: find.byType(GarminPushStatusLine),
      matching: find.byType(Text),
    );
    return text.evaluate().isEmpty ? null : tester.widget<Text>(text).data;
  }

  testWidgets('the Garmin notification line says what push.fjelia.com '
      'confirmed or what it waits for', (tester) async {
    expect(
      await line(tester, (
        reason: 'active',
        code: null,
        lastEventAt: DateTime(2026, 11, 28, 17, 48),
      )),
      allOf(
        startsWith('Activity notifications active'),
        contains('last activity received Nov 28'),
        contains('5:48'),
      ),
    );
    expect(
      await line(tester, (reason: 'refused', code: 403, lastEventAt: null)),
      'Activity notifications: the server refused (403), trying again',
    );
    expect(
      await line(tester, (
        reason: 'waitingForGarminToken',
        code: null,
        lastEventAt: null,
      )),
      contains('waiting for the next Garmin sync'),
    );
    expect(
      await line(tester, (reason: 'noPro', code: null, lastEventAt: null)),
      'Activity notifications need FjeliaPro',
    );
    // Garmin shows as connected, so these faults are named too.
    expect(
      await line(tester, (
        reason: 'noGarminLogin',
        code: null,
        lastEventAt: null,
      )),
      contains('Garmin login missing'),
    );
    expect(
      await line(tester, (
        reason: 'unsupported',
        code: null,
        lastEventAt: null,
      )),
      'Activity notifications: not available in this build',
    );
    expect(
      await line(tester, (reason: 'other', code: null, lastEventAt: null)),
      isNull,
    );
  });
}
