import 'package:fjelia/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fjelia/providers/ai_coach_provider.dart';
import 'package:fjelia/services/ai_coach_settings.dart';
import 'package:fjelia/widgets/briefing_card.dart';
import 'package:fjelia/screens/settings/ai_settings_tab.dart';

class _Settings extends AiCoachSettingsNotifier {
  @override
  Future<AiCoachSettings> build() async => const AiCoachSettings(
    provider: AiProvider.appleIntelligence,
    enabled: true,
  );
}

class _FailedBriefing extends AiBriefingNotifier {
  _FailedBriefing(super.ref, super.period) {
    state = AsyncError(StateError('Model unavailable'), StackTrace.current);
  }
}

class _ReadyBriefing extends AiBriefingNotifier {
  _ReadyBriefing(super.ref, super.period) {
    state = const AsyncData('Line one. Line two. Line three. Line four.');
  }

  @override
  Future<void> load(
    AiCoachSettings settings, {
    Object? monitor,
    String raceGoals = '',
    String? weatherSummary,
    Object? bioAge,
    Object? planInfo,
    bool checkDataChanges = false,
    bool cloudConsent = false,
  }) async {}
}

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));
  testWidgets(
    'failed on-device briefing shows labeled non-AI fallback and retry',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            aiCoachSettingsProvider.overrideWith(_Settings.new),
            aiBriefingProvider.overrideWith(
              (ref, period) => _FailedBriefing(ref, period),
            ),
            briefingSummaryProvider.overrideWith(
              (ref, date) => 'Recovery 70 / 100.',
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: BriefingCard(openCoach: () {})),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Recovery 70 / 100.'), findsOneWidget);
      expect(
        find.text(
          'Apple Intelligence is unavailable. Showing a non-AI summary.',
        ),
        findsOneWidget,
      );
      expect(find.text('Retry AI briefing'), findsOneWidget);
      expect(find.text('read more'), findsNothing);
    },
  );
  testWidgets(
    'Apple provider does not show redundant briefing override switch',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [aiCoachSettingsProvider.overrideWith(_Settings.new)],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: AiSettingsTab()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      // Briefings always try Apple first; there is no override to show.
      expect(find.text('Use Apple Intelligence for briefings'), findsNothing);
      expect(find.byType(SwitchListTile), findsWidgets);
    },
  );
  testWidgets('a tap on the briefing opens it (no "read more": "…" and a '
      'chevron) and reveals the chat button', (tester) async {
    var opened = 0;
    late ProviderContainer container;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          aiCoachSettingsProvider.overrideWith(_Settings.new),
          aiBriefingProvider.overrideWith(
            (ref, period) => _ReadyBriefing(ref, period),
          ),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            container = ProviderScope.containerOf(context);
            return MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(body: BriefingCard(openCoach: () => opened++)),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Chat with AI about this briefing'), findsNothing);

    expect(find.text('read more'), findsNothing);
    final preview = find.text('Line one. Line two. Line three. Line four.');
    expect(tester.widget<Text>(preview).maxLines, 3);
    expect(tester.widget<Text>(preview).overflow, TextOverflow.ellipsis);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    await tester.tap(preview);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(preview).maxLines, isNull);

    await tester.tap(find.text('Chat with AI about this briefing'));
    expect(opened, 1);
    expect(container.read(pendingCoachPromptProvider), contains('Line four.'));
  });

  test('the briefing source is shown in the app language', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    final de = await AppLocalizations.delegate.load(const Locale('de'));
    expect(
      briefingSourceLabel(en, 'Lokal · Apple Intelligence'),
      'On device · Apple Intelligence',
    );
    expect(
      briefingSourceLabel(en, 'Lokal · Fjelia-Regeln'),
      'On device · Fjelia rules',
    );
    expect(
      briefingSourceLabel(de, 'Lokal · Apple Intelligence'),
      'Lokal · Apple Intelligence',
    );
    expect(briefingSourceLabel(en, 'Fjelia AI'), 'Fjelia AI');
  });

  testWidgets('a day with everything in the normal range shows no card, '
      'a briefing in four lines keeps its lines', (tester) async {
    Widget app(List<Override> overrides) => ProviderScope(
      overrides: [
        aiCoachSettingsProvider.overrideWith(_Settings.new),
        briefingSummaryProvider.overrideWith((ref, date) => 'Recovery 70.'),
        ...overrides,
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: BriefingCard(openCoach: () {})),
      ),
    );
    await tester.pumpWidget(
      app([
        aiBriefingProvider.overrideWith(
          (ref, period) => _EmptyBriefing(ref, period),
        ),
        briefingDecisionProvider.overrideWith(
          (ref, period) => (show: false, verdict: 'normal'),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('briefing-hidden')), findsOneWidget);
    expect(find.text('Recovery 70.'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      app([
        aiBriefingProvider.overrideWith(
          (ref, period) => _FourLines(ref, period),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    expect(find.text('One.\nTwo.\nThree.\nFour.'), findsOneWidget);
  });
}

class _EmptyBriefing extends _ReadyBriefing {
  _EmptyBriefing(super.ref, super.period) {
    state = const AsyncData(null);
  }
}

class _FourLines extends _ReadyBriefing {
  _FourLines(super.ref, super.period) {
    state = const AsyncData('One.\nTwo.\nThree.\nFour.');
  }
}
