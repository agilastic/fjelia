import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../l10n/l10n_ext.dart';

/// The short message at the bottom, maybe with one button such as Undo. Every
/// message uses it, so all of them stay equally long and then fade out.
class InfoPanel extends SnackBar {
  InfoPanel({super.key, required Widget content, super.action, super.onVisible})
    : super(
        // With a button, only the button acts: a stray tap must not take
        // the Undo away.
        content: action == null ? _Message(content) : content,
        padding: action == null ? EdgeInsets.zero : null,
        duration: shownFor,
        // Flutter keeps a panel with a button until it is tapped.
        persist: false,
        // Only a floating one fades; a fixed one slides away.
        behavior: SnackBarBehavior.floating,
      );

  static const shownFor = Duration(seconds: 7);
}

/// A message without a button. It may lie over a form's Save, so it goes as
/// soon as it is tapped or the athlete taps into a field to correct it.
class _Message extends StatefulWidget {
  const _Message(this.child);
  final Widget child;
  @override
  State<_Message> createState() => _MessageState();
}

class _MessageState extends State<_Message> {
  @override
  void initState() {
    super.initState();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    super.dispose();
  }

  void _close() => ScaffoldMessenger.of(context).hideCurrentSnackBar();

  void _onPointer(PointerEvent event) {
    if (event is! PointerDownEvent) return;
    final hit = HitTestResult();
    GestureBinding.instance.hitTestInView(hit, event.position, event.viewId);
    if (hit.path.any(
      (e) => switch (e.target) {
        RenderTapRegion(:final groupId) => groupId == EditableText,
        _ => false,
      },
    )) {
      _close();
    }
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: _close,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: widget.child,
    ),
  );
}

/// For a screen whose Undo works only while it is open: the panel closes
/// with the screen.
mixin UndoPanel<T extends StatefulWidget> on State<T> {
  VoidCallback? _close;

  void showUndo(String message, VoidCallback onUndo) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    late final ScaffoldFeatureController<SnackBar, SnackBarClosedReason> panel;
    // Not while the tree is being built or torn down.
    void close() => scheduleMicrotask(() {
      if (messenger.mounted) panel.close();
    });
    panel = messenger.showSnackBar(
      InfoPanel(
        content: Text(message),
        action: SnackBarAction(
          label: context.l10n.undo,
          onPressed: () {
            if (mounted) onUndo();
          },
        ),
        // Only the panel on show can be closed, not one still waiting.
        onVisible: () => mounted ? _close = close : close(),
      ),
    );
    unawaited(
      panel.closed.then((_) {
        if (_close == close) _close = null;
      }),
    );
  }

  @override
  void dispose() {
    _close?.call();
    super.dispose();
  }
}
