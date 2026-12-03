import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../widgets/app_widgets.dart';

class HiloCalibrationPage extends ConsumerStatefulWidget {
  const HiloCalibrationPage({super.key});

  @override
  ConsumerState<HiloCalibrationPage> createState() =>
      _HiloCalibrationPageState();
}

class _HiloCalibrationPageState extends ConsumerState<HiloCalibrationPage> {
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
    final status = switch (state.phase) {
      HiloCalibrationPhase.idle =>
        ready ? l10n.hiloCalibrationReady : l10n.hiloCalibrationRequired,
      HiloCalibrationPhase.preparing => l10n.hiloCalibrationPreparing,
      HiloCalibrationPhase.qualityRecording ||
      HiloCalibrationPhase.qualityChecking => l10n.hiloCalibrationQuality,
      HiloCalibrationPhase.countdown => l10n.hiloCalibrationCountdown(
        state.secondsRemaining,
      ),
      HiloCalibrationPhase.measuring => l10n.measuring,
      HiloCalibrationPhase.uploading => l10n.hiloCalibrationUploading,
      HiloCalibrationPhase.complete =>
        state.research ? l10n.hiloResearchSaved : l10n.hiloCalibrationSuccess,
      HiloCalibrationPhase.attention => l10n.hiloCalibrationAttention,
      HiloCalibrationPhase.cancelled => l10n.hiloCalibrationStopped,
      HiloCalibrationPhase.failed => switch (state.problem) {
        HiloCalibrationProblem.unavailable => l10n.hiloCalibrationUnavailable,
        HiloCalibrationProblem.accountRequired ||
        HiloCalibrationProblem.pairingRequired => l10n.hiloCalibrationRequired,
        HiloCalibrationProblem.busy => l10n.hiloCalibrationBusy,
        HiloCalibrationProblem.invalidCuffData =>
          l10n.hiloCalibrationUnsupportedCuff,
        HiloCalibrationProblem.movement ||
        HiloCalibrationProblem.signalQuality => l10n.hiloCalibrationSignal,
        _ => l10n.hiloCalibrationError,
      },
    };
    return PopScope(
      canPop: _allowPop || !state.running,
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
        title: l10n.hiloCalibrationTitle,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Research first; the classic calibration, sent to Hilo, below.
            _ResearchCard(
              ready: service.calibrationAvailable && ready,
              busy: state.running,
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
            const SizedBox(height: 12),
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!state.research &&
                      state.round >= 1 &&
                      state.round <= 3) ...[
                    Text(
                      l10n.hiloCalibrationRound(state.round),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                  ],
                  Text(
                    status,
                    key: const ValueKey('hilo-calibration-status'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (state.running) ...[
                    const SizedBox(height: 16),
                    const LinearProgressIndicator(),
                  ],
                  if (state.coachingCode != null) ...[
                    const SizedBox(height: 12),
                    Text(l10n.hiloCalibrationCode(state.coachingCode!)),
                  ],
                  if (state.phase == HiloCalibrationPhase.complete &&
                      state.systolic != null &&
                      state.diastolic != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      '${state.systolic}/${state.diastolic} mmHg',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (state.running)
                    OutlinedButton(
                      onPressed: service.cancelCalibration,
                      child: Text(l10n.cancel),
                    )
                  else
                    FilledButton(
                      key: const ValueKey('hilo-calibration-start'),
                      onPressed: service.calibrationAvailable && ready
                          ? service.startCalibration
                          : null,
                      child: Text(
                        state.phase == HiloCalibrationPhase.failed ||
                                state.phase == HiloCalibrationPhase.cancelled
                            ? l10n.retry
                            : l10n.start,
                      ),
                    ),
                  if (!ready && !state.running)
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.connections),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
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

/// Measurements kept on the phone to build an own blood-pressure model, by
/// hand or automatically every hour for a day.
class _ResearchCard extends ConsumerWidget {
  const _ResearchCard({required this.ready, required this.busy});
  final bool ready, busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final count = ref.watch(hiloResearchCountProvider).valueOrNull;
    final auto = ref.watch(hiloAutoProvider);
    final service = ref.watch(hiloCalibrationServiceProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String time(DateTime t) => DateFormat.MEd(locale).add_Hm().format(t);
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.hiloResearchTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(l10n.hiloResearchIntro),
          if (count != null) ...[
            const SizedBox(height: 8),
            Text(
              l10n.hiloResearchCount(count),
              key: const ValueKey('hilo-research-count'),
            ),
          ],
          const SizedBox(height: 16),
          FilledButton.tonal(
            key: const ValueKey('hilo-research-start'),
            onPressed: ready && !busy && !auto.active
                ? service.startResearchMeasurement
                : null,
            child: Text(l10n.hiloResearchMeasure),
          ),
          const Divider(height: 32),
          Text(l10n.hiloResearchSeries),
          const SizedBox(height: 8),
          if (auto.active) ...[
            Text(
              l10n.hiloResearchSeriesActive(time(auto.until!)),
              key: const ValueKey('hilo-research-series-active'),
            ),
            if (auto.next case final next?) Text(l10n.hiloResearchNext(time(next))),
            Text(
              l10n.hiloResearchProgress(auto.done, auto.blocks.length),
              key: const ValueKey('hilo-research-progress'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              key: const ValueKey('hilo-research-series-stop'),
              onPressed: ref.read(hiloAutoProvider.notifier).stop,
              child: Text(l10n.hiloResearchSeriesStop),
            ),
          ] else
            OutlinedButton(
              key: const ValueKey('hilo-research-series-start'),
              onPressed: ready && !busy
                  ? ref.read(hiloAutoProvider.notifier).start
                  : null,
              child: Text(l10n.hiloResearchSeriesStart),
            ),
        ],
      ),
    );
  }
}
