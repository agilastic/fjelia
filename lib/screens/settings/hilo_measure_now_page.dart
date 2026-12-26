import 'dart:async';

import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/error_text.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/bp_monitor_provider.dart';
import '../../providers/device_actions_provider.dart';
import '../../providers/health_connect_provider.dart' show BoolToggleNotifier;
import '../../providers/omron_ble_provider.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../providers/manual_measurement_provider.dart';
import '../../providers/btwop_provider.dart';
import '../../services/hilo_research_series.dart';
import '../../widgets/app_widgets.dart';
import 'hilo_calibration_status.dart';
import '../../widgets/btwop_calibration_card.dart';

/// How long the strap records at rest before a cuff when no pod records
/// along: its 30-second windows start at any second, so a minute holds a
/// whole one.
const strapQuiet = Duration(seconds: 60);

/// The time a reading is paired by, this long before its cuff starts: the
/// window nearest to it has ended by then, wherever it began.
const strapQuietMiddle = Duration(seconds: 35);

/// Blood pressure, measured now: three rounds a minute apart, kept on the
/// phone; their average is shown. You choose the devices: the Hilo cuff
/// (its reading comes by itself) or any other cuff (you type its reading),
/// and whether the Hilo pod and the Btwop strap measure along. With the strap
/// along, the wearables record first and the cuff follows. Every round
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

  /// The chosen cuff: `none`, `hilo`, `other` (typed in) or a Bluetooth
  /// monitor's id; and which wearables measure along. Null until chosen
  /// (the defaults then hold).
  String? _cuff;

  /// Until when the strap records at rest before the cuff; null otherwise.
  DateTime? _quietUntil;

  /// While the pod records without the cuff, and while the Hilo cuff
  /// measures without the pod; and whether that cuff gave no reading.
  bool _podAlone = false, _cuffRunning = false, _cuffFailed = false;

  /// The newest monitor reading of this run: never taken twice.
  DateTime? _lastFetched;

  /// While a monitor's reading is awaited: fetching it, and what went wrong.
  bool _fetching = false;
  String? _fetchError;
  bool? _usePod, _useStrap;

  /// The round's time while its typed-in reading is awaited, and the wait.
  DateTime? _awaiting;
  Completer<(int, int)?>? _entry;

  /// The monitor of the round awaiting its reading; null when typed in.
  BpMonitor? _monitor;

  /// While the strap gets its optical data switched on before round one.
  bool _preparingStrap = false;

  /// Whether the last run had the strap along: then its calibration shows.
  bool _withStrap = false;

  /// Whether this page switched the strap's optical data on, and the switch
  /// (kept, so leaving the page can still turn it off).
  bool _opticalOn = false;
  BoolToggleNotifier? _optical;

  /// How many rounds the run has: three to calibrate, one alone.
  int _rounds = hiloMeasureRounds;
  final _sys = TextEditingController();
  final _dia = TextEditingController();
  final _pulse = TextEditingController();

  /// The pod records alone, once the devices are free: when it did, or null
  /// when it failed.
  Future<DateTime?> _recordPod(
    HiloCalibrationService service,
    bool Function() gone,
  ) async {
    DateTime? measuredAt;
    final sub = service.calibrationStates.listen((s) {
      if (s.phase == HiloCalibrationPhase.measuring) {
        measuredAt ??= DateTime.now();
      }
    });
    setState(() => _podAlone = true);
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
      if (mounted) setState(() => _podAlone = false);
    }
    final s = service.calibrationState;
    return s.phase == HiloCalibrationPhase.complete && s.research
        ? measuredAt ?? DateTime.now()
        : null;
  }

  Future<void> _measure(
    HiloCalibrationService service, {
    required String cuff,
    BpMonitor? monitor,
    required bool pod,
    required bool strap,
  }) async {
    // A cuff with a wearable along calibrates it: three rounds. One device
    // alone measures once.
    final rounds = cuff != 'none' && (pod || strap) ? hiloMeasureRounds : 1;
    _rounds = rounds;
    final run = ++_run;
    _stopped = false;
    bool gone() => _stopped || !mounted || run != _run;
    // The strap measures along only with its optical data on: switched on
    // for the measurement, and off again after it when it was off before
    // (its raw data make every sync and the battery work hard).
    if (strap) {
      // As saved (what the strap's sync goes by), not as last shown.
      final optical = ref.read(btwopOpticalExperimentProvider.notifier);
      _optical = optical;
      if (!await optical.saved()) {
        await optical.set(true);
        _opticalOn = true;
      }
      // The strap takes the switch with a sync: before the first round, so
      // it records that round's pulse wave too.
      final device = await ref.read(btwopPairedProvider.future);
      if (device != null) {
        if (mounted) setState(() => _preparingStrap = true);
        try {
          await ref.read(btwopActionsProvider).sync(device);
        } catch (_) {
          // A strap out of reach: the later rounds' syncs try again.
        }
        if (mounted) setState(() => _preparingStrap = false);
      }
      if (gone()) return;
    }
    setState(() {
      _withStrap = strap;
      _results = [];
      _cuffFailed = false;
      _lastFetched = null;
      _round = 1;
    });
    for (var round = 1; round <= rounds; round++) {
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
      if (cuff == 'hilo' && pod && !strap) {
        // Pod and Hilo cuff together, on different arms; the cuff's reading
        // by itself.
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
      } else {
        // The wearables first, at rest and together; then the cuff. It
        // presses the arm shut: a strap on the same arm gets no usable
        // pulse wave while it measures.
        DateTime? at;
        if (pod) {
          at = await _recordPod(service, gone);
          if (gone()) return;
          if (at == null && cuff != 'none') break;
        } else if (strap && cuff != 'none') {
          // The pause before the later rounds is such a rest already.
          if (round == 1) {
            setState(() => _quietUntil = DateTime.now().add(strapQuiet));
            await (widget.delay ?? Future<void>.delayed)(strapQuiet);
            if (gone()) return;
            setState(() => _quietUntil = null);
          }
          at = DateTime.now().subtract(strapQuietMiddle);
        }
        if (cuff == 'hilo') {
          setState(() => _cuffRunning = true);
          try {
            final m = await ref
                .read(deviceActionsProvider)
                .measureCuffAndSave(at: at);
            result = (m.systolic, m.diastolic);
          } catch (e) {
            log('[BpMeasure] cuff failed: ${e.runtimeType}');
          }
          if (gone()) return;
          setState(() {
            _cuffRunning = false;
            _cuffFailed = result == null;
          });
          if (result == null) break;
        } else if (cuff != 'none') {
          // Any other cuff: its reading is typed in or fetched from the
          // monitor.
          final entry = _entry = Completer<(int, int)?>();
          setState(() {
            _awaiting = at ?? DateTime.now();
            _monitor = monitor;
            _fetchError = null;
          });
          result = await entry.future;
          if (gone() || result == null) return;
        }
      }
      if (result != null) setState(() => _results = [..._results, result!]);
      // The strap's pulse wave of the round comes with its next sync.
      if (strap) {
        final device = ref.read(btwopPairedProvider).valueOrNull;
        if (device != null) {
          unawaited(ref.read(btwopActionsProvider).sync(device));
        }
      }
    }
    if (mounted && run == _run) setState(() => _round = null);
    await _opticalOff();
  }

  /// The strap's optical data off again when this page switched them on;
  /// the strap's next sync stops its collection.
  Future<void> _opticalOff() async {
    if (!_opticalOn) return;
    _opticalOn = false;
    await ref.read(btwopOpticalExperimentProvider.notifier).set(false);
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

  /// The monitor's newest reading since the round began, saved with its own
  /// time, as the round's reading.
  Future<void> _fetch() async {
    final monitor = _monitor, at = _awaiting;
    if (monitor == null || at == null) return;
    setState(() {
      _fetching = true;
      _fetchError = null;
    });
    try {
      final records = await ref
          .read(omronBleServiceProvider)
          .readRecords(
            deviceId: monitor.id,
            model: monitor.model,
            authorizeFirstPairing: false,
          );
      final since = at.subtract(const Duration(minutes: 2));
      final fresh = [
        for (final r in records)
          if (!r.measuredAt.isBefore(since) &&
              (_lastFetched == null || r.measuredAt.isAfter(_lastFetched!)))
            r,
      ]..sort((a, b) => a.measuredAt.compareTo(b.measuredAt));
      if (!mounted) return;
      if (fresh.isEmpty) {
        setState(() => _fetchError = context.l10n.bpMeasureFetchNone);
        return;
      }
      final r = fresh.last;
      await ref.read(omronReadingStoreProvider).save([r], model: monitor.model);
      _lastFetched = r.measuredAt;
      final entry = _entry;
      setState(() {
        _awaiting = null;
        _entry = null;
      });
      entry?.complete((r.systolic, r.diastolic));
    } catch (e) {
      if (mounted) {
        setState(() => _fetchError = errorText(e));
      }
    } finally {
      if (mounted) setState(() => _fetching = false);
    }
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
      _quietUntil = null;
      _cuffRunning = false;
      _preparingStrap = false;
      _round = null;
    });
    if (measuring) await service.cancelCalibration();
    await _opticalOff();
  }

  @override
  void dispose() {
    _stopped = true;
    // Left mid-measurement: the optical data go off as after it.
    if (_opticalOn && (_optical?.mounted ?? false)) {
      _opticalOn = false;
      unawaited(_optical!.set(false));
    }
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
    final strapPaired = ref.watch(btwopPairedProvider).valueOrNull != null;
    // Omron and standard monitors (the Hilo cuff is its own choice).
    final monitors = [
      for (final m
          in ref.watch(bpMonitorsProvider).valueOrNull ?? const <BpMonitor>[])
        if (!m.live) m,
    ];
    final pod = (_usePod ?? true) && podPaired;
    final strap = (_useStrap ?? true) && strapPaired;
    final cuff =
        _cuff ??
        (cuffPaired
            ? 'hilo'
            : monitors.isNotEmpty
            ? monitors.first.id
            : 'other');
    BpMonitor? monitor;
    for (final m in monitors) {
      if (m.id == cuff) monitor = m;
    }
    // Something must measure; the Hilo cuff needs to be paired, with the pod
    // the calibration service too; the pod needs the service.
    final ready = switch (cuff) {
      'none' => (pod && service.calibrationAvailable) || strap,
      'hilo' => cuffPaired && (!pod || service.calibrationAvailable),
      _ => !pod || service.calibrationAvailable,
    };
    final busy = _round != null || _preparingStrap;
    final choosing = !busy && !state.running;
    final auto = ref.watch(hiloAutoProvider);
    final count = ref.watch(hiloResearchCountProvider).valueOrNull;
    final l10n = context.l10n;
    final theme = Theme.of(context).textTheme;
    final measuring = state.running && state.research;
    // A measurement of the 24 h day goes on when this page closes.
    final waiting = _retryAt != null;
    final pausing = _pauseUntil != null;
    final quiet = _quietUntil != null;
    final single = (busy || measuring || waiting) && !auto.active;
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
            // Out of the way while it measures: the step and Cancel on top.
            if (!busy) ...[
              SectionCard(
                key: const ValueKey('bp-measure-devices'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.bpMeasureCuff, style: theme.titleSmall),
                    RadioGroup<String>(
                      groupValue: cuff,
                      onChanged: (v) {
                        if (choosing && v != null) setState(() => _cuff = v);
                      },
                      child: Column(
                        children: [
                          for (final (value, label) in [
                            ('none', l10n.bpMeasureCuffNone),
                            if (cuffPaired) ('hilo', l10n.bpMeasureCuffHilo),
                            for (final m in monitors) (m.id, m.name),
                            ('other', l10n.bpMeasureCuffOther),
                          ])
                            RadioListTile<String>(
                              key: ValueKey('bp-measure-cuff-$value'),
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              title: Text(label),
                              value: value,
                              enabled: choosing,
                            ),
                        ],
                      ),
                    ),
                    if (podPaired || strapPaired) ...[
                      const SizedBox(height: 12),
                      Text(l10n.bpMeasureAlong, style: theme.titleSmall),
                    ],
                    if (podPaired)
                      SwitchListTile(
                        key: const ValueKey('bp-measure-pod'),
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.hiloDevicePod),
                        subtitle: Text(devices?.pod ?? 'Hilo'),
                        value: pod,
                        onChanged: choosing
                            ? (v) => setState(() => _usePod = v)
                            : null,
                      ),
                    if (strapPaired)
                      SwitchListTile(
                        key: const ValueKey('bp-measure-strap'),
                        contentPadding: EdgeInsets.zero,
                        title: const Text('WHOOP'),
                        subtitle: Text(l10n.otherCuffOptical),
                        value: strap,
                        onChanged: choosing
                            ? (v) => setState(() => _useStrap = v)
                            : null,
                      ),
                    if (strap && cuff != 'none')
                      Text(
                        l10n.bpMeasureOrder(
                          pod ? '${l10n.hiloDevicePod} + WHOOP' : 'WHOOP',
                        ),
                        key: const ValueKey('bp-measure-order'),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            SectionCard(
              key: const ValueKey('hilo-now-status'),
              child: HiloTicker(
                active: measuring || waiting || pausing || quiet,
                step: waiting
                    ? 'wait-${_retryAt!}'
                    : pausing
                    ? 'pause-${_pauseUntil!}'
                    : hiloStep(state),
                builder: (context, elapsed) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_round != null &&
                        (measuring ||
                            waiting ||
                            quiet ||
                            _cuffRunning ||
                            _awaiting != null)) ...[
                      Text(
                        l10n.hiloMeasureRound(_round!, _rounds),
                        key: const ValueKey('hilo-now-round'),
                      ),
                      const SizedBox(height: 4),
                    ],
                    if (_preparingStrap) ...[
                      Text(
                        l10n.bpBtwopPreparing,
                        key: const ValueKey('bp-measure-strap-preparing'),
                        style: theme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      const LinearProgressIndicator(),
                    ] else if (_awaiting != null && _monitor != null) ...[
                      Text(
                        l10n.bpMeasureWith(_monitor!.name),
                        key: const ValueKey('bp-measure-now'),
                        style: theme.titleMedium,
                      ),
                      if (_fetchError != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          _fetchError!,
                          key: const ValueKey('bp-measure-fetch-error'),
                        ),
                      ],
                      const SizedBox(height: 12),
                      FilledButton(
                        key: const ValueKey('bp-measure-fetch'),
                        onPressed: _fetching ? null : _fetch,
                        child: Text(l10n.bpMeasureFetch(_monitor!.name)),
                      ),
                      if (_fetching) const LinearProgressIndicator(),
                    ] else if (_awaiting != null) ...[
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
                    ] else if (_cuffRunning) ...[
                      Text(
                        l10n.bpMeasureCuffRunning,
                        key: const ValueKey('bp-measure-cuff-running'),
                        style: theme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      const LinearProgressIndicator(),
                    ] else if (quiet) ...[
                      Text(
                        l10n.bpMeasureStrapQuiet(
                          '${left(_quietUntil!, strapQuiet)}',
                        ),
                        key: const ValueKey('bp-measure-quiet'),
                        style: theme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(l10n.bpMeasureCuffAfter),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value:
                            1 -
                            left(_quietUntil!, strapQuiet) /
                                strapQuiet.inSeconds,
                      ),
                    ] else if (measuring) ...[
                      Text(
                        _podAlone &&
                                state.phase == HiloCalibrationPhase.preparing
                            ? l10n.bpMeasurePodConnecting
                            : _podAlone &&
                                  state.phase == HiloCalibrationPhase.measuring
                            ? l10n.hiloStepRecording(
                                (hiloPodSeconds - elapsed).clamp(
                                  0,
                                  hiloPodSeconds,
                                ),
                              )
                            : hiloStepText(l10n, state, elapsed)!,
                        key: const ValueKey('hilo-now-step'),
                        style: theme.titleMedium,
                      ),
                      if (_podAlone && cuff != 'none') ...[
                        const SizedBox(height: 4),
                        Text(
                          l10n.bpMeasureCuffAfter,
                          key: const ValueKey('bp-measure-cuff-after'),
                        ),
                      ],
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
                        _cuffFailed
                            ? l10n.bpMeasureCuffFailed
                            : state.research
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
                    // Counts only pod and Hilo cuff measured together.
                    if (count != null && cuff == 'hilo' && pod && !strap) ...[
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
                          ready && !state.running && !auto.active && !busy
                          ? () => _measure(
                              service,
                              cuff: monitor == null ? cuff : 'monitor',
                              monitor: monitor,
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
            // After a run with the strap: where its calibration stands.
            if (_withStrap && _round == null && _results.isNotEmpty) ...[
              const BtwopCalibrationCard(),
              const SizedBox(height: 12),
            ],
            const HiloDevicesCard(),
          ],
        ),
      ),
    );
  }
}

/// What the strap's calibration has, and what it still needs: more
/// measurements with a cuff and the strap, bracelet pairs, or nothing.
