import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/device_actions_provider.dart';
import '../../providers/hilo_sync_provider.dart';
import '../../theme/fjelia_style.dart';
import '../../widgets/hilo_device_picker.dart';
import 'bluetooth_pair_page.dart';
import '../../widgets/unofficial_notice.dart';

const _accent = Color(0xFFFF8C00);

/// Pair the Hilo/Aktiia wristband over Bluetooth.
class ConnectHiloBleScreen extends ConsumerStatefulWidget {
  const ConnectHiloBleScreen({super.key, this.fromOnboarding = false});

  final bool fromOnboarding;

  @override
  ConsumerState<ConnectHiloBleScreen> createState() =>
      _ConnectHiloBleScreenState();
}

class _ConnectHiloBleScreenState extends ConsumerState<ConnectHiloBleScreen> {
  String? _pairedMac;
  String? _pairedName;

  @override
  void initState() {
    super.initState();
    _loadPaired();
  }

  Future<void> _loadPaired() async {
    final actions = ref.read(deviceActionsProvider);
    final mac = await actions.pairedId(DeviceRole.bracelet);
    final name = await actions.pairedName(DeviceRole.bracelet);
    if (!mounted) return;
    setState(() {
      _pairedMac = mac;
      _pairedName = name;
    });
    ref.invalidate(hiloBleConnectedProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final mac = _pairedMac;
    return BluetoothPairPage(
      unofficial: UnofficialService.hilo,
      accent: _accent,
      icon: Icons.monitor_heart_outlined,
      title: l.pairHiloPod,
      subtitle:
          'Connect your Hilo / Aktiia wristband via Bluetooth '
          'to sync raw blood pressure data directly from the pod.',
      info: l.wearTheHiloBandDuring,
      scanLabel: l.scanForPod,
      notFound: l.noHiloPodFoundMake,
      pairedName: mac == null ? null : _pairedName ?? l.hiloPod2,
      pairedCard: mac == null
          ? null
          : _PairedBanner(name: _pairedName ?? l.hiloPod2, mac: mac),
      // The picker pairs and says so itself.
      pair: (context) async {
        final found = await ref
            .read(deviceActionsProvider)
            .scan(DeviceRole.bracelet);
        if (found.isEmpty) throw const NothingFound();
        if (!context.mounted) return null;
        await HiloDevicePicker.show(context, devices: found);
        await _loadPaired();
        return null;
      },
    );
  }
}

class _PairedBanner extends StatelessWidget {
  const _PairedBanner({required this.name, required this.mac});

  final String name;
  final String mac;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _accent.withAlpha(25),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _accent.withAlpha(90)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: _accent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: fjInk,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  mac,
                  style: TextStyle(
                    color: duo(0xFF888888, 0xFF6B7280),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
