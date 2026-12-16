import 'dart:io';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/style_provider.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/home_sky.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// The detail views: plain black, with a grab handle large enough to take
/// hold of (16 Dec 2026).
void main() {
  testWidgets('a detail page: plain, a 48 × 5 handle', (tester) async {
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
    expect(find.byType(HomeSkyBand), findsNothing);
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

  // 16 Dec 2026: every detail view black, as the biological age's; ten of
  // them had a grey page (`panel`).
  test('no detail view sets a grey page of its own', () {
    final grey = <String>[];
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final text = f.readAsStringSync();
      for (final m in RegExp(r'SheetPage\(').allMatches(text)) {
        final call = text.substring(
          m.start,
          (m.start + 600).clamp(0, text.length),
        );
        final next = call.indexOf('SheetPage(', 1);
        final own = next < 0 ? call : call.substring(0, next);
        if (own.contains('backgroundColor: panel')) grey.add(f.path);
      }
    }
    expect(grey, isEmpty);
  });
}

/// The sky switched off: its band is there and draws nothing.
class _NoSky extends HomeSkyNotifier {
  @override
  Future<bool> build() async => false;
}
