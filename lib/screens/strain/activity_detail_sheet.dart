import '../../theme/fjelia_style.dart';
import '../../theme/activity_colors.dart';
import '../../providers/short_session_provider.dart';
import '../../providers/activity_history_provider.dart';
import '../../widgets/recently_deleted_sheet.dart';
import '../../l10n/l10n_ext.dart';
import '../body/gear_sheet.dart' show ActivityGearPicker;
import '../../l10n/sport_text.dart';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart' as geo;
import 'package:fjelia_views/fjelia_views.dart'
    show
        ActivityExportFormat,
        ThreadAbout,
        activityGpx,
        exportFileName,
        maxTitleLength;
import 'package:intl/intl.dart';

import '../planner/session_comments.dart';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../db/database.dart';
import '../../models/strength_workout.dart';

import 'package:fjelia_core/services/activity_decoder.dart';

import '../../widgets/app_widgets.dart';
import '../../widgets/activity_performance_chart.dart';
import '../../widgets/activity_route_map.dart';
import '../../widgets/activity_splits_card.dart';
import '../../widgets/activity_heat_card.dart';
import '../../widgets/dfa_alpha1_card.dart';
import '../../widgets/media_gallery.dart';
import '../../services/media_route.dart';
import '../../providers/media_provider.dart';
import '../../widgets/workout_hrv_card.dart';
import '../../widgets/nutrition_widgets.dart';
import '../planner/plan_overview_cards.dart';
import 'activity_share_menu.dart';
import '../strength/strength_forms.dart';
import '../strength/strength_sections.dart';
import '../activities/activities_screen.dart';
import '../../models/coach_context_card.dart';
import '../ai_coach/ai_coach_screen.dart';
import '../../providers/indoor_recording_provider.dart';
import '../../widgets/ecg_sheet.dart' show ActivityEcgCard, shareRecordingFile;
import '../../widgets/activity_blood_pressure_card.dart';

class ActivityDetailSheet extends ConsumerWidget {
  const ActivityDetailSheet({super.key, required this.activity});
  final ActivityRecord activity;
  String duration(Duration? d) => d == null
      ? '—'
      : d.inHours > 0
      ? '${d.inHours}h ${d.inMinutes % 60}m${d.inSeconds % 60 == 0 ? '' : ' ${d.inSeconds % 60}s'}'
      : '${d.inMinutes}m ${d.inSeconds % 60}s';
  Future<void> _rename(BuildContext context, WidgetRef ref) async {
    final id = activity.activityId;
    final current = await ref.read(activityNameProvider(id).future);
    if (!context.mounted) return;
    final result = await showDialog<String>(
      context: context,
      builder: (c) => _RenameDialog(name: current),
    );
    if (result == null || !context.mounted) return;
    await runUiAction(
      context,
      () => ref.read(renameActivityProvider)(id, result),
    );
  }

  Future<void> _changeSport(BuildContext context, WidgetRef ref) async {
    final id = activity.activityId;
    final current = await ref.read(activitySportProvider(id).future);
    if (current == null || !context.mounted) return;
    final result = await showDialog<String>(
      context: context,
      builder: (c) => _SportDialog(sport: current),
    );
    if (result == null || result == current.type || !context.mounted) return;
    await runUiAction(
      context,
      () => ref.read(changeActivitySportProvider)(
        id,
        result == current.original ? null : result,
      ),
    );
  }

  /// Gym mode's own time, wrong when it stayed open before or after.
  Future<void> _correctDuration(
    BuildContext context,
    WidgetRef ref,
    ({DateTime start, int seconds}) time,
  ) async {
    int? minutes(String v) {
      final n = int.tryParse(v.trim());
      return n == null || n < 1 || n > 600 ? null : n;
    }

    final end = time.start.add(Duration(seconds: time.seconds));
    final l = context.l10n;
    final values = await showStrengthFieldsDialog(
      context,
      title: l.gymCorrectDuration,
      message: l.gymCorrectDurationHint(DateFormat.Hm().format(end)),
      fields: [
        strengthDialogField(
          l.gymMinutes,
          initial: '${(time.seconds / 60).round()}',
        ),
      ],
      confirm: l.save,
      validate: (v) => minutes(v.single) == null ? l.gymMinutesRange : null,
    );
    if (values == null || !context.mounted) return;
    await runUiAction(
      context,
      () => ref.read(correctGymDurationProvider)(
        activity.activityId,
        minutes(values.single)!,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The current name and sport, also right after a change: the card above
    // the coach chat and the share card use them too.
    final shownName = ref
        .watch(activityNameProvider(this.activity.activityId))
        .valueOrNull
        ?.name;
    final shownSport = ref
        .watch(activitySportProvider(this.activity.activityId))
        .valueOrNull
        ?.type;
    final gymTime = ref
        .watch(gymWorkoutTimeProvider(this.activity.activityId))
        .valueOrNull;
    // A list hands over the summary alone; curves and route follow.
    final whole =
        this.activity.metricsJson != null || this.activity.gpxJson != null
        ? this.activity
        : ref
                  .watch(activityWithSeriesProvider(this.activity.activityId))
                  .valueOrNull ??
              this.activity;
    final activity = whole.copyWith(
      name: shownName == null || shownName.isEmpty ? null : shownName,
      type: shownSport,
      startDate: gymTime?.start,
      durationSeconds: gymTime?.seconds,
    );
    final a = decodeActivityRecord(activity);
    // Strength is chosen before any endurance metric is built: no distance,
    // pace, elevation or route for a lifting session.
    final strength = isStrengthSport(a.type);
    final running = a.type.toLowerCase().contains('run');
    final strokeSport =
        activityKind(a.type) == ActivityKind.rowing ||
        a.type == 'nordic_skiing';
    final strokeRates = strokeSport
        ? a.samples
              .map((sample) => sample.cadence)
              .whereType<double>()
              .where((rate) => rate > 0 && rate.isFinite)
              .toList()
        : const <double>[];
    final avgStrokeRate = strokeRates.isEmpty
        ? null
        : strokeRates.reduce((a, b) => a + b) / strokeRates.length;
    final km = (a.distanceMeters ?? 0) / 1000;
    final pace = km > 0 ? a.duration.inSeconds / km : null;
    final cells = <(String, String)>[
      if (strength) ...[
        (context.l10n.duration, duration(a.duration)),
        if (a.avgHeartRate != null)
          (context.l10n.avgHr, '${valueText(a.avgHeartRate)} bpm'),
        if (a.maxHeartRate != null)
          (context.l10n.maxHr, '${valueText(a.maxHeartRate)} bpm'),
        (context.l10n.trainingLoad2, valueText(activityLoad(activity), 1)),
      ] else ...[
        (context.l10n.duration, duration(a.duration)),
        (
          context.l10n.active,
          '${a.movingDuration != null && activity.movingDurationSeconds == null ? '~' : ''}${duration(a.movingDuration)}',
        ),
        (
          context.l10n.distance,
          '${valueText(a.distanceMeters == null ? null : km, 2)} km',
        ),
        (
          running ? context.l10n.avgPace : context.l10n.avgSpeed,
          running
              ? pace == null
                    ? '—'
                    : '${pace.round() ~/ 60}:${(pace.round() % 60).toString().padLeft(2, '0')} /km'
              : '${valueText(a.duration.inSeconds > 0 && km > 0 ? km * 3600 / a.duration.inSeconds : null, 1)} km/h',
        ),
        (context.l10n.avgHr, '${valueText(a.avgHeartRate)} bpm'),
        (context.l10n.maxHr, '${valueText(a.maxHeartRate)} bpm'),
        if (avgStrokeRate != null)
          (
            '${context.l10n.rowingStrokeRate} (SPM)',
            '${valueText(avgStrokeRate)} SPM',
          ),
        (context.l10n.trainingLoad2, valueText(activityLoad(activity), 1)),
        if (a.avgPower != null)
          (context.l10n.avgPower, '${valueText(a.avgPower)} W'),
        if (activity.maxSpeedMps != null)
          (
            context.l10n.maxSpeed,
            '${valueText(activity.maxSpeedMps! * 3.6, 1)} km/h',
          ),
        if (activity.calories != null)
          (context.l10n.caloriesLabel, '${valueText(activity.calories)} kcal'),
        (context.l10n.elevation2, '${valueText(a.elevationGain)} m'),
        if (a.samples.any((s) => s.elevation != null))
          (
            context.l10n.altitude,
            '${valueText(a.samples.map((s) => s.elevation).whereType<double>().reduce((a, b) => a < b ? a : b))}–${valueText(a.samples.map((s) => s.elevation).whereType<double>().reduce((a, b) => a > b ? a : b))} m',
          ),
      ],
    ];
    final route = strength
        ? const <geo.LatLng>[]
        : [for (final p in a.route) geo.LatLng(p.lat, p.lng)];
    final mediaOwner = MediaOwner.activity(activity.activityId);
    final media =
        ref.watch(mediaItemsProvider(mediaOwner)).valueOrNull ?? const [];
    final routePoints = [for (final p in a.route) (lat: p.lat, lng: p.lng)];
    final shareInfo = activityShareInfo(activity, a);
    void openMedia(int index) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => MediaViewer(
          items: media,
          initialIndex: index,
          shareInfo: shareInfo,
        ),
      ),
    );
    // Photos and videos taken along the way, where they were taken.
    final pins = <RoutePin>[
      for (final (index, item) in media.indexed)
        if (mediaRoutePoint(
              route: routePoints,
              start: a.startTime,
              durationSeconds: a.duration.inSeconds,
              latitude: item.latitude,
              longitude: item.longitude,
              takenAt: item.takenAt,
            )
            case final point?)
          RoutePin(
            point: geo.LatLng(point.lat, point.lng),
            child: MediaThumb(item: item),
            onTap: () => openMedia(index),
          ),
    ];
    return SheetPage(
      title: a.name,
      showHeader: false,
      // Every card is built once and kept. A lazy list built the charts
      // only as they scrolled near and dropped them again behind: they load
      // their data with no height at first, so the list kept ending early
      // and bouncing back.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => _changeSport(context, ref),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4FC3F7).withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      workoutSportIcon(a.type),
                      color: const Color(0xFF4FC3F7),
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // The name, renamed in place: here at the top, far from
                      // the delete button at the end of the sheet.
                      InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _rename(context, ref),
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                a.name,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Tooltip(
                              message: context.l10n.renameActivity,
                              child: Icon(
                                Icons.edit_outlined,
                                size: 16,
                                color: fjInk54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      // The sport looks like a choice: a done activity the
                      // watch saved as the wrong sport is fixed here.
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          // A standard chip with a drop-down arrow: it reads
                          // as a choice, in the theme's look.
                          ActionChip(
                            tooltip: context.l10n.changeSport,
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onPressed: () => _changeSport(context, ref),
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    activitySportLabel(context.l10n, a.type),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_drop_down_rounded,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            DateFormat.MMMd().add_Hm().format(a.startTime),
                            style: TextStyle(fontSize: 12, color: fjInk70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.shareWorkout,
                  onPressed: () => shareActivity(context, ref, activity),
                  icon: Icon(Icons.ios_share, color: fjInk70, size: 22),
                ),
                IconButton(
                  tooltip: context.l10n.close,
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: fjInk70, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 22),
            GridView.count(
              crossAxisCount: 2,
              childAspectRatio: 2.6,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final c in cells)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: duo(0xFF282828, 0xFFEEF1F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _cellIcon(context, c.$1),
                          size: 18,
                          color: _cellColor(context, c.$1),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: StatPair(c.$1, c.$2),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            if (gymTime != null && gymTime.seconds > 0)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  key: const ValueKey('gym-correct-duration'),
                  onPressed: () => _correctDuration(context, ref, gymTime),
                  icon: const Icon(Icons.timer_outlined, size: 18),
                  label: Text(context.l10n.gymCorrectDuration),
                ),
              ),
            const SizedBox(height: 16),
            ActivityNoteCard(activityId: activity.activityId),
            ActivityGearPicker(activityId: activity.activityId),
            if (strength) CompletedStrengthSection(activity: activity),
            ActivityNutritionCard(activity: activity),
            ActivityHeatCard(activityId: a.id),
            MediaGallery(owner: mediaOwner, shareInfo: shareInfo),
            if ({'ftms', 'manual_recording'}.contains(activity.source)) ...[
              OutlinedButton.icon(
                icon: const Icon(Icons.ios_share),
                label: Text(context.l10n.indoorExportFit),
                onPressed: () => runUiAction(context, () async {
                  final path = await ref
                      .read(indoorActionsProvider)
                      .exportFit(activity.activityId);
                  if (context.mounted) await shareRecordingFile(context, path);
                }),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 12),
                child: Text(
                  context.l10n.indoorFitHint,
                  style: TextStyle(fontSize: 12, color: muted),
                ),
              ),
            ],
            if (route.isNotEmpty) ...[
              Padding(
                padding: EdgeInsets.only(top: 12, bottom: 12),
                child: Text(
                  context.l10n.route,
                  style: TextStyle(
                    color: fjInk70,
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
              ),
              ActivityRouteMap(
                route: route,
                pins: pins,
                exportGpx: (buttonContext) async {
                  // fjelia-core's GPX: the route with time, elevation, heart
                  // rate, cadence and power, as on the computer.
                  final file = File(
                    '${(await getTemporaryDirectory()).path}/'
                    '${exportFileName(a, ActivityExportFormat.gpx)}',
                  );
                  await file.writeAsString(activityGpx(a));
                  if (!buttonContext.mounted) return;
                  final box = buttonContext.findRenderObject() as RenderBox?;
                  await SharePlus.instance.share(
                    ShareParams(
                      files: [XFile(file.path)],
                      sharePositionOrigin: box == null
                          ? null
                          : box.localToGlobal(Offset.zero) & box.size,
                    ),
                  );
                },
              ),
            ],
            if (a.samples.isNotEmpty && !strength)
              ActivityPerformanceChart(
                activity: a,
                showStrokeRate: strokeSport,
              ),
            if (!strength)
              ActivitySplitsCard(activity: a, source: activity.source),
            // Blood pressure on its own, below heart rate, pace and elevation.
            if ({'ftms', 'manual_recording'}.contains(activity.source))
              RecordedActivityBloodPressureCard(
                activityId: activity.activityId,
              ),
            if (a.hrZoneSeconds.isNotEmpty) ActivityZoneChart(activity: a),
            ActivityEcgCard(activityId: activity.activityId),
            if (!strength)
              DfaAlpha1Card(activityId: activity.activityId, running: running),
            WorkoutHrvCard(
              activityId: activity.activityId,
              onExplain: () => openCoachTab(
                context,
                prompt: context.l10n.explainMyHrvBeforeAnd,
                activity: activity,
                card: CoachContextCard.completed(a),
              ),
            ),
            if (activity.description?.trim().isNotEmpty ?? false)
              SectionCard(
                title: context.l10n.activityDescription,
                child: SelectableText(
                  activity.description!.trim(),
                  style: const TextStyle(height: 1.4),
                ),
              ),
            if (a.activityFeedbackPhrase != null)
              SectionCard(
                title: context.l10n.feedback,
                child: Text(a.activityFeedbackPhrase!),
              ),
            if (a.plannedWorkoutName != null)
              SectionCard(
                title: context.l10n.plannedWorkout,
                child: Text(a.plannedWorkoutName!),
              ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: BorderSide(
                        color: Colors.redAccent.withValues(alpha: .5),
                      ),
                      minimumSize: const Size(0, 44),
                    ),
                    icon: const Icon(Icons.delete_outline, size: 16),
                    label: Text(context.l10n.delete),
                    onPressed: () async {
                      if (!await confirmAction(
                        context,
                        context.l10n.deleteActivity,
                        context.l10n.removeThisActivityFromThe,
                      )) {
                        return;
                      }
                      if (!context.mounted) return;
                      await runUiAction(context, () async {
                        await deleteActivityWithUndo(context, activity);
                        if (context.mounted) Navigator.pop(context);
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: mint,
                      side: const BorderSide(color: mint),
                      minimumSize: const Size(0, 44),
                    ),
                    icon: const Icon(Icons.chat_bubble_outline, size: 18),
                    label: Text(context.l10n.chatAi),
                    onPressed: () => openCoachTab(
                      context,
                      prompt: context.l10n.howDidThisSessionGo,
                      activity: activity,
                      card: CoachContextCard.completed(a),
                    ),
                  ),
                ),
              ],
            ),
            // Talking it over with the coach, when there is one.
            SessionComments(
              about: ThreadAbout(
                kind: 'activity',
                id: activity.activityId,
                title: a.name.length > maxTitleLength
                    ? a.name.substring(0, maxTitleLength)
                    : a.name,
                day: DateFormat('yyyy-MM-dd').format(activity.startDate),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// The cell labels are translated, so the icons and colours are matched
// against the translated text rather than English literals.
IconData _cellIcon(BuildContext context, String label) {
  final l = context.l10n;
  if (label == l.duration) return Icons.timer_outlined;
  if (label == l.active) return Icons.directions_run;
  if (label == l.distance) return Icons.straighten;
  if (label == l.avgHr) return Icons.favorite_border;
  if (label == l.maxHr) return Icons.favorite;
  if (label == l.trainingLoad2 || label == l.avgPower) return Icons.bolt;
  if (label == l.elevation2) return Icons.terrain;
  if (label == l.altitude) return Icons.height;
  return Icons.speed;
}

Color _cellColor(BuildContext context, String label) {
  final l = context.l10n;
  if (label == l.avgHr || label == l.maxHr) return Colors.redAccent;
  if (label == l.elevation2 || label == l.altitude) return mint;
  if (label == l.trainingLoad2) return const Color(0xFF4FC3F7);
  return fjInk70;
}

/// The title field. Returns the new title, '' for the original, null when
/// cancelled.
class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.name});
  final ActivityName name;
  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final field = TextEditingController(text: widget.name.name);

  @override
  void dispose() {
    field.dispose();
    super.dispose();
  }

  void _save() {
    final text = field.text.trim();
    if (text.isEmpty) return;
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    final original = widget.name.original;
    return AlertDialog(
      title: Text(context.l10n.renameActivity),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: field,
            autofocus: true,
            maxLength: 80,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: context.l10n.activityTitleLabel,
            ),
            onSubmitted: (_) => _save(),
          ),
          Text(
            context.l10n.activityTitleKept,
            style: TextStyle(fontSize: 12, color: fjInk70),
          ),
          if (widget.name.edited && original != null) ...[
            const SizedBox(height: 10),
            Text(
              context.l10n.originalTitle(original),
              style: TextStyle(fontSize: 12, color: fjInk54),
            ),
            TextButton(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: () => Navigator.pop(context, ''),
              child: Text(context.l10n.useOriginalTitle),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        ValueListenableBuilder(
          valueListenable: field,
          builder: (context, value, _) => FilledButton(
            onPressed: value.text.trim().isEmpty ? null : _save,
            child: Text(context.l10n.save),
          ),
        ),
      ],
    );
  }
}

/// The athlete's reflection on the activity: how it felt, why it was
/// shorter than planned. It is the activity's own note, which the coach
/// reads. Tap to write or change it; while empty, a chip writes a first
/// line in one tap.
class ActivityNoteCard extends ConsumerWidget {
  const ActivityNoteCard({super.key, required this.activityId});
  final String activityId;

  Future<void> _edit(BuildContext context, WidgetRef ref, String? note) async {
    final controller = TextEditingController(text: note ?? '');
    final saved = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.reflectionTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          minLines: 2,
          maxLines: 6,
          maxLength: 400,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(hintText: context.l10n.reflectionPrompt),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (saved == null) return;
    await ref.read(saveActivityNoteProvider)(activityId, saved);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final note = ref.watch(activityNoteProvider(activityId)).valueOrNull;
    final has = note?.trim().isNotEmpty ?? false;
    return SectionCard(
      key: const ValueKey('activity-note'),
      title: l.reflectionTitle,
      accent: const [Color(0xFF9D7BFF), Color(0xFF3EE0FF)],
      onTap: () => _edit(context, ref, note),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            has ? note!.trim() : l.reflectionPrompt,
            style: TextStyle(height: 1.4, color: has ? fjInk : muted),
          ),
          if (!has) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final chip in [
                  l.reflectionFeltStrong,
                  l.reflectionLegsHeavy,
                  l.reflectionTired,
                  l.reflectionSleptBadly,
                  l.reflectionPain,
                  l.reflectionHeat,
                ])
                  ActionChip(
                    label: Text(chip, style: const TextStyle(fontSize: 12)),
                    visualDensity: VisualDensity.compact,
                    onPressed: () =>
                        ref.read(saveActivityNoteProvider)(activityId, chip),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Picks the sport of a done activity, e.g. indoor or virtual for a ride on
/// the trainer the watch saved as an outdoor ride.
class _SportDialog extends StatelessWidget {
  const _SportDialog({required this.sport});
  final ActivitySportChoice sport;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final original = sport.original;
    final known = activitySportChoices.expand((group) => group).toSet();
    final groups = [
      // A sport outside the list stays choosable as it is.
      if (!known.contains(sport.type)) [sport.type],
      if (original != null &&
          original != sport.type &&
          !known.contains(original))
        [original],
      ...activitySportChoices,
    ];
    Widget chip(String type) => ChoiceChip(
      label: Text(activitySportLabel(l, type)),
      selected: type == sport.type,
      showCheckmark: false,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      onSelected: (_) => Navigator.pop(context, type),
    );
    return AlertDialog(
      title: Text(l.changeSport),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final group in groups) ...[
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [for (final type in group) chip(type)],
              ),
              const SizedBox(height: 10),
            ],
            Text(
              l.activitySportKept,
              style: TextStyle(fontSize: 12, color: fjInk70),
            ),
            if (original != null && original != sport.type) ...[
              const SizedBox(height: 10),
              Text(
                l.originalTitle(activitySportLabel(l, original)),
                style: TextStyle(fontSize: 12, color: fjInk54),
              ),
              TextButton(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => Navigator.pop(context, original),
                child: Text(l.useOriginalSport),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
      ],
    );
  }
}
