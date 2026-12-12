import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../providers/manual_measurement_provider.dart';
import '../../providers/ownoop_provider.dart';
import '../../services/hilo_research_series.dart';
import '../../theme/fjelia_style.dart';
import '../../widgets/app_widgets.dart';

/// Any cuff calibrates the wearables' offline estimates, the Hilo way: the
/// pod records (when paired) and the strap keeps recording its pulse wave
/// (with its optical data on) while you measure with your own cuff (an Omron,
/// a standard monitor, any cuff); then you enter its reading. It is saved as
/// a typed-in reading at the time of the measurement and paired by time with
/// the pod's recording and the strap's window. Three rounds,
/// [hiloMeasurePause] apart.
class OtherCuffCalibrationPage extends ConsumerStatefulWidget {
  const OtherCuffCalibrationPage({super.key, this.delay});

  /// Waits between rounds and while the devices are busy; for tests.
  final Future<void> Function(Duration)? delay;

  @override
  ConsumerState<OtherCuffCalibrationPage> createState() =>
      _OtherCuffCalibrationPageState();
}

class _OtherCuffCalibrationPageState
    extends ConsumerState<OtherCuffCalibrationPage> {
  int _saved = 0;
  bool _running = false;
  bool _failed = false;

  /// When the pod started the round's recording: the reading's time.
  DateTime? _measuredAt;

  /// The round waiting for its reading; null when none does.
  DateTime? _awaiting;
  DateTime? _pauseUntil;
  final _sys = TextEditingController();
  final _dia = TextEditingController();
  final _pulse = TextEditingController();
  bool _stopped = false;

  @override
  void dispose() {
    _stopped = true;
    _sys.dispose();
    _dia.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _round(
    HiloCalibrationService service, {
    required bool pod,
  }) async {
    // Without the pod only the strap measures along: now is the time.
    if (!pod) {
      setState(() {
        _failed = false;
        _awaiting = DateTime.now();
      });
      return;
    }
    setState(() {
      _running = true;
      _failed = false;
      _measuredAt = null;
    });
    final sub = service.calibrationStates.listen((s) {
      if (s.phase == HiloCalibrationPhase.measuring && _measuredAt == null) {
        _measuredAt = DateTime.now();
      }
      if (mounted) setState(() {});
    });
    try {
      await startResearchWhenFree(
        service,
        podOnly: true,
        delay: widget.delay,
        stopped: () => _stopped || !mounted,
      );
    } finally {
      await sub.cancel();
    }
    if (!mounted) return;
    final s = service.calibrationState;
    final ok = s.phase == HiloCalibrationPhase.complete && s.research;
    setState(() {
      _running = false;
      _failed = !ok;
      _awaiting = ok ? (_measuredAt ?? DateTime.now()) : null;
    });
  }

  Future<void> _save() async {
    final sys = int.tryParse(_sys.text), dia = int.tryParse(_dia.text);
    final pulse = int.tryParse(_pulse.text) ?? 0;
    final at = _awaiting;
    if (at == null || sys == null || dia == null) return;
    if (!await ref
        .read(manualMeasurementActionsProvider)
        .saveCuffReading(at, systolic: sys, diastolic: dia, heartRate: pulse)) {
      return;
    }
    _sys.clear();
    _dia.clear();
    _pulse.clear();
    setState(() {
      _saved++;
      _awaiting = null;
    });
    // The strap's pulse wave of the reading comes with its next sync.
    final strap = ref.read(ownoopPairedProvider).valueOrNull;
    if (strap != null) unawaited(ref.read(ownoopActionsProvider).sync(strap));
    if (_saved < hiloMeasureRounds) {
      setState(() => _pauseUntil = DateTime.now().add(hiloMeasurePause));
      await (widget.delay ?? Future<void>.delayed)(hiloMeasurePause);
      if (mounted) setState(() => _pauseUntil = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final service = ref.watch(hiloCalibrationServiceProvider);
    final state = service.calibrationState;
    final theme = Theme.of(context).textTheme;
    final measuring = _running && state.phase == HiloCalibrationPhase.measuring;
    final pod = ref.watch(hiloPodReadyProvider).valueOrNull ?? false;
    final strap = ref.watch(ownoopPairedProvider).valueOrNull != null;
    final optical = ref.watch(ownoopOpticalExperimentProvider);
    final along = [if (pod) 'Hilo Pod', if (strap && optical) 'Ownoop'];
    Widget field(TextEditingController c, String label, Key key) => Expanded(
      child: TextField(
        key: key,
        controller: c,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(labelText: label),
        onChanged: (_) => setState(() {}),
      ),
    );
    final canSave =
        int.tryParse(_sys.text) != null && int.tryParse(_dia.text) != null;
    return SheetPage(
      asPage: true,
      title: l.otherCuffTitle,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l.otherCuffIntro, style: TextStyle(color: fjInk70)),
          const SizedBox(height: 12),
          Text(
            l.otherCuffAlong(along.isEmpty ? '–' : along.join(' · ')),
            key: const ValueKey('other-cuff-along'),
            style: theme.titleSmall,
          ),
          // The strap measures along only with its optical data on.
          if (strap)
            SwitchListTile(
              key: const ValueKey('other-cuff-optical'),
              contentPadding: EdgeInsets.zero,
              title: Text(l.otherCuffOptical),
              value: optical,
              onChanged: (_) =>
                  ref.read(ownoopOpticalExperimentProvider.notifier).toggle(),
            ),
          const SizedBox(height: 8),
          SectionCard(
            key: const ValueKey('other-cuff-status'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_running)
                  Text(
                    measuring ? l.otherCuffMeasureNow : l.otherCuffGetReady,
                    key: const ValueKey('other-cuff-step'),
                    style: theme.titleMedium,
                  )
                else if (_awaiting != null) ...[
                  if (!pod) ...[
                    Text(
                      l.otherCuffMeasureNow,
                      key: const ValueKey('other-cuff-step'),
                      style: theme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(l.otherCuffEnter, style: theme.titleMedium),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      field(_sys, 'SYS', const ValueKey('other-cuff-sys')),
                      const SizedBox(width: 12),
                      field(_dia, 'DIA', const ValueKey('other-cuff-dia')),
                      const SizedBox(width: 12),
                      field(
                        _pulse,
                        l.heartRate,
                        const ValueKey('other-cuff-pulse'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    key: const ValueKey('other-cuff-save'),
                    onPressed: canSave ? _save : null,
                    child: Text(l.otherCuffSave),
                  ),
                ] else if (_pauseUntil != null)
                  Text(
                    l.otherCuffPause(
                      _pauseUntil!
                          .difference(DateTime.now())
                          .inSeconds
                          .clamp(0, hiloMeasurePause.inSeconds),
                    ),
                    style: theme.titleMedium,
                  )
                else if (_saved >= hiloMeasureRounds)
                  Text(
                    l.otherCuffDone(_saved),
                    key: const ValueKey('other-cuff-done'),
                    style: theme.titleMedium,
                  )
                else ...[
                  if (_failed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        l.otherCuffFailed,
                        key: const ValueKey('other-cuff-failed'),
                      ),
                    ),
                  FilledButton(
                    key: const ValueKey('other-cuff-start'),
                    onPressed:
                        (pod && service.calibrationAvailable) ||
                            (!pod && strap && optical)
                        ? () => _round(service, pod: pod)
                        : null,
                    child: Text(
                      l.otherCuffStart(_saved + 1, hiloMeasureRounds),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.otherCuffOmronHint,
            style: TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
