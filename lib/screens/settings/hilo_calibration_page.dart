import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_auto_calibration_page.dart';
import 'hilo_calibration_status.dart';
import 'hilo_measure_now_page.dart';

/// The two ways to measure with pod and cuff, both kept on the phone, each on
/// its own page; each entry tells how its measurement stands, with a
/// countdown while one runs. Below them, which devices a measurement pairs.
class HiloCalibrationPage extends ConsumerWidget {
  const HiloCalibrationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(hiloCalibrationServiceProvider);
    final state =
        ref.watch(hiloCalibrationStateProvider).valueOrNull ??
        service.calibrationState;
    final ready =
        service.calibrationAvailable &&
        (ref.watch(hiloCalibrationReadyProvider).valueOrNull ?? false);
    final auto = ref.watch(hiloAutoProvider);
    final l10n = context.l10n;
    return SheetPage(
      asPage: true,
      title: l10n.hiloCalibrationTitle,
      child: HiloTicker(
        active: state.running || auto.active,
        step: hiloStep(state),
        builder: (context, elapsed) {
          final step = hiloStepText(l10n, state, elapsed);
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _Entry(
                key: const ValueKey('hilo-hub-auto'),
                icon: Icons.schedule,
                title: l10n.hiloResearchTitle,
                status: state.running && state.research && auto.active
                    ? step!
                    : auto.next != null && auto.active
                    ? l10n.hiloAutoNextIn(
                        hiloCountdown(auto.next!.difference(DateTime.now())),
                      )
                    : ready
                    ? l10n.hiloResearchSubtitle
                    : l10n.hiloCalibrationRequired,
                page: const HiloAutoCalibrationPage(),
              ),
              const SizedBox(height: 12),
              _Entry(
                key: const ValueKey('hilo-hub-now'),
                icon: Icons.monitor_heart_outlined,
                title: l10n.hiloMeasureNowTitle,
                status: state.running && state.research && !auto.active
                    ? step!
                    : ready
                    ? l10n.hiloMeasureNowSubtitle
                    : l10n.hiloCalibrationRequired,
                page: const HiloMeasureNowPage(),
              ),
              const SizedBox(height: 12),
              const HiloDevicesCard(),
            ],
          );
        },
      ),
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry({
    super.key,
    required this.icon,
    required this.title,
    required this.status,
    required this.page,
  });
  final IconData icon;
  final String title, status;
  final Widget page;
  @override
  Widget build(BuildContext context) => SectionCard(
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: mint),
      title: Text(title),
      subtitle: Text(status),
      trailing: const Icon(Icons.chevron_right),
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => page)),
    ),
  );
}

class HiloCalibrationSettingsTile extends StatelessWidget {
  const HiloCalibrationSettingsTile({super.key});
  @override
  Widget build(BuildContext context) => SectionCard(
    child: ListTile(
      key: const ValueKey('hilo-calibration-settings'),
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.tune, color: mint),
      title: Text(context.l10n.hiloCalibrationTitle),
      subtitle: Text(context.l10n.hiloCalibrationSubtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const HiloCalibrationPage()),
      ),
    ),
  );
}
