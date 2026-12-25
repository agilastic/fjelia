import 'dart:typed_data';

import 'package:fjelia_views/fjelia_views.dart';
import 'package:fjelia_ui/fjelia_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';
import '../../theme/fjelia_style.dart';
import '../../widgets/app_widgets.dart' show mint;
import '../../widgets/info_panel.dart';
import '../../widgets/person_avatar.dart';
import 'messages_screen.dart' show RelayProblemNote;

/// One conversation: with the coach, or a coach's group.
class ThreadScreen extends ConsumerStatefulWidget {
  const ThreadScreen({super.key, required this.thread});
  final String thread;

  @override
  ConsumerState<ThreadScreen> createState() => _ThreadScreenState();
}

class _ThreadScreenState extends ConsumerState<ThreadScreen> {
  ThreadRow? _row;
  List<StoredEvent> _events = const [];
  Map<String, MessagePerson> _people = const {};
  final _text = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final messages = ref.read(messagesProvider.notifier);
    final row = (await messages.threads())
        .where((t) => t.id == widget.thread)
        .firstOrNull;
    final events = await messages.openThread(widget.thread);
    final people = await messages.people();
    if (!mounted) return;
    setState(() {
      _row = row;
      _events = events;
      _people = people;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
    });
  }

  Future<void> _send() async {
    if (_text.text.trim().isEmpty) return;
    final text = _text.text;
    _text.clear();
    await ref.read(messagesProvider.notifier).send(widget.thread, text);
    await _load();
  }

  /// A photo from the library, made small, with what is typed.
  Future<void> _sendPhoto() async {
    final l10n = context.l10n;
    // From the library, or taken now.
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.messagesChoosePhoto),
              onTap: () => Navigator.pop(sheet, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.messagesTakePhoto),
              onTap: () => Navigator.pop(sheet, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final picked = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1280,
      maxHeight: 1280,
      imageQuality: 75,
    );
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    if (bytes.length > maxPhotoBytes) return;
    final text = _text.text;
    _text.clear();
    await ref
        .read(messagesProvider.notifier)
        .sendPhoto(widget.thread, bytes, text: text);
    await _load();
  }

  /// All group members: names + pictures (`MessagePerson.photo`).
  List<FjeliaGroupMember> _groupMembers(ThreadRow row) => [
    for (final m in row.members)
      FjeliaGroupMember(
        name: _people[m.person]?.shownName ?? m.name,
        person: m.person,
        photo: _people[m.person]?.photo,
      ),
  ];

  /// Share, and Save to Photos with a word on how it went.
  List<Widget> _imageActions(Uint8List bytes) => [
    IconButton(
      tooltip: context.l10n.messagesShare,
      icon: const Icon(Icons.share),
      onPressed: () => fjeliaShareImage(bytes),
    ),
    IconButton(
      tooltip: context.l10n.messagesSavePhoto,
      icon: const Icon(Icons.download),
      onPressed: () async {
        final l10n = context.l10n;
        final messenger = ScaffoldMessenger.of(context);
        final saved = await fjeliaSaveImageToGallery(bytes);
        messenger.showSnackBar(
          InfoPanel(
            content: Text(
              saved ? l10n.messagesPhotoSaved : l10n.messagesPhotoNotSaved,
            ),
          ),
        );
      },
    ),
  ];

  Future<void> _archive() async {
    await ref
        .read(messagesProvider.notifier)
        .archiveChat(widget.thread, archived: _row?.archived != true);
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(d.l10n.txDeleteChatQ),
        content: Text(d.l10n.txDeleteChatBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(d.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(d.l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(messagesProvider.notifier).deleteChat(widget.thread);
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _leave() async {
    await ref.read(messagesProvider.notifier).leave(widget.thread);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(messagesProvider.select((s) => s.version), (_, _) => _load());
    final row = _row;
    final me = ref.read(messagesProvider.notifier).personId;
    final member = row?.members.any((m) => m.person == me) ?? false;
    // As this person knows them now, else as the thread named them.
    String nameOf(String person) => person == me
        ? l10n.messagesYou
        : _people[person]?.shownName ??
              row?.members.where((m) => m.person == person).firstOrNull?.name ??
              '?';
    String? change(ThreadEvent e) {
      final who = nameOf(e.sender);
      final names = e.members.map((m) => m.name).join(', ');
      return switch (e.type) {
        EventType.created when e.kind == ThreadKind.group =>
          l10n.messagesStarted(who, e.title ?? ''),
        EventType.added => l10n.messagesAdded(who, names),
        EventType.removed => l10n.messagesRemoved(who, names),
        EventType.left => l10n.messagesLeft(who),
        EventType.renamed => l10n.messagesRenamed(who, e.title ?? ''),
        _ => null,
      };
    }

    final time = DateFormat.MMMd().add_Hm();
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            if (row != null && row.kind == ThreadKind.direct) ...[
              // coach/owner picture on top of chat -> zoom
              GestureDetector(
                onTap: () {
                  final photo = row.photo;
                  if (photo == null) return;
                  showFjeliaImageViewer(
                    context,
                    image: MemoryImage(photo),
                    title: row.title,
                    actions: _imageActions(photo),
                  );
                },
                child: PersonAvatar(
                  name: row.title,
                  photo: row.photo,
                  radius: 16,
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(row?.title ?? '', overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        bottom: row?.kind == ThreadKind.group
            ? PreferredSize(
                preferredSize: const Size.fromHeight(52),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: FjeliaGroupMembers(members: _groupMembers(row!)),
                ),
              )
            : null,
        actions: [
          PopupMenuButton<void>(
            itemBuilder: (_) => [
              if (row != null &&
                  row.kind == ThreadKind.group &&
                  member &&
                  !row.mine)
                PopupMenuItem(
                  onTap: _leave,
                  child: Text(l10n.messagesLeaveGroup),
                ),
              // Ended coaching/chat: local archive or delete.
              PopupMenuItem(
                onTap: _archive,
                child: Text(
                  row?.archived == true
                      ? l10n.txRestoreChat
                      : l10n.txArchiveChat,
                ),
              ),
              PopupMenuItem(onTap: _delete, child: Text(l10n.txDeleteChat)),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (ref.watch(messagesProvider).relayProblem != null)
            RelayProblemNote(l10n.messagesRelayProblem),
          Expanded(
            child: ListView(
              controller: _scroll,
              padding: const EdgeInsets.all(12),
              children: [
                for (final s in _events)
                  if (s.event.type == EventType.text)
                    Padding(
                      // space between bubbles; CardTheme margin is zero
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Align(
                        alignment: s.event.sender == me
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.sizeOf(context).width * .78,
                          ),
                          child: Card(
                            // Fjelia Aurora: calm panel, accent edge, readable
                            // `fjInk`; no light-blue `primaryContainer`.
                            color: s.event.sender == me
                                ? fjPanel
                                : scheme.surfaceContainerHighest,
                            shape: s.event.sender == me
                                ? RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: fjEdge([fjAccent(mint)]),
                                  )
                                : null,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (row?.kind == ThreadKind.group &&
                                      s.event.sender != me)
                                    Text(
                                      nameOf(s.event.sender),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall,
                                    ),
                                  if (s.event.photo case final photo?)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      child: GestureDetector(
                                        onTap: () => showFjeliaImageViewer(
                                          context,
                                          image: MemoryImage(photo.bytes),
                                          title: nameOf(s.event.sender),
                                          actions: _imageActions(photo.bytes),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.memory(
                                            photo.bytes,
                                            gaplessPlayback: true,
                                          ),
                                        ),
                                      ),
                                    ),
                                  if ((s.event.text ?? '').isNotEmpty)
                                    Text(
                                      s.event.text!,
                                      style: s.event.sender == me
                                          ? TextStyle(color: fjInk)
                                          : null,
                                    ),
                                  Text(
                                    s.outgoing && !s.relayed
                                        ? '${time.format(s.event.sent.toLocal())} · ${l10n.messagesWaiting}'
                                        : time.format(s.event.sent.toLocal()),
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: s.event.sender == me
                                              ? fjMuted
                                              : null,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  else if (change(s.event) case final line?)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        line,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: member
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: l10n.messagesChoosePhoto,
                          icon: const Icon(Icons.photo_outlined),
                          onPressed: _sendPhoto,
                        ),
                        Expanded(
                          child: TextField(
                            controller: _text,
                            minLines: 1,
                            maxLines: 5,
                            maxLength: maxTextLength,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: InputDecoration(
                              hintText: l10n.messagesHint,
                              counterText: '',
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.messagesSend,
                          icon: const Icon(Icons.send),
                          onPressed: _send,
                        ),
                      ],
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(l10n.messagesGone),
                  ),
          ),
        ],
      ),
    );
  }
}
