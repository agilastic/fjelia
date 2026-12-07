import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../providers/offline_bp_provider.dart';
import '../../services/hilo_research_series.dart';
import '../../widgets/app_widgets.dart';
import '../settings/hilo_calibration_status.dart';
import 'offline_bp_calibration_card.dart' show offlineBpChangeTestText;

/// How long the wall sit lasts.
const offlineBpWallSit = Duration(minutes: 2);

enum _Phase { idle, rest, exercise, raised, done, failed }

/// Whether the offline estimate follows the blood pressure when it rises:
/// a measurement at rest, two minutes of a wall sit, a measurement right
/// after. When each started is kept; the comparison with the estimate
/// appears once the offline estimate is computed again.
class OfflineBpChangeTestPage extends ConsumerStatefulWidget {
  const OfflineBpChangeTestPage({super.key, this.delay});

  /// Waits for the wall sit and while the devices are busy; for tests.
  final Future<void> Function(Duration)? delay;

  @override
  ConsumerState<OfflineBpChangeTestPage> createState() =>
      _OfflineBpChangeTestPageState();
}

class _OfflineBpChangeTestPageState
    extends ConsumerState<OfflineBpChangeTestPage> {
  var _phase = _Phase.idle;
  (int, int)? _rest, _raised;
  DateTime? _retryAt, _restAt;
  bool _stopped = false;
  int _run = 0;

  /// Kept for [dispose], where [ref] is gone.
  HiloCalibrationService? _service;

  /// One research measurement; null when it did not complete. [started]
  /// gets when it started, again after a wait for busy devices.
  Future<(int, int)?> _measure(
    HiloCalibrationService service,
    void Function(DateTime) started,
    bool Function() gone,
  ) async {
    var waiting = false;
    started(DateTime.now());
    await startResearchWhenFree(
      service,
      delay: widget.delay,
      onWait: (next) {
        if (next != null) {
          waiting = true;
        } else if (waiting) {
          waiting = false;
          started(DateTime.now());
        }
        if (mounted) setState(() => _retryAt = next);
      },
      stopped: gone,
    );
    final s = service.calibrationState;
    if (s.phase != HiloCalibrationPhase.complete ||
        !s.research ||
        s.systolic == null ||
        s.diastolic == null) {
      return null;
    }
    return (s.systolic!, s.diastolic!);
  }

  Future<void> _start(HiloCalibrationService service) async {
    final run = ++_run;
    _stopped = false;
    bool gone() => _stopped || !mounted || run != _run;
    setState(() {
      _phase = _Phase.rest;
      _rest = _raised = null;
    });
    var restAt = DateTime.now();
    final rest = await _measure(service, (t) => restAt = t, gone);
    if (gone()) return;
    if (rest == null) {
      setState(() => _phase = _Phase.failed);
      return;
    }
    setState(() {
      _rest = rest;
      _phase = _Phase.exercise;
    });
    await (widget.delay ?? Future<void>.delayed)(offlineBpWallSit);
    if (gone()) return;
    setState(() => _phase = _Phase.raised);
    var raisedAt = DateTime.now();
    final raised = await _measure(service, (t) => raisedAt = t, gone);
    if (gone()) return;
    if (raised == null) {
      setState(() => _phase = _Phase.failed);
      return;
    }
    await ref.read(offlineBpCalibrationStoreProvider).addChangeMark((
      rest: restAt,
      raised: raisedAt,
    ));
    ref.invalidate(offlineBpProvider);
    if (!mounted) return;
    setState(() {
      _raised = raised;
      _restAt = restAt;
      _phase = _Phase.done;
    });
  }

  Future<void> _cancel(HiloCalibrationService service) async {
    _stopped = true;
    final measuring = service.calibrationState.running;
    setState(() {
      _retryAt = null;
      _phase = _Phase.idle;
    });
    if (measuring) await service.cancelCalibration();
  }

  @override
  void dispose() {
    _stopped = true;
    // Leaving stops a measurement of this test.
    final service = _service;
    if (service != null &&
        service.calibrationState.running &&
        service.calibrationState.research &&
        _phase != _Phase.idle) {
      service.cancelCalibration();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context).textTheme;
    final service = ref.watch(hiloCalibrationServiceProvider);
    _service = service;
    final state =
        ref.watch(hiloCalibrationStateProvider).valueOrNull ??
        service.calibrationState;
    final ready =
        service.calibrationAvailable &&
        (ref.watch(hiloCalibrationReadyProvider).valueOrNull ?? false);
    final running = switch (_phase) {
      _Phase.rest || _Phase.exercise || _Phase.raised => true,
      _ => false,
    };
    String signed(int v) => '${v >= 0 ? '+' : '−'}${v.abs()}';
    // The estimate's change, once the offline estimate has this test.
    final restAt = _restAt;
    final tested = restAt == null
        ? null
        : ref
              .watch(offlineBpProvider)
              .valueOrNull
              ?.changeTests
              .where(
                (t) => t.at.difference(restAt).abs() < offlineBpWallSit * 2,
              )
              .lastOrNull;
    return SheetPage(
      asPage: true,
      title: l10n.offlineBpChangeTest,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionCard(
            key: const ValueKey('change-test-status'),
            child: HiloTicker(
              active: running,
              step: _phase,
              builder: (context, elapsed) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    switch (_phase) {
                      _ when _retryAt != null => l10n.hiloBusyRetry(
                        _retryAt!
                            .difference(DateTime.now())
                            .inSeconds
                            .clamp(0, hiloBusyWait.inSeconds),
                      ),
                      _Phase.idle =>
                        ready
                            ? l10n.hiloMeasureReady
                            : l10n.hiloCalibrationRequired,
                      _Phase.rest => l10n.offlineBpChangeTestRest,
                      _Phase.exercise => l10n.offlineBpChangeTestExercise(
                        (offlineBpWallSit.inSeconds - elapsed).clamp(
                          0,
                          offlineBpWallSit.inSeconds,
                        ),
                      ),
                      _Phase.raised => l10n.offlineBpChangeTestRaised,
                      _Phase.done => l10n.offlineBpChangeTestSaved,
                      _Phase.failed => l10n.offlineBpChangeTestFailed,
                    },
                    key: const ValueKey('change-test-step'),
                    style: theme.titleMedium,
                  ),
                  if (state.running && state.research) ...[
                    const SizedBox(height: 12),
                    LinearProgressIndicator(value: hiloStepProgress(state)),
                  ],
                  if (_rest case final r?) ...[
                    const SizedBox(height: 8),
                    Text(
                      '${['${r.$1}/${r.$2}', if (_raised case final x?) '${x.$1}/${x.$2}'].join(' → ')} mmHg',
                      key: const ValueKey('change-test-readings'),
                    ),
                  ],
                  if ((_rest, _raised) case ((final r?, final x?))) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.offlineBpChangeTestCuff(
                        '${signed(x.$1 - r.$1)}/${signed(x.$2 - r.$2)}',
                      ),
                      key: const ValueKey('change-test-cuff'),
                      style: theme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tested == null
                          ? l10n.offlineBpChangeTestPending
                          : offlineBpChangeTestText(context, tested),
                      key: const ValueKey('change-test-result'),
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
                Text(l10n.offlineBpChangeTestIntro),
                const SizedBox(height: 8),
                Text(
                  l10n.offlineBpChangeTestSafety,
                  style: const TextStyle(color: Colors.orange),
                ),
                const SizedBox(height: 12),
                if (running)
                  OutlinedButton(
                    key: const ValueKey('change-test-cancel'),
                    onPressed: () => _cancel(service),
                    child: Text(l10n.cancel),
                  )
                else
                  FilledButton(
                    key: const ValueKey('change-test-start'),
                    onPressed: ready && !state.running
                        ? () => _start(service)
                        : null,
                    child: Text(l10n.offlineBpChangeTestStart),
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
