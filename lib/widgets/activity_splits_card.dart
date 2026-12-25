import 'dart:math' as math;

import 'package:fjelia_core/models/garmin_data.dart' show GarminActivity;
import 'package:fjelia_core/models/indoor_recording.dart' show RecordedLap;
import 'package:fjelia_core/services/activity_splits.dart';
import 'package:fjelia_core/utils/target_time.dart'
    show formatPace, formatTargetTime;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart';
import '../providers/indoor_recording_provider.dart' show recordedLapsProvider;
import '../theme/activity_colors.dart';
import '../theme/fjelia_style.dart';
import 'app_widgets.dart';

/// The kilometre times of a run, walk or ride from its samples, and the laps
/// taken while Fjelia recorded it. Nothing without either.
class ActivitySplitsCard extends ConsumerWidget {
  const ActivitySplitsCard({super.key, required this.activity, this.source});
  final GarminActivity activity;
  final String? source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kind = activityKind(activity.type);
    final cycling = kind == ActivityKind.cycling;
    final onFoot =
        kind == ActivityKind.running ||
        kind == ActivityKind.walking ||
        kind == ActivityKind.hiking;
    final laps = {'ftms', 'manual_recording'}.contains(source)
        ? ref.watch(recordedLapsProvider(activity.id)).valueOrNull ?? const []
        : const <RecordedLap>[];
    return ActivitySplitsView(
      splits: onFoot || cycling
          ? activitySplits(
              splitPointsOfActivity(activity.samples),
              every: cycling ? 5000 : 1000,
            )
          : const [],
      laps: laps,
      speed: cycling,
    );
  }
}

class ActivitySplitsView extends StatelessWidget {
  const ActivitySplitsView({
    super.key,
    required this.splits,
    this.laps = const [],
    this.speed = false,
  });
  final List<ActivitySplit> splits;
  final List<RecordedLap> laps;

  /// km/h instead of the time per kilometre.
  final bool speed;

  String _figure(double secondsPerKm) => speed
      ? '${(3600 / secondsPerKm).fixed(1)} km/h'
      : formatPace(secondsPerKm);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // A single one is the whole activity, which stands above already.
    final shown = splits.length > 1 ? splits : const <ActivitySplit>[];
    // Automatic laps as long as the splits would be the same table twice.
    final same =
        shown.isNotEmpty &&
        laps.length > 1 &&
        laps
            .take(laps.length - 1)
            .every(
              (lap) => lap.auto && (lap.meters - shown.first.meters).abs() < 1,
            );
    final own = same ? const <RecordedLap>[] : laps;
    if (shown.isEmpty && own.isEmpty) return const SizedBox.shrink();
    final fastest = [for (final s in shown) s.secondsPerKm]
        .fold(double.infinity, math.min);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (shown.isNotEmpty)
          SectionCard(
            key: const ValueKey('activity-splits'),
            title: l.splitsTitle,
            accent: const [mint, Color(0xFF38BDF8)],
            child: Column(
              children: [
                for (final s in shown)
                  _SplitRow(
                    // Where it ends: 1, 2, 3 …, the rest as 3.4.
                    label: _end(shown, s.index),
                    share: fastest / s.secondsPerKm,
                    figure: _figure(s.secondsPerKm),
                    heartRate: s.heartRate,
                    climb: s.climb,
                  ),
              ],
            ),
          ),
        if (own.isNotEmpty)
          SectionCard(
            key: const ValueKey('activity-laps'),
            title: l.lapsTitle,
            accent: const [Color(0xFF38BDF8), Color(0xFF9D7BFF)],
            child: Column(
              children: [
                for (final lap in own)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        SizedBox(width: 34, child: Text('${lap.index + 1}')),
                        Expanded(
                          child: Text(formatTargetTime(lap.seconds.round())),
                        ),
                        Expanded(
                          child: Text(
                            lap.meters > 0
                                ? '${(lap.meters / 1000).fixed(2)} km'
                                : '–',
                          ),
                        ),
                        Text(
                          lap.meters >= 50 && lap.seconds > 0
                              ? _figure(lap.seconds / lap.meters * 1000)
                              : '–',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  static String _end(List<ActivitySplit> splits, int index) {
    final km =
        splits.take(index + 1).fold(0.0, (sum, s) => sum + s.meters) / 1000;
    return (km - km.round()).abs() < .02 ? '${km.round()}' : km.fixed(1);
  }
}

class _SplitRow extends StatelessWidget {
  const _SplitRow({
    required this.label,
    required this.share,
    required this.figure,
    this.heartRate,
    this.climb,
  });
  final String label, figure;

  /// Of the fastest split, for the bar.
  final double share;
  final double? heartRate, climb;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        SizedBox(width: 38, child: Text(label)),
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: share.isFinite ? share.clamp(.05, 1) : .05,
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  color: fjAccent(mint).withValues(alpha: .7),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 78,
          child: Text(
            figure,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        SizedBox(
          width: 44,
          child: Text(
            heartRate == null ? '' : '${heartRate!.round()}',
            textAlign: TextAlign.end,
            style: const TextStyle(color: Color(0xFFFF5C7A), fontSize: 12),
          ),
        ),
        SizedBox(
          width: 46,
          child: Text(
            climb == null
                ? ''
                : '${climb! >= .5 ? '+' : ''}${climb!.round()} m',
            textAlign: TextAlign.end,
            style: TextStyle(color: muted, fontSize: 12),
          ),
        ),
      ],
    ),
  );
}
