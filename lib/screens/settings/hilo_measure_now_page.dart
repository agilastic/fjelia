import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../services/hilo_research_series.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_calibration_status.dart';

/// One measurement by hand, pod and cuff together, kept on the phone. The
/// status is on top, then the devices it pairs. While a sync holds the
/// devices, it counts down to the next try. Leaving stops it.
class HiloMeasureNowPage extends ConsumerStatefulWidget {
  const HiloMeasureNowPage({super.key, this.delay});

  /// Waits between tries while the devices are busy; for tests.
  final Future<void> Function(Duration)? delay;

  @override
  ConsumerState<HiloMeasureNowPage> createState() => _HiloMeasureNowPageState();
}

class _HiloMeasureNowPageState extends ConsumerState<HiloMeasureNowPage> {
  bool _leaving = false;
  bool _allowPop = false;
  bool _stopped = false;

  /// When the next try starts while another Hilo operation holds the
  /// devices; null when not waiting.
  DateTime? _retryAt;

  Future<void> _measure(HiloCalibrationService service) {
    _stopped = false;
    return startResearchWhenFree(
      service,
      delay: widget.delay,
      onWait: (next) {
        if (mounted) setState(() => _retryAt = next);
      },
      stopped: () => _stopped || !mounted,
    );
  }

  Future<void> _cancel(HiloCalibrationService service) async {
    _stopped = true;
    if (_retryAt != null) {
      setState(() => _retryAt = null);
      return;
    }
    await service.cancelCalibration();
  }

  @override
  void dispose() {
    _stopped = true;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = ref.watch(hiloCalibrationServiceProvider);
    final state =
        ref.watch(hiloCalibrationStateProvider).valueOrNull ??
        service.calibrationState;
    final ready =
        service.calibrationAvailable &&
        (ref.watch(hiloCalibrationReadyProvider).valueOrNull ?? false);
    final auto = ref.watch(hiloAutoProvider);
    final count = ref.watch(hiloResearchCountProvider).valueOrNull;
    final l10n = context.l10n;
    final theme = Theme.of(context).textTheme;
    final measuring = state.running && state.research;
    // A measurement of the 24 h day goes on when this page closes.
    final waiting = _retryAt != null;
    final single = (measuring || waiting) && !auto.active;
    return PopScope(
      canPop: _allowPop || !single,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _leaving) return;
        _leaving = true;
        await _cancel(service);
        if (!mounted) return;
        setState(() => _allowPop = true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) Navigator.of(context).pop();
        });
      },
      child: SheetPage(
        asPage: true,
        title: l10n.hiloMeasureNowTitle,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SectionCard(
              key: const ValueKey('hilo-now-status'),
              child: HiloTicker(
                active: measuring || waiting,
                step: waiting ? 'wait-${_retryAt!}' : hiloStep(state),
                builder: (context, elapsed) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (measuring) ...[
                      Text(
                        hiloStepText(l10n, state, elapsed)!,
                        key: const ValueKey('hilo-now-step'),
                        style: theme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(value: hiloStepProgress(state)),
                    ] else if (waiting)
                      Text(
                        l10n.hiloBusyRetry(
                          _retryAt!
                              .difference(DateTime.now())
                              .inSeconds
                              .clamp(0, hiloBusyWait.inSeconds),
                        ),
                        key: const ValueKey('hilo-now-wait'),
                        style: theme.titleMedium,
                      )
                    else
                      Text(
                        state.research
                            ? hiloOutcomeText(l10n, state, ready: ready)
                            : ready
                            ? l10n.hiloMeasureReady
                            : l10n.hiloCalibrationRequired,
                        key: const ValueKey('hilo-now-idle'),
                        style: theme.titleMedium,
                      ),
                    if (state.research &&
                        state.phase == HiloCalibrationPhase.complete &&
                        state.systolic != null &&
                        state.diastolic != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        '${state.systolic}/${state.diastolic} mmHg',
                        style: theme.headlineSmall,
                      ),
                    ],
                    if (count != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        l10n.hiloResearchCount(count),
                        key: const ValueKey('hilo-research-count'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.hiloResearchIntro),
                  const SizedBox(height: 12),
                  if (single)
                    OutlinedButton(
                      key: const ValueKey('hilo-now-cancel'),
                      onPressed: () => _cancel(service),
                      child: Text(l10n.cancel),
                    )
                  else
                    FilledButton(
                      key: const ValueKey('hilo-research-start'),
                      onPressed: ready && !state.running && !auto.active
                          ? () => _measure(service)
                          : null,
                      child: Text(l10n.hiloResearchMeasure),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const HiloDevicesCard(),
          ],
        ),
      ),
    );
  }
}
