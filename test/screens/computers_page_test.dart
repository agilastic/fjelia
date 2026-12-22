import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/nearby_sync_provider.dart';
import 'package:fjelia/screens/settings/computers_page.dart';
import 'package:fjelia_core/services/sync/sync_tables.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/providers/relay_own_devices_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  Future<void> open(
    WidgetTester tester, {
    Map<String, NearbySyncStatus> status = const {},
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          nearbySyncProvider.overrideWith(() => _Status(status)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ComputersPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('without a computer it offers pairing', (tester) async {
    await open(tester);
    expect(find.text('No computer paired yet.'), findsOneWidget);
    expect(find.text('Pair with a computer'), findsOneWidget);
  });

  testWidgets('a paired computer is listed and can be unpaired', (
    tester,
  ) async {
    await tester.runAsync(
      () => db.saveSyncPeer(
        SyncPeer(
          deviceId: 'mac',
          name: 'Studio Mac',
          fingerprint: 'f' * 64,
          pairedAt: DateTime(2026, 11, 25),
          categories: {SyncCategory.activities},
        ),
      ),
    );
    await open(tester);
    expect(find.text('Studio Mac'), findsOneWidget);
    expect(find.text('No computer paired yet.'), findsNothing);

    await tester.tap(find.byType(PopupMenuButton<void Function()>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Unpair'));
    await tester.pumpAndSettle();
    expect(find.text('Unpair Studio Mac?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Unpair'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Studio Mac'), findsNothing);
    expect(await tester.runAsync(db.syncPeers), isEmpty);
  });

  testWidgets('sync over the internet is on until turned off', (tester) async {
    await open(tester);
    expect(find.text('Sync over the internet'), findsOneWidget);
    final toggle = find.byType(SwitchListTile);
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    expect(await tester.runAsync(relayOwnDevices), isTrue);

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    // Where the relay runs, also in the background, reads it from here.
    expect(await tester.runAsync(relayOwnDevices), isFalse);
  });

  testWidgets('out of reach nearby is no problem while the internet is on', (
    tester,
  ) async {
    await tester.runAsync(
      () => db.saveSyncPeer(
        SyncPeer(
          deviceId: 'mac',
          name: 'Studio Mac',
          fingerprint: 'f' * 64,
          pairedAt: DateTime(2026, 11, 25),
          categories: {SyncCategory.activities},
        ),
      ),
    );
    const away = {'mac': NearbySyncFailed(NearbySyncProblem.unreachable)};
    await open(tester, status: away);
    expect(
      find.text(
        'Not on this network: your training goes to it through the internet.',
      ),
      findsOneWidget,
    );
    // Switched off, it is a problem again.
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(find.textContaining("Can't reach the computer"), findsOneWidget);
  });

  testWidgets('sending through the internet shows how far it got, then '
      'when it went', (tester) async {
    await open(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ComputersPage)),
    );
    final progress = container.read(relayOwnProgressProvider.notifier);
    progress.sending(400);
    await tester.pump();
    expect(
      find.text('Sending through the internet… 400 changes sent'),
      findsOneWidget,
    );
    progress.sending(1240);
    await tester.runAsync(progress.done);
    await tester.pump();
    expect(
      find.textContaining('Last sent through the internet'),
      findsOneWidget,
    );
    expect(find.textContaining('· 1,240 changes'), findsOneWidget);
    // Kept for the next start, as a background run keeps it too.
    final prefs = await tester.runAsync(SharedPreferences.getInstance);
    expect(prefs!.getInt('sync_relay_own_sent_count'), 1240);
  });
}

class _Status extends NearbySyncNotifier {
  _Status(this.initial);
  final Map<String, NearbySyncStatus> initial;
  @override
  Map<String, NearbySyncStatus> build() => initial;
}
