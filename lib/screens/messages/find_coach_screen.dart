import 'dart:typed_data';

import 'package:fjelia_sync/fjelia_sync.dart'
    show
        CoachListing,
        ListingReview,
        CoachMatch,
        CoachMatchQuery,
        MatchReason,
        fairOrder,
        listingFocus,
        listingLevels,
        matchCoaches;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';
import '../../widgets/person_avatar.dart';

import 'package:fjelia_core/services/sync/sync_tables.dart' show SyncCategory;

import 'coaching_screen.dart' show coachingScopeOrder, scopeName;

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

String listingLevelName(AppLocalizations l, String level) => switch (level) {
  'starting' => l.levelStarting,
  'experienced' => l.levelExperienced,
  'committed' => l.levelCommitted,
  'competing' => l.levelCompeting,
  _ => level,
};

String listingFocusName(AppLocalizations l, String focus) => switch (focus) {
  '5k' => l.focus5k,
  '10k' => l.focus10k,
  'half' => l.focusHalf,
  'marathon' => l.focusMarathon,
  'trail' => l.focusTrail,
  'ultra' => l.focusUltra,
  'sprint' => l.focusSprint,
  'olympic' => l.focusOlympic,
  '70.3' => l.focus703,
  'full' => l.focusFull,
  'road' => l.focusRoad,
  'gravel' => l.focusGravel,
  'mtb' => l.focusMtb,
  'cx' => l.focusCx,
  _ => focus,
};

String listingPaymentName(AppLocalizations l, String p) => switch (p) {
  'paypal' => l.payPaypal,
  'card' => l.payCard,
  'transfer' => l.payTransfer,
  'invoice' => l.payInvoice,
  _ => l.payOther,
};

/// Fjelia's verified badge, set by the directory after a check.
class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key, this.label = false});
  final bool label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    final icon = Icon(Icons.verified, size: 18, color: color);
    if (!label) return icon;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(width: 4),
        Text(
          context.l10n.verifiedBadge,
          style: TextStyle(color: color, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

String _stars(double rating) => '★ ${rating.toStringAsFixed(1)}';

String listingServiceName(AppLocalizations l, String s) => switch (s) {
  'plans' => l.servicePlans,
  'coaching' => l.serviceCoaching,
  'analysis' => l.serviceAnalysis,
  'strength' => l.serviceStrength,
  'nutrition' => l.serviceNutrition,
  'in_person' => l.serviceInPerson,
  _ => s,
};

String _reasonText(AppLocalizations l, MatchReason r, CoachListing c) =>
    switch (r) {
      MatchReason.sport =>
        c.sports.map((s) => listingSportName(l, s)).join(', '),
      MatchReason.focus => l.reasonFocus,
      MatchReason.level => l.reasonLevel,
      MatchReason.language => l.reasonLanguage,
      MatchReason.near => l.reasonNear,
      MatchReason.online => l.reasonOnline,
      MatchReason.budget => l.reasonBudget,
      MatchReason.gender => l.reasonGender,
      MatchReason.services => l.coachOffers,
      MatchReason.freeIntro => l.reasonFreeIntro,
      MatchReason.places => l.reasonPlaces(c.places ?? 0),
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
/// loaded whole and searched on this phone, in a fair order (coaches taking
/// athletes first, then shuffled anew each day), or matched to the
/// athlete's answers by Coach Match, also on this phone. Asking a coach
/// answers their standing invitation; the coach says yes or no.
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

  /// Coach Match's answers, while its results are shown.
  CoachMatchQuery? _match;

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

  Future<void> _coachMatch() async {
    final language = Localizations.localeOf(context).languageCode;
    final q = await showModalBottomSheet<CoachMatchQuery>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _MatchSheet(language: language, initial: _match),
    );
    if (q != null && mounted) setState(() => _match = q);
  }

  Future<void> _open(CoachListing c) async {
    final ask = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _Detail(listing: c),
    );
    if (ask != true || !mounted) return;
    // What they share and a few words, then the request goes out.
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _AskSheet(listing: c),
    );
    if (sent != true || !mounted) return;
    final l10n = context.l10n;
    await showDialog<void>(
      context: context,
      builder: (dialog) => AlertDialog(
        icon: const Icon(Icons.mark_email_read_outlined),
        title: Text(l10n.askSentTitle),
        content: Text(l10n.askSentBody(c.name)),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(l10n.messagesDone),
          ),
        ],
      ),
    );
    // Back in the Coach tab, where the coach waits for their yes.
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    final today = DateTime.now();
    final all = _all ?? const <CoachListing>[];
    final match = _match;
    final List<CoachMatch> shown = match != null
        ? matchCoaches(all, match, today)
        : [
            for (final c in fairOrder(all, today))
              if (c.matches(
                query: _query.text,
                sport: _sport,
                language: _myLanguage ? language : null,
              ))
                CoachMatch(c, 0, const []),
          ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.findCoach)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.auto_awesome_outlined),
                title: Text(l10n.coachMatch),
                subtitle: Text(l10n.coachMatchHelp),
                trailing: match == null
                    ? const Icon(Icons.chevron_right)
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => setState(() => _match = null),
                      ),
                onTap: _coachMatch,
              ),
            ),
          ),
          if (match == null) ...[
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
                        onSelected: (v) =>
                            setState(() => _sport = v ? s : null),
                      ),
                    ),
                ],
              ),
            ),
          ],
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
              child: Text(
                match == null ? l10n.findCoachNone : l10n.coachMatchNone,
                textAlign: TextAlign.center,
              ),
            ),
          for (final m in shown)
            ListTile(
              leading: _Photo(listing: m.listing),
              title: Row(
                children: [
                  Flexible(child: Text(m.listing.name)),
                  if (m.listing.fjeliaVerified) ...[
                    const SizedBox(width: 4),
                    const VerifiedBadge(),
                  ],
                  if (m.listing.rating case final r?) ...[
                    const SizedBox(width: 8),
                    Text(
                      '${_stars(r)} (${m.listing.reviews})',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
              subtitle: Text(
                [
                  if (m.reasons.isNotEmpty)
                    m.reasons
                        .map((r) => _reasonText(l10n, r, m.listing))
                        .join(' · ')
                  else ...[
                    m.listing.sports
                        .map((s) => listingSportName(l10n, s))
                        .join(', '),
                    if (m.listing.region.isNotEmpty) m.listing.region,
                    if (!m.listing.taking) l10n.findCoachNotTaking,
                  ],
                ].join(' · '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(m.listing),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              l10n.directoryOrder,
              style: Theme.of(context).textTheme.bodySmall,
            ),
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

/// A coach's photo, loaded only when shown; their initials without one.
class _Photo extends ConsumerWidget {
  const _Photo({required this.listing, this.radius = 20});
  final CoachListing listing;
  final double radius;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      FutureBuilder<Uint8List?>(
        future: ref.read(messagesProvider.notifier).coachPhoto(listing),
        builder: (context, photo) =>
            PersonAvatar(name: listing.name, photo: photo.data, radius: radius),
      );
}

/// Asking a coach: what they will see, a few optional words, Send. No
/// code: that is for invitations handed over in person.
class _AskSheet extends ConsumerStatefulWidget {
  const _AskSheet({required this.listing});
  final CoachListing listing;

  @override
  ConsumerState<_AskSheet> createState() => _AskSheetState();
}

class _AskSheetState extends ConsumerState<_AskSheet> {
  final _scopes = {SyncCategory.plan, SyncCategory.activities};
  final _note = TextEditingController();
  var _sending = false;
  String? _problem;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _sending = true;
      _problem = null;
    });
    final problem = await ref
        .read(messagesProvider.notifier)
        .askCoach(widget.listing, _scopes, note: _note.text);
    if (!mounted) return;
    if (problem == null) {
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      _sending = false;
      _problem = context.l10n.findCoachUnreachable;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = widget.listing.name;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Photo(listing: widget.listing),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.findCoachAsk,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Fjelia handles no money: how to pay safely, before asking.
              Card(
                child: ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(l10n.safePayTitle),
                  subtitle: Text(l10n.safePayBody),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.coachingShares(name),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              for (final c in coachingScopeOrder)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(scopeName(l10n, c)),
                  value: _scopes.contains(c),
                  onChanged: (on) =>
                      setState(() => on ? _scopes.add(c) : _scopes.remove(c)),
                ),
              const SizedBox(height: 8),
              TextField(
                controller: _note,
                maxLength: 500,
                minLines: 2,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: l10n.askNoteHint(name),
                  border: const OutlineInputBorder(),
                ),
              ),
              if (_problem case final p?)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    p,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: _sending
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  label: Text(l10n.askSend),
                  onPressed: _sending ? null : _send,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What athletes coached at least eight weeks wrote, without their names.
class _Reviews extends ConsumerWidget {
  const _Reviews({required this.coach});
  final String coach;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final day = DateFormat.yMMM(Localizations.localeOf(context).toString());
    return FutureBuilder<List<ListingReview>>(
      future: ref.read(messagesProvider.notifier).coachReviews(coach),
      builder: (context, reviews) {
        final list = reviews.data ?? const [];
        if (list.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Text(
              l10n.reviewsTitle,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            for (final r in list.take(5))
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${'★' * r.stars}${'☆' * (5 - r.stars)} · '
                  '${l10n.coachingSince(day.format(r.since))}'
                  '${r.text.isEmpty ? '' : '\n${r.text}'}',
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Coach Match: a few questions, answered and compared on this phone.
class _MatchSheet extends StatefulWidget {
  const _MatchSheet({required this.language, this.initial});
  final String language;
  final CoachMatchQuery? initial;

  @override
  State<_MatchSheet> createState() => _MatchSheetState();
}

class _MatchSheetState extends State<_MatchSheet> {
  late String? _sport = widget.initial?.sport;
  late String? _focus = widget.initial?.focus;
  late String? _level = widget.initial?.level;
  late String _gender = widget.initial?.gender ?? '';
  late final _place = TextEditingController(text: widget.initial?.place);
  late final _budget = TextEditingController(
    text: widget.initial?.budget?.toString(),
  );

  @override
  void dispose() {
    _place.dispose();
    _budget.dispose();
    super.dispose();
  }

  Widget _choices<T>(
    String title,
    List<T> values,
    T? value,
    String Function(T) name,
    ValueChanged<T?> set,
  ) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final v in values)
              ChoiceChip(
                label: Text(name(v)),
                selected: value == v,
                onSelected: (on) => set(on ? v : null),
              ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final focus = listingFocus[_sport] ?? const <String>[];
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.coachMatch,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                l10n.coachMatchHelp,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              _choices(
                l10n.coachMatchSport,
                _sports,
                _sport,
                (s) => listingSportName(l10n, s),
                (v) => setState(() {
                  _sport = v;
                  _focus = null;
                }),
              ),
              if (focus.isNotEmpty)
                _choices(
                  l10n.coachMatchFocus,
                  focus,
                  _focus,
                  (f) => listingFocusName(l10n, f),
                  (v) => setState(() => _focus = v),
                ),
              _choices(
                l10n.coachMatchLevel,
                listingLevels,
                _level,
                (v) => listingLevelName(l10n, v),
                (v) => setState(() => _level = v),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _place,
                decoration: InputDecoration(labelText: l10n.coachMatchPlace),
              ),
              _choices(
                l10n.coachMatchGender,
                const ['', 'female', 'male'],
                _gender,
                (g) => switch (g) {
                  'female' => l10n.genderFemale,
                  'male' => l10n.genderMale,
                  _ => l10n.genderAny,
                },
                (v) => setState(() => _gender = v ?? ''),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _budget,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l10n.coachMatchBudget),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(
                    context,
                    CoachMatchQuery(
                      sport: _sport,
                      focus: _focus,
                      level: _level,
                      language: widget.language,
                      place: _place.text,
                      gender: _gender,
                      budget: int.tryParse(_budget.text.trim()),
                    ),
                  ),
                  child: Text(l10n.coachMatchShow),
                ),
              ),
            ],
          ),
        ),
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
    final price = switch ((c.priceFrom, c.priceTo)) {
      (final from?, final to?) => l10n.coachPriceRange(from, to, c.currency),
      (final from?, null) => l10n.coachPriceFrom(from, c.currency),
      _ => null,
    };
    // Long qualifications scroll within the sheet.
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Photo(listing: c, radius: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name, style: text.titleLarge),
                      if (c.business.isNotEmpty)
                        Text(c.business, style: text.bodyMedium),
                      if (c.fjeliaVerified) const VerifiedBadge(label: true),
                      if (c.rating case final r?)
                        Text(
                          '${_stars(r)} (${c.reviews})',
                          style: text.bodyMedium,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              [
                c.sports.map((s) => listingSportName(l10n, s)).join(', '),
                if (c.region.isNotEmpty) c.region,
                if (c.online) l10n.findCoachOnline,
                if (c.languages.isNotEmpty)
                  c.languages.map((x) => x.toUpperCase()).join(' '),
                if (c.experienceYears case final y?) l10n.coachYears(y),
                if (c.places case final p? when p > 0) l10n.reasonPlaces(p),
                if (c.freeIntro) l10n.reasonFreeIntro,
              ].join(' · '),
              style: text.bodySmall,
            ),
            if (c.focus.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final f in c.focus)
                    Chip(label: Text(listingFocusName(l10n, f))),
                ],
              ),
            ],
            if (c.levels.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(l10n.coachTakes, style: text.titleSmall),
              Text(c.levels.map((v) => listingLevelName(l10n, v)).join(', ')),
            ],
            if (c.services.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(l10n.coachOffers, style: text.titleSmall),
              Text(
                c.services.map((s) => listingServiceName(l10n, s)).join(', '),
              ),
            ],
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
            if (price != null || c.price.isNotEmpty) ...[
              const SizedBox(height: 8),
              if (price != null) Text(price, style: text.titleSmall),
              if (c.price.isNotEmpty) Text(c.price),
            ],
            if (c.payments.isNotEmpty)
              Text(
                l10n.coachPayment(
                  c.payments.map((p) => listingPaymentName(l10n, p)).join(', '),
                ),
                style: text.bodySmall,
              ),
            if (c.reviews > 0) _Reviews(coach: c.person),
            const SizedBox(height: 16),
            // Wraps on a narrow phone or in a long language.
            OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              overflowAlignment: OverflowBarAlignment.end,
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
