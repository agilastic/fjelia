import 'package:fjelia/services/offline_bp_calibration_store.dart';
import 'package:fjelia/services/offline_bp_reminder.dart';
import 'package:fjelia/services/notifications/local_notification_gateway.dart';
import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_notification_gateway.dart';
import '../support/offline_bp_fixture.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('calibrations are kept on the phone, oldest first, and a broken '
      'entry is never one', () async {
    const store = OfflineBpCalibrationStore();
    expect(await store.load(), isEmpty);
    final c = offlineBpFixtureCalibration();
    await store.add(c);
    await store.add(c); // the same time once
    final kept = await store.load();
    expect(kept, hasLength(1));
    expect(kept.single.at, c.at);
    final r = offlineBpRecording('x', c.at, 70);
    expect(
      kept.single.model.estimate(r)!.systolic,
      c.model.estimate(r)!.systolic,
    );

    SharedPreferences.setMockInitialValues({
      'offline_bp_calibrations_v1': '[{"v":9}]',
    });
    expect(await store.load(), isEmpty);
  });

  test('the 24 h measurement marks the next calibration', () async {
    const store = OfflineBpCalibrationStore();
    expect(await store.calibrateAfterSeries(), isFalse);
    await store.setCalibrateAfterSeries(true);
    expect(await store.calibrateAfterSeries(), isTrue);
    await store.setCalibrateAfterSeries(false);
    expect(await store.calibrateAfterSeries(), isFalse);
  });

  test('a calibration is made without asking after a 24 h measurement, at '
      'expiry or after a drift; the first one otherwise waits', () {
    final c = offlineBpFixtureCalibration();
    final candidate = offlineBpFixtureCalibration();
    OfflineBpCalibrationStatus status(
      OfflineBpCalibration? current,
      DateTime now, {
      bool drift = false,
    }) => OfflineBpCalibrationStatus.of(
      calibrations: [?current],
      cuff: [
        ...offlineBpFixtureRounds,
        if (drift)
          ...offlineBpRound(c.at.add(const Duration(days: 2)), 60, offset: 15),
      ],
      now: now,
    );
    final soon = c.at.add(const Duration(days: 3));
    final late = c.at.add(const Duration(days: 15));
    bool auto(
      OfflineBpCalibrationStatus s,
      DateTime now, {
      bool series = false,
    }) => offlineBpAutoCalibrate(s, candidate, afterSeries: series, now: now);

    // The first calibration needs no one to ask for it.
    expect(auto(status(null, soon), soon), isTrue);
    expect(auto(status(null, soon), soon, series: true), isTrue);
    expect(auto(status(c, soon), soon), isFalse);
    expect(auto(status(c, late), late), isTrue);
    expect(auto(status(c, soon, drift: true), soon), isTrue);
    expect(
      offlineBpAutoCalibrate(
        status(c, late),
        null,
        afterSeries: true,
        now: late,
      ),
      isFalse,
    );
  });

  test('the reminder: the weekly check a week after the last measurement, '
      'renewal at expiry, nothing before the first calibration', () async {
    final c = offlineBpFixtureCalibration();
    OfflineBpCalibrationStatus at(DateTime now) =>
        OfflineBpCalibrationStatus.of(
          calibrations: [c],
          cuff: offlineBpFixtureRounds,
          now: now,
        );
    var now = c.at.add(const Duration(days: 1));
    var due = offlineBpReminderDue(at(now), now)!;
    expect(due.todo, OfflineBpTodo.check);
    expect(due.at, c.at.add(const Duration(days: 7)));

    now = c.at.add(const Duration(days: 8));
    due = offlineBpReminderDue(at(now), now)!;
    expect(due.todo, OfflineBpTodo.check);
    final local = now.toLocal();
    expect(due.at, DateTime(local.year, local.month, local.day + 1, 9));

    now = c.at.add(const Duration(days: 14, hours: 2));
    expect(offlineBpReminderDue(at(now), now)!.todo, OfflineBpTodo.calibrate);

    expect(
      offlineBpReminderDue(
        OfflineBpCalibrationStatus.of(
          calibrations: const [],
          cuff: offlineBpFixtureRounds,
          now: now,
        ),
        now,
      ),
      isNull,
    );

    final gateway = FakeNotificationGateway();
    now = c.at.add(const Duration(days: 1));
    final reminder = OfflineBpReminder(gateway, now: () => now);
    await reminder.reconcile(at(now));
    expect(gateway.pending[offlineBpReminderId]!.title, 'Blood pressure check');
    expect(
      gateway.pending[offlineBpReminderId]!.feature,
      NotificationFeature.bpCalibration,
    );
    await reminder.reconcile(null);
    expect(gateway.pending, isEmpty);
    gateway.state = NotificationPermission.denied;
    await reminder.reconcile(at(now));
    expect(gateway.pending, isEmpty);
  });

  test('change tests keep when their two measurements started; an '
      'unreadable list is none', () async {
    const store = OfflineBpCalibrationStore();
    expect(await store.changeMarks(), isEmpty);
    final rest = DateTime.utc(2026, 12, 7, 18);
    final raised = rest.add(const Duration(minutes: 4));
    await store.addChangeMark((rest: rest, raised: raised));
    await store.addChangeMark((
      rest: rest.add(const Duration(days: 1)),
      raised: raised.add(const Duration(days: 1)),
    ));
    final marks = await store.changeMarks();
    expect(marks, hasLength(2));
    expect(marks.first.rest, rest);
    expect(marks.first.raised, raised);
    SharedPreferences.setMockInitialValues({
      'offline_bp_change_tests_v1': 'nope',
    });
    expect(await store.changeMarks(), isEmpty);
  });
}
