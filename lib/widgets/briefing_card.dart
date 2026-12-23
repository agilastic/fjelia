import '../l10n/app_localizations.dart';
import '../l10n/l10n_ext.dart';

import 'package:flutter/material.dart';

import '../services/briefing_facts_text.dart' show briefingLinesOf;
import '../services/briefing_text.dart';
import '../config/free_ai.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/ai_coach_provider.dart';
import '../providers/day_data_provider.dart';
import '../providers/user_profile_provider.dart';
import '../services/ai_coach_settings.dart';
import '../services/briefing_consent.dart';
import '../theme/fjelia_style.dart' show GradientTitle, fjAccent;

import 'package:intl/intl.dart';

import '../db/database.dart' show CoachMessage;
import '../providers/coach_day_message_provider.dart';
import '../providers/coach_messages_provider.dart';
import 'coach_day_sheet.dart';
import 'app_widgets.dart';

class BriefingCard extends ConsumerStatefulWidget {
  const BriefingCard({super.key, required this.openCoach});
  final VoidCallback openCoach;
  @override
  ConsumerState<BriefingCard> createState() => _BriefingCardState();
}

class _BriefingCardState extends ConsumerState<BriefingCard> {
  bool _expanded = false;
  bool _initialCloudConsentPromptStarted = false;

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(aiCoachSettingsProvider).valueOrNull;
    if (settings == null) {
      return const SizedBox.shrink();
    }
    final selected = DateUtils.dateOnly(ref.watch(selectedDateProvider));
    if (selected.isBefore(DateUtils.dateOnly(DateTime.now()))) {
      return _pastDay(context, selected);
    }
    // Today's kept messages matter only once the card is open.
    final kept = _expanded
        ? ref
                  .watch(
                    coachMessagesProvider(DateUtils.dateOnly(DateTime.now())),
                  )
                  .valueOrNull ??
              const <CoachMessage>[]
        : const <CoachMessage>[];
    final hour = DateTime.now().hour;
    final period = hour < 11
        ? AiBriefingPeriod.morning
        : hour < 14
        ? AiBriefingPeriod.lunch
        : hour < 18
        ? AiBriefingPeriod.afternoon
        : AiBriefingPeriod.evening;
    final briefing = ref.watch(aiBriefingProvider(period));
    final source = ref.watch(aiBriefingSourceProvider(period));
    // Everything in the normal range: no briefing, no card (the Debug tab
    // shows the check).
    final decision = ref.watch(briefingDecisionProvider(period));
    if (decision != null &&
        !decision.show &&
        briefing.valueOrNull == null &&
        !briefing.isLoading) {
      return const SizedBox.shrink(key: ValueKey('briefing-hidden'));
    }
    // Cloud consent is asked only with Cloud chosen; Local never sends.
    final cloud = ref.watch(proBriefingProvider).valueOrNull ?? false;
    if (cloud &&
        settings.readyForBriefing &&
        (!settings.onDeviceAvailable || briefing.hasError) &&
        !_initialCloudConsentPromptStarted) {
      _initialCloudConsentPromptStarted = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        runUiAction(context, () => _requestCloudConsent(settings, period));
      });
    }
    final summary = ref.watch(
      briefingSummaryProvider(ref.watch(selectedDateProvider)),
    );
    final fallback = briefing.hasError;
    final raw = fallback ? summary : briefing.valueOrNull ?? summary;
    final canGenerate = briefing.valueOrNull == null || fallback;
    // The four lines keep their breaks; anything else is one paragraph,
    // never markdown.
    final text = _shown(raw);
    final title = switch (period) {
      AiBriefingPeriod.morning => context.l10n.morningBriefing,
      AiBriefingPeriod.lunch => context.l10n.lunchBriefing,
      AiBriefingPeriod.afternoon => context.l10n.afternoonBriefing,
      AiBriefingPeriod.evening => context.l10n.eveningBriefing,
    };
    const accent = [Color(0xFF9D7BFF), Color(0xFF3EE0FF)];
    return SectionCard(
      accent: accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and text open and close the briefing: three lines ending
          // in "…" and a chevron, no "read more" (17 Dec 2026). Without a
          // briefing to open (the fallback) they do nothing.
          _Opens(
            expanded: _expanded,
            onTap: fallback
                ? null
                : () => setState(() => _expanded = !_expanded),
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                // The title keeps its one line; the source takes what is
                // left and is cut short before it pushes the title onto two.
                GradientTitle(title.toUpperCase(), colors: accent),
                const SizedBox(width: 12),
                Expanded(
                  child: source == null
                      ? const SizedBox.shrink()
                      : Text(
                          briefingSourceLabel(context.l10n, source),
                          key: const ValueKey('briefing-source'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: muted,
                            fontSize: 9,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                ),
              ],
            ),
            text: Text(
              text,
              maxLines: _expanded ? null : (text.contains('\n') ? 6 : 3),
              overflow: _expanded ? null : TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, height: 1.55),
            ),
          ),
          const CoachDayMessageLine(),
          if (briefing.isLoading) const LinearProgressIndicator(),
          if (briefing.hasError)
            Text(
              settings.onDeviceAvailable
                  ? context.l10n.appleIntelligenceIsUnavailableShowing
                  : context.l10n.aiBriefingUnavailableShowingA,
              style: TextStyle(fontSize: 12, color: muted),
            ),
          if (settings.readyForBriefing && canGenerate && !briefing.isLoading)
            TextButton(
              onPressed: () => runUiAction(context, () async {
                var cloudConsent = await BriefingConsent.given(settings);
                // Apple is always attempted first. Ask for cloud use only if
                // Apple is unavailable or its on-device generation failed.
                if (cloud &&
                    !cloudConsent &&
                    (!settings.onDeviceAvailable || briefing.hasError)) {
                  if (!context.mounted) return;
                  final message = context.l10n.shareBriefingContextWithName(
                    '${context.l10n.freeAi} ($freeAiHost)',
                  );
                  if (!await confirmAction(
                    context,
                    context.l10n.generateAiBriefing,
                    message,
                  )) {
                    return;
                  }
                  await BriefingConsent.remember(settings);
                  cloudConsent = true;
                }
                final profile = await ref.read(userProfileProvider.future);
                await ref
                    .read(aiBriefingProvider(period).notifier)
                    .load(
                      settings,
                      raceGoals: profile.raceGoals ?? '',
                      cloudConsent: cloudConsent,
                    );
              }),
              child: Text(
                fallback
                    ? context.l10n.retryAiBriefing
                    : context.l10n.generateBriefing,
              ),
            ),
          if (_expanded && !fallback)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: mint,
                  side: const BorderSide(color: mint),
                  minimumSize: const Size(double.infinity, 44),
                ),
                icon: const Icon(Icons.chat_bubble_outline, size: 18),
                label: Text(context.l10n.chatWithAiAboutThis),
                onPressed: () {
                  ref.read(pendingCoachPromptProvider.notifier).state = context
                      .l10n
                      .discussThisBriefingWithMe(text);
                  widget.openCoach();
                },
              ),
            ),
          if (_expanded && !fallback)
            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: mint),
              icon: const Icon(Icons.help_outline, size: 18),
              label: Text(context.l10n.whyThisRecommendation),
              onPressed: () {
                ref.read(pendingCoachPromptProvider.notifier).state = context
                    .l10n
                    .whyThisRecommendationWhichOf(text);
                widget.openCoach();
              },
            ),
          if (_expanded && kept.length > 1)
            _overviewButton(context, DateUtils.dateOnly(DateTime.now()), kept),
        ],
      ),
    );
  }

  Widget _overviewButton(
    BuildContext context,
    DateTime day,
    List<CoachMessage> kept,
  ) => TextButton.icon(
    key: const ValueKey('coach-day-overview'),
    style: TextButton.styleFrom(foregroundColor: mint),
    icon: const Icon(Icons.history, size: 18),
    label: Text(context.l10n.coachDayOverview(kept.length)),
    onPressed: () => showAppSheet<void>(context, CoachDaySheet(day: day)),
  );

  /// An earlier day: the briefing the coach left that day, as it was, with
  /// the way to everything else said that day. Nothing is generated.
  Widget _pastDay(BuildContext context, DateTime day) {
    final l = context.l10n;
    final kept = ref.watch(coachMessagesProvider(day)).valueOrNull ?? const [];
    final last = kept.lastOrNull;
    final title = last == null ? l.coachMessage : coachMessageTitle(l, last);
    return SectionCard(
      key: const ValueKey('briefing-past-day'),
      accent: coachDayAccent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Opens(
            expanded: _expanded,
            onTap: last == null
                ? null
                : () => setState(() => _expanded = !_expanded),
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                GradientTitle(title.toUpperCase(), colors: coachDayAccent),
                Expanded(
                  child: last == null
                      ? const SizedBox.shrink()
                      : Text(
                          DateFormat.Hm().format(last.createdAt),
                          textAlign: TextAlign.right,
                          style: TextStyle(color: muted, fontSize: 10),
                        ),
                ),
              ],
            ),
            text: Text(
              last == null ? l.coachDayEmpty : _shown(last.body),
              maxLines: _expanded ? null : 3,
              overflow: _expanded ? null : TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                height: 1.55,
                color: last == null ? muted : null,
              ),
            ),
          ),
          if (last != null)
            Align(
              alignment: Alignment.centerLeft,
              child: _overviewButton(context, day, kept),
            ),
        ],
      ),
    );
  }

  Future<void> _requestCloudConsent(
    AiCoachSettings settings,
    AiBriefingPeriod period,
  ) async {
    if (await BriefingConsent.given(settings)) return;
    if (!mounted) return;
    final message = context.l10n.shareBriefingContextWithName(
      '${context.l10n.freeAi} ($freeAiHost)',
    );
    if (!await confirmAction(
      context,
      context.l10n.generateAiBriefing,
      message,
    )) {
      return;
    }
    await BriefingConsent.remember(settings);
    final profile = await ref.read(userProfileProvider.future);
    await ref
        .read(aiBriefingProvider(period).notifier)
        .load(settings, raceGoals: profile.raceGoals ?? '', cloudConsent: true);
  }
}

/// FjeliaPro: the coach's latest message of today under the briefing, when
/// the athlete turned these messages on.
class CoachDayMessageLine extends ConsumerWidget {
  const CoachDayMessageLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!(ref.watch(coachDayMessagesEnabledProvider).valueOrNull ?? false)) {
      return const SizedBox.shrink();
    }
    final today = DateUtils.dateOnly(DateTime.now());
    final last = (ref.watch(coachMessagesProvider(today)).valueOrNull ?? [])
        .where((m) => m.kind == coachDayKind)
        .lastOrNull;
    if (last == null) return const SizedBox.shrink();
    return Container(
      key: const ValueKey('coach-day-message'),
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF3EE0FF).withValues(alpha: .08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF3EE0FF).withValues(alpha: .35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 18,
            color: fjAccent(const Color(0xFF3EE0FF)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${context.l10n.coachMessage} · '
                  '${DateFormat.Hm().format(last.createdAt)}',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
                const SizedBox(height: 3),
                Text(
                  last.body,
                  style: const TextStyle(fontSize: 13, height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Where a briefing came from, in the app language. The stored names are
/// German ("Lokal · Apple Intelligence", "Lokal · Fjelia-Regeln") and stay so,
/// since briefings are compared by them.
String briefingSourceLabel(AppLocalizations l, String source) {
  const local = 'Lokal · ';
  if (!source.startsWith(local)) return source;
  final what = source.substring(local.length);
  return '${l.briefingSourceOnDevice} · '
      '${what == 'Fjelia-Regeln' ? l.briefingSourceRules : what}';
}

/// A briefing's title and text that open and close it: the title row ends
/// in a chevron (right while closed, down while open), the closed text in
/// "…". Without [onTap] there is nothing to open and no chevron.
class _Opens extends StatelessWidget {
  const _Opens({
    required this.expanded,
    required this.onTap,
    required this.title,
    required this.text,
  });
  final bool expanded;
  final VoidCallback? onTap;
  final Widget title, text;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: title),
            if (onTap != null)
              AnimatedRotation(
                turns: expanded ? .25 : 0,
                duration: const Duration(milliseconds: 180),
                child: Icon(Icons.chevron_right, size: 20, color: muted),
              ),
          ],
        ),
        const SizedBox(height: 12),
        text,
      ],
    ),
  );
}

/// A briefing as shown: the four lines keep their breaks; anything else is
/// one paragraph, never markdown.
String _shown(String raw) {
  final lines = briefingLinesOf(raw);
  return lines.length == 4 || lines.length == 3
      ? lines.join('\n')
      : flattenBriefing(raw);
}
