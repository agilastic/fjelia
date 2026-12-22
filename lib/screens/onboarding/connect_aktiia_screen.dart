import 'package:fjelia_core/models/device_connection.dart'
    show ConnectionFailure;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/connection_actions_provider.dart';
import 'account_sign_in_page.dart';
import 'connect_garmin_screen.dart';
import '../../widgets/unofficial_notice.dart';

/// Sign-in for the Hilo (Aktiia) cloud, source of the cuffless BP readings.
class ConnectAktiiaScreen extends ConsumerWidget {
  const ConnectAktiiaScreen({super.key, this.fromOnboarding = false});

  final bool fromOnboarding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return AccountSignInPage(
      unofficial: UnofficialService.aktiia,
      accent: const Color(0xFFFF8C00),
      icon: Icons.monitor_heart_outlined,
      title: l.connectHiloService,
      subtitle:
          'Sign in with your Hilo account to import '
          'continuous blood pressure data.',
      info: l.theseCredentialsAreStoredEncrypted,
      connectLabel: l.connectHilo,
      step: 2,
      minPassword: 4,
      signIn: (email, password) async {
        try {
          await ref
              .read(connectionActionsProvider)
              .signIn(ConnectionType.bloodPressure, email, password);
          return null;
        } on ConnectionFailure catch (e) {
          return e.message;
        } catch (_) {
          return l.connectionFailedCheckYourInternet;
        }
      },
      onDone: () => fromOnboarding
          ? Navigator.of(context).pop()
          : Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ConnectGarminScreen(),
              ),
            ),
    );
  }
}
