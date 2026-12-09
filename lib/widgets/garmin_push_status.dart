import 'package:fjelia_service/fjelia_service.dart'
    show GarminPushState, garminPushState;
import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';
import 'app_widgets.dart';

/// Whether Garmin activity notifications reach this phone, as push.fjelia.com
/// last confirmed it: active with the latest activity it received, or what
/// they are waiting for. Shown only while Garmin is connected.
class GarminPushStatusLine extends StatelessWidget {
  const GarminPushStatusLine({super.key, this.state});

  /// For tests; the app follows [garminPushState].
  final ValueNotifier<GarminPushState>? state;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: state ?? garminPushState,
    builder: (context, s, _) {
      final text = _text(context, s);
      if (text == null) return const SizedBox.shrink();
      final active = s.reason == 'active';
      return Padding(
        key: const ValueKey('garmin-push-status'),
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
        child: Row(
          children: [
            Icon(
              active
                  ? Icons.notifications_active_outlined
                  : Icons.notifications_paused_outlined,
              size: 16,
              color: active ? mint : muted,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text, style: TextStyle(fontSize: 12, color: muted)),
            ),
          ],
        ),
      );
    },
  );

  static String? _text(BuildContext context, GarminPushState s) {
    final l10n = context.l10n;
    switch (s.reason) {
      case 'active':
        final last = s.lastEventAt;
        if (last == null) return l10n.garminPushActive;
        final local = last.toLocal();
        final m = MaterialLocalizations.of(context);
        final when =
            '${m.formatShortMonthDay(local)}, '
            '${m.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';
        return '${l10n.garminPushActive} · ${l10n.garminPushLastActivity(when)}';
      case 'unknown' || 'notEnrolled':
        return l10n.garminPushSettingUp;
      case 'waitingForGarminToken':
        return l10n.garminPushWaiting;
      case 'noPro':
        return l10n.garminPushNeedsPro;
      case 'refused':
        return l10n.garminPushRefused(s.code ?? 0);
      // Garmin shows as connected, so each of these is a fault to name.
      case 'noGarminLogin':
        return l10n.garminPushNoLogin;
      case 'otherAccount':
        return l10n.garminPushOtherAccount;
      case 'unsupported':
        return l10n.garminPushUnsupported;
      default:
        return null;
    }
  }
}
