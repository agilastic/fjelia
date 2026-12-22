import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/connection_actions_provider.dart';
import 'account_sign_in_page.dart';
import '../../widgets/unofficial_notice.dart';

/// Renpho cloud sign-in (last step of the device chain).
class ConnectRenphoScreen extends ConsumerWidget {
  const ConnectRenphoScreen({super.key, this.fromOnboarding = false});

  final bool fromOnboarding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return AccountSignInPage(
      unofficial: UnofficialService.renpho,
      accent: const Color(0xFF9C27B0),
      icon: Icons.monitor_weight_rounded,
      title: l.connectRenpho,
      subtitle:
          'Sign in with your Renpho account to import body '
          'weight and composition data.',
      info: l.renphoCredentialsAreStoredEncrypted,
      connectLabel: l.connectRenpho,
      step: 6,
      signIn: (email, password) async {
        await ref
            .read(connectionActionsProvider)
            .signIn(ConnectionType.bodyScale, email, password);
        return null;
      },
      onDone: () => Navigator.of(context).pop(),
    );
  }
}
