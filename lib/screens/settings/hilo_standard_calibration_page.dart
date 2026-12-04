import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_calibration_status.dart';

/// The calibration Hilo knows: a signal check, then three paired
/// measurements, each sent to Hilo.
class HiloStandardCalibrationPage extends ConsumerStatefulWidget {
  const HiloStandardCalibrationPage({super.key});

  @override
  ConsumerState<HiloStandardCalibrationPage> createState() =>
      _HiloStandardCalibrationPageState();
}

class _HiloStandardCalibrationPageState
    extends ConsumerState<HiloStandardCalibrationPage> {
  bool _leaving = false;
  bool _allowPop = false;
  @override
  Widget build(BuildContext context) {
    final service = ref.watch(hiloCalibrationServiceProvider);
    final state =
        ref.watch(hiloCalibrationStateProvider).valueOrNull ??
        service.calibrationState;
    final ready = ref.watch(hiloCalibrationReadyProvider).valueOrNull ?? false;
    final l10n = context.l10n;
    // A measurement of the 24 h calibration is not this page's to stop.
    final mine = state.running && !state.research;
    return PopScope(
      canPop: _allowPop || !mine,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _leaving) return;
        _leaving = true;
        await service.cancelCalibration();
        if (!mounted) return;
        setState(() => _allowPop = true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) Navigator.of(context).pop();
        });
      },
      child: SheetPage(
        asPage: true,
        title: l10n.hiloStandardTitle,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (mine && state.round >= 1 && state.round <= 3) ...[
                    Text(
                      l10n.hiloCalibrationRound(state.round),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                  ],
                  HiloTicker(
                    active: mine,
                    step: hiloStep(state),
                    builder: (context, elapsed) => Text(
                      state.running
                          ? (state.research
                                ? l10n.hiloCalibrationBusy
                                : hiloStepText(l10n, state, elapsed)!)
                          : hiloOutcomeText(
                              l10n,
                              // A 24 h measurement's outcome is told there.
                              state.research
                                  ? const HiloCalibrationState()
                                  : state,
                              ready: ready,
                            ),
                      key: const ValueKey('hilo-calibration-status'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (mine) ...[
                    const SizedBox(height: 16),
                    LinearProgressIndicator(value: hiloStepProgress(state)),
                  ],
                  if (state.coachingCode != null) ...[
                    const SizedBox(height: 12),
                    Text(l10n.hiloCalibrationCode(state.coachingCode!)),
                  ],
                  if (!state.research &&
                      state.phase == HiloCalibrationPhase.complete &&
                      state.systolic != null &&
                      state.diastolic != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      '${state.systolic}/${state.diastolic} mmHg',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (mine)
                    OutlinedButton(
                      onPressed: service.cancelCalibration,
                      child: Text(l10n.cancel),
                    )
                  else
                    FilledButton(
                      key: const ValueKey('hilo-calibration-start'),
                      onPressed:
                          service.calibrationAvailable &&
                              ready &&
                              !state.running
                          ? service.startCalibration
                          : null,
                      child: Text(
                        !state.research &&
                                (state.phase == HiloCalibrationPhase.failed ||
                                    state.phase ==
                                        HiloCalibrationPhase.cancelled)
                            ? l10n.retry
                            : l10n.start,
                      ),
                    ),
                  if (!ready && !state.running)
                    TextButton(
                      onPressed: () => Navigator.of(context)
                        ..pop()
                        ..pop(),
                      child: Text(l10n.connections),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.monitor_heart_outlined, size: 40, color: mint),
                  const SizedBox(height: 16),
                  Text(l10n.hiloCalibrationIntro),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
