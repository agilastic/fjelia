import '../../theme/fjelia_style.dart';
import '../../l10n/error_text.dart';
import '../../l10n/l10n_ext.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/strength_workout.dart';
import '../../providers/strength_provider.dart';
import '../../services/notifications/local_notification_gateway.dart';
import '../../services/strength/strength_focus.dart';
import '../../services/strength/strength_records.dart';
import '../../services/strength/strength_repository.dart';
import '../../services/strength/strength_rest_alert.dart';
import '../../theme/activity_colors.dart';

import 'package:fjelia_core/utils/decimal.dart';
import 'package:fjelia_core/utils/log.dart' as fjelia show log;
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../widgets/app_widgets.dart';
import '../../widgets/info_panel.dart';
import '../../widgets/strength_demo.dart';
import '../../widgets/strength_widgets.dart';
import 'strength_exercise_sheet.dart';
import 'strength_forms.dart';

const _tabular = [FontFeature.tabularFigures()];

String _clock(Duration d) {
  final h = d.inHours, m = d.inMinutes % 60, s = d.inSeconds % 60;
  final mm = m.toString().padLeft(h > 0 ? 2 : 1, '0');
  return '${h > 0 ? '$h:' : ''}$mm:${s.toString().padLeft(2, '0')}';
}

/// Gym mode: one set at a time, large controls, every confirmed set saved
/// at once. Rest is timed from a set's end to the next set's start and
/// stored as measured; the planned rest is only a target on screen.
class StrengthFocusScreen extends ConsumerStatefulWidget {
  const StrengthFocusScreen({
    super.key,
    required this.initial,
    required this.startedAt,
    this.sessionId,
  });
  final StrengthActivityLog initial;
  final DateTime startedAt;

  /// The planned session this workout completes when finished, if any.
  final String? sessionId;
  @override
  ConsumerState<StrengthFocusScreen> createState() => _FocusState();
}

class _FocusState extends ConsumerState<StrengthFocusScreen> {
  late StrengthActivityLog log = widget.initial;
  late List<StrengthFocusStep> order = strengthFocusOrder(log);
  late int index = strengthFocusStart(order);
  int? reps, seconds;
  double? kg;

  /// Running rest: when the last set ended, and which set it belongs to.
  DateTime? restFrom;
  String? restFor;
  bool restBuzzed = false;

  /// A set by time being held: since when, and whether its end was told.
  DateTime? workFrom;
  bool workBuzzed = false;

  /// Seconds the athlete added to or took from the running rest's target.
  int restAdjust = 0;

  /// Whether a notification may tell that rest is over; null until known.
  NotificationPermission? alertPermission;
  bool saving = false;

  /// Looking back at sets after every set was recorded.
  bool reviewing = false;
  String? error;
  Timer? ticker;

  StrengthRepository get repo => ref.read(strengthRepositoryProvider);

  /// Read once at the start: dispose still needs it, and has no ref.
  late final StrengthRestAlert restAlert;
  StrengthFocusStep get step => order[index];

  /// Earlier sessions of [e]'s exercise context, newest first; null while
  /// they load.
  List<StrengthHistoryEntry>? _earlier(
    StrengthPerformedExercise e, {
    bool watch = false,
  }) {
    final p = strengthEarlierSessionsProvider((
      contextKey: e.contextKey,
      before: widget.startedAt,
      exclude: log.activityId,
    ));
    return (watch ? ref.watch(p) : ref.read(p)).valueOrNull;
  }

  /// The set of the last session that matches [s]: the same working set by
  /// position, else that session's last one. Warm-ups have none.
  ({DateTime date, StrengthSetResult set})? _lastTime(
    StrengthFocusStep s, {
    bool watch = false,
  }) {
    if (s.set.kind == StrengthSetKind.warmup) return null;
    final last = _earlier(s.exercise, watch: watch)?.firstOrNull;
    if (last == null) return null;
    final sets = [
      for (final x in last.sets)
        if (x.status.attempted) x,
    ];
    if (sets.isEmpty) return null;
    final at = order.indexOf(s);
    final n = order
        .take(at < 0 ? 0 : at)
        .where(
          (o) =>
              o.exercise.id == s.exercise.id &&
              o.set.kind != StrengthSetKind.warmup,
        )
        .length;
    return (date: last.date, set: sets[n.clamp(0, sets.length - 1)]);
  }

  /// Today's personal records of [e], by set id.
  Map<String, Set<StrengthRecordKind>> _records(
    StrengthPerformedExercise e, {
    bool watch = false,
  }) {
    final earlier = _earlier(e, watch: watch);
    if (earlier == null) return const {};
    return strengthSessionRecords(
      [for (final h in earlier) ...h.sets],
      [
        for (final o in order)
          if (o.exercise.id == e.id) o.set,
      ],
      e.convention,
    );
  }

  String _recordText(Set<StrengthRecordKind> kinds) => [
    for (final k in StrengthRecordKind.values)
      if (kinds.contains(k))
        switch (k) {
          StrengthRecordKind.heaviest => context.l10n.strengthRecordHeaviest,
          StrengthRecordKind.oneRm => context.l10n.strengthRecordOneRm,
          StrengthRecordKind.volume => context.l10n.strengthRecordVolume,
        },
  ].join(', ');

  /// Tells when the running rest is over, also with the phone locked.
  void _scheduleRestAlert() {
    final from = restFrom, target = _restTarget;
    if (from == null || target == null) return;
    final next = order
        .where((o) => o.set.status == StrengthSetStatus.unrecorded)
        .firstOrNull;
    unawaited(
      restAlert.schedule(
        from.add(Duration(seconds: target)),
        (next ?? step).exercise.name,
      ),
    );
  }

  void _stopRest() {
    restFrom = null;
    restFor = null;
    unawaited(restAlert.cancel());
  }

  void _adjustRest(int by) {
    final from = restFrom, target = _restTarget;
    if (from == null || target == null) return;
    setState(() {
      restAdjust = (target + by).clamp(0, 3600) - (target - restAdjust);
      restBuzzed = DateTime.now().difference(from).inSeconds >= _restTarget!;
    });
    _scheduleRestAlert();
  }

  Future<void> _askForAlerts() async {
    final p = await restAlert.request();
    if (!mounted) return;
    setState(() => alertPermission = p);
    if (p.allowed) _scheduleRestAlert();
  }

  /// Today's personal records over every exercise.
  int _recordCount() =>
      log.exercises.fold(0, (n, e) => n + _records(e, watch: true).length);

  @override
  void initState() {
    super.initState();
    restAlert = ref.read(strengthRestAlertProvider);
    _load();
    restAlert.permission().then((p) {
      if (mounted) setState(() => alertPermission = p);
    });
    ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final from = restFrom;
      final planned = _restTarget;
      if (from != null &&
          planned != null &&
          !restBuzzed &&
          DateTime.now().difference(from).inSeconds >= planned) {
        restBuzzed = true;
        HapticFeedback.heavyImpact();
      }
      final work = workFrom, hold = seconds;
      if (work != null &&
          hold != null &&
          hold > 0 &&
          !workBuzzed &&
          DateTime.now().difference(work).inSeconds >= hold) {
        workBuzzed = true;
        HapticFeedback.heavyImpact();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    ticker?.cancel();
    _endWork();
    // Leaving gym mode: no rest runs on, so nothing is to be told.
    if (restFrom != null) unawaited(restAlert.cancel());
    super.dispose();
  }

  /// The planned rest after the resting set; null when none is planned.
  int? get _plannedRest => restFor == null
      ? null
      : order.where((s) => s.set.id == restFor).firstOrNull?.restAfter;

  /// What the running rest is timed against: the plan's rest, else
  /// [strengthDefaultRestSeconds], with the athlete's adjustment.
  int? get _restTarget => restFor == null
      ? null
      : ((_plannedRest ?? strengthDefaultRestSeconds) + restAdjust).clamp(
          0,
          3600,
        );

  /// Values for the current set: what was recorded, else exact targets, else
  /// the previous set of this exercise today, else the same set last time.
  /// A rep range takes today's or last time's repetitions, never a guess.
  void _load() {
    if (order.isEmpty) return;
    final s = step.set, t = step.target;
    final previous = order
        .take(index)
        .where(
          (o) => o.exercise.id == step.exercise.id && o.set.status.attempted,
        )
        .lastOrNull
        ?.set;
    if (s.status != StrengthSetStatus.unrecorded) {
      reps = s.reps;
      seconds = s.durationSeconds;
      kg = s.load?.kg;
      return;
    }
    final last = _lastTime(step)?.set;
    reps = t?.reps ?? previous?.reps ?? last?.reps;
    seconds =
        t?.durationSeconds ??
        previous?.durationSeconds ??
        last?.durationSeconds;
    kg = t?.load?.kg ?? previous?.load?.kg ?? last?.load?.kg;
    if (t?.isRange ?? false) reps = previous?.reps ?? last?.reps;
  }

  void _go(int i) => setState(() {
    _endWork();
    reviewing = true;
    index = i.clamp(0, order.length - 1);
    error = null;
    _load();
  });

  StrengthActivityLog _replace(StrengthSetResult set) => log.copyWith(
    exercises: [
      for (final e in log.exercises)
        e.copyWith(sets: [for (final s in e.sets) s.id == set.id ? set : s]),
    ],
  );

  Future<bool> _save(StrengthActivityLog next) async {
    setState(() {
      saving = true;
      error = null;
    });
    try {
      final saved = await repo.saveLog(next);
      if (!mounted) return true;
      setState(() {
        log = saved;
        order = strengthFocusOrder(saved);
        saving = false;
      });
      return true;
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          saving = false;
          error = errorText(e);
        });
      }
      return false;
    }
  }

  bool _timed(StrengthFocusStep s) =>
      s.target?.timed ??
      builtInStrengthVariant(s.exercise.variantId)?.timed ??
      false;

  void _beginWork() {
    setState(() {
      workFrom = DateTime.now();
      workBuzzed = false;
    });
    HapticFeedback.selectionClick();
    _screenOn(true);
  }

  void _endWork() {
    if (workFrom == null) return;
    workFrom = null;
    _screenOn(false);
  }

  /// The countdown has to stay in sight while both hands are busy.
  void _screenOn(bool on) => unawaited(
    (on ? WakelockPlus.enable() : WakelockPlus.disable()).catchError(
      (Object e) => fjelia.log('[Gym] screen: ${e.runtimeType}'),
    ),
  );

  /// The first open set of an exercise, else its first.
  void _goToExercise(String id) {
    final sets = order.where((o) => o.exercise.id == id);
    final open = sets
        .where((o) => o.set.status == StrengthSetStatus.unrecorded)
        .firstOrNull;
    _go(order.indexOf(open ?? sets.first));
    if (open != null) setState(() => reviewing = false);
  }

  Future<void> _record(StrengthSetStatus status) async {
    // What the clock measured counts; a tap right after the start was not
    // a set held for a second.
    final held = workFrom == null
        ? 0
        : DateTime.now().difference(workFrom!).inSeconds;
    if (held >= 3) seconds = held;
    final c = step.exercise.convention;
    final StrengthSetResult next;
    try {
      next = recordFocusSet(
        step.set,
        status,
        reps: reps,
        seconds: seconds,
        load: kg == null || !c.loadKind.hasKg
            ? null
            : step.set.load != null && (step.set.load!.kg - kg!).abs() < 1e-9
            ? step.set.load
            : StrengthLoad(kg!, unit: ref.read(massUnitProvider)),
      );
    } on StrengthValidationException catch (e) {
      setState(() => error = e.message);
      return;
    }
    // A rest still running was never ended by "Start set": its length is
    // not known, so nothing is recorded for it.
    _stopRest();
    _endWork();
    HapticFeedback.mediumImpact();
    if (!await _save(_replace(next))) return;
    final records = _records(step.exercise)[next.id];
    if (records != null && mounted) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        InfoPanel(
          key: const ValueKey('strength-record-snack'),
          content: Text(
            '🏆 ${context.l10n.strengthRecordNew(_recordText(records))}',
          ),
        ),
      );
    }
    final last = index == order.length - 1;
    var rest = false;
    if (!last && status != StrengthSetStatus.skipped) {
      restFrom = DateTime.now();
      restFor = next.id;
      restBuzzed = false;
      restAdjust = 0;
      rest = true;
    }
    final open = order.indexWhere(
      (s) => s.set.status == StrengthSetStatus.unrecorded,
    );
    if (open >= 0) {
      _go(open);
      setState(() => reviewing = false);
      if (rest) _scheduleRestAlert();
    } else {
      // Every set is recorded: the screen offers to finish.
      setState(() {
        reviewing = false;
        _stopRest();
      });
    }
  }

  Future<void> _startSet() async {
    final from = restFrom, id = restFor;
    if (from == null || id == null) return;
    final set = log.sets.where((s) => s.id == id).firstOrNull;
    setState(_stopRest);
    // After the rest the next set begins, its clock with it.
    if (_timed(step) && step.set.status == StrengthSetStatus.unrecorded) {
      _beginWork();
    }
    if (set == null) return;
    HapticFeedback.selectionClick();
    await _save(_replace(withTimedRest(set, DateTime.now().difference(from))));
  }

  Future<void> _enter(
    String label,
    String? current,
    void Function(String) apply,
  ) async {
    final values = await showStrengthFieldsDialog(
      context,
      title: label,
      fields: [strengthDialogField(label, initial: current ?? '')],
    );
    if (values != null && mounted) setState(() => apply(values.single));
  }

  Future<void> _finish() async {
    var next = log.copyWith(status: StrengthLogStatus.finished);
    final open = log.unrecordedSets;
    if (open > 0) {
      if (!await confirmAction(
        context,
        context.l10n.finishWithSetsOpen,
        context.l10n.txSetsOpen(open),
      )) {
        return;
      }
      next = next.copyWith(incompleteAcknowledged: true);
    }
    if (!mounted) return;
    var complete = false;
    if (widget.sessionId != null) {
      complete = await confirmAction(
        context,
        context.l10n.completeThePlannedWorkout,
        context.l10n.marksThePlannedSessionAs,
      );
    }
    if (!await _save(next)) return;
    _stopRest();
    try {
      await repo.finishLiveSession(
        log.activityId,
        sessionId: complete ? widget.sessionId : null,
      );
    } on Object catch (e) {
      if (mounted) setState(() => error = errorText(e));
      return;
    }
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> _discard() async {
    if (!await confirmAction(
      context,
      context.l10n.discardThisWorkout,
      context.l10n.removesTheWorkoutAndEvery,
    )) {
      return;
    }
    if (!mounted) return;
    _stopRest();
    await runUiAction(context, () async {
      await repo.discardLiveSession(log.activityId);
      if (mounted) Navigator.pop(context, true);
    });
  }

  /// Quick Start and extra work: an exercise added in the gym gets one open
  /// set and becomes the current one.
  Future<void> _addExercise() async {
    final v = await pickOrCreateStrengthVariant(
      context,
      ref,
      ref.read(massUnitProvider),
    );
    if (v == null || !mounted) return;
    final set = StrengthSetResult(id: newStrengthId('ps'));
    final next = log.copyWith(
      exercises: [
        ...log.exercises,
        StrengthPerformedExercise(
          id: newStrengthId('pe'),
          variantId: v.id,
          name: v.name,
          equipment: v.equipment,
          convention: v.convention,
          sets: [set],
        ),
      ],
    );
    if (await _save(next)) _goTo(set.id);
  }

  /// One more set of the current exercise, right after its last one.
  Future<void> _addSet() async {
    final e = step.exercise;
    final set = StrengthSetResult(id: newStrengthId('ps'));
    final next = log.copyWith(
      exercises: [
        for (final x in log.exercises)
          x.id == e.id ? x.copyWith(sets: [...x.sets, set]) : x,
      ],
    );
    if (await _save(next)) _goTo(set.id);
  }

  void _goTo(String setId) {
    final i = order.indexWhere((o) => o.set.id == setId);
    if (i < 0) return;
    _go(i);
    setState(() => reviewing = false);
  }

  Future<String?> _note(String title, String? current) async {
    final values = await showStrengthFieldsDialog(
      context,
      title: title,
      fields: [
        strengthDialogField(title, initial: current ?? '', number: false),
      ],
      confirm: context.l10n.save,
    );
    return values?.single.trim();
  }

  Future<void> _workoutNote() async {
    final v = await _note(context.l10n.workoutNote, log.notes);
    if (v == null) return;
    await _save(log.copyWith(notes: () => v.isEmpty ? null : v));
  }

  /// Today's note on the current exercise; the pinned note is separate.
  Future<void> _exerciseNote() async {
    final e = step.exercise;
    final v = await _note(context.l10n.exerciseNoteToday, e.notes);
    if (v == null) return;
    await _save(
      log.copyWith(
        exercises: [
          for (final x in log.exercises)
            x.id == e.id ? x.copyWith(notes: () => v.isEmpty ? null : v) : x,
        ],
      ),
    );
  }

  void _menu(String v) {
    switch (v) {
      case 'discard':
        _discard();
      case 'addExercise':
        _addExercise();
      case 'addSet':
        _addSet();
      case 'workoutNote':
        _workoutNote();
      case 'exerciseNote':
        _exerciseNote();
      case 'pin':
        final e = step.exercise;
        editPinnedNote(
          context,
          ref,
          variantId: e.variantId,
          exerciseName: e.name,
          current: ref
              .read(strengthExerciseNotesProvider)
              .valueOrNull?[e.variantId],
        );
    }
  }

  List<PopupMenuEntry<String>> _menuItems() {
    final l = context.l10n;
    PopupMenuItem<String> item(String v, IconData icon, String label) =>
        PopupMenuItem(
          value: v,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(icon, size: 20),
            title: Text(label),
          ),
        );
    return [
      item('addExercise', Icons.add, l.addExercise),
      if (order.isNotEmpty) ...[
        item('addSet', Icons.playlist_add, l.addSet),
        item('exerciseNote', Icons.edit_note, l.exerciseNoteToday),
        item('pin', Icons.push_pin_outlined, l.pinnedNote),
      ],
      item('workoutNote', Icons.notes, l.workoutNote),
      const PopupMenuDivider(),
      item('discard', Icons.delete_outline, l.discardWorkout),
    ];
  }

  /// The plan's note on this exercise (routine level).
  String? _plannedNote(StrengthPerformedExercise e) => log
      .baseline
      ?.plan
      .exercises
      .where((p) => p.id == e.plannedExerciseId)
      .firstOrNull
      ?.notes;

  /// The routine's own note and the workout note, above the sets.
  Widget? _notesCard() {
    final routine = log.baseline?.plan.notes;
    final workout = log.notes;
    if (routine == null && workout == null) return null;
    Widget line(IconData icon, String label, String text) => Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: strengthColor),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              semanticsLabel: '$label: $text',
              style: TextStyle(fontSize: 12, color: fjInk70),
            ),
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (routine != null)
            line(Icons.description_outlined, context.l10n.routineNote, routine),
          if (workout != null)
            line(Icons.notes, context.l10n.workoutNote, workout),
        ],
      ),
    );
  }

  Widget _stepper({
    required String label,
    required String value,
    required VoidCallback? onMinus,
    required VoidCallback? onPlus,
    required VoidCallback onTap,
  }) => Semantics(
    container: true,
    label: context.l10n.labelValue(label, value),
    child: Column(
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(fontSize: 10, color: muted, letterSpacing: .8),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              tooltip: context.l10n.lessLabel(label),
              iconSize: 28,
              onPressed: onMinus,
              icon: const Icon(Icons.remove),
            ),
            Flexible(
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(8),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 56),
                  child: Center(
                    child: Text(
                      value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        fontFeatures: _tabular,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            IconButton.filledTonal(
              tooltip: context.l10n.moreLabel(label),
              iconSize: 28,
              onPressed: onPlus,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final unit = ref.watch(massUnitProvider);
    final menu = PopupMenuButton<String>(
      tooltip: context.l10n.workoutActions,
      onSelected: _menu,
      itemBuilder: (_) => _menuItems(),
    );
    if (order.isEmpty) {
      // Quick Start, or a plan without sets: exercises come as they are done.
      return PopScope(
        canPop: !saving,
        child: SheetPage(
          title: context.l10n.gymMode,
          actions: [menu],
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
            children: [
              Icon(Icons.fitness_center, size: 44, color: strengthColor),
              const SizedBox(height: 12),
              Text(
                context.l10n.quickStartEmpty,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: fjInk70),
              ),
              ?_notesCard(),
              const SizedBox(height: 20),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: strengthColor,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(0, 56),
                ),
                onPressed: saving ? null : _addExercise,
                icon: const Icon(Icons.add),
                label: Text(
                  context.l10n.addExercise,
                  style: TextStyle(fontSize: 17),
                ),
              ),
              if (error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    error!,
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                ),
              const SizedBox(height: 8),
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
                onPressed: saving ? null : _discard,
                child: Text(context.l10n.discardWorkout),
              ),
            ],
          ),
        ),
      );
    }
    final s = step, c = s.exercise.convention;
    final lastTime = _lastTime(s, watch: true);
    final records = _records(s.exercise, watch: true);
    // Last time arrives after the set was loaded: fill an empty set once.
    if (lastTime != null &&
        s.set.status == StrengthSetStatus.unrecorded &&
        reps == null &&
        seconds == null &&
        kg == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && identical(step, s) && reps == null && kg == null) {
          setState(_load);
        }
      });
    }
    final recordCount = _recordCount();
    final step0 = ref
        .watch(strengthIncrementProvider(s.exercise.contextKey))
        .valueOrNull;
    final stepKg = step0?.kg ?? unit.toKg(unit == MassUnit.kg ? 2.5 : 5);
    final elapsed = DateTime.now().difference(widget.startedAt);
    final exerciseIds = [for (final o in order) o.exercise.id];
    final exerciseNo = exerciseIds.toSet().toList().indexOf(s.exercise.id) + 1;
    final setsOfExercise = order
        .where((o) => o.exercise.id == s.exercise.id)
        .toList();
    final setNo = setsOfExercise.indexOf(s) + 1;
    final timed = _timed(s);
    final holdOpen =
        timed &&
        restFrom == null &&
        workFrom == null &&
        s.set.status == StrengthSetStatus.unrecorded;
    final next = order
        .skip(index + 1)
        .where((o) => o.set.status == StrengthSetStatus.unrecorded)
        .firstOrNull;
    final resting = restFrom != null;
    final rest = resting ? DateTime.now().difference(restFrom!) : Duration.zero;
    final restTarget = _restTarget;
    final done = log.sets
        .where((x) => x.status != StrengthSetStatus.unrecorded)
        .length;
    final allDone = done == order.length;
    final showSet = !allDone || reviewing;
    void enterLoad() => _enter(
      context.l10n.loadName(unit.name),
      kg == null ? null : formatStrengthLoad(kg!, unit).split(' ').first,
      (v) {
        final x = parseDecimal(v);
        kg = x == null || !x.isFinite || x < 0 ? kg : unit.toKg(x);
      },
    );

    return PopScope(
      canPop: !saving,
      child: SheetPage(
        title: context.l10n.gymMode,
        actions: [
          IconButton(
            tooltip: context.l10n.finishWorkout,
            onPressed: saving ? null : _finish,
            icon: const Icon(Icons.flag_outlined),
          ),
          menu,
        ],
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
          children: [
            Row(
              children: [
                Icon(Icons.timer_outlined, size: 16, color: muted),
                const SizedBox(width: 6),
                Text(
                  _clock(elapsed),
                  style: TextStyle(color: muted, fontFeatures: _tabular),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      saving
                          ? context.l10n.saving
                          : error != null
                          ? context.l10n.couldNotSave
                          : context.l10n.txSetsRecorded(
                              '$done',
                              '${order.length}',
                            ),
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontSize: 12,
                        color: error != null ? Colors.redAccent : muted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  error!,
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
            if (exerciseIds.toSet().length > 1)
              _ExerciseStrip(
                order: order,
                current: showSet ? s.exercise.id : null,
                onTap: saving ? null : _goToExercise,
              ),
            ?_notesCard(),
            if (allDone && !reviewing) ...[
              const SizedBox(height: 28),
              Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    const Icon(Icons.check_circle, color: mint, size: 48),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.allSetsRecorded,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      [
                        '${log.sets.where((x) => x.status == StrengthSetStatus.completed).length} ${context.l10n.done.toLowerCase()}',
                        for (final st in const [
                          StrengthSetStatus.partial,
                          StrengthSetStatus.failed,
                          StrengthSetStatus.skipped,
                        ])
                          if (log.sets.any((x) => x.status == st))
                            '${log.sets.where((x) => x.status == st).length} ${st.label.toLowerCase()}',
                      ].join(' · '),
                      style: TextStyle(color: fjInk70),
                    ),
                    if (recordCount > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          '🏆 ${context.l10n.strengthRecordCount(recordCount)}',
                          key: const ValueKey('strength-record-count'),
                          style: const TextStyle(
                            color: Colors.amber,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: strengthColor,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(0, 56),
                ),
                onPressed: saving ? null : _finish,
                icon: const Icon(Icons.flag),
                label: Text(
                  context.l10n.finishWorkout,
                  style: TextStyle(fontSize: 17),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
                onPressed: () => setState(() => reviewing = true),
                child: Text(context.l10n.reviewSets),
              ),
              TextButton.icon(
                style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
                onPressed: saving ? null : _addExercise,
                icon: const Icon(Icons.add, size: 18),
                label: Text(context.l10n.addExercise),
              ),
            ],
            if (showSet) ...[
              const SizedBox(height: 14),
              Text(
                '${context.l10n.txExerciseSetOf('$exerciseNo', '$setNo', '${setsOfExercise.length}')}'
                '${s.set.kind == StrengthSetKind.working ? '' : ' · ${s.set.kind.label.toUpperCase()}'}',
                style: const TextStyle(
                  color: strengthColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: .8,
                ),
              ),
              const SizedBox(height: 4),
              Semantics(
                header: true,
                button: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => showAppSheet<void>(
                    context,
                    StrengthExerciseSheet(
                      variantId: s.exercise.variantId,
                      name: s.exercise.name,
                      equipment: s.exercise.equipment,
                      convention: c,
                      contextKey: s.exercise.contextKey,
                    ),
                  ),
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          s.exercise.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(Icons.info_outline, size: 20, color: muted),
                    ],
                  ),
                ),
              ),
              Text(
                [
                  if (s.exercise.equipment.isNotEmpty) s.exercise.equipment,
                  c.text,
                ].join(' · '),
                style: TextStyle(color: muted, fontSize: 12),
              ),
              PinnedNoteLine(variantId: s.exercise.variantId),
              for (final n in [?_plannedNote(s.exercise), ?s.exercise.notes])
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    n,
                    style: TextStyle(fontSize: 12, color: fjInk70),
                  ),
                ),
              if (StrengthExerciseDemo.has(s.exercise.variantId))
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: StrengthExerciseDemo(
                    key: ValueKey(s.exercise.variantId),
                    variantId: s.exercise.variantId,
                    name: s.exercise.name,
                    // Low enough that Done stays in sight without scrolling.
                    height: 120,
                  ),
                ),
              if (s.target != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '${context.l10n.plannedUnit(strengthTargetText(s.target!, c, unit))}'
                    '${s.target!.effort == null ? '' : ' · ${s.target!.effort!.text}'}',
                    style: TextStyle(fontSize: 15, color: fjInk70),
                  ),
                ),
              if (lastTime != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: InkWell(
                    key: const ValueKey('strength-last-time'),
                    borderRadius: BorderRadius.circular(8),
                    // Takes last time's values for this set.
                    onTap: s.set.status != StrengthSetStatus.unrecorded
                        ? null
                        : () => setState(() {
                            reps = lastTime.set.reps ?? reps;
                            seconds = lastTime.set.durationSeconds ?? seconds;
                            kg = lastTime.set.load?.kg ?? kg;
                          }),
                    child: Row(
                      children: [
                        Icon(Icons.history, size: 16, color: muted),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            context.l10n.strengthLastTime(
                              dayText(lastTime.date.toLocal()),
                              strengthResultText(lastTime.set, c, unit),
                            ),
                            style: TextStyle(fontSize: 14, color: fjInk70),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (s.set.status != StrengthSetStatus.unrecorded)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      StrengthStatusChip(s.set.status),
                      if (records[s.set.id] case final r?) ...[
                        const SizedBox(width: 8),
                        Tooltip(
                          message: _recordText(r),
                          child: Container(
                            key: const ValueKey('strength-record-chip'),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: .18),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              '🏆 ${context.l10n.strengthRecordChip}',
                              style: const TextStyle(
                                color: Colors.amber,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          strengthResultText(s.set, c, unit),
                          style: TextStyle(color: fjInk70),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 14),
              if (resting) ...[
                Semantics(
                  liveRegion: true,
                  label:
                      '${context.l10n.stepRest} ${_clock(rest)}'
                      '${restTarget == null ? '' : ' / ${formatStrengthSeconds(restTarget)}'}',
                  child: Column(
                    children: [
                      Text(
                        context.l10n.rest,
                        style: TextStyle(
                          fontSize: 11,
                          color: muted,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        _clock(rest),
                        style: TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.w800,
                          fontFeatures: _tabular,
                          color:
                              restTarget != null && rest.inSeconds >= restTarget
                              ? mint
                              : null,
                        ),
                      ),
                      if (restTarget != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              key: const ValueKey('strength-rest-less'),
                              tooltip: context.l10n.strengthRestLess,
                              onPressed: restTarget == 0
                                  ? null
                                  : () => _adjustRest(-strengthRestStepSeconds),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              _plannedRest != null && restAdjust == 0
                                  ? context.l10n.plannedResttarget(
                                      formatStrengthSeconds(restTarget),
                                    )
                                  : context.l10n.strengthRestTarget(
                                      formatStrengthSeconds(restTarget),
                                    ),
                              key: const ValueKey('strength-rest-target'),
                              style: TextStyle(color: muted),
                            ),
                            IconButton(
                              key: const ValueKey('strength-rest-more'),
                              tooltip: context.l10n.strengthRestMore,
                              onPressed: () =>
                                  _adjustRest(strengthRestStepSeconds),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      if (alertPermission ==
                          NotificationPermission.notDetermined)
                        TextButton.icon(
                          key: const ValueKey('strength-rest-notify'),
                          onPressed: _askForAlerts,
                          icon: const Icon(Icons.notifications_active_outlined),
                          label: Text(context.l10n.strengthRestNotify),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: strengthColor,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(0, 56),
                  ),
                  onPressed: saving ? null : _startSet,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(
                    context.l10n.startSet,
                    style: TextStyle(fontSize: 17),
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
                  onPressed: () => setState(_stopRest),
                  child: Text(context.l10n.txDontTimeRest),
                ),
                const SizedBox(height: 12),
              ],
              if (timed && workFrom != null)
                _WorkClock(
                  held: DateTime.now().difference(workFrom!),
                  target: seconds,
                )
              else if (timed)
                _stepper(
                  label: context.l10n.seconds,
                  value: seconds == null
                      ? '—'
                      : formatStrengthSeconds(seconds!),
                  onMinus: (seconds ?? 0) <= 0
                      ? null
                      : () => setState(
                          () => seconds = (seconds! - 5).clamp(0, 36000),
                        ),
                  onPlus: () => setState(() => seconds = (seconds ?? 0) + 5),
                  onTap: () =>
                      _enter(context.l10n.seconds, seconds?.toString(), (v) {
                        seconds = int.tryParse(v.trim());
                      }),
                )
              else
                _stepper(
                  label: c.side == StrengthSide.unilateral
                      ? context.l10n.repsPerSide
                      : context.l10n.reps,
                  value: reps?.toString() ?? '—',
                  onMinus: (reps ?? 0) <= 0
                      ? null
                      : () => setState(() => reps = reps! - 1),
                  onPlus: () => setState(
                    () => reps = reps == null
                        ? (s.target?.repMin ?? 1)
                        : reps! + 1,
                  ),
                  onTap: () => _enter(context.l10n.reps, reps?.toString(), (v) {
                    reps = int.tryParse(v.trim());
                  }),
                ),
              if (c.loadKind.hasKg) ...[
                const SizedBox(height: 10),
                _stepper(
                  label: c.loadKind == StrengthLoadKind.assisted
                      ? context.l10n.assistanceName(unit.name)
                      : context.l10n.loadName(unit.name),
                  value: kg == null
                      ? '—'
                      : formatStrengthLoad(kg!, unit).split(' ').first,
                  onMinus: kg == null || kg! - stepKg < -1e-9
                      ? null
                      : () => setState(() => kg = kg! - stepKg),
                  // No load yet: "+" asks for it rather than inventing one.
                  onPlus: kg == null
                      ? enterLoad
                      : () => setState(() => kg = kg! + stepKg),
                  onTap: enterLoad,
                ),
              ],
              const SizedBox(height: 14),
              if (holdOpen)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FilledButton.icon(
                    key: const ValueKey('strength-hold-start'),
                    style: FilledButton.styleFrom(
                      backgroundColor: strengthColor,
                      foregroundColor: Colors.black,
                      minimumSize: const Size(0, 56),
                    ),
                    onPressed: saving ? null : _beginWork,
                    icon: const Icon(Icons.timer_outlined),
                    label: Text(
                      context.l10n.startSet,
                      style: const TextStyle(fontSize: 17),
                    ),
                  ),
                ),
              if (!resting)
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    // Second to "Start set" while a clock is still to run.
                    backgroundColor: holdOpen
                        ? strengthColor.withValues(alpha: .18)
                        : strengthColor,
                    foregroundColor: holdOpen ? fjInk : Colors.black,
                    minimumSize: const Size(0, 56),
                  ),
                  onPressed: saving
                      ? null
                      : () => _record(StrengthSetStatus.completed),
                  icon: const Icon(Icons.check),
                  label: Text(
                    context.l10n.done,
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  for (final st in const [
                    StrengthSetStatus.partial,
                    StrengthSetStatus.failed,
                    StrengthSetStatus.skipped,
                  ])
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      onPressed: saving ? null : () => _record(st),
                      icon: Icon(strengthStatusStyle(st).$1, size: 18),
                      label: Text(
                        st == StrengthSetStatus.skipped
                            ? context.l10n.skip
                            : st.label,
                      ),
                    ),
                ],
              ),
            ],
            if (showSet && next != null)
              Padding(
                key: const ValueKey('strength-next'),
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    StrengthThumbnail(
                      variantId: next.exercise.variantId,
                      name: next.exercise.name,
                      size: 44,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        context.l10n.strengthRestOverBody(
                          [
                            next.exercise.name,
                            if (next.target != null)
                              strengthTargetText(
                                next.target!,
                                next.exercise.convention,
                                unit,
                              ),
                          ].join(' · '),
                        ),
                        style: TextStyle(fontSize: 13, color: fjInk70),
                      ),
                    ),
                  ],
                ),
              ),
            const Divider(height: 28),
            Row(
              children: [
                IconButton(
                  tooltip: context.l10n.previousSet,
                  onPressed: index == 0 ? null : () => _go(index - 1),
                  icon: const Icon(Icons.chevron_left),
                ),
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
                    onPressed: () async {
                      final i = await showModalBottomSheet<int>(
                        context: context,
                        builder: (_) => ListView(
                          children: [
                            for (var j = 0; j < order.length; j++)
                              ListTile(
                                selected: j == index,
                                leading: Icon(
                                  strengthStatusStyle(order[j].set.status).$1,
                                ),
                                title: Text(order[j].exercise.name),
                                subtitle: Text(
                                  order[j].set.status ==
                                              StrengthSetStatus.unrecorded &&
                                          order[j].target != null
                                      ? context.l10n.plannedUnit(
                                          strengthTargetText(
                                            order[j].target!,
                                            order[j].exercise.convention,
                                            unit,
                                          ),
                                        )
                                      : strengthResultText(
                                          order[j].set,
                                          order[j].exercise.convention,
                                          unit,
                                        ),
                                ),
                                onTap: () => Navigator.pop(context, j),
                              ),
                          ],
                        ),
                      );
                      if (i != null) _go(i);
                    },
                    child: Text(context.l10n.allSets),
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.nextSet,
                  onPressed: index >= order.length - 1
                      ? null
                      : () => _go(index + 1),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
            if (showSet) ...[
              const SizedBox(height: 8),
              OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
                onPressed: saving ? null : _finish,
                child: Text(context.l10n.finishWorkout),
              ),
            ],
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                context.l10n.everySetIsSavedAs,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The clock of a set held by time: down to its target, then on.
class _WorkClock extends StatelessWidget {
  const _WorkClock({required this.held, this.target});
  final Duration held;
  final int? target;

  @override
  Widget build(BuildContext context) {
    final goal = target ?? 0;
    final left = goal - held.inSeconds;
    final over = goal > 0 && left <= 0;
    return Semantics(
      liveRegion: over,
      child: Column(
        key: const ValueKey('strength-hold-clock'),
        children: [
          Text(
            goal == 0
                ? _clock(held)
                : over
                ? '+${_clock(Duration(seconds: -left))}'
                : _clock(Duration(seconds: left)),
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w800,
              fontFeatures: _tabular,
              color: over ? mint : null,
            ),
          ),
          if (goal > 0)
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (held.inMilliseconds / 1000 / goal).clamp(0, 1),
                minHeight: 8,
                color: over ? mint : strengthColor,
                backgroundColor: fjInk.withValues(alpha: .1),
              ),
            ),
        ],
      ),
    );
  }
}

/// Every exercise of the workout with its figure and how many of its sets
/// are recorded; a tap goes there.
class _ExerciseStrip extends StatefulWidget {
  const _ExerciseStrip({required this.order, this.current, this.onTap});
  final List<StrengthFocusStep> order;
  final String? current;
  final void Function(String exerciseId)? onTap;

  @override
  State<_ExerciseStrip> createState() => _ExerciseStripState();
}

class _ExerciseStripState extends State<_ExerciseStrip> {
  static const _width = 52.0, _gap = 8.0;
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _follow(jump: true);
  }

  @override
  void didUpdateWidget(_ExerciseStrip old) {
    super.didUpdateWidget(old);
    if (old.current != widget.current) _follow();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  List<StrengthPerformedExercise> get _exercises => [
    for (final (i, o) in widget.order.indexed)
      if (widget.order.indexWhere((x) => x.exercise.id == o.exercise.id) == i)
        o.exercise,
  ];

  /// Keeps the current exercise in sight, with the one before it.
  void _follow({bool jump = false}) {
    final at = _exercises.indexWhere((e) => e.id == widget.current);
    if (at < 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final to = ((at - 1) * (_width + _gap)).clamp(
        0.0,
        _scroll.position.maxScrollExtent,
      );
      if (jump) {
        _scroll.jumpTo(to);
      } else {
        _scroll.animateTo(
          to,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: SingleChildScrollView(
      key: const ValueKey('strength-strip'),
      controller: _scroll,
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: _gap,
        children: [for (final e in _exercises) _tile(e)],
      ),
    ),
  );

  Widget _tile(StrengthPerformedExercise e) {
    final sets = [
      for (final o in widget.order)
        if (o.exercise.id == e.id) o.set,
    ];
    final done = sets
        .where((s) => s.status != StrengthSetStatus.unrecorded)
        .length;
    final current = e.id == widget.current, all = done == sets.length;
    return Semantics(
      button: true,
      selected: current,
      label:
          '${e.name}, '
          '${context.l10n.txSetsRecorded('$done', '${sets.length}')}',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: widget.onTap == null ? null : () => widget.onTap!(e.id),
        child: SizedBox(
          width: _width,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    width: 2,
                    color: current ? strengthColor : Colors.transparent,
                  ),
                ),
                child: Opacity(
                  opacity: all && !current ? .45 : 1,
                  child: StrengthThumbnail(
                    variantId: e.variantId,
                    name: e.name,
                    size: _width - 8,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              if (all)
                const Icon(Icons.check_circle, size: 14, color: mint)
              else
                Text(
                  '$done/${sets.length}',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.3,
                    color: current ? strengthColor : muted,
                    fontFeatures: _tabular,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
