import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/offline_bp_provider.dart';
import '../../widgets/app_widgets.dart';
import '../settings/hilo_auto_calibration_page.dart';
import '../settings/hilo_measure_now_page.dart';

/// Opens a measurement page with pod and cuff: within the sheet it is
/// opened from, else as a page of its own.
void openHiloMeasurement(BuildContext context, Widget page) {
  if (AppSheetNavigator.maybeOf(context) != null) {
    showAppSheet<void>(context, page);
  } else {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }
}

/// The offline calibration: when it was made and until when it holds, its
/// checks, what to do now, and the button that calibrates from the cuff
/// measurements there are, or the measurements that bring them.
class OfflineBpCalibrationCard extends ConsumerStatefulWidget {
  const OfflineBpCalibrationCard({super.key});

  @override
  ConsumerState<OfflineBpCalibrationCard> createState() =>
      _OfflineBpCalibrationCardState();
}

class _OfflineBpCalibrationCardState
    extends ConsumerState<OfflineBpCalibrationCard> {
  bool _calibrating = false;

  Future<void> _calibrate() async {
    setState(() => _calibrating = true);
    try {
      await ref.read(offlineBpCalibrateProvider)();
    } finally {
      if (mounted) setState(() => _calibrating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bp = ref.watch(offlineBpProvider);
    final status = bp.valueOrNull?.calibration;
    final current = status?.current;
    final now = DateTime.now();
    final ready = status?.roundsReady ?? 0;
    final canCalibrate = bp.valueOrNull?.candidate != null;
    final style = TextStyle(fontSize: 12, color: muted);
    String signed(double v) =>
        '${v >= 0 ? '+' : '−'}${v.abs().toStringAsFixed(0)}';
    return SectionCard(
      key: const ValueKey('offline-bp-calibration'),
      title: l10n.offlineBpCalibrationTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Fitting takes a few seconds; no spinner meanwhile.
          if (bp.isLoading && status == null)
            const Text('…')
          else if (current == null)
            Text(l10n.offlineBpNotCalibrated)
          else if (current.expiredAt(now))
            Text(
              l10n.offlineBpCalibrationExpired(dayText(current.at.toLocal())),
              key: const ValueKey('offline-bp-expired'),
            )
          else
            Text(
              l10n.offlineBpCalibrated(
                dayText(current.at.toLocal()),
                current.rounds,
                dayText(current.validUntil.toLocal()),
              ),
              key: const ValueKey('offline-bp-calibrated'),
            ),
          for (final c in status?.checks ?? const <OfflineBpCalibrationCheck>[])
            Text(
              l10n.offlineBpCheckLine(
                c.day,
                signed(c.error.systolic),
                signed(c.error.diastolic),
              ),
              style: style.copyWith(color: c.drifted ? Colors.orange : null),
            ),
          if (status?.drifted ?? false)
            Text(
              l10n.offlineBpDrifted,
              style: const TextStyle(color: Colors.orange),
            )
          else if (status?.todo == OfflineBpTodo.check)
            Text(
              l10n.offlineBpCheckDue,
              key: const ValueKey('offline-bp-check-due'),
              style: const TextStyle(color: Colors.orange),
            ),
          if (status != null && status.todo != OfflineBpTodo.none) ...[
            const SizedBox(height: 6),
            Text(l10n.offlineBpRoundsReady(ready.clamp(0, 3)), style: style),
            if (!canCalibrate && status.todo == OfflineBpTodo.calibrate)
              Text(
                l10n.offlineBpCalibrateMissing(
                  (offlineBpCalibrationRounds - ready).clamp(1, 3),
                ),
                style: style,
              ),
          ],
          const SizedBox(height: 8),
          Text(l10n.offlineBpCalibrationInfo, style: style),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton(
                key: const ValueKey('offline-bp-calibrate'),
                onPressed: canCalibrate && !_calibrating ? _calibrate : null,
                child: Text(l10n.offlineBpCalibrate),
              ),
              OutlinedButton(
                key: const ValueKey('offline-bp-measure-now'),
                onPressed: () =>
                    openHiloMeasurement(context, const HiloMeasureNowPage()),
                child: Text(l10n.hiloMeasureNowTitle),
              ),
              OutlinedButton(
                key: const ValueKey('offline-bp-24h'),
                onPressed: () => openHiloMeasurement(
                  context,
                  const HiloAutoCalibrationPage(),
                ),
                child: Text(l10n.hiloResearchTitle),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
