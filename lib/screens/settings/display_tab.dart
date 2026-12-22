import '../../l10n/l10n_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/style_provider.dart';
import '../../providers/visibility_provider.dart';
import '../../widgets/app_widgets.dart';

class DisplayTab extends ConsumerWidget {
  const DisplayTab({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final health = ref.watch(healthVisibilityProvider).valueOrNull ?? {},
        load = ref.watch(loadVisibilityProvider).valueOrNull ?? {};
    return SheetPage(
      title: context.l10n.display,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionLabel(context.l10n.styleTitle),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<StyleChoice>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: StyleChoice.auto,
                        icon: const Icon(Icons.brightness_auto_outlined),
                        label: _label(context.l10n.styleAuto),
                      ),
                      ButtonSegment(
                        value: StyleChoice.dark,
                        icon: const Icon(Icons.dark_mode_outlined),
                        label: _label('DarkFjelia'),
                      ),
                      ButtonSegment(
                        value: StyleChoice.light,
                        icon: const Icon(Icons.light_mode_outlined),
                        label: _label('LightFjelia'),
                      ),
                    ],
                    selected: {
                      ref.watch(styleChoiceProvider).valueOrNull ??
                          StyleChoice.dark,
                    },
                    onSelectionChanged: (s) => runUiAction(
                      context,
                      () => ref.read(styleChoiceProvider.notifier).set(s.first),
                    ),
                  ),
                ),
                if (ref.watch(styleChoiceProvider).valueOrNull ==
                    StyleChoice.auto)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      context.l10n.styleAutoHint,
                      style: TextStyle(fontSize: 11, color: muted),
                    ),
                  ),
                SwitchListTile(
                  key: const ValueKey('home-sky'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.l10n.homeSky),
                  subtitle: Text(
                    context.l10n.homeSkyHint,
                    style: TextStyle(fontSize: 11, color: muted),
                  ),
                  value: ref.watch(homeSkyProvider).valueOrNull ?? true,
                  onChanged: (v) => runUiAction(
                    context,
                    () => ref.read(homeSkyProvider.notifier).set(v),
                  ),
                ),
              ],
            ),
          ),
          SectionLabel(context.l10n.healthPage),
          SectionCard(
            child: Column(
              children: [
                for (final e in healthItemLabels.entries)
                  Row(
                    children: [
                      Expanded(
                        child: ListTile(
                          dense: true,
                          title: Text(
                            _visibilityLabel(context, e.key, e.value),
                          ),
                          onTap: e.key == 'health_monitor'
                              ? () => showAppSheet(
                                  context,
                                  const _MonitorVisibility(),
                                )
                              : null,
                        ),
                      ),
                      Switch(
                        value: health[e.key] ?? true,
                        onChanged: (_) => runUiAction(
                          context,
                          () => ref
                              .read(healthVisibilityProvider.notifier)
                              .toggle(e.key),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          SectionLabel(context.l10n.loadPage),
          SectionCard(
            child: Column(
              children: [
                for (final e in loadItemLabels.entries)
                  SwitchListTile(
                    dense: true,
                    title: Text(_visibilityLabel(context, e.key, e.value)),
                    value: load[e.key] ?? true,
                    onChanged: (_) => runUiAction(
                      context,
                      () => ref
                          .read(loadVisibilityProvider.notifier)
                          .toggle(e.key),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // On narrow phones the label shrinks instead of breaking mid-word.
  static Widget _label(String text) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(text, maxLines: 1, softWrap: false),
  );
}

class _MonitorVisibility extends ConsumerWidget {
  const _MonitorVisibility();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vis = ref.watch(healthMonitorVisibilityProvider).valueOrNull ?? {};
    return SheetPage(
      title: context.l10n.healthMonitor,
      child: ListView(
        children: [
          for (final e in healthMonitorItemLabels.entries)
            SwitchListTile(
              title: Text(_visibilityLabel(context, e.key, e.value)),
              value: vis[e.key] ?? true,
              onChanged: (_) => runUiAction(
                context,
                () => ref
                    .read(healthMonitorVisibilityProvider.notifier)
                    .toggle(e.key),
              ),
            ),
        ],
      ),
    );
  }
}

/// Card names are stored by key; the English label in the provider is the
/// fallback for a key without a translation.
String _visibilityLabel(BuildContext context, String key, String fallback) {
  final l10n = context.l10n;
  return switch (key) {
    'health_monitor' => l10n.healthMonitor,
    'hr_timeline' => l10n.hrTimeline,
    'grip_strength' => l10n.gripStrength,
    'body_composition' => l10n.bodyComposition,
    'bio_age' => l10n.biologicalAge,
    'heat_acclimation' => l10n.heatAcclimation,
    'day_load' => l10n.dayTrainingLoad,
    'weekday_load' => l10n.weekdayComparison,
    'weekly_load' => l10n.weeklyTrainingLoad,
    'sport_stats' => l10n.statsTitle,
    'gear' => l10n.gearTitle,
    'diary' => l10n.diaryTitle,
    'zone_polarization' => l10n.zonePolarization,
    'power_curve' => l10n.bestPowerRide,
    'elevation' => l10n.elevationOverview,
    'strain' => l10n.trainingMonitor,
    'form' => l10n.formAtlCtlTsb,
    'plan_banner' => l10n.trainingPlanProgress,
    'rhr' => l10n.rhrSleep,
    'hrv' => l10n.hrvSleep,
    'spo2' => l10n.spo2Sleep,
    'resp' => l10n.respRate,
    'stress' => l10n.stress,
    'skin_temp' => l10n.skinTemp,
    'steps' => l10n.steps,
    'sleep' => l10n.tonightsSleep,
    'blood_pressure' => l10n.typeBloodPressure,
    _ => fallback,
  };
}
