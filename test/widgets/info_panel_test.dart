import 'dart:io';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/widgets/info_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final undo in [true, false]) {
    testWidgets('fades out after 7 seconds, button: $undo', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  InfoPanel(
                    content: const Text('Run deleted'),
                    action: undo
                        ? SnackBarAction(label: 'Undo', onPressed: () {})
                        : null,
                  ),
                ),
                child: const Text('Delete'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Delete'));
      await tester.pump();
      // In, and the 7 seconds begin.
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 6900));
      expect(find.text('Run deleted'), findsOneWidget);
      if (undo) {
        expect(
          tester.getCenter(find.text('Undo')).dx,
          greaterThan(tester.getCenter(find.text('Run deleted')).dx),
        );
      }

      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump();
      final opacities = <double>[];
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 10));
        final fades = find.ancestor(
          of: find.text('Run deleted'),
          matching: find.descendant(
            of: find.byType(SnackBar),
            matching: find.byType(FadeTransition),
          ),
        );
        for (final f in tester.widgetList<FadeTransition>(fades)) {
          opacities.add(f.opacity.value);
        }
      }
      expect(opacities.any((o) => o > 0 && o < 1), isTrue);
      await tester.pumpAndSettle();
      expect(find.text('Run deleted'), findsNothing);
    });
  }

  for (final wait in [50, 1000]) {
    testWidgets('undo closes with its screen, left after $wait ms', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(builder: (_) => const _Editor()),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove'));
      await tester.pump();
      await tester.pump(Duration(milliseconds: wait));
      expect(find.text('Set removed'), findsWidgets);
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('Open'), findsOneWidget);
      expect(find.text('Set removed'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  for (final undo in [true, false]) {
    for (final field in [true, false]) {
      testWidgets(
        'tapped (${field ? 'a field' : 'the panel'}), button: $undo',
        (tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: Builder(
                  builder: (context) => Column(
                    children: [
                      const TextField(),
                      TextButton(
                        onPressed: () =>
                            ScaffoldMessenger.of(context).showSnackBar(
                              InfoPanel(
                                content: const Text('Not saved'),
                                action: undo
                                    ? SnackBarAction(
                                        label: 'Undo',
                                        onPressed: () {},
                                      )
                                    : null,
                              ),
                            ),
                        child: const Text('Save'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          await tester.tap(find.text('Save'));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 400));
          await tester.tap(
            field ? find.byType(TextField) : find.text('Not saved'),
          );
          for (var i = 0; i < 10; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
          // Only the message without a button goes early.
          expect(find.text('Not saved'), undo ? findsOneWidget : findsNothing);
          await tester.pump(const Duration(seconds: 8));
          await tester.pumpAndSettle();
        },
      );
    }
  }

  test('every message at the bottom is an InfoPanel', () {
    final own = RegExp(r'(?<![A-Za-z])SnackBar\(');
    expect([
      for (final f in Directory('lib').listSync(recursive: true))
        if (f is File &&
            f.path.endsWith('.dart') &&
            !f.path.endsWith('info_panel.dart') &&
            own.hasMatch(f.readAsStringSync()))
          f.path,
    ], isEmpty);
  });
}

class _Editor extends StatefulWidget {
  const _Editor();
  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> with UndoPanel {
  @override
  Widget build(BuildContext context) => Scaffold(
    body: TextButton(
      onPressed: () => showUndo('Set removed', () => setState(() {})),
      child: const Text('Remove'),
    ),
  );
}
