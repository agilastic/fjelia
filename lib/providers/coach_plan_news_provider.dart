import 'package:fjelia_data/messages.dart' show MessageStore;
import 'package:fjelia_data/plan_news.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database_provider.dart';
import 'messages_provider.dart';

/// One coach's unseen changes to this athlete's plan: their person id,
/// their shown name, and what changed.
typedef CoachPlanNews = ({String coach, String name, List<PlanNews> items});

/// What each coach changed in this athlete's plan and the athlete has not
/// seen yet; read again after every relay run.
final coachPlanNewsProvider = FutureProvider.autoDispose<List<CoachPlanNews>>((
  ref,
) async {
  ref.watch(messagesProvider.select((s) => s.version));
  final db = ref.read(databaseProvider);
  final news = await db.unseenPlanNews();
  if (news.isEmpty) return const [];
  final names = {for (final p in await db.people()) p.person: p.shownName};
  final byCoach = <String, List<PlanNews>>{};
  for (final n in news) {
    (byCoach[n.coach] ??= []).add(n);
  }
  return [
    for (final MapEntry(key: coach, value: items) in byCoach.entries)
      (coach: coach, name: names[coach] ?? '', items: items),
  ];
});

/// The athlete has seen what [coach] changed.
Future<void> markCoachPlanNewsSeen(Ref ref, String coach) async {
  await ref.read(databaseProvider).markPlanNewsSeen(coach: coach);
  ref.invalidate(coachPlanNewsProvider);
}

final coachPlanNewsSeenProvider = Provider<Future<void> Function(String)>(
  (ref) =>
      (coach) => markCoachPlanNewsSeen(ref, coach),
);
