import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/device_actions_provider.dart';
import 'bluetooth_pair_page.dart';
import '../../widgets/unofficial_notice.dart';

/// Pair a RENPHO smart scale over Bluetooth.
class ConnectRenphoBleScreen extends ConsumerStatefulWidget {
  const ConnectRenphoBleScreen({super.key, this.fromOnboarding = false});

  final bool fromOnboarding;

  @override
  ConsumerState<ConnectRenphoBleScreen> createState() =>
      _ConnectRenphoBleScreenState();
}

class _ConnectRenphoBleScreenState
    extends ConsumerState<ConnectRenphoBleScreen> {
  String? _pairedName;

  @override
  void initState() {
    super.initState();
    _loadPaired();
  }

  Future<void> _loadPaired() async {
    final actions = ref.read(deviceActionsProvider);
    final name = await actions.pairedName(await actions.scaleRole());
    if (!mounted) return;
    setState(() => _pairedName = name);
    ref.invalidate(renphoBleConnectedProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return BluetoothPairPage(
      unofficial: UnofficialService.renphoScale,
      accent: const Color(0xFF9C27B0),
      icon: Icons.monitor_weight_rounded,
      title: l.pairRenphoScale,
      subtitle:
          'Connect your RENPHO smart scale over Bluetooth to '
          'measure weight and body composition straight from the '
          'scale.',
      info: l.stepOnTheScaleBefore,
      scanLabel: l.scanForScale,
      notFound: l.noScaleFoundStepOn,
      pairedName: _pairedName,
      pair: (context) async {
        final actions = ref.read(deviceActionsProvider);
        final role = await actions.scaleRole();
        final found = await actions.scan(role);
        if (found.isEmpty) throw const NothingFound();
        if (!context.mounted) return null;
        final chosen = await chooseFound(
          context,
          found,
          title: l.chooseScale,
          name: (d) => d.name,
          rssi: (d) => d.rssi,
        );
        if (chosen == null) return null;
        await actions.pair(role, chosen);
        await _loadPaired();
        return chosen.name;
      },
    );
  }
}
