import '../l10n/app_localizations.dart';
import '../l10n/error_text.dart';
import 'coros_service.dart' show CorosSyncResult;
import 'mywhoosh_service.dart' show MyWhooshSyncResult;
import 'polar_service.dart' show PolarSyncResult;
import 'suunto_service.dart' show SuuntoSyncResult;

/// What the sync says about a platform; null while there is nothing the
/// athlete would miss. A login no longer accepted is always said. An [error]
/// only when the platform gave nothing at all ([got] is 0): one value it
/// does not have would otherwise be reported with every sync.
String? platformProblem(
  AppLocalizations l,
  String platform, {
  bool signIn = false,
  String? error,
  int got = 0,
}) => signIn
    ? l.syncSignInAgain(platform)
    : error != null && got == 0
    ? l.syncPlatformFailed(platform)
    : null;

/// An error the sync collected, in words and with its platform's name.
String syncErrorText(AppLocalizations l, String error) {
  final m = RegExp(
    r'^(Garmin|Aktiia|Renpho|Activity|Score)\b(.*?) error: (.*)$',
    dotAll: true,
  ).firstMatch(error);
  if (m == null) return errorText(error, l);
  // The activities are Garmin's here; the other platforms have their own.
  final platform = switch (m[1]!) {
    'Activity' => 'Garmin',
    final p => p,
  };
  if (m[2]!.contains('auth')) return l.syncSignInAgain(platform);
  final text = errorText(m[3]!, l);
  if (platform == 'Score') return text;
  return text == l.errSignInAgain
      ? l.syncSignInAgain(platform)
      : '$platform: $text';
}

/// The errors of a sync, each once. The platforms that did not answer
/// ([silent]) are told together instead, as what is wrong is the connection.
List<String> syncErrorLines(
  AppLocalizations l,
  Iterable<String> errors, {
  Set<String> silent = const {},
}) {
  final platforms = [
    for (final p in const [
      'Garmin',
      'Renpho',
      'Polar',
      'Suunto',
      'COROS',
      'MyWhoosh',
    ])
      if (silent.contains(p)) p,
  ];
  bool told(String e) => platforms.any(
    (p) => e.startsWith(p) || p == 'Garmin' && e.startsWith('Activity'),
  );
  return {
    if (platforms.isNotEmpty) l.syncWeakConnection(platforms.join(', ')),
    for (final e in errors)
      if (!told(e)) syncErrorText(l, e),
  }.toList();
}

String? polarProblem(AppLocalizations l, PolarSyncResult r) => platformProblem(
  l,
  'Polar',
  signIn: r.authError,
  error: r.error,
  got: r.exercises + r.sleep + r.hrv + r.daily,
);

String? suuntoProblem(AppLocalizations l, SuuntoSyncResult r) =>
    platformProblem(
      l,
      'Suunto',
      signIn: r.authError,
      error: r.error,
      got: r.workouts + r.sleep + r.activity + r.recovery,
    );

String? corosProblem(AppLocalizations l, CorosSyncResult r) => platformProblem(
  l,
  'COROS',
  signIn: r.authError,
  error: r.error,
  got: r.activitiesSeen + r.sleep + r.hrv + r.daily,
);

String? myWhooshProblem(AppLocalizations l, MyWhooshSyncResult r) =>
    platformProblem(
      l,
      'MyWhoosh',
      signIn: r.authError,
      error: r.error,
      got: r.rides,
    );
