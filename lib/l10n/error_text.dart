import 'app_localizations.dart';
import 'l10n_ext.dart' show tr;

/// What an error tells the athlete, in their language. The code raises its
/// errors in English, with codes and answers of servers in them; these few
/// texts say what happened and what to do. A message already written for the
/// screen (translated, or a plain sentence in English) stays as it is.
String errorText(Object error, [AppLocalizations? localizations]) {
  final l = localizations ?? tr;
  final whole = '$error'.trim();
  final raw = whole.replaceFirst(
    RegExp(
      r'^(Bad state|[A-Za-z]*Exception|Invalid argument(\(s\))?'
      r'|Unsupported operation): ',
    ),
    '',
  );
  final plain = _sentence.hasMatch(raw) && !_technical.hasMatch(raw);
  if (plain && (l.localeName.startsWith('en') || !_english.hasMatch(raw))) {
    return raw;
  }
  for (final (pattern, text) in _rules) {
    // With the name of its class, which says what kind of error it is.
    if (pattern.hasMatch(whole)) return text(l);
  }
  return l.errUnknown;
}

final _sentence = RegExp(r'^[^a-z{\[<].{3,218}[.!?…]$', dotAll: true);

/// Codes, class names and server answers are nothing to read.
final _technical = RegExp(
  r'HTTP|Exception|Error:|[{}<>\[\]]|\bnull\b|RACP|\(code|errno|https?:|/v\d',
);

/// Words of an English message that none of the app's other languages has.
final _english = RegExp(
  r'\b(the|this|that|your|with|again|could|cannot|does|did|must|please'
  r'|enter|choose|first|from|and|unavailable|disconnected|closed'
  r'|cancelled|lost|keep|recording|recorded|enable|allow|connect'
  r'|connected|finish|available|empty|authorize|too|signed'
  r'|longer|invalid|unsupported|failed|sign|check|running|wait'
  r'|contains|offers|unable|removed|refused|recognised'
  r'|least|required|sleep|there|already|truncated|paired'
  r'|only|planned|currently|found|returned|unexpected'
  r'|unknown|turn|off|settings|samples|output|e-mail or|email or'
  r'|device|configured|(token|channel is) missing|not active|no (free|recorded)|id range)\b',
  caseSensitive: false,
);

RegExp _r(String pattern) => RegExp(pattern, caseSensitive: false);

/// The first that fits counts: from the particular to the general.
final _rules = <(RegExp, String Function(AppLocalizations))>[
  (_r(r'not (available in|part of) this build'), (l) => l.errNotInBuild),
  (
    _r(
      r'SocketException|ClientException|HandshakeException|host lookup'
      r'|network is unreachable|could not reach|in time|TimeoutException after'
      r'|offline',
    ),
    (l) => l.errOffline,
  ),
  (
    _r(r'rate-limit|blocks logins|too many (login|code|requests)'),
    (l) => l.errLoginBlocked,
  ),
  (_r(r"code didn't work|verify your code"), (l) => l.errWrongCode),
  (
    _r(r'incorrect .*password|invalid username|login failed|xid and passcode'),
    (l) => l.errWrongLogin,
  ),
  (
    _r(
      r'session expired|log in again|sign in again|not logged in'
      r'|not signed in|token refused|access expired|unauthorized'
      r'|refresh your session|sign in to|auth error'
      r'|(coros|polar|suunto|garmin) is not connected|\b401\b',
    ),
    (l) => l.errSignInAgain,
  ),
  (
    _r(r'enable bluetooth|bluetooth (is )?(off|not|unavailable)'),
    (l) => l.errBluetoothOff,
  ),
  (_r(r'scan (is|already) running'), (l) => l.errScanBusy),
  (
    _r(
      r'finish (the|this) (other|active|current|recording)|finish this'
      r'|already in progress',
    ),
    (l) => l.errOtherRecording,
  ),
  (_r(r'keep fjelia open|with fjelia open'), (l) => l.errKeepOpen),
  (_r(r'gps is unavailable'), (l) => l.errGpsGone),
  (
    _r(
      r'enable location|allow location|location (unavailable|permission'
      r'|access)|location_permission|check location',
    ),
    (l) => l.errLocationOff,
  ),
  (_r(r'matches the planned sport'), (l) => l.errMatchEquipment),
  (
    _r(r'reconnecting; recording|machine packet'),
    (l) => l.errMachineReconnecting,
  ),
  (
    _r(r'reconnect the machine|machine (disconnected|connection|is not ready)'),
    (l) => l.errMachineLost,
  ),
  (
    _r(
      r'machine rejected|equipment control|equipment command|authorize '
      r'(a|equipment)|power range|machine controls|control target'
      r'|with a connected machine',
    ),
    (l) => l.errMachineRefused,
  ),
  (
    _r(r'omron|racp|\bmonitor\b|blood-pressure service|\bcuff\b'),
    (l) => l.errMonitor,
  ),
  (_r(r'could not save|checkpoint|at least one second'), (l) => l.errNotSaved),
  (_r(r'no longer exists|already deleted'), (l) => l.errGone),
  (
    _r(
      r'\bAI\b|qwen|provider request|declined this request|api key'
      r'|data transfer consent|coach is no longer',
    ),
    (l) => l.errAi,
  ),
  (
    _r(
      r'does not (support|provide|broadcast|expose|offer)'
      r'|sensor does not|unsupported (ecg|accelerometer)'
      r'|(service|writes|notifications) unavailable|supports polar h10',
    ),
    (l) => l.errSensorUnsupported,
  ),
  (
    _r(
      r'disconnected|connection (closed|cancelled|lost)|reconnect and repeat'
      r'|connect an ecg|rejected the ecg|is not connected|sensor unavailable'
      r'|(service|characteristic) .*not found|no whoop strap',
    ),
    (l) => l.errSensorLost,
  ),
  (
    _r(
      r'\benter\b|must be|check the|choose a (measurement|period)|set a '
      r'|turn off gps|pause the activity|latitude|unsupported activity',
    ),
    (l) => l.errCheckValues,
  ),
  (
    _r(
      r'\bcsv\b|\bpdf\b|\bfile\b|\breport\b|corrupt|truncated|invalid '
      r'|\bwaveform\b|recorded samples|ecg (sample|timing|sections)'
      r'|too few heartbeats|heartbeat signal',
    ),
    (l) => l.errFile,
  ),
  (
    _r(
      r'http|\b[45]\d\d\b|api error|failed|did not|unexpected|refused'
      r'|not responding|not recognised|blocked|partially|could not',
    ),
    (l) => l.errService,
  ),
];
