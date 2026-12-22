import '../../models/strength_workout.dart';
import 'strength_estimates.dart';

/// Personal records of one exercise context, as gym mode celebrates them.
///
/// A set is a record when it beats every earlier set of the same exercise
/// context (same movement, equipment and load convention): in earlier
/// sessions and earlier today. Only completed working or back-off sets with
/// a known load count, and only where more load means more work (external or
/// added load; never assisted, bodyweight or band). The first session of an
/// exercise sets the marks and celebrates nothing.
enum StrengthRecordKind {
  /// The heaviest load lifted.
  heaviest,

  /// The highest estimated one-repetition maximum (the middle of the
  /// Epley–Brzycki range).
  oneRm,

  /// The most load × repetitions in one set.
  volume,
}

/// The best marks so far; null where nothing qualified yet.
class StrengthBests {
  const StrengthBests({this.heaviestKg, this.oneRmKg, this.volumeKg});
  final double? heaviestKg, oneRmKg, volumeKg;

  bool get isEmpty => heaviestKg == null && oneRmKg == null && volumeKg == null;
}

bool _counts(StrengthSetResult s, StrengthConvention c) =>
    s.status == StrengthSetStatus.completed &&
    (s.kind == StrengthSetKind.working || s.kind == StrengthSetKind.backoff) &&
    (c.loadKind == StrengthLoadKind.external ||
        c.loadKind == StrengthLoadKind.added) &&
    s.durationSeconds == null &&
    (s.load?.kg ?? 0) > 0;

({double? heaviest, double? oneRm, double? volume}) _marks(
  StrengthSetResult s,
  StrengthConvention c,
) {
  if (!_counts(s, c)) return (heaviest: null, oneRm: null, volume: null);
  final kg = s.load!.kg, reps = s.reps;
  final e = estimateOneRm(s, c);
  return (
    heaviest: kg,
    oneRm: e == null ? null : (e.lowKg + e.highKg) / 2,
    volume: reps == null || reps < 1 ? null : kg * reps,
  );
}

double? _max(double? a, double? b) =>
    a == null ? b : (b == null || a >= b ? a : b);

/// The bests among [sets] of one exercise context.
StrengthBests strengthBests(
  Iterable<StrengthSetResult> sets,
  StrengthConvention c, {
  StrengthBests from = const StrengthBests(),
}) {
  var heaviest = from.heaviestKg, oneRm = from.oneRmKg, volume = from.volumeKg;
  for (final s in sets) {
    final m = _marks(s, c);
    heaviest = _max(heaviest, m.heaviest);
    oneRm = _max(oneRm, m.oneRm);
    volume = _max(volume, m.volume);
  }
  return StrengthBests(heaviestKg: heaviest, oneRmKg: oneRm, volumeKg: volume);
}

/// What [s] beats of [before]; empty when nothing, or nothing to beat yet.
Set<StrengthRecordKind> strengthRecordsOf(
  StrengthSetResult s,
  StrengthConvention c,
  StrengthBests before,
) {
  if (before.isEmpty) return const {};
  final m = _marks(s, c);
  bool beats(double? value, double? best) =>
      value != null && best != null && value > best + 1e-9;
  return {
    if (beats(m.heaviest, before.heaviestKg)) StrengthRecordKind.heaviest,
    if (beats(m.oneRm, before.oneRmKg)) StrengthRecordKind.oneRm,
    if (beats(m.volume, before.volumeKg)) StrengthRecordKind.volume,
  };
}

/// The records of today's sets of one exercise context, by set id, in the
/// order they were done: each set against [earlier] (the earlier sessions)
/// and the sets before it today.
Map<String, Set<StrengthRecordKind>> strengthSessionRecords(
  Iterable<StrengthSetResult> earlier,
  Iterable<StrengthSetResult> today,
  StrengthConvention c,
) {
  var bests = strengthBests(earlier, c);
  final out = <String, Set<StrengthRecordKind>>{};
  for (final s in today) {
    final records = strengthRecordsOf(s, c, bests);
    if (records.isNotEmpty) out[s.id] = records;
    // Records count only once earlier sessions set a mark.
    if (!bests.isEmpty) bests = strengthBests([s], c, from: bests);
  }
  return out;
}
