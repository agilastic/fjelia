import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_calibration_status.dart';

/// A day of measurements kept on the phone: pod and cuff together every
/// hour for 24 hours. The status, with its countdown, is on top, then the
/// devices it pairs.
class HiloAutoCalibrationPage extends ConsumerWidget {
  const HiloAutoCalibrationPage({super.key});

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
    final count = ref.watch(hiloResearchCountProvider).valueOrNull;
    final l10n = context.l10n;
    final theme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    String time(DateTime t) => DateFormat.MEd(locale).add_Hm().format(t);
    final measuring = state.running && state.research;
    return SheetPage(
      asPage: true,
      title: l10n.hiloResearchTitle,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionCard(
            key: const ValueKey('hilo-auto-status'),
            child: HiloTicker(
              active: measuring || auto.active,
              step: hiloStep(state),
              builder: (context, elapsed) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (measuring) ...[
                    Text(
                      hiloStepText(l10n, state, elapsed)!,
                      key: const ValueKey('hilo-auto-step'),
                      style: theme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(value: hiloStepProgress(state)),
                  ] else if (auto.next case final next? when auto.active)
                    Text(
                      l10n.hiloAutoNextIn(
                        hiloCountdown(next.difference(DateTime.now())),
                      ),
                      key: const ValueKey('hilo-auto-countdown'),
                      style: theme.titleLarge,
                    )
                  else
                    Text(
                      state.research && !state.running
                          ? hiloOutcomeText(l10n, state, ready: ready)
                          : ready
                          ? l10n.hiloAutoOff
                          : l10n.hiloCalibrationRequired,
                      key: const ValueKey('hilo-auto-idle'),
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
                  if (auto.active) ...[
                    const SizedBox(height: 12),
                    Text(
                      l10n.hiloResearchSeriesActive(time(auto.until!)),
                      key: const ValueKey('hilo-research-series-active'),
                    ),
                    if (auto.next case final next?)
                      Text(l10n.hiloResearchNext(time(next))),
                    Text(
                      l10n.hiloResearchProgress(auto.done, auto.blocks.length),
                      key: const ValueKey('hilo-research-progress'),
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
                Text(l10n.hiloResearchSeries),
                const SizedBox(height: 12),
                if (auto.active)
                  OutlinedButton(
                    key: const ValueKey('hilo-research-series-stop'),
                    onPressed: ref.read(hiloAutoProvider.notifier).stop,
                    child: Text(l10n.hiloResearchSeriesStop),
                  )
                else
                  FilledButton(
                    key: const ValueKey('hilo-research-series-start'),
                    onPressed: ready && !state.running
                        ? ref.read(hiloAutoProvider.notifier).start
                        : null,
                    child: Text(l10n.hiloResearchSeriesStart),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const HiloDevicesCard(),
        ],
      ),
    );
  }
}
