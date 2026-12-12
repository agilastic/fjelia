import 'package:drift/native.dart';
import 'package:fjelia/db/hilo_archive_database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/hilo_archive_provider.dart';
import 'package:fjelia/screens/settings/hilo_archive_page.dart';
import 'package:fjelia/services/hilo_archive_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'research controls explain limitations and surface archive errors',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final archive = HiloArchiveStore(
        HiloArchiveDatabase(NativeDatabase.memory()),
      );
      addTearDown(archive.close);
      archive.lastError = 'Archive write failed: fixture';
      await tester.pumpWidget(
        ProviderScope(
          overrides: [hiloArchiveProvider.overrideWith((ref) => archive)],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: const Scaffold(body: HiloArchivePage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining(
          'Local blood pressure calculation is not available yet.',
        ),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('hilo-archive-error')),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.byKey(const ValueKey('hilo-archive-error')), findsOneWidget);
      for (final key in [
        'hilo-export-json',
        'hilo-export-markdown',
        'hilo-import-json',
      ]) {
        await tester.scrollUntilVisible(
          find.byKey(ValueKey(key)),
          120,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.byKey(ValueKey(key)), findsOneWidget);
      }
      await tester.scrollUntilVisible(
        find.textContaining('not included in the normal app backup'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
