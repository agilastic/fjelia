import 'package:drift/drift.dart';

import '../db/database.dart';
import '../l10n/l10n_ext.dart';
import '../l10n/plan_text.dart' show absenceKindLabel;
import 'package:fjelia_views/fjelia_views.dart'
    show
        AbsenceRefused,
        DoneRefused,
        EventDayRefused,
        PlanEdits,
        PlanEditRefused,
        PlanShiftRefused,
        WorkoutReplacementPreview,
        replacedWithAnotherSport;
import 'workout_providers/workout_providers.dart';

class PlanSessionActions {
  PlanSessionActions(this.db, this.providers);
  final AppDatabase db;
  final WorkoutProviders providers;

  /// The database part of every edit, shared with the computer.
  late final _edits = PlanEdits(db);

  Future<TrainingSession> moveDay(TrainingSession session, int days) {
    final d = session.sessionDate;
    return moveToDate(session, DateTime(d.year, d.month, d.day + days));
  }

  /// Moves a session to [day] (the date only; the steps stay as they are).
  /// The rules are fjelia_views' [PlanEdits.moveToDate]: never onto an event
  /// day, the rest day before one, or a day away.
  Future<TrainingSession> moveToDate(
    TrainingSession session,
    DateTime day,
  ) async {
    try {
      return await _edits.moveToDate(session, day);
    } on PlanEditRefused catch (e) {
      throw StateError(refusalText(e));
    }
  }

  /// Turns an outdoor session into its indoor form (treadmill, trainer) or
  /// back. The steps stay; the content changed, so a platform that has the
  /// session sends it again at the next push.
  Future<TrainingSession> setIndoor(TrainingSession session, bool indoor) =>
      _edits.setIndoor(session, indoor);

  /// Sets the main target of a ride, `hr` or `power`. The steps keep their
  /// zones and the other value stays in the step note, so the same session
  /// turns into either. The content changed, so a platform that has the
  /// session sends it again at the next push.
  Future<TrainingSession> setTargetMetric(
    TrainingSession session,
    String metric,
  ) => _edits.setTargetMetric(session, metric);

  /// Skips a session. The decision is stored first, so it works without a
  /// connection; the calendar entry is released afterwards, and if that fails
  /// the entry id is kept so it can be cleaned up later.
  Future<TrainingSession> markRest(
    TrainingSession session, {
    String reason = 'Marked as rest',
  }) async {
    await _edits.markRest(session, reason: reason);
    // Releasing it from the watch calendars changes the row again.
    await releaseDeliveries(session);
    return _edits.session(session.id);
  }

  /// Replaces the session with [preview]'s workout in another sport (the
  /// database part is core's [PlanEdits.replaceWithSport], shared with the
  /// computer), then takes the original off every watch calendar.
  Future<TrainingSession> replaceWithSport(
    WorkoutReplacementPreview preview, {
    String reason = replacedWithAnotherSport,
    String? remainderLabel,
  }) async {
    final replacement = await _edits.replaceWithSport(
      preview,
      reason: reason,
      remainderLabel: remainderLabel,
    );
    await releaseDeliveries(preview.source);
    return replacement;
  }

  /// Takes the session off every platform's calendar that has it, best
  /// effort: a platform that cannot be reached keeps its entry for a later
  /// attempt. The workout stays on record, so restoring the session puts it
  /// back without creating it twice.
  Future<void> releaseDeliveries(TrainingSession session) =>
      providers.releaseEverywhere(session);

  /// Undoes a skip. Only a skip with a recorded reason and no completed
  /// activity is undone; the session becomes planned again.
  /// A sport replacement made from this session goes with the skip; a
  /// replacement that is already done keeps the original skipped.
  Future<TrainingSession> restore(TrainingSession session) async {
    if (session.status != 'skipped') return session;
    final replacements =
        await (db.select(db.trainingSessions)..where(
              (t) =>
                  t.originalSessionId.equals(session.id) &
                  t.adaptationTrigger.equals('athlete_replacement'),
            ))
            .get();
    for (final r in replacements) {
      final actual = await (db.select(
        db.sessionActuals,
      )..where((t) => t.sessionId.equals(r.id))).getSingleOrNull();
      if (r.status == 'completed' || actual?.completedAt != null) {
        throw StateError('The replacement workout is already done.');
      }
    }
    // Off the watch calendars first, while the delivery records still exist;
    // the rest is core's restore, shared with the computer.
    for (final r in replacements) {
      await releaseDeliveries(r);
    }
    return _edits.restore(session);
  }
}

/// Reasons offered when a session is skipped.
const skipReasons = [
  'Illness',
  'Injury or pain',
  'Fatigue',
  'No time',
  'Travel',
  'Conditions',
  'My choice',
];

/// A refused plan edit in the app's words.
String refusalText(PlanEditRefused e) => switch (e) {
  EventDayRefused(:final event) =>
    'That day belongs to $event. Pick another day.',
  AbsenceRefused(:final kind) => tr.moveIntoAbsence(absenceKindLabel(tr, kind)),
  DoneRefused() => 'That workout is already done.',
  PlanShiftRefused(:final reason) => refusalText(reason),
};
