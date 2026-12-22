import '../../theme/fjelia_style.dart';
import '../../l10n/l10n_ext.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:fjelia_core/models/scores.dart';

import '../../providers/day_data_provider.dart';
import '../../widgets/app_widgets.dart';
import '../../widgets/data_gap_card.dart';
import '../../widgets/metric_detail_sheet.dart';
import '../../widgets/sleep_stages.dart';
import '../../widgets/night_curves.dart';
import '../../widgets/sleep_orientation_details.dart';

class SleepScreen extends ConsumerWidget {
  const SleepScreen({super.key});
  String hours(Duration d) =>
      '${d.inHours}:${(d.inMinutes % 60).toString().padLeft(2, '0')}';
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = ref.watch(selectedDateProvider);
    final scores = ref.watch(dayScoresProvider(day));
    return SheetPage(
      title: context.l10n.sleep,
      showBack: false,
      titleSize: 13,
      headerDivider: true,
      child: ref
          .watch(sleepDataProvider(day))
          .when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => DataError(e),
            data: (sleep) {
              final score =
                  sleep?.sleepScore?.toDouble() ??
                  scores.valueOrNull?.sleep?.score;
              final sleepScore = scores.valueOrNull?.sleep;
              final deviceNeed = sleep?.sleepNeedSeconds;
              final need =
                  sleepScore?.need ??
                  (deviceNeed != null && deviceNeed > 0
                      ? Duration(seconds: deviceNeed)
                      : null);
              final deviceEstimate = sleepScore == null
                  ? deviceNeed != null && deviceNeed > 0
                  : sleepScore.needSource == SleepNeedSource.deviceEstimate;
              final deviceLabel = sleepDeviceLabel(
                sleepScore?.orientation?.deviceSource,
              );
              final status = score == null
                  ? context.l10n.noData2
                  : score < 50
                  ? context.l10n.poorSleep
                  : score < 80
                  ? context.l10n.fairSleep
                  : context.l10n.goodSleep;
              Widget duration(String label, String value, Color color) =>
                  Expanded(
                    child: Column(
                      children: [
                        FittedBox(
                          child: Text(
                            value,
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: color.withValues(alpha: .5),
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          // One line: a long word shrinks a little rather
                          // than break in two ("SCHLAFORIENTIERU / NG").
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              label,
                              maxLines: 1,
                              style: TextStyle(
                                color: color,
                                fontSize: 10,
                                letterSpacing: .8,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
              Widget metric(
                String label,
                String value,
                IconData icon,
                Color color,
              ) => Row(
                children: [
                  Icon(icon, color: color, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          label,
                          style: TextStyle(
                            color: muted,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          value,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
              String time(DateTime? t) =>
                  t == null ? '—' : DateFormat.Hm().format(t.toLocal());
              final tip = sleep == null
                  ? null
                  : sleep.hasStages && sleep.deepPercent < 15
                  ? context.l10n.deepSleepIsBelowOptimal(
                      sleep.deepPercent.round(),
                    )
                  : context.l10n.keepAConsistentBedtimeAnd;
              return LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 42, 20, 20),
                      child: Column(
                        children: [
                          Text(
                            context.l10n.sleepPerformance,
                            style: TextStyle(
                              fontSize: 11,
                              color: muted,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            score == null ? '—' : '${score.round()}%',
                            style: TextStyle(
                              fontSize: 70,
                              fontWeight: FontWeight.w800,
                              color: fjAccent(_cyan),
                            ),
                          ),
                          Text(
                            status,
                            style: TextStyle(
                              fontSize: 14,
                              color: fjAccent(_cyan),
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 32),
                          Row(
                            children: [
                              duration(
                                context.l10n.hoursOfSleep,
                                sleep == null ? '—' : hours(sleep.totalSleep),
                                fjInk70,
                              ),
                              const SizedBox(width: 12),
                              duration(
                                deviceEstimate
                                    ? [
                                        context.l10n.sleepDeviceEstimate,
                                        ?deviceLabel,
                                      ].join(' · ')
                                    : context.l10n.sleepReference,
                                need == null ? '—' : hours(need),
                                mint,
                              ),
                            ],
                          ),
                          if (need != null) ...[
                            const SizedBox(height: 12),
                            if (!deviceEstimate &&
                                sleepScore?.orientation == null)
                              Text(
                                sleepScore?.needSource ==
                                        SleepNeedSource.historyReference
                                    ? context.l10n.sleepReferenceHistory(
                                        sleepScore!.referenceNights,
                                      )
                                    : context.l10n.sleepReferenceDefault,
                                style: TextStyle(fontSize: 11, color: muted),
                                textAlign: TextAlign.center,
                              ),
                            Text(
                              context.l10n.sleepReferenceCaution,
                              style: TextStyle(fontSize: 11, color: muted),
                              textAlign: TextAlign.center,
                            ),
                            if (sleepScore?.orientation case final orientation?)
                              SleepOrientationDetails(
                                orientation: orientation,
                                deviceNeedSeconds: deviceNeed,
                              ),
                          ],
                          const SizedBox(height: 40),
                          if (sleep != null) ...[
                            SleepStagesSection(sleep: sleep),
                            const SizedBox(height: 32),
                            // A watch without a phase timeline (COROS): the
                            // curves it measured, which the estimate is
                            // built from.
                            if ((sleep.phases.isEmpty ||
                                    sleep.phasesEstimated) &&
                                (sleep.hrvCurve.length > 1 ||
                                    sleep.stressCurve.length > 1)) ...[
                              NightCurvesSection(sleep: sleep),
                              const SizedBox(height: 32),
                            ],
                          ],
                          GridView.count(
                            crossAxisCount: 2,
                            childAspectRatio: 2,
                            mainAxisSpacing: 28,
                            crossAxisSpacing: 16,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            children: [
                              metric(
                                context.l10n.deepSleep,
                                sleep == null || !sleep.hasStages
                                    ? '—'
                                    : '${sleep.deepPercent.round()}%',
                                Icons.bedtime_outlined,
                                fjAccent(_violet),
                              ),
                              metric(
                                context.l10n.sleepRem,
                                sleep == null || !sleep.hasStages
                                    ? '—'
                                    : '${sleep.remPercent.round()}%',
                                Icons.psychology_outlined,
                                mint,
                              ),
                              metric(
                                context.l10n.sleepEfficiency,
                                sleep?.sleepStart == null ||
                                        sleep?.sleepEnd == null
                                    ? '—'
                                    : '${sleep!.efficiency.round()}%',
                                Icons.speed,
                                fjInk70,
                              ),
                              metric(
                                context.l10n.sleepFellAsleep,
                                time(sleep?.sleepStart),
                                Icons.bedtime_outlined,
                                fjAccent(_cyan),
                              ),
                              metric(
                                context.l10n.sleepWokeUp,
                                time(sleep?.sleepEnd),
                                Icons.wb_sunny_outlined,
                                fjAccent(_amber),
                              ),
                            ],
                          ),
                          const SizedBox(height: 45),
                          if (sleep == null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: DataGapCard(
                                title: context.l10n.sleepGapTitle(dayText(day)),
                                reason: context.l10n.metricGapNight,
                              ),
                            ),
                          if (tip != null)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.lightbulb_outline,
                                  color: mint,
                                  size: 22,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    tip,
                                    style: TextStyle(
                                      fontSize: 13,
                                      height: 1.5,
                                      color: fjInk70,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          TextButton(
                            onPressed: () => MetricDetailSheet.show(
                              context,
                              HealthMetric.sleep,
                            ),
                            child: Text(context.l10n.sleepHistory),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}

// The sleep pair (violet → cyan, as the sleep gauge on Status) and the
// attention amber for the morning: style.md colours, readable in both looks.
const _violet = Color(0xFF9D7BFF);
const _cyan = Color(0xFF3EE0FF);
const _amber = Color(0xFFFFB13D);
