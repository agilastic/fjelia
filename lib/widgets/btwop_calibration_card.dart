import 'package:fjelia_core/services/hilo/offline_bp.dart'
    show offlineBpMinTeacher;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n_ext.dart';
import '../providers/btwop_bp_provider.dart'
    show btwopBpProgressProvider, btwopUncheckedShownProvider;
import 'app_widgets.dart';

/// Where the strap's blood pressure calibration stands, and why it is not
/// drawn yet: shown after a measurement with the strap, and on the blood
/// pressure page while the strap's estimate is not shown.
class BtwopCalibrationCard extends ConsumerWidget {
  const BtwopCalibrationCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context).textTheme;
    final progress = ref.watch(btwopBpProgressProvider);
    final p = progress.valueOrNull;
    return SectionCard(
      key: const ValueKey('bp-btwop-calibration'),
      title: l.bpBtwopTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (p == null)
            Text(l.bpBtwopWaiting, key: const ValueKey('bp-btwop-waiting'))
          else if (p.done)
            Text(
              l.bpBtwopDone,
              key: const ValueKey('bp-btwop-done'),
              style: theme.titleMedium,
            )
          else if (p.notBetter)
            Text(
              l.bpBtwopNotBetter,
              key: const ValueKey('bp-btwop-not-better'),
            )
          else if (p.flat)
            Text(l.bpBtwopFlat, key: const ValueKey('bp-btwop-flat'))
          else ...[
            if (p.sessionsNeeded > 0)
              Text(
                l.bpBtwopSessions(p.sessionsNeeded),
                key: const ValueKey('bp-btwop-sessions'),
                style: theme.titleMedium,
              ),
            if (p.teacherNeeded > 0) ...[
              const SizedBox(height: 8),
              Text(
                l.bpBtwopTeacher(p.teacherPairs, offlineBpMinTeacher),
                key: const ValueKey('bp-btwop-teacher'),
              ),
            ],
          ],
          // How far the checks were off, beside the cuff's mean alone.
          if (p?.score case final score?) ...[
            const SizedBox(height: 8),
            Text(
              l.bpBtwopScore(
                '${score.estimate.systolic.round()}/'
                    '${score.estimate.diastolic.round()}',
                score.count,
                '${score.baseline.systolic.round()}/'
                    '${score.baseline.diastolic.round()}',
              ),
              key: const ValueKey('bp-btwop-score'),
              style: theme.bodySmall,
            ),
          ],
          // Before the checks pass, the estimate may still be looked at:
          // research, named unchecked on the chart, never stored.
          if (p != null && p.teacherNeeded == 0) ...[
            const SizedBox(height: 4),
            SwitchListTile.adaptive(
              key: const ValueKey('bp-btwop-unchecked'),
              contentPadding: EdgeInsets.zero,
              title: Text(l.bpBtwopUncheckedShow),
              subtitle: Text(l.bpBtwopUncheckedNote, style: theme.bodySmall),
              value: ref.watch(btwopUncheckedShownProvider),
              onChanged: (v) =>
                  ref.read(btwopUncheckedShownProvider.notifier).set(v),
            ),
          ],
        ],
      ),
    );
  }
}
