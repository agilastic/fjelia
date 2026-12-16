import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/style_provider.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/home_sky.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// The detail views have Status's sky behind their top and a grab handle
/// large enough to take hold of (16 Dec 2026: a plain dark page, a small
/// handle).
void main() {
  testWidgets('a detail page: the sky behind it, a 48 × 5 handle', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [homeSkyProvider.overrideWith(_NoSky.new)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: AppSheetNavigator(
              root: const SheetPage(title: 'Details', child: Text('body')),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(HomeSkyBand), findsOneWidget);
    final handle = tester.getSize(
      find
          .descendant(
            of: find.byType(SheetPage),
            matching: find.byType(Container),
          )
          .first,
    );
    expect(handle, const Size(48, 5));
    expect(find.text('body'), findsOneWidget);
  });
}

/// The sky switched off: its band is there and draws nothing.
class _NoSky extends HomeSkyNotifier {
  @override
  Future<bool> build() async => false;
}
