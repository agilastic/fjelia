import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart' show TrainingSession;
import '../l10n/l10n_ext.dart';
import '../providers/planned_session_provider.dart';
import 'app_widgets.dart';

/// The plan's endurance sessions of today on the start screen; a tap records
/// one with its steps. Nothing without one.
class PlannedSessionStart extends ConsumerWidget {
  const PlannedSessionStart({super.key, required this.onChosen});
  final ValueChanged<TrainingSession> onChosen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final sessions =
        ref.watch(plannedTodayProvider).valueOrNull ??
        const <TrainingSession>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final s in sessions)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Material(
              color: panel,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: mint.withValues(alpha: .45)),
              ),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                key: ValueKey('planned-session-${s.id}'),
                contentPadding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
                title: Text(
                  s.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(
                  '${dayHeading(context, s.sessionDate)} · '
                  '${l.statusPlanned} · ${s.plannedDurationMin} min',
                ),
                trailing: const Icon(Icons.chevron_right_rounded, color: mint),
                onTap: () => onChosen(s),
              ),
            ),
          ),
      ],
    );
  }
}
