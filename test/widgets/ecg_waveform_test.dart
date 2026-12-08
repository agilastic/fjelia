import 'dart:math' as math;

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/widgets/ecg_sheet.dart';
import 'package:fjelia_core/models/ecg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// 60 s of a synthetic trace at 130 Hz: a beat a second (no real data).
final _chunks = [
  EcgChunk(
    offsetUs: 0,
    microvolts: [
      for (var i = 0; i < 60 * 130; i++)
        (1000 * math.exp(-math.pow((i % 130 - 40) / 3, 2))).round(),
    ],
  ),
];

void main() {
  Future<void> pump(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: ListView(
            children: [EcgWaveform(chunks: _chunks, hz: 130, duration: 60)],
          ),
        ),
      ),
    );
  }

  String window(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const ValueKey('ecg-window'))).data!;

  testWidgets('a finger across scrolls through the trace, a pinch zooms it, '
      'and a double tap comes back to 5 s', (tester) async {
    await pump(tester);
    expect(window(tester), '0.0–5.0 s · µV');

    // Dragging the trace to the left shows later seconds.
    await tester.drag(
      find.byKey(const ValueKey('ecg-trace')),
      const Offset(-200, 0),
    );
    await tester.pumpAndSettle();
    expect(window(tester), startsWith('2.'));

    // Two fingers apart: a shorter window, about the point between them.
    final centre = tester.getCenter(find.byKey(const ValueKey('ecg-trace')));
    final a = await tester.startGesture(
      centre - const Offset(40, 0),
      pointer: 10,
    );
    final b = await tester.startGesture(
      centre + const Offset(40, 0),
      pointer: 11,
    );
    await tester.pump();
    await a.moveBy(const Offset(-40, 0));
    await b.moveBy(const Offset(40, 0));
    await tester.pump();
    await a.up();
    await b.up();
    await tester.pumpAndSettle();
    final shown = window(tester).split(' ').first.split('–');
    final span = double.parse(shown[1]) - double.parse(shown[0]);
    expect(span, closeTo(2.5, .1));

    await tester.tap(find.byKey(const ValueKey('ecg-trace')));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byKey(const ValueKey('ecg-trace')));
    await tester.pumpAndSettle();
    final back = window(tester).split(' ').first.split('–');
    expect(double.parse(back[1]) - double.parse(back[0]), closeTo(5, .01));
  });

  testWidgets('25 mm/s shows the trace at paper speed and gain; the zoom '
      'buttons halve and double the window', (tester) async {
    await pump(tester);
    await tester.tap(find.byKey(const ValueKey('ecg-paper')));
    await tester.pumpAndSettle();
    // 400 px are 63.5 mm on screen: 2.5 s at 25 mm/s.
    expect(window(tester), '0.0–2.5 s · 25 mm/s · 10 mm/mV');

    // From paper speed's 2.54 s, twice and half of it.
    await tester.tap(find.byKey(const ValueKey('ecg-zoom-out')));
    await tester.pumpAndSettle();
    expect(window(tester), '0.0–5.1 s · µV');
    // Zooming in keeps the middle where it was.
    await tester.tap(find.byKey(const ValueKey('ecg-zoom-in')));
    await tester.pumpAndSettle();
    expect(window(tester), '1.3–3.8 s · µV');
    expect(tester.takeException(), isNull);
  });
}
