import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/activity_history_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/screens/strain/activity_detail_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

/// A year of samples and routes is some 100 MB: lists do without them, and
/// the details fetch those of the one activity shown.
void main() {
  late AppDatabase db;
  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
    final start = DateTime.now().subtract(const Duration(days: 2));
    await db
        .into(db.activityRecords)
        .insert(
          ActivityRecordsCompanion.insert(
            activityId: 'row',
            name: 'Rowing',
            type: 'indoor_rowing',
            startDate: start,
            durationSeconds: 1800,
            metricsJson: Value(
              '[{"t":${start.millisecondsSinceEpoch},"cad":24},'
              '{"t":${start.millisecondsSinceEpoch + 1000},"cad":26}]',
            ),
          ),
        );
  });
  tearDown(() => db.close());

  test('the lists hold no samples', () async {
    final c = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(c.dispose);
    for (final rows in [
      await c.read(historyActivitiesProvider(42).future),
      await c.read(loadSummariesProvider.future),
    ]) {
      expect(rows.single.name, 'Rowing');
      expect(rows.single.metricsJson, isNull);
    }
    final whole = await c.read(activityWithSeriesProvider('row').future);
    expect(whole!.metricsJson, contains('"cad"'));
  });

  testWidgets('opened from a list, the details show what the samples say', (
    tester,
  ) async {
    final summary = (await tester.runAsync(db.activitiesWithoutSeries))!.single;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: ActivityDetailSheet(activity: summary)),
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    // The stroke rate comes from the samples alone.
    expect(find.text('25 SPM'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
