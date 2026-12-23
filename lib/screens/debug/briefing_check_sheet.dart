import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/ai_coach_provider.dart';
import '../../widgets/app_widgets.dart';

/// The briefing check of the last 30 days: per run the decision, why, and
/// each marker's value against its normal range. For tuning the limits on
/// real days; English only, like the rest of the Debug tab.
class BriefingCheckSheet extends ConsumerWidget {
  const BriefingCheckSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      FutureBuilder<List<Map<String, Object?>>>(
        future: ref.read(briefingCheckLogProvider).entries(),
        builder: (context, snap) {
          final entries = snap.data ?? const [];
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(child: SectionLabel('Briefing check')),
                  IconButton(
                    tooltip: 'Copy as JSON',
                    icon: const Icon(Icons.copy, size: 18),
                    onPressed: entries.isEmpty
                        ? null
                        : () => Clipboard.setData(
                            ClipboardData(
                              text: const JsonEncoder.withIndent(
                                '  ',
                              ).convert(entries),
                            ),
                          ),
                  ),
                ],
              ),
              if (snap.connectionState != ConnectionState.done)
                const LinearProgressIndicator()
              else if (entries.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'No check yet. It runs when a briefing would be written.',
                    style: TextStyle(color: muted),
                  ),
                ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [for (final e in entries) _Entry(e)],
                ),
              ),
            ],
          );
        },
      );
}

class _Entry extends StatelessWidget {
  const _Entry(this.e);
  final Map<String, Object?> e;

  @override
  Widget build(BuildContext context) {
    final check = (e['check'] as Map?)?.cast<String, Object?>() ?? const {};
    final markers = [
      for (final m in (check['markers'] as List? ?? const []))
        (m as Map).cast<String, Object?>(),
    ];
    final show = e['show'] == true;
    String n(Object? v) => v is num
        ? (v == v.roundToDouble() ? '${v.toInt()}' : v.toStringAsFixed(1))
        : '–';
    const mono = TextStyle(fontFamily: 'monospace', fontSize: 10);
    final at = (e['at'] as String? ?? '').replaceFirst('T', ' ');
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(
        '${at.length >= 16 ? at.substring(0, 16) : at}  ${e['period']}  '
        '${show ? 'SHOWN' : 'hidden'} · ${e['verdict']}',
        style: mono.copyWith(
          fontSize: 11,
          fontWeight: show ? FontWeight.w700 : null,
        ),
      ),
      subtitle: Text(
        'body ${check['body']} · day ${check['day']}'
        '${(check['combination'] as List? ?? const []).isEmpty ? '' : ' · combo ${(check['combination'] as List).join('+')}'}'
        '${check['illness'] == true ? ' · ILLNESS' : ''}',
        style: mono.copyWith(color: muted),
      ),
      children: [
        for (final m in markers)
          Text(
            '${(m['id'] as String).padRight(9)} '
            '${n(m['value']).padLeft(5)}  '
            'range ${n(m['low'])}–${n(m['high'])} (n=${m['n']})  '
            'z ${n(m['z'])}  week ${n(m['trendMean'])} z ${n(m['trendZ'])}  '
            '${m['status']}${m['secondary'] == true ? ' (2nd)' : ''}',
            style: mono,
          ),
        const SizedBox(height: 6),
        Text(
          'done ${check['done']} · open ${check['open']} · swaps '
          '${check['swaps']} · missed ${check['missed']} · harder '
          '${check['harder']} · tomorrow ${check['tomorrow']} · sleep gap '
          '${n(check['sleepGapH'])} h',
          style: mono.copyWith(color: muted),
        ),
        if (e['facts'] != null) ...[
          const SizedBox(height: 6),
          SelectableText('${e['facts']}', style: mono),
        ],
        const SizedBox(height: 10),
      ],
    );
  }
}
