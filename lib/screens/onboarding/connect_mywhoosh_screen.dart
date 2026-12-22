import 'package:fjelia_core/models/device_connection.dart'
    show SignedInElsewhere;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/connection_actions_provider.dart';
import 'account_sign_in_page.dart';
import '../../widgets/unofficial_notice.dart';

/// Signs in to MyWhoosh, whose indoor rides then come in with every sync.
class ConnectMyWhooshScreen extends ConsumerWidget {
  const ConnectMyWhooshScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return AccountSignInPage(
      unofficial: UnofficialService.myWhoosh,
      accent: const Color(0xFFFF6B1A),
      icon: Icons.directions_bike_rounded,
      title: l.connectMyWhoosh,
      subtitle: l.myWhooshSubtitle,
      info: l.myWhooshCredentialsInfo,
      connectLabel: l.connectMyWhoosh,
      signIn: (email, password) async {
        try {
          final ok = await ref
              .read(connectionActionsProvider)
              .signIn(ConnectionType.myWhoosh, email, password);
          return ok ? null : l.loginFailedCheckYourEmail;
        } on SignedInElsewhere {
          return l.myWhooshSignedInElsewhere;
        }
      },
      onDone: () => Navigator.of(context).pop(),
    );
  }
}
