import '../theme/fjelia_style.dart';
import '../l10n/l10n_ext.dart';

import 'package:flutter/material.dart';
import 'package:fjelia_ui/fjelia_ui.dart' show GlowGauge;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/day_data_provider.dart';
import '../providers/training_load_provider.dart';
import '../screens/sleep/sleep_screen.dart';
import '../screens/battery/battery_screen.dart';
import 'app_widgets.dart';

class DaySummaryCard extends ConsumerWidget {
  const DaySummaryCard({super.key, required this.openLoad});
  final VoidCallback openLoad;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(selectedDateProvider),
        s = ref.watch(dayScoresProvider(d)).valueOrNull,
        h = ref.watch(hrvForDateProvider(d)).valueOrNull;
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 20),
      child: Row(
        children: [
          Expanded(
            child: _Gauge(
              context.l10n.sleep,
              s?.sleep?.score,
              100,
              () => showAppSheet(context, const SleepScreen()),
              colors: const [Color(0xFF9D7BFF), Color(0xFF3EE0FF)],
            ),
          ),
          Expanded(
            child: _Gauge(
              context.l10n.energy,
              h?.computedEnergie,
              100,
              () => showAppSheet(context, const BatteryScreen()),
              colors: const [mint, Color(0xFFC6FF4D)],
            ),
          ),
          Expanded(
            child: _Gauge(
              context.l10n.load2,
              s?.strain.score,
              trainingLoadScale(
                s?.strain.score,
                ref.watch(trainingLoadProvider).valueOrNull?.optimalHigh,
              ),
              openLoad,
              colors: const [Color(0xFFFFB13D), Color(0xFFFF4D8D)],
              isLoad: true,
            ),
          ),
        ],
      ),
    );
  }
}

/// The shared Status ring ([GlowGauge]), tappable.
class _Gauge extends StatelessWidget {
  const _Gauge(
    this.label,
    this.value,
    this.max,
    this.tap, {
    required this.colors,
    this.isLoad = false,
  });
  final String label;
  final num? value;
  final double max;
  final VoidCallback tap;
  final List<Color> colors;

  /// The training-load gauge shows TRIMP, not a percentage.
  final bool isLoad;

  @override
  Widget build(BuildContext context) {
    final v = value;
    return InkWell(
      onTap: tap,
      borderRadius: BorderRadius.circular(16),
      child: GlowGauge(
        label: label,
        fraction: v == null ? null : v / max,
        text: valueText(v),
        unit: isLoad ? 'TRIMP' : '%',
        colors: colors,
        labelColors: [for (final c in colors) fjAccent(c)],
        trackColor: fjInk.withValues(alpha: .07),
        unitColor: muted,
      ),
    );
  }
}
