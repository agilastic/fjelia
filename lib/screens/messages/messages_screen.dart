import 'package:fjelia_views/fjelia_views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';
import '../../widgets/app_widgets.dart' show muted;
import '../../widgets/person_avatar.dart';
import 'coaching_screen.dart';
import 'add_coach_screen.dart';
import 'profile_identity.dart' show RecoveryTile;
import 'thread_screen.dart';

/// Messages with the coach and the coach's groups.
class MessagesScreen extends ConsumerStatefulWidget {
  const MessagesScreen({
    super.key,
    this.embedded = false,
    this.archive = false,
  });

  /// Inside the Coach tab, under its own switch: no title bar of its own.
  final bool embedded;

  /// Local Archive folder: archived chats only.
  final bool archive;

  @override
  ConsumerState<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends ConsumerState<MessagesScreen> {
  List<ThreadRow> _threads = const [];
  List<MessagePerson> _contacts = const [];
  List<MessagePerson> _waiting = const [];

  @override
  void initState() {
    super.initState();
    _load();
    ref.read(messagesProvider.notifier).changed();
  }

  Future<void> _load() async {
    final messages = ref.read(messagesProvider.notifier);
    final threads = await messages.threads(archived: widget.archive);
    final contacts = widget.archive
        ? const <MessagePerson>[]
        : await messages.contacts();
    final waiting = widget.archive
        ? const <MessagePerson>[]
        : await messages.waitingCoaches();
    if (!mounted) return;
    setState(() {
      _threads = threads;
      _contacts = contacts;
      _waiting = waiting;
    });
  }

  Future<void> _open(String thread) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ThreadScreen(thread: thread)),
    );
    await _load();
  }

  Future<void> _push(Widget screen) async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => screen));
    await _load();
  }

  Future<void> _write(MessagePerson coach) async {
    final id = await ref.read(messagesProvider.notifier).startDirect(coach);
    await _open(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(messagesProvider.select((s) => s.version), (_, _) => _load());
    final direct = {
      for (final t in _threads)
        if (t.kind == ThreadKind.direct)
          for (final m in t.members) m.person,
    };
    final day = DateFormat.MMMd();
    return Scaffold(
      appBar: widget.embedded
          ? null
          : AppBar(
              title: Text(widget.archive ? l10n.txArchive : l10n.messagesTitle),
            ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(messagesProvider.notifier).relay(data: true),
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            if (ref.watch(messagesProvider).relayProblem != null)
              RelayProblemNote(l10n.messagesRelayProblem),
            if (_threads.isEmpty && _contacts.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l10n.messagesEmpty, textAlign: TextAlign.center),
              ),
            for (final t in _threads)
              ListTile(
                leading: t.kind == ThreadKind.group
                    ? const CircleAvatar(child: Icon(Icons.groups))
                    : PersonAvatar(name: t.title, photo: t.photo),
                title: Text(t.title),
                subtitle: t.lastText == null
                    ? null
                    : Text(
                        t.kind == ThreadKind.group && t.lastSender != null
                            ? '${t.lastSender}: ${t.lastText}'
                            : t.lastText!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                trailing: widget.archive
                    ? IconButton(
                        tooltip: l10n.restore,
                        icon: const Icon(Icons.unarchive_outlined),
                        onPressed: () => ref
                            .read(messagesProvider.notifier)
                            .archiveChat(t.id, archived: false),
                      )
                    : t.unread > 0
                    ? Badge(label: Text('${t.unread}'))
                    : Text(day.format(t.lastAt)),
                onTap: () => _open(t.id),
              ),
            for (final c in _contacts)
              if (!direct.contains(c.person))
                ListTile(
                  leading: PersonAvatar(name: c.shownName, photo: c.photo),
                  title: Text(l10n.messagesWriteTo(c.shownName)),
                  onTap: () => _write(c),
                ),
            // Asked, not answered yet: their yes brings the conversation.
            for (final c in _waiting)
              ListTile(
                leading: PersonAvatar(name: c.shownName, photo: c.photo),
                title: Text(c.shownName),
                subtitle: Text(l10n.coachingWaiting(c.shownName)),
                trailing: const Icon(Icons.hourglass_top, size: 18),
                onTap: () => _push(const CoachingScreen()),
              ),
            // Nobody to write to yet: adding one's coach comes first.
            if (_threads.isEmpty && _contacts.isEmpty && _waiting.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Card(
                  child: ListTile(
                    leading: const Icon(Icons.person_add_alt),
                    title: Text(l10n.addCoach),
                    subtitle: Text(l10n.addCoachTile),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _push(const AddCoachScreen()),
                  ),
                ),
              ),
            // Local Archive folder (not a relay feature).
            if (!widget.archive)
              ListTile(
                leading: const Icon(Icons.archive_outlined),
                title: Text(l10n.txArchive),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _push(const MessagesScreen(archive: true)),
              ),
            // Everything about coaching, in the Coach tab: coaches and what
            // they see, finding one, the recovery code.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
              child: Text(
                l10n.coachingTitle,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.sports),
              title: Text(l10n.coachingMyCoaches),
              subtitle: Text(l10n.coachingSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _push(const CoachingScreen()),
            ),
            if (_threads.isNotEmpty || _contacts.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.person_add_alt),
                title: Text(l10n.addCoach),
                subtitle: Text(l10n.addCoachTile),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _push(const AddCoachScreen()),
              ),
            const RecoveryTile(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.lock_outline, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.messagesPrivacy,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Why messages wait: Fjelia's server did not answer the last time. Said
/// quietly: nothing is lost, they go out by themselves.
class RelayProblemNote extends StatelessWidget {
  const RelayProblemNote(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.cloud_off_outlined, size: 14, color: muted),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: TextStyle(fontSize: 12, color: muted)),
        ),
      ],
    ),
  );
}
