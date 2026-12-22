import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../widgets/app_widgets.dart';
import '../bloodpressure/offline_bp_calibration_card.dart';
import 'hilo_calibration_status.dart';

/// The offline calibration and the devices it pairs. The measurements
/// themselves are under "+".
class HiloCalibrationPage extends ConsumerWidget {
  const HiloCalibrationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => SheetPage(
    asPage: true,
    title: context.l10n.hiloCalibrationTitle,
    child: ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        OfflineBpCalibrationCard(),
        SizedBox(height: 12),
        HiloDevicesCard(),
      ],
    ),
  );
}
