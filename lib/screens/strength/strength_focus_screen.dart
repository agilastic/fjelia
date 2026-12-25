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

/// Gym mode, one set at a time, in the order things happen: before a set its
/// goal and the weight; after it, while the rest runs, what was done. Every
/// change is saved. Rest is timed from a set's end to the next set's start
/// and stored as measured; the planned rest is only a target on screen.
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

  /// When the first set started; null until then. Opening gym mode to look
  /// at the plan is not training yet.
  late DateTime? began =
      log.sets.any((s) => s.status != StrengthSetStatus.unrecorded)
      ? widget.startedAt
      : null;

  /// The set on screen was just done: its values are asked for now.
  bool entering = false;

  /// A changed value still to be saved: a tap on "+" is not a save each.
  Timer? editing;
  bool closed = false;

  /// Saves run one after the other.
  Future<void> _saves = Future.value();

  /// Moves the clocks each second, without building the whole screen.
  final tick = ValueNotifier(0);

  /// Looking back at sets after every set was recorded.
  bool reviewing = false;
  String? error;

  /// What the set just done still lacks.
  String? ask;
  Timer? ticker;

  /// Read once at the start, as [restAlert].
  late final StrengthRepository repo;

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
    repo = ref.read(strengthRepositoryProvider);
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
      tick.value++;
    });
  }

  @override
  void dispose() {
    closed = true;
    ticker?.cancel();
    tick.dispose();
    _endWork();
    // Leaving gym mode: no rest runs on, so nothing is to be told.
    if (restFrom != null) unawaited(restAlert.cancel());
    super.dispose();
    // The last value changed, when closed right after it.
    unawaited(_flush());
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

  void _go(int i) {
    unawaited(_flush());
    setState(() {
      _endWork();
      reviewing = true;
      entering = false;
      index = i.clamp(0, order.length - 1);
      error = ask = null;
      _load();
    });
  }

  StrengthActivityLog _replace(StrengthSetResult set) => log.copyWith(
    exercises: [
      for (final e in log.exercises)
        e.copyWith(sets: [for (final s in e.sets) s.id == set.id ? set : s]),
    ],
  );

  /// [next] is on screen at once; a failed save is told, and the next one
  /// writes everything again.
  Future<bool> _save(StrengthActivityLog next) {
    editing?.cancel();
    editing = null;
    log = next;
    order = strengthFocusOrder(next);
    // Still [mounted] while it is being disposed of.
    if (!closed) {
      setState(() {
        saving = true;
        error = null;
      });
    }
    final done = _saves.then((_) => _write());
    _saves = done;
    return done;
  }

  Future<bool> _write() async {
    try {
      final saved = await repo.saveLog(log);
      // Values may have changed meanwhile; they are saved next.
      log = log.copyWith(revision: saved.revision);
      order = strengthFocusOrder(log);
      if (mounted) setState(() => saving = false);
      return true;
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          saving = false;
          error = errorText(e);
        });
      } else {
        fjelia.log('[Gym] last change not saved: ${e.runtimeType}');
      }
      return false;
    }
  }

  /// Saves a value changed a moment ago.
  Future<void> _flush() async {
    if (editing != null) await _save(log);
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

  /// "Start set 1": the workout's time runs from here.
  Future<void> _begin() async {
    if (began != null) return;
    final now = DateTime.now();
    setState(() => began = now);
    try {
      await repo.beginLiveSession(log.activityId, now);
    } on Object catch (e) {
      if (mounted) setState(() => error = errorText(e));
    }
  }

  int get _firstOpen =>
      order.indexWhere((s) => s.set.status == StrengthSetStatus.unrecorded);

  /// The set "Start" leads to: the one on screen while it is still to do,
  /// else the first open one. -1 when nothing is left.
  int get _upNext {
    if (!entering && step.set.status == StrengthSetStatus.unrecorded) {
      return index;
    }
    return order.indexWhere(
      (s) =>
          s.set.status == StrengthSetStatus.unrecorded &&
          s.set.id != step.set.id,
    );
  }

  /// The values on screen as the set's result; null while they do not say
  /// enough yet. No repetition done is a failed set, not a completed one.
  StrengthSetResult? _result([StrengthSetStatus? status]) {
    final set = step.set, c = step.exercise.convention;
    final none = reps == 0 && seconds == null;
    final as =
        status ??
        (none
            ? StrengthSetStatus.failed
            : switch (set.status) {
                StrengthSetStatus.partial => StrengthSetStatus.partial,
                StrengthSetStatus.failed when set.reps != 0 =>
                  StrengthSetStatus.failed,
                _ => StrengthSetStatus.completed,
              });
    try {
      return recordFocusSet(
        set,
        as,
        reps: reps,
        seconds: seconds,
        load: kg == null || !c.loadKind.hasKg
            ? null
            : set.load != null && (set.load!.kg - kg!).abs() < 1e-9
            ? set.load
            : StrengthLoad(kg!, unit: ref.read(massUnitProvider)),
      );
    } on StrengthValidationException {
      return null;
    }
  }

  /// A value was changed. After the set it is written down; before, it is
  /// only what is planned to be lifted.
  void _change(VoidCallback apply) {
    setState(() {
      apply();
      error = ask = null;
      if (!entering && step.set.status == StrengthSetStatus.unrecorded) return;
      final next = _result();
      if (next == null) return;
      log = _replace(next);
      order = strengthFocusOrder(log);
      editing?.cancel();
      editing = Timer(
        const Duration(milliseconds: 600),
        () => unawaited(_flush()),
      );
    });
  }

  /// The set is over: the rest runs, and what was done can be put right
  /// meanwhile.
  Future<void> _setDone() async {
    // What the clock measured counts; a tap right after the start was not
    // a set held for a second.
    final now = DateTime.now();
    final held = workFrom == null ? 0 : now.difference(workFrom!).inSeconds;
    if (held >= 3) seconds = held;
    final next = _result(reps == 0 ? null : StrengthSetStatus.completed);
    HapticFeedback.mediumImpact();
    setState(() {
      _stopRest();
      _endWork();
      entering = true;
      reviewing = true;
      error = null;
      if (_upNext >= 0) {
        restFrom = now;
        restFor = step.set.id;
        restBuzzed = false;
        restAdjust = 0;
      }
    });
    if (restFrom != null) _scheduleRestAlert();
    unawaited(_begin());
    if (next != null) await _save(_replace(next));
  }

  Future<void> _skip() async {
    setState(_stopRest);
    _endWork();
    HapticFeedback.mediumImpact();
    await _save(_replace(recordFocusSet(step.set, StrengthSetStatus.skipped)));
    if (!mounted) return;
    final open = _firstOpen;
    if (open >= 0) _go(open);
    // Every set is recorded: the screen offers to finish.
    setState(() => reviewing = false);
  }

  /// A just finished set still without its repetitions; says so.
  bool _missing() {
    if (!entering || step.set.status != StrengthSetStatus.unrecorded) {
      return false;
    }
    setState(
      () => ask = _timed(step)
          ? context.l10n.enterHowLongTheSet
          : context.l10n.enterTheRepetitionsDone,
    );
    return true;
  }

  /// Ends the rest, if one runs, and goes to the next set; a set by time
  /// starts its clock with it.
  Future<void> _startSet() async {
    if (_missing()) return;
    final to = _upNext, from = restFrom;
    if (to < 0) return;
    final rested = from == null ? null : DateTime.now().difference(from);
    final set = log.sets.where((s) => s.id == restFor).firstOrNull;
    HapticFeedback.selectionClick();
    unawaited(_begin());
    // Longer than that something else was done in between.
    if (set != null &&
        rested != null &&
        rested < const Duration(minutes: 30) &&
        set.status.attempted) {
      unawaited(_save(_replace(withTimedRest(set, rested))));
    }
    setState(_stopRest);
    _go(to);
    setState(() => reviewing = false);
    if (_timed(step)) _beginWork();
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
    if (values != null && mounted) _change(() => apply(values.single));
  }

  Future<void> _finish() async {
    if (_missing()) return;
    // Left open after the last set: the workout ended with that one.
    final last = await repo.lastSavedAt(log.activityId);
    await _flush();
    if (!mounted) return;
    final before = log.status;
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
    if (began == null) await _begin();
    if (!await _save(next)) {
      log = log.copyWith(status: before);
      return;
    }
    _stopRest();
    final now = DateTime.now();
    try {
      await repo.finishLiveSession(
        log.activityId,
        now:
            last != null &&
                last.isAfter(began!) &&
                now.difference(last) > const Duration(minutes: 20)
            ? last
            : now,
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

  /// Partial or failed, for a set the numbers alone do not tell.
  void _mark(StrengthSetStatus status) {
    final next = _result(status);
    if (next != null) unawaited(_save(_replace(next)));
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
      case 'partial':
        _mark(StrengthSetStatus.partial);
      case 'failed':
        _mark(StrengthSetStatus.failed);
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
        if (step.set.status.attempted)
          for (final st in const [
            StrengthSetStatus.partial,
            StrengthSetStatus.failed,
          ])
            item(
              st.name,
              strengthStatusStyle(st).$1,
              l.labelValue(l.setLabel, st.label),
            ),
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

  Widget _ticking(Widget Function() build) => ValueListenableBuilder(
    valueListenable: tick,
    builder: (_, _, _) => build(),
  );

  Widget _mainButton(
    IconData icon,
    String label,
    VoidCallback onPressed, {
    Key? key,
  }) => FilledButton.icon(
    key: key,
    style: FilledButton.styleFrom(
      backgroundColor: strengthColor,
      foregroundColor: Colors.black,
      minimumSize: const Size(0, 56),
    ),
    onPressed: onPressed,
    icon: Icon(icon),
    label: Text(
      label,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 17),
    ),
  );

  /// Before a set: how it goes, its goal, and what was lifted last time.
  List<Widget> _before(
    StrengthFocusStep s,
    MassUnit unit,
    ({DateTime date, StrengthSetResult set})? lastTime,
  ) {
    final c = s.exercise.convention;
    return [
      if (StrengthExerciseDemo.has(s.exercise.variantId))
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: StrengthExerciseDemo(
            key: ValueKey(s.exercise.variantId),
            variantId: s.exercise.variantId,
            name: s.exercise.name,
            // Low enough that the button stays in sight without scrolling.
            height: 110,
          ),
        ),
      if (s.target != null)
        Text(
          '${context.l10n.gymGoal(strengthTargetText(s.target!, c, unit))}'
          '${s.target!.effort == null ? '' : ' · ${s.target!.effort!.text}'}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      if (lastTime != null)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: InkWell(
            key: const ValueKey('strength-last-time'),
            borderRadius: BorderRadius.circular(8),
            // Takes last time's values for this set.
            onTap: () => setState(() {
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
      const SizedBox(height: 12),
    ];
  }

  /// After a set: the question its numbers answer, and a record if it was
  /// one.
  List<Widget> _after(
    StrengthFocusStep s,
    String setNo,
    Set<StrengthRecordKind>? record,
  ) => [
    Text(
      context.l10n.gymWhatDone(setNo),
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
    ),
    if (const {
      StrengthSetStatus.partial,
      StrengthSetStatus.failed,
      StrengthSetStatus.skipped,
    }.contains(s.set.status))
      Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Center(child: StrengthStatusChip(s.set.status)),
      ),
    if (record != null)
      Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(
          '🏆 ${context.l10n.strengthRecordNew(_recordText(record))}',
          key: const ValueKey('strength-record-chip'),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    const SizedBox(height: 12),
  ];

  /// The running rest: its clock beside its target.
  Widget _rest() {
    final target = _restTarget;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            context.l10n.rest,
            style: TextStyle(fontSize: 11, color: muted, letterSpacing: 1),
          ),
          _ticking(() {
            final rest = DateTime.now().difference(restFrom!);
            return Semantics(
              label: '${context.l10n.stepRest} ${_clock(rest)}',
              excludeSemantics: true,
              child: Text(
                _clock(rest),
                style: TextStyle(
                  fontSize: 40,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                  fontFeatures: _tabular,
                  color: target != null && rest.inSeconds >= target
                      ? mint
                      : null,
                ),
              ),
            );
          }),
          if (target != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  key: const ValueKey('strength-rest-less'),
                  tooltip: context.l10n.strengthRestLess,
                  onPressed: target == 0
                      ? null
                      : () => _adjustRest(-strengthRestStepSeconds),
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text(
                  _plannedRest != null && restAdjust == 0
                      ? context.l10n.plannedResttarget(
                          formatStrengthSeconds(target),
                        )
                      : context.l10n.strengthRestTarget(
                          formatStrengthSeconds(target),
                        ),
                  key: const ValueKey('strength-rest-target'),
                  style: TextStyle(color: muted),
                ),
                IconButton(
                  key: const ValueKey('strength-rest-more'),
                  tooltip: context.l10n.strengthRestMore,
                  onPressed: () => _adjustRest(strengthRestStepSeconds),
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          if (alertPermission == NotificationPermission.notDetermined)
            TextButton.icon(
              key: const ValueKey('strength-rest-notify'),
              onPressed: _askForAlerts,
              icon: const Icon(Icons.notifications_active_outlined),
              label: Text(context.l10n.strengthRestNotify),
            ),
        ],
      ),
    );
  }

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
    final exerciseIds = {for (final o in order) o.exercise.id}.toList();
    final setsOfExercise = [
      for (final o in order)
        if (o.exercise.id == s.exercise.id) o,
    ];
    final setNo = '${setsOfExercise.indexOf(s) + 1}';
    final timed = _timed(s);
    final open = !entering && s.set.status == StrengthSetStatus.unrecorded;
    final next = order
        .where(
          (o) =>
              o.set.status == StrengthSetStatus.unrecorded &&
              o.set.id != s.set.id,
        )
        .firstOrNull;
    final resting = restFrom != null;
    final toStart = _upNext < 0 ? null : order[_upNext];
    // Before a set, "Start" while something runs up to it: the workout's
    // own start, a rest, or the clock of a set by time.
    final starts =
        !open || began == null || resting || (timed && workFrom == null);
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
                if (began == null)
                  Expanded(
                    flex: 3,
                    child: Text(
                      context.l10n.gymClockWaits,
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  )
                else
                  _ticking(
                    () => Text(
                      _clock(DateTime.now().difference(began!)),
                      style: TextStyle(color: muted, fontFeatures: _tabular),
                    ),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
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
            if (exerciseIds.length > 1)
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
                context.l10n.gymExerciseOf(
                  '${exerciseIds.indexOf(s.exercise.id) + 1}',
                  '${exerciseIds.length}',
                ),
                style: const TextStyle(
                  color: strengthColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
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
              const SizedBox(height: 12),
              _SetTiles(
                sets: setsOfExercise,
                current: s.set.id,
                unit: unit,
                records: records.keys.toSet(),
                onTap: (id) {
                  if (id == s.set.id) return;
                  final i = order.indexWhere((o) => o.set.id == id);
                  final isOpen =
                      order[i].set.status == StrengthSetStatus.unrecorded;
                  _go(i);
                  if (isOpen) setState(() => reviewing = false);
                },
              ),
              const SizedBox(height: 14),
              if (open)
                ..._before(s, unit, lastTime)
              else
                ..._after(s, setNo, records[s.set.id]),
              if (timed && workFrom != null)
                _ticking(
                  () => _WorkClock(
                    held: DateTime.now().difference(workFrom!),
                    target: seconds,
                  ),
                )
              else if (timed)
                _stepper(
                  label: context.l10n.seconds,
                  value: seconds == null
                      ? '—'
                      : formatStrengthSeconds(seconds!),
                  onMinus: (seconds ?? 0) <= 0
                      ? null
                      : () => _change(
                          () => seconds = (seconds! - 5).clamp(0, 36000),
                        ),
                  onPlus: () => _change(() => seconds = (seconds ?? 0) + 5),
                  onTap: () =>
                      _enter(context.l10n.seconds, seconds?.toString(), (v) {
                        seconds = int.tryParse(v.trim());
                      }),
                )
              else if (!open)
                // Repetitions are known only after the set.
                _stepper(
                  label: c.side == StrengthSide.unilateral
                      ? context.l10n.repsPerSide
                      : context.l10n.reps,
                  value: reps?.toString() ?? '—',
                  onMinus: (reps ?? 0) <= 0
                      ? null
                      : () => _change(() => reps = reps! - 1),
                  onPlus: () => _change(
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
                      : () => _change(() => kg = kg! - stepKg),
                  // No load yet: "+" asks for it rather than inventing one.
                  onPlus: kg == null
                      ? enterLoad
                      : () => _change(() => kg = kg! + stepKg),
                  onTap: enterLoad,
                ),
              ],
              if (resting) ...[const SizedBox(height: 14), _rest()],
              const SizedBox(height: 14),
              if (ask != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    ask!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                ),
              if (toStart == null)
                _mainButton(Icons.flag, context.l10n.finishWorkout, _finish)
              else if (starts)
                _mainButton(
                  timed && open ? Icons.timer_outlined : Icons.play_arrow,
                  toStart.exercise.id == s.exercise.id
                      ? context.l10n.gymStartSet(
                          '${setsOfExercise.indexOf(toStart) + 1}',
                        )
                      : context.l10n.strengthRestOverBody(
                          toStart.exercise.name,
                        ),
                  _startSet,
                  key: const ValueKey('strength-start-set'),
                )
              else
                _mainButton(
                  Icons.check,
                  context.l10n.gymSetDone(setNo),
                  _setDone,
                  key: const ValueKey('strength-set-done'),
                ),
              if (open)
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    // Held without the clock.
                    if (timed && starts && began != null && !resting)
                      TextButton.icon(
                        style: TextButton.styleFrom(
                          minimumSize: const Size(0, 48),
                        ),
                        onPressed: _setDone,
                        icon: const Icon(Icons.check, size: 18),
                        label: Text(context.l10n.gymSetDone(setNo)),
                      ),
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      onPressed: _skip,
                      icon: Icon(
                        strengthStatusStyle(StrengthSetStatus.skipped).$1,
                        size: 18,
                      ),
                      label: Text(context.l10n.gymSkipSet(setNo)),
                    ),
                  ],
                ),
            ],
            // Another exercise needs other equipment: worth knowing early.
            if (showSet && next != null && next.exercise.id != s.exercise.id)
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
            if (showSet && toStart != null) ...[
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
                // One dot per set, filled when done.
                SizedBox(
                  height: 14,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      spacing: 3,
                      children: [
                        for (var i = 0; i < sets.length; i++)
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i < done
                                  ? mint
                                  : fjInk.withValues(alpha: .25),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The sets of the current exercise side by side: what was done, or the
/// goal. A tap opens one, also to put a finished one right.
class _SetTiles extends StatelessWidget {
  const _SetTiles({
    required this.sets,
    required this.current,
    required this.unit,
    required this.records,
    required this.onTap,
  });
  final List<StrengthFocusStep> sets;
  final String current;
  final MassUnit unit;

  /// Sets that hold a personal record.
  final Set<String> records;
  final void Function(String setId) onTap;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      const gap = 6.0;
      final n = sets.length;
      final width = ((box.maxWidth - gap * (n - 1)) / n).clamp(72.0, 140.0);
      return SingleChildScrollView(
        key: const ValueKey('strength-sets'),
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: gap,
          children: [
            for (final (i, s) in sets.indexed) _tile(context, i, s, width),
          ],
        ),
      );
    },
  );

  Widget _tile(BuildContext context, int i, StrengthFocusStep s, double width) {
    final c = s.exercise.convention, open = !_recorded(s);
    final name = s.set.kind == StrengthSetKind.warmup
        ? s.set.kind.label
        : '${context.l10n.setLabel} ${i + 1}';
    final text = !open
        ? strengthResultText(s.set, c, unit)
        : s.target == null
        ? '—'
        : strengthTargetText(s.target!, c, unit);
    final shown = s.set.id == current;
    return Semantics(
      button: true,
      selected: shown,
      label: context.l10n.labelValue(name, text),
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('strength-set-tile-${i + 1}'),
        borderRadius: BorderRadius.circular(12),
        onTap: () => onTap(s.set.id),
        child: Container(
          width: width,
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: shown ? strengthColor.withValues(alpha: .16) : panel,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              width: 1.5,
              color: shown ? strengthColor : Colors.transparent,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  children: [
                    if (!open) ...[
                      Icon(
                        strengthStatusStyle(s.set.status).$1,
                        size: 13,
                        color: strengthStatusStyle(s.set.status).$2,
                      ),
                      const SizedBox(width: 3),
                    ],
                    Text(name, style: TextStyle(fontSize: 11, color: muted)),
                    if (records.contains(s.set.id))
                      const Text(' 🏆', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: open ? FontWeight.w400 : FontWeight.w700,
                    color: open ? fjInk70 : fjInk,
                    fontFeatures: _tabular,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static bool _recorded(StrengthFocusStep s) =>
      s.set.status != StrengthSetStatus.unrecorded;
}
