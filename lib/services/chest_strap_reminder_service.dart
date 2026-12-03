import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:fjelia_core/services/ramp_test.dart' show rampTestSubType;
import 'package:fjelia_core/utils/days.dart' show isoDay;
import 'package:shared_preferences/shared_preferences.dart';

import '../db/database.dart';
import '../l10n/l10n_ext.dart';
import 'notifications/local_notification_gateway.dart';
import 'plan_proposal_notifications.dart' show PlanProposalNotifications;

const chestStrapNotificationBase = 7900000;
const _notificationLimit = 8000000;
const _notifiedDayKey = 'chest_strap_notified_day_v1';

/// The planner marks DFA tests structurally, independently of translated titles.
bool isDfaAlpha1(TrainingSession session) => session.subType == rampTestSubType;

/// One chest-strap reminder after the first morning sync with a DFA test.
class ChestStrapReminderService {
  ChestStrapReminderService(
    this.db,
    this.gateway, {
    DateTime Function()? now,
    math.Random? random,
  }) : now = now ?? DateTime.now,
       random = random ?? math.Random();

  final AppDatabase db;
  final LocalNotificationGateway gateway;
  final DateTime Function() now;
  final math.Random random;
  Future<void>? _running;

  static int notificationId(DateTime day) =>
      chestStrapNotificationBase +
      DateTime.utc(
        day.year,
        day.month,
        day.day,
      ).difference(DateTime.utc(2020)).inDays;

  /// Concurrent syncs share one reconciliation so the first due time stays put.
  Future<void> scheduleIfPlannedForToday() =>
      _running ??= _reconcile().whenComplete(() => _running = null);

  Future<void> _reconcile() async {
    final at = now().toLocal();
    final today = DateTime(at.year, at.month, at.day);
    // Calendar boundaries, including days with a daylight-saving transition.
    final tomorrow = DateTime(at.year, at.month, at.day + 1);
    final id = notificationId(today);
    final sessions = db.trainingSessions;
    final plans = db.trainingPlans;
    final matches =
        await (db.select(sessions).join([
              innerJoin(plans, plans.id.equalsExp(sessions.planId)),
            ])..where(
              sessions.athleteId.equals('self') &
                  plans.athleteId.equals('self') &
                  plans.status.equals('active') &
                  sessions.sessionDate.isBiggerOrEqualValue(today) &
                  sessions.sessionDate.isSmallerThanValue(tomorrow) &
                  sessions.status.isIn(const ['planned', 'adapted']) &
                  sessions.subType.equals(rampTestSubType),
            ))
            .get();
    final allowed = (await gateway.permission()).allowed;
    // Remove old days too, and reconcile even after the morning cutoff.
    for (final pending in await gateway.pendingIds()) {
      if (pending >= chestStrapNotificationBase &&
          pending < _notificationLimit &&
          (pending != id || matches.isEmpty || !allowed)) {
        await gateway.cancel(pending);
      }
    }
    if (!allowed || matches.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_notifiedDayKey) == isoDay(today)) return;
    final due = at.add(Duration(seconds: 600 + random.nextInt(601)));
    if (due.hour >= PlanProposalNotifications.morningLatestHour ||
        isoDay(due) != isoDay(today)) {
      return;
    }
    await gateway.schedule(
      ScheduledNotification(
        id: id,
        at: due,
        payload: ChestStrapPayload(today).encode(),
        title: tr.chestStrapReminderTitle,
        body: tr.chestStrapReminderBody,
        feature: NotificationFeature.chestStrap,
      ),
    );
    // Keep the marker after cancellation: at most one reminder per day,
    // including app restarts and removal/re-addition of the workout.
    await prefs.setString(_notifiedDayKey, isoDay(today));
  }
}
