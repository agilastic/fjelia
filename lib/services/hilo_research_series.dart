import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n_ext.dart';
import 'notifications/local_notification_gateway.dart';

/// Ids of the series' reminders: one per hour, base + hour.
const hiloResearchNotificationBase = 7700000;
const _untilKey = 'hilo_research_until_v1';

/// A tap opens the Hilo measurement page. No health values.
class HiloResearchPayload {
  const HiloResearchPayload();

  String encode() => jsonEncode({'v': 1, 'feature': 'hilo_research'});

  static HiloResearchPayload? decode(String? raw) {
    if (raw == null || raw.length > 100) return null;
    try {
      final j = jsonDecode(raw);
      return j is Map && j['v'] == 1 && j['feature'] == 'hilo_research'
          ? const HiloResearchPayload()
          : null;
    } catch (_) {
      return null;
    }
  }
}

/// A day of research measurements: a reminder every hour for [hours] hours,
/// without the night unless asked. The cuff is started by hand, so a
/// reminder is all the app can do while it is closed.
class HiloResearchSeries {
  HiloResearchSeries(this.gateway, {DateTime Function()? now})
    : now = now ?? DateTime.now;

  final LocalNotificationGateway gateway;
  final DateTime Function() now;
  static const hours = 24;

  /// Night: from 22:00 to 7:00, local time.
  static bool atNight(DateTime t) => t.hour >= 22 || t.hour < 7;

  /// When the running series ends; null without one.
  Future<DateTime?> until() async {
    final prefs = await SharedPreferences.getInstance();
    final at = DateTime.tryParse(prefs.getString(_untilKey) ?? '');
    if (at == null || !at.isAfter(now())) return null;
    return at.toLocal();
  }

  /// Replaces a running series. False when notifications are not allowed.
  Future<bool> start({required bool night}) async {
    var permission = await gateway.permission();
    if (!permission.allowed) permission = await gateway.requestPermission();
    if (!permission.allowed) return false;
    await _cancel();
    final from = now();
    for (var hour = 1; hour <= hours; hour++) {
      final at = from.add(Duration(hours: hour));
      if (!night && atNight(at.toLocal())) continue;
      await gateway.schedule(
        ScheduledNotification(
          id: hiloResearchNotificationBase + hour,
          at: at,
          payload: const HiloResearchPayload().encode(),
          title: tr.hiloResearchReminderTitle,
          body: tr.hiloResearchReminderBody,
          feature: NotificationFeature.hiloResearch,
        ),
      );
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _untilKey,
      from.add(const Duration(hours: hours)).toUtc().toIso8601String(),
    );
    return true;
  }

  Future<void> stop() async {
    await _cancel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_untilKey);
  }

  /// By id rather than by the pending list, which not every platform gives.
  Future<void> _cancel() async {
    for (var hour = 1; hour <= hours; hour++) {
      await gateway.cancel(hiloResearchNotificationBase + hour);
    }
  }
}
