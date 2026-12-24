import 'dart:async';
import 'dart:io';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/l10n/error_text.dart';
import 'package:fjelia/services/platform_problem.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppLocalizations de, en;
  setUpAll(() async {
    de = await AppLocalizations.delegate.load(const Locale('de'));
    en = await AppLocalizations.delegate.load(const Locale('en'));
  });

  test('what the code raises in English is said in German', () {
    final cases = <(Object, String)>[
      (const SocketException('Failed host lookup'), de.errOffline),
      (TimeoutException('Future not completed'), de.errUnknown),
      (
        StateError('Enable Bluetooth and allow Fjelia to use it.'),
        de.errBluetoothOff,
      ),
      (
        StateError('Another device scan is running. Try again shortly.'),
        de.errScanBusy,
      ),
      (
        StateError('Finish the other device recording first.'),
        de.errOtherRecording,
      ),
      (StateError('Keep Fjelia open to start recording.'), de.errKeepOpen),
      ('Bad state: The ECG sensor disconnected.', de.errSensorLost),
      (
        'Connection lost. Reconnecting; recording time continues.',
        de.errMachineReconnecting,
      ),
      (
        'Reconnect the machine or finish and save the available data.',
        de.errMachineLost,
      ),
      (
        StateError('The machine rejected the command (code 3).'),
        de.errMachineRefused,
      ),
      (
        'GPS is unavailable. Recording time and connected sensors continue.',
        de.errGpsGone,
      ),
      (
        StateError('Allow location access, or turn off GPS recording.'),
        de.errLocationOff,
      ),
      (
        PlatformException(
          code: 'location_permission',
          message: 'Allow location access to record GPS.',
        ),
        de.errLocationOff,
      ),
      (StateError('This workout no longer exists.'), de.errGone),
      (
        StateError('Connect equipment that matches the planned sport.'),
        de.errMatchEquipment,
      ),
      (StateError('Record at least one second before saving.'), de.errNotSaved),
      (ArgumentError('Check the distance and units.'), de.errCheckValues),
      (StateError('Enter weight in kg.'), de.errCheckValues),
      (const FormatException('The ECG file is empty.'), de.errFile),
      (
        StateError('Omron pairing key was rejected. Pair it again.'),
        de.errMonitor,
      ),
      (StateError('Suunto is not available in this build.'), de.errNotInBuild),
      (
        "That code didn't work. Make sure it is the newest code from your email and enter it again.",
        de.errWrongCode,
      ),
      (
        'Incorrect email or password. Please check your Garmin credentials.',
        de.errWrongLogin,
      ),
      (
        'Garmin is rate-limiting logins. Please try again after 12:30.',
        de.errLoginBlocked,
      ),
      ('Session expired. Please log in again.', de.errSignInAgain),
      ('GarminApiException: API error 503: <html>', de.errService),
      (StateError('Provider request failed (429): slow down'), de.errAi),
      ('_TypeError: null check operator used on a null value', de.errUnknown),
    ];
    for (final (error, expected) in cases) {
      expect(errorText(error, de), expected, reason: '$error');
    }
  });

  test('no fixed error text in the code reaches a German screen', () {
    final thrown = RegExp(
      r'''(?:StateError|ArgumentError|FormatException|[A-Z]\w*Exception)\(\s*((?:'(?:[^'\\$]|\\.)*'\s*|"(?:[^"\\$]|\\.)*"\s*)+)[,)]''',
    );
    final part = RegExp(r'''\'((?:[^\'\\]|\\.)*)\'|"((?:[^"\\]|\\.)*)"''');
    final missed = <String>[];
    var seen = 0;
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      if (f.path.contains('/l10n/') || f.path.endsWith('.g.dart')) continue;
      for (final m in thrown.allMatches(f.readAsStringSync())) {
        final text = [
          for (final p in part.allMatches(m[1]!)) p[1] ?? p[2] ?? '',
        ].join();
        if (!text.contains(' ')) continue;
        seen++;
        if (errorText(StateError(text), de) == text) missed.add(text);
      }
    }
    expect(seen, greaterThan(150));
    expect(missed, isEmpty);
  });

  test('what is written for the screen already stays', () {
    const german = 'Das Backup-Format passt nicht zu dieser Version.';
    expect(errorText(const FormatException(german), de), german);
    expect(errorText(german, de), german);
    // English sentences say more than the general text.
    const english = 'Enter a waist between 20 and 300 cm.';
    expect(errorText(StateError(english), en), english);
    expect(errorText('HTTP 500: {"error":1}', en), en.errService);
  });

  test('every message of the app survives in every language', () async {
    for (final locale in AppLocalizations.supportedLocales) {
      final l = await AppLocalizations.delegate.load(locale);
      for (final text in [
        l.errOffline, l.errSignInAgain, l.errWrongLogin, l.errLoginBlocked,
        l.errWrongCode, l.errService, l.errBluetoothOff, l.errScanBusy,
        l.errOtherRecording, l.errKeepOpen, l.errSensorLost,
        l.errSensorUnsupported, l.errMachineReconnecting, l.errMachineLost,
        l.errMachineRefused, l.errLocationOff, l.errGpsGone, l.errCheckValues,
        l.errGone, l.errNotInBuild, l.errFile, l.errMatchEquipment,
        l.errNotSaved, l.errAi, l.errMonitor, l.errUnknown,
        l.syncSignInAgain('Polar'), l.syncPlatformFailed('MyWhoosh'), //
      ]) {
        expect(errorText(text, l), text, reason: locale.languageCode);
      }
    }
  });

  test('sync errors keep the name of their platform', () {
    expect(
      syncErrorText(de, 'Garmin auth error: session expired'),
      de.syncSignInAgain('Garmin'),
    );
    expect(
      syncErrorText(de, 'Renpho sync error: SocketException: Failed host'),
      'Renpho: ${de.errOffline}',
    );
    final own = de.syncPlatformFailed('Polar');
    expect(syncErrorText(de, own), own);
  });
}
