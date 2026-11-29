import 'package:fjelia_sync/fjelia_sync.dart' show CoachListing;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';
import '../../widgets/person_avatar.dart';
import 'coaching_screen.dart';

/// The sports a listing names, in the app's words.
String listingSportName(AppLocalizations l, String sport) => switch (sport) {
  'running' => l.running,
  'trail_running' => l.trailRunning,
  'cycling' => l.cycling,
  'triathlon' => l.triathlon,
  'swimming' => l.swimming,
  'rowing' => l.rowing,
  'cross_country_skiing' => l.nordicClassic,
  'strength' => l.strength,
  _ => sport,
};

const _sports = [
  'running',
  'trail_running',
  'cycling',
  'triathlon',
  'swimming',
  'rowing',
  'cross_country_skiing',
  'strength',
];

/// Coach › Find a coach: everyone listed in Fjelia's coach directory,
/// loaded whole and searched on this phone, so nobody learns whom the
/// athlete looks for. Asking a coach answers their standing invitation;
/// the coach says yes or no.
class FindCoachScreen extends ConsumerStatefulWidget {
  const FindCoachScreen({super.key});

  @override
  ConsumerState<FindCoachScreen> createState() => _FindCoachScreenState();
}

class _FindCoachScreenState extends ConsumerState<FindCoachScreen> {
  List<CoachListing>? _all;
  var _unreachable = false;
  final _query = TextEditingController();
  String? _sport;
  var _myLanguage = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final all = await ref.read(messagesProvider.notifier).coachDirectory();
      if (mounted) setState(() => _all = all);
    } on Object {
      if (mounted) setState(() => _unreachable = true);
    }
  }

  Future<void> _open(CoachListing c) async {
    final ask = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _Detail(listing: c),
    );
    if (ask == true && mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CoachingScreen(invite: c.invite.toUri().toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    final shown = [
      for (final c in _all ?? const <CoachListing>[])
        if (c.matches(
          query: _query.text,
          sport: _sport,
          language: _myLanguage ? language : null,
        ))
          c,
    ]..sort((a, b) => (b.taking ? 1 : 0) - (a.taking ? 1 : 0));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.findCoach)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _query,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.findCoachSearch,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                FilterChip(
                  label: Text(l10n.findCoachMyLanguage),
                  selected: _myLanguage,
                  onSelected: (v) => setState(() => _myLanguage = v),
                ),
                for (final s in _sports)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                      label: Text(listingSportName(l10n, s)),
                      selected: _sport == s,
                      onSelected: (v) => setState(() => _sport = v ? s : null),
                    ),
                  ),
              ],
            ),
          ),
          if (_unreachable)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l10n.findCoachUnreachable),
            )
          else if (_all == null)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (shown.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l10n.findCoachNone, textAlign: TextAlign.center),
            ),
          for (final c in shown)
            ListTile(
              leading: PersonAvatar(name: c.name, photo: null),
              title: Text(c.name),
              subtitle: Text(
                [
                  c.sports.map((s) => listingSportName(l10n, s)).join(', '),
                  if (c.region.isNotEmpty) c.region,
                  if (!c.taking) l10n.findCoachNotTaking,
                ].join(' · '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(c),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.findCoachPrivacy,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// A coach's entry: what they write about themselves, and Ask.
class _Detail extends ConsumerWidget {
  const _Detail({required this.listing});
  final CoachListing listing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = listing;
    final text = Theme.of(context).textTheme;
    // Long qualifications scroll within the sheet.
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.name, style: text.titleLarge),
            const SizedBox(height: 4),
            Text(
              [
                c.sports.map((s) => listingSportName(l10n, s)).join(', '),
                if (c.region.isNotEmpty) c.region,
                if (c.online) l10n.findCoachOnline,
                if (c.languages.isNotEmpty)
                  c.languages.map((x) => x.toUpperCase()).join(' '),
              ].join(' · '),
              style: text.bodySmall,
            ),
            if (c.about.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(c.about),
            ],
            if (c.qualifications.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(l10n.findCoachQualifications, style: text.titleSmall),
              const SizedBox(height: 4),
              Text(c.qualifications),
              Text(l10n.findCoachQualificationsNote, style: text.bodySmall),
            ],
            if (c.price.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(c.price, style: text.titleSmall),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                TextButton(
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    Navigator.pop(context, false);
                    try {
                      await ref
                          .read(messagesProvider.notifier)
                          .reportCoach(c.person, 'reported in the app');
                      messenger.showSnackBar(
                        SnackBar(content: Text(l10n.findCoachReported)),
                      );
                    } on Object {
                      messenger.showSnackBar(
                        SnackBar(content: Text(l10n.findCoachUnreachable)),
                      );
                    }
                  },
                  child: Text(l10n.findCoachReport),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: c.taking
                      ? () => Navigator.pop(context, true)
                      : null,
                  child: Text(
                    c.taking ? l10n.findCoachAsk : l10n.findCoachNotTaking,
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
