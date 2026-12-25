import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';

/// The short message at the bottom, maybe with one button such as Undo. Every
/// message uses it, so all of them stay equally long and then fade out.
class InfoPanel extends SnackBar {
  const InfoPanel({
    super.key,
    required super.content,
    super.action,
    super.onVisible,
  }) : super(
         duration: shownFor,
         // Flutter keeps a panel with a button until it is tapped.
         persist: false,
         // Only a floating one fades; a fixed one slides away.
         behavior: SnackBarBehavior.floating,
       );

  static const shownFor = Duration(seconds: 7);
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
