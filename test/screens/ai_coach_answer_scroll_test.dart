import 'package:fjelia/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/ai_coach_provider.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/user_profile_provider.dart';
import 'package:fjelia/screens/ai_coach/ai_coach_screen.dart';
import 'package:fjelia/services/ai_coach_client.dart';
import 'package:fjelia/services/ai_coach_settings.dart';

class _Settings extends AiCoachSettingsNotifier {
  @override
  Future<AiCoachSettings> build() async => const AiCoachSettings(
    enabled: true,
    provider: AiProvider.appleIntelligence,
    model: 'on-device',
  );
}

class _Profile extends UserProfileNotifier {
  @override
  Future<UserProfile> build() async => const UserProfile();
}

/// A long answer: its first line and its last are far apart.
class _Client extends AiCoachClient {
  @override
  Future<String> send(
    AiCoachSettings settings,
    List<ChatMessage> messages,
    String toonContext, [
    AiConsentToken? consent,
    void Function(String source)? onSource,
  ]) async => [
    'FIRST LINE of the answer.',
    for (var i = 0; i < 60; i++) 'Sentence $i of a long answer about the run.',
    'LAST LINE of the answer.',
  ].join('\n');
}

void main() {
  testWidgets('a long answer shows from its first line, not its end '
      '(23 Dec 2026)', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(393, 852);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          aiCoachSettingsProvider.overrideWith(_Settings.new),
          userProfileProvider.overrideWith(_Profile.new),
          aiCoachClientProvider.overrideWithValue(_Client()),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: AiCoachScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'How was my run?');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pumpAndSettle();

    final view = tester.getRect(find.byType(Scrollable).first);
    final first = tester.getRect(find.textContaining('FIRST LINE'));
    // The answer starts at the top of the chat …
    expect(first.top, greaterThanOrEqualTo(view.top));
    expect(first.top, lessThan(view.top + 80));
    // … and the chat is not scrolled to its end: the answer's last lines
    // are still below.
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    expect(position.pixels, greaterThan(0));
    expect(position.pixels, lessThan(position.maxScrollExtent - 100));
  });
}
