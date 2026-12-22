import 'package:fjelia_core/utils/log.dart';

import '../../l10n/l10n_ext.dart';
import '../notifications/local_notification_gateway.dart';

/// The one pending "rest is over" notification of gym mode.
const strengthRestAlertId = 8200000;

/// Rest timed against this when the plan names none, in seconds.
const strengthDefaultRestSeconds = 90;

/// How much the rest target moves per tap, in seconds.
const strengthRestStepSeconds = 15;

/// Tells the athlete that a rest is over while the phone is locked or the
/// app is in the background; on screen, gym mode vibrates instead. It never
/// asks for permission by itself.
class StrengthRestAlert {
  StrengthRestAlert(this.gateway);
  final LocalNotificationGateway gateway;

  Future<NotificationPermission> permission() async {
    try {
      return await gateway.permission();
    } catch (e) {
      log('[Strength] rest alert permission: $e');
      return NotificationPermission.denied;
    }
  }

  /// Asks, after the athlete chose to be told.
  Future<NotificationPermission> request() async {
    try {
      return await gateway.requestPermission();
    } catch (e) {
      log('[Strength] rest alert request: $e');
      return NotificationPermission.denied;
    }
  }

  /// Rest ends at [at]; [next] names what comes after it.
  Future<void> schedule(DateTime at, String next) async {
    try {
      if (!(await gateway.permission()).allowed) return;
      await gateway.schedule(
        ScheduledNotification(
          id: strengthRestAlertId,
          at: at,
          payload: '{"v":1,"feature":"strength_rest"}',
          title: tr.strengthRestOverTitle,
          body: tr.strengthRestOverBody(next),
          feature: NotificationFeature.strengthRest,
        ),
      );
    } catch (e) {
      log('[Strength] rest alert: $e');
    }
  }

  Future<void> cancel() async {
    try {
      await gateway.cancel(strengthRestAlertId);
    } catch (e) {
      log('[Strength] rest alert cancel: $e');
    }
  }
}
