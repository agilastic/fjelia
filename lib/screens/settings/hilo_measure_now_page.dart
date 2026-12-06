import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../services/hilo_research_series.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_calibration_status.dart';

/// Two measurements by hand, pod and cuff together, a minute apart, kept on
/// the phone; their average is shown. The status is on top, then the
/// devices it pairs. While a sync holds the devices, or between the two, it
/// counts down. Leaving stops it.
class HiloMeasureNowPage extends ConsumerStatefulWidget {
  const HiloMeasureNowPage({super.key, this.delay});

  /// Waits between tries while the devices are busy, and between the two
  /// measurements; for tests.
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

  /// The measurement under way (1 or 2); null when none runs.
  int? _round;

  /// When the second measurement starts; null outside the pause.
  DateTime? _pauseUntil;

  /// The cuff's readings of this run, systolic and diastolic.
  var _results = <(int, int)>[];

  /// Counts runs, so that a stopped run's late steps change nothing.
  int _run = 0;

  Future<void> _measure(HiloCalibrationService service) async {
    final run = ++_run;
    _stopped = false;
    bool gone() => _stopped || !mounted || run != _run;
    setState(() {
      _results = [];
      _round = 1;
    });
    for (var round = 1; round <= hiloMeasureRounds; round++) {
      if (round > 1) {
        setState(() => _pauseUntil = DateTime.now().add(hiloMeasurePause));
        await (widget.delay ?? Future<void>.delayed)(hiloMeasurePause);
        if (gone()) return;
        setState(() {
          _pauseUntil = null;
          _round = round;
        });
      }
      await startResearchWhenFree(
        service,
        delay: widget.delay,
        onWait: (next) {
          if (mounted) setState(() => _retryAt = next);
        },
        stopped: gone,
      );
      if (gone()) return;
      final s = service.calibrationState;
      if (s.phase != HiloCalibrationPhase.complete ||
          !s.research ||
          s.systolic == null ||
          s.diastolic == null) {
        break;
      }
      setState(() => _results = [..._results, (s.systolic!, s.diastolic!)]);
    }
    if (mounted && run == _run) setState(() => _round = null);
  }

  Future<void> _cancel(HiloCalibrationService service) async {
    _stopped = true;
    final measuring = service.calibrationState.running;
    setState(() {
      _retryAt = null;
      _pauseUntil = null;
      _round = null;
    });
    if (measuring) await service.cancelCalibration();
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
    final pausing = _pauseUntil != null;
    final single = (_round != null || measuring || waiting) && !auto.active;
    int left(DateTime t, Duration most) =>
        t.difference(DateTime.now()).inSeconds.clamp(0, most.inSeconds);
    final average = _results.length < 2
        ? null
        : (
            (_results.map((r) => r.$1).reduce((a, b) => a + b) /
                    _results.length)
                .round(),
            (_results.map((r) => r.$2).reduce((a, b) => a + b) /
                    _results.length)
                .round(),
          );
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
                active: measuring || waiting || pausing,
                step: waiting
                    ? 'wait-${_retryAt!}'
                    : pausing
                    ? 'pause-${_pauseUntil!}'
                    : hiloStep(state),
                builder: (context, elapsed) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_round != null && (measuring || waiting)) ...[
                      Text(
                        l10n.hiloMeasureRound(_round!, hiloMeasureRounds),
                        key: const ValueKey('hilo-now-round'),
                      ),
                      const SizedBox(height: 4),
                    ],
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
                        l10n.hiloBusyRetry(left(_retryAt!, hiloBusyWait)),
                        key: const ValueKey('hilo-now-wait'),
                        style: theme.titleMedium,
                      )
                    else if (pausing)
                      Text(
                        l10n.hiloMeasurePause(
                          left(_pauseUntil!, hiloMeasurePause),
                        ),
                        key: const ValueKey('hilo-now-pause'),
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
                    if (_results.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        '${_results.map((r) => '${r.$1}/${r.$2}').join(' · ')} mmHg',
                        key: const ValueKey('hilo-now-results'),
                        style: average == null ? theme.headlineSmall : null,
                      ),
                    ],
                    if (average != null)
                      Text(
                        l10n.hiloMeasureAverage(average.$1, average.$2),
                        key: const ValueKey('hilo-now-average'),
                        style: theme.headlineSmall,
                      ),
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
                      onPressed:
                          ready &&
                              !state.running &&
                              !auto.active &&
                              _round == null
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
