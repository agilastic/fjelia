import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia_core/utils/log.dart';

import '../l10n/l10n_ext.dart';
import 'notifications/local_notification_gateway.dart';

/// The one pending reminder of the offline calibration.
const offlineBpReminderId = 8100000;

/// When to remind and of what: the weekly check a week after the last cuff
/// measurement, a new calibration when it expires; a reminder already due
/// comes the next morning at 9. Null before the first calibration.
({DateTime at, OfflineBpTodo todo})? offlineBpReminderDue(
  OfflineBpCalibrationStatus status,
  DateTime now,
) {
  final current = status.current;
  if (current == null) return null;
  final last = [
    current.at,
    ?status.lastRound,
  ].reduce((a, b) => a.isAfter(b) ? a : b);
  final check = last.add(offlineBpCheckEvery);
  final ({DateTime at, OfflineBpTodo todo}) due = switch (status.todo) {
    OfflineBpTodo.calibrate => (
      at: current.expiredAt(now) || status.drifted ? now : current.validUntil,
      todo: OfflineBpTodo.calibrate,
    ),
    _ =>
      check.isBefore(current.validUntil)
          ? (at: check, todo: OfflineBpTodo.check)
          : (at: current.validUntil, todo: OfflineBpTodo.calibrate),
  };
  if (due.at.isAfter(now)) return due;
  final local = now.toLocal();
  return (
    at: DateTime(local.year, local.month, local.day + 1, 9),
    todo: due.todo,
  );
}

/// Keeps the reminder in step with the calibration; it never asks for
/// permission.
class OfflineBpReminder {
  OfflineBpReminder(this.gateway, {DateTime Function()? now})
    : now = now ?? DateTime.now;
  final LocalNotificationGateway gateway;
  final DateTime Function() now;

  Future<void> reconcile(OfflineBpCalibrationStatus? status) async {
    try {
      final due = status == null ? null : offlineBpReminderDue(status, now());
      if (due == null || !(await gateway.permission()).allowed) {
        await gateway.cancel(offlineBpReminderId);
        return;
      }
      final check = due.todo == OfflineBpTodo.check;
      await gateway.schedule(
        ScheduledNotification(
          id: offlineBpReminderId,
          at: due.at,
          payload: '{"v":1,"feature":"offline_bp"}',
          title: check
              ? tr.offlineBpCheckPushTitle
              : tr.offlineBpCalibratePushTitle,
          body: check
              ? tr.offlineBpCheckPushBody
              : tr.offlineBpCalibratePushBody,
          feature: NotificationFeature.bpCalibration,
        ),
      );
    } catch (e) {
      log('[OfflineBp] reminder: $e');
    }
  }
}
