import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';
import 'app_widgets.dart';

/// A connection always opens a page. Pairing and scanning live on that page.
class ConnectionCard extends StatelessWidget {
  const ConnectionCard({
    super.key,
    required this.label,
    required this.connected,
    required this.screen,
    this.detail,
    this.disconnect,
  });

  final String label;
  final bool connected;
  final Widget screen;
  final String? detail;
  final Future<void> Function()? disconnect;

  @override
  Widget build(BuildContext context) => SectionCard(
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: Icon(Icons.link, color: connected ? mint : muted),
      title: Text(label),
      subtitle: Text(
        detail ??
            (connected ? context.l10n.connected : context.l10n.notConnected),
        style: TextStyle(color: muted, fontSize: 10),
      ),
      trailing: connected && disconnect != null
          ? TextButton(
              onPressed: () async {
                if (await confirmAction(
                      context,
                      context.l10n.disconnectLabel(label),
                      context.l10n.yourSavedMeasurementsWillRemain,
                    ) &&
                    context.mounted) {
                  await runUiAction(context, disconnect!);
                }
              },
              child: Text(
                context.l10n.disconnect,
                style: const TextStyle(color: Colors.redAccent, fontSize: 10),
              ),
            )
          : Text(
              connected ? context.l10n.manage : context.l10n.connect,
              style: const TextStyle(color: mint, fontSize: 11),
            ),
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => screen)),
    ),
  );
}
