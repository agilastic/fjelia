import 'dart:typed_data';

import 'package:fjelia_sync/fjelia_sync.dart' show CoachListing;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';
import '../../widgets/info_panel.dart';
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

String listingPaymentName(AppLocalizations l, String p) => switch (p) {
  'paypal' => l.payPaypal,
  'card' => l.payCard,
  'transfer' => l.payTransfer,
  'invoice' => l.payInvoice,
  _ => l.payOther,
};

/// Fjelia's verified badge, set by hand after a check of the coach.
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
        Flexible(
          child: Text(
            context.l10n.verifiedBadge,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

/// Fjelia's page for coaches, where an invited coach starts.
const coachesPage = 'https://www.fjelia.com/coaches/';

/// Bring your own coach: the athlete types the code their coach gave
/// them, sees who it is, and asks. There is no list to browse.
class AddCoachScreen extends ConsumerStatefulWidget {
  const AddCoachScreen({super.key});

  @override
  ConsumerState<AddCoachScreen> createState() => _AddCoachScreenState();
}

class _AddCoachScreenState extends ConsumerState<AddCoachScreen> {
  final _code = TextEditingController();
  CoachListing? _coach;
  String? _problem;
  var _finding = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _find() async {
    final l10n = context.l10n;
    setState(() {
      _finding = true;
      _problem = null;
      _coach = null;
    });
    String? problem;
    CoachListing? coach;
    try {
      final messages = ref.read(messagesProvider.notifier);
      coach = await messages.coachByCode(_code.text);
      if (coach == null) problem = l10n.addCoachNotFound;
      // One's own code (the coach side of this same person): nothing to ask.
      await messages.people(); // opens this person
      if (coach != null && coach.person == messages.personId) {
        coach = null;
        problem = l10n.addCoachOwnCode;
      }
    } on Object {
      problem = l10n.addCoachUnreachable;
    }
    if (!mounted) return;
    setState(() {
      _finding = false;
      _coach = coach;
      _problem = problem;
    });
  }

  Future<void> _ask(CoachListing c) async {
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
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.addCoach)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.addCoachHelp),
          const SizedBox(height: 16),
          TextField(
            controller: _code,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            enableSuggestions: false,
            style: text.titleLarge?.copyWith(letterSpacing: 2),
            decoration: InputDecoration(
              labelText: l10n.addCoachCode,
              hintText: 'XXXX-XXXX',
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _find(),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            icon: _finding
                ? const SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.search),
            label: Text(l10n.addCoachFind),
            onPressed: _finding ? null : _find,
          ),
          if (_problem case final p?)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                p,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (_coach case final c?) ...[
            const SizedBox(height: 16),
            _Profile(listing: c, onAsk: () => _ask(c)),
          ],
          const SizedBox(height: 24),
          // No coach code yet: the athlete brings their coach to Fjelia.
          Text(l10n.inviteCoachTitle, style: text.titleSmall),
          const SizedBox(height: 4),
          Builder(
            builder: (button) => OutlinedButton.icon(
              icon: const Icon(Icons.ios_share),
              label: Text(l10n.inviteCoach),
              onPressed: () async {
                final box = button.findRenderObject() as RenderBox?;
                await SharePlus.instance.share(
                  ShareParams(
                    text: l10n.inviteCoachText(coachesPage),
                    sharePositionOrigin: box == null
                        ? null
                        : box.localToGlobal(Offset.zero) & box.size,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(l10n.addCoachForCoaches, style: text.bodySmall),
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
      _problem = context.l10n.addCoachUnreachable;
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

/// Who the code belongs to: what the coach writes about themselves, and
/// Ask.
class _Profile extends ConsumerWidget {
  const _Profile({required this.listing, required this.onAsk});
  final CoachListing listing;
  final VoidCallback onAsk;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = listing;
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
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
                    ],
                  ),
                ),
              ],
            ),
            if (c.sports.isNotEmpty || c.languages.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                [
                  if (c.sports.isNotEmpty)
                    c.sports.map((s) => listingSportName(l10n, s)).join(', '),
                  if (c.languages.isNotEmpty)
                    c.languages.map((x) => x.toUpperCase()).join(' '),
                ].join(' · '),
                style: text.bodySmall,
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
            if (c.price.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(c.price, style: text.titleSmall),
            ],
            if (c.payments.isNotEmpty)
              Text(
                l10n.coachPayment(
                  c.payments.map((p) => listingPaymentName(l10n, p)).join(', '),
                ),
                style: text.bodySmall,
              ),
            const SizedBox(height: 16),
            // Wraps on a narrow phone or in a long language.
            OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      await ref
                          .read(messagesProvider.notifier)
                          .reportCoach(c.person, 'reported in the app');
                      messenger.showSnackBar(
                        InfoPanel(content: Text(l10n.findCoachReported)),
                      );
                    } on Object {
                      messenger.showSnackBar(
                        InfoPanel(content: Text(l10n.addCoachUnreachable)),
                      );
                    }
                  },
                  child: Text(l10n.findCoachReport),
                ),
                FilledButton(onPressed: onAsk, child: Text(l10n.findCoachAsk)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
