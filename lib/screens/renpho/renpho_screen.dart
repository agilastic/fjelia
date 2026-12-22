import '../../theme/fjelia_style.dart';
import '../../l10n/l10n_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:fjelia_core/models/waist_ratios.dart';
import '../../providers/body_measurements_provider.dart';
import '../../providers/user_profile_provider.dart';
import '../../providers/waist_provider.dart';
import '../../widgets/app_widgets.dart';
import '../../l10n/metric_text.dart';
import '../../widgets/metric_card.dart';
import '../../widgets/metric_detail_sheet.dart';
import '../../widgets/waist_sheet.dart';

class RenphoScreen extends ConsumerWidget {
  const RenphoScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => SheetPage(
    title: context.l10n.bodyScale,
    showHeader: false,
    child: ref
        .watch(latestBodyMeasurementProvider)
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => DataError(e),
          data: (r) {
            // The waist history first; the profile only when nothing is
            // measured yet.
            final profile = ref.watch(userProfileProvider).valueOrNull;
            final waist =
                ref
                    .watch(waistMeasurementsProvider)
                    .valueOrNull
                    ?.lastOrNull
                    ?.waistCm ??
                profile?.waistCm;
            final whtr = waistToHeight(waist, profile?.heightCm);
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SectionCard(
                  title: context.l10n.bodyScale,
                  onTap: () =>
                      MetricDetailSheet.show(context, HealthMetric.weight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: valueText(r?.weight, 1),
                              style: TextStyle(fontSize: 36, color: fjInk),
                            ),
                            TextSpan(
                              text: ' kg',
                              style: TextStyle(fontSize: 12, color: muted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        r == null
                            ? context.l10n.noMeasurementsYet
                            : context.l10n.latestReadingAtTimestamp(
                                DateFormat.yMd().add_Hm().format(r.timestamp),
                              ),
                        style: TextStyle(color: muted, fontSize: 11),
                      ),
                      const Divider(),
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        children: [
                          StatPair('BMI', valueText(r?.bmi, 1)),
                          StatPair(
                            context.l10n.bodyFat,
                            '${valueText(r?.bodyFat, 1)}%',
                          ),
                          StatPair(
                            context.l10n.date,
                            r == null
                                ? '—'
                                : DateFormat.yMd().format(r.timestamp),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SectionCard(
                  title: context.l10n.bodyComposition,
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 1.7,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 28,
                    mainAxisSpacing: 8,
                    children: [
                      for (final pair in <(HealthMetric, double?)>[
                        (HealthMetric.bodyFat, r?.bodyFat),
                        (HealthMetric.muscle, r?.muscleMass),
                        (HealthMetric.water, r?.bodyWater),
                        (HealthMetric.protein, r?.protein),
                        (HealthMetric.visceralFat, r?.visceralFat),
                        (HealthMetric.bmr, r?.bmr),
                        (HealthMetric.bone, r?.boneMass),
                        (HealthMetric.bmi, r?.bmi),
                        (HealthMetric.waist, waist),
                      ])
                        MetricCard(
                          // In the app's language, each with its own icon
                          // and colour, as the Health Monitor's tiles.
                          label: healthMetricLabel(context.l10n, pair.$1),
                          value: valueText(pair.$2, 1),
                          unit: pair.$1.unit,
                          color: fjInk,
                          icon: _bodyIcon(pair.$1),
                          accent: _bodyAccent(pair.$1),
                          onTap: pair.$1 == HealthMetric.waist
                              ? () => showAppSheet(context, const WaistSheet())
                              : () => MetricDetailSheet.show(context, pair.$1),
                        ),
                      MetricCard(
                        label: 'WHtR',
                        icon: Icons.straighten,
                        accent: const Color(0xFF6FA8FF),
                        value: valueText(whtr, 2),
                        color: whtr == null
                            ? fjInk
                            : waistRiskColor(whtrRisk(whtr)),
                        onTap: () => showAppSheet(context, const WaistSheet()),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
  );
}

/// The body tiles' icons, one per value.
IconData _bodyIcon(HealthMetric m) => switch (m) {
  HealthMetric.bodyFat => Icons.water_drop_outlined,
  HealthMetric.muscle => Icons.fitness_center,
  HealthMetric.water => Icons.opacity,
  HealthMetric.protein => Icons.egg_outlined,
  HealthMetric.visceralFat => Icons.adjust,
  HealthMetric.bmr => Icons.local_fire_department_outlined,
  HealthMetric.bone => Icons.accessibility_new,
  HealthMetric.bmi => Icons.monitor_weight_outlined,
  HealthMetric.waist => Icons.straighten,
  _ => Icons.favorite_border,
};

/// The body tiles' colours, as the Health Monitor's.
Color _bodyAccent(HealthMetric m) => switch (m) {
  HealthMetric.bodyFat => const Color(0xFFFFB13D),
  HealthMetric.muscle => const Color(0xFFFF5A7A),
  HealthMetric.water => const Color(0xFF3EE0FF),
  HealthMetric.protein => const Color(0xFFC6FF4D),
  HealthMetric.visceralFat => const Color(0xFFFF8A4D),
  HealthMetric.bmr => const Color(0xFFFF7AD9),
  HealthMetric.bone => const Color(0xFF9D7BFF),
  HealthMetric.bmi => mint,
  _ => const Color(0xFF6FA8FF),
};
