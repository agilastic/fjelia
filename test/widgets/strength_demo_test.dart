import 'dart:io';
import 'dart:ui' as ui;

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/models/strength_workout.dart';
import 'package:fjelia/widgets/strength_demo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Paints the demonstrations. With FJELIA_UI_PREVIEW_DIR set, also writes
/// contact sheets (each exercise at its key poses and in between) for
/// review.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every built-in exercise has a demonstration', () {
    expect(
      builtInStrengthVariants.map((v) => v.id).toSet(),
      StrengthExerciseDemo.ids.toSet(),
    );
    for (final id in StrengthExerciseDemo.ids) {
      expect(StrengthExerciseDemo.cueOf(id), isNotEmpty, reason: id);
    }
  });

  test('every pose paints, through the whole loop', () async {
    final dir = Platform.environment['FJELIA_UI_PREVIEW_DIR'];
    final ids = StrengthExerciseDemo.ids.toList();
    const cell = Size(230, 190), columns = 4, rows = 6;
    for (var page = 0; page * rows < ids.length; page++) {
      final chunk = ids.skip(page * rows).take(rows).toList();
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      canvas.drawRect(
        Rect.fromLTWH(0, 0, cell.width * columns, cell.height * chunk.length),
        Paint()..color = const Color(0xFF202020),
      );
      for (var r = 0; r < chunk.length; r++) {
        final id = chunk[r];
        final keys = strengthDemoKeyTimes(id);
        final times = [
          keys[0],
          (keys[0] + keys[1]) / 2 + .4,
          keys[1],
          keys.length > 2 ? keys[2] : keys[1] + 1.2,
        ];
        for (var c = 0; c < columns; c++) {
          canvas.save();
          canvas.translate(c * cell.width, r * cell.height);
          paintStrengthDemo(canvas, cell, id, times[c]);
          if (c == 0) {
            TextPainter(
                text: TextSpan(
                  text: id,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                textDirection: TextDirection.ltr,
              )
              ..layout()
              ..paint(canvas, const Offset(4, 2));
          }
          canvas.restore();
        }
      }
      final image = await recorder.endRecording().toImage(
        (cell.width * columns).round(),
        (cell.height * chunk.length).round(),
      );
      if (dir != null) {
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        await File('$dir/strength-demos-$page.png')
            .writeAsBytes(png!.buffer.asUint8List());
      }
    }
  });

  test(
    'the muscles an exercise works glow on the figure, and only those',
    () async {
      Future<int> glowing(Set<String> primary) async {
        const size = Size(240, 200);
        final recorder = ui.PictureRecorder();
        final canvas = Canvas(recorder);
        canvas.drawRect(
          Offset.zero & size,
          Paint()..color = const Color(0xFF202020),
        );
        paintStrengthDemo(
          canvas,
          size,
          'back_squat',
          strengthDemoKeyTimes('back_squat')[1],
          primary: primary,
        );
        final image = await recorder.endRecording().toImage(240, 200);
        final bytes = (await image.toByteData())!.buffer.asUint8List();
        var n = 0;
        // Turquoise: far more green and blue than red.
        for (var i = 0; i < bytes.length; i += 4) {
          if (bytes[i + 1] > 150 &&
              bytes[i] < 140 &&
              bytes[i + 1] > bytes[i] + 60)
            n++;
        }
        return n;
      }

      expect(await glowing(const {}), 0);
      expect(await glowing(const {'quads', 'glutes'}), greaterThan(200));
    },
  );

  testWidgets('the figure shows the movement, then rests until tapped', (
    tester,
  ) async {
    Widget app({bool shown = true}) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: TickerMode(
        enabled: shown,
        child: const Scaffold(
          body: StrengthExerciseDemo(variantId: 'back_squat', name: 'Squat'),
        ),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pump(const Duration(milliseconds: 40));
    expect(tester.binding.hasScheduledFrame, isFalse, reason: 'no 120 Hz');
    expect(find.byIcon(Icons.replay), findsNothing);
    await tester.pump(const Duration(seconds: 30));
    await tester.pump();
    // Settled for good: nothing is drawn any more.
    await tester.pump(const Duration(seconds: 5));
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(find.byIcon(Icons.replay), findsOneWidget);
    await tester.tap(find.byIcon(Icons.replay));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byIcon(Icons.replay), findsNothing);
    // Behind another page it stands still at once.
    await tester.pumpWidget(app(shown: false));
    await tester.pump(const Duration(seconds: 30));
    expect(find.byIcon(Icons.replay), findsNothing);
  });
}
