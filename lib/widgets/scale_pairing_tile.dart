import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n_ext.dart';
import '../providers/device_actions_provider.dart';
import '../screens/onboarding/connect_renpho_ble_screen.dart';
import 'connection_card.dart';

/// The scale uses the same management page from settings and onboarding.
class ScalePairingTile extends ConsumerWidget {
  const ScalePairingTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => ConnectionCard(
    label: context.l10n.renphoScaleBle2,
    connected: ref.watch(renphoBleConnectedProvider).valueOrNull ?? false,
    screen: const ConnectRenphoBleScreen(fromOnboarding: true),
  );
}
