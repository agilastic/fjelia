import 'package:flutter/material.dart';

import '../../l10n/l10n_ext.dart';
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

/// The measurements with pod and cuff that calibrate the offline estimate.
/// Calibrating needs no one to ask for it: the first one, one after a 24 h
/// measurement, at expiry and after a drifted check are made by themselves
/// ([offlineBpAutoCalibrate]).
class OfflineBpCalibrationCard extends StatelessWidget {
  const OfflineBpCalibrationCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SectionCard(
      key: const ValueKey('offline-bp-calibration'),
      title: l10n.offlineBpCalibrationTitle,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          OutlinedButton(
            key: const ValueKey('offline-bp-measure-now'),
            onPressed: () =>
                openHiloMeasurement(context, const HiloMeasureNowPage()),
            child: Text(l10n.hiloMeasureNowTitle),
          ),
          OutlinedButton(
            key: const ValueKey('offline-bp-24h'),
            onPressed: () =>
                openHiloMeasurement(context, const HiloAutoCalibrationPage()),
            child: Text(l10n.hiloResearchTitle),
          ),
        ],
      ),
    );
  }
}
