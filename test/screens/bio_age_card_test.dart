import 'dart:io';
import 'dart:ui' as ui;

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/l10n/l10n_ext.dart';
import 'package:fjelia/providers/bio_age_provider.dart';
import 'package:fjelia_core/services/bio_age_activity.dart';
import 'package:fjelia_core/services/bio_age_service.dart';
import 'package:fjelia/theme/app_theme.dart';
import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/bio_age_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _previewDir = String.fromEnvironment('FJELIA_UI_PREVIEW_DIR');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final previewKey = GlobalKey();
  final today = DateTime(2026, 10, 30);

  setUpAll(() async {
    if (_previewDir.isEmpty) return;
    final font = File('/System/Library/Fonts/Supplemental/Arial.ttf');
    if (font.existsSync()) {
      final loader = FontLoader('Roboto')
        ..addFont(Future.value(ByteData.sublistView(await font.readAsBytes())));
      await loader.load();
    }
    final icons = FontLoader('MaterialIcons')
      ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await icons.load();
  });

  tearDown(() => setActiveLocale(const Locale('en')));

  BioAgeResult fixture({
    bool estimated = true,
    bool complete = true,
    int steps = 6000,
  }) {
    final activity = BioAgeActivity.fromDays([
      for (var i = 0; i < (complete ? 7 : 6); i++)
        BioAgeActivityDay(
          date: DateTime(today.year, today.month, today.day - i),
          reportedMinutes: i == 0
              ? 72
              : estimated
              ? null
              : 0,
          steps: steps,
        ),
    ], today: today);
    return estimateBioAge(
      BioAgePerson(
        sex: 'm',
        age: 45,
        vo2max: 52,
        gripKg: 60,
        restingHr: 47,
        systolic: 126,
        visceralFat: 8,
        alcoholGramsPerWeek: 0,
        weeklyActivityMinutes: activity.reportedMinutes,
        activity: activity,
      ),
    );
  }

  Future<void> show(
    WidgetTester tester,
    BioAgeResult result, {
    Locale locale = const Locale('de'),
    bool expanded = true,
    double textScale = 1,
    Size size = const Size(393, 852),
    double? change,
  }) async {
    setActiveLocale(locale);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    await tester.binding.setSurfaceSize(size);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      tester.view.resetDevicePixelRatio();
      tester.view.resetPhysicalSize();
      await tester.binding.setSurfaceSize(null);
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bioAgeProvider.overrideWith((ref) async => result),
          bioAgeChangeProvider.overrideWith((ref) async => change),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: RepaintBoundary(
            key: previewKey,
            child: Scaffold(
              body: SafeArea(
                child: Builder(
                  builder: (context) => SheetPage(
                    title: context.l10n.biologicalAge,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: BioAgeCard(expanded: expanded),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> capture(WidgetTester tester, String name) async {
    if (_previewDir.isEmpty) return;
    await tester.runAsync(() async {
      final boundary =
          previewKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      await Directory(_previewDir).create(recursive: true);
      await File(
        '$_previewDir/$name.png',
      ).writeAsBytes(data!.buffer.asUint8List());
      image.dispose();
    });
    await tester.pumpAndSettle();
  }

  // A factor shows only its direction, never years; an estimate is marked
  // on its name.
  Finder approximateFactor() => find.text('≈ Bewegung');

  testWidgets('walking estimates are marked in the summary and factor', (
    tester,
  ) async {
    // Few enough steps that activity counts as a factor at all.
    await show(tester, fixture(steps: 3000));
    expect(find.text('Aktivität enthält geschätzte Gehzeit.'), findsOneWidget);
    expect(approximateFactor(), findsOneWidget);
    await tester.ensureVisible(find.text('Bewegungsdaten · letzte 7 Tage'));
    await tester.pumpAndSettle();
    expect(find.text('72 Minuten Ausdauer (Uhr und Aktivitäten)'), findsOneWidget);
    expect(
      find.text('≈ 180 Gehminuten aus Schritten geschätzt'),
      findsOneWidget,
    );
    expect(find.text('Daten für 7 von 7 Tagen'), findsOneWidget);
    expect(
      find.textContaining(
        'die Schritte dieses Tages werden nicht zusätzlich gezählt',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await capture(tester, 'bio-age-activity-de');
  });

  testWidgets('a collapsed card still discloses estimated walking input', (
    tester,
  ) async {
    await show(tester, fixture(), expanded: false);
    expect(find.text('Aktivität enthält geschätzte Gehzeit.'), findsOneWidget);
    expect(find.text('Bewegungsdaten · letzte 7 Tage'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('reported-only data is not presented as a step estimate', (
    tester,
  ) async {
    await show(tester, fixture(estimated: false));
    expect(find.text('Aktivität enthält geschätzte Gehzeit.'), findsNothing);
    expect(approximateFactor(), findsNothing);
    expect(find.text('72 Minuten Ausdauer (Uhr und Aktivitäten)'), findsOneWidget);
    expect(
      find.textContaining('Gehminuten aus Schritten geschätzt'),
      findsNothing,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'incomplete coverage explains why there is no activity contribution',
    (tester) async {
      await show(tester, fixture(complete: false));
      expect(find.text('Bewegungsdaten unvollständig'), findsOneWidget);
      expect(find.text('Bewegung'), findsNothing);
      expect(approximateFactor(), findsNothing);
      await tester.ensureVisible(find.text('Daten für 6 von 7 Tagen'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('erst mit Daten für alle 7 Tage'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      await capture(tester, 'bio-age-incomplete-de');
    },
  );

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('activity details fit larger text in ${locale.languageCode}', (
      tester,
    ) async {
      await show(
        tester,
        fixture(),
        locale: locale,
        textScale: 1.3,
        size: const Size(375, 667),
      );
      final l10n = lookupAppLocalizations(locale);
      await tester.ensureVisible(find.text(l10n.bioAgeActivityEstimateNotice));
      await tester.pumpAndSettle();
      expect(find.text(l10n.bioAgeActivityCoverage(7)), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the biological age leads as on the other cards: years, '
      'how it compares and moved, then calendar age, fitness age and range '
      '(no ring, slogan or badge)', (tester) async {
    final r = fixture();
    await show(tester, r, locale: const Locale('en'), change: -.4,
        expanded: false);
    await tester.pumpAndSettle();
    final gap = r.deltaYears.abs().toStringAsFixed(1);
    expect(find.text('${r.bioAge.round()}'), findsOneWidget);
    expect(find.text('$gap YEARS YOUNGER'), findsOneWidget);
    expect(find.text('−0.4 years in 4 weeks'), findsOneWidget);
    final row = find.byKey(const ValueKey('bio-age-range'));
    expect(
      find.descendant(of: row, matching: find.text('${r.age.floor()}')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: row,
        matching: find.text('${r.fitnessAge.round()}'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: row,
        matching: find.text('${r.rangeLow.round()}–${r.rangeHigh.round()}'),
      ),
      findsOneWidget,
    );
    // The lifespan is the detail view's, not the Status card's.
    expect(find.text('Younger on the road'), findsNothing);
    expect(
      find.textContaining(RegExp('\\d+–\\d+ years')),
      findsNothing,
    );
    await capture(tester, 'bio-age-status-en');
  });

  testWidgets('the detail view adds VO2max, the lifespan and the factors', (
    tester,
  ) async {
    final r = fixture();
    await show(tester, r, change: -.4);
    await tester.pumpAndSettle();
    expect(find.textContaining('VO₂max ${r.vo2max.toStringAsFixed(1).replaceAll('.', ',')}'),
        findsOneWidget);
    // No card in the detail view: the content on the page, under the
    // sheet's title (which the test's page names once).
    expect(find.byType(SectionCard), findsNothing);
    expect(find.text('BIOLOGISCHES ALTER'), findsNothing);
    await capture(tester, 'bio-age-detail-de');
  });
}
