import '../theme/fjelia_style.dart';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'app_widgets.dart';

/// Shared presentation for settings sheets, separate from dashboard cards.
class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.title,
    required this.child,
    this.showBack = true,
    this.largeTitle = false,
  });
  final String title;
  final Widget child;
  final bool showBack, largeTitle;

  @override
  Widget build(BuildContext context) => SheetPage(
    title: title,
    showHeader: false,
    backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
    child: Column(
      children: [
        SizedBox(
          height: 62,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (showBack)
                  _NavigationButton(
                    icon: Icons.chevron_left,
                    label: AppLocalizations.of(context).back,
                  )
                else
                  const SizedBox(width: 40),
                Expanded(
                  child: Text(
                    largeTitle ? '' : title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                _NavigationButton(
                  icon: Icons.close,
                  label: AppLocalizations.of(context).close,
                  closesSheet: true,
                ),
              ],
            ),
          ),
        ),
        if (largeTitle)
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 8),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -.6,
                ),
              ),
            ),
          ),
        Expanded(child: child),
      ],
    ),
  );
}

class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.icon,
    required this.label,
    this.closesSheet = false,
  });
  final IconData icon;
  final String label;

  /// Closes the whole settings sheet, not only this page.
  final bool closesSheet;
  @override
  Widget build(BuildContext context) => IconButton.filledTonal(
    tooltip: label,
    onPressed: () {
      final sheet = AppSheetNavigator.maybeOf(context);
      if (sheet != null && closesSheet) {
        sheet.close();
      } else {
        Navigator.pop(context);
      }
    },
    style: IconButton.styleFrom(
      backgroundColor: duo(0xFF252527, 0xFFEEF1F5),
      foregroundColor: fjInk,
      fixedSize: const Size(40, 40),
    ),
    icon: Icon(icon, size: 22),
  );
}

class SettingsGroup extends StatelessWidget {
  const SettingsGroup({
    super.key,
    required this.children,
    this.title,
    this.footer,
    this.dividerIndent = 16,
  });
  final List<Widget> children;
  final String? title, footer;
  final double dividerIndent;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              title!,
              style: TextStyle(
                color: muted,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
          ),
        Material(
          color: duo(0xFF242426, 0xFFEEF1F5),
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: ListTileTheme(
            data: ListTileThemeData(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 3,
              ),
              minTileHeight: 54,
              minLeadingWidth: 30,
              horizontalTitleGap: 12,
              titleTextStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: duo(0xFFF2F2F7, 0xFF1F2937),
                fontSize: 16,
                fontWeight: FontWeight.w400,
                letterSpacing: 0,
              ),
              subtitleTextStyle: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(
                    color: muted,
                    fontSize: 13,
                    height: 1.35,
                    letterSpacing: 0,
                  ),
              iconColor: muted,
            ),
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      thickness: .5,
                      indent: dividerIndent,
                      color: duo(0xFF424245, 0xFFC9CED6),
                    ),
                  children[i],
                ],
              ],
            ),
          ),
        ),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              footer!,
              style: TextStyle(
                color: muted,
                fontSize: 13,
                height: 1.35,
                letterSpacing: 0,
              ),
            ),
          ),
      ],
    ),
  );
}

class SettingsIcon extends StatelessWidget {
  const SettingsIcon(this.icon, this.color, {super.key});
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    width: 30,
    height: 30,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withValues(alpha: .26), duo(0xFF161618, 0xFFF7F8FA)],
      ),
      border: Border.all(color: fjInk.withValues(alpha: .13), width: .7),
    ),
    child: Icon(icon, color: color, size: 20),
  );
}
