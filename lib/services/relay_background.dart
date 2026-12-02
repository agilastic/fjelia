import 'dart:io';

import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_data/messages.dart';
import 'package:fjelia_data/plan_news.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../providers/database_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/nearby_sync_provider.dart' show secureSecrets;
import 'notifications/local_notification_adapter.dart';
import 'notifications/local_notification_gateway.dart';
import '../providers/relay_own_devices_provider.dart';

const _task = 'fjelia-relay';

/// Notification ids for messages: one per conversation, replaced by the
/// next; plan changes one per coach.
const relayNotificationBase = 7600000;

/// Android has no relay push (no Google services needed): every 15 minutes
/// at most, when there is a network, a background run takes what arrived
/// and says so. iOS has the relay's push instead.
Future<void> scheduleRelayInBackground() async {
  if (!Platform.isAndroid) return;
  await Workmanager().initialize(relayCallbackDispatcher);
  await Workmanager().registerPeriodicTask(
    _task,
    _task,
    frequency: const Duration(minutes: 15),
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
}

@pragma('vm:entry-point')
void relayCallbackDispatcher() {
  Workmanager().executeTask((task, _) async {
    if (task != _task) return true;
    try {
      await relayInBackground();
    } on Object catch (e) {
      log('[RelayBackground] $e');
    }
    return true;
  });
}

/// Sends what waits, takes what arrived, and tells about new messages
/// (sender and words, decrypted here) and coaches' plan changes.
Future<void> relayInBackground() async {
  WidgetsFlutterBinding.ensureInitialized();
  final me = await PersonIdentity.load(secureSecrets);
  if (me == null) return;
  final db = openAppDatabase(engine: 'relayBackground');
  try {
    await db.installMessages();
    final before = {for (final t in await db.threads()) t.state.id: t.unread};
    final planBefore = (await db.unseenPlanNews()).length;
    final book = LinkBook(db, () => me);
    var ownSent = 0;
    await MessageRelay(
      db,
      me,
      RelayClient(RelayClient.defaultBase),
      secureSecrets,
      links: book,
      changes: ChangeRelay(
        me: me,
        book: book,
        databaseOf: (athlete) => athlete == me.personId ? db : null,
        ownDevices: await relayOwnDevices(),
        onOwnSent: (n) => ownSent = n,
      ),
    ).run();
    // Shown in Settings next time the app opens.
    if (ownSent > 0) await recordRelayOwnSent(ownSent, DateTime.now());

    final strings = await currentLocalizations();
    final gateway = FlutterLocalNotificationGateway(
      language: strings.localeName,
    );
    final names = {for (final p in await db.people()) p.person: p.shownName};
    final threads = await db.threads();
    for (final (i, t) in threads.indexed) {
      if (t.unread <= (before[t.state.id] ?? 0)) continue;
      if (t.lastSender == null || t.lastSender == me.personId) continue;
      await gateway.schedule(
        ScheduledNotification(
          id: relayNotificationBase + i,
          at: DateTime.now(),
          payload: const RelayNotificationPayload('message').encode(),
          title: names[t.lastSender] ?? '',
          body: (t.lastText ?? '').isEmpty
              ? strings.relayNotificationPhoto
              : t.lastText!,
          feature: NotificationFeature.relay,
        ),
      );
    }
    final news = await db.unseenPlanNews();
    if (news.length > planBefore) {
      final coach = news.last.coach;
      await gateway.schedule(
        ScheduledNotification(
          id: relayNotificationBase + 9000,
          at: DateTime.now(),
          payload: const RelayNotificationPayload('plan').encode(),
          title: strings.coachPlanChangedTitle(names[coach] ?? ''),
          body: {for (final n in news) n.title}.join(', '),
          feature: NotificationFeature.relay,
        ),
      );
    }
  } finally {
    await db.close();
  }
}
