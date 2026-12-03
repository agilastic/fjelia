import 'package:fjelia/l10n/l10n_ext.dart';
import 'package:fjelia/services/hilo_research_series.dart';
import 'package:fjelia/services/notifications/local_notification_gateway.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_notification_gateway.dart';

void main() {
  late FakeNotificationGateway gateway;
  var at = DateTime(2026, 12, 3, 17);
  HiloResearchSeries series() => HiloResearchSeries(gateway, now: () => at);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    at = DateTime(2026, 12, 3, 17);
    gateway = FakeNotificationGateway();
  });

  test('a day of hourly reminders leaves out the night', () async {
    expect(await series().start(night: false), isTrue);
    final hours = gateway.pending.values.map((n) => n.at.hour).toList()..sort();
    // 18:00 to 21:00 today, 7:00 to 17:00 tomorrow.
    expect(hours, [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21]);
    final n = gateway.pending.values.first;
    expect(n.feature, NotificationFeature.hiloResearch);
    expect(n.title, tr.hiloResearchReminderTitle);
    expect(HiloResearchPayload.decode(n.payload), isNotNull);
    expect(await series().until(), DateTime(2026, 12, 4, 17));
  });

  test('with the night there is a reminder every hour', () async {
    await series().start(night: true);
    expect(gateway.pending, hasLength(HiloResearchSeries.hours));
  });

  test('stopping cancels every reminder and ends the series', () async {
    await series().start(night: true);
    await series().stop();
    expect(gateway.pending, isEmpty);
    expect(await series().until(), isNull);
  });

  test('a series ends by itself after its day', () async {
    await series().start(night: false);
    at = at.add(const Duration(hours: 24, minutes: 1));
    expect(await series().until(), isNull);
  });

  test('without notifications nothing is scheduled', () async {
    gateway.state = NotificationPermission.denied;
    expect(await series().start(night: false), isFalse);
    expect(gateway.scheduled, isEmpty);
    expect(await series().until(), isNull);
  });

  test('a payload from another feature is not a research reminder', () {
    expect(HiloResearchPayload.decode('{"v":1,"feature":"hr_zones"}'), isNull);
    expect(HiloResearchPayload.decode('not json'), isNull);
  });
}
