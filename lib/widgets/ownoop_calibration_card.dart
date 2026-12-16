import 'package:fjelia_core/services/hilo/offline_bp.dart'
    show offlineBpMinTeacher;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n_ext.dart';
import '../providers/ownoop_bp_provider.dart'
    show ownoopBpProgressProvider, ownoopUncheckedShownProvider;
import 'app_widgets.dart';

/// Where the strap's blood pressure calibration stands, and why it is not
/// drawn yet: shown after a measurement with the strap, and on the blood
/// pressure page while the strap's estimate is not shown.
class OwnoopCalibrationCard extends ConsumerWidget {
  const OwnoopCalibrationCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context).textTheme;
    final progress = ref.watch(ownoopBpProgressProvider);
    final p = progress.valueOrNull;
    return SectionCard(
      key: const ValueKey('bp-ownoop-calibration'),
      title: l.bpOwnoopTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (p == null)
            Text(l.bpOwnoopWaiting, key: const ValueKey('bp-ownoop-waiting'))
          else if (p.done)
            Text(
              l.bpOwnoopDone,
              key: const ValueKey('bp-ownoop-done'),
              style: theme.titleMedium,
            )
          else if (p.notBetter)
            Text(
              l.bpOwnoopNotBetter,
              key: const ValueKey('bp-ownoop-not-better'),
            )
          else if (p.flat)
            Text(l.bpOwnoopFlat, key: const ValueKey('bp-ownoop-flat'))
          else ...[
            if (p.sessionsNeeded > 0)
              Text(
                l.bpOwnoopSessions(p.sessionsNeeded),
                key: const ValueKey('bp-ownoop-sessions'),
                style: theme.titleMedium,
              ),
            if (p.teacherNeeded > 0) ...[
              const SizedBox(height: 8),
              Text(
                l.bpOwnoopTeacher(p.teacherPairs, offlineBpMinTeacher),
                key: const ValueKey('bp-ownoop-teacher'),
              ),
            ],
          ],
          // How far the checks were off, beside the cuff's mean alone.
          if (p?.score case final score?) ...[
            const SizedBox(height: 8),
            Text(
              l.bpOwnoopScore(
                '${score.estimate.systolic.round()}/'
                    '${score.estimate.diastolic.round()}',
                score.count,
                '${score.baseline.systolic.round()}/'
                    '${score.baseline.diastolic.round()}',
              ),
              key: const ValueKey('bp-ownoop-score'),
              style: theme.bodySmall,
            ),
          ],
          // Before the checks pass, the estimate may still be looked at:
          // research, named unchecked on the chart, never stored.
          if (p != null && p.teacherNeeded == 0) ...[
            const SizedBox(height: 4),
            SwitchListTile.adaptive(
              key: const ValueKey('bp-ownoop-unchecked'),
              contentPadding: EdgeInsets.zero,
              title: Text(l.bpOwnoopUncheckedShow),
              subtitle: Text(l.bpOwnoopUncheckedNote, style: theme.bodySmall),
              value: ref.watch(ownoopUncheckedShownProvider),
              onChanged: (v) =>
                  ref.read(ownoopUncheckedShownProvider.notifier).set(v),
            ),
          ],
        ],
      ),
    );
  }
}
