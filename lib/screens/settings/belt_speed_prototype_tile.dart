import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/belt_speed_provider.dart';
import '../../widgets/app_widgets.dart';

/// The developer menu's entry to the LiDAR treadmill prototype; shown only
/// on phones with LiDAR.
class BeltSpeedPrototypeTile extends ConsumerWidget {
  const BeltSpeedPrototypeTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(beltSpeedAvailableProvider).valueOrNull != true) {
      return const SizedBox.shrink();
    }
    return ListTile(
      key: const ValueKey('belt-speed-prototype'),
      leading: const Icon(Icons.directions_run),
      title: const Text('Treadmill speed · iPhone LiDAR'),
      subtitle: const Text('Prototype: camera on the console, belt in view'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => runUiAction(
        context,
        () => ref.read(beltSpeedPrototypeProvider).open(),
      ),
    );
  }
}
