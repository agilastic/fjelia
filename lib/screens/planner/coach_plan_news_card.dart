import 'package:fjelia_data/plan_news.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/coach_plan_news_provider.dart';
import '../../providers/messages_provider.dart';
import '../../theme/fjelia_style.dart' show fjAccent, fjInk;
import '../../widgets/app_widgets.dart';
import '../messages/thread_screen.dart';

const _accent = [Color(0xFF3EE0FF), Color(0xFF7CF5C4)];

/// "Kim changed your plan": each session added, moved, changed or removed,
/// so the calendar is never different without a word. Got it puts it away;
/// Reply opens the conversation with the coach.
class CoachPlanNewsCards extends ConsumerWidget {
  const CoachPlanNewsCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coaches = ref.watch(coachPlanNewsProvider).valueOrNull ?? const [];
    if (coaches.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final c in coaches)
          _Card(coach: c.coach, name: c.name, items: c.items),
      ],
    );
  }
}

class _Card extends ConsumerWidget {
  const _Card({required this.coach, required this.name, required this.items});
  final String coach, name;
  final List<PlanNews> items;

  String _line(BuildContext context, PlanNews n) {
    final l10n = context.l10n;
    final day = DateFormat.MMMEd(
      Localizations.localeOf(context).toString(),
    ).format;
    String on(DateTime? d) => d == null ? '' : day(d);
    return switch (n.kind) {
      PlanNewsKind.added => l10n.coachPlanAdded(n.title, on(n.to)),
      PlanNewsKind.moved => l10n.coachPlanMoved(n.title, on(n.from), on(n.to)),
      PlanNewsKind.changed => l10n.coachPlanChanged(n.title, on(n.to)),
      PlanNewsKind.removed => l10n.coachPlanRemoved(n.title, on(n.from)),
    };
  }

  Future<void> _seen(WidgetRef ref) =>
      ref.read(coachPlanNewsSeenProvider)(coach);

  Future<void> _reply(BuildContext context, WidgetRef ref) async {
    final messages = ref.read(messagesProvider.notifier);
    final person = (await messages.coaches())
        .where((c) => c.person == coach)
        .firstOrNull;
    if (person == null || !context.mounted) return;
    final thread = await messages.startDirect(person);
    await _seen(ref);
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ThreadScreen(thread: thread)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SectionCard(
        accent: _accent,
        title: l10n.coachPlanChangedTitle(name),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final n in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      switch (n.kind) {
                        PlanNewsKind.added => Icons.add_circle_outline,
                        PlanNewsKind.moved => Icons.swap_horiz,
                        PlanNewsKind.changed => Icons.edit_outlined,
                        PlanNewsKind.removed => Icons.remove_circle_outline,
                      },
                      size: 18,
                      color: fjAccent(_accent.first),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _line(context, n),
                        style: TextStyle(color: fjInk, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => _seen(ref),
                    child: Text(l10n.coachPlanGotIt),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _reply(context, ref),
                    child: Text(l10n.coachPlanReply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
