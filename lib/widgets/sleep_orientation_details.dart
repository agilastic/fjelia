import 'package:fjelia_core/models/sleep_orientation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n_ext.dart';
import '../theme/fjelia_style.dart';

String? sleepDeviceLabel(String? source) {
  if (source == null ||
      source.isEmpty ||
      source == 'unknown' ||
      source == 'mixed') {
    return null;
  }
  final value = source.toLowerCase();
  for (final entry in const {
    'garmin': 'Garmin',
    'polar': 'Polar',
    'coros': 'COROS',
    'suunto': 'Suunto',
    'whoop': 'WHOOP (Bluetooth)',
    'ownoop': 'WHOOP (Bluetooth)',
    'noop': 'WHOOP (Bluetooth)',
    'health': 'Apple Health',
  }.entries) {
    if (value.contains(entry.key)) return entry.value;
  }
  return source;
}

/// Explain provenance and evidence without presenting model states as readings.
class SleepOrientationDetails extends StatelessWidget {
  const SleepOrientationDetails({
    super.key,
    required this.orientation,
    this.deviceNeedSeconds,
  });

  final SleepOrientation orientation;
  final int? deviceNeedSeconds;

  String _hours(Duration value) =>
      '${value.inHours}:${(value.inMinutes % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final m = orientation;
    final l10n = context.l10n;
    final reason = m.issues.contains(SleepOrientationIssue.missingBedtime)
        ? l10n.sleepModelMissingTime
        : m.issues.contains(SleepOrientationIssue.sparseHistory)
        ? l10n.sleepModelSparse
        : l10n.sleepModelIncomplete;
    Widget line(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: TextStyle(fontSize: 12, color: fjMuted)),
    );
    return ExpansionTile(
      key: const PageStorageKey('sleep_orientation_details'),
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: 8),
      title: Text(
        '${l10n.sleepOwnModel} · ${_hours(m.duration)}',
        style: TextStyle(fontSize: 13, color: fjInk),
      ),
      subtitle: Text(
        m.modelled ? l10n.sleepModelAdjusted : reason,
        style: TextStyle(fontSize: 11, color: fjMuted),
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (m.evaluatedAt case final time?)
          line(
            l10n.sleepModelTime(
              DateFormat.yMMMd().add_Hm().format(time.toLocal()),
            ),
          ),
        if (m.modelled)
          line(l10n.sleepModelRange(_hours(m.lower), _hours(m.upper))),
        line(l10n.sleepModelCoverage((m.coverage * 100).round())),
        line(l10n.sleepModelCalibration(m.calibrationNights)),
        if (m.calibrationNights < 10) line(l10n.sleepModelUncalibrated),
        if (m.issues.contains(SleepOrientationIssue.sourceChanged))
          line(l10n.sleepModelSourceChanged),
        if (m.issues.contains(SleepOrientationIssue.outputLimited))
          line(l10n.sleepModelLimited),
        if (m.observedNights7 > 0)
          line(l10n.sleepModelShortNights(m.shortNights7, m.observedNights7)),
        if (deviceNeedSeconds case final seconds? when seconds > 0)
          line(
            l10n.sleepModelDeviceComparison(
              [
                ?sleepDeviceLabel(m.deviceSource),
                _hours(Duration(seconds: seconds)),
              ].join(' · '),
            ),
          ),
      ],
    );
  }
}
