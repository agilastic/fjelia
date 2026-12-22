import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/connection_actions_provider.dart';
import '../../theme/fjelia_style.dart';
import 'account_sign_in_page.dart';
import 'connect_suunto_screen.dart';
import 'onboarding_widgets.dart';
import '../../widgets/unofficial_notice.dart';

const _accent = Color(0xFF00A8E8);

class ConnectCorosScreen extends ConsumerStatefulWidget {
  const ConnectCorosScreen({super.key, this.fromOnboarding = false});

  final bool fromOnboarding;

  @override
  ConsumerState<ConnectCorosScreen> createState() => _ConnectCorosScreenState();
}

class _ConnectCorosScreenState extends ConsumerState<ConnectCorosScreen> {
  String _region = 'eu';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AccountSignInPage(
      unofficial: UnofficialService.coros,
      accent: _accent,
      icon: Icons.watch_rounded,
      title: l.connectCoros,
      subtitle:
          'Sign in with your Coros account to sync nightly '
          'HRV, resting HR, VO₂max and sleep stages.',
      info: l.corosCredentialsAreStoredEncrypted,
      connectLabel: l.connectCoros,
      step: 4,
      extra: [
        OnboardingInputLabel(l.region),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          key: const ValueKey('coros-region'),
          initialValue: _region,
          dropdownColor: duo(0xFF1E1E1E, 0xFFFFFFFF),
          style: TextStyle(color: fjInk, fontSize: 15),
          decoration: onboardingInputDecoration(
            '',
            accent: _accent,
          ).copyWith(prefixIcon: Icon(Icons.public_outlined, color: _accent)),
          items: [
            DropdownMenuItem(value: 'eu', child: Text(l.europe)),
            DropdownMenuItem(value: 'us', child: Text(l.unitedStates)),
            DropdownMenuItem(value: 'asia', child: Text(l.asia)),
          ],
          onChanged: (v) => setState(() => _region = v ?? 'eu'),
        ),
      ],
      signIn: (email, password) async {
        final ok = await ref
            .read(connectionActionsProvider)
            .signIn(ConnectionType.coros, email, password, region: _region);
        return ok ? null : l.loginFailedCheckYourEmail;
      },
      onDone: () => widget.fromOnboarding
          ? Navigator.of(context).pop()
          : Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ConnectSuuntoScreen(),
              ),
            ),
    );
  }
}
