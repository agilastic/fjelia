import 'package:fjelia_views/fjelia_views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';

/// The comments on a session between this athlete and their coach, and
/// writing one. Shown only once there is a coach.
class SessionComments extends ConsumerStatefulWidget {
  const SessionComments({super.key, required this.about});
  final ThreadAbout about;

  @override
  ConsumerState<SessionComments> createState() => _SessionCommentsState();
}

class _SessionCommentsState extends ConsumerState<SessionComments> {
  List<Comment> _comments = const [];
  final _text = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final comments = await ref
        .read(messagesProvider.notifier)
        .comments(widget.about.id);
    if (mounted) setState(() => _comments = comments);
  }

  Future<void> _send() async {
    final text = _text.text;
    if (text.trim().isEmpty) return;
    _text.clear();
    await ref.read(messagesProvider.notifier).comment(widget.about, text);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(messagesProvider.select((s) => s.version), (_, _) => _load());
    if (!ref.watch(messagesProvider).hasCoach) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final time = DateFormat.MMMd().add_Hm();
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.sessionComments, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          for (final c in _comments)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${c.mine ? l10n.messagesYou : c.author} · '
                    '${time.format(c.at)}'
                    '${c.waiting ? ' · ${l10n.messagesWaiting}' : ''}',
                    style: theme.textTheme.labelSmall,
                  ),
                  Text(c.text),
                ],
              ),
            ),
          TextField(
            controller: _text,
            minLines: 1,
            maxLines: 4,
            maxLength: maxTextLength,
            decoration: InputDecoration(
              hintText: l10n.sessionCommentHint,
              counterText: '',
              suffixIcon: IconButton(
                tooltip: l10n.messagesSend,
                icon: const Icon(Icons.send),
                onPressed: _send,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
