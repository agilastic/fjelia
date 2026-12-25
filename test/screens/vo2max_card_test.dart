import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/day_data_provider.dart';
import 'package:fjelia/providers/trained_fitness_provider.dart';
import 'package:fjelia/screens/activities/load_metric_sheet.dart';
import 'package:fjelia/screens/activities/training_monitor_card.dart';
import 'package:fjelia/theme/app_theme.dart';
import 'package:fjelia_views/fjelia_views.dart' show Vo2maxNow, Vo2maxPoint;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets("Fjelia's own VO2max with its range and the watch's beside it; "
      "the watch's own where there is no estimate", (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(393, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final output = Platform.environment['FJELIA_UI_PREVIEW_DIR'];
    if (output != null) {
      final font = File('/System/Library/Fonts/Supplemental/Arial.ttf');
      await (FontLoader('Roboto')..addFont(
            Future.value(ByteData.sublistView(font.readAsBytesSync())),
          ))
          .load();
    }
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final today = DateUtils.dateOnly(DateTime.now());
    final track = [
      for (var i = 0; i < 20; i++)
        Vo2maxPoint(
          date: today.subtract(Duration(days: 80 - i * 4)),
          value: 51.5 - i * .15,
          spread: 2.6,
          sessions: 20 + i,
        ),
    ];
    final own = track.last;
    final key = GlobalKey();
    Future<void> show(Widget child) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            vo2maxHistoryProvider.overrideWith((ref, sport) async => track),
            trainingMonitorProvider.overrideWith(
              (ref, date) async => TrainingMonitorSummary(
                dayLoad: 0,
                ctl: 0,
                atl: 0,
                optimalLow: 0,
                optimalHigh: 0,
                weekHours: 0,
                previousWeekHours: 0,
                weekKm: 0,
                previousWeekKm: 0,
                weekLoad: 0,
                vo2: (
                  running: Vo2maxNow(
                    value: own.value,
                    date: own.date,
                    estimate: own,
                    platform: 50,
                    maxHr: 178,
                  ),
                  cycling: Vo2maxNow(value: 59, date: today, platform: 59),
                ),
              ),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.dark(),
            locale: const Locale('de'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: RepaintBoundary(
              key: key,
              child: Scaffold(body: child),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> picture(String name) async {
      if (output == null) return;
      await tester.runAsync(() async {
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 2);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$output/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
      });
    }

    await show(const SingleChildScrollView(child: TrainingMonitorCard()));
    expect(find.text('46–51 · Uhr 50'), findsOneWidget);
    expect(find.text('Garmin-Rad-VO2max'), findsOneWidget);
    await picture('vo2_card');

    await show(const LoadMetricSheet(metric: 'VO₂max running'));
    expect(find.textContaining('39 gleichmäßigen Läufen'), findsOneWidget);
    expect(find.textContaining('178 bpm'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await picture('vo2_sheet');

    await show(const LoadMetricSheet(metric: 'VO₂max cycling'));
    expect(find.textContaining('kommt von deiner Uhr'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
