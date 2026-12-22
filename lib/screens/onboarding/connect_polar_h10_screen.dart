import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/polar_h10_provider.dart';
import '../../widgets/h10_battery.dart';
import '../../widgets/hrv_reminder_tile.dart';
import 'bluetooth_pair_page.dart';

/// Pair a Polar H10 chest strap over Bluetooth for spot HRV measurements.
class ConnectPolarH10Screen extends ConsumerWidget {
  const ConnectPolarH10Screen({super.key, this.fromOnboarding = false});

  final bool fromOnboarding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final paired = ref.watch(polarH10PairedProvider).valueOrNull;
    return BluetoothPairPage(
      accent: const Color(0xFFFF5A5F),
      icon: Icons.monitor_heart_outlined,
      title: l.pairPolarH10,
      subtitle:
          'Use your Polar H10 chest strap for spot HRV readings '
          'before and after training, next to your overnight HRV.',
      info: l.wearTheStrapWithMoist2,
      scanLabel: l.scanForPolarH10,
      notFound: l.noPolarH10FoundWear2,
      pairedName: paired?.name,
      onForget: () => ref.read(polarH10ActionsProvider).unpair(),
      // The strap's own settings live here, not on the Bluetooth list: its
      // battery and the reminder to measure HRV after training.
      extra: const [PolarH10BatteryTile(), HrvReminderTile()],
      pair: (context) async {
        final actions = ref.read(polarH10ActionsProvider);
        final found = await actions.scan();
        if (found.isEmpty) throw const NothingFound();
        if (!context.mounted) return null;
        final chosen = await chooseFound(
          context,
          found,
          title: l.chooseStrap,
          name: (d) => d.name,
          rssi: (d) => d.rssi,
        );
        if (chosen == null) return null;
        await actions.pair(chosen);
        return chosen.name;
      },
    );
  }
}
