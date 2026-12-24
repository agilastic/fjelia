import '../l10n/app_localizations.dart';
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
