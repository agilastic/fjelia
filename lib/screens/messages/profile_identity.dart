import 'dart:typed_data';

import 'package:fjelia_sync/fjelia_sync.dart'
    show RestoreProblem, maxProfilePhotoBytes;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/messages_provider.dart';
import '../../widgets/app_widgets.dart';
import '../../widgets/info_panel.dart';
import '../../widgets/person_avatar.dart';

/// Continues this phone as the person of a recovery code.
Future<void> showRestoreDialog(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final code = await showDialog<String>(
    context: context,
    builder: (_) => const _RestoreDialog(),
  );
  if (code == null || code.trim().isEmpty) return;
  final problem = await ref.read(messagesProvider.notifier).restore(code);
  if (!context.mounted || problem == null) return;
  ScaffoldMessenger.of(context).showSnackBar(
    InfoPanel(
      content: Text(
        problem == RestoreProblem.unreachable
            ? l10n.messagesRecoveryUnreachable
            : l10n.messagesRestoreWrong,
      ),
    ),
  );
}

/// The Coach tab's recovery row: make a code once someone coaches you, or
/// continue as the person of one on a new phone.
class RecoveryTile extends ConsumerWidget {
  const RecoveryTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final hasPeople = ref.watch(messagesProvider).hasCoach;
    return hasPeople
        ? ListTile(
            leading: const Icon(Icons.key_outlined),
            title: Text(l10n.messagesRecoveryMake),
            subtitle: Text(l10n.messagesRecoveryHelp),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showNewRecoveryCode(context, ref),
          )
        : ListTile(
            leading: const Icon(Icons.restore),
            title: Text(l10n.messagesRestore),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showRestoreDialog(context, ref),
          );
  }
}

/// Makes a recovery code and shows it once, to write down.
Future<void> showNewRecoveryCode(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final code = await ref.read(messagesProvider.notifier).newRecoveryCode();
  if (!context.mounted) return;
  if (code == null) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(InfoPanel(content: Text(l10n.messagesRecoveryUnreachable)));
    return;
  }
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: Text(l10n.messagesRecovery),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SelectableText(
            code,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Menlo',
              fontSize: 18,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(l10n.messagesRecoveryShown),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Clipboard.setData(ClipboardData(text: code)),
          child: Text(l10n.messagesCopy),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.messagesDone),
        ),
      ],
    ),
  );
}

/// Settings › Profile: what coaches and athletes see of this person, their
/// name and photo; going out only when they changed, never while typing.
/// Coaching itself (coaches, sharing, the recovery code) is in the Coach tab.
class ProfileIdentityCard extends ConsumerStatefulWidget {
  const ProfileIdentityCard({super.key});

  @override
  ConsumerState<ProfileIdentityCard> createState() =>
      _ProfileIdentityCardState();
}

class _ProfileIdentityCardState extends ConsumerState<ProfileIdentityCard> {
  Uint8List? _photo;
  String _name = '';

  MessagesNotifier get _messages => ref.read(messagesProvider.notifier);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _messages.ready();
    final photo = await _messages.photo();
    if (mounted) {
      setState(() {
        _photo = photo;
        _name = _messages.name;
      });
    }
  }

  Future<void> _editName() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initial: _name),
    );
    if (name == null) return;
    await _messages.rename(name);
    await _load();
  }

  Future<void> _changePhoto() async {
    final l10n = context.l10n;
    final remove = await showModalBottomSheet<bool>(
      context: context,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.messagesChoosePhoto),
              onTap: () => Navigator.pop(sheet, false),
            ),
            if (_photo != null)
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: Text(l10n.messagesRemovePhoto),
                onTap: () => Navigator.pop(sheet, true),
              ),
          ],
        ),
      ),
    );
    if (remove == null) return;
    if (remove) {
      await _messages.setPhoto(null);
    } else {
      // Small before it travels: a profile photo is shown small anyway.
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 256,
        maxHeight: 256,
        imageQuality: 80,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (bytes.length > maxProfilePhotoBytes) return;
      await _messages.setPhoto(bytes);
    }
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(messagesProvider.select((s) => s.version), (_, _) => _load());
    TextStyle small() => TextStyle(fontSize: 11, color: muted);
    return SectionCard(
      child: Column(
        children: [
          ListTile(
            leading: InkWell(
              customBorder: const CircleBorder(),
              onTap: _changePhoto,
              child: Semantics(
                button: true,
                label: l10n.messagesChoosePhoto,
                child: PersonAvatar(name: _name, photo: _photo),
              ),
            ),
            title: Text(_name.isEmpty ? l10n.messagesYourName : _name),
            subtitle: Text(l10n.messagesYourNameHelp, style: small()),
            trailing: Icon(Icons.edit_outlined, size: 16, color: muted),
            onTap: _editName,
          ),
        ],
      ),
    );
  }
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});
  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _field = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.messagesYourName),
      content: TextField(
        controller: _field,
        autofocus: true,
        maxLength: 80,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          helperText: l10n.messagesYourNameHelp,
          counterText: '',
        ),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.coachingCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _field.text),
          child: Text(l10n.messagesDone),
        ),
      ],
    );
  }
}

class _RestoreDialog extends StatefulWidget {
  const _RestoreDialog();

  @override
  State<_RestoreDialog> createState() => _RestoreDialogState();
}

class _RestoreDialogState extends State<_RestoreDialog> {
  final _field = TextEditingController();

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.messagesRestore),
      content: TextField(
        controller: _field,
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        autocorrect: false,
        decoration: InputDecoration(hintText: l10n.messagesRestoreHint),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(context, _field.text),
          child: Text(l10n.messagesDone),
        ),
      ],
    );
  }
}
