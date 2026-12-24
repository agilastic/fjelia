import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:fjelia_core/services/course/course.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/error_text.dart';
import '../l10n/l10n_ext.dart';
import '../providers/live_tracking_provider.dart';
import 'app_widgets.dart';

String liveVisibilityLabel(BuildContext context, LiveVisibility v) =>
    switch (v) {
      LiveVisibility.public => context.l10n.liveVisibilityPublic,
      LiveVisibility.unlisted => context.l10n.liveVisibilityUnlisted,
      LiveVisibility.private => context.l10n.liveVisibilityPrivate,
    };

String liveVisibilityHelp(BuildContext context, LiveVisibility v) =>
    switch (v) {
      LiveVisibility.public => context.l10n.liveVisibilityPublicHelp,
      LiveVisibility.unlisted => context.l10n.liveVisibilityUnlistedHelp,
      LiveVisibility.private => context.l10n.liveVisibilityPrivateHelp,
    };

/// Asks once for consent and a display name before anything about the
/// athlete goes to the server; false when they declined.
Future<bool> ensureLiveConsent(BuildContext context, WidgetRef ref) async {
  final settings = await ref.read(liveSettingsProvider.future);
  if (settings.consented && settings.displayName.trim().isNotEmpty) {
    return true;
  }
  if (!context.mounted) return false;
  final name = await showDialog<String>(
    context: context,
    builder: (_) => _ConsentDialog(name: settings.displayName),
  );
  if (name == null) return false;
  await ref
      .read(liveSettingsProvider.notifier)
      .save(settings.copyWith(displayName: name, consented: true));
  return true;
}

/// Asks for consent once, then what to publish, and hands it to the
/// tracker. [defaultName] names an own activity.
Future<void> openLivePublish(
  BuildContext context,
  WidgetRef ref, {
  required String defaultName,
  String? sport,
}) async {
  if (!await ensureLiveConsent(context, ref) || !context.mounted) return;
  final settings = await ref.read(liveSettingsProvider.future);
  if (!context.mounted) return;
  final request = await showAppSheet<LivePublishRequest>(
    context,
    _PublishSheet(defaultName: defaultName, visibility: settings.visibility),
  );
  if (request == null) return;
  await ref
      .read(liveTrackerProvider.notifier)
      .publish(request.withSport(sport));
}

/// "Publish by default": the race of today when there is one, else an own
/// activity named [defaultName], with the default visibility. Only after
/// consent; null otherwise.
Future<void> publishByDefault(
  WidgetRef ref,
  String defaultName, {
  String? sport,
}) async {
  final settings = await ref.read(liveSettingsProvider.future);
  if (!settings.publishByDefault ||
      !settings.consented ||
      ref.read(liveTrackerProvider).on) {
    return;
  }
  final races = await ref.read(liveRaceOptionsProvider.future);
  final race = races.firstOrNull;
  await ref
      .read(liveTrackerProvider.notifier)
      .publish(
        LivePublishRequest(
          name: race?.name ?? defaultName,
          sport: sport,
          visibility: settings.visibility,
          race: race,
          route: race?.course == null ? const [] : liveRoute(race!.course!),
          plannedM: race?.distanceM,
        ),
      );
}

class _ConsentDialog extends StatefulWidget {
  const _ConsentDialog({required this.name});
  final String name;
  @override
  State<_ConsentDialog> createState() => _ConsentDialogState();
}

class _ConsentDialogState extends State<_ConsentDialog> {
  late final name = TextEditingController(text: widget.name);
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.liveConsentTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.liveConsentBody),
          const SizedBox(height: 14),
          TextField(
            key: const ValueKey('live-consent-name'),
            controller: name,
            maxLength: 40,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l.liveDisplayName),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          key: const ValueKey('live-consent-agree'),
          onPressed: name.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, name.text.trim()),
          child: Text(l.liveConsentAgree),
        ),
      ],
    );
  }
}

/// A race of today, or an own activity with an optional route.
class _PublishSheet extends ConsumerStatefulWidget {
  const _PublishSheet({required this.defaultName, required this.visibility});
  final String defaultName;
  final LiveVisibility visibility;
  @override
  ConsumerState<_PublishSheet> createState() => _PublishSheetState();
}

class _PublishSheetState extends ConsumerState<_PublishSheet> {
  /// The chosen race's goal id; null for an own activity.
  String? goalId;
  bool picked = false;
  late LiveVisibility visibility = widget.visibility;
  late final name = TextEditingController(text: widget.defaultName);
  final description = TextEditingController(),
      plannedKm = TextEditingController();
  TimeOfDay? finish;
  Course? gpx;

  @override
  void dispose() {
    name.dispose();
    description.dispose();
    plannedKm.dispose();
    super.dispose();
  }

  Future<void> addGpx() async {
    final unreadable = context.l10n.liveGpxUnreadable;
    final files = await FilePicker.pickFiles();
    if (files.isEmpty) return;
    final bytes = await files.single.xFile.readAsBytes();
    final course = parseCourseGpx(utf8.decode(bytes, allowMalformed: true));
    if (course == null) throw StateError(unreadable);
    if (mounted) setState(() => gpx = course);
  }

  LivePublishRequest request(List<LiveRaceOption> races) {
    final race = races.where((r) => r.goalId == goalId).firstOrNull;
    final km = double.tryParse(plannedKm.text.replaceAll(',', '.'));
    final now = DateTime.now();
    var at = finish == null
        ? null
        : DateTime(now.year, now.month, now.day, finish!.hour, finish!.minute);
    if (at != null && at.isBefore(now)) at = at.add(const Duration(days: 1));
    final course = race?.course ?? gpx;
    return LivePublishRequest(
      name: race?.name ?? name.text.trim(),
      description: description.text.trim().isEmpty
          ? null
          : description.text.trim(),
      visibility: visibility,
      race: race,
      route: course == null ? const [] : liveRoute(course),
      plannedM: race?.distanceM ?? (km == null ? gpx?.distanceM : km * 1000),
      expectedFinish: at,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final races = ref.watch(liveRaceOptionsProvider).valueOrNull ?? const [];
    // The race of the day is offered first.
    if (!picked && races.isNotEmpty) {
      goalId = races.first.goalId;
      picked = true;
    }
    final own = goalId == null;
    final canPublish = !own || name.text.trim().isNotEmpty;
    return SheetPage(
      title: l.liveTitle,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (races.isNotEmpty) ...[
            SectionLabel(l.liveRaceToday),
            SectionCard(
              child: RadioGroup<String?>(
                groupValue: goalId,
                onChanged: (v) => setState(() => goalId = v),
                child: Column(
                  children: [
                    for (final r in races)
                      RadioListTile<String?>(
                        key: ValueKey('live-race-${r.goalId}'),
                        contentPadding: EdgeInsets.zero,
                        value: r.goalId,
                        title: Text(r.name),
                        subtitle: Text(
                          [
                            '${(r.distanceM / 1000).toStringAsFixed(1)} km',
                            if (r.elevationM != null)
                              '${r.elevationM!.round()} m ↑',
                            if (r.course != null) l.liveWithRoute,
                          ].join(' · '),
                        ),
                      ),
                    RadioListTile<String?>(
                      key: const ValueKey('live-race-own'),
                      contentPadding: EdgeInsets.zero,
                      value: null,
                      title: Text(l.liveOwnActivity),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (own) ...[
            SectionLabel(l.liveOwnActivity),
            SectionCard(
              child: Column(
                children: [
                  TextField(
                    key: const ValueKey('live-name'),
                    controller: name,
                    maxLength: 80,
                    decoration: InputDecoration(labelText: l.liveName),
                    onChanged: (_) => setState(() {}),
                  ),
                  TextField(
                    controller: description,
                    maxLength: 500,
                    maxLines: 2,
                    decoration: InputDecoration(labelText: l.liveDescription),
                  ),
                  TextField(
                    controller: plannedKm,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(labelText: l.livePlannedKm),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.flag_outlined),
                    title: Text(
                      finish == null
                          ? l.liveExpectedFinish
                          : finish!.format(context),
                    ),
                    onTap: () async {
                      final t = await showTimePicker(
                        context: context,
                        initialTime: finish ?? TimeOfDay.now(),
                      );
                      if (t != null) setState(() => finish = t);
                    },
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.route_outlined),
                    title: Text(
                      gpx == null
                          ? l.liveAddGpx
                          : l.liveGpxAdded(
                              (gpx!.distanceM / 1000).toStringAsFixed(1),
                            ),
                    ),
                    trailing: gpx == null
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(() => gpx = null),
                          ),
                    onTap: () => runUiAction(context, addGpx),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          SectionLabel(l.liveVisibility),
          SectionCard(
            child: RadioGroup<LiveVisibility>(
              groupValue: visibility,
              onChanged: (v) => setState(() => visibility = v!),
              child: Column(
                children: [
                  for (final v in LiveVisibility.values)
                    RadioListTile<LiveVisibility>(
                      contentPadding: EdgeInsets.zero,
                      value: v,
                      title: Text(liveVisibilityLabel(context, v)),
                      subtitle: Text(liveVisibilityHelp(context, v)),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            key: const ValueKey('live-publish'),
            onPressed: canPublish
                ? () => Navigator.pop(context, request(races))
                : null,
            child: Text(l.liveStart),
          ),
          const SizedBox(height: 10),
          Text(
            l.livePublishNote,
            style: TextStyle(color: muted, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }
}

/// The live line under the recording: whether it is published, when it was
/// last sent, the link, and the switch to stop.
class LiveTrackingStrip extends ConsumerWidget {
  const LiveTrackingStrip({super.key, required this.defaultName});
  final String defaultName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final live = ref.watch(liveTrackerProvider);
    final time = DateFormat.Hm();
    final status = switch (live.sync) {
      _ when !live.on => l.livePublishHelp,
      LiveSync.off || LiveSync.waiting => l.liveStatusWaiting,
      LiveSync.sending => l.liveStatusSending,
      LiveSync.synced => [
        l.liveStatusSynced(time.format(live.lastSync!)),
        if (live.nextSync != null) l.liveNextSync(time.format(live.nextSync!)),
      ].join(' · '),
      LiveSync.offline => l.liveStatusOffline,
      LiveSync.failed => l.liveStatusFailed(errorText(live.error ?? '')),
    };
    return Card(
      key: const ValueKey('live-strip'),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
        child: Row(
          children: [
            Icon(
              Icons.podcasts_rounded,
              color: live.activityId != null && live.sync != LiveSync.failed
                  ? mint
                  : muted,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    live.visibility == null
                        ? l.livePublish
                        : '${l.livePublish} · ${liveVisibilityLabel(context, live.visibility!)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(status, style: TextStyle(color: muted, fontSize: 12)),
                ],
              ),
            ),
            if (live.url != null) LiveShareButton(url: live.url!),
            Switch(
              key: const ValueKey('live-switch'),
              value: live.on,
              onChanged: (on) => runUiAction(context, () async {
                if (on) {
                  await openLivePublish(context, ref, defaultName: defaultName);
                } else if (live.activityId == null) {
                  await ref.read(liveTrackerProvider.notifier).forget();
                } else if (await confirmAction(
                  context,
                  l.liveStop,
                  l.liveStopConfirm,
                )) {
                  await ref.read(liveTrackerProvider.notifier).stop();
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shares the page's link; before the start as well, so spectators have it
/// ahead.
class LiveShareButton extends StatelessWidget {
  const LiveShareButton({super.key, required this.url});
  final Uri url;

  @override
  Widget build(BuildContext context) => IconButton(
    key: const ValueKey('live-share'),
    tooltip: context.l10n.liveShare,
    icon: const Icon(Icons.ios_share_rounded),
    onPressed: () {
      final box = context.findRenderObject() as RenderBox?;
      SharePlus.instance.share(
        ShareParams(
          uri: url,
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    },
  );
}
