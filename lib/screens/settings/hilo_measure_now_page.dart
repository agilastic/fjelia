import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/device_actions_provider.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../providers/manual_measurement_provider.dart';
import '../../providers/ownoop_provider.dart';
import '../../services/hilo_research_series.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_calibration_status.dart';

/// Blood pressure, measured now: three rounds a minute apart, kept on the
/// phone; their average is shown. You choose the devices: the Hilo cuff
/// (its reading comes by itself) or any other cuff (you type its reading),
/// and whether the Hilo pod and the Ownoop strap measure along. Every round
/// with a wearable along is a pair its offline estimate learns from. While a
/// sync holds the devices, or between rounds, it counts down. Leaving stops
/// it.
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

  /// The chosen cuff, `hilo` or `other` (typed in), and which wearables
  /// measure along; null until chosen (the defaults then hold).
  String? _cuff;
  bool? _usePod, _useStrap;

  /// The round's time while its typed-in reading is awaited, and the wait.
  DateTime? _awaiting;
  Completer<(int, int)?>? _entry;
  final _sys = TextEditingController();
  final _dia = TextEditingController();
  final _pulse = TextEditingController();

  Future<void> _measure(
    HiloCalibrationService service, {
    required String cuff,
    required bool pod,
    required bool strap,
  }) async {
    final run = ++_run;
    _stopped = false;
    bool gone() => _stopped || !mounted || run != _run;
    // The strap measures along only with its optical data on.
    if (strap && !ref.read(ownoopOpticalExperimentProvider)) {
      await ref.read(ownoopOpticalExperimentProvider.notifier).toggle();
    }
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
      (int, int)? result;
      if (cuff == 'hilo' && pod) {
        // Pod and Hilo cuff together, the cuff's reading by itself.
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
        result = (s.systolic!, s.diastolic!);
      } else if (cuff == 'hilo') {
        // The Hilo cuff alone.
        try {
          final m = await ref.read(deviceActionsProvider).measureCuffAndSave();
          result = (m.systolic, m.diastolic);
        } catch (_) {
          break;
        }
        if (gone()) return;
      } else {
        // Any other cuff: the pod records along (when chosen), then its
        // reading is typed in, at the time of the measurement.
        var at = DateTime.now();
        if (pod) {
          DateTime? measuredAt;
          final sub = service.calibrationStates.listen((s) {
            if (s.phase == HiloCalibrationPhase.measuring) {
              measuredAt ??= DateTime.now();
            }
          });
          try {
            await startResearchWhenFree(
              service,
              podOnly: true,
              delay: widget.delay,
              onWait: (next) {
                if (mounted) setState(() => _retryAt = next);
              },
              stopped: gone,
            );
          } finally {
            await sub.cancel();
          }
          if (gone()) return;
          final s = service.calibrationState;
          if (s.phase != HiloCalibrationPhase.complete || !s.research) break;
          at = measuredAt ?? DateTime.now();
        }
        final entry = _entry = Completer<(int, int)?>();
        setState(() => _awaiting = at);
        result = await entry.future;
        if (gone() || result == null) return;
      }
      setState(() => _results = [..._results, result!]);
      // The strap's pulse wave of the round comes with its next sync.
      if (strap) {
        final device = ref.read(ownoopPairedProvider).valueOrNull;
        if (device != null) {
          unawaited(ref.read(ownoopActionsProvider).sync(device));
        }
      }
    }
    if (mounted && run == _run) setState(() => _round = null);
  }

  Future<void> _save() async {
    final sys = int.tryParse(_sys.text), dia = int.tryParse(_dia.text);
    final at = _awaiting;
    if (at == null || sys == null || dia == null) return;
    if (!await ref
        .read(manualMeasurementActionsProvider)
        .saveCuffReading(
          at,
          systolic: sys,
          diastolic: dia,
          heartRate: int.tryParse(_pulse.text) ?? 0,
        )) {
      return;
    }
    _sys.clear();
    _dia.clear();
    _pulse.clear();
    final entry = _entry;
    setState(() {
      _awaiting = null;
      _entry = null;
    });
    entry?.complete((sys, dia));
  }

  Future<void> _cancel(HiloCalibrationService service) async {
    _stopped = true;
    final measuring = service.calibrationState.running;
    _entry?.complete(null);
    _entry = null;
    setState(() {
      _awaiting = null;
      _retryAt = null;
      _pauseUntil = null;
      _round = null;
    });
    if (measuring) await service.cancelCalibration();
  }

  @override
  void dispose() {
    _stopped = true;
    _entry?.complete(null);
    _sys.dispose();
    _dia.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = ref.watch(hiloCalibrationServiceProvider);
    final state =
        ref.watch(hiloCalibrationStateProvider).valueOrNull ??
        service.calibrationState;
    final devices = ref.watch(hiloDevicesProvider).valueOrNull;
    final podPaired = devices?.pod != null;
    final cuffPaired = devices?.cuff != null;
    final strapPaired = ref.watch(ownoopPairedProvider).valueOrNull != null;
    final cuff = _cuff ?? (cuffPaired ? 'hilo' : 'other');
    final pod = (_usePod ?? true) && podPaired;
    final strap = (_useStrap ?? true) && strapPaired;
    // The Hilo cuff needs to be paired, with the pod the calibration
    // service too; any other cuff is typed in and always ready.
    final ready = cuff == 'other'
        ? true
        : cuffPaired && (!pod || service.calibrationAvailable);
    final choosing = _round == null && !state.running;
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
              key: const ValueKey('bp-measure-devices'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.bpMeasureCuff, style: theme.titleSmall),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(
                    key: const ValueKey('bp-measure-cuff'),
                    segments: [
                      if (cuffPaired)
                        ButtonSegment(
                          value: 'hilo',
                          label: Text(l10n.bpMeasureCuffHilo),
                        ),
                      ButtonSegment(
                        value: 'other',
                        label: Text(l10n.bpMeasureCuffOther),
                      ),
                    ],
                    selected: {cuff},
                    onSelectionChanged: choosing
                        ? (v) => setState(() => _cuff = v.single)
                        : null,
                  ),
                  if (podPaired || strapPaired) ...[
                    const SizedBox(height: 12),
                    Text(l10n.bpMeasureAlong, style: theme.titleSmall),
                  ],
                  if (podPaired)
                    SwitchListTile(
                      key: const ValueKey('bp-measure-pod'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(devices?.pod ?? 'Hilo'),
                      value: pod,
                      onChanged: choosing
                          ? (v) => setState(() => _usePod = v)
                          : null,
                    ),
                  if (strapPaired)
                    SwitchListTile(
                      key: const ValueKey('bp-measure-strap'),
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Ownoop'),
                      subtitle: Text(l10n.otherCuffOptical),
                      value: strap,
                      onChanged: choosing
                          ? (v) => setState(() => _useStrap = v)
                          : null,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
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
                    if (_awaiting != null) ...[
                      Text(
                        l10n.otherCuffMeasureNow,
                        key: const ValueKey('bp-measure-now'),
                        style: theme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(l10n.otherCuffEnter),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          for (final (c, label, key) in [
                            (_sys, 'SYS', 'bp-measure-sys'),
                            (_dia, 'DIA', 'bp-measure-dia'),
                            (_pulse, l10n.heartRate, 'bp-measure-pulse'),
                          ]) ...[
                            if (c != _sys) const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                key: ValueKey(key),
                                controller: c,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                decoration: InputDecoration(labelText: label),
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        key: const ValueKey('bp-measure-save'),
                        onPressed:
                            int.tryParse(_sys.text) != null &&
                                int.tryParse(_dia.text) != null
                            ? _save
                            : null,
                        child: Text(l10n.otherCuffSave),
                      ),
                    ] else if (measuring) ...[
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
                          ? () => _measure(
                              service,
                              cuff: cuff,
                              pod: pod,
                              strap: strap,
                            )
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
