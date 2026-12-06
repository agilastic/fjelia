import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_calibration_provider.dart';
import '../../widgets/app_widgets.dart';

/// How long the pod records, and about how long the cuff needs beside it.
const hiloPodSeconds = 30;
const hiloPairSeconds = 40;

/// Rebuilds every second while [active] and passes the seconds since [step]
/// last changed, for countdowns of steps whose length is known.
class HiloTicker extends StatefulWidget {
  const HiloTicker({
    super.key,
    required this.active,
    required this.step,
    required this.builder,
  });
  final bool active;
  final Object step;
  final Widget Function(BuildContext context, int elapsed) builder;

  @override
  State<HiloTicker> createState() => _HiloTickerState();
}

class _HiloTickerState extends State<HiloTicker> {
  Timer? _timer;
  var _since = DateTime.now();

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(HiloTicker old) {
    super.didUpdateWidget(old);
    if (old.step != widget.step) _since = DateTime.now();
    _sync();
  }

  void _sync() {
    if (widget.active && _timer == null) {
      _timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => setState(() {}),
      );
    } else if (!widget.active) {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, DateTime.now().difference(_since).inSeconds);
}

/// Changes whenever a new step of a measurement begins.
String hiloStep(HiloCalibrationState s) => '${s.phase.name}-${s.round}';

/// What pod and cuff are doing now, with the seconds left where the step's
/// length is known; null when nothing runs.
String? hiloStepText(
  AppLocalizations l10n,
  HiloCalibrationState s,
  int elapsed,
) => switch (s.phase) {
  HiloCalibrationPhase.preparing => l10n.hiloCalibrationPreparing,
  HiloCalibrationPhase.qualityRecording =>
    elapsed < hiloPodSeconds
        ? l10n.hiloStepRecording(hiloPodSeconds - elapsed)
        : l10n.hiloCalibrationQuality,
  HiloCalibrationPhase.qualityChecking => l10n.hiloCalibrationQuality,
  HiloCalibrationPhase.countdown =>
    s.research
        ? l10n.hiloStepCountdownSingle(s.secondsRemaining)
        : l10n.hiloStepCountdown(s.round, s.secondsRemaining),
  HiloCalibrationPhase.measuring =>
    elapsed < hiloPairSeconds
        ? l10n.hiloStepMeasuring(hiloPairSeconds - elapsed)
        : l10n.hiloStepFinishing,
  HiloCalibrationPhase.uploading => l10n.hiloCalibrationUploading,
  _ => null,
};

/// How far a running measurement is: connecting, the signal check, then
/// each round.
double hiloStepProgress(HiloCalibrationState s) {
  final rounds = s.research ? 1 : 3;
  final stage = switch (s.phase) {
    HiloCalibrationPhase.preparing => 0,
    HiloCalibrationPhase.qualityRecording ||
    HiloCalibrationPhase.qualityChecking => 1,
    _ => 1 + s.round.clamp(1, rounds),
  };
  return (stage + 0.5) / (rounds + 2);
}

/// The outcome of the last measurement, or whether one can start.
String hiloOutcomeText(
  AppLocalizations l10n,
  HiloCalibrationState s, {
  required bool ready,
}) => switch (s.phase) {
  HiloCalibrationPhase.complete =>
    s.research ? l10n.hiloResearchSaved : l10n.hiloCalibrationSuccess,
  HiloCalibrationPhase.attention => l10n.hiloCalibrationAttention,
  HiloCalibrationPhase.cancelled => l10n.hiloCalibrationStopped,
  HiloCalibrationPhase.failed => switch (s.problem) {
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
  _ => ready ? l10n.hiloMeasureReady : l10n.hiloCalibrationRequired,
};

/// Time left as 42:05 or 1:02:05.
String hiloCountdown(Duration d) {
  if (d.isNegative) d = Duration.zero;
  String two(int n) => n.toString().padLeft(2, '0');
  final h = d.inHours, m = d.inMinutes % 60, s = d.inSeconds % 60;
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '$m:${two(s)}';
}

/// Which pod and which cuff a measurement would pair, and what each one
/// gives: the pod the pulse wave, the cuff the pressure.
class HiloDevicesCard extends ConsumerWidget {
  const HiloDevicesCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final devices = ref.watch(hiloDevicesProvider).valueOrNull;
    final l10n = context.l10n;
    Widget row(String key, IconData icon, String role, String? name) =>
        ListTile(
          key: ValueKey(key),
          contentPadding: EdgeInsets.zero,
          dense: true,
          leading: Icon(icon),
          title: Text(role),
          subtitle: Text(name ?? l10n.hiloDeviceNotPaired),
          trailing: Icon(
            name == null ? Icons.link_off : Icons.check_circle,
            color: name == null ? Theme.of(context).colorScheme.error : mint,
          ),
        );
    return SectionCard(
      key: const ValueKey('hilo-devices'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.hiloDevicesTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          row('hilo-device-pod', Icons.watch, l10n.hiloDevicePod, devices?.pod),
          row(
            'hilo-device-cuff',
            Icons.monitor_heart_outlined,
            l10n.hiloDeviceCuff,
            devices?.cuff,
          ),
          const SizedBox(height: 4),
          Text(l10n.hiloDevicesRole),
        ],
      ),
    );
  }
}
