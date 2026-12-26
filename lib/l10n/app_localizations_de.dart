// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'Damit Free AI für alle zuverlässig verfügbar bleibt, senden wir eine zufällige Installations-ID mit. Sie hilft uns, auffällige Nutzung zu erkennen und missbräuchliche Anfragen zu blockieren. Die ID enthält weder deinen Namen noch Kontodaten.';

  @override
  String freeAiDescription(String host) {
    return 'Kostenlose KI für Chat und Briefings über $host. Kein eigenes Konto oder API-Schlüssel nötig. Nach deiner Freigabe werden Nachrichten sowie eine Gesundheits- und Trainingszusammenfassung an den Dienst gesendet.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI ist in diesem Build nicht verfügbar. Wähle einen anderen Anbieter.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'Eine Zusammenfassung deiner Gesundheits- und Trainingsdaten wird an $name gesendet. Diese einmalige Zustimmung gilt auch für künftig von dir ausgewählte Cloud-KI-Anbieter für Briefings.';
  }

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get settings => 'Einstellungen';

  @override
  String get profile => 'Profil';

  @override
  String get training => 'Training';

  @override
  String get weatherLocation => 'Wetter & Standort';

  @override
  String get display => 'Anzeige';

  @override
  String get connections => 'Verbindungen';

  @override
  String get aiAndMore => 'KI & mehr';

  @override
  String get system => 'System';

  @override
  String get runSetupAgain => 'Einrichtung erneut starten';

  @override
  String get runSetupAgainSubtitle => 'Konten, Wettkampfziel und Trainingsplan';

  @override
  String get back => 'Zurück';

  @override
  String get close => 'Schließen';

  @override
  String get dataExport => 'Datenexport';

  @override
  String get dataExportSubtitle => 'CSV-Export, Sicherung & Wiederherstellung';

  @override
  String get developer => 'Entwickler';

  @override
  String get developerSubtitle => 'Debug-Modus, Diagnose';

  @override
  String get debug => 'Debug';

  @override
  String get debugMode => 'Debug-Modus';

  @override
  String get debugModeSubtitle => 'Zeigt den DEBUG-Tab';

  @override
  String get support => 'Support';

  @override
  String get reportBug => 'Fehler melden';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'FjeliaAI aktivieren';

  @override
  String get onDeviceAiOrCloud => 'KI auf dem Gerät oder Cloud-Anbieter';

  @override
  String get provider => 'Anbieter';

  @override
  String get model => 'Modell';

  @override
  String get chatAndAiBriefingsUse =>
      'Chat und KI-Briefings nutzen Apple Intelligence auf diesem Gerät. Kein API-Schlüssel nötig. Ist das Modell nicht verfügbar, zeigen die Briefings eine Zusammenfassung ohne KI.';

  @override
  String get briefing => 'Briefing';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Apple Intelligence für Briefings verwenden';

  @override
  String get useOnDeviceAiFor =>
      'KI auf dem Gerät für Briefings nutzen; für den Chat bleibt der gewählte Anbieter aktiv.';

  @override
  String get healthDataSharing => 'Weitergabe von Gesundheitsdaten';

  @override
  String get askOncePerChatSession => 'Einmal pro Chat-Sitzung fragen';

  @override
  String get otherwiseAskBeforeEveryCloud =>
      'Sonst vor jeder Cloud-Nachricht fragen';

  @override
  String get reportABug => 'Fehler melden';

  @override
  String get weatherData => 'Wetterdaten';

  @override
  String get openSourceLibraries => 'Open-Source-Bibliotheken';

  @override
  String get license => 'Lizenz';

  @override
  String get licenses => 'Lizenzen';

  @override
  String get apiKey => 'API-Schlüssel';

  @override
  String get saveApiKey => 'API-Schlüssel speichern';

  @override
  String get feedbackBugReport => 'Feedback & Fehlerbericht';

  @override
  String get reportSentThankYou => 'Bericht gesendet. Danke!';

  @override
  String get weReadEveryMessageIf =>
      'Wir lesen jede Nachricht. Wenn du deine E-Mail-Adresse angegeben hast, bekommst du vielleicht eine Antwort.';

  @override
  String get done => 'Fertig';

  @override
  String get shareAnIdeaSuggestAn =>
      'Teile eine Idee, schlage eine Verbesserung vor oder schreibe, was passiert ist und was du erwartet hast.';

  @override
  String get whatHappenedAndWhatDid =>
      'Was ist passiert, und was hast du erwartet?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Bitte keine Passwörter, API-Schlüssel oder persönlichen Gesundheitswerte angeben.';

  @override
  String get includeDiagnostics => 'Diagnosedaten anhängen';

  @override
  String get optionalLogsMayContainAccount =>
      'Optional. Protokolle können Konto- oder Gesundheitsdetails enthalten. Prüfe sie unten vor dem Senden.';

  @override
  String get diagnosticsPreview => 'VORSCHAU DER DIAGNOSEDATEN';

  @override
  String get sendingSharesYourEmailSubject =>
      'Beim Senden werden deine E-Mail-Adresse, der Betreff, die Nachricht und die ausgewählten Diagnosedaten mit dem Fjelia-Support unter www.fjelia.com geteilt.';

  @override
  String get copyReport => 'Bericht kopieren';

  @override
  String get shareReport => 'Bericht teilen';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get connectedServices => 'Verbundene Dienste';

  @override
  String get hiloBloodPressureBle => 'Hilo Blutdruck (BLE)';

  @override
  String get writeHeartDataToApple => 'Herzdaten in Apple Health schreiben';

  @override
  String get writeWeightDataToApple =>
      'Gewichtsdaten in Apple Health schreiben';

  @override
  String get renphoScaleBle => 'Renpho Waage (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (HRV-Brustgurt, BLE)';

  @override
  String get dataSourcePriority => 'Priorität der Datenquellen';

  @override
  String get whenMultipleSourcesProvideThe =>
      'Liefern mehrere Quellen dieselbe Messgröße, gewinnt die höher stehende Quelle. Zum Sortieren ziehen.';

  @override
  String get resetToDefault => 'Auf Standard zurücksetzen';

  @override
  String get disconnect => 'Trennen';

  @override
  String get healthPage => 'Gesundheitsseite';

  @override
  String get loadPage => 'Belastungsseite';

  @override
  String get healthMonitor => 'Gesundheitsmonitor';

  @override
  String get hrZones => 'HF-Zonen';

  @override
  String get t30MinTtAvailableSync =>
      '30-Min-TT verfügbar – HF-Zonen synchronisieren';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SYNC';

  @override
  String get autoadjust => 'AUTOMATISCH ANPASSEN';

  @override
  String zoneI(Object i) {
    return 'Zone $i';
  }

  @override
  String get hrZones2 => 'HF-ZONEN';

  @override
  String ageRound(Object round) {
    return 'Alter $round';
  }

  @override
  String get basics => 'Grunddaten';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Taille monatlich aktualisieren – wird für die Schätzung des Viszeralfetts genutzt.';

  @override
  String get alcohol => 'Alkohol';

  @override
  String get t1Drink033L =>
      '1 Getränk ≈ 0,33 l Bier / 0,2 l Wein / 4 cl Spirituosen';

  @override
  String get clinicalLabsOptional => 'Laborwerte (optional)';

  @override
  String get glycemic => 'Blutzucker';

  @override
  String get optimalForLongevity48 =>
      'Optimal für Langlebigkeit: 4,8–5,4 % · Prädiabetes: 5,7–6,4 %';

  @override
  String get lipids => 'Blutfette';

  @override
  String get apobReplacesLdlWhenBoth =>
      'ApoB ersetzt LDL, wenn beide eingegeben sind.';

  @override
  String get inflammationKidney => 'Entzündung & Nieren';

  @override
  String get changesAreSavedAutomatically =>
      'Änderungen werden automatisch gespeichert';

  @override
  String get optionalTotalClimbingForThis =>
      'Optionale Gesamthöhenmeter für dieses Rennen.';

  @override
  String get moreAboutThisEvent => 'Mehr zu diesem Wettkampf';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return 'Distanz von $distanceKm km?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return '$distanceKm km beibehalten';
  }

  @override
  String useLikelyKm(Object likely) {
    return '$likely km verwenden';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'Diese Sicherung enthält keine Kalenderaktivitäten.';

  @override
  String get activities => 'Aktivitäten';

  @override
  String get exportActivitiesCsv => 'Aktivitäten als CSV exportieren';

  @override
  String get backupRestore => 'Sicherung & Wiederherstellung';

  @override
  String get backup => 'Sicherung';

  @override
  String get restoreFromBackup => 'Aus Sicherung wiederherstellen';

  @override
  String get backupRestoredRestartTheApp =>
      'Sicherung wiederhergestellt. Starte die App neu, um alle Einstellungen zu laden.';

  @override
  String get raceGoals => 'Wettkampfziele';

  @override
  String get casualGoalTitle => 'Ohne Wettkampf';

  @override
  String get casualGoalHint =>
      'Kein Wettkampf geplant? Fjelia plant trotzdem, passend zu deinem Trainingsstand. Ohne bisheriges Training beginnt der Plan mit einer lockeren 25-Minuten-Einheit.';

  @override
  String get casualFun => 'Spaß';

  @override
  String get casualFunHint =>
      'Lockere Einheiten in deinen Sportarten, aus Freude an der Bewegung.';

  @override
  String get casualFitness => 'Fitness';

  @override
  String get casualFitnessHint =>
      'Behutsam aufbauen, mit einer fordernden Einheit pro Woche.';

  @override
  String get casualNone => 'Keins';

  @override
  String get casualGoalAfterRace =>
      'Gilt, sobald kein Wettkampfziel mehr eingetragen ist.';

  @override
  String get yourActivities => 'Deine Aktivitäten';

  @override
  String get usedByAiCoachAnd =>
      'Wird von FjeliaAI und vom Trainingsplan genutzt. Sportarten im Plan sind mit ✦ markiert.';

  @override
  String get calendarWeekStart => 'Wochenbeginn im Kalender';

  @override
  String get trainingSecGoals => 'Ziele & Sportarten';

  @override
  String get trainingSecGoalsHint => 'Wettkampfziele und deine Sportarten';

  @override
  String get trainingSecSchedule => 'Woche & Zeiten';

  @override
  String get trainingSecScheduleHint =>
      'Wochenbeginn, Ruhe- und Krafttage, Trainingszeiten, Stunden';

  @override
  String get trainingSecDetails => 'Kraft & Ernährung';

  @override
  String get trainingSecDetailsHint => 'Gewichtseinheit und Verpflegung';

  @override
  String get trainingSecReminders => 'Erinnerungen & Hitze';

  @override
  String get trainingSecRemindersHint =>
      'Verpasste Einheiten und Hitzeanpassung';

  @override
  String get trainingSecPlanHint =>
      'Geplante Einheiten neu erstellen oder löschen';

  @override
  String get planDefaultView => 'Standardansicht des Plans';

  @override
  String get weeklySchedule => 'Wochenplan';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek Trainingstage',
      one: '$trainingDaysPerWeek Trainingstag',
    );
    return '$_temp0 · Tippen zum Wechseln: Training / Ruhe / Kraft';
  }

  @override
  String get updatePlanToThisSchedule => 'Plan an diesen Wochenplan anpassen';

  @override
  String get updateStrengthSessions => 'Krafteinheiten aktualisieren';

  @override
  String get sessionsPerDay => 'Einheiten pro Tag';

  @override
  String get canYouFitTwoWorkouts =>
      'Kannst du zwei Einheiten an einem Tag unterbringen?';

  @override
  String get strengthLoadUnit => 'Einheit der Kraftlast';

  @override
  String get weightsThemselvesAreSetIn =>
      'Die Gewichte selbst legst du in jedem Training fest; sie werden aus deinem Verlauf übernommen.';

  @override
  String get hoursAvailableWeek => 'Verfügbare Stunden / Woche';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek Std. / Woche';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek Std.';
  }

  @override
  String get heatAcclimation => 'Hitzeakklimatisierung';

  @override
  String get showHeatAcclimation => 'Hitzeakklimatisierung anzeigen';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'Das Wetter wird für einen einstellbaren Ort ausgewertet.';

  @override
  String get trainingPlan => 'Trainingsplan';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Neu erstellen ersetzt künftige Einheiten und baut den Plan ab heute mit den aktuellen Einstellungen neu auf.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$value kommende Trainings erstellt',
      one: '$value kommendes Training erstellt',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Erstellung fehlgeschlagen. Prüfe dein Wettkampfziel und versuche es erneut.';

  @override
  String get deleteAllWorkouts => 'Alle Trainings löschen';

  @override
  String get changesAreSavedAutomatically2 =>
      '✓ Änderungen werden automatisch gespeichert';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommende Trainings erstellt',
      one: '$count kommendes Training erstellt',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin =>
      'Wettkampfziele aus Garmin importieren';

  @override
  String get addRaceGoal => 'Wettkampfziel hinzufügen';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Priorität $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Ziele werden mit FjeliaAI geteilt. Die Priorität A, B oder C bestimmt, wie der Plan deine Wettkämpfe gegeneinander gewichtet.';

  @override
  String get deletingWorkouts => 'Trainings werden gelöscht';

  @override
  String get cityOrTown => 'Stadt oder Ort';

  @override
  String get eGHannoverOrPalma => 'z. B. Hannover oder Palma';

  @override
  String get noCitiesFoundTryA =>
      'Keine Städte gefunden. Versuche einen Ort in der Nähe.';

  @override
  String get chooseTheLocationForThe =>
      'Wähle den Ort für Wettervorhersage, Radar und Hitzeakklimatisierung im Plan. Das Wetter funktioniert auch bei ausgeschalteter Hitzeakklimatisierung.';

  @override
  String get none => 'Keine';

  @override
  String get disableLocalWeatherAndLocation =>
      'Lokales Wetter und Standortabfragen deaktivieren';

  @override
  String get currentLocation => 'Aktueller Standort';

  @override
  String get followYourDeviceLocation => 'Dem Standort deines Geräts folgen';

  @override
  String get fixedLocation => 'Fester Standort';

  @override
  String get chooseACityOrEnter => 'Stadt wählen oder Koordinaten eingeben';

  @override
  String get chooseCity => 'Stadt wählen';

  @override
  String get coordinates => 'Koordinaten';

  @override
  String get latitude => 'Breitengrad';

  @override
  String get longitude => 'Längengrad';

  @override
  String get saveLocation => 'Standort speichern';

  @override
  String get refreshCurrentLocation => 'Aktuellen Standort aktualisieren';

  @override
  String get citySearchOpenMeteoGeonames =>
      'Städtesuche: Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'Städtenamen: © OpenStreetMap';

  @override
  String get energy => 'ENERGIE';

  @override
  String get currentEnergy => 'AKTUELLE ENERGIE';

  @override
  String get dailyTimeline => 'TAGESVERLAUF';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Energie';

  @override
  String get noData => 'Keine Daten';

  @override
  String get bloodPressureInsights => 'BLUTDRUCK-ANALYSE';

  @override
  String get sys => ' Sys';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod => 'Voriger Blutdruckzeitraum';

  @override
  String get nextBloodPressurePeriod => 'Nächster Blutdruckzeitraum';

  @override
  String get nightDipping => 'Nächtlicher Abfall';

  @override
  String get noMeasurementsInThisPeriod => 'Keine Messungen in diesem Zeitraum';

  @override
  String get fullscreenBloodPressureChart => 'Blutdruck-Diagramm im Vollbild';

  @override
  String get barsMinMaxLineDots =>
      'Balken: Min–Max · Punkte: Durchschnitt · Tippen für Details';

  @override
  String get noMeasurements => 'Keine Messungen';

  @override
  String round(Object round) {
    return '$round';
  }

  @override
  String sysSys2Mmhg(Object sys, Object sys2) {
    return '$sys–$sys2 mmHg';
  }

  @override
  String lengthReadingsAverageMinMax(int length) {
    String _temp0 = intl.Intl.pluralLogic(
      length,
      locale: localeName,
      other: '$length Messungen',
      one: '$length Messung',
    );
    return '$_temp0 · Durchschnitt / Min–Max';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'BLUTDRUCK · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Vollbild-Blutdruckdiagramm schließen';

  @override
  String get chooseScale => 'Waage wählen';

  @override
  String get noScalesFoundStepOn =>
      'Keine Waage gefunden. Stell dich auf die Waage und versuche es erneut.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO gespeichert:';

  @override
  String get renphoScaleBle2 => 'RENPHO Waage (BLE)';

  @override
  String get changeMeasurementType => 'Messart ändern';

  @override
  String get addMeasurement => 'Messung hinzufügen';

  @override
  String get whatAreYouMeasuring => 'Was misst du?';

  @override
  String get chooseAnotherMeasurement => 'Andere Messung wählen';

  @override
  String get saveMeasurement => 'Messung speichern';

  @override
  String get skip => 'Überspringen';

  @override
  String get connectHiloService => 'Hilo-Dienst verbinden';

  @override
  String get connectHilo => 'Hilo verbinden';

  @override
  String get connectCoros => 'Coros verbinden';

  @override
  String get europe => 'Europa';

  @override
  String get unitedStates => 'USA';

  @override
  String get asia => 'Asien';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · Blutdruck';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, Standard, Hilo-Manschette';

  @override
  String get onbIndoorTile => 'Bluetooth · Concept2, Rudergeräte, Bikes';

  @override
  String get cloudCuffData => 'Cloud · Manschettendaten';

  @override
  String get apiSync => 'API-Synchronisierung';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · HRV-Brustgurt';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'Systemdaten zur Gesundheit';

  @override
  String get cloudScaleHistory => 'Cloud · Waagenverlauf';

  @override
  String get bluetoothWeightBody => 'Bluetooth · Gewicht & Körper';

  @override
  String get connectYourDevices => 'Verbinde deine Geräte';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get connectGarmin => 'Garmin verbinden';

  @override
  String get connectAppleHealth => 'Apple Health verbinden';

  @override
  String get dataSynced => 'DATEN SYNCHRONISIERT';

  @override
  String get pairHiloPod => 'Hilo Pod koppeln';

  @override
  String get chooseStrap => 'Brustgurt wählen';

  @override
  String namePaired(Object name) {
    return '$name gekoppelt.';
  }

  @override
  String get pairPolarH10 => 'Polar H10 koppeln';

  @override
  String get forget => 'Vergessen';

  @override
  String get sendWorkoutToPolar => 'Training an Polar senden';

  @override
  String get connectPolar => 'Polar verbinden';

  @override
  String get signInWithPolarFlow => 'Mit Polar Flow anmelden';

  @override
  String get syncsSleepStagesHrvResting =>
      'Synchronisiert Schlafphasen · HRV · Ruhepuls · Trainings · Schritte';

  @override
  String savedForV(Object v) {
    return 'Gespeichert für $v';
  }

  @override
  String get remove => 'Entfernen';

  @override
  String get polarEMail => 'Polar-E-Mail';

  @override
  String get polarPassword => 'Polar-Passwort';

  @override
  String get pairRenphoScale => 'RENPHO-Waage koppeln';

  @override
  String get connectRenpho => 'Renpho verbinden';

  @override
  String get connectSuunto => 'Suunto verbinden';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS gesendet an $trim';
  }

  @override
  String get resendSms => 'SMS erneut senden';

  @override
  String get retryLoadingPreferences => 'Laden der Einstellungen wiederholen';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'WÖCHENTLICHE TRAININGSZEIT · $toStringAsFixed Std.';
  }

  @override
  String get tapADayToCycle =>
      'Tippe auf einen Tag, um zwischen Training / Ruhe / Kraft zu wechseln.';

  @override
  String get wipeAllData => 'Alle Daten löschen';

  @override
  String get wipeAllDataSubtitle =>
      'Alles auf diesem Gerät, wie nach einer Neuinstallation';

  @override
  String get wipeTitle => 'Alle Daten löschen?';

  @override
  String get wipeMessage =>
      'Das löscht alles, was Fjelia auf diesem Gerät speichert: Aktivitäten, Pläne, Gesundheitswerte, Fotos und Videos, Einstellungen und Anmeldungen. Das lässt sich nicht rückgängig machen. Erstelle vorher ein Backup, wenn du deine Daten behalten willst.';

  @override
  String get wipeMakeBackup => 'Backup erstellen';

  @override
  String get wipeContinue => 'Weiter';

  @override
  String get wipeSureTitle => 'Wirklich alles löschen?';

  @override
  String get wipeSureMessage =>
      'Fjelia startet danach wie nach einer Neuinstallation. Apple Health und die verbundenen Dienste behalten ihre eigenen Daten; geladene KI-Modelle bleiben.';

  @override
  String get wipeConfirm => 'Alles löschen';

  @override
  String get wipeRunning => 'Alle Daten werden gelöscht…';

  @override
  String get wipeRecordingActive => 'Beende zuerst die Aufzeichnung.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport: zwei verschiedene Zonen';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia hatte deine Zonen an zwei Stellen gespeichert, und sie unterscheiden sich. Welche stimmen? Deine Wahl gilt ab Beginn der aktuellen Zonen.';

  @override
  String get hrZoneConflictHistory => 'Zonenverlauf';

  @override
  String get hrZoneConflictSettings => 'Frühere Einstellungen';

  @override
  String get hrZoneConflictEstimate => 'Schätzung (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Bitte prüfe deine Zonen';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Gemessen mit den Zonen vom $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Gemessen mit deinen ersten Zonen';

  @override
  String get zoneSourceManual => 'von dir gesetzt';

  @override
  String get zoneSourceDevice => 'von deiner Uhr';

  @override
  String get zoneSourceLt1 => 'LT1-Test';

  @override
  String get zoneSourceLt2 => 'LT2-Test';

  @override
  String get zoneSourceLt2Bike => 'Rad-Schwelle';

  @override
  String get zoneSourceDerived => 'aus deinen Laufzonen';

  @override
  String get zoneSourceEstimate => 'Schätzung (Karvonen)';

  @override
  String get zoneSourceResolved => 'deine Wahl';

  @override
  String get zoneSourceInitial => 'erste Zonen';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport: Deine Zonen liegen mehr als 10 Schläge neben der Schätzung ($zones). Prüfen?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Deine Radzonen liegen über deinen Laufzonen. Normalerweise sind sie etwa 5 Schläge niedriger. Prüfen?';

  @override
  String get hrZoneUseEstimate => 'Schätzung übernehmen';

  @override
  String get zoneChangeStart => 'Startdatum ändern';

  @override
  String get hrZoneNoticeTitle => 'Deine HF-Zonen haben sich geändert';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source): $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone ab $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'HF-Zonen';

  @override
  String get hrZoneNoticeSetting => 'Bei geänderten Zonen benachrichtigen';

  @override
  String get hrZoneNoticeSettingHint =>
      'Wenn deine Uhr deine HF-Zonen ändert. Höchstens einmal am Tag.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport: neue HF-Zonen seit $date';
  }

  @override
  String get doubleDayOk => 'Doppeltag okay';

  @override
  String get doubleDayNeedsHours => 'Doppeltage gibt es ab 5 h pro Woche.';

  @override
  String get birthYearOptional => 'Geburtsjahr (optional)';

  @override
  String get addAnother => 'Weiteres hinzufügen';

  @override
  String get knowYourBodyTrainSmarter =>
      'Kenne deinen Körper.\nTrainiere klüger.';

  @override
  String get allYourHealthDevicesOne =>
      'Alle deine Gesundheitsgeräte. Eine intelligente Ansicht.';

  @override
  String get areYouReadyToTrain => 'Bist du heute bereit fürs Training?';

  @override
  String get hrvRecoveryScoreRestingHr => 'HRV · Erholungswert · Ruhepuls';

  @override
  String get didYouActuallyRecoverLast =>
      'Hast du dich letzte Nacht wirklich erholt?';

  @override
  String get sleepStagesDeepSleepSpo => 'Schlafphasen · Tiefschlaf · SpO₂';

  @override
  String get isYourBloodPressureUnder => 'Ist dein Blutdruck unter Kontrolle?';

  @override
  String get continuousBpNightDippingTrends =>
      'Kontinuierlicher Blutdruck · Nächtlicher Abfall · Trends';

  @override
  String get howHardDidYouPush => 'Wie hart hast du diese Woche trainiert?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Trainingsbelastung · TRIMP · Strain-Wert';

  @override
  String get isYourBodyCompositionImproving =>
      'Verbessert sich deine Körperzusammensetzung?';

  @override
  String get weightBodyFatMuscleMass => 'Gewicht · Körperfett · Muskelmasse';

  @override
  String get getStarted => 'Los geht\'s';

  @override
  String get yourDataStaysOnYour =>
      'Deine Daten. Du entscheidest, was du teilst.';

  @override
  String get bodyScale => 'Körperwaage';

  @override
  String get bodyComposition => 'Körperzusammensetzung';

  @override
  String get sleep => 'SCHLAF';

  @override
  String get sleepPerformance => 'SCHLAFLEISTUNG';

  @override
  String get sleepHistory => 'Schlafverlauf';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String lessLabel(Object label) {
    return 'Weniger $label';
  }

  @override
  String moreLabel(Object label) {
    return 'Mehr $label';
  }

  @override
  String get gymMode => 'Gym-Modus';

  @override
  String get finishWorkout => 'Training beenden';

  @override
  String get workoutActions => 'Trainingsaktionen';

  @override
  String get discardWorkout => 'Training verwerfen';

  @override
  String get allSetsRecorded => 'Alle Sätze erfasst';

  @override
  String get reviewSets => 'Sätze prüfen';

  @override
  String get rest => 'PAUSE';

  @override
  String plannedResttarget(Object restTarget) {
    return 'Geplant $restTarget';
  }

  @override
  String get seconds => 'Sekunden';

  @override
  String get everySetIsSavedAs =>
      'Jeder Satz wird sofort gespeichert. Du kannst diesen Bildschirm jederzeit schließen und das geplante Training später fortsetzen.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get unofficialTitle => 'Inoffizielle Verbindung';

  @override
  String unofficialAccountBody(String service) {
    return '$service wird vom Hersteller weder angeboten noch unterstützt: Fjelia meldet sich so an wie die App des Herstellers. Die Verbindung kann jederzeit aufhören zu funktionieren, und ihre Nutzung kann den Nutzungsbedingungen von $service widersprechen. Nutze sie nur mit deinem eigenen Konto. Deine Anmeldedaten bleiben auf diesem Gerät.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia liest $service direkt per Bluetooth, ohne App, Konto oder Server des Herstellers. Das wird vom Hersteller weder angeboten noch unterstützt. Es kann jederzeit aufhören zu funktionieren, und die Nutzung kann den Bedingungen des Herstellers widersprechen. Nutze es nur mit deinem eigenen Gerät.';
  }

  @override
  String get unofficialAccept => 'Verstanden';

  @override
  String get apply => 'Anwenden';

  @override
  String get effortScale => 'Anstrengungsskala';

  @override
  String get setType => 'Satztyp';

  @override
  String get reps => 'Wiederholungen';

  @override
  String get range => 'Bereich';

  @override
  String get time => 'Zeit';

  @override
  String get t45Or100 => '45 oder 1:00';

  @override
  String get blankWhenNotSet => 'Leer, wenn nicht gesetzt';

  @override
  String get redBand => 'Rotes Band';

  @override
  String get t90Or130 => '90 oder 1:30';

  @override
  String get blankWhenUnknown => 'Leer, wenn unbekannt';

  @override
  String get usePlannedLoad => 'Geplante Last verwenden';

  @override
  String get blankWhenNotMeasured => 'Leer, wenn nicht gemessen';

  @override
  String get exercise => 'Übung';

  @override
  String get changingTheLoadConventionStarts =>
      'Wenn du die Lastkonvention änderst, beginnt für diese Übung ein separater Verlauf.';

  @override
  String get barbellMachine => 'Langhantel, Maschine …';

  @override
  String get load => 'Last';

  @override
  String get loadRefersTo => 'Last bezieht sich auf';

  @override
  String get t2ForAPair => '2 für ein Paar';

  @override
  String get repetitions => 'Wiederholungen';

  @override
  String get availablePlatesOrDumbbells =>
      'Verfügbare Scheiben oder Kurzhanteln';

  @override
  String get rememberForThisEquipment => 'Für dieses Gerät merken';

  @override
  String get findOrNameAnExercise => 'Übung suchen oder benennen';

  @override
  String createTrim(Object trim) {
    return '„$trim“ erstellen';
  }

  @override
  String get customExercise => 'Eigene Übung';

  @override
  String get smallestLoadStep => 'Kleinster Laststeigerungsschritt';

  @override
  String whatRemoved(Object what) {
    return '$what entfernt';
  }

  @override
  String get undo => 'Rückgängig';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get performance => 'Leistung';

  @override
  String get addExercise => 'Übung hinzufügen';

  @override
  String get finishLog => 'Protokoll abschließen';

  @override
  String get keepAsDraft => 'Als Entwurf behalten';

  @override
  String actionsForName(Object name) {
    return 'Aktionen für $name';
  }

  @override
  String get editExercise => 'Übung bearbeiten';

  @override
  String get moveUp => 'Nach oben';

  @override
  String get moveDown => 'Nach unten';

  @override
  String get addSet => 'Satz hinzufügen';

  @override
  String get removeLastSet => 'Letzten Satz entfernen';

  @override
  String get saveAsTemplate => 'Als Vorlage speichern';

  @override
  String savedTitleAsATemplate(Object title) {
    return '„$title“ als Vorlage gespeichert. Dieses Training bleibt unverändert, bis du es speicherst.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Satz $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · Alle Arbeitssätze';
  }

  @override
  String labelRest(Object label) {
    return '$label Pause';
  }

  @override
  String get secondsOrMSs => 'Sekunden oder m:ss';

  @override
  String get applyToAllSets => 'Auf alle Sätze anwenden';

  @override
  String get duplicate => 'Duplizieren';

  @override
  String get supersetWithNext => 'Supersatz mit nächster';

  @override
  String get circuitWithNext => 'Zirkel mit nächster';

  @override
  String actionsForSetN(Object n) {
    return 'Aktionen für Satz $n';
  }

  @override
  String get editSet => 'Satz bearbeiten';

  @override
  String get duplicateSet => 'Satz duplizieren';

  @override
  String get removeSet => 'Satz entfernen';

  @override
  String labelActions(Object label) {
    return '$label Aktionen';
  }

  @override
  String get editRests => 'Pausen bearbeiten';

  @override
  String get ungroup => 'Gruppierung aufheben';

  @override
  String get editExercises => 'Übungen bearbeiten';

  @override
  String get unsavedChanges => 'Nicht gespeicherte Änderungen';

  @override
  String couldNotSaveError(Object error) {
    return 'Speichern nicht möglich: $error';
  }

  @override
  String get history => 'Verlauf';

  @override
  String get exercises => 'Übungen';

  @override
  String get noExercisesArePlannedFor =>
      'Für dieses Training sind noch keine Übungen geplant. Die Notizen oben beschreiben es.';

  @override
  String get addExercises => 'Übungen hinzufügen';

  @override
  String get fromTheBuiltInTemplate =>
      'Aus der integrierten Vorlage. Die Lasten legst du selbst fest; der Verlauf erscheint, sobald du ein Training protokolliert hast.';

  @override
  String get shareExerciseList => 'Übungsliste teilen';

  @override
  String get noSavedStrengthTemplatesYet =>
      'Noch keine gespeicherten Kraftvorlagen. Speichere zuerst eine aus einem geplanten Training.';

  @override
  String get compareWith => 'Vergleichen mit';

  @override
  String estimated1rmUnit(Object unit) {
    return 'Geschätztes 1RM $unit';
  }

  @override
  String get plannedNotRecorded => 'Geplant, nicht erfasst';

  @override
  String get notes => 'Notizen';

  @override
  String get editPerformance => 'Leistung bearbeiten';

  @override
  String get compareWithASavedWorkout =>
      'Mit einem gespeicherten Training vergleichen';

  @override
  String get sessions => 'Einheiten';

  @override
  String get radarUnavailableRetry =>
      'Radar nicht verfügbar · Erneut versuchen';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Wetterdaten von RainViewer';

  @override
  String get openstreetmapContributors => '© OpenStreetMap-Mitwirkende';

  @override
  String get weather => 'Wetter';

  @override
  String get weatherUnavailableRetry =>
      'Wetter nicht verfügbar · Erneut versuchen';

  @override
  String get chooseAFixedLocationIn =>
      'Wähle in den Einstellungen unter Wetter & Standort einen festen Ort oder erlaube den Standortzugriff für lokales Wetter.';

  @override
  String get locationSettings => 'Standorteinstellungen';

  @override
  String get retryLocation => 'Standort erneut abrufen';

  @override
  String round2(Object round) {
    return '$round°';
  }

  @override
  String roundRhRound2Hpa(Object round, Object round2) {
    return '$round% RH · $round2 hPa';
  }

  @override
  String wetBulbTostringasfixedC(Object toStringAsFixed) {
    return 'Feuchtkugel $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Vorheriger Vorhersagetag';

  @override
  String get nextForecastDay => 'Nächster Vorhersagetag';

  @override
  String daysDayForecast(Object days) {
    return '$days-Tage-Vorhersage';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'Dieser Anbieter liefert derzeit $days von $days2 Vorhersagetagen.';
  }

  @override
  String get now => 'Jetzt';

  @override
  String get sunriseSunset => 'Sonnenaufgang / Sonnenuntergang';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Verwenden';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Übungsdetails wurden von dieser Aktivitätsquelle nicht geliefert.';

  @override
  String get logFromPlan => 'Aus Plan protokollieren';

  @override
  String get addExerciseDetails => 'Übungsdetails hinzufügen';

  @override
  String get loadSuggestion => 'Lastvorschlag';

  @override
  String get applyToThisWorkout => 'Auf dieses Training anwenden';

  @override
  String get keepCurrentLoad => 'Aktuelle Last beibehalten';

  @override
  String get setLoadStep => 'Laststeigerung festlegen';

  @override
  String get viewSupportingSets => 'Zugrunde liegende Sätze ansehen';

  @override
  String get supportingSets => 'Zugrunde liegende Sätze';

  @override
  String get noRecordedSessionsYet => 'Noch keine erfassten Einheiten.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return '$name Demonstration. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'Keine Waage gefunden. Stell dich auf die Waage und versuche es erneut.';

  @override
  String get scalePaired => 'Waage gekoppelt';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Gekoppelt – bereit zum Messen';

  @override
  String get chooseHiloCuff => 'Hilo-Manschette wählen';

  @override
  String get noCuffFoundWakeYour =>
      'Keine Manschette gefunden. Wecke die Manschette auf und suche erneut.';

  @override
  String get hiloCuffAktiiaC => 'Hilo-Manschette (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia => 'Blutdruck auf Abruf über BLE';

  @override
  String get selectHiloPodWristband => 'Hilo Pod (Armband) auswählen';

  @override
  String get rescan => 'Erneut suchen';

  @override
  String get noDevicesFoundTapTo =>
      'Keine Geräte gefunden. Tippe auf ↻, um erneut zu suchen.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · Spot-HRV';

  @override
  String get aSeparateHrvReadingBefore =>
      'Eine separate HRV-Messung vor oder nach dem Training. Diese Messungen ersetzen nicht die nächtliche Garmin-HRV und ändern deinen Bereitschaftswert nicht.';

  @override
  String get wearTheStrapWithMoist =>
      'Trage den Gurt mit angefeuchteten Elektroden. Halte still und atme normal. Verwende für Vergleiche dieselbe Körperhaltung und Aufnahmedauer. Notiere nach dem Training, wie lange du zuerst geruht hast.';

  @override
  String get measurement => 'Messung';

  @override
  String get posture => 'Körperhaltung';

  @override
  String get recordingLengthPlus1Min => 'Aufnahmedauer · plus 1 Min. Ruhephase';

  @override
  String get t2Minutes => '2 Minuten';

  @override
  String get t5Minutes => '5 Minuten';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minuten seit Trainingsende (optional)';

  @override
  String get sessionOrNotesOptional => 'Einheit oder Notizen (optional)';

  @override
  String connectName(Object name) {
    return '$name verbinden';
  }

  @override
  String get findPolarH10 => 'Polar H10 suchen';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Verbunden: $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'Warte auf Herzfrequenz und RR-Intervalle. Prüfe den Kontakt des Gurts.';

  @override
  String get startMeasurement => 'Messung starten';

  @override
  String get cancelMeasurement => 'Messung abbrechen';

  @override
  String get spotHrvRmssd => 'Spot-HRV · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length nutzbare Intervalle · $toStringAsFixed % Abdeckung';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD: $lnRmssd · Roh-RMSSD: $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'Die Signalqualität ist zu niedrig zum Speichern. Wiederhole die Messung mit gutem Gurtkontakt. Erforderlich sind mindestens 95 % nutzbare Intervalle und 90 % Abdeckung.';

  @override
  String get savedToSpotHrvHistory => 'In der Spot-HRV-Historie gespeichert.';

  @override
  String get newMeasurement => 'Neue Messung';

  @override
  String get signalScreeningExcludesPoorContact =>
      'Die Signalprüfung schließt schlechten Kontakt, RR außerhalb von 250–2500 ms und Intervalle mit mehr als 25 % Abweichung vom lokalen Median aus. Lücken werden nicht überbrückt. Dies ist kein medizinischer Test und kein eigenständiger Bereitschaftswert.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'Verlauf · $label · $label2 · $duration Min.';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Nur Messungen mit demselben Kontext, derselben Körperhaltung und Dauer werden zusammen angezeigt.';

  @override
  String get noMatchingMeasurementsYet => 'Noch keine passenden Messungen.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'RR-Intervalle exportieren (CSV)';

  @override
  String get deleteMeasurement => 'Messung löschen';

  @override
  String get remindMeToMeasureHrv =>
      'Erinnere mich nach dem Training an die HRV-Messung';

  @override
  String get appleHealthIsNoLonger => 'Apple Health ist nicht mehr verfügbar';

  @override
  String get later => 'Später';

  @override
  String get reconnect => 'Neu verbinden';

  @override
  String get gripStrength => 'Griffkraft';

  @override
  String get leftKg => 'Links (kg)';

  @override
  String get rightKg => 'Rechts (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'L $leftKg · R $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Benachrichtigungen sind aus. Du kannst trotzdem von deinem Training aus messen.';

  @override
  String get noRemindersFrom2200 => 'Keine Erinnerungen von 22:00 bis 07:00';

  @override
  String get aReminderThatWouldFall =>
      'Eine Erinnerung, die in diese Zeit fiele, wird übersprungen und nicht auf den Morgen verschoben.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Erinnerungen erscheinen leise in der Mitteilungsliste.';

  @override
  String get noForecastForThisDay => 'Keine Vorhersage für diesen Tag';

  @override
  String get fullscreen => 'Vollbild';

  @override
  String source(Object source) {
    return '● $source';
  }

  @override
  String get temperatureC => '● Temperatur °C';

  @override
  String get rainMm => '▥ Regen mm';

  @override
  String get uvIndex => '— UV-Index';

  @override
  String get closeFullscreenWeatherChart => 'Vollbild-Wetterdiagramm schließen';

  @override
  String get sleepStages => 'SCHLAFPHASEN';

  @override
  String get noStageTimelineForThis => 'Kein Phasenverlauf für diese Nacht.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Nur Beispiele: Prüfe die Werte auf deinem Produktetikett und trage sie pro Portion ein. Unbekannte Nährstoffe leer lassen; 0 nur eintragen, wenn der Wert bekannt ist.';

  @override
  String get nutritionStrategy => 'Ernährungsstrategie';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'Es wurde keine Ernährungsstrategie vor dem Training gespeichert.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g Kohlenhydrate/Std. · $fluid ml/Std. · $sodium mg Natrium/Std.';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Vorhersage aktualisiert – prüfe oder berechne die gespeicherte Strategie neu.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Strategie gespeichert $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'Während des Trainings gesamt: $totalCarbs g Kohlenhydrate · $totalFluid ml · $totalSodium mg Natrium';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Alle 20 Min.: etwa $carbs g Kohlenhydrate und $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Packungsmengen enthalten volle Behälter; du musst nicht alles verbrauchen.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Training geändert – prüfe oder berechne die gespeicherte Strategie neu.';

  @override
  String get conditionsAndFeedingPlan => 'Bedingungen und Verpflegungsplan';

  @override
  String get editStrategy => 'Strategie bearbeiten';

  @override
  String get recalculate => 'Neu berechnen';

  @override
  String get actualNutrition => 'Tatsächliche Ernährung';

  @override
  String get someProductValuesAreUnknown =>
      'Einige Produktwerte sind unbekannt; die Summen sind unvollständig.';

  @override
  String get logFoodAndFluids => 'Essen und Getränke protokollieren';

  @override
  String get recordWhatYouActuallyHad =>
      'Trage ein, was du tatsächlich zu dir genommen hast. Die geplante Zufuhr wird nicht in dieses Protokoll übernommen.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Verstrichene Minuten inkl. Pausen (optional)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Erfasste Dauer: $activity Min.';
  }

  @override
  String get compareWithSavedStrategy =>
      'Mit gespeicherter Strategie vergleichen';

  @override
  String get useMatchedSessionIfAvailable =>
      'Passende Einheit verwenden, falls vorhanden';

  @override
  String get noPlanComparison => 'Kein Planvergleich';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable =>
      'Verknüpfte Strategie nicht verfügbar';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Aufnahme entfernen';

  @override
  String get addFoodOrDrink => 'Essen oder Getränk hinzufügen';

  @override
  String get iHadNoIntake => 'Ich habe nichts zu mir genommen';

  @override
  String get giGutComfort => 'Magen-Darm-Verträglichkeit';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'Was hat funktioniert / Symptome / Zugangsprobleme';

  @override
  String get saveDraft => 'Entwurf speichern';

  @override
  String get skipLoggingThisActivity =>
      'Protokollierung dieser Aktivität überspringen';

  @override
  String get nutritionAndFluids => 'Ernährung und Flüssigkeit';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Produkte, Verträglichkeit und gemessene Schweißverluste';

  @override
  String get postWorkoutIntakeReminder =>
      'Erinnerung an Aufnahme nach dem Training';

  @override
  String get onceAfterARecentEndurance =>
      'Einmal nach einem kürzlichen Ausdauertraining; Ruhezeit 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Hilo-Blutdruckbericht hinzufügen';

  @override
  String get readingPdfReportsIsOnly =>
      'PDF-Berichte lesen ist nur unter iOS und macOS möglich.';

  @override
  String get chooseAnotherReport => 'Anderen Bericht wählen';

  @override
  String get biologicalAge => 'Biologisches Alter';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂max $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Beiträge der Faktoren';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Geschätzter Bereich $round–$round2 Jahre. Eine Modellschätzung, keine medizinische Diagnose.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'Keine Energiemessungen für diesen Tag';

  @override
  String get scanningStepOnTheScale =>
      'Suche läuft … stell dich auf die Waage, wenn du bereit bist.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Taille: $waist cm – monatlich im Profil aktualisieren';
  }

  @override
  String get measuring => 'Messe …';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get systolic => 'Systolisch';

  @override
  String get diastolic => 'Diastolisch';

  @override
  String get heartRate => 'Herzfrequenz';

  @override
  String get weight => 'Gewicht';

  @override
  String get bodyFat => 'Körperfett';

  @override
  String get duration => 'Dauer';

  @override
  String get deep => 'Tief';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Name der Aktivität';

  @override
  String get sport => 'Sportart';

  @override
  String get distance => 'Distanz';

  @override
  String get saved => 'Gespeichert';

  @override
  String get connectionFailedCheckYourInternet =>
      'Verbindung fehlgeschlagen. Prüfe deine Internetverbindung.';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get passwordTooShort => 'Passwort zu kurz';

  @override
  String get loginFailedCheckYourEmail =>
      'Anmeldung fehlgeschlagen. Prüfe E-Mail und Passwort.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Verbindung fehlgeschlagen. Prüfe deine Zugangsdaten und die Internetverbindung.';

  @override
  String get region => 'Region';

  @override
  String get hiloPod => 'Hilo Pod';

  @override
  String get hiloAccount => 'Hilo-Konto';

  @override
  String get garmin => 'Garmin';

  @override
  String get coros => 'Coros';

  @override
  String get suunto => 'Suunto';

  @override
  String get polarH10 => 'Polar H10';

  @override
  String get polar => 'Polar';

  @override
  String get renphoAccount => 'Renpho-Konto';

  @override
  String get garminConnectEmail => 'Garmin-Connect-E-Mail';

  @override
  String get verifyMfaCode => 'MFA-Code bestätigen';

  @override
  String get verificationCode => 'Bestätigungscode';

  @override
  String errorE(Object e) {
    return 'Fehler: $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'Kein Hilo Pod gefunden. Stelle sicher, dass er geladen und in der Nähe ist.';

  @override
  String scanFailedE(Object e) {
    return 'Suche fehlgeschlagen: $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Nach Pod suchen';

  @override
  String get scanForPolarH10 => 'Nach Polar H10 suchen';

  @override
  String get couldNotReachPolarCheck =>
      'Polar nicht erreichbar. Prüfe deine Verbindung.';

  @override
  String get signInAndSendWorkout => 'Anmelden und Training senden';

  @override
  String get scanForScale => 'Nach Waage suchen';

  @override
  String get passwordRequired => 'Passwort erforderlich';

  @override
  String get enterYourPhoneNumberWith =>
      'Gib deine Telefonnummer (mit Ländervorwahl, z. B. +49 …) und deine Suunto-E-Mail ein.';

  @override
  String get enterThePinFromThe => 'Gib die PIN aus der SMS ein.';

  @override
  String get incorrectPinPleaseTryAgain =>
      'Falsche PIN. Bitte versuche es erneut.';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get suuntoAccountEmail => 'E-Mail des Suunto-Kontos';

  @override
  String get enterPinFromSms => 'PIN aus der SMS eingeben';

  @override
  String get verifyConnect => 'Bestätigen & verbinden';

  @override
  String get sendSmsCode => 'SMS-Code senden';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'Einstellungen konnten nicht gespeichert werden: $e';
  }

  @override
  String get mon => 'Mo';

  @override
  String get tue => 'Di';

  @override
  String get wed => 'Mi';

  @override
  String get thu => 'Do';

  @override
  String get fri => 'Fr';

  @override
  String get sat => 'Sa';

  @override
  String get sun => 'So';

  @override
  String get male => 'Männlich';

  @override
  String get female => 'Weiblich';

  @override
  String get other => 'Andere';

  @override
  String get running => 'Laufen';

  @override
  String get trailRunning => 'Trailrunning';

  @override
  String get cycling => 'Radfahren';

  @override
  String get swimming => 'Schwimmen';

  @override
  String get triathlon => 'Triathlon';

  @override
  String get hiking => 'Wandern';

  @override
  String get rowing => 'Rudern';

  @override
  String get buildMyPlan => 'Meinen Plan erstellen';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Halte regelmäßige Schlaf- und Aufstehzeiten ein, um deine Schlafroutine zu unterstützen.';

  @override
  String get thisWorkoutHasNoSets => 'Dieses Training hat keine Sätze.';

  @override
  String loadName(Object name) {
    return 'Last ($name)';
  }

  @override
  String get setLabel => 'Satz';

  @override
  String get lowestReps => 'Niedrigste Wiederholungen';

  @override
  String get highestReps => 'Höchste Wiederholungen';

  @override
  String get repsPerSide => 'Wiederholungen pro Seite';

  @override
  String get fromReps => 'Von Wdh.';

  @override
  String get toReps => 'Bis Wdh.';

  @override
  String get addedLoad => 'Zusatzlast';

  @override
  String get assistance => 'Unterstützung';

  @override
  String get tempoOptional => 'Tempo (optional)';

  @override
  String get notesOptional => 'Notizen (optional)';

  @override
  String get enterTheRepetitionsDone =>
      'Gib die ausgeführten Wiederholungen ein.';

  @override
  String plannedUnit(Object unit) {
    return 'Geplant $unit';
  }

  @override
  String get repsDone => 'Ausgeführte Wdh.';

  @override
  String get resistance => 'Widerstand';

  @override
  String get implementsLabel => 'Geräte';

  @override
  String get name => 'Name';

  @override
  String get instructionsOptional => 'Anleitung (optional)';

  @override
  String get remember => 'Merken';

  @override
  String get notSavedYet => 'Noch nicht gespeichert';

  @override
  String get saving => 'Speichere …';

  @override
  String get couldNotSave => 'Speichern nicht möglich';

  @override
  String get plannedValuesAreHintsNot =>
      'Geplante Werte sind Hinweise, keine Ergebnisse. Tippe auf einen Satz, um ihn zu erfassen.';

  @override
  String get completedAsPlanned => 'Wie geplant abgeschlossen';

  @override
  String get save => 'Speichern';

  @override
  String get nameTheTemplate => 'Benenne die Vorlage.';

  @override
  String setN(Object n) {
    return 'Satz $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Änderungen gelten nur für dieses Training. Abgeschlossene Trainings und andere Einheiten bleiben unverändert.';

  @override
  String get saveForThisWorkout => 'Für dieses Training speichern';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Bekannt für $known von $of Sätzen mit Last';
  }

  @override
  String get sessionEstimate => 'Einheitsschätzung';

  @override
  String get calculatedRange => 'Berechneter Bereich';

  @override
  String get timedWork => 'Zeitbasierte Arbeit';

  @override
  String get strengthTraining => 'Krafttraining';

  @override
  String get theExercisesCouldNotBe =>
      'Die Übungen konnten nicht geladen werden.';

  @override
  String get resumeWorkout => 'Training fortsetzen';

  @override
  String get strengthWorkout => 'Krafttraining';

  @override
  String get untitledTemplate => 'Unbenannte Vorlage';

  @override
  String get theRecordedExercisesCouldNot =>
      'Die erfassten Übungen konnten nicht geladen werden.';

  @override
  String get exercisesPerformed => 'Ausgeführte Übungen';

  @override
  String get comparedWithThePlanAs =>
      'Verglichen mit dem Plan, wie er beim Start der Protokollierung war.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Höchste Arbeitslast ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => 'Geschätztes 1RM, Mitte des Bereichs';

  @override
  String get noLoggedSessionsYet => 'Noch keine protokollierten Einheiten.';

  @override
  String get noRadarFramesAvailable => 'Keine Radarbilder verfügbar';

  @override
  String get playRadar => 'Radar abspielen';

  @override
  String get pauseRadar => 'Radar pausieren';

  @override
  String get high => 'Hoch';

  @override
  String get clear => 'Klar';

  @override
  String get bodyweight => 'Körpergewicht';

  @override
  String get resistance2 => 'Widerstand —';

  @override
  String assistUnit(Object unit) {
    return 'Unterstützung $unit';
  }

  @override
  String get reps2 => 'Wdh. —';

  @override
  String get notRecorded => 'Nicht erfasst';

  @override
  String get skipped => 'Übersprungen';

  @override
  String get health => 'Gesundheit';

  @override
  String get manual => 'Manuell';

  @override
  String expandName(Object name) {
    return '$name erweitern';
  }

  @override
  String get open => 'Öffnen';

  @override
  String get noScalePaired => 'Keine Waage gekoppelt';

  @override
  String get paired => 'Gekoppelt';

  @override
  String get change => 'Ändern';

  @override
  String get noCuffPaired => 'Keine Manschette gekoppelt';

  @override
  String get noPolarH10FoundWear =>
      'Kein Polar H10 gefunden. Lege den Gurt an, befeuchte die Elektroden und prüfe, ob keine andere App beide Bluetooth-Verbindungen belegt.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Gib die Minuten seit Trainingsende ein, von 0 bis 1440.';

  @override
  String get timingFollowsYourWorkout =>
      'Der Zeitpunkt richtet sich nach deinem Training.';

  @override
  String get recordingStayStill => 'Aufnahme · ruhig bleiben';

  @override
  String get meanHrBpm => 'Mittlere HF · bpm';

  @override
  String get pairAPolarH10First => 'Koppele zuerst einen Polar H10.';

  @override
  String get around30MinutesAfterTraining =>
      'Etwa 30 Minuten nach dem Training, sobald das Training rechtzeitig verfügbar ist.';

  @override
  String get reminderDiagnostics => 'Erinnerungsdiagnose';

  @override
  String get forecast => 'Vorhersage';

  @override
  String forecastRange(int count) {
    return 'Schattiert: Spanne aus $count Vorhersagen';
  }

  @override
  String get enterAName => 'Gib einen Namen ein';

  @override
  String get enterAValidAmount => 'Gib eine gültige Menge ein';

  @override
  String get enterAPositiveAmount => 'Gib eine positive Menge ein';

  @override
  String get maximum120GH => 'Maximal 120 g/Std.';

  @override
  String get carbohydrateTargetGH => 'Kohlenhydratziel g/Std.';

  @override
  String get fluidTargetMlH => 'Flüssigkeitsziel ml/Std.';

  @override
  String get sodiumTargetMgHNot => 'Natriumziel mg/Std. (nicht Salz)';

  @override
  String get surfaceFeedingAccess => 'Untergrund / Verpflegungszugang';

  @override
  String get expectedAscentM => 'Erwarteter Anstieg m';

  @override
  String get expectedAltitudeM => 'Erwartete Höhe m';

  @override
  String get humidity => 'Luftfeuchtigkeit %';

  @override
  String get windKmH => 'Wind km/h';

  @override
  String get dayForecast => 'Tagesvorhersage';

  @override
  String get enteredConditions => 'Eingegebene Bedingungen';

  @override
  String get productFoodName => 'Produkt- / Lebensmittelname';

  @override
  String get servingsQuantity => 'Portionen / Menge';

  @override
  String get when => 'Wann';

  @override
  String get carbohydrateGServing => 'Kohlenhydrate g / Portion';

  @override
  String get fluidMlServing => 'Flüssigkeit ml / Portion';

  @override
  String get caffeineMgServing => 'Koffein mg / Portion';

  @override
  String get proteinGServing => 'Eiweiß g / Portion';

  @override
  String get gel => 'Gel';

  @override
  String get water => 'Wasser';

  @override
  String get sportsDrink => 'Sportgetränk';

  @override
  String get bar => 'Riegel';

  @override
  String get finishIntakeLog => 'Aufnahmeprotokoll abschließen';

  @override
  String get importing => 'Importiere …';

  @override
  String importNewreadings(Object newReadings) {
    return '$newReadings importieren';
  }

  @override
  String get reading => 'Lese …';

  @override
  String get chooseReportPdf => 'Bericht wählen (PDF)';

  @override
  String get yourTrainingHistoryIsReady => 'Dein Trainingsverlauf ist bereit';

  @override
  String get importingYourTrainingHistory => 'Trainingsverlauf wird importiert';

  @override
  String get stopImport => 'Import stoppen';

  @override
  String get dismiss => 'Schließen';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Briefing ohne KI';

  @override
  String get noBriefing => 'Kein Briefing';

  @override
  String get ruleBasedSummaryFromYour =>
      'Regelbasierte Zusammenfassung deiner Gesundheitsdaten – keine API-Aufrufe';

  @override
  String get hideTheBriefingCard => 'Briefing-Karte ausblenden';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'Zustandsverwaltung';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Interaktive Karten';

  @override
  String get chartsGraphs => 'Diagramme & Grafiken';

  @override
  String get secureCredentialStorage => 'Sichere Speicherung von Zugangsdaten';

  @override
  String get markdownRendering => 'Markdown-Darstellung';

  @override
  String get appleOnDeviceAi => 'Apples KI auf dem Gerät';

  @override
  String get cryptography => 'Kryptografie';

  @override
  String get appleHealthHealthConnect => 'Apple Health & Health Connect';

  @override
  String get runtimePermissions => 'Laufzeitberechtigungen';

  @override
  String get shareExport => 'Teilen & Exportieren';

  @override
  String get openUrls => 'URLs öffnen';

  @override
  String get internationalisation => 'Internationalisierung';

  @override
  String get utilities => 'Hilfsprogramme';

  @override
  String get icons => 'Symbole';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Fjelia-Feedback';

  @override
  String get couldNotSendTheReport =>
      'Bericht konnte nicht gesendet werden. Dein Text ist noch da. Bitte versuche es erneut.';

  @override
  String get yourEmail => 'Deine E-Mail';

  @override
  String get enterAValidEmailAddress => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get subject => 'Betreff';

  @override
  String get sending => 'Sende …';

  @override
  String get sendReport => 'Bericht senden';

  @override
  String get sleepRecovery => 'Schlaf & Erholung';

  @override
  String get activitiesTraining => 'Aktivitäten & Training';

  @override
  String get bodyWellness => 'Körper & Wohlbefinden';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Renpho Waage';

  @override
  String get connected => 'Verbunden';

  @override
  String get notConnected => 'Nicht verbunden';

  @override
  String get manage => 'Verwalten';

  @override
  String get connect => 'Verbinden';

  @override
  String get habits => 'Gewohnheiten';

  @override
  String get smokingAlcohol => 'Rauchen, Alkohol';

  @override
  String get clinicalLab => 'Laborwerte';

  @override
  String get hba1cLipidsKidney => 'HbA1c, Blutfette, Nieren';

  @override
  String get sex => 'Geschlecht';

  @override
  String get smoking => 'Rauchen';

  @override
  String get never => 'Nie';

  @override
  String get former => 'Früher';

  @override
  String get current => 'Aktuell';

  @override
  String get hba1c => 'HbA1c';

  @override
  String get diabetes => 'Diabetes';

  @override
  String get prediabetes => 'Prädiabetes';

  @override
  String get type1 => 'Typ 1';

  @override
  String get type2 => 'Typ 2';

  @override
  String get apob => 'ApoB';

  @override
  String get optionalPlansAndPaceGuides =>
      'Optional. Pläne und Tempoempfehlungen nutzen es; auch der Anstieg oben prägt das Training.';

  @override
  String get addRaceGoal2 => 'Wettkampfziel hinzufügen';

  @override
  String get editRaceGoal => 'Wettkampfziel bearbeiten';

  @override
  String get trailRunning2 => 'Trailrunning';

  @override
  String get roadCycling => 'Rennrad';

  @override
  String get gravel => 'Gravel';

  @override
  String get indoorRowing => 'Indoor-Rudern';

  @override
  String get selectDate => 'Datum wählen';

  @override
  String get committed => 'Fest eingeplant';

  @override
  String get flexible => 'Flexibel';

  @override
  String get notGoing => 'Nicht dabei';

  @override
  String get notSaid => 'Nicht angegeben';

  @override
  String get finish => 'Zielzeit';

  @override
  String get saveGoal => 'Ziel speichern';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Alle erfassten Trainings als Tabelle exportieren.';

  @override
  String get backupsIncludeYourHealthData =>
      'Sicherungen enthalten deine Gesundheitsdaten, Trainingspläne und Profileinstellungen. Zugangsdaten sind ausgeschlossen. Beim Wiederherstellen werden lokale Daten ersetzt.';

  @override
  String get trail => 'Trail';

  @override
  String get inlineSkating => 'Inlineskaten';

  @override
  String get nordicClassic => 'Langlauf klassisch';

  @override
  String get skateSkiing => 'Langlauf Skating';

  @override
  String get strength => 'Kraft';

  @override
  String get walking => 'Gehen';

  @override
  String get yoga => 'Yoga';

  @override
  String get skiing => 'Skifahren';

  @override
  String get climbing => 'Klettern';

  @override
  String get monday => 'Montag';

  @override
  String get sunday => 'Sonntag';

  @override
  String get month => 'Monat';

  @override
  String get week => 'Woche';

  @override
  String get list => 'Liste';

  @override
  String get train => 'Training';

  @override
  String get restDay => 'Ruhe';

  @override
  String get kilogramsKg => 'Kilogramm (kg)';

  @override
  String get poundsLb => 'Pfund (lb)';

  @override
  String get regenerateWorkouts => 'Trainings neu erstellen';

  @override
  String get starting => 'Starte';

  @override
  String get allPlannedWorkoutsDeleted => 'Alle geplanten Trainings gelöscht.';

  @override
  String get searching => 'Suche …';

  @override
  String get searchCity => 'Stadt suchen';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Fester Standort gespeichert. Das Wetter wird aktualisiert.';

  @override
  String get locationDisabledThePlanWeather =>
      'Standort deaktiviert. Die Wetterkarte im Plan ist ausgeblendet.';

  @override
  String locationSetToName(Object name) {
    return 'Standort auf $name gesetzt';
  }

  @override
  String get notEnoughDaytimeAndNighttime =>
      'Nicht genug Tages- und Nachtmessungen';

  @override
  String get onlyTheWeightWasReceived =>
      'Nur das Gewicht wurde empfangen. Für Körperfett, Muskeln und die übrigen Werte stelle dich barfuß auf die Metallelektroden und bleibe stehen, bis die Waage fertig ist.';

  @override
  String get addYourWaistInProfile =>
      'Trage deinen Taillenumfang im Profil ein, um das Viszeralfett zu schätzen.';

  @override
  String get manualActivity => 'Manuelle Aktivität';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'Diese Zugangsdaten werden verschlüsselt auf deinem Gerät gespeichert (iOS-Schlüsselbund / Android Keystore). Sie werden nur an Hilo gesendet.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Coros-Zugangsdaten werden verschlüsselt auf deinem Gerät gespeichert. Fjelia liest Daten direkt über die Coros-Cloud-API. Es ist dieselbe API wie in der Web-App Coros Training Hub.';

  @override
  String get connectAnyCombinationYouCan =>
      'Verbinde beliebige Kombinationen – du kannst später jederzeit in den Einstellungen weitere hinzufügen.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Garmin-Zugangsdaten werden verschlüsselt auf deinem Gerät gespeichert. Fjelia nutzt die inoffizielle Garmin-Connect-API – denselben Ansatz wie viele Community-Apps.';

  @override
  String get enterTheVerificationCode => 'Bestätigungscode eingeben';

  @override
  String get appleHealthDataAccess =>
      'Fjelia liest deine Gesundheitsdaten aus Apple Health. Mit deiner Erlaubnis kann es auch synchronisierte Daten in Apple Health schreiben. Verwalte den Zugriff in den Einstellungen deines Geräts.';

  @override
  String get scanAgain => 'Erneut suchen';

  @override
  String get wearTheHiloBandDuring =>
      'Trage das Hilo-Band im Schlaf für eine kontinuierliche Blutdruckaufzeichnung. Die Daten werden jeden Morgen beim Öffnen der App automatisch synchronisiert.';

  @override
  String get noPolarH10FoundWear2 =>
      'Kein Polar H10 gefunden. Lege den Gurt mit angefeuchteten Elektroden an und stelle sicher, dass keine andere App (oder Uhr) damit verbunden ist; suche dann erneut.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Lege den Gurt vor der Suche mit angefeuchteten Elektroden an. Miss später über + → Polar-H10-HRV-Messung; die Ergebnisse erscheinen neben deiner nächtlichen HRV.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Angemeldet. Geplante Trainings können jetzt an Polar gesendet werden. Ältere Einheiten werden mit der nächsten vollständigen Verlaufssynchronisierung importiert.';

  @override
  String get saveYourPolarFlowLogin =>
      'Speichere deinen Polar-Flow-Login, um geplante Trainings zu senden und Einheiten zu importieren, die älter als 30 Tage sind. Er bleibt im Schlüsselbund dieses Geräts und wird nur an Polar gesendet. Sende ein Training über das Planer-Blatt und synchronisiere dann Polar Flow mit deiner Uhr. Prüfe, ob deine Polar-Herzfrequenzzonen zu Fjelia passen.';

  @override
  String get signInToSendThis =>
      'Melde dich an, um dieses Training an deinen Polar-Flow-Kalender zu senden. Dein Login bleibt im Schlüsselbund dieses Geräts und wird nur an Polar gesendet. Synchronisiere nach dem Senden Polar Flow mit deiner Uhr.';

  @override
  String get checkAndSave => 'Prüfen und speichern';

  @override
  String get noScaleFoundStepOn =>
      'Keine Waage gefunden. Stell dich auf die Waage, damit sie aufwacht, und suche dann erneut.';

  @override
  String get stepOnTheScaleBefore =>
      'Stell dich vor der Suche auf die Waage, damit sie aufwacht. Später nimmst du über + → RENPHO-Waage eine Messung vor.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Renpho-Zugangsdaten werden verschlüsselt auf deinem Gerät gespeichert. Fjelia kommuniziert direkt mit der Renpho-Cloud-API.';

  @override
  String get couldNotSendSmsCheck =>
      'SMS konnte nicht gesendet werden. Prüfe deine Telefonnummer und die Internetverbindung.';

  @override
  String get theEmailIsUsedFor =>
      'Die E-Mail wird für die sichere Anfragesignatur verwendet und nicht an Suunto-Server gesendet.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto verwendet SMS-Verifizierung (wie die Suunto-App). Ein einmaliger PIN wird an dein Telefon gesendet. Deine Zugangsdaten werden nur verschlüsselt auf dem Gerät gespeichert.';

  @override
  String get tellUsAboutYourRace =>
      'Erzähl uns von deinem Wettkampf und deinem Zeitplan. Fjelia erstellt jetzt deinen Plan und ermittelt dein Niveau aus deinen bisherigen Aktivitäten (Garmin, Suunto, Polar, COROS, Apple Health), sobald sie geladen sind.';

  @override
  String get noAccountConnectedSoFjelia =>
      'Kein Konto verbunden, daher hat Fjelia keinen Verlauf zum Lernen. Verbinde Garmin, Suunto, Polar, COROS oder Apple Health, dann entscheidet dein echtes Training.';

  @override
  String get yourPastActivitiesAreStill =>
      'Deine bisherigen Aktivitäten werden noch importiert. Du kannst deinen Plan schon jetzt erstellen – er wird nach Abschluss des Imports automatisch verfeinert.';

  @override
  String get buildingYourPlan => 'Dein Plan wird erstellt …';

  @override
  String get saveContinue => 'Speichern & weiter';

  @override
  String get addYourMainPriorityA =>
      'Füge deinen Hauptwettkampf (Priorität A) hinzu. Der Plan wird darauf periodisiert: Grundlage, Aufbau, Spitze und Tapering.';

  @override
  String get noMeasurementsYet => 'Noch keine Messungen';

  @override
  String get date => 'Datum';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'Der Tiefschlaf liegt unter dem Optimum ($round %). Vermeide Alkohol und schwere Mahlzeiten 3 Std. vor dem Schlafen.';
  }

  @override
  String get finishWithSetsOpen => 'Mit offenen Sätzen beenden?';

  @override
  String get completeThePlannedWorkout => 'Geplantes Training abschließen?';

  @override
  String get marksThePlannedSessionAs =>
      'Markiert die geplante Einheit mit diesem Training als erledigt.';

  @override
  String get discardThisWorkout => 'Dieses Training verwerfen?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Entfernt das Training und jeden darin erfassten Satz.';

  @override
  String assistanceName(Object name) {
    return 'Unterstützung ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Gib Sekunden oder m:ss ein.';

  @override
  String get enterTheLoadAsA => 'Gib die Last als Zahl ein.';

  @override
  String get loadCannotBeNegative => 'Die Last darf nicht negativ sein.';

  @override
  String get enterTheEffortValue => 'Gib den Anstrengungswert ein.';

  @override
  String get nameTheExercise => 'Benenne die Übung.';

  @override
  String get atLeastOneImplement => 'Mindestens ein Gerät.';

  @override
  String get anIncrementMustBePositive => 'Eine Steigerung muss positiv sein.';

  @override
  String get enterAPositiveStep => 'Gib einen positiven Schritt ein.';

  @override
  String get repsInReserve => 'Wiederholungen in Reserve';

  @override
  String get loadPerImplement => 'Last pro Gerät';

  @override
  String get restAfterThisSet => 'Pause nach diesem Satz';

  @override
  String get enterHowLongTheSet => 'Gib ein, wie lange der Satz gedauert hat.';

  @override
  String get repsDonePerSide => 'Ausgeführte Wdh. pro Seite';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Geplant $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext => 'Genommene Pause vor dem nächsten Satz';

  @override
  String get equipment => 'Ausrüstung';

  @override
  String get implementsUsedTogether => 'Gemeinsam verwendete Geräte';

  @override
  String get smallestLoadStepOptional =>
      'Kleinster Laststeigerungsschritt (optional)';

  @override
  String get theSmallestChangeYourPlates =>
      'Die kleinste Änderung, die deine Scheiben, Kurzhanteln oder Maschine zulassen; wird für diese Ausrüstung gemerkt.';

  @override
  String get loadStep => 'Laststeigerung';

  @override
  String get finishWithIncompleteData => 'Mit unvollständigen Daten beenden?';

  @override
  String get leaveWithoutSaving => 'Ohne Speichern verlassen?';

  @override
  String get theLastChangeCouldNot =>
      'Die letzte Änderung konnte nicht gespeichert werden.';

  @override
  String get comparedWithAPlanChosen =>
      'Verglichen mit einem nach dem Training gewählten Plan. Geplante Werte sind Hinweise, keine Ergebnisse.';

  @override
  String get lastSet => 'Letzter Satz';

  @override
  String get templateName => 'Name der Vorlage';

  @override
  String get betweenExercises => 'Zwischen Übungen';

  @override
  String get betweenRounds => 'Zwischen Runden';

  @override
  String get discardChanges => 'Änderungen verwerfen?';

  @override
  String get yourEditsToThisWorkout =>
      'Deine Änderungen an diesem Training sind nicht gespeichert.';

  @override
  String get estimatedDuration => 'Geschätzte Dauer';

  @override
  String get workingSets => 'Arbeitssätze';

  @override
  String get estimatedExternalVolume => 'Geschätztes externes Volumen';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Last von $unit auf $unit2 nach deiner Prüfung erhöht (Regel v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'Das geplante Training enthält keine Übungen zum Protokollieren.';

  @override
  String get completedSets => 'Abgeschlossene Sätze';

  @override
  String get knownExternalVolume => 'Bekanntes externes Volumen';

  @override
  String get updateStrengthSessions2 => 'Krafteinheiten aktualisieren?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Kommende Einheiten werden ab heute neu geplant: Kraft folgt deinen Wettkampfzielen an jedem Krafttag, mit abwechslungsreichen Einheiten. Abgeschlossene und übersprungene Trainings bleiben; Übungen, die du in einer kommenden Krafteinheit geändert hast, werden ersetzt.';

  @override
  String get thisSessionUsesAnEarlier =>
      'Diese Einheit nutzt eine frühere Kraftvorlage. Aktualisierte Pläne variieren das Krafttraining nach Phase und Wettkampfziel und nutzen jeden Krafttag.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'Das geschätzte 1RM nutzt Epley und Brzycki für abgeschlossene Arbeitssätze mit 1–10 Wiederholungen und bekannter Last und zeigt den Bereich dazwischen. Es ist eine Schätzung, kein getestetes Maximum.';

  @override
  String get localWeather => 'Lokales Wetter';

  @override
  String get today => 'Heute';

  @override
  String get low => 'Niedrig';

  @override
  String get moderate => 'Mäßig';

  @override
  String get overcast => 'Bedeckt';

  @override
  String get partlyCloudy => 'Teils bewölkt';

  @override
  String collapseName(Object name) {
    return '$name einklappen';
  }

  @override
  String get variableLoads => 'Variable Lasten';

  @override
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  ) {
    return 'Regel v$strengthProgressionRuleVersion: die letzten $strengthProgressionMinSessions vergleichbaren Einheiten, jeder Satz am oberen Ende des Wiederholungsziels, mit erfasster Anstrengung und nicht härter als beabsichtigt. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Stell dich vor der Suche auf die Waage';

  @override
  String get scanning => 'Suche läuft …';

  @override
  String get pair => 'Koppeln';

  @override
  String get selectYourAktiiaPWristband =>
      'Wähle dein AKTIIA-P…-Armband. Lege es auf das Ladegerät, um es aufzuwecken, falls es nicht sichtbar ist.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Messung unterbrochen, während die App im Hintergrund war. Bitte wiederholen.';

  @override
  String get noRecentRrDataWith =>
      'Keine aktuellen RR-Daten mit gutem Kontakt. Prüfe den Gurt und wiederhole die Messung.';

  @override
  String get settlingStayStill => 'Zur Ruhe kommen · ruhig bleiben';

  @override
  String get deleteSpotHrvMeasurement => 'Spot-HRV-Messung löschen?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'Dies entfernt die Aufnahme und ihre rohen RR-Intervalle.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Health antwortet nicht mehr, daher hat Fjelia die Verbindung getrennt und liest oder schreibt keine Health-Daten mehr.\n\nErlaube Fjelia erneut unter Einstellungen → Health → Datenzugriff & Geräte → Fjelia und verbinde Apple Health dann neu.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'Dies entfernt die ausgewählte Griffkraftmessung.';

  @override
  String get hideReminderDiagnostics => 'Erinnerungsdiagnose ausblenden';

  @override
  String get loading => 'Lade …';

  @override
  String get touchTheChartForDetails => 'Tippe auf das Diagramm für Details';

  @override
  String get indoor => 'Drinnen';

  @override
  String get road => 'Straße';

  @override
  String get technical => 'Technisch';

  @override
  String get snow => 'Schnee';

  @override
  String get pool => 'Schwimmbad';

  @override
  String get openWater => 'Freiwasser';

  @override
  String get ambientTemperatureC => 'Umgebungstemperatur °C';

  @override
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  ) {
    return 'Nimm etwa $gels Gels ($gelCarbs g Kohlenhydrate je Gel) + $bottles × $bottleMl-ml-Flaschen mit. $drinkCarbs g Kohlenhydrate stammen aus dem Getränkepulver.';
  }

  @override
  String get intakeNotRecorded => 'Aufnahme nicht erfasst';

  @override
  String get loggingDeclinedIntakeUnknown =>
      'Protokollierung abgelehnt – Aufnahme unbekannt';

  @override
  String get confirmedNoIntake => 'Bestätigt: keine Aufnahme';

  @override
  String get draft => 'Entwurf · ';

  @override
  String get actualIntakePerServing => 'Tatsächliche Aufnahme · pro Portion';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minute im Training (nur während, optional)';

  @override
  String get sodiumMgServingNotSalt => 'Natrium mg / Portion (nicht Salz)';

  @override
  String get comfortable => 'Angenehm';

  @override
  String get mildSymptoms => 'Leichte Symptome';

  @override
  String get moderateSymptoms => 'Mäßige Symptome';

  @override
  String get severeSymptoms => 'Starke Symptome';

  @override
  String get personalNutritionSettings => 'Persönliche Ernährungseinstellungen';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Trainierte Kohlenhydrattoleranz g/Std. (bis 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Exportiere den Monatsbericht als PDF in der Hilo-App und wähle ihn hier aus. Es werden nur die Messwerte importiert; Name, E-Mail und Körperdaten im Bericht werden ignoriert.';

  @override
  String get nothingNewAllReadingsWere =>
      'Nichts Neues: Alle Messwerte waren bereits gespeichert.';

  @override
  String get historyImportIncomplete => 'Verlaufsimport unvollständig';

  @override
  String get youCanKeepUsingFjelia =>
      'Du kannst Fjelia weiter nutzen, lass es aber geöffnet: iOS pausiert den Import, wenn die App im Hintergrund ist, und setzt ihn beim nächsten Öffnen fort. Dein Plan wird nach Abschluss des Imports kalibriert.';

  @override
  String get addYourBirthYearIn =>
      'Trage dein Geburtsjahr unter Einstellungen → Profil ein, um deine Schätzung zu sehen.';

  @override
  String get fitnessAge => 'Fitnessalter';

  @override
  String get estLifespan => 'Gesch. Lebensdauer';

  @override
  String get delta => 'Differenz';

  @override
  String couldNotOpenKey(Object key) {
    return '$key konnte nicht geöffnet werden';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence ist auf diesem Gerät nicht verfügbar. Nutze Free AI oder wähle einen anderen Anbieter.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Personalisierte Zusammenfassung für Morgen/Mittag/Nachmittag/Abend';

  @override
  String get enterASubject => 'Gib einen Betreff ein.';

  @override
  String get message => 'Nachricht';

  @override
  String get enterAMessageOfAt =>
      'Gib eine Nachricht mit mindestens 10 Zeichen ein.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (Blutdruck)';

  @override
  String get renphoBodyScale => 'Renpho (Körperwaage)';

  @override
  String get hiloPodCuff => 'Hilo Pod / Manschette';

  @override
  String disconnectLabel(Object label) {
    return '$label trennen?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'Deine gespeicherten Messungen bleiben auf diesem Gerät.';

  @override
  String get notEnoughRecentHeartRate =>
      'Nicht genug aktuelle Herzfrequenzdaten, um die Zonen anzupassen.';

  @override
  String get aerobicBase => 'Aerobe Basis';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Laktatschwelle';

  @override
  String get birthYearHeightWaist => 'Geburtsjahr, Größe, Taille';

  @override
  String get enterAValidValue => 'Gib einen gültigen Wert ein';

  @override
  String get birthYear => 'Geburtsjahr';

  @override
  String get height => 'Größe';

  @override
  String get waist => 'Taille';

  @override
  String get yearsSinceQuit => 'Jahre seit dem Aufhören';

  @override
  String get cigarettesPerDay => 'Zigaretten pro Tag';

  @override
  String get standardDrinksPerMonth => 'Standardgetränke pro Monat';

  @override
  String get enterAValidNumber => 'Gib eine gültige Zahl ein';

  @override
  String get enterARaceName => 'Gib einen Wettkampfnamen ein';

  @override
  String get useHMmOrH =>
      'Verwende h:mm oder h:mm:ss, eine Zeit, die du wirklich laufen könntest';

  @override
  String get flexibleThePlanMayDrop =>
      'Flexibel: Der Plan kann diesen Wettkampf streichen, wenn er mit einem wichtigeren kollidiert.';

  @override
  String get selectARaceDate => 'Wähle ein Wettkampfdatum';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'Das ist das Zehnfache (oder ein Zehntel) der üblichen $likely km. Stattdessen $likely km verwenden?';
  }

  @override
  String get addGoal => 'Ziel hinzufügen';

  @override
  String get restoreFailed => 'Wiederherstellung fehlgeschlagen';

  @override
  String get replaceLocalData => 'Lokale Daten ersetzen?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Das Wiederherstellen dieser Sicherung ersetzt alle lokalen Gesundheits- und Trainingsdaten. Vorhandene Zugangsdaten bleiben erhalten.';

  @override
  String get openingBackupZip => 'Sicherungs-ZIP wird geöffnet';

  @override
  String get addAFutureRaceGoal =>
      'Füge zuerst ein künftiges Wettkampfziel hinzu.';

  @override
  String get deleteAllWorkouts2 => 'Alle Trainings löschen?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'Dies löscht geplante Trainings auf diesem Telefon und auf deiner verbundenen Uhrenplattform. Abgeschlossene Aktivitäten bleiben erhalten.';

  @override
  String get regenerateWorkouts2 => 'Trainings neu erstellen?';

  @override
  String get noRaceGoalsYetAdd =>
      'Noch keine Wettkampfziele. Füge eines hinzu oder synchronisiere von Garmin.';

  @override
  String get deleteRaceGoal => 'Wettkampfziel löschen?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Löschen fehlgeschlagen: $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'Alle geplanten Trainings gelöscht. Von deinen Plattformen entfernt: $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Aktueller Standort wird verwendet: $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Schlaf';

  @override
  String get typeBloodPressure => 'Blutdruck';

  @override
  String get addHiloBpReportPdf => 'Hilo-Blutdruckbericht hinzufügen (PDF)';

  @override
  String get hiloCuffBle => 'Hilo-Manschette (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / Pulsoximeter';

  @override
  String get typeWeightScale => 'Körperwaage';

  @override
  String get polarH10HrvMeasurement => 'Polar-H10-HRV-Messung';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'Die Aufnahme würde etwa $minutes Min. nach Trainingsende beginnen.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'Die Aufnahme begann $minutes Min. nach Trainingsende.';
  }

  @override
  String get unknown => 'Unbekannt';

  @override
  String get before => 'Vorher';

  @override
  String get during => 'Währenddessen';

  @override
  String get after => 'Nachher';

  @override
  String get enumWarmUp => 'Aufwärmen';

  @override
  String get enumWorking => 'Arbeitssatz';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Technik';

  @override
  String get enumExternalLoad => 'Externe Last';

  @override
  String get enumBandResistance => 'Band / Widerstand';

  @override
  String get enumTotalLoad => 'Gesamtlast';

  @override
  String get enumPerImplement => 'Pro Gerät';

  @override
  String get enumOneImplement => 'Ein Gerät';

  @override
  String get enumBothSides => 'Beide Seiten';

  @override
  String get enumAlternatingTotalReps => 'Abwechselnd, Wdh. gesamt';

  @override
  String get enumPartial => 'Teilweise';

  @override
  String get enumFailed => 'Fehlgeschlagen';

  @override
  String get enumStraightSets => 'Normale Sätze';

  @override
  String get enumSuperset => 'Supersatz';

  @override
  String get enumCircuit => 'Zirkel';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Vor dem Training';

  @override
  String get enumAfterTraining => 'Nach dem Training';

  @override
  String get enumResting => 'In Ruhe';

  @override
  String get enumSeated => 'Sitzend';

  @override
  String get enumLyingDown => 'Liegend';

  @override
  String get duringRoutineGelsAreNot =>
      'Währenddessen: Reguläre Gels sind für diese kurze/leichte Einheit nicht nötig. Trinke nach Durst.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'Währenddessen: Verteile Kohlenhydrate und Getränke auf kleine, regelmäßige Portionen. Rechne die Kohlenhydrate aus Getränken in dieselbe Summe wie Gels und Essen.';

  @override
  String get fluidIsAnEditableStarting =>
      'Die Flüssigkeit ist ein anpassbarer Startwert, keine Vorgabe. Orientiere dich an Durst, geübter Aufnahme und gemessenen Schweißverlusten; zwinge dich nicht zu zusätzlichem Wasser.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'Danach: Iss Kohlenhydrate und eine proteinhaltige Mahlzeit. Priorisiere Auffüllen und Rehydrierung, wenn bald die nächste Einheit ansteht.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Schwimmen: Stelle eine beschriftete Flasche an den Beckenrand und nutze Satzpausen für Schlucke oder Verpflegung. Die Bedingungen am Becken können vom Wetter draußen abweichen.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Laufen: Nimm gut erreichbare Gels/Flasks mit oder plane Verpflegung an Posten; übe dieselben Produkte und das Timing vor dem Wettkampf.';

  @override
  String get servingSizesAndToleranceMust =>
      'Portionsgrößen und Toleranz müssen positiv sein.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Gib endliche, nicht negative Messwerte ein.';

  @override
  String get targetsMustBeFiniteAnd =>
      'Ziele müssen endlich und nicht negativ sein.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Bedingungen müssen endlich oder unbekannt sein.';

  @override
  String get humidityMustBeBetween0 =>
      'Die Luftfeuchtigkeit muss zwischen 0 und 100 % liegen.';

  @override
  String get noIntakeCannotIncludeFood =>
      '„Keine Aufnahme“ darf kein Essen oder Getränke enthalten.';

  @override
  String get addAnItemOrConfirm =>
      'Füge einen Eintrag hinzu oder bestätige, dass du nichts zu dir genommen hast.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Jede Aufnahme braucht ein Produkt und einen gültigen Zeitpunkt.';

  @override
  String get quantityMustBePositive => 'Die Menge muss positiv sein.';

  @override
  String get thisActivityNoLongerExists =>
      'Diese Aktivität existiert nicht mehr.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'Die geübte Kohlenhydrattoleranz darf 120 g/Std. nicht überschreiten.';

  @override
  String get measuredSweatRateMustBe =>
      'Die gemessene Schweißrate muss positiv sein oder unbekannt bleiben.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Erhöhe die geübte Toleranz in den Ernährungseinstellungen, bevor du ein höheres Ziel wählst.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'Das Flüssigkeitsziel übersteigt deine gemessene Schweißrate. Prüfe die Messung oder das Ziel.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'Die verstrichene Trainingszeit muss positiv sein oder leer bleiben.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Aufnahmemengen müssen endlich und nicht negativ sein.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'Die gewählte Strategie ist nicht verfügbar. Wähle eine andere Strategie oder keinen Vergleich.';

  @override
  String get recordYourWorkoutNutrition => 'Erfasse deine Trainingsernährung';

  @override
  String get addTheFoodAndFluids =>
      'Trage in deinem Aktivitätsverlauf ein, was du tatsächlich gegessen und getrunken hast.';

  @override
  String get logIntake => 'Aufnahme erfassen';

  @override
  String nutritionReminderTitle(String name) {
    return 'Neue Aktivität: $name';
  }

  @override
  String get nutritionReminderBody =>
      'Trag ein, was du gegessen und getrunken hast.';

  @override
  String get nutritionReminderHrvHint =>
      'Deine HRV nach dem Training ist noch nicht gemessen.';

  @override
  String get in30Minutes => 'In 30 Minuten';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Lastvorschläge gelten nur für normale Sätze mit Wiederholungen.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Benötigt $strengthProgressionMinSessions erfasste Einheiten dieser Übung.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'Der letzte Verlauf ist zu alt für einen Vorschlag.';

  @override
  String get theLastSessionDidNot =>
      'Die letzte Einheit hatte nicht eine einzige bekannte Last.';

  @override
  String get theLoadChangedBetweenThe =>
      'Die Last hat sich zwischen den letzten Einheiten geändert.';

  @override
  String get notEverySetReachedThe =>
      'Nicht jeder Satz erreichte das obere Ende seines Wiederholungsziels.';

  @override
  String get recordEffortRirOrRpe =>
      'Erfasse die Anstrengung (RIR oder RPE) im letzten Satz, um Vorschläge zu erhalten.';

  @override
  String get recentSetsWereHarderThan =>
      'Die letzten Sätze waren härter als beabsichtigt.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'Dieses Training hat bereits seine eigene Last; sie bleibt wie festgelegt.';

  @override
  String get yourRecentSetsMetThe =>
      'Deine letzten Sätze erfüllten die Steigerungsregel. Lege den kleinsten Laststeigerungsschritt für diese Ausrüstung fest, um eine Last zu prüfen.';

  @override
  String get thisWorkoutNoLongerExists =>
      'Dieses Training existiert nicht mehr.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'Dieser Kraftplan kann nicht gelesen werden ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 =>
      'Dieser Kraftplan kann nicht gelesen werden.';

  @override
  String get addAtLeastOneExercise => 'Füge mindestens eine Übung hinzu.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'Dieses Training wurde anderswo geändert. Deine Änderungen bleiben erhalten; lade neu, um die neuere Version zu sehen.';

  @override
  String get thePlanThisWorkoutIs =>
      'Der Plan, mit dem dieses Training verglichen wird, kann nicht gelesen werden.';

  @override
  String get thisLogWasChangedElsewhere =>
      'Dieses Protokoll wurde anderswo geändert. Deine Einträge bleiben erhalten; lade neu, um die neuere Version zu sehen.';

  @override
  String get thisZipIsNotA =>
      'Dieses ZIP ist keine unterstützte Fjelia-Sicherung.';

  @override
  String get theBackupDatabaseIsDamaged =>
      'Die Sicherungsdatenbank ist beschädigt.';

  @override
  String get invalidBackupData => 'Ungültige Sicherungsdaten.';

  @override
  String get backupTablesDoNotMatch =>
      'Die Sicherungstabellen stimmen nicht überein.';

  @override
  String get invalidBackupColumns => 'Ungültige Sicherungsspalten.';

  @override
  String get migratingOriginalAppBackup =>
      'Sicherung der ursprünglichen App wird migriert';

  @override
  String get theOriginalBackupIsMissing =>
      'In der ursprünglichen Sicherung fehlen erforderliche Tabellen.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'Sicherungsformat oder Datenbankversion passt nicht.';

  @override
  String get restoringRecords => 'Datensätze werden wiederhergestellt';

  @override
  String get restoringSettings => 'Einstellungen werden wiederhergestellt';

  @override
  String get restoreComplete => 'Wiederherstellung abgeschlossen';

  @override
  String get effortMustBeANumber => 'Die Anstrengung muss eine Zahl sein.';

  @override
  String get theDurationEstimateMustBe =>
      'Die Dauerschätzung muss positiv sein.';

  @override
  String get restCannotBeNegative => 'Die Pause darf nicht negativ sein.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Gib die ausgeführten Wiederholungen ein; der Plan hat einen Bereich.';

  @override
  String get enterTheLoadThePlan => 'Gib die Last ein; der Plan nennt keine.';

  @override
  String get enterTheResistanceThePlan =>
      'Gib den Widerstand ein; der Plan nennt keinen.';

  @override
  String get poorSensorContact => 'Schlechter Sensorkontakt';

  @override
  String get moreThan25FromLocal => 'Mehr als 25 % vom lokalen Median entfernt';

  @override
  String get workoutNutrition => 'Trainingsernährung';

  @override
  String get postWorkoutFoodAndFluid =>
      'Erinnerung an Essens- und Flüssigkeitsprotokoll nach dem Training';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Erinnerung an HRV-Messung nach dem Training';

  @override
  String get rirRunsFrom0To => 'RIR reicht von 0 bis 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE reicht von 1 bis 10.';

  @override
  String get repetitionsCannotBeNegative =>
      'Wiederholungen dürfen nicht negativ sein.';

  @override
  String get timedWorkMustBeLonger =>
      'Zeitbasierte Arbeit muss länger als null Sekunden dauern.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Wähle Wiederholungen oder zeitbasierte Arbeit, nicht beides.';

  @override
  String get loadMustBeAFinite =>
      'Die Last muss eine endliche, nicht negative Zahl sein.';

  @override
  String get durationCannotBeNegative => 'Die Dauer darf nicht negativ sein.';

  @override
  String get hrTimeline => 'HF-Verlauf';

  @override
  String get dayTrainingLoad => 'Tagesbelastung';

  @override
  String get weekdayComparison => 'Wochentagsvergleich';

  @override
  String get weeklyTrainingLoad => 'Wöchentliche Trainingsbelastung';

  @override
  String get zonePolarization => 'Zonenpolarisierung';

  @override
  String get elevationOverview => 'Höhenübersicht';

  @override
  String get trainingMonitor => 'Trainingsmonitor';

  @override
  String get formAtlCtlTsb => 'ATL / CTL / TSB-Form';

  @override
  String get trainingPlanProgress => 'Fortschritt im Trainingsplan';

  @override
  String get rhrSleep => 'Ruhepuls im Schlaf';

  @override
  String get hrvSleep => 'HRV im Schlaf';

  @override
  String get spo2Sleep => 'SpO₂ im Schlaf';

  @override
  String get respRate => 'Atemfrequenz';

  @override
  String get stress => 'Stress';

  @override
  String get skinTemp => 'Hauttemperatur';

  @override
  String get steps => 'Schritte';

  @override
  String get tonightsSleep => 'Schlafbedarf';

  @override
  String get activityLog => 'Aktivitätsprotokoll';

  @override
  String get activityLog2 => 'Aktivitätsprotokoll';

  @override
  String get history2 => 'VERLAUF';

  @override
  String durationsecondshDurationseconds2mDistancemetersKmAvgheartrate(
    Object durationSeconds,
    Object durationSeconds2,
    Object distanceMeters,
    Object avgHeartRate,
    Object totalElevation,
  ) {
    return '${durationSeconds}h ${durationSeconds2}m · $distanceMeters km · $avgHeartRate bpm · ↑$totalElevation m';
  }

  @override
  String get heatAcclimation2 => 'HITZEAKKLIMATISIERUNG';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'HÖHENMETER';

  @override
  String get t12WeekHistory => '12-WOCHEN-VERLAUF';

  @override
  String get zonePolarization2 => 'ZONENPOLARISIERUNG';

  @override
  String get t5WeekHistory => '5-WOCHEN-VERLAUF';

  @override
  String get easy => 'LEICHT %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones von $recorded Aktivitäten mit HF-Zonendaten';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples aus aufgezeichneten HF-Messwerten rekonstruiert';
  }

  @override
  String get easyZ12ModerateZ3 => 'Leicht: Z1–2 · Mäßig: Z3 · Hart: Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Aktivitäten ohne HF-Zonendaten sind von den Prozentwerten ausgeschlossen.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'Ø $average $unit';
  }

  @override
  String get weekdayComparison2 => 'WOCHENTAGSVERGLEICH';

  @override
  String get trainingPlanProgress2 => 'FORTSCHRITT IM TRAININGSPLAN';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Woche $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => '30-MIN-ZEITFAHREN – LT2';

  @override
  String get run30MinutesAtThe =>
      'Laufe 30 Minuten mit der höchsten Anstrengung, die du durchhalten kannst – kontrolliert, kein Sprint. Steigere dich in die Belastung hinein; starte nicht zu schnell. Durchschnittstempo und HF der letzten 20 Minuten sind deine LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Zeichne es als normalen Lauf im Freien auf. Starte deine Uhr, notiere die Zeit und laufe 30 Min. mit Wettkampfintensität.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 Min. insgesamt · flache Strecke · nicht nach hartem Training';

  @override
  String get doNotStartTooFast =>
      'Starte nicht zu schnell. Ziele auf gleichmäßige Zwischenzeiten.';

  @override
  String get theAppAveragesHrAnd =>
      'Die App mittelt HF und Tempo über die letzten 20 Minuten des Zeitfahrens, nach dem Aufwärmen und den ersten 10 Minuten. Wähle unter Berechnen die aufgezeichnete Aktivität aus.';

  @override
  String get lt2Pace => 'LT2-TEMPO';

  @override
  String get activityRunningEnoughTimeFor =>
      'Aktivität (Laufen, genug Zeit für Aufwärmen + 30 Min., mit HF)';

  @override
  String get selectTheTtActivity => 'Wähle die TT-Aktivität';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Aufwärmen vor dem Zeitfahren';

  @override
  String roundMin(Object round) {
    return '$round Min.';
  }

  @override
  String get clearResults => 'Ergebnisse löschen';

  @override
  String get heartRate2 => 'HERZFREQUENZ';

  @override
  String get paceSecKmLowerIs => 'Tempo (Sek./km – niedriger ist schneller)';

  @override
  String get thresholdsFitnessTests => 'Schwellen & Fitnesstests';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'VO₂-Tempo';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'FTP manuell festlegen';

  @override
  String get calculateFromAnActivity => 'Aus einer Aktivität berechnen';

  @override
  String get setFtp => 'FTP festlegen';

  @override
  String get ftpWatts => 'FTP (Watt)';

  @override
  String get ftpCyclingThresholdPower => 'FTP – SCHWELLENLEISTUNG IM RADSPORT';

  @override
  String get ftpHistory => 'FTP-VERLAUF';

  @override
  String get updateFromActivity => 'AUS AKTIVITÄT AKTUALISIEREN';

  @override
  String get tapAnActivityFtpBest =>
      'Tippe auf eine Aktivität – FTP = beste 20-Min-Leistung × 0,95';

  @override
  String ridew(Object ride) {
    return '${ride}W';
  }

  @override
  String ftpRoundw(Object round) {
    return '→ FTP ${round}W';
  }

  @override
  String get noRidesWith20Minutes =>
      'Keine Fahrten mit 20 Minuten durchgehender Leistungsdaten.';

  @override
  String get enterFtpManually => 'FTP manuell eingeben';

  @override
  String get selectTheTestActivity => 'Wähle die Testaktivität';

  @override
  String get formAtlCtlTsb2 => 'FORM · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen =>
      'Trainingsform im Vollbild schließen';

  @override
  String get expandTrainingForm => 'Trainingsform erweitern';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Berechnet ab dem ersten verfügbaren Belastungsdatensatz. Tage ohne erfasste Belastung zählen als null; früheres Training ist unbekannt.';

  @override
  String get trainingMonitor2 => 'TRAININGSMONITOR';

  @override
  String get cyclingPowerZones => 'LEISTUNGSZONEN IM RADSPORT';

  @override
  String get weeklyTrainingLoad2 => 'WÖCHENTLICHE TRAININGSBELASTUNG';

  @override
  String get prevWeek => 'VORWOCHE';

  @override
  String get bySport => 'NACH SPORTART';

  @override
  String get noActivitiesThisWeek => 'Keine Aktivitäten diese Woche';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Garmin-Training · $scheduledDate';
  }

  @override
  String get yourNote => 'Deine Notiz';

  @override
  String get askAiCoach => 'FjeliaAI fragen';

  @override
  String get aiSettings => 'KI-Einstellungen';

  @override
  String get askYourCoach => 'FjeliaAI fragen …';

  @override
  String get sendMessage => 'Nachricht senden';

  @override
  String get sendFeedbackOrReportA => 'Feedback senden oder Fehler melden';

  @override
  String get addMeasurement2 => 'Messung hinzufügen';

  @override
  String get syncLabel2 => 'Synchronisieren';

  @override
  String get syncToday => 'Heute synchronisieren';

  @override
  String get fullSync1Year => 'Vollständige Synchronisierung · 1 Jahr';

  @override
  String get fullSyncComplete =>
      'Vollständige Synchronisierung · Abgeschlossen';

  @override
  String get syncingYourData => 'Daten werden synchronisiert …';

  @override
  String lLeftkgRRightkgKg2(Object leftKg, Object rightKg) {
    return 'L $leftKg  R $rightKg kg';
  }

  @override
  String weightKgFatBodyfatMuscle(
    Object weight,
    Object bodyFat,
    Object muscleMass,
  ) {
    return '$weight kg · Fett $bodyFat % · Muskeln $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Wetter nicht verfügbar · Tippen zum Wiederholen';

  @override
  String get weatherSetYourLocation => 'Wetter · Standort festlegen';

  @override
  String get t7DayForecast => '7-TAGE-VORHERSAGE';

  @override
  String get minMax => 'Min/Max';

  @override
  String get rainMm2 => 'Regen mm';

  @override
  String get uvMax => 'UV max.';

  @override
  String get kmH => 'km/h';

  @override
  String alt(Object alt) {
    return '→ $alt';
  }

  @override
  String raceGoalsLength(Object length) {
    return 'Wettkampfziele · $length';
  }

  @override
  String gWk(Object g) {
    return '$g Wo.';
  }

  @override
  String weeks(Object weeks) {
    return '$weeks';
  }

  @override
  String get weeks2 => 'Wochen';

  @override
  String get upcoming => 'BEVORSTEHEND';

  @override
  String lengthMoreDays(Object length) {
    return '+ $length weitere Tage';
  }

  @override
  String yearMonth(Object year, Object month) {
    return '$year / $month';
  }

  @override
  String day(Object day) {
    return '$day';
  }

  @override
  String get plannedCompletedSkipped =>
      '○ Geplant   ● Abgeschlossen   ✕ Übersprungen';

  @override
  String get heartRate3 => 'Herzfrequenz';

  @override
  String get watts => 'Watt';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'Die Schritte ergeben $total; der Plan zählt $plannedDurationMin Min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Typische Aufteilung für diese Art von Einheit; keine Schritte, aus denen sie berechnet werden könnte.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label erhält jede Übung mit Sätzen, Wiederholungen und Lasten. Wiederholungsbereiche, Anstrengung und Tempo bleiben in Fjelia.';
  }

  @override
  String get markAsRest => 'Als Ruhe markieren';

  @override
  String get changeSport => 'Sport ändern';

  @override
  String get replacementSport => 'Ersatzsportart';

  @override
  String get replacementLoadNote =>
      'Dauer, geplante Herzfrequenzzonen und Belastungsziel bleiben erhalten. Tempo- und Leistungsvorgaben werden an die neue Sportart angepasst.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'Die ursprüngliche Einheit wird aus diesen Trainingskalendern entfernt: $platforms.';
  }

  @override
  String get applySportChange => 'Ersatztraining einplanen';

  @override
  String get restoreWorkout => 'Training wiederherstellen';

  @override
  String get skipThisWorkout => 'Dieses Training überspringen?';

  @override
  String get previousWeek => 'Vorherige Woche';

  @override
  String get backToThisWeek => 'Zurück zu dieser Woche';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String get nextWeek => 'Nächste Woche';

  @override
  String get today2 => 'HEUTE';

  @override
  String get route => 'STRECKE';

  @override
  String get feedback => 'Feedback';

  @override
  String get plannedWorkout => 'Geplantes Training';

  @override
  String get delete => 'Löschen';

  @override
  String get chatAi => 'KI-Chat';

  @override
  String get trainingLoad => 'Trainingsbelastung';

  @override
  String get dayTrainingLoad2 => 'TAGESBELASTUNG';

  @override
  String get trimp => ' TRIMP';

  @override
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter) {
    return '$scoreBefore → $scoreAfter';
  }

  @override
  String get temperatureOverTime => 'TEMPERATURVERLAUF';

  @override
  String roundh(Object round) {
    return '${round}h';
  }

  @override
  String get timeInHrZones => 'Zeit in HF-Zonen';

  @override
  String get route2 => 'Strecke';

  @override
  String get start => 'Start';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return '$toUpperCase$substring-Briefing';
  }

  @override
  String get chatWithAiAboutThis => 'Mit der KI über dieses Briefing chatten';

  @override
  String get whyThisRecommendation => 'Warum diese Empfehlung?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Vorheriger Tag';

  @override
  String get nextDay => 'Nächster Tag';

  @override
  String get updating => 'Aktualisiere';

  @override
  String get resting => 'IN RUHE';

  @override
  String get noTimedReadings => 'Keine zeitlich erfassten Messwerte';

  @override
  String get avg => 'Ø';

  @override
  String get peak => 'SPITZE';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return 'Ø $avgHeartRate bpm';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Zeitgewichteter Durchschnitt über die erfassten Zeiträume. Lücken ohne Messwerte sind ausgeschlossen.';

  @override
  String get previousHeartRatePeriod => 'Vorheriger Herzfrequenzzeitraum';

  @override
  String get nextHeartRatePeriod => 'Nächster Herzfrequenzzeitraum';

  @override
  String get avgHr => 'Ø HF';

  @override
  String get restingHr => 'Ruhepuls';

  @override
  String get both => 'Beide';

  @override
  String averagelabelFixedMs(Object averageLabel, Object fixed) {
    return '$averageLabel $fixed ms';
  }

  @override
  String get measureWithPolarH10 => 'Mit Polar H10 messen';

  @override
  String get ms => 'ms';

  @override
  String get noWorkoutInThisPeriod =>
      'Kein Training in diesem Zeitraum hat ein vergleichbares Vorher-Nachher-Paar.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Jedes Training zählt einmal; dies beschreibt deine Paare, bewertet sie aber nicht.';
  }

  @override
  String get workoutFinished => 'Training beendet?';

  @override
  String get yourWorkoutIsNotIn =>
      'Dein Training ist noch nicht in Fjelia. Falls es beendet ist, gib an, wann; die Erinnerung kann dann dem tatsächlichen Ende folgen. Sonst erscheint es, sobald deine Uhr synchronisiert.';

  @override
  String get workoutFinished2 => 'Training beendet';

  @override
  String get theWorkoutMustStartAfter =>
      'Das Training muss nach der Messung beginnen und nach seinem Beginn enden, nicht in der Zukunft.';

  @override
  String daysDAvg(Object days) {
    return '$days T Ø';
  }

  @override
  String averageUnit(Object average, Object unit) {
    return '$average $unit';
  }

  @override
  String baselineUnit(Object baseline, Object unit) {
    return '$baseline $unit';
  }

  @override
  String get previousPeriod => 'Vorheriger Zeitraum';

  @override
  String get nextPeriod => 'Nächster Zeitraum';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'Die nächtliche HRV spiegelt die Erholung wider. Vergleiche deine Werte im Zeitverlauf mit deiner eigenen Basislinie.';

  @override
  String get moveThisWorkout => 'DIESES TRAINING VERSCHIEBEN';

  @override
  String get pickDate => 'Datum wählen';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Verschoben von $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'HRV rund um dieses Training';

  @override
  String get measureAfterTraining => 'Nach dem Training messen';

  @override
  String get measureAgain => 'Erneut messen';

  @override
  String get explainWithAi => 'Mit KI erklären';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Vorher endete $preGap vor dem Start.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length weitere Messung(en) nach diesem Training werden als zusätzliche Beobachtungen behalten.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'Keine HRV-Messung rund um dieses Training erfasst.';

  @override
  String get measureHrv => 'HRV messen';

  @override
  String deltamsMs(Object deltaMs) {
    return '$deltaMs ms';
  }

  @override
  String deltapercent(Object deltaPercent) {
    return '$deltaPercent %';
  }

  @override
  String get aDescriptionOfThisPair =>
      'Eine Beschreibung dieses Paars, keine Bewertung des Trainings.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Noch nicht genug vergleichbare Trainings, $eligible von $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Noch nicht genug vergleichbare Trainings ($eligible von $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Deine $eligible ähnlichen Trainings · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Mittlere Hälfte $q1Ms bis $q3Ms ms · Median $medianMs ms · dieses Training $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'leicht';

  @override
  String get allOut => 'Volle Pulle';

  @override
  String workoutProfileDescription(Object description) {
    return 'Trainingsprofil: $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'Keine Aktivitäten in diesem Zeitraum';

  @override
  String get enableHeatAcclimationInTraining =>
      'Aktiviere die Hitzeakklimatisierung in den Trainingseinstellungen.';

  @override
  String get noElevationThisWeek => 'Keine Höhenmeter diese Woche';

  @override
  String get noActivitiesSynced => 'Keine Aktivitäten synchronisiert';

  @override
  String get noHrZoneData => 'Keine HF-Zonendaten';

  @override
  String get easyJogGetHrElevated =>
      'Lockerer Dauerlauf – Puls anheben, Beine lockern';

  @override
  String get fastestSustainablePaceLikeA =>
      'Schnellstes haltbares Tempo – wie ein 30-Min-Wettkampf';

  @override
  String get walkCardiacRecovery => 'Gehen – Herzerholung';

  @override
  String get selectTheTtActivityFirst => 'Wähle zuerst die TT-Aktivität.';

  @override
  String get calculating => 'Berechne …';

  @override
  String get calculateLt2 => 'LT2 berechnen';

  @override
  String get enterFtpBetween30And => 'Gib eine FTP zwischen 30 und 1000 W ein.';

  @override
  String get aerobicThreshold => 'Aerobe Schwelle';

  @override
  String get functionalThresholdPower => 'Funktionelle Schwellenleistung';

  @override
  String get estimated => 'Geschätzt';

  @override
  String get afterWarmingUpRunFive =>
      'Laufe nach dem Aufwärmen fünf Minuten mit deiner höchsten haltbaren Intensität. Zeichne den Lauf mit Geschwindigkeits- oder Distanzdaten auf.';

  @override
  String get recordAtLeast40Minutes =>
      'Zeichne mindestens 40 Minuten gleichmäßiges Laufen mit konstanter Anstrengung auf. Der Test vergleicht die Herzfrequenz in jeder Hälfte, um die aerobe Drift zu schätzen.';

  @override
  String get theFastestFiveMinuteWindow =>
      'Das schnellste Fünf-Minuten-Fenster liefert dein VO2max-Tempo.';

  @override
  String get noResultYet => 'Noch kein Ergebnis';

  @override
  String get calculateVo2maxPace => 'VO2max-Tempo berechnen';

  @override
  String get calculateLt1 => 'LT1 berechnen';

  @override
  String get loading2 => 'Lädt';

  @override
  String get unavailable => 'Nicht verfügbar';

  @override
  String get noTrainingHistory => 'Kein Trainingsverlauf';

  @override
  String get fitnessCtl => 'Fitness (CTL)';

  @override
  String get fatigueAtl => 'Ermüdung (ATL)';

  @override
  String get formTsb => 'Form (TSB)';

  @override
  String get noHistory => 'Kein Verlauf';

  @override
  String get fresh => 'Frisch';

  @override
  String get optimal => 'Optimal';

  @override
  String get neutral => 'Neutral';

  @override
  String get tired => 'Müde';

  @override
  String get veryFatigued => 'Sehr müde';

  @override
  String get garminRunningVo2max => 'Garmin-Lauf-VO2max';

  @override
  String get garminCyclingVo2max => 'Garmin-Rad-VO2max';

  @override
  String get aerobicThreshold2 => 'Aerobe Schwelle';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Drift $drift % · $at';
  }

  @override
  String get activityHours => 'Aktivitätsstunden';

  @override
  String get activityKm => 'Aktivitäts-km';

  @override
  String get tap5MinuteMaxTest => 'Tippen · 5-Min-Maximaltest';

  @override
  String get setFtpToCalculatePower =>
      'Lege die FTP fest, um Leistungszonen zu berechnen';

  @override
  String get cyclingPowerZones2 => 'Leistungszonen im Radsport';

  @override
  String get setFtpToCalculatePower2 =>
      'Lege die FTP fest, um Leistungszonen zu berechnen.';

  @override
  String get endurance => 'Ausdauer';

  @override
  String get threshold => 'Schwelle';

  @override
  String get anaerobic => 'Anaerob';

  @override
  String get whatExplainsThisRise => 'Was erklärt diesen Anstieg?';

  @override
  String get whatExplainsThisDrop => 'Was erklärt diesen Rückgang';

  @override
  String get whatExplainsThisRise2 => 'Was erklärt diesen Anstieg';

  @override
  String get editsAreKeptInFjelia =>
      'Änderungen bleiben in Fjelia als lokale Kopie für dieses Datum. Das Training bei Garmin wird nicht geändert.';

  @override
  String get howDoIExecuteThis => 'Wie führe ich dieses Training aus?';

  @override
  String shareHealthContextWithName(Object name) {
    return 'Gesundheitskontext mit $name teilen?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Deine Nachricht und eine Gesundheits-/Trainingszusammenfassung werden an diesen Cloud-KI-Anbieter gesendet. Namen und GPS sind aus der erzeugten Zusammenfassung ausgeschlossen.';

  @override
  String get couldNotGetAReply =>
      'Keine Antwort erhalten. Prüfe deine KI-Einstellungen und versuche es erneut.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Frag nach deiner Erholung, deinem Training oder dem heutigen Plan.';

  @override
  String get noSyncYet => 'Noch nicht synchronisiert';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Letzte Synchronisierung: $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Saison: mit Kompromissen';

  @override
  String get seasonNeedsYourDecision => 'Saison: braucht deine Entscheidung';

  @override
  String get seasonCannotBeCombined => 'Saison: nicht kombinierbar';

  @override
  String get seasonProvisional => 'Saison: vorläufig';

  @override
  String get season => 'Saison';

  @override
  String get allGoalsFit => 'Alle Ziele passen.';

  @override
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal) {
    return 'Ziel $targetFinishSeconds$goal';
  }

  @override
  String estEstimateestimate2(Object estimate, Object estimate2) {
    return 'Gesch. $estimate$estimate2';
  }

  @override
  String doneDoneby(Object doneBy) {
    return 'Erledigt · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Garmin-Training · $workout';
  }

  @override
  String get moveAnyway => 'Trotzdem verschieben?';

  @override
  String get wattsNeedYourFtpSet =>
      'Watt benötigen deine FTP: Lege sie unter Belastung, Schwellen fest.';

  @override
  String get mainTargetInWattsFrom =>
      'Hauptziel in Watt aus deiner FTP, die Herzfrequenz dient als Orientierung.';

  @override
  String get mainTargetHeartRateWatts =>
      'Hauptziel Herzfrequenz; Watt sind auf der Uhr nicht festgelegt.';

  @override
  String get taperPhase => 'Tapering-Phase';

  @override
  String get recoverySession => 'Erholungseinheit';

  @override
  String get closeToYourEvent => 'Kurz vor deinem Wettkampf';

  @override
  String get noWorkoutStructureAvailable =>
      'Keine Trainingsstruktur verfügbar.';

  @override
  String get aerobic => 'Aerob';

  @override
  String get pushAgainToUpdateYour =>
      'Sende erneut, um deinen Uhrenkalender zu aktualisieren.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Training an $label gesendet';
  }

  @override
  String get updating2 => 'Aktualisiere …';

  @override
  String pushToLabel(Object label) {
    return 'An $label senden';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Übungsliste für $label teilen';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Training für $label teilen';
  }

  @override
  String get whyNothingIsAddedTo =>
      'Warum? Es wird nichts hinzugefügt, um es aufzufüllen.';

  @override
  String get workout => 'Training';

  @override
  String get recordedActivityLinkedToThis =>
      'Aufgezeichnete Aktivität mit diesem Training verknüpft';

  @override
  String get matchedToTheRecordedWorkout =>
      'Dem Start des aufgezeichneten Trainings zugeordnet';

  @override
  String get matchedByWorkoutNameSport =>
      'Nach Trainingsname, Sportart und Datum zugeordnet';

  @override
  String get matchedBySportDateAnd =>
      'Nach Sportart, Datum und Dauer zugeordnet';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plan $plannedMinutes Min.';
  }

  @override
  String get maxHr => 'Max. HF';

  @override
  String get trainingLoad2 => 'Trainingsbelastung';

  @override
  String get active => 'Aktiv';

  @override
  String get avgPace => 'Ø Tempo';

  @override
  String get avgSpeed => 'Ø Geschwindigkeit';

  @override
  String get avgPower => 'Ø Leistung';

  @override
  String get elevation2 => 'Höhenmeter';

  @override
  String get altitude => 'Höhe';

  @override
  String get explainMyHrvBeforeAnd =>
      'Erkläre meine HRV vor und nach diesem Training. Was ist vergleichbar, was nicht und was ist noch unbekannt?';

  @override
  String get deleteActivity => 'Aktivität löschen?';

  @override
  String get removeThisActivityFromThe =>
      'Diese Aktivität löschen? Sie bleibt gelöscht, auch wenn deine Geräte wieder synchronisieren. Du kannst sie in den Einstellungen unter „Zuletzt gelöscht“ wiederherstellen.';

  @override
  String get howDidThisSessionGo =>
      'Wie lief diese Einheit, und was bedeutet sie für meine nächsten Tage?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Aktuell $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings =>
      'In den Trainingseinstellungen einrichten';

  @override
  String get couldNotLoadHeatData =>
      'Hitzedaten konnten nicht geladen werden – tippe für Details';

  @override
  String get loadingHeatHistory => 'Hitzeverlauf wird geladen …';

  @override
  String get noHeatDataYet => 'Noch keine Hitzedaten';

  @override
  String optimalLowHigh(Object low, Object high) {
    return 'Optimal $low–$high';
  }

  @override
  String optimalLowHighTrimp(Object low, Object high) {
    return 'Optimal: $low–$high TRIMP';
  }

  @override
  String get targetUnavailableSyncTrainingHistory =>
      'Ziel nicht verfügbar – Trainingsverlauf synchronisieren';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'Das Training zählte für die Hitzeakkumulation.';

  @override
  String get workoutDidNotAddHeat =>
      'Das Training trug nicht zur Hitzeakkumulation bei.';

  @override
  String get performanceTime => 'Leistung / Zeit';

  @override
  String get performanceDistance => 'Leistung / Distanz';

  @override
  String get noRecordedRoute => 'Keine aufgezeichnete Strecke';

  @override
  String get zoomIn => 'Vergrößern';

  @override
  String get zoomOut => 'Verkleinern';

  @override
  String get fitRoute => 'Strecke einpassen';

  @override
  String get fullscreenMap => 'Karte im Vollbild';

  @override
  String get openstreetmapContributors2 => 'OpenStreetMap-Mitwirkende';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence ist nicht verfügbar. Es wird eine Zusammenfassung ohne KI angezeigt.';

  @override
  String get generateAiBriefing => 'KI-Briefing erstellen?';

  @override
  String get retryAiBriefing => 'KI-Briefing erneut versuchen';

  @override
  String get generateBriefing => 'Briefing erstellen';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Besprich dieses Briefing mit mir und schlage die nächste beste Aktion vor.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return 'Warum diese Empfehlung? Welche meiner Zahlen und welche Datenlücken haben dazu geführt, und was würde sie ändern?\n\n$text';
  }

  @override
  String get avg2 => 'Ø';

  @override
  String get peak2 => 'Spitze';

  @override
  String get notEnoughContinuousReadingsFor =>
      'Nicht genug durchgehende Messwerte für einen Durchschnitt.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Erfasste Abdeckung: $inHours Std. $inMinutes Min. · Zeitgewichteter Durchschnitt';
  }

  @override
  String get lying => 'Liegend';

  @override
  String get noHrvReadingsInThis => 'Keine HRV-Messwerte in diesem Zeitraum';

  @override
  String get overnightHrvComesFromYour =>
      'Die nächtliche HRV stammt von deiner Uhr, Einzelmessungen vom Polar H10 (RMSSD). Die Methoden unterscheiden sich: Vergleiche Trends, nicht einzelne Werte.';

  @override
  String get noReadings => 'Keine Messwerte';

  @override
  String get whenDidTheWorkoutStart => 'Wann hat das Training begonnen?';

  @override
  String get whenDidItEnd => 'Wann hat es geendet?';

  @override
  String get last3Months => 'Letzte 3 Monate';

  @override
  String get lastYear => 'Letztes Jahr';

  @override
  String lastDaysDays(Object days) {
    return 'Letzte $days Tage';
  }

  @override
  String get monthView => 'Monatsansicht';

  @override
  String get syncing => 'Synchronisiere';

  @override
  String get trendUnavailable => 'Trend nicht verfügbar';

  @override
  String get stable => 'Stabil';

  @override
  String get increasing => 'Steigend';

  @override
  String get decreasing => 'Fallend';

  @override
  String get unclear => 'Unklar';

  @override
  String get notComparable => 'Nicht vergleichbar';

  @override
  String get waitingForAfter => 'Warte auf Nachher';

  @override
  String get afterOnly => 'Nur nachher';

  @override
  String get waitingForTheActualWorkout =>
      'Warte auf das tatsächliche Trainingsende.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Erinnerung gegen $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'Die Erinnerung ist fällig. Miss, wenn du bereit bist.';

  @override
  String get thisReminderIsNoLonger =>
      'Diese Erinnerung ist nicht mehr aktuell. Öffne das Training, um deine Messungen zu sehen.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Vorher $fixed Millisekunden. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'Nachher $fixed Millisekunden';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Änderung $deltaMs Millisekunden, $deltaPercent Prozent.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'Keine Messung vor dem Training erfasst.';

  @override
  String get notMeasuredYet => 'Noch nicht gemessen';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Aus dem Vergleich ausgeschlossen: $excludedTotal Trainings ($c).';
  }

  @override
  String get notFromThisWorkout => 'Nicht von diesem Training';

  @override
  String get useAsBefore => 'Als Vorher verwenden';

  @override
  String get useAsAfter => 'Als Nachher verwenden';

  @override
  String get beforeNotMeasured => 'Vorher · nicht gemessen';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Vorher · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Training · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'Nachher · noch nicht gemessen';

  @override
  String afterTolocal(Object toLocal) {
    return 'Nachher · $toLocal';
  }

  @override
  String yourSimilarWorkoutsEligibleTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
    Object medianMs,
    Object q1Ms,
    Object q3Ms,
  ) {
    return 'Deine ähnlichen Trainings ($eligible, $toLocal–$toLocal2): Median $medianMs ms, mittlere Hälfte $q1Ms bis $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => 'Wie anstrengend fühlte es sich an? (RPE)';

  @override
  String get loadMetric => 'Belastung';

  @override
  String get clearAction => 'Löschen';

  @override
  String get routeFinish => 'Ziel';

  @override
  String get month2 => 'MONAT';

  @override
  String get week2 => 'WOCHE';

  @override
  String get quarter => 'QUARTAL';

  @override
  String get year => 'JAHR';

  @override
  String get easy3 => 'LEICHT';

  @override
  String get mod => 'MÄSSIG';

  @override
  String get hard => 'HART';

  @override
  String get protocol => 'PROTOKOLL';

  @override
  String get calculate => 'BERECHNEN';

  @override
  String get warmUp => 'AUFWÄRMEN';

  @override
  String get coolDown => 'AUSLAUFEN';

  @override
  String get ftpCycling => 'FTP Radfahren';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'DIESE WOCHE · BISHER';

  @override
  String get duration2 => 'DAUER';

  @override
  String get distance2 => 'DISTANZ';

  @override
  String get sport2 => 'SPORTART';

  @override
  String get repeatSets => 'WIEDERHOLUNGSSÄTZE';

  @override
  String get aboutThisWorkout => 'ÜBER DIESES TRAINING';

  @override
  String get workoutStructure => 'TRAININGSSTRUKTUR';

  @override
  String get health2 => 'STATUS';

  @override
  String get high2 => 'HOCH';

  @override
  String get elevated => 'ERHÖHT';

  @override
  String get normal => 'NORMAL';

  @override
  String get tomorrow => 'MORGEN';

  @override
  String get skipped2 => 'ÜBERSPRUNGEN';

  @override
  String get weeklyPlan => 'WOCHENPLAN';

  @override
  String get activityLog3 => 'AKTIVITÄTSPROTOKOLL';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'ÜBERSPRUNGEN · $toUpperCase';
  }

  @override
  String get primaryZone => 'HAUPTZONE';

  @override
  String get coachingCues => 'COACHING-HINWEISE';

  @override
  String get targets => 'ZIELE';

  @override
  String get adaptation => 'ANPASSUNG';

  @override
  String get done2 => 'ERLEDIGT';

  @override
  String get notRecorded2 => 'NICHT ERFASST';

  @override
  String get planned => 'GEPLANT';

  @override
  String get extra => 'EXTRA';

  @override
  String get optimal2 => 'OPTIMAL';

  @override
  String get qualified => 'GEWERTET';

  @override
  String get temp => 'TEMP.';

  @override
  String get humidity2 => 'LUFTFEUCHTIGKEIT';

  @override
  String get pressure => 'LUFTDRUCK';

  @override
  String get wetBulb => 'FEUCHTKUGEL';

  @override
  String get paceMinKm => 'Tempo (min/km)';

  @override
  String get speedKmH => 'Geschwindigkeit (km/h)';

  @override
  String get elevationM => 'Höhe (m)';

  @override
  String get powerW => 'LEISTUNG (W)';

  @override
  String get performanceTime2 => 'LEISTUNG / ZEIT';

  @override
  String get performanceDistance2 => 'LEISTUNG / DISTANZ';

  @override
  String get load2 => 'BELASTUNG';

  @override
  String get day2 => 'TAG';

  @override
  String get allTime => 'GESAMT';

  @override
  String get hrvAroundThisWorkout2 => 'HRV rund um dieses Training. ';

  @override
  String get lowReserve => 'GERINGE RESERVE';

  @override
  String get goodReserve => 'GUTE RESERVE';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Letzte Messung um $toLocal';
  }

  @override
  String get weeklyAvg => 'WOCHEN-Ø';

  @override
  String get monthlyAvg => 'MONATS-Ø';

  @override
  String get systolic2 => 'SYSTOLISCH';

  @override
  String get diastolic2 => 'DIASTOLISCH';

  @override
  String get hourlyVariation => 'STÜNDLICHE SCHWANKUNG';

  @override
  String get dailyVariation => 'TÄGLICHE SCHWANKUNG';

  @override
  String get sys2 => 'SYS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'BLUETOOTH-GERÄTE';

  @override
  String get accountsServices => 'KONTEN & DIENSTE';

  @override
  String get flowLoginOptional => 'FLOW-LOGIN (OPTIONAL)';

  @override
  String get polarFlowLogin => 'POLAR-FLOW-LOGIN';

  @override
  String get raceGoal => 'WETTKAMPFZIEL';

  @override
  String get experienceLevel => 'ERFAHRUNGSNIVEAU';

  @override
  String get weeklySchedule2 => 'WOCHENPLAN';

  @override
  String get sessionsPerDay2 => 'EINHEITEN PRO TAG';

  @override
  String get aboutYou => 'ÜBER DICH';

  @override
  String get yourActivities2 => 'DEINE AKTIVITÄTEN';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Letzte Messung um $timestamp';
  }

  @override
  String get poorSleep => 'SCHLECHTER SCHLAF';

  @override
  String get fairSleep => 'MÄSSIGER SCHLAF';

  @override
  String get goodSleep => 'GUTER SCHLAF';

  @override
  String get hoursOfSleep => 'SCHLAFSTUNDEN';

  @override
  String get sleepNeeded => 'BENÖTIGTER SCHLAF';

  @override
  String get deepSleep => 'TIEFSCHLAF';

  @override
  String get sleepRem => 'REM-SCHLAF';

  @override
  String get sleepEfficiency => 'EFFIZIENZ';

  @override
  String get sleepFellAsleep => 'EINGESCHLAFEN';

  @override
  String get sleepWokeUp => 'AUFGEWACHT';

  @override
  String get exercises2 => 'ÜBUNGEN';

  @override
  String get strengthSummary => 'KRAFT-ZUSAMMENFASSUNG';

  @override
  String get strengthDraft => 'KRAFT · ENTWURF';

  @override
  String get strengthFinishedWithGaps => 'KRAFT · MIT LÜCKEN BEENDET';

  @override
  String get strength2 => 'KRAFT';

  @override
  String get wind => 'WIND';

  @override
  String get sun2 => 'SONNE';

  @override
  String get cloud => 'WOLKEN';

  @override
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt) {
    return 'Daten: $source · Aktualisiert $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'JETZT';

  @override
  String get awake => 'WACH';

  @override
  String get light => 'LEICHT';

  @override
  String get deep2 => 'TIEF';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'HTTP-Clients';

  @override
  String get gpsLocation => 'GPS-Standort';

  @override
  String get hdlCholesterol => 'HDL-Cholesterin';

  @override
  String get ldlCholesterol => 'LDL-Cholesterin';

  @override
  String get raceName => 'WETTKAMPFNAME';

  @override
  String get mtb => 'MTB';

  @override
  String get distanceKm => 'Distanz (km)';

  @override
  String get priority => 'PRIORITÄT';

  @override
  String get elevationGainM => 'Höhenmeter (m)';

  @override
  String get targetTime => 'ZIELZEIT';

  @override
  String get raceDate => 'WETTKAMPFDATUM';

  @override
  String get participation => 'TEILNAHME';

  @override
  String get whatIWantFromIt => 'WAS ICH DAVON WILL';

  @override
  String periodTimeline(Object period) {
    return '$period · VERLAUF';
  }

  @override
  String get tabPlan => 'PLAN';

  @override
  String get tabLoad => 'LOAD';

  @override
  String get tabCoach => 'COACH';

  @override
  String get hrDriftTestLt1 => 'HF-DRIFT-TEST – LT1';

  @override
  String get asSentByGarmin => 'WIE VON GARMIN GESENDET';

  @override
  String get noData2 => 'KEINE DATEN';

  @override
  String get noTarget => 'KEIN ZIEL';

  @override
  String get noHeatLoad => 'KEINE HITZEBELASTUNG';

  @override
  String get hrBpm => 'HF (bpm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'KI-Briefing nicht verfügbar. Es wird eine Zusammenfassung ohne KI angezeigt.';

  @override
  String get uvIndex2 => 'UV-INDEX';

  @override
  String get aiBriefing => 'KI-Briefing';

  @override
  String get uiFrameworkByGoogle => 'UI-Framework von Google';

  @override
  String get unableToLoadData => 'Daten konnten nicht geladen werden';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Erholung $recovery / 100. Schlaf $sleep / 100. Die heutige Trainingsbelastung beträgt $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Morgen-Briefing';

  @override
  String get lunchBriefing => 'Mittags-Briefing';

  @override
  String get afternoonBriefing => 'Nachmittags-Briefing';

  @override
  String get eveningBriefing => 'Abend-Briefing';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence konnte keine brauchbare Antwort liefern: Sie hat sich oder deine Daten wiederholt. Formuliere die Frage um oder wähle in den Einstellungen einen anderen KI-Anbieter.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence konnte nicht antworten. Bitte versuche es erneut.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence ist auf diesem Gerät nicht verfügbar.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence hat die Sprache der Anfrage abgelehnt. Versuche eine kurze Frage auf Englisch. Prüfe außerdem die Spracheinstellungen von iPhone und Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence konnte diese Anfrage nicht verarbeiten. Versuche eine kürzere Frage.';

  @override
  String get messageTooLongForApple =>
      'Diese Nachricht ist für Apple Intelligence zu lang. Kürze sie und sende sie erneut.';

  @override
  String get vo2maxRunning => 'VO₂max Laufen';

  @override
  String get vo2maxCycling => 'VO₂max Radfahren';

  @override
  String get vo2maxPaceLabel => 'VO₂max-Tempo';

  @override
  String get lt1Threshold => 'LT1-Schwelle';

  @override
  String get lt2Threshold => 'LT2-Schwelle';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value Std. Vorwoche';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km Vorwoche';
  }

  @override
  String get thirtyMinuteTimeTrial => '30-Minuten-Zeitfahren';

  @override
  String thirtyMinTtDate(Object date) {
    return '30-Min-TT · $date';
  }

  @override
  String get yesterday2 => 'GESTERN';

  @override
  String get briefHeadGreen => 'Du bist gut erholt.';

  @override
  String get briefHeadYellow => 'Du bist etwas belastet.';

  @override
  String get briefHeadRed => 'Du bist deutlich belastet.';

  @override
  String briefMain(Object reasons) {
    return 'Hauptgründe: $reasons.';
  }

  @override
  String get briefAllClear => 'Keiner deiner Werte zeigt ein Warnsignal.';

  @override
  String get briefAdviceGreen => 'Trainiere wie geplant.';

  @override
  String get briefAdviceYellow =>
      'Behalte deinen Plan, aber keine zusätzliche Intensität.';

  @override
  String get briefAdviceRed => 'Erholung zuerst: leichter Tag oder Pause.';

  @override
  String get briefProposalShorter =>
      'Fjelia schlägt vor, die Einheiten von heute kürzer und leichter zu machen; schau dir den Vorschlag an.';

  @override
  String get briefProposalRest =>
      'Fjelia schlägt vor, heute eine Einheit ausfallen zu lassen; schau dir den Vorschlag an.';

  @override
  String get briefProposalReplan =>
      'Fjelia schlägt vor, deinen Trainingsplan neu aufzubauen; schau dir den Vorschlag an.';

  @override
  String get briefReasonHrvLow => 'niedrige Schlaf-HRV';

  @override
  String get briefReasonHrvHigh => 'hohe Schlaf-HRV';

  @override
  String get briefReasonRhrUp => 'erhöhter Ruhepuls';

  @override
  String get briefReasonRhrDown => 'niedriger Ruhepuls';

  @override
  String get briefReasonSleepShort => 'zu wenig Schlaf';

  @override
  String get briefReasonSleepGood => 'Schlafbedarf gedeckt';

  @override
  String get briefReasonEnergyLow => 'wenig Energie';

  @override
  String get briefReasonEnergyHigh => 'gute Energie';

  @override
  String get briefReasonStressHigh => 'hoher Stress';

  @override
  String get briefReasonRespHigh => 'erhöhte Atemfrequenz';

  @override
  String get briefReasonSpo2Low => 'niedriger Blutsauerstoff';

  @override
  String get briefReasonSkinTempOff => 'ungewöhnliche Hauttemperatur';

  @override
  String get briefReasonFormTired => 'angesammelte Trainingsermüdung';

  @override
  String get briefReasonFormVeryTired => 'sehr hohe Trainingsermüdung';

  @override
  String get briefReasonFormFresh => 'frisch und ausgeruht';

  @override
  String get briefTrainingHrvUp =>
      'Deine HRV ist nach dem Training gestiegen, ein gutes Zeichen.';

  @override
  String get briefTrainingHrvDown =>
      'Deine HRV ist nach dem Training gesunken, ein weniger gutes Zeichen.';

  @override
  String get reminderNeedsNotifications =>
      'Die Erinnerung braucht Mitteilungen. Erlaube sie für Fjelia in den Systemeinstellungen und schalte sie dann wieder ein.';

  @override
  String get whatDidYouHave => 'Was hast du zu dir genommen?';

  @override
  String get intakeSomething => 'Ich habe etwas genommen';

  @override
  String get intakeNothing => 'Nichts';

  @override
  String get totalIntake => 'Gesamtaufnahme';

  @override
  String get carbsLabel => 'Kohlenhydrate';

  @override
  String get fluidLabel => 'Flüssigkeit';

  @override
  String get sodiumLabel => 'Natrium';

  @override
  String get caffeineLabel => 'Koffein';

  @override
  String get detailsOptional => 'Details (optional)';

  @override
  String atMinute(Object minute) {
    return 'Minute $minute';
  }

  @override
  String get nothingAddedYet =>
      'Noch nichts hinzugefügt. Füge hinzu, was du gegessen oder getrunken hast, oder wähle „Nichts“.';

  @override
  String get followFocusWeek =>
      'Worauf sollte ich mich diese Woche konzentrieren?';

  @override
  String get followRecoveryTrend => 'Wie entwickelt sich meine Erholung?';

  @override
  String get followLoadTooHigh => 'Ist meine Trainingsbelastung zu hoch?';

  @override
  String get followImproveSleep => 'Was würde meinen Schlaf verbessern?';

  @override
  String get followIntervalsFeel => 'Wie sollten sich die Intervalle anfühlen?';

  @override
  String get followTiredToday => 'Was, wenn ich mich heute müde fühle?';

  @override
  String get followEatBefore => 'Was sollte ich davor essen?';

  @override
  String get followAdjustToday => 'Soll ich es heute anpassen?';

  @override
  String get followNextDays => 'Was bedeutet das für meine nächsten Tage?';

  @override
  String get followCompareSimilar =>
      'Wie schneidet es im Vergleich zu ähnlichen Einheiten ab?';

  @override
  String get followRecover => 'Was sollte ich tun, um mich zu erholen?';

  @override
  String get followIntensityRight => 'War die Intensität richtig?';

  @override
  String get statusPlanned => 'Geplant';

  @override
  String get statusAdapted => 'Angepasst';

  @override
  String get statusCompleted => 'Abgeschlossen';

  @override
  String get statusRest => 'Ruhe';

  @override
  String loadValue(Object value) {
    return '$value Belastung';
  }

  @override
  String get actIntensityEasy => 'Das war eine lockere, aerobe Einheit.';

  @override
  String get actIntensityModerate => 'Das war eine moderate Einheit.';

  @override
  String get actIntensityHard => 'Das war eine intensive Einheit.';

  @override
  String get actIntensityUnknown => 'Die Einheit ist erfasst.';

  @override
  String get actLenLonger => 'Sie war länger als deine ähnlichen Einheiten.';

  @override
  String get actLenShorter => 'Sie war kürzer als deine ähnlichen Einheiten.';

  @override
  String get actLoadHigher => 'Die Belastung war höher als üblich.';

  @override
  String get actLoadLower => 'Die Belastung war niedriger als üblich.';

  @override
  String get actLoadSame => 'Die Belastung entsprach etwa dem Üblichen.';

  @override
  String get actHrLower =>
      'Dein Puls war niedriger als sonst, es fühlte sich leichter an.';

  @override
  String get actHrHigher =>
      'Dein Puls war höher als sonst, es fühlte sich härter an.';

  @override
  String get actAdviceUnknown =>
      'Plane deine nächsten Tage danach, wie du dich fühlst.';

  @override
  String briefOutlookRest(Object days) {
    return 'Mit etwa $days lockeren Tagen ist deine Form wieder im optimalen Bereich.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'Zuerst $first ($firstWhen), danach $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'Zuerst $first, danach $second, am besten mit einigen Stunden Abstand.';
  }

  @override
  String get briefOutlookLongRest =>
      'Deine Form braucht mehr als ein paar lockere Tage, um sich zu erholen.';

  @override
  String get briefOutlookPlanTired =>
      'Wenn du dem Plan folgst, bleibt deine Form die nächsten Tage niedrig.';

  @override
  String get localQwen => 'Qwen3.5 · lokal';

  @override
  String get localModelDescription =>
      'Optionales Qwen3.5, 4-Bit-MLX. Einmal herunterladen, danach Chat und Briefings ohne API-Schlüssel auf diesem Gerät nutzen. Deine Gesundheitsdaten bleiben auf diesem Gerät.';

  @override
  String localModelSizeMb(Object megabytes) {
    return '$megabytes MB Download · während der Nutzung wird zusätzlicher Arbeitsspeicher benötigt.';
  }

  @override
  String get localModelDownload => 'Modell herunterladen';

  @override
  String get localModelResumeDownload => 'Download fortsetzen';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total MB';
  }

  @override
  String get localModelInstalled => 'Heruntergeladen · offline verfügbar';

  @override
  String get localModelRemove => 'Modell löschen';

  @override
  String get localModelUnsupported =>
      'Dieses MLX-Modell benötigt ein iPhone mit iOS 17 oder neuer und einem A14-Chip oder neuer. Ältere Geräte werden nicht unterstützt.';

  @override
  String get localModelMemoryUnsupported =>
      'Dieses Gerät hat nicht genug Arbeitsspeicher für das lokale Modell.';

  @override
  String get localModelDownloadFailed =>
      'Download fehlgeschlagen. Versuche es erneut; vollständige Dateien bleiben erhalten.';

  @override
  String get localModelDownloadFirst =>
      'Lade Qwen zuerst unter Einstellungen → KI & mehr herunter.';

  @override
  String get localModelContextTooLong =>
      'Dieses Gespräch ist zu lang für das lokale Modell. Starte einen neuen Chat oder kürze deine Frage.';

  @override
  String get localModelBusy =>
      'Das lokale Modell beantwortet gerade eine andere Anfrage. Versuche es gleich erneut.';

  @override
  String get localModelInterrupted =>
      'Die lokale Antwort wurde unterbrochen. Lass Fjelia geöffnet und versuche es erneut.';

  @override
  String get localModelCouldNotAnswer =>
      'Das lokale Modell konnte nicht antworten. Prüfe das Modell unter Einstellungen → KI & mehr und versuche es erneut.';

  @override
  String get localModelBriefingUnavailable =>
      'Lokales KI-Briefing nicht verfügbar. Die Zusammenfassung der App wird angezeigt.';

  @override
  String get localModelInfo => 'Modelldetails & Lizenz';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Benötigt mindestens $gigabytes GB Arbeitsspeicher.';
  }

  @override
  String get localModelIPhone18 => '4B ist auf iPhone 18 und neuer verfügbar.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Für heute sind $count Einheiten geplant.',
      one: 'Für heute ist 1 Einheit geplant.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'Die Modellantwort widerspricht den Daten. Hier ist Fjelias Zusammenfassung:';

  @override
  String get coachSevenDayAverage => '7-Tage-Schnitt';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Schlafbedarf: $need h; fehlend: $shortfall h.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Aktuelle Form (TSB): $value Punkte.';
  }

  @override
  String get aiOnboardingStep => 'Schritt 2 von 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nDein Weg.';

  @override
  String get aiOnboardingSubtitle =>
      'Mach mehr aus deinen Gesundheitsdaten – mit Impulsen für Training und Erholung.';

  @override
  String get aiOnboardingChoose => 'FJELIAAI EINRICHTEN';

  @override
  String get aiOnboardingFreeDetail => 'Kostenlos · Kein KI-Konto nötig';

  @override
  String get aiOnboardingFreeBody => 'Cloud-KI für Training und Erholung.';

  @override
  String get aiOnboardingRecommended => 'Empfohlen';

  @override
  String get aiOnboardingOnDevice => 'Auf deinem Gerät';

  @override
  String get aiOnboardingLocalBody =>
      'Deine KI-Anfragen bleiben auf diesem Gerät.';

  @override
  String get aiOnboardingUnavailable => 'Derzeit nicht verfügbar';

  @override
  String get aiOnboardingMore => 'Weitere KI-Modelle';

  @override
  String get aiOnboardingMoreBody =>
      'Lokales Qwen oder dein eigener Cloud-Anbieter';

  @override
  String get aiOnboardingConsent => 'Cloud-Anfragen erst nach deiner Freigabe.';

  @override
  String get aiOnboardingError =>
      'Die KI-Auswahl konnte nicht gespeichert oder geladen werden. Bitte versuche es erneut.';

  @override
  String get aiOnboardingWithout => 'Ohne KI fortfahren';

  @override
  String get aiOnboardingConfigure => 'Modell einrichten';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Mit $provider weiter';
  }

  @override
  String get aiOnboardingChangeLater =>
      'Jederzeit in den Einstellungen änderbar.';

  @override
  String get creditsAndLicenses => 'Lizenzen & Danksagungen';

  @override
  String get bioAgeActivity => 'Bewegung';

  @override
  String get bioAgeActivityBasis => 'Bewegungsdaten · letzte 7 Tage';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes Minuten Ausdauer (Uhr und Aktivitäten)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes Gehminuten aus Schritten geschätzt';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Daten für $days von 7 Tagen';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Annahme: 100 Schritte ≈ 1 Gehminute. Aus Tages-Schrittsummen lassen sich Tempo und Intensität nicht erkennen. Gemeldete Minuten haben pro Tag Vorrang; die Schritte dieses Tages werden nicht zusätzlich gezählt.';

  @override
  String get bioAgeActivityIncomplete =>
      'Für die Bewertung fehlen Bewegungsdaten. Ein Aktivitätsbeitrag in Jahren wird erst mit Daten für alle 7 Tage berechnet.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'Aktivität enthält geschätzte Gehzeit.';

  @override
  String get bioAgeActivityUnknownLabel => 'Bewegungsdaten unvollständig';

  @override
  String get mixTitle => 'Getränk mischen';

  @override
  String get mixMyBottle => 'Meine Flasche mischen';

  @override
  String get mixRecipes => 'Rezepte';

  @override
  String get mixIngredients => 'Zutaten';

  @override
  String get mixAddIngredient => 'Zutat hinzufügen';

  @override
  String get mixBottle => 'Flasche';

  @override
  String get mixFilledWithWater => 'mit Wasser aufgefüllt';

  @override
  String mixPerBottle(String ml) {
    return 'pro $ml-ml-Flasche';
  }

  @override
  String get mixStrength => 'Konzentration';

  @override
  String get mixRatio => 'Glukose : Fruktose';

  @override
  String get mixGlucose => 'Glukose';

  @override
  String get mixFructose => 'Fruktose';

  @override
  String get mixGlucoseOnly => 'Nur Glukose';

  @override
  String get mixGentle => 'Magenfreundlich – bis 8 %.';

  @override
  String get mixStrong => 'Konzentriert – nur mit trainiertem Magen.';

  @override
  String get mixTooStrong => 'Sehr konzentriert – mehr Wasser dazu.';

  @override
  String get mixNoFructoseHint =>
      'Nur Glukose: Ab etwa 60 g Kohlenhydrate pro Stunde Fruktose (Zucker) dazunehmen – etwa 2:1 wird besser aufgenommen.';

  @override
  String get mixFructoseHeavyHint =>
      'Mehr Fruktose als Glukose kann auf den Magen schlagen – Maltodextrin oder Traubenzucker dazu.';

  @override
  String get mixSpoonNote =>
      'Löffel sind unterschiedlich groß. Wieg deinen Löffel einmal ab oder nimm Gramm für genaue Werte.';

  @override
  String get mixTooMuchLiquid =>
      'Saft und Cola allein sind schon mehr, als in die Flasche passt – Flasche größer stellen.';

  @override
  String get mixAddToIntake => 'Zur Aufnahme hinzufügen';

  @override
  String get mixUseAsBottle => 'Als meine Flasche nutzen';

  @override
  String get mixDefaultName => 'Getränkemix';

  @override
  String get mixEmpty => 'Wähl ein Rezept oder füg eine Zutat hinzu.';

  @override
  String get mixRemove => 'Entfernen';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Als deine Flasche gespeichert: $carbs g Kohlenhydrate pro $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodextrin';

  @override
  String get mixSugar => 'Zucker';

  @override
  String get mixDextrose => 'Traubenzucker';

  @override
  String get mixHoney => 'Honig';

  @override
  String get mixSalt => 'Salz';

  @override
  String get mixOrangeJuice => 'Orangensaft';

  @override
  String get mixAppleJuice => 'Apfelsaft';

  @override
  String get mixCola => 'Cola';

  @override
  String get unitTspLevel => 'gestr. TL';

  @override
  String get unitTspHeaped => 'gehäufter TL';

  @override
  String get unitTbspLevel => 'gestr. EL';

  @override
  String get unitTbspHeaped => 'gehäufter EL';

  @override
  String get unitPinch => 'Prise';

  @override
  String get unitTsp => 'TL';

  @override
  String get unitTbsp => 'EL';

  @override
  String get mixRecipeMaltoSugar => 'Malto + Zucker 2:1';

  @override
  String get mixRecipeJuice => 'Saftschorle';

  @override
  String get mixRecipeJuicePlus => 'Saftschorle + Malto';

  @override
  String get mixRecipeCola => 'Cola-Schorle';

  @override
  String get missedWorkoutTitle => 'Heute noch geplant';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. Noch heute, verschieben oder auslassen?';
  }

  @override
  String get stillToday => 'Noch heute';

  @override
  String get moveWorkoutAction => 'Verschieben…';

  @override
  String get missedWorkoutChannel => 'Verpasste Trainings';

  @override
  String get missedWorkoutChannelDescription =>
      'Abendliche Erinnerung an geplante Trainings, die noch offen sind';

  @override
  String get missedWorkoutReminder => 'Erinnerung an offenes Training';

  @override
  String get missedWorkoutReminderSubtitle =>
      'Am Abend, wenn ein geplantes Training noch offen ist';

  @override
  String get moveWithinDays => 'Verschieben innerhalb';

  @override
  String daysN(int count) {
    return '$count Tage';
  }

  @override
  String get notificationsAreOff =>
      'Mitteilungen sind für Fjelia aus. Erlaube sie, um diese Erinnerung zu bekommen.';

  @override
  String get openNotificationSettings =>
      'Mitteilungen in den Einstellungen öffnen';

  @override
  String get allowNotifications => 'Mitteilungen erlauben';

  @override
  String get openWorkoutToday => 'Heute noch offen';

  @override
  String get checkingForWorkout => 'Suche nach deinem Training…';

  @override
  String get alreadyDone => 'Schon erledigt ✓';

  @override
  String get alreadyDoneBody =>
      'Dein Training wurde erfasst. Heute ist nichts mehr offen.';

  @override
  String get dropIt => 'Auslassen';

  @override
  String askCoachSends(String provider) {
    return 'Sendet deine Trainingsübersicht an $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI überlegt…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI konnte nicht antworten. Der Vorschlag oben gilt weiter.';

  @override
  String get whySkip => 'Warum auslassen?';

  @override
  String get skipReasonIllness => 'Krankheit';

  @override
  String get skipReasonInjury => 'Verletzung oder Schmerzen';

  @override
  String get skipReasonFatigue => 'Müdigkeit';

  @override
  String get skipReasonNoTime => 'Keine Zeit';

  @override
  String get skipReasonTravel => 'Reise';

  @override
  String get skipReasonConditions => 'Bedingungen';

  @override
  String get skipReasonMyChoice => 'Meine Entscheidung';

  @override
  String get onbReminderTitle => 'Dranbleiben';

  @override
  String get onbReminderSubtitle =>
      'Ist am Abend ein geplantes Training noch offen, erinnert dich Fjelia einmal, damit du es noch machen, verschieben oder auslassen kannst.';

  @override
  String get onbExampleWorkout => 'Lockerer Lauf (45 min)';

  @override
  String get onbReminderToggle => 'Erinnerung am Abend';

  @override
  String get onbReminderTime => 'Erinnere mich um';

  @override
  String get onbReminderFootnote =>
      'Du kannst das jederzeit unter Einstellungen → Training ändern.';

  @override
  String get nowLabel => 'jetzt';

  @override
  String get coachSuggests => 'FjeliaAI schlägt vor';

  @override
  String get suggestionLabel => 'Vorschlag';

  @override
  String get askCoachShort => 'FjeliaAI fragen';

  @override
  String get otherDay => 'Anderer Tag';

  @override
  String get skipEllipsis => 'Auslassen…';

  @override
  String get pickADay => 'Tippe oben auf einen Tag';

  @override
  String get dayDoesNotFit => 'Dieser Tag passt nicht in den Plan.';

  @override
  String get planUpdated => 'Plan aktualisiert';

  @override
  String get missedTodayTag => 'heute verpasst';

  @override
  String summaryMove(String day) {
    return 'Verschiebe es auf $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Verschiebe es auf $day, drinnen – Regen ist angesagt.';
  }

  @override
  String get summaryDropEasy =>
      'Lass es aus – eine lockere Einheit lohnt das Nachholen nicht.';

  @override
  String summaryDropNoDay(int days) {
    return 'Lass es aus – in den nächsten $days Tagen passt kein Tag.';
  }

  @override
  String get tagIndoor => 'drinnen';

  @override
  String get tagEasier => 'leichter';

  @override
  String get tagRecovery => 'Erholung';

  @override
  String summaryMoveEasier(String day) {
    return 'Verschiebe es auf $day, etwas leichter – daneben liegt ein harter Tag.';
  }

  @override
  String get briefRestDayToday => 'Heute ist ein geplanter Ruhetag.';

  @override
  String briefAwayToday(String kind) {
    return 'Heute eingetragen: $kind, kein Training.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Morgen eingetragen: $kind, kein Training.';
  }

  @override
  String get briefRestDayTomorrow => 'Morgen ist ein geplanter Ruhetag.';

  @override
  String briefBackFrom(String kind) {
    return 'Erste Woche nach $kind: locker und kurz.';
  }

  @override
  String get restDayPlannedNote => 'Erholung gehört zu deinem Plan.';

  @override
  String get restDayTitle => 'Ruhetag';

  @override
  String get importActivityFile => 'Aktivitätsdatei importieren';

  @override
  String get activityFileImportHint =>
      'FIT-, GPX- oder TCX-Dateien (auch gezippt, wie Garmin Connect sie exportiert) von einem Radcomputer, Zwift, Strava oder einer anderen App. Du kannst eine Datei auch aus der Dateien-App oder über „Teilen“ an Fjelia senden.';

  @override
  String get chooseActivityFiles => 'Dateien auswählen';

  @override
  String get chooseOtherFiles => 'Andere Dateien auswählen';

  @override
  String get activityFileUnreadable => 'Keine lesbare Aktivitätsdatei';

  @override
  String get activityFileAlreadyImported => 'Bereits importiert';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Schon in Fjelia von $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktivitäten importieren',
      one: '$count Aktivität importieren',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktivitäten importiert.',
      one: '$count Aktivität importiert.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'Datei';

  @override
  String get dfaAlpha1Title => 'Aerobe Schwelle (DFA α1)';

  @override
  String get dfaHrvt1 => 'Aerobe Schwelle (HRVT1)';

  @override
  String get dfaHrvt2 => 'Anaerobe Schwelle (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % der Einheit unter deiner aeroben Schwelle (α1 ≥ 0,75).';
  }

  @override
  String get dfaNoThreshold =>
      'Die Einheit hat keine Schwelle deutlich überschritten. Ein Stufentest oder eine Einheit, die von locker bis hart steigert, liefert eine Schätzung.';

  @override
  String get dfaNoProgression =>
      'Keine Schwellenschätzung: kein Steigerungslauf. Schwellen liest Fjelia nur aus Einheiten, die von locker bis hart steigern, z. B. 10 min einlaufen, dann alle 3 min etwas schneller.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats Schläge · $artifacts % Artefakte';
  }

  @override
  String get dfaArtifactsHigh =>
      'Viele Artefakte: Prüfe, ob der Brustgurt fest sitzt und die Elektroden feucht sind.';

  @override
  String get dfaExplainer =>
      'Aus den Schlag-zu-Schlag-Daten eines Brustgurts. α1 um 1 ist locker, 0,75 markiert die aerobe Schwelle, 0,5 die anaerobe. Eine Schätzung, kein Labortest.';

  @override
  String get thresholdOrderNote =>
      'Fjelia ermittelt LT1 und LT2 selbst aus deinem Training und vergleicht alle Quellen: zuerst dein Training und die eigenen Tests der App, dann deine Uhr, dann DFA α1 über mehrere Einheiten, dann das Polar-Profil und Formeln. Nichts ändert sich, bevor du es übernimmst.';

  @override
  String thresholdInUse(String value) {
    return 'Verwendet: $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Vorschlag: $value von $source';
  }

  @override
  String get keepCurrent => 'Beibehalten';

  @override
  String get lt2Cycling => 'LT2 · Radfahren';

  @override
  String get thresholdSourceTt => '30-Minuten-Zeitfahren';

  @override
  String get thresholdSourceDrift => 'HF-Drift-Test';

  @override
  String get thresholdSourceDfaRamp => 'DFA-α1-Stufentest';

  @override
  String get rampTestsSetting => 'Stufentest im Plan';

  @override
  String get rampTestsSettingHint =>
      'Etwa alle 4 Wochen am Ende einer Erholungswoche: Schwellen aus DFA α1. Nur mit Brustgurt.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count Einheiten',
      one: 'DFA α1, $count Einheit',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP aus Radfahrten';

  @override
  String get thresholdSourcePolarProfile => 'Polar-Profil';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 bpm';

  @override
  String get thresholdFormulaMaxHr => '77 % der max. HF';

  @override
  String get thresholdStale => 'älter als 6 Monate';

  @override
  String get thresholdsCoachLocked =>
      'Dein Coach verwaltet deine Schwellen, deshalb kannst du sie hier nicht ändern.';

  @override
  String get mediaTitle => 'Fotos & Videos';

  @override
  String get mediaAdd => 'Hinzufügen';

  @override
  String get mediaFromLibrary => 'Aus der Mediathek wählen';

  @override
  String get mediaTakePhoto => 'Foto aufnehmen';

  @override
  String get mediaRecordVideo => 'Video aufnehmen';

  @override
  String mediaAdding(int done, int total) {
    return 'Füge $done von $total hinzu …';
  }

  @override
  String get mediaMoveEarlier => 'Nach vorne';

  @override
  String get mediaMoveLater => 'Nach hinten';

  @override
  String get mediaDeleteTitle => 'Aus Fjelia löschen?';

  @override
  String get mediaDeleteMessage =>
      'Das Foto oder Video wird aus Fjelia entfernt. Das Original in deiner Mediathek bleibt erhalten.';

  @override
  String get mediaAddFailed =>
      'Einige Dateien konnten nicht hinzugefügt werden.';

  @override
  String get mediaHint =>
      'Tippen zum Ansehen, halten zum Verschieben oder Löschen.';

  @override
  String get mediaShareCard => 'Als Karte teilen';

  @override
  String get mediaShareCardHint =>
      'Ziehe das Feld oder die Route, um sie zu verschieben. Foto mit zwei Fingern zoomen und ziehen; Doppeltippen setzt es zurück.';

  @override
  String get shareGymPhoto => 'Gym-Foto';

  @override
  String get shareWithoutPhoto => 'Ohne Foto';

  @override
  String get shareStyleGlass => 'Glas';

  @override
  String get shareStylePoster => 'Poster';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Neon';

  @override
  String get shareStyleSticker => 'Sticker';

  @override
  String get shareStyleReceipt => 'Kassenbon';

  @override
  String get shareStyleKpop => 'K-Pop';

  @override
  String get shareStylePixel => 'Pixel';

  @override
  String get shareStyleRobot => 'Roboter';

  @override
  String get shareStyleScifi => 'Sci-Fi';

  @override
  String get shareStyleCard => 'Sammelkarte';

  @override
  String get shareStyleComic => 'Comic';

  @override
  String get shareStyleOutdoor => 'Outdoor';

  @override
  String get shareStyleHolo => 'Holo-Karte';

  @override
  String get shareStyleHoloFull => 'Vollbild-Karte';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Regen in etwa $minutes Min.';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Es regnet · trocken in etwa $minutes Min.';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Es regnet, mindestens noch $minutes Min.';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Trocken für die nächsten $minutes Min.';
  }

  @override
  String get sunAndMoon => 'Sonne & Mond';

  @override
  String get moonNew => 'Neumond';

  @override
  String get moonWaxingCrescent => 'Zunehmende Sichel';

  @override
  String get moonFirstQuarter => 'Erstes Viertel';

  @override
  String get moonWaxingGibbous => 'Zunehmender Mond';

  @override
  String get moonFull => 'Vollmond';

  @override
  String get moonWaningGibbous => 'Abnehmender Mond';

  @override
  String get moonLastQuarter => 'Letztes Viertel';

  @override
  String get moonWaningCrescent => 'Abnehmende Sichel';

  @override
  String moonLit(int percent) {
    return '$percent % beleuchtet';
  }

  @override
  String daylightLength(int hours, int minutes) {
    return '$hours Std. $minutes Min. Tageslicht';
  }

  @override
  String h10Battery(int level) {
    return 'Akku $level %';
  }

  @override
  String get h10BatteryUnknown => 'Akku noch nicht gelesen';

  @override
  String h10BatteryChecked(String date) {
    return 'Geprüft $date';
  }

  @override
  String get h10BatteryLowHint => 'Schwach: Knopfzelle CR2025 bald wechseln.';

  @override
  String get h10BatteryCheck => 'Akku prüfen';

  @override
  String get h10BatteryUnreachable =>
      'Der H10 hat nicht geantwortet. Leg ihn an (oder befeuchte die Kontakte) und versuch es erneut.';

  @override
  String get shareRaceCalendar => 'Wettkampfkalender teilen';

  @override
  String get raceSeasonTitle => 'Meine Wettkampfsaison';

  @override
  String get raceShareStylePoster => 'Poster';

  @override
  String get raceShareStyleTickets => 'Tickets';

  @override
  String get raceShareStyleTimeline => 'Neon-Zeitleiste';

  @override
  String get raceShareStyleMagazine => 'Magazin';

  @override
  String get raceShareShowTarget => 'Zielzeiten anzeigen';

  @override
  String get bpOptimal => 'OPTIMAL';

  @override
  String get bpHighNormal => 'HOCH-NORMAL';

  @override
  String get bpLow => 'NIEDRIG';

  @override
  String get bpLowHint =>
      'Niedriger Blutdruck: nur von Bedeutung, wenn dir schwindelig wird.';

  @override
  String get waistCircumference => 'Taillenumfang';

  @override
  String get hipOptional => 'Hüfte (optional)';

  @override
  String get waistToHeightRatio => 'Taille-Größe-Verhältnis';

  @override
  String get waistToHipRatio => 'Taille-Hüft-Verhältnis';

  @override
  String get waistRiskLow => 'Sehr schlank';

  @override
  String get waistRiskHealthy => 'Gesund';

  @override
  String get waistRiskIncreased => 'Erhöhtes Risiko';

  @override
  String get waistRiskHigh => 'Hohes Risiko';

  @override
  String get waistHowToMeasure =>
      'Morgens im Stehen nach dem Ausatmen messen: Taille in der Mitte zwischen unterster Rippe und Oberkante des Beckenknochens, Hüfte an der breitesten Stelle.';

  @override
  String get waistNeedsHeight =>
      'Trage deine Größe unter Einstellungen → Profil ein.';

  @override
  String get waistNeedsHip => 'Miss einmal deine Hüfte für das WHR.';

  @override
  String get waistSyncsProfile =>
      'Die neueste Messung ist auch dein Taillenumfang in den Einstellungen.';

  @override
  String get waistChange30d => '30 Tage';

  @override
  String get waistChange90d => '90 Tage';

  @override
  String get waistChange1y => '1 Jahr';

  @override
  String get waistDeleteText => 'Die ausgewählte Taillenmessung wird gelöscht.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · Hüfte $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Hüfte $hip cm';
  }

  @override
  String get whtrTargetHint =>
      'Halte deine Taille unter der halben Körpergröße.';

  @override
  String get noWaistYet => 'Noch kein Taillenumfang gemessen.';

  @override
  String get enterValidWaist =>
      'Gib Taille und Hüfte zwischen 20 und 300 cm ein.';

  @override
  String get waistFromProfile => 'Aus deinem Profil, ohne Datum';

  @override
  String get phaseBase => 'GRUNDLAGE';

  @override
  String get phaseBuild => 'AUFBAU';

  @override
  String get phasePeak => 'SPITZE';

  @override
  String get phaseTaper => 'TAPERING';

  @override
  String get phaseRecovery => 'ERHOLUNG';

  @override
  String get phaseRace => 'WETTKAMPF';

  @override
  String get sessionTypeKey => 'SCHLÜSSEL';

  @override
  String get sessionTypeLong => 'LANG';

  @override
  String get sessionTypeRecovery => 'REGENERATION';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'AUSDAUER';

  @override
  String get sessionTypeStrength => 'KRAFT';

  @override
  String get sessionTypeYoga => 'YOGA';

  @override
  String get sessionStatusCompleted => 'ERLEDIGT';

  @override
  String get sessionStatusAdapted => 'ANGEPASST';

  @override
  String get stepWarmUp => 'Aufwärmen';

  @override
  String get stepCoolDown => 'Auslaufen';

  @override
  String get stepRecovery => 'Erholung';

  @override
  String get stepRest => 'Pause';

  @override
  String get stepInterval => 'Intervall';

  @override
  String get stepWorkout => 'Training';

  @override
  String stepRepeat(int n) {
    return '$n× wiederholen';
  }

  @override
  String get stepOpenEnded => 'Ohne Ende';

  @override
  String stepSeconds(int n) {
    return '$n Sek.';
  }

  @override
  String get objectiveOptionalVariety =>
      'Optionale Abwechslung aus deinen Einstellungen';

  @override
  String get objectiveStrengthSupport =>
      'Kraft zur Unterstützung deines Trainings';

  @override
  String get objectiveRecoveryCore =>
      'Rumpf und Stabilität in der Erholungswoche';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervalle für $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return '$sport: gleichmäßige Qualitätseinheit für $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return '$sport locker: Erholung rund um $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return '$sport: lockere Ausdauer für $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return '$sport: lange Einheit für $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'Die Woche hat $minutes Min., zu wenig für eine lange Einheit ($sport) für $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'Die Woche hat $hours Std., zu wenig für: $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'Nicht genug Trainingstage für: $what.';
  }

  @override
  String get altMoveOneEvent => 'Eines der Events verschieben';

  @override
  String get altMarkOneCancelled => 'Eines als abgesagt markieren';

  @override
  String altMakePriorityB(String goal) {
    return '$goal auf Priorität B setzen';
  }

  @override
  String altSkipGoal(String goal) {
    return '$goal auslassen';
  }

  @override
  String altTreatAsTraining(String goal) {
    return '$goal als Trainingswettkampf nehmen';
  }

  @override
  String altControlledEffort(String goal) {
    return '$goal kontrolliert absolvieren';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a und $b sind am selben Tag. Nur eines davon kann gelaufen bzw. gefahren werden.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a und $b haben beide Priorität A und liegen $gap Tage auseinander. Erholung nach dem ersten und Zuspitzung auf das zweite brauchen $more Tage mehr.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a und $b liegen $gap Tage auseinander und überschneiden sich um $overlap Tage. $skip ist als flexibel markiert: Ohne es wären die Wochen vor dem anderen Event frei.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a und $b liegen $gap Tage auseinander: Die Erholung nach dem ersten überschneidet sich $overlap Tage mit der Zuspitzung auf das zweite. Die Vorbereitung mit niedrigerer Priorität wird begrenzt, um die andere zu schützen.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a und $b liegen $gap Tage auseinander. Erholung und Zuspitzung passen mit $spare Tagen Puffer – ein Rückschlag lässt keinen Spielraum.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'In $n von $of Wochen reicht die Wochenzeit nicht für die vollen langen Einheiten aller Ziele, daher werden sie gemeinsam gekürzt.';
  }

  @override
  String seasonAlternating(int n) {
    return 'In $n Wochen passt nicht jede lange Einheit in die Woche; die Sportarten wechseln sich ab.';
  }

  @override
  String seasonLongAway(int n) {
    return 'In $n Wochen liegt eine lange Einheit von über zweieinhalb Stunden nicht an ihrem üblichen Tag – wegen deiner Ruhetage und der anderen Einheiten.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n von dir verschobene Einheiten liegen auf einem Eventtag oder dem Ruhetag davor. Der Plan lässt sie, wo du sie hingelegt hast.',
      one: '1 von dir verschobene Einheit liegt auf einem Eventtag oder dem Ruhetag davor. Der Plan lässt sie, wo du sie hingelegt hast.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n Einheiten fielen weg, weil die gewählten Trainings länger dauerten als die restliche Zeit der Woche.',
      one: '1 Einheit fiel weg, weil das gewählte Training länger dauerte als die restliche Zeit der Woche.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n von dir verschobene harte Einheiten liegen in den lockeren Tagen nach einem Event. Der Plan lässt sie, wo du sie hingelegt hast.',
      one: '1 von dir verschobene harte Einheit liegt in den lockeren Tagen nach einem Event. Der Plan lässt sie, wo du sie hingelegt hast.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'In Eventwochen zählt das Event als Training, daher ist der Rest der Woche leichter.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'In $n Wochen passen nicht alle geschützten Einheiten in die Trainingstage: $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'In deinem Verlauf gibt es kein aktuelles Training ($sport), daher ist der Plan für das $priority-Ziel vorläufig.';
  }

  @override
  String get zoneRecovery => 'Regeneration';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'An $provider gesendet. Nur in Fjelia: $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Pace-Orientierung $low bis $high';
  }

  @override
  String get paceGuideFromGoal => ', geschätzt aus deinem Ziel';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · Zieltempo in der Ebene $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'Die Herzfrequenz entscheidet.';

  @override
  String get moveKeyRestDay => 'Ruhetag';

  @override
  String get moveKeyEvent => 'Event';

  @override
  String get moveKeyEasyOnly => 'nur locker';

  @override
  String get moveKeyHasSession => 'hat eine Einheit';

  @override
  String get calendarCompleted => 'Erledigt';

  @override
  String get calendarPlanned => 'Geplant';

  @override
  String get recentlyDeleted => 'Zuletzt gelöscht';

  @override
  String get recentlyDeletedExplain =>
      'Gelöschte Aktivitäten bleiben gelöscht, auch wenn deine Geräte wieder synchronisieren. Stelle eine wieder her, um sie zurückzuholen; ihre Quelle schickt Strecke und Kurven dann erneut, soweit sie sie noch hat.';

  @override
  String get noDeletedActivities => 'Keine gelöschten Aktivitäten.';

  @override
  String activityDeleted(String name) {
    return '$name gelöscht';
  }

  @override
  String activityRestored(String name) {
    return '$name wiederhergestellt';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name mit den Gesamtwerten wiederhergestellt; ihre Quelle schickt Strecke und Kurven nicht mehr.';
  }

  @override
  String deletedOn(String date) {
    return 'gelöscht am $date';
  }

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get coachWhyThisToday => 'Warum heute dieses Training?';

  @override
  String get coachHowDidItGo => 'Wie lief diese Einheit?';

  @override
  String get coachWhyRestDay => 'Warum ist heute ein Ruhetag?';

  @override
  String get coachWhatInstead => 'Was soll ich stattdessen machen?';

  @override
  String get newChat => 'Neuer Chat';

  @override
  String weekOfPlanned(String duration) {
    return 'von $duration geplant';
  }

  @override
  String get weekDoneNothingPlanned => 'erledigt · keine Trainings geplant';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration entfallen';
  }

  @override
  String get importTitle => 'Importieren';

  @override
  String get stravaArchive => 'Strava-Archiv';

  @override
  String get stravaArchiveZip => 'Strava-Archiv (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Deine ganze Strava-Historie mit Strecken und Fotos';

  @override
  String get stravaIntro =>
      'Hol deine ganze Strava-Historie in Fjelia: Aktivitäten mit Strecke, Herzfrequenz und Leistung, samt Fotos.';

  @override
  String get stravaHowTo =>
      'Auf strava.com: Einstellungen → Mein Konto → Account herunterladen oder löschen → Archiv anfordern. Strava schickt dir per E-Mail eine ZIP-Datei; wähle sie hier so aus, ohne sie zu entpacken.';

  @override
  String get stravaChooseZip => 'ZIP auswählen';

  @override
  String get stravaReading => 'Archiv wird gelesen …';

  @override
  String get stravaNotArchive =>
      'Diese ZIP-Datei ist kein Strava-Kontoarchiv: activities.csv fehlt.';

  @override
  String stravaFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktivitäten gefunden',
      one: '1 Aktivität gefunden',
    );
    return '$_temp0';
  }

  @override
  String stravaWithFiles(int count) {
    return '$count mit Aufzeichnung (Strecke und Kurven)';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return '$photos Fotos, $videos Videos';
  }

  @override
  String stravaAlready(int count) {
    return '$count Duplikate, schon in Fjelia oder doppelt bei Strava: nur fehlende Fotos werden ergänzt';
  }

  @override
  String stravaDeletedSkip(int count) {
    return '$count früher gelöscht, übersprungen';
  }

  @override
  String stravaNew(int count) {
    return '$count neu';
  }

  @override
  String stravaStorage(int mb) {
    return 'etwa $mb MB für Fotos und Videos';
  }

  @override
  String get stravaPrivacy =>
      'Alles wird auf diesem Gerät gelesen. Nichts wird hochgeladen, ein Strava-Login ist nicht nötig.';

  @override
  String stravaImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktivitäten importieren',
      one: '1 Aktivität importieren',
    );
    return '$_temp0';
  }

  @override
  String get stravaImporting => 'Strava-Archiv wird importiert';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Aktivitäten: $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktivitäten importiert',
      one: '1 Aktivität importiert',
    );
    return '$_temp0';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Fotos: $count importiert';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Duplikate: $count übersprungen';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Früher gelöscht: $count übersprungen';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Fehler: $count';
  }

  @override
  String get stravaKeepOpen =>
      'Du kannst die App währenddessen nutzen. Lass Fjelia geöffnet, bis der Import fertig ist.';

  @override
  String get stravaComplete => 'Strava-Import abgeschlossen';

  @override
  String get stravaPartial => 'Strava-Import unvollständig';

  @override
  String get stravaCancelled => 'Strava-Import abgebrochen';

  @override
  String get stravaShowErrors => 'Fehler anzeigen';

  @override
  String get stravaAgainHint =>
      'Ein erneuter Import desselben Archivs ergänzt nur, was noch fehlt.';

  @override
  String get renameActivity => 'Aktivität umbenennen';

  @override
  String get activityTitleLabel => 'Titel';

  @override
  String get activityTitleKept =>
      'Dein Titel bleibt, wenn die Aktivität wieder synchronisiert wird. Er ändert sich nur in Fjelia, nicht auf der Plattform, von der sie kommt.';

  @override
  String originalTitle(String name) {
    return 'Original: $name';
  }

  @override
  String get useOriginalTitle => 'Ursprünglichen Titel verwenden';

  @override
  String get loadOlderActivities => 'Ältere Aktivitäten laden';

  @override
  String get noOlderActivities => 'Keine älteren Aktivitäten';

  @override
  String get maxSpeed => 'Höchstgeschw.';

  @override
  String get caloriesLabel => 'Kalorien';

  @override
  String get activityDescription => 'Beschreibung';

  @override
  String get nightCurves => 'Nachtverlauf';

  @override
  String get noPhaseTimeline =>
      'Diese Uhr liefert nicht, wann welche Schlafphase war, nur die Summen oben. Das hier sind HRV und Stress, die sie über die Nacht gemessen hat.';

  @override
  String get stagesEstimated =>
      'Von Fjelia geschätzt aus HRV und Stress, die deine COROS-Uhr über Nacht gemessen hat. Die Summen der Phasen sind die von COROS; wann welche Phase war, ist eine Annäherung.';

  @override
  String get nightCurvesBasis =>
      'HRV und Stress, über die Nacht gemessen. Daraus ist die Phasen-Schätzung oben berechnet.';

  @override
  String get swimShort =>
      'Wasser reicht in der Regel. Keine Gels nötig: eine normale Mahlzeit davor und danach deckt diese Einheit.';

  @override
  String get swimPoolLong =>
      'Nimm in längeren Satzpausen ein kohlenhydrathaltiges Getränk, besonders bei einer intensiven Einheit. Gels braucht es im Becken nicht.';

  @override
  String get swimOpenFeeds =>
      'Plane Kohlenhydrate und Flüssigkeit um die Verpflegungsmöglichkeiten herum (Boot, Kajak, Ufer). Verlass dich nicht auf Verpflegung, die du beim Schwimmen nicht sicher erreichst.';

  @override
  String get swimOpenUnsupported =>
      'Ohne Begleitung gibt es unterwegs keine Verpflegung: vorher gut essen, die Strecke darauf abstimmen und direkt danach auffüllen.';

  @override
  String get swimOpenFeedsUnknown =>
      'Freiwasser: Lege unter „Strategie bearbeiten“ fest, ob Verpflegung möglich ist (mit oder ohne Begleitung).';

  @override
  String get swimFluidPool =>
      'Trinken zählt auch im Becken: Im Wasser schwitzt du weniger als an Land, aber nicht gar nicht. Stell eine beschriftete Flasche an den Rand und trink in den Satzpausen.';

  @override
  String get swimFluidOpen =>
      'Die Wettervorhersage nennt keine Wassertemperatur, und kaltes Wasser dämpft den Durst: vor dem Start, bei jeder Verpflegung und direkt danach trinken.';

  @override
  String get swimBeforeAfter =>
      'Davor: eine gewohnte kohlenhydratreiche Mahlzeit 1–4 h vorher. Danach: etwa 1 g Kohlenhydrate pro kg mit 20–25 g Eiweiß; wenn du dich gewogen hast, etwa 1,5 l pro verlorenem kg trinken, mit etwas Natrium.';

  @override
  String get swimNoDuration =>
      'Keine geplante Dauer: Wasser am Beckenrand reicht für die meisten Einheiten; ein Kohlenhydratgetränk erst ab über 90 Minuten.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'Keine Gels. Flasche am Beckenrand: $bottles × $bottleMl ml; $drinkCarbs g Kohlenhydrate stammen aus dem Getränkepulver.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'Keine Gels beim Schwimmen. An den Verpflegungsstellen: $bottles × $bottleMl ml; $drinkCarbs g Kohlenhydrate stammen aus dem Getränkepulver.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Je 20 Minuten, in einer Pause oder bei der Verpflegung: etwa $carbs g Kohlenhydrate und $fluid ml.';
  }

  @override
  String get feedsLabel => 'Verpflegung (Freiwasser)';

  @override
  String get feedsSupported => 'Mit Begleitung (Boot, Kajak, Ufer)';

  @override
  String get feedsUnsupported => 'Ohne Begleitung';

  @override
  String get feedsUnknown => 'Unbekannt';

  @override
  String get ecgTitle => 'EKG';

  @override
  String get ecgChooseDevice => 'Polar H10 auswählen';

  @override
  String get ecgStart => 'EKG aufzeichnen';

  @override
  String get ecgStopSave => 'Stoppen und speichern';

  @override
  String get ecgImport => 'EKG-Datei importieren';

  @override
  String get ecgHistory => 'EKG-Verlauf';

  @override
  String get ecgWaveform => 'Kurve';

  @override
  String get ecgReport => 'Bericht';

  @override
  String get ecgExportCsv => 'Kurve exportieren (CSV)';

  @override
  String get ecgExportMetadata => 'EKG-Metadaten exportieren';

  @override
  String get ecgExportOriginal => 'Originaldatei teilen';

  @override
  String get ecgRecording => 'EKG-Aufzeichnung läuft';

  @override
  String get ecgRecordingDate => 'Datum und Uhrzeit der Aufzeichnung';

  @override
  String get ecgLinkedWorkout => 'Verknüpftes Training';

  @override
  String get ecgIndependent => 'Ohne Trainingsverknüpfung';

  @override
  String get ecgNoRecordings => 'Noch keine EKG-Aufzeichnungen.';

  @override
  String ecgSamples(int count) {
    return '$count Messwerte';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count Signallücken';
  }

  @override
  String get ecgDeleteConfirm =>
      'Diese Aufzeichnung und ihre Originaldatei endgültig löschen?';

  @override
  String get ecgDescription =>
      'Mit Polar H10 aufzeichnen, CSV-Kurven importieren oder PDF-Berichte aufbewahren.';

  @override
  String get ecgPrivacy =>
      'Auf diesem Gerät gespeichert und in Backups enthalten. Rohsignale werden nicht an FjeliaAI gesendet.';

  @override
  String get ecgLimitations =>
      'Zur persönlichen Aufzeichnung und Ansicht. EKG-basierte HRV und Signalqualität sind hier nicht validiert; es werden keine Diagnosen oder Erholungswerte berechnet.';

  @override
  String get ecgImportLimitations =>
      'Garmin- und Apple-Watch-PDF-Exporte sind Berichte. Kurven benötigen die CSV-Spalten time_seconds (oder time_ms) und ecg_uv (oder ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Nur Bericht. Keine Rohdaten der Kurve verfügbar. Teile die Originaldatei, um den Bericht anzusehen.';

  @override
  String get indoorTitle => 'Indoor-Training';

  @override
  String get indoorEquipment => 'Trainingsgerät';

  @override
  String get indoorChooseEquipment => 'Trainingsgerät auswählen';

  @override
  String get indoorChooseHeartRate => 'Pulssensor auswählen';

  @override
  String get indoorStart => 'Aufzeichnung starten';

  @override
  String get indoorPause => 'Aufzeichnung pausieren';

  @override
  String get indoorFinish => 'Beenden und speichern';

  @override
  String get indoorSaved => 'Im Aktivitätsverlauf gespeichert';

  @override
  String get indoorExportFit => 'FIT-Aktivität teilen';

  @override
  String get indoorUnfinished => 'Unvollendete Aufzeichnungen';

  @override
  String get indoorReviewResume => 'Ansehen oder fortsetzen';

  @override
  String get indoorDiscard => 'Aufzeichnung verwerfen';

  @override
  String get indoorDiscardConfirm =>
      'Diese unvollendete Aufzeichnung endgültig verwerfen?';

  @override
  String get indoorExternalHeartRate => 'Externen Pulssensor verwenden';

  @override
  String get indoorEquipmentHeartRate =>
      'Aus: Puls vom Trainingsgerät verwenden';

  @override
  String get indoorCurrentInterval => 'Aktuelles Intervall';

  @override
  String get indoorNextInterval => 'Nächstes Intervall';

  @override
  String get indoorPlanComplete => 'Geplante Intervalle abgeschlossen';

  @override
  String get indoorAuthorizeControl => 'Gerätesteuerung erlauben';

  @override
  String get indoorManualOverride => 'Manuell steuern';

  @override
  String get indoorAutoPower => 'Intervallleistung automatisch übernehmen';

  @override
  String get indoorApplyTarget => 'Zielwert übernehmen';

  @override
  String get indoorDescription =>
      'Bluetooth-FTMS-Trainingsgerät verbinden und Indoor-Training aufzeichnen.';

  @override
  String get indoorKeepOpen =>
      'Die Aufzeichnung läuft beim App-Wechsel und bei gesperrtem Bildschirm weiter. Pause stoppt die Messaufzeichnung; pausiere das Gerät mit seinen Bedienelementen.';

  @override
  String get indoorFitHint =>
      'FIT-Datei über das Teilen-Menü speichern oder in einer kompatiblen Trainings-App öffnen.';

  @override
  String get indoorNoEquipment =>
      'Kein FTMS-Gerät gefunden. Gerät einschalten und seine Bluetooth-Verbindung aktivieren.';

  @override
  String get indoorControlPrompt =>
      'Darf Fjelia für diese Einheit Zielwerte ändern? Bleibe in der Nähe der Gerätebedienung. Du kannst jederzeit auf manuelle Steuerung umschalten.';

  @override
  String get indoorTreadmillSafety =>
      'Sicherheitsschlüssel anlegen und nahe der Bedienung bleiben. Nur kleine Änderungen bis 0,5 km/h oder 1% Steigung bestätigen. Größere Änderungen am Gerät vornehmen.';

  @override
  String get recordingTime => 'Aufzeichnungsdauer';

  @override
  String get recordingSpeed => 'Geschwindigkeit';

  @override
  String get recordingPower => 'Leistung';

  @override
  String get recordingCadence => 'Tritt- / Schlagfrequenz';

  @override
  String get recordingIncline => 'Steigung';

  @override
  String get recordingResistance => 'Widerstand';

  @override
  String get recordingSource => 'Quelle';

  @override
  String get recordingNext => 'Nächster Schritt';

  @override
  String get recordingConnecting => 'Verbindung wird hergestellt';

  @override
  String get recordingReconnecting => 'Verbindung wird wiederhergestellt';

  @override
  String get recordingInterrupted => 'Unterbrochen';

  @override
  String get recordingPaused => 'Pausiert';

  @override
  String get indoorMatrixReadOnly =>
      'Matrix-Laufband: nur Aufzeichnung. Geschwindigkeit und Steigung an der Konsole einstellen; Fernsteuerung ist für dieses Modell nicht verifiziert.';

  @override
  String ecgCoverage(String value) {
    return '$value% Datenabdeckung';
  }

  @override
  String get recordingBeforeRestore =>
      'Beende die Geräteaufzeichnung, bevor du ein Backup wiederherstellst.';

  @override
  String get gymTitle => 'Laufbänder im Fitnessstudio';

  @override
  String get gymDescription =>
      'Mit dem Smartphone aufzeichnen, xID-Trainings importieren oder die Konsolenübersicht scannen.';

  @override
  String get gymDirectConnection => 'Direkte Verbindung';

  @override
  String get gymConsoleSupport =>
      'Die Verbindung hängt von der Konsole ab. Ältere Matrix-Konsolen unterstützen eventuell xID statt Bluetooth-Livedaten.';

  @override
  String get gymFindEquipment => 'Fitnessgeräte suchen';

  @override
  String get gymLiveAvailable =>
      'Diese Konsole kann Trainingsdaten direkt an Fjelia senden.';

  @override
  String get gymLiveUnavailable =>
      'Keine unterstützten Livedaten gefunden. xID-Trainings importieren oder eine Konsolenübersicht speichern.';

  @override
  String get gymSpeedOnly =>
      'Geschwindigkeit und Schrittfrequenz sind verfügbar. Diese Verbindung liefert keine Steigung und erlaubt keine Fernsteuerung.';

  @override
  String get gymUseMachine => 'Dieses Gerät verwenden';

  @override
  String get gymConnectionReport => 'Verbindungsbericht';

  @override
  String get gymShareReport => 'Verbindungsbericht teilen';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Laufbandtrainings aus dem xID-Netzwerk deines Fitnessstudios importieren.';

  @override
  String get gymPortal => 'Netpulse-Portal des Studios';

  @override
  String get gymPortalHelp =>
      'Die vom Fitnessstudio angegebene Netpulse-Portaladresse eingeben.';

  @override
  String get gymPasscode => 'xID-PIN';

  @override
  String get gymSessionHelp =>
      'Deine Sitzung wird sicher gespeichert. Deine PIN wird nicht gespeichert.';

  @override
  String get gymAutoSync => 'xID-Trainings automatisch synchronisieren';

  @override
  String gymLastDays(int days) {
    return 'Letzte $days Tage';
  }

  @override
  String get gymLoadWorkouts => 'Trainings laden';

  @override
  String get gymNoWorkouts =>
      'Für diesen Zeitraum wurden keine Laufbandtrainings gefunden.';

  @override
  String gymSkipped(int count) {
    return '$count nicht lesbare Trainings übersprungen.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count Trainings importiert; $duplicates Duplikate übersprungen.';
  }

  @override
  String get gymSummary => 'Laufbandübersicht';

  @override
  String get gymSummaryDescription =>
      'Den Abschlussbildschirm fotografieren und die Werte vor dem Speichern prüfen.';

  @override
  String get gymTakePhoto => 'Foto aufnehmen';

  @override
  String get gymChoosePhoto => 'Foto auswählen';

  @override
  String get gymReview =>
      'Einheiten, Startzeit und Werte prüfen. Fotos werden auf deinem Smartphone gelesen. Gespeichert wird nur die Trainingsübersicht.';

  @override
  String get gymStartTime => 'Trainingsbeginn';

  @override
  String get gymDurationHelp =>
      'mm:ss oder hh:mm:ss eingeben, zum Beispiel 30:00.';

  @override
  String get gymDistanceUnit => 'Distanzeinheit';

  @override
  String get gymCalories => 'Kalorien';

  @override
  String get manualRecordTitle => 'Aktivität aufzeichnen';

  @override
  String get manualRecordDescription =>
      'Zeichne eine Aktivität mit optionalem GPS, EKG und Puls auf. Die Aufzeichnung läuft beim App-Wechsel und bei gesperrtem Bildschirm weiter, bis du Pause oder Stopp drückst.';

  @override
  String get manualTreadmill => 'Laufbandlauf';

  @override
  String get manualChooseH10 => 'Polar H10 auswählen';

  @override
  String get manualRecordEcg => 'EKG mit Polar H10 aufzeichnen';

  @override
  String get manualChooseHelp => 'Wähle einen Polar H10 für EKG und Puls.';

  @override
  String manualEcgSegments(int count) {
    return 'Verknüpfte EKG-Abschnitte: $count';
  }

  @override
  String get manualEcgInterrupted =>
      'EKG gestoppt. Die Aktivitätszeit läuft weiter.';

  @override
  String get manualRestartEcg => 'EKG-Aufzeichnung neu starten';

  @override
  String get manualFinalDistance => 'Enddistanz (optional)';

  @override
  String get manualDiscardNote =>
      'Diese Aktivität verwerfen? EKG-Aufzeichnungen bleiben im EKG-Verlauf.';

  @override
  String get manualRecordHeartRate => 'Herzfrequenz aufzeichnen';

  @override
  String get manualChooseHr => 'Herzfrequenzsensor auswählen';

  @override
  String get manualHrWithEcg => 'Nutzt dieselbe H10-Verbindung wie das EKG.';

  @override
  String get manualRecordGps => 'GPS-Route und Distanz aufzeichnen';

  @override
  String get manualGpsHelp =>
      'Für Aktivitäten im Freien. Erlaube den genauen Standort für die Routenaufzeichnung bei ausgeschaltetem Bildschirm.';

  @override
  String get manualGpsWaiting => 'Warte auf ein genaues GPS-Signal';

  @override
  String manualGpsAccuracy(int meters) {
    return 'GPS-Genauigkeit: $meters m';
  }

  @override
  String get manualRecordBp => 'Blutdruckmessungen einbeziehen';

  @override
  String get manualBpHelp =>
      'Zeigt Messungen von Hilo, Aktiia und Health während der Aufzeichnung, auch nach späterer Synchronisierung.';

  @override
  String get manualBpUnavailable =>
      'Blutdruckmessungen konnten nicht geladen werden.';

  @override
  String get manualBpEmpty =>
      'Keine Blutdruckmessungen während dieser Aufzeichnung.';

  @override
  String get manualHrDisconnected =>
      'Verbindung zum Herzfrequenzsensor getrennt.';

  @override
  String get manualReconnectHr => 'Herzfrequenzsensor erneut verbinden';

  @override
  String get manualBackgroundNotification =>
      'Aufzeichnung läuft bei ausgeschaltetem Bildschirm weiter';

  @override
  String get ecgAskCoach => 'Mit FjeliaAI besprechen';

  @override
  String get ecgCoachWarningTitle => 'Keine medizinische Beratung';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI ist kein Arzt und kann keine Diagnose stellen. Ein Brustgurt-EKG hat nur eine Ableitung: Es kann einen Herzinfarkt oder andere Herzerkrankungen nicht ausschließen, und die Auswertung kann falsch sein.\n\nBrustschmerz oder Druck auf der Brust, Atemnot, Schmerzen in Arm, Kiefer oder Rücken, kalter Schweiß oder Ohnmacht: Ruf jetzt die 112 an. Warte nicht auf eine Antwort der KI.\n\nDie ausgewerteten Werte und 10 Sekunden Rohsignal gehen an das KI-Modell, das in den KI-Einstellungen gewählt ist.';

  @override
  String get ecgCoachUnderstood => 'Verstanden';

  @override
  String get ecgCoachBanner =>
      'Keine medizinische Beratung. Die KI ist kein Arzt und kann einen Herzinfarkt nicht ausschließen. Notfall: 112 anrufen.';

  @override
  String get ecgCoachCardTitle => 'EKG-Vorabanalyse';

  @override
  String get statusMeasured => 'Gemessen';

  @override
  String get ecgQuestionOverview => 'Was zeigt mein EKG?';

  @override
  String get ecgQuestionRhythm => 'Ist mein Herzrhythmus regelmäßig?';

  @override
  String get ecgQuestionDoctor => 'Sollte ein Arzt das ansehen?';

  @override
  String get ecgFollowSymptoms => 'Bei welchen Symptomen sollte ich zum Arzt?';

  @override
  String get ecgFollowRiskFactors => 'Was ändern meine Risikofaktoren daran?';

  @override
  String get ecgFollowTraining => 'Kann ich normal trainieren?';

  @override
  String get ecgFollowBetterRecording => 'Wie nehme ich ein besseres EKG auf?';

  @override
  String get manualTreadmillConnect =>
      'Laufband verbinden (Bluetooth, optional)';

  @override
  String get manualTreadmillHelp =>
      'Tempo, Distanz und Steigung kommen dann vom Laufband. Ohne Verbindung trägst du die Distanz am Ende ein.';

  @override
  String get sportIndoorCycling => 'Indoor-Radfahren';

  @override
  String get sportElliptical => 'Crosstrainer';

  @override
  String get sportStairClimber => 'Stepper';

  @override
  String get manualWrongMachine =>
      'Dieses Gerät passt nicht zur gewählten Sportart.';

  @override
  String get manualEquipmentHelp =>
      'Verbinde ein Bluetooth-Gerät (FTMS). Tempo, Leistung, Trittfrequenz und Distanz kommen vom Gerät.';

  @override
  String get plusTitle => 'Erfassen';

  @override
  String get plusStartWorkout => 'Training starten';

  @override
  String get plusStartWorkoutHint =>
      'Live mit GPS, Laufband oder Indoor-Rad · EKG & Puls';

  @override
  String get plusGroupTraining => 'Training';

  @override
  String get plusGroupHeart => 'Herz & Kreislauf';

  @override
  String get plusGroupBody => 'Körper';

  @override
  String get plusGroupRecovery => 'Erholung';

  @override
  String get plusLogWorkout => 'Training nachtragen';

  @override
  String get plusLogWorkoutHint => 'Vergangene Einheit von Hand';

  @override
  String get plusImport => 'Importieren';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, Gym-Laufband';

  @override
  String get plusEcg => 'EKG aufnehmen';

  @override
  String get plusEcgHint => 'Polar H10 oder EKG-Datei';

  @override
  String get plusHrv => 'HRV-Check';

  @override
  String get plusHrvHint => 'Kurze Messung mit Polar H10';

  @override
  String get plusBpMeasure => 'Mit Hilo-Manschette messen';

  @override
  String get plusBpMeasureHint =>
      'Hilo-Blutdruckmanschette per Bluetooth koppeln';

  @override
  String get plusBpLog => 'Blutdruck eintragen';

  @override
  String get plusBpLogHint => 'Wert von Hand eintragen';

  @override
  String get plusBpReport => 'Hilo-Bericht';

  @override
  String get plusBpReportHint => 'PDF importieren';

  @override
  String get plusSpo2 => 'SpO₂ & Puls';

  @override
  String get plusSpo2Hint => 'Vom Pulsoximeter';

  @override
  String get plusWeigh => 'Wiegen';

  @override
  String get plusWeighHint => 'RENPHO-Waage per Bluetooth';

  @override
  String get plusWeightLog => 'Gewicht eintragen';

  @override
  String get plusWeightLogHint => 'Gewicht, Körperfett, BMI';

  @override
  String get plusWaist => 'Taille';

  @override
  String get plusWaistHint => 'Umfang & Verhältnisse';

  @override
  String get plusGrip => 'Griffkraft';

  @override
  String get plusGripHint => 'Wert vom Dynamometer';

  @override
  String get plusSleep => 'Schlaf eintragen';

  @override
  String get plusSleepHint => 'Dauer, Tief- und REM-Schlaf';

  @override
  String get recPace => 'Tempo (min/km)';

  @override
  String get recAvgPace => 'Ø Tempo';

  @override
  String get recPace500 => 'Tempo (min/500 m)';

  @override
  String get recSpeedKmh => 'Geschwindigkeit (km/h)';

  @override
  String get recPowerW => 'Leistung (W)';

  @override
  String get recDistanceKm => 'Distanz (km)';

  @override
  String get recHeartRate => 'Puls';

  @override
  String get recMap => 'Karte';

  @override
  String get recStart => 'Start';

  @override
  String get recResume => 'Fortsetzen';

  @override
  String get recFinish => 'Fertig';

  @override
  String get recDiscard => 'Verwerfen';

  @override
  String get recLive => 'Aufnahme läuft';

  @override
  String get recNew => 'Neue Aktivität';

  @override
  String get recCadence => 'Frequenz';

  @override
  String get recMachine => 'Gerät';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'EKG';

  @override
  String get recBloodPressure => 'Blutdruck';

  @override
  String get recBannerOpen => 'Tippen zum Öffnen';

  @override
  String get bpActivityHint =>
      'Manschetten messen in Bewegung oft nicht. Messungen vor oder nach der Aktivität stehen hier nicht.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return '$sport: lange Schlüsseleinheit für $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'In $n Wochen steigt eine lange Schlüsseleinheit Richtung halbe Wettkampfdistanz – einmal pro Block und nie neben einem anderen Wettkampf.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'In $n Wochen ist ein anderer Wettkampf die lange Einheit für ein größeres Ziel.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return '$sport: Schwellentraining für $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return '$sport: Bergeinheit für $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Kurze Aktivierung für $goal';
  }

  @override
  String get planAdjustedTitle => 'Plan automatisch angepasst';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session: am $day erledigt statt am $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity zählt als $session vom $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity deckt die Beinkraft von $session ab.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session rückt auf $day, der Tag ist frei geworden.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session rückt auf $day, lockerer: deine Beine erholen sich von $activity.';
  }

  @override
  String get planAdjUndone => 'Änderung rückgängig gemacht.';

  @override
  String get shortSessionTitle => 'Kürzer als geplant – warum?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session: $done von $planned min';
  }

  @override
  String get shortReasonTime => 'Keine Zeit';

  @override
  String get shortReasonWeather => 'Wetter';

  @override
  String get shortReasonFatigue => 'Müde';

  @override
  String get shortReasonPain => 'Schmerzen';

  @override
  String get shortReasonOther => 'Anderes';

  @override
  String get styleTitle => 'Stil';

  @override
  String get styleAuto => 'Automatisch';

  @override
  String get styleAutoHint =>
      'Folgt deinem Telefon: tagsüber LightFjelia, nachts DarkFjelia.';

  @override
  String get connectMyWhoosh => 'MyWhoosh verbinden';

  @override
  String get myWhooshSubtitle =>
      'Melde dich mit deinem MyWhoosh-Konto an, um deine Indoor-Fahrten mit Leistung, Trittfrequenz und Herzfrequenz zu übernehmen.';

  @override
  String get myWhooshCredentialsInfo =>
      'MyWhoosh-Zugangsdaten werden verschlüsselt auf deinem Gerät gespeichert. Fjelia liest deine Fahrten direkt bei MyWhoosh, über die Schnittstelle der MyWhoosh-App. Fjelia gehört nicht zu MyWhoosh.';

  @override
  String get myWhooshTile => 'Indoor-Fahrten';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh erlaubt nur eine Sitzung pro Konto, und du bist auf einem anderen Gerät angemeldet. Schließe MyWhoosh dort (melde dich bei Bedarf ab) und versuche es erneut.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform: Bitte unter Einstellungen → Verbindungen neu anmelden.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform: Es konnte nichts geladen werden. Fjelia versucht es beim nächsten Sync erneut.';
  }

  @override
  String get recAutoPause => 'Auto-Pause';

  @override
  String get recAutoPauseHelp =>
      'Hält die Zeit an, solange du stehst, zum Beispiel an einer Ampel.';

  @override
  String get recAutoPaused => 'Automatisch pausiert';

  @override
  String get recLap => 'Runde';

  @override
  String get recLastKm => 'Letzter km';

  @override
  String get splitsTitle => 'Splits';

  @override
  String get lapsTitle => 'Runden';

  @override
  String get errOffline =>
      'Keine Verbindung. Prüfe dein Internet und versuche es erneut.';

  @override
  String get errSignInAgain =>
      'Deine Anmeldung ist nicht mehr gültig. Bitte unter Einstellungen → Verbindungen neu anmelden.';

  @override
  String get errWrongLogin =>
      'Login oder Passwort stimmt nicht. Bitte prüfe beides.';

  @override
  String get errLoginBlocked =>
      'Zu viele Anmeldeversuche. Bitte versuche es in 30 Minuten erneut.';

  @override
  String get errWrongCode =>
      'Der Code hat nicht funktioniert. Gib den neuesten noch einmal ein.';

  @override
  String get errService =>
      'Der Dienst konnte das gerade nicht ausführen. Bitte versuche es später erneut.';

  @override
  String get errBluetoothOff =>
      'Bluetooth ist aus oder nicht erlaubt. Schalte es ein und erlaube es für Fjelia.';

  @override
  String get errScanBusy =>
      'Es läuft schon eine Bluetooth-Suche. Versuche es gleich noch einmal.';

  @override
  String get errOtherRecording =>
      'Beende zuerst die andere Aufnahme oder Messung.';

  @override
  String get errKeepOpen => 'Lass Fjelia offen, bis die Aufnahme läuft.';

  @override
  String get errSensorLost =>
      'Der Sensor hat die Verbindung verloren. Verbinde ihn neu und wiederhole es.';

  @override
  String get errSensorUnsupported =>
      'Dieses Gerät liefert die dafür nötigen Daten nicht.';

  @override
  String get errMachineReconnecting =>
      'Verbindung verloren. Fjelia verbindet neu, die Zeit läuft weiter.';

  @override
  String get errMachineLost =>
      'Verbinde das Gerät neu oder beende und speichere, was da ist.';

  @override
  String get errMachineRefused =>
      'Das Gerät hat das nicht angenommen. Bitte nutze seine eigene Bedienung.';

  @override
  String get errLocationOff =>
      'Der Standort ist aus oder nicht erlaubt. Erlaube ihn in den Einstellungen oder nimm ohne GPS auf.';

  @override
  String get errGpsGone => 'Gerade kein GPS. Zeit und Sensoren laufen weiter.';

  @override
  String get errCheckValues => 'Bitte prüfe die eingegebenen Werte.';

  @override
  String get errGone => 'Diesen Eintrag gibt es nicht mehr.';

  @override
  String get errNotInBuild => 'Das gibt es in dieser Version von Fjelia nicht.';

  @override
  String get errFile => 'Diese Datei konnte nicht gelesen werden.';

  @override
  String get errMatchEquipment =>
      'Verbinde ein Gerät, das zur geplanten Sportart passt.';

  @override
  String get errNotSaved =>
      'Das Speichern hat nicht geklappt. Pausiere und versuche es erneut.';

  @override
  String get errAi =>
      'Fjelia AI konnte nicht antworten. Bitte versuche es später erneut.';

  @override
  String get errMonitor =>
      'Das Blutdruckmessgerät hat nichts gesendet. Starte Übertragung oder Kopplung neu und halte es in der Nähe.';

  @override
  String get errUnknown =>
      'Etwas ist schiefgegangen. Bitte versuche es erneut.';

  @override
  String get histConnecting => 'Verbinde mit deinen Konten…';

  @override
  String histLoading(String name) {
    return '$name: Aktivitäten und Gesundheitsdaten werden geladen…';
  }

  @override
  String histDone(String name) {
    return '$name: Aktivitäten und Gesundheitsdaten geladen';
  }

  @override
  String histOlder(String name) {
    return '$name: ältere Einheiten werden geladen…';
  }

  @override
  String get histZones => 'Herzfrequenzzonen werden angewendet…';

  @override
  String get histPlan => 'Dein Trainingsplan wird angepasst…';

  @override
  String get histStopped =>
      'Der Import wurde unterbrochen. Du kannst ihn über den Sync-Knopf neu starten.';

  @override
  String get openActivity => 'Aktivität öffnen';

  @override
  String get shareWorkout => 'Workout teilen';

  @override
  String get shareFitFile => 'Als FIT-Datei teilen';

  @override
  String get shareFitFileHint =>
      'Für Strava, COROS, TrainingPeaks und andere Apps';

  @override
  String get sendToGarmin => 'An Garmin Connect senden';

  @override
  String get sendToGarminHint => 'Lädt das Workout in dein Garmin-Konto hoch';

  @override
  String get sentToGarmin => 'An Garmin Connect gesendet';

  @override
  String get alreadyOnGarmin => 'Dieses Workout ist schon in Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Verpasste Einheit';

  @override
  String get leaveIt => 'So lassen';

  @override
  String get reviewChange => 'Ansehen';

  @override
  String get keepPlan => 'Plan lassen';

  @override
  String get missedYesterdayTitle => 'Gestern verpasst';

  @override
  String get proposalReplanTitle => 'Plan neu berechnen?';

  @override
  String get proposalRestTitle => 'Heute lieber Ruhetag?';

  @override
  String get proposalRecoveryTitle => 'Heute nur locker?';

  @override
  String get proposalEasierTitle => 'Heute etwas leichter?';

  @override
  String get proposalReplanBody =>
      'Belastung oder HRV sprechen für einen neu berechneten Plan.';

  @override
  String get proposalCardTitle => 'Vorschlag für heute';

  @override
  String get replanMissed => 'Neu planen';

  @override
  String get askBeforePlanChanges => 'Vor Plananpassungen fragen';

  @override
  String get askBeforePlanChangesHint =>
      'Readiness und Trends schlagen Änderungen vor, du entscheidest. Aus: Fjelia passt den Plan selbst an.';

  @override
  String missedOnDayTitle(String day) {
    return 'Am $day verpasst';
  }

  @override
  String missedPastBody(String names) {
    return '$names. Verschieben oder auslassen?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title fällt aus';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered =>
      'Schon beantwortet, nichts mehr zu entscheiden.';

  @override
  String get ecgTrainingWarningTitle => 'Nur fürs Training';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia wertet EKGs nicht medizinisch aus. FjeliaAI erklärt nur Herzfrequenz, HRV und Signalqualität für dein Training. Über Herzerkrankungen oder Rhythmusstörungen sagt sie nichts: Dafür die Aufnahme exportieren und einem Arzt zeigen.\n\nBrustschmerz oder Druck auf der Brust, Atemnot, Schmerzen in Arm, Kiefer oder Rücken, kalter Schweiß oder Ohnmacht: Ruf jetzt die 112 an.\n\nHerzfrequenz, HRV und Signalqualität gehen an das KI-Modell, das in den KI-Einstellungen gewählt ist.';

  @override
  String get ecgQuestionTraining => 'Was sagt mein EKG fürs Training?';

  @override
  String get ecgFollowHrv => 'Was sagt die HRV über meine Erholung?';

  @override
  String get ecgFollowHeartRate => 'Wie verlief meine Herzfrequenz?';

  @override
  String get bioLeanMuchYounger => 'Deutlich jünger unterwegs';

  @override
  String get bioLeanYounger => 'Jünger unterwegs';

  @override
  String get bioLeanEven => 'Voll im Schnitt';

  @override
  String get bioLeanOlder => 'Etwas Luft nach oben';

  @override
  String get bioLeanMuchOlder => 'Viel Luft nach oben';

  @override
  String get fitnessSameAsAge => 'Fit wie dein Alter';

  @override
  String get lifespanBandTitle => 'Deine Lebensspanne';

  @override
  String get lifespanBandNote =>
      'Eine Spanne aus der Statistik für Menschen mit ähnlichen Werten, keine Vorhersage für dich.';

  @override
  String get factorHelps => 'Hilft dir';

  @override
  String get factorSlows => 'Bremst dich';

  @override
  String get bioFactorBloodPressure => 'Blutdruck';

  @override
  String get bioFactorVisceralFat => 'Viszeralfett';

  @override
  String get bioFactorLipids => 'Blutfette';

  @override
  String get bioFactorInflammation => 'Entzündung (CRP)';

  @override
  String get bioFactorKidney => 'Nierenfunktion';

  @override
  String get bioAgeModelNote =>
      'Das Fitnessalter vergleicht deinen VO₂max mit Altersnormen. Die Lebensspanne kommt aus einem Modell aus Studienwerten: keine medizinische Aussage und keine persönliche Vorhersage.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years Jahre jünger als dein Alter',
      one: '1 Jahr jünger als dein Alter',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years Jahre über deinem Alter',
      one: '1 Jahr über deinem Alter',
    );
    return '$_temp0';
  }

  @override
  String lifespanBandYears(int low, int high) {
    return '$low–$high';
  }

  @override
  String todayAge(int age) {
    return 'Heute $age';
  }

  @override
  String get vo2ClassBelowAvg => 'unter dem Schnitt';

  @override
  String get vo2ClassAverage => 'im Schnitt';

  @override
  String get vo2ClassAboveAvg => 'über dem Schnitt';

  @override
  String get vo2ClassGood => 'gut';

  @override
  String get vo2ClassExcellent => 'ausgezeichnet';

  @override
  String get vo2ClassElite => 'Spitzenklasse';

  @override
  String get fjeliaProHint =>
      'FjeliaPro liefert dir ausführlichere Informationen und Analysen.';

  @override
  String get rowingStrokeRate => 'Schläge / min';

  @override
  String rowingStrokeAverage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ø $count Schläge',
      one: 'Ø 1 Schlag',
    );
    return '$_temp0';
  }

  @override
  String get rowingTapToSwitch => 'Zum Wechseln tippen';

  @override
  String get copyAnswer => 'Antwort kopieren';

  @override
  String get answerCopied => 'Kopiert ✨';

  @override
  String get coachMemories => 'Memory Cards';

  @override
  String get coachMemoriesIntro =>
      'Sag FjeliaAI, was sie immer wissen soll. Deine Cards gehen bei jedem Chat mit.';

  @override
  String get coachMemoryNew => 'Neue Card';

  @override
  String get coachMemoryTitle => 'Titel';

  @override
  String get coachMemoryTitleHint => 'z. B. Linkes Knie';

  @override
  String get coachMemoryBody => 'Was soll FjeliaAI wissen?';

  @override
  String get coachMemoryBodyHint =>
      'z. B. Bergab laufen tut seit dem Frühjahr weh. Bergauf ist okay.';

  @override
  String get coachMemoryEmpty => 'Noch keine Cards. Leg deine erste an 🔥';

  @override
  String get coachMemoryDeleteQuestion => 'Diese Card löschen?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Cards im Gedächtnis von FjeliaAI',
      one: '1 Card im Gedächtnis von FjeliaAI',
      zero: 'Keine Cards',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (Langlauf indoor)';

  @override
  String get weatherRain => 'REGEN';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Tief $low° · Hoch $high°';
  }

  @override
  String get weatherDayPeak => 'Spitze des Tages';

  @override
  String get weatherDayTotal => 'Summe des Tages';

  @override
  String get proTagline => 'FjeliaAI. Auf Pro-Level.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI mit dem Pro-Modell: schneller, gründlicher, eigenes Kontingent';

  @override
  String get proBenefitMemory => 'Memory Cards: was FjeliaAI immer wissen soll';

  @override
  String get proBenefitEcg => 'Ausführliche EKG-Auswertung';

  @override
  String get proBenefitCopy => 'Antworten mit einem Tipp kopieren';

  @override
  String get proMonthly => 'Monatlich';

  @override
  String get proYearly => 'Jährlich';

  @override
  String proPerMonth(String price) {
    return '$price / Monat';
  }

  @override
  String proPerYear(String price) {
    return '$price / Jahr';
  }

  @override
  String get proBestValue => 'BESTER DEAL';

  @override
  String get proSubscribe => 'FjeliaPro holen';

  @override
  String get proRestore => 'Käufe wiederherstellen';

  @override
  String get proManage => 'Abo verwalten';

  @override
  String proActiveUntil(String date) {
    return 'Pro ist aktiv bis $date';
  }

  @override
  String get proAutoRenew =>
      'Das Abo verlängert sich automatisch, wenn du es nicht mindestens 24 Stunden vor Ende des Zeitraums in den Einstellungen deines Apple-Accounts kündigst. Bezahlt wird über deinen Apple-Account.';

  @override
  String get proTerms => 'Nutzungsbedingungen';

  @override
  String get proPrivacy => 'Datenschutz';

  @override
  String get proProblemStore =>
      'Der App Store hat den Kauf nicht abgeschlossen.';

  @override
  String get proProblemService =>
      'Dein Kauf ist da, konnte aber noch nicht geprüft werden. Fjelia versucht es beim nächsten Start erneut.';

  @override
  String get proProblemNothing =>
      'Kein FjeliaPro-Abo zum Wiederherstellen gefunden.';

  @override
  String get proProblemNotActive => 'Dieses Abo ist abgelaufen.';

  @override
  String get proUnavailable =>
      'Die Abos lassen sich gerade nicht laden. Versuch es später noch einmal.';

  @override
  String get proWelcome => 'Willkommen bei FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'Das Pro-Modell antwortet, wenn in den KI-Einstellungen „Fjelia AI“ gewählt ist.';

  @override
  String get proToolsTitle => 'Pro-Analysen';

  @override
  String get proPlanCheck => 'Plan-Check heute';

  @override
  String get proPlanCheckHint => 'Passt der heutige Plan zu deiner Erholung?';

  @override
  String get proWeekReview => 'Wochenrückblick';

  @override
  String get weeklyReviewPushTitle => 'Dein Wochenrückblick';

  @override
  String get weeklyReviewPushBody =>
      'Die Woche ist vorbei. Tippe, um zu sehen, wie sie lief.';

  @override
  String get weeklyReviewReadyTitle => 'Dein Wochenrückblick ist fertig';

  @override
  String get weeklyReviewReadyBody =>
      'Tippe, um zu lesen, wie deine Woche lief.';

  @override
  String get weeklyReviewChannel => 'Wochenrückblick';

  @override
  String get weeklyReviewAuto => 'Wochenrückblick automatisch';

  @override
  String get weeklyReviewAutoHint =>
      'Zum Wochenbeginn um 00:00 eine Mitteilung, und Fjelia AI Pro schreibt den Rückblick der letzten Woche, sobald die App läuft. Dafür geht dein Trainingskontext an Fjelia AI Pro.';

  @override
  String get weekDiaryTitle => 'Wochenrückblicke';

  @override
  String get weekDiaryOpen => 'Frühere Rückblicke';

  @override
  String get weekDiaryEmpty =>
      'Noch keine Rückblicke. Den ersten schreibt Fjelia zum nächsten Wochenbeginn, oder du erstellst ihn jetzt.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'KW $week';
  }

  @override
  String get weekDiaryHours => 'Stunden';

  @override
  String get proWeekReviewHint => 'Was lief und was du nächste Woche änderst';

  @override
  String get proRacePlan => 'Wettkampfplan';

  @override
  String proRacePlanHint(String race) {
    return '$race: Tapering, Pacing, Verpflegung';
  }

  @override
  String get proSeason => 'Saison-Analyse';

  @override
  String get proSeasonHint => 'Ziele, Phasen und Risiken deiner Saison';

  @override
  String get proAnalysisCreate => 'Analyse erstellen';

  @override
  String get proAnalysisRedo => 'Neu erstellen';

  @override
  String proAnalysisFrom(String time) {
    return 'Erstellt $time';
  }

  @override
  String get proAnalysisWorking => 'Das große Modell analysiert …';

  @override
  String get proAnalysisFailed =>
      'Die Analyse hat nicht geklappt. Versuch es noch einmal.';

  @override
  String get proBenefitPlanCheck =>
      'Morgen-Vorschlag und Plan-Check: FjeliaAI baut das Training des Tages um';

  @override
  String get proBenefitReview => 'Wochenrückblick und Saison-Analyse';

  @override
  String get proBenefitRacePlan =>
      'Wettkampfplan: Tapering, Pacing, Verpflegung';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsLast4Weeks => 'Letzte 4 Wochen · pro Woche';

  @override
  String get statsElevation => 'Höhenmeter';

  @override
  String get statsAllTimeTotals => 'Gesamt';

  @override
  String get statsBestEfforts => 'Bestzeiten';

  @override
  String get statsLongest => 'Längste';

  @override
  String get statsMostElevation => 'Meiste Höhenmeter';

  @override
  String get statsNone => 'Noch keine Aktivitäten.';

  @override
  String get proBenefitStats =>
      'Statistik: Bestzeiten, dieses Jahr und die letzten 4 Wochen';

  @override
  String get statsFourWeeks => '4 Wochen';

  @override
  String get statsTickerWeek => 'pro Woche, letzte 4 Wochen';

  @override
  String statsTickerYear(String year) {
    return 'in $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Bestzeit $distance';
  }

  @override
  String get statsPerWeekShort => '/ Woche';

  @override
  String get gripLeft => 'Links';

  @override
  String get gripRight => 'Rechts';

  @override
  String get muscleShort => 'Muskeln';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. gestern';
  }

  @override
  String get proposalProCoach => 'FjeliaAI schreibt den Morgen-Push';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro: Readiness, Plan und Gesundheitskontext von heute gehen an Fjelia AI Pro, das den Vorschlag kurz nach dem Morgen-Sync formuliert.';

  @override
  String get proCoachAskTitle => 'FjeliaAI schreibt den Morgen-Push?';

  @override
  String get proCoachAskBody =>
      'Wenn der Readiness-Check vorschlägt, das Training des Tages zu ändern, kann FjeliaPro den Morgen-Push formulieren. Dafür sendet Fjelia die Einheiten des Tages und des Folgetags, den Rest der Woche, deine Trainingseinstellungen, die Wettervorhersage, Wettkampfziele ohne Namen und die Gesundheitsübersicht an Fjelia AI Pro (Mistral in der EU, OpenAI als Ausweichlösung), ohne jedes Mal zu fragen.\n\nOhne das entstehen die Vorschläge auf deinem Gerät nach festen Regeln. Du kannst das jederzeit unter Einstellungen → Training ändern.';

  @override
  String get proCoachAskAllow => 'Erlauben';

  @override
  String get proCoachAskDeny => 'Auf dem Gerät lassen';

  @override
  String get heatShort => 'Hitze';

  @override
  String get coachRevisionLabel => 'FjeliaAI-Vorschlag';

  @override
  String get revisionBefore => 'Vorher';

  @override
  String get revisionAfter => 'Nachher';

  @override
  String get revisionSwapped => 'Getauscht';

  @override
  String get revisionRestDay => 'Stattdessen Ruhetag';

  @override
  String get revisionDropped => 'weggelassen';

  @override
  String get revisionAccept => 'Übernehmen';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Morgen-Vorschlag testen';

  @override
  String get testMorningProposalHint =>
      'Startet den Morgen-Check jetzt mit Readiness gelb; der Push kommt in 5 Sekunden.';

  @override
  String get proposalRulesEasier =>
      'Die Erholung ist noch nicht ganz da: die Einheiten von heute werden kürzer und leichter, ihr Ziel bleibt.';

  @override
  String get proposalRulesRecovery =>
      'Deutliche Zeichen von Ermüdung: heute nur locker oder Ruhe.';

  @override
  String get proposalCoachUnavailable =>
      'FjeliaAI war gerade nicht erreichbar; das ist der Vorschlag nach Regeln.';

  @override
  String get revisionKeep => 'Bleibt wie geplant';

  @override
  String get revisionAlternative => 'Alternative';

  @override
  String get revisionTakeAlternative => 'Stattdessen übernehmen';

  @override
  String proposalForDay(String day) {
    return 'Vorschlag für $day';
  }

  @override
  String get proposalDayTomorrow => 'morgen';

  @override
  String get feelingQuestion => 'Wie geht\'s dir heute?';

  @override
  String get feelingGood => 'Gut';

  @override
  String get feelingTired => 'Müde';

  @override
  String get feelingSore => 'Muskelkater';

  @override
  String get feelingIll => 'Krank';

  @override
  String get feelingShort => 'Wenig Zeit';

  @override
  String get feelingAsking => 'FjeliaAI denkt neu nach…';

  @override
  String get proSwitchTitle => 'Auf ProAI umstellen?';

  @override
  String proSwitchBody(String provider) {
    return 'Dein FjeliaPro-Abo ist aktiv. Soll FjeliaAI ab jetzt ProAI statt $provider nutzen?';
  }

  @override
  String get proAiRouting =>
      'Für Wettkampf- und Saisonpläne nutzt FjeliaPro eine leistungsstärkere KI. FjeliaAI und die täglichen Trainingsvorschläge verwenden das reguläre Pro-Modell.';

  @override
  String proActiveUntilShort(String date) {
    return 'Aktiv bis $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Kürzer als geplant ($done von $planned min)';
  }

  @override
  String get noteForCoach => 'Notiz für den Coach (optional)';

  @override
  String get activityNote => 'Notiz';

  @override
  String get activityNoteAdd => 'Notiz für den Coach hinzufügen';

  @override
  String get plusOmronBle => 'BLE-Blutdruckgeräte suchen';

  @override
  String get plusOmronBleHint =>
      'Suche nach Bluetooth-Blutdruckgeräten mit Standarddienst und unterstützten Omron-Profilen.';

  @override
  String get bpMonitorsTitle => 'Bluetooth-Blutdruckmessgeräte';

  @override
  String get bpMonitorsNone =>
      'Noch kein Gerät gespeichert. Füge deine Hilo-Manschette, dein Omron- oder Standard-Bluetooth-Gerät hinzu.';

  @override
  String get bpMonitorAdd => 'Gerät hinzufügen';

  @override
  String get bpMonitorKindMemory => 'Omron oder Standard';

  @override
  String get bpMonitorKindHiloCuff => 'Hilo-Manschette';

  @override
  String get bpMonitorKindOmron => 'Omron oder Bluetooth-Blutdruckgerät';

  @override
  String get bpMonitorLive => 'Misst auf Abruf';

  @override
  String get bpMonitorMemory => 'Liest gespeicherte Messungen';

  @override
  String get bpMonitorModel => 'Gerätemodell';

  @override
  String get bpMonitorStandard => 'Standard-Bluetooth-Blutdruckgerät';

  @override
  String get bpMonitorFound => 'Gefundenes Gerät';

  @override
  String get bpMonitorSearch => 'Geräte suchen';

  @override
  String get bpMonitorNoneFound =>
      'Kein Gerät gefunden. Bluetooth einschalten und das Messgerät aufwecken.';

  @override
  String get bpMonitorChoose => 'Mit welchem Gerät misst du?';

  @override
  String get plusBpBle => 'Blutdruck über Bluetooth';

  @override
  String get plusBpBleHint =>
      'Mit deinem gespeicherten Gerät messen oder seine Messungen holen';

  @override
  String get sleepEcgTitle => 'Schlaf aufzeichnen';

  @override
  String get sleepEcgHint => 'EKG und Bewegung mit Polar H10';

  @override
  String get sleepEcgDescription =>
      'Zeichnet gleichzeitig EKG mit 130 Hz und dreiachsige Bewegung mit 25 Hz auf. Trage den Polar H10 und halte dein iPhone in Bluetooth-Reichweite. Die Schlafphasenschätzung ist optional und wird separat gestartet; Atemfrequenz und medizinische Befunde werden nicht berechnet.';

  @override
  String get sleepEcgStart => 'Nachtaufzeichnung starten';

  @override
  String sleepEcgMotionSamples(int count) {
    return 'Bewegungsmesswerte: $count';
  }

  @override
  String get sleepEcgKeepOpenHint =>
      'Du kannst diese Ansicht verlassen; die Aufzeichnung läuft weiter. Lass Fjelia im App-Umschalter geöffnet und das iPhone in der Nähe des H10. Wenn du die App vollständig beendest, wird die Aufzeichnung unterbrochen.';

  @override
  String get sleepEcgRawNote =>
      'Rohdaten der nächtlichen EKG- und Bewegungsaufzeichnung. Eine experimentelle Schlafphasenschätzung kann separat gestartet werden. Atemfrequenz und medizinische Befunde werden nicht berechnet.';

  @override
  String get sleepEcgExportRaw => 'Rohdaten: EKG + Bewegung exportieren';

  @override
  String get sleepEcgStagesTitle => 'Geschätzte Schlafphasen';

  @override
  String get sleepEcgStagesButton => 'Schlafphasen schätzen';

  @override
  String get sleepEcgStagesAgain => 'Neu schätzen';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Experimentelle Schätzung aus dem Polar-H10-EKG. 30-Sekunden-Modellwerte werden für die Übersicht zu 5-Minuten-Abschnitten zusammengefasst. N1 und N2 gelten als Leichtschlaf. Keine PSG- oder medizinische Messung.';

  @override
  String get sleepEcgStagesWorking => 'Schlafphasen werden geschätzt …';

  @override
  String get sleepEcgStagesFailed =>
      'Schlafphasen konnten nicht geschätzt werden. Prüfe, ob die Aufzeichnung vollständig ist, und versuche es erneut.';

  @override
  String get replacementPreviewTitle => 'Ersatztraining prüfen';

  @override
  String replacementGoalLoad(String objective, int load) {
    return 'Ziel: $objective · $load geplante Belastung';
  }

  @override
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  ) {
    return 'Geschätzt aus $count jüngeren Einheiten dieser Sportart: $sampleCount mit Herzfrequenz-Rohdaten in deinen Zonen, $averageCount nur mit Durchschnittspuls.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Verwertbare jüngere Einheiten dieser Sportart: $count. Das reicht nicht für deine persönliche Historie, deshalb nutzt Fjelia eine vorsichtige Schätzung für die Sportart.';
  }

  @override
  String get replacementFallbackEstimate =>
      'Für diese Sportart liegen zu wenige aktuelle Trainingsdaten vor. Die Dauer ist eine vorsichtige Schätzung.';

  @override
  String get replacementEstimateDisclaimer =>
      'Die Dauer schätzt eine ähnliche Herz-Kreislauf-Belastung. Technik, Muskelbeanspruchung und mechanische Belastung können trotzdem abweichen.';

  @override
  String get replacementRestSuggestion =>
      'Für deinen aktuellen Trainingsplan könnte Ruhe die bessere Wahl sein.';

  @override
  String get replacementObjectiveRecovery => 'Erholung';

  @override
  String get replacementObjectiveBase => 'Grundlage';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Schwelle';

  @override
  String get replacementObjectiveVo2 => 'VO₂max';

  @override
  String get replacementObjectiveLong => 'Lange Ausdauer';

  @override
  String get replacementWarningNoHistory =>
      'Keine ausreichende aktuelle Belastungshistorie für diese Sportart.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Verwertbare jüngere Einheiten dieser Sportart: $count von 5 nötigen. Die Dauer ist eine vorsichtige Schätzung.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Belastungs- und Erholungsintervalle bleiben wie geplant. Deshalb ist das Ersatztraining länger als die geschätzte Dauer.';

  @override
  String get replacementWarningRunningStructure =>
      'Die Intervalle würden die Laufbegrenzung überschreiten. Fjelia schlägt stattdessen einen lockeren Lauf innerhalb der Begrenzung vor.';

  @override
  String get replacementWarningRunningCap =>
      'Der Laufumfang wurde wegen der mechanischen Belastung vorsichtig begrenzt.';

  @override
  String get replacementWarningLong =>
      'Lange Einheiten lassen sich nicht vollständig durch eine andere Sportart ersetzen. Prüfe die Dauer oder wähle Ruhe.';

  @override
  String get replacementWarningRace =>
      'Diese Einheit hat Wettkampfpriorität. Der sportartspezifische Nutzen bleibt möglicherweise nicht erhalten.';

  @override
  String get replacementWarningSwim =>
      'Das Ausdauertraining bleibt teilweise erhalten, aber nicht die Schwimmtechnik und spezifische Muskelbelastung.';

  @override
  String get replacementWarningStrength =>
      'Kraft- und Ausdauertraining sind nicht gleichwertig und erhalten nicht denselben Trainingseffekt.';

  @override
  String get replacementWarningNearby =>
      'Innerhalb von 72 Stunden liegt eine weitere intensive Einheit. Prüfe Erholung und Belastungsabstand.';

  @override
  String get replacementWarningWeekly =>
      'Diese Einheit macht einen großen Anteil der übrigen geplanten Wochenbelastung aus.';

  @override
  String get replacementWarningLowRecovery =>
      'Deine zuletzt gespeicherte Erholung ist niedrig. Prüfe, ob du die Intensität reduzieren oder pausieren möchtest.';

  @override
  String get replacementWarningRecentVolume =>
      'Dein Trainingsumfang der letzten sieben Tage liegt deutlich über dem vorherigen Sieben-Tage-Zeitraum.';

  @override
  String replacementPartial(int minutes) {
    return 'Für eine ähnliche Belastung wären etwa $minutes min nötig. Dieser Ersatz deckt die ursprüngliche Einheit nur teilweise ab.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Deine längste Einheit in dieser Sportart in den letzten 60 Tagen dauerte $minutes min, darum ist der Ersatz höchstens etwa 10 % länger: Deine Muskeln sind in dieser Sportart noch nicht an mehr gewöhnt.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'Du hast diese Sportart in den letzten 60 Tagen nicht trainiert, darum dauert der Ersatz höchstens 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'Die Intervalle passen nicht in diese Grenze. Fjelia schlägt stattdessen eine lockere Einheit innerhalb der Grenze vor.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Nur $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'TRAININGSZIEL';

  @override
  String get replacementPreviewWarnings => 'HINWEISE ZUM PLAN';

  @override
  String get skipReasonReplaced => 'Durch andere Sportart ersetzt';

  @override
  String get skipReasonRestInstead => 'Ruhe statt Ersatztraining';

  @override
  String replacesWorkout(String title) {
    return 'Ersetzt: $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Ersetzt durch: $title';
  }

  @override
  String get adaptationReadiness => 'An deine Tagesform angepasst.';

  @override
  String get adaptationMorningCheck =>
      'Vom morgendlichen Plan-Check angepasst.';

  @override
  String get corosPushNote =>
      'Synchronisiere COROS nach dem Senden mit deiner Uhr. Ein geändertes oder verschobenes Training ersetzt das frühere im Training Hub.';

  @override
  String get polarPushNote =>
      'Nutzt die Herzfrequenzzonen deines Polar-Sportprofils; prüfe, ob sie zu Fjelia passen. Ein Training: 16:00. Zwei Trainings: 09:00 und 18:00. Synchronisiere Polar Flow nach dem Senden mit deiner Uhr.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'Es wird auch aus deinem Kalender bei $platforms entfernt. Nichts wird nachgeholt.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider übernimmt keine Kraftübungen von Fjelia. Teile die Liste und trage sie in der $provider-App ein.';
  }

  @override
  String get sharedAsText => 'Als Text geteilt.';

  @override
  String get bpPeriodDay => 'Tag';

  @override
  String get bpTodaysReading => 'MESSUNG HEUTE';

  @override
  String get metricHrvSleep => 'HRV Schlaf';

  @override
  String get metricRhrSleep => 'Ruhepuls Schlaf';

  @override
  String get metricSpo2Sleep => 'SpO2 Schlaf';

  @override
  String get metricRespRate => 'Atemfrequenz';

  @override
  String get metricSkinTemp => 'Hauttemperatur';

  @override
  String get metricTonightSleep => 'Schlafbedarf';

  @override
  String get metricMuscleMass => 'Muskelmasse';

  @override
  String get metricBmi => 'BMI';

  @override
  String get metricBodyWater => 'Körperwasser';

  @override
  String get metricProtein => 'Protein';

  @override
  String get metricVisceralFat => 'Viszeralfett';

  @override
  String get metricBmr => 'Grundumsatz';

  @override
  String get metricBoneMass => 'Knochenmasse';

  @override
  String get metricHintLower => 'Niedriger ist besser';

  @override
  String get metricHintHigher => 'Höher ist besser';

  @override
  String get metricHintUsual => 'Im üblichen Bereich ist besser';

  @override
  String get metricHintSteps => 'Arbeite auf dein tägliches Schrittziel hin';

  @override
  String get metricHintSleep => 'Peile deine empfohlene Schlafdauer an';

  @override
  String metricPeriodDays(int days) {
    return '$days Tage';
  }

  @override
  String metricAvgShort(int days) {
    return 'Ø $days T';
  }

  @override
  String metricAvgLegend(int days) {
    return 'Ø $days Tage';
  }

  @override
  String get metricAverage => 'Durchschnitt';

  @override
  String get metricRecommended => 'für heute Nacht';

  @override
  String get metricStepGoal => '/ 10.000 Schritte';

  @override
  String get unitSteps => 'Schritte';

  @override
  String get briefingReadMore => 'mehr lesen';

  @override
  String get briefingShowLess => 'weniger';

  @override
  String get hrvSeriesSleep => 'Schlaf';

  @override
  String get hrvSeriesBefore => 'Vor dem Training';

  @override
  String get hrvSeriesAfter => 'Nach dem Training';

  @override
  String get hrvSeriesResting => 'In Ruhe';

  @override
  String hrvReadingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messungen',
      one: '1 Messung',
    );
    return '$_temp0';
  }

  @override
  String hrvReadingsMixed(int count) {
    return 'Messungen: $count · gemischte Positionen';
  }

  @override
  String hrvPairSummary(int pairs, String ms, String pct) {
    return 'Vergleichbare Trainingspaare: $pairs · Median-Änderung $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'ältere Messung, Qualität nicht erfasst';

  @override
  String hrvEndedBefore(String time) {
    return 'endete $time vor dem Training';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time nach dem Training';
  }

  @override
  String get hrvExtraAfter => 'zusätzliche Messung nach dem Training';

  @override
  String get hrvNotAssigned => 'keinem Training zugeordnet';

  @override
  String get metricBaseline7 => '7-T-BASIS';

  @override
  String get sportVirtualRide => 'Virtuelle Radfahrt';

  @override
  String get sportVirtualRun => 'Virtueller Lauf';

  @override
  String get sportMountainBike => 'Mountainbike';

  @override
  String get activitySportKept =>
      'Ändert sich nur in Fjelia und bleibt, wenn die Aktivität wieder synchronisiert wird. Last, Zonen und Statistiken rechnen mit der neuen Sportart.';

  @override
  String get useOriginalSport => 'Ursprüngliche Sportart verwenden';

  @override
  String get markNotDone => 'Nicht erledigt';

  @override
  String get markDoneTitle => 'Als erledigt markieren';

  @override
  String get markDoneWhich => 'Mit welcher Aktivität?';

  @override
  String get markDoneWithoutActivity => 'Ohne Aktivität';

  @override
  String get plusAbsence => 'Abwesenheit';

  @override
  String get plusAbsenceHint => 'Krank, Urlaub, Offseason';

  @override
  String get absenceIllness => 'Krankheit';

  @override
  String get absenceInjury => 'Verletzung';

  @override
  String get absenceVacation => 'Urlaub';

  @override
  String get absenceOffseason => 'Offseason';

  @override
  String get absencePeriod => 'Zeitraum wählen';

  @override
  String get absenceNote => 'Notiz (optional)';

  @override
  String get absenceExplain =>
      'Geplante Einheiten in diesem Zeitraum werden abgesagt und der Plan wird darum herum neu gebaut. Nach Krankheit oder Verletzung ist die erste Woche danach locker und kurz.';

  @override
  String get absenceSave => 'Abwesenheit eintragen';

  @override
  String get absenceEntered => 'Eingetragen';

  @override
  String get absenceRemove => 'Abwesenheit entfernen';

  @override
  String get trainingWindowsTitle => 'Trainingszeiten';

  @override
  String get trainingWindowsHint =>
      'Markiere, wann du trainieren kannst. Tage ohne Zeitfenster werden Ruhetage, keine Einheit wird länger geplant als das längste Fenster des Tages, und die Erinnerung kommt eine Stunde vor Ende des letzten Fensters.';

  @override
  String get trainingWindowsPaint => 'Training möglich';

  @override
  String get trainingWindowsErase => 'Keine Zeit';

  @override
  String get trainingWindowsNotSet =>
      'Nicht festgelegt: Der Plan nutzt deine Ruhetage';

  @override
  String get trainingWindowsClear => 'Alles löschen';

  @override
  String get windowPresetMorning => 'Vor der Arbeit';

  @override
  String get windowPresetLunch => 'Mittagspause';

  @override
  String get windowPresetEvening => 'Abends';

  @override
  String get windowPresetWeekend => 'Wochenende';

  @override
  String get missedWorkoutWindowsNote =>
      'Mit Trainingszeiten kommt die Erinnerung eine Stunde vor Ende des letzten Fensters; diese Uhrzeit gilt für Tage ohne Fenster.';

  @override
  String moveIntoAbsence(String kind) {
    return 'Dieser Tag liegt in deiner Abwesenheit ($kind). Wähle einen anderen Tag.';
  }

  @override
  String get absenceOpenEnd => 'Ende noch offen';

  @override
  String get absenceOpenEndHint =>
      'Fjelia hält die Tage nacheinander frei, bis du sagst, dass du wieder fit bist.';

  @override
  String absenceSince(String date) {
    return 'Seit $date';
  }

  @override
  String get absenceFitAgain => 'Wieder fit';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Seit $date (Tag $days). Einheiten bleiben Tag für Tag abgesagt; sobald du wieder fit bist, ist die erste Woche locker.';
  }

  @override
  String get ownKeys => 'Eigene Schlüssel';

  @override
  String get ownKeysIntro =>
      'Fjelia CE spricht diese Dienste mit deinen eigenen Schlüsseln an. Sie bleiben auf diesem Telefon und gehen nur an den jeweiligen Dienst.';

  @override
  String get ownKeysGet => 'Schlüssel holen';

  @override
  String get ownKeysSaved =>
      'Gespeichert. Leeres Feld speichern, um ihn zu entfernen.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Lege einen AccessLink-Client an und trage $url als Redirect-URL ein. Dann hier Client-ID und Secret eingeben; angemeldet wird unter Verbindungen mit deinem Polar-Konto.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Optional: eine weitere Wetterquelle neben Open-Meteo und Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'KI-Schlüssel gibst du unter $section ein.';
  }

  @override
  String get aiOnboardingMoreBodyCloud =>
      'Dein eigener Cloud-Anbieter mit API-Schlüssel';

  @override
  String get raceLibraryWhichDistance => 'Welche Distanz?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Aus der Rennbibliothek übernommen ($source). Prüfe vor der Anmeldung die Website des Veranstalters.';
  }

  @override
  String get hrZoneTrendsTitle => 'Herzfrequenz-Zonen im Verlauf';

  @override
  String get hrZoneTrendsHint =>
      'Zeit in Z1–Z5 über Wochen und Monate, im Vergleich zum Plan';

  @override
  String hrZoneWindowDays(int count) {
    return '$count Tage';
  }

  @override
  String hrZoneWindowMonths(int count) {
    return '$count Monate';
  }

  @override
  String get hrZoneUnitTime => 'Zeit';

  @override
  String get hrZoneUnitShare => 'Anteil';

  @override
  String get hrZoneAllSports => 'Alle Sportarten';

  @override
  String get hrZoneOtherSports => 'Andere Sportarten';

  @override
  String get hrZoneNoHr => 'Keine Herzfrequenz';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr mit Herzfrequenz von $total Trainingszeit ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Einheiten: $count';
  }

  @override
  String get hrZonePartial => 'Zeitraum nicht vollständig';

  @override
  String get hrZoneMixedSports =>
      'Alle Sportarten zusammen: Die Zonengrenzen unterscheiden sich je Sportart.';

  @override
  String get hrZoneHistoricalNote =>
      'Jede Einheit behält die Zonen, die bei ihrer Aufzeichnung galten.';

  @override
  String get hrZoneEmpty =>
      'Keine Einheiten mit Herzfrequenz in diesem Zeitraum.';

  @override
  String get hrZoneTapHint => 'Tippe auf einen Balken für die genauen Zeiten.';

  @override
  String get hrZoneCompareTitle => 'Letzte 28 Tage gegenüber den 28 davor';

  @override
  String get hrZoneTrainingTime => 'Trainingszeit';

  @override
  String get hrZoneCoverageLabel => 'Herzfrequenz-Abdeckung';

  @override
  String get hrZonePerZone => 'Je Zone';

  @override
  String get hrZoneObservationsNote =>
      'Beobachtungen, keine Bewertungen: Was sie bedeuten, hängt von Ziel, Phase und Erholung ab.';

  @override
  String get hrZoneObsInsufficient =>
      'Zu wenig Herzfrequenzzeit in einem der beiden Zeiträume für einen Vergleich.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'Die Trainingszeit stieg um $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'Die Trainingszeit sank um $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady => 'Die Trainingszeit blieb etwa gleich.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'Die Zeit in Z4+Z5 stieg, während auch die gesamte Trainingszeit stieg.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'Die Zeit in Z4+Z5 stieg, während die gesamte Trainingszeit sank.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'Die Zeit in Z4+Z5 stieg bei etwa gleicher Trainingszeit.';

  @override
  String get hrZoneObsHardDown => 'Die Zeit in Z4+Z5 sank.';

  @override
  String get hrZoneObsEasyShareUp =>
      'Lockere Zeit (Z1+Z2) macht einen größeren Teil der Herzfrequenzzeit aus.';

  @override
  String get hrZoneObsEasyShareDown =>
      'Lockere Zeit (Z1+Z2) macht einen kleineren Teil der Herzfrequenzzeit aus.';

  @override
  String get hrZoneObsMiddleUp => 'Die Zeit in Z3 stieg.';

  @override
  String get hrZoneObsMiddleDown => 'Die Zeit in Z3 sank.';

  @override
  String get hrZoneObsCoverage =>
      'Die Herzfrequenz-Abdeckung unterscheidet sich zwischen den Zeiträumen: Ein Teil einer Veränderung kann an fehlenden Daten liegen.';

  @override
  String get hrZonePlanTitle => 'Geplant und aufgezeichnet';

  @override
  String get hrZoneThisWeek => 'Diese Woche';

  @override
  String get hrZoneLastWeek => 'Letzte Woche';

  @override
  String get hrZonePlanned => 'Geplant';

  @override
  String get hrZoneRecorded => 'Aufgezeichnet';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Vergleichbar: $comparable von $total geplanten Einheiten';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Verpasst: $count (nicht in der geplanten Zeit enthalten)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Nach Leistung geplant: $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Nach Tempo geplant: $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Ohne Herzfrequenzvorgaben: $count';
  }

  @override
  String get hrZonePlanNone =>
      'Keine vergleichbaren geplanten Einheiten in dieser Woche.';

  @override
  String get hrZoneDeviation => 'Deutlicher Unterschied';

  @override
  String get hrZonePlanNote =>
      'Verglichen werden nur Einheiten, die in Herzfrequenzzonen geplant sind; die aufgezeichnete Zeit stammt aus denselben Sportarten.';

  @override
  String get hrZoneBoundsTitle => 'Verwendete Zonen';

  @override
  String get hrZoneHistoryTitle => 'Zonengrenzen im Verlauf';

  @override
  String hrZoneSince(String date) {
    return 'ab $date';
  }

  @override
  String get hrZoneFromStart => 'von Beginn an';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % leicht';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time mit Herzfrequenz';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m diese Woche';
  }

  @override
  String get myZones => 'Meine Zonen';

  @override
  String get myZonesHeartRate => 'Herzfrequenz';

  @override
  String get myZonesPower => 'Leistung';

  @override
  String get exerciseAbout => 'Info';

  @override
  String get exerciseMuscles => 'Muskeln';

  @override
  String get exerciseNoMuscleData =>
      'Für eigene Übungen gibt es keine Muskeldaten.';

  @override
  String get musclePrimary => 'Hauptsächlich';

  @override
  String get muscleSecondary => 'Unterstützend';

  @override
  String get muscleQuads => 'Oberschenkel vorne';

  @override
  String get muscleHamstrings => 'Oberschenkel hinten';

  @override
  String get muscleGlutes => 'Gesäß';

  @override
  String get muscleCalves => 'Waden';

  @override
  String get muscleAdductors => 'Adduktoren';

  @override
  String get muscleCore => 'Rumpf';

  @override
  String get muscleObliques => 'Schräge Bauchmuskeln';

  @override
  String get muscleLowerBack => 'Unterer Rücken';

  @override
  String get muscleLats => 'Latissimus';

  @override
  String get muscleUpperBack => 'Oberer Rücken';

  @override
  String get muscleChest => 'Brust';

  @override
  String get muscleShoulders => 'Schultern';

  @override
  String get muscleTriceps => 'Trizeps';

  @override
  String get muscleBiceps => 'Bizeps';

  @override
  String get muscleForearms => 'Unterarme';

  @override
  String get pinnedNote => 'Angepinnte Notiz';

  @override
  String get pinnedNoteHint =>
      'Erscheint bei jeder Ausführung dieser Übung, in jedem Training.';

  @override
  String get searchYoutube => 'Auf YouTube suchen';

  @override
  String get searchYoutubeHint =>
      'Öffnet YouTube mit dem Namen der Übung. Sonst verlässt nichts die App.';

  @override
  String get exerciseVideos => 'Videos';

  @override
  String get exerciseVideosHint =>
      'Auf YouTube allein über den Namen der Übung gefunden. Tippe auf eines, um es anzusehen.';

  @override
  String get workoutNote => 'Trainingsnotiz';

  @override
  String get exerciseNoteToday => 'Notiz für heute';

  @override
  String get routineNote => 'Routine-Notiz';

  @override
  String get routineNoteHint =>
      'Erscheint im Gym-Modus bei jedem Start dieses Trainings.';

  @override
  String get quickStartEmpty =>
      'Noch keine Übungen. Füge jede hinzu, wenn du mit ihr beginnst.';

  @override
  String get plusQuickStrength => 'Krafttraining frei';

  @override
  String get plusQuickStrengthHint => 'Gym-Modus ohne Plan';

  @override
  String get reflectionTitle => 'Rückblick';

  @override
  String get reflectionPrompt =>
      'Wie lief es? Ein paar Worte helfen dem Coach.';

  @override
  String get reflectionFeltStrong => 'Fühlte mich stark';

  @override
  String get reflectionLegsHeavy => 'Schwere Beine';

  @override
  String get reflectionTired => 'Müde';

  @override
  String get reflectionSleptBadly => 'Schlecht geschlafen';

  @override
  String get reflectionPain => 'Etwas tat weh';

  @override
  String get reflectionHeat => 'Zu heiß';

  @override
  String get metricNoReading => 'Kein Wert';

  @override
  String metricGapTitle(String date) {
    return 'Kein Wert für $date';
  }

  @override
  String get metricGapNight =>
      'Für diese Nacht kam nichts an. Trag die Uhr oder den Ring über Nacht und synchronisiere – die Nacht erscheint, sobald eine Quelle sie schickt.';

  @override
  String get metricGapDay =>
      'Für diesen Tag kam noch nichts an. Synchronisiere, um es zu holen; diese Werte misst die Uhr tagsüber.';

  @override
  String metricGapLast(String value, String date) {
    return 'Letzter Wert: $value am $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'Kein Schlaf für $date erfasst';
  }

  @override
  String get coachMessage => 'FjeliaAI-Nachricht';

  @override
  String coachDayTitle(String date) {
    return '$date · Überblick';
  }

  @override
  String get coachDayEmpty =>
      'Für diesen Tag hat FjeliaAI kein Briefing hinterlassen.';

  @override
  String get coachDayKept => 'Briefings bleiben 400 Tage auf diesem Gerät.';

  @override
  String coachDayOverview(int count) {
    return 'Tagesüberblick ($count)';
  }

  @override
  String get coachDayMessages => 'FjeliaAI-Nachrichten am Tag';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro: Steigt dein Stress deutlich oder wird die Energie knapp, gehen die heutigen Werte und die Gesundheitszusammenfassung an Fjelia AI Pro, das eine kurze Nachricht auf Home hinterlässt. Höchstens 3 am Tag, keine Pushes.';

  @override
  String get proBriefing => 'FjeliaAI schreibt das Briefing';

  @override
  String get proBriefingHint =>
      'FjeliaPro: Deine Briefings schreibt Fjelia AI Pro (das kleine Modell) statt Apple Intelligence. Dafür gehen Readiness, Plan und Gesundheitsübersicht an Fjelia AI Pro (Mistral in der EU, OpenAI als Ausweichlösung). Antwortet es nicht, schreibt Apple Intelligence wie bisher.';

  @override
  String get homeSky => 'Wetterhimmel auf Home';

  @override
  String get homeSkyHint =>
      'Ein sanfter Himmel oben auf Home, der dem heutigen Wetter und der Tageszeit folgt.';

  @override
  String get syncComputers => 'Computer';

  @override
  String get syncComputersSubtitle =>
      'Mit Fjelia auf einem Mac oder PC synchronisieren';

  @override
  String get syncComputersFooter =>
      'Dein Computer erhält eine Kopie deiner Aktivitäten, Pläne und Gesundheitsdaten über das lokale Netzwerk und, wenn du es unten erlaubst, über das Internet.';

  @override
  String get syncOverInternet => 'Über das Internet abgleichen';

  @override
  String get syncOverInternetHint =>
      'Ist dein Computer nicht im selben Netzwerk, geht dein Training über das Relay von Fjelia zu ihm, Ende-zu-Ende-verschlüsselt. Fotos und Videos warten auf das lokale Netzwerk.';

  @override
  String get syncViaInternet =>
      'Nicht im selben Netzwerk: Dein Training geht über das Internet zu ihm.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Wird über das Internet gesendet … $countString Änderungen gesendet';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Zuletzt über das Internet gesendet $when · $countString Änderungen';
  }

  @override
  String get syncPairComputer => 'Mit einem Computer koppeln';

  @override
  String get syncScanHint =>
      'Öffne Fjelia auf deinem Computer und wähle „Telefon koppeln“. Scanne dann den angezeigten Code.';

  @override
  String get syncNotAPairingCode => 'Das ist kein Fjelia-Kopplungscode.';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get syncUnpair => 'Entkoppeln';

  @override
  String syncUnpairTitle(String name) {
    return '$name entkoppeln?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name behält die vorhandenen Daten, erhält aber keine Änderungen mehr von diesem Telefon.';
  }

  @override
  String syncInProgress(int count) {
    return 'Synchronisiere … $count Änderungen gesendet';
  }

  @override
  String syncDone(int count) {
    return 'Aktuell · $count Änderungen gesendet';
  }

  @override
  String get syncUnreachable =>
      'Computer nicht erreichbar. Prüfe, ob Fjelia dort geöffnet ist und beide Geräte im selben Netzwerk sind.';

  @override
  String get syncCodeExpired =>
      'Dieser Code ist nicht mehr gültig. Zeige auf dem Computer einen neuen Code an.';

  @override
  String get syncUpdateBoth =>
      'Aktualisiere Fjelia auf beiden Geräten und synchronisiere dann erneut.';

  @override
  String get syncPairAgain =>
      'Der Computer kennt dieses Telefon nicht mehr. Kopple es erneut.';

  @override
  String get syncNoComputers => 'Noch kein Computer gekoppelt.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'Aktuell · $sent gesendet, $received empfangen';
  }

  @override
  String get thresholdSourceLab => 'Labortest';

  @override
  String get gearTitle => 'Ausrüstung';

  @override
  String get gearEmpty =>
      'Füge Schuhe und Räder hinzu, um zu sehen, wie weit sie gelaufen sind und wann du sie ersetzen solltest.';

  @override
  String get gearAdd => 'Ausrüstung hinzufügen';

  @override
  String get gearEdit => 'Ausrüstung bearbeiten';

  @override
  String get gearKindShoes => 'Schuhe';

  @override
  String get gearKindBike => 'Rad';

  @override
  String get gearKindOther => 'Sonstiges';

  @override
  String get gearName => 'Name';

  @override
  String get gearBrand => 'Marke';

  @override
  String get gearStartKm => 'Strecke vor Fjelia (km)';

  @override
  String get gearRetireAt => 'Ersetzen bei (km)';

  @override
  String get gearDefault =>
      'Jeden Lauf oder jede Fahrt dafür zählen, wenn nichts anderes gewählt ist';

  @override
  String get gearRetire => 'Ausmustern';

  @override
  String get gearUseAgain => 'Wieder nutzen';

  @override
  String get gearRetired => 'Ausgemustert';

  @override
  String gearLeft(int km, int limit) {
    return 'Noch $km km von $limit';
  }

  @override
  String gearDue(int limit) {
    return 'Zeit zum Ersetzen: über $limit km';
  }

  @override
  String gearActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktivitäten',
      one: '1 Aktivität',
    );
    return '$_temp0';
  }

  @override
  String get gearNone => 'Keine';

  @override
  String get diaryTitle => 'Tagebuch';

  @override
  String get diaryEmpty =>
      'Notizen zu Aktivitäten, Einheiten und wie sich ein Training angefühlt hat, erscheinen hier an einem Ort.';

  @override
  String get diarySearch => 'Notizen durchsuchen';

  @override
  String get diaryKindActivity => 'Aktivitätsnotiz';

  @override
  String get diaryKindSession => 'Einheitennotiz';

  @override
  String get diaryKindFeeling => 'Wie es sich anfühlte';

  @override
  String get diaryKindCoach => 'Notiz für den Coach';

  @override
  String get diaryKindAbsence => 'Auszeit';

  @override
  String get diaryKindEcg => 'EKG-Notiz';

  @override
  String diaryEffort(int n) {
    return 'Anstrengung $n von 10';
  }

  @override
  String get diaryNoResults => 'Keine Notiz enthält das.';

  @override
  String get labTitle => 'Labortests';

  @override
  String get labEmpty =>
      'Gib einen Laktat-Stufentest ein, um deine aerobe und anaerobe Schwelle zu finden.';

  @override
  String get labEnter => 'Test eingeben';

  @override
  String get labBike => 'Rad';

  @override
  String get labRun => 'Lauf';

  @override
  String get labPower => 'Leistung (W)';

  @override
  String get labPace => 'Tempo (min:s pro km)';

  @override
  String get labHr => 'Herzfrequenz';

  @override
  String get labLactate => 'Laktat (mmol/l)';

  @override
  String get labAddStep => 'Stufe hinzufügen';

  @override
  String get labSave => 'Test speichern';

  @override
  String get labLt1 => 'Aerobe Schwelle (LT1)';

  @override
  String get labLt2 => 'Anaerobe Schwelle (LT2)';

  @override
  String get labUse => 'Als Schwellen verwenden';

  @override
  String get labUsed => 'In deinen Schwellen gespeichert.';

  @override
  String get labDelete => 'Test löschen';

  @override
  String get labTooFew => 'Mindestens drei Stufen sind nötig.';

  @override
  String get labExplain =>
      'LT1 ist, wo das Laktat zuerst 0,5 mmol/l über den Ruhewert steigt; LT2, wo es steil ansteigt. Lockeres Training bleibt unter LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Synchronisiere… $sent von $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Zuletzt synchronisiert $when';
  }

  @override
  String get courseTitle => 'Strecke';

  @override
  String get courseAdd => 'Strecke hinzufügen';

  @override
  String get courseAddHint =>
      'Viele Rennen haben ihre Strecke in der Rennbibliothek, mit Verpflegungsstellen und Zeitlimits. Sonst füge die GPX-Datei des Veranstalters hinzu.';

  @override
  String get courseFromLibrary => 'In der Rennbibliothek suchen';

  @override
  String get courseFromFile => 'GPX-Datei öffnen';

  @override
  String get courseNoLibraryCourse => 'Keine Strecke in der Bibliothek';

  @override
  String get courseNotFetched =>
      'Die Strecke des Veranstalters konnte nicht geladen werden. Versuch es noch einmal oder füge die GPX-Datei selbst hinzu.';

  @override
  String get courseUnreadable => 'In dieser Datei ist keine Strecke.';

  @override
  String get courseNoElevation =>
      'Diese Strecke hat keine Höhen, daher lassen sich ihre Anstiege nicht zeigen. Versuch die Datei des Veranstalters.';

  @override
  String get courseDistance => 'Distanz';

  @override
  String get courseClimb => 'Anstieg';

  @override
  String get courseDescent => 'Abstieg';

  @override
  String get courseEffort => 'Aufwand';

  @override
  String get courseEffortNote => 'km + Anstieg / 100 (ITRA)';

  @override
  String get courseSteep => 'Steile Stellen';

  @override
  String get courseSteepNote => 'steilste 5 % von 100 m';

  @override
  String get courseHighest => 'Höchster Punkt';

  @override
  String get courseClimbs => 'Anstiege';

  @override
  String courseClimbsCount(int count) {
    return '$count ab 50 m';
  }

  @override
  String get courseNoClimbs => 'Kein Anstieg ab 50 m';

  @override
  String get courseGradients => 'Steigungen';

  @override
  String get courseBandSteepDown => 'Steil bergab';

  @override
  String get courseBandDown => 'Bergab';

  @override
  String get courseBandGentlyDown => 'Leicht bergab';

  @override
  String get courseBandFlat => 'Flach';

  @override
  String get courseBandGentlyUp => 'Leicht bergauf';

  @override
  String get courseBandUp => 'Bergauf';

  @override
  String get courseBandSteepUp => 'Steil bergauf';

  @override
  String get coursePlan => 'Dein Rennen';

  @override
  String get coursePlanFrom =>
      'Aus deinen Läufen am Berg der letzten sechs Monate';

  @override
  String get coursePlanNeedsRuns =>
      'Zeichne ein paar Läufe mit Höhe am Berg auf: Deine Zeit auf dieser Strecke wird daraus berechnet.';

  @override
  String get courseFinish => 'Ziel';

  @override
  String get courseArrival => 'Ankunft';

  @override
  String get courseSetStart => 'Start festlegen';

  @override
  String courseStartAt(String time) {
    return 'Start $time';
  }

  @override
  String get courseLegTo => 'Bis';

  @override
  String get courseLeg => 'Abschnitt';

  @override
  String get courseTotal => 'Gesamt';

  @override
  String get courseCutoff => 'Zeitlimit';

  @override
  String courseAhead(String time) {
    return '$time Vorsprung';
  }

  @override
  String courseLate(String time) {
    return '$time zu spät';
  }

  @override
  String get coursePlanNote =>
      'Bewegungszeit in deinem Tempo je Steigung, verlangsamt für die Länge des Rennens, die Dunkelheit und die Hitze, die du angibst, mit deinen Pausen an den Verpflegungsstellen.';

  @override
  String get coursePace => 'Dein Tempo am Berg';

  @override
  String coursePaceNote(String pace) {
    return 'Steigungsbereinigtes Tempo $pace · für Steigungen unter 2 km gilt die Minetti-Formel';
  }

  @override
  String get courseProTeaser =>
      'Deine Zielzeit, die Zeit an jedem Kontrollpunkt und der Vorsprung auf jedes Zeitlimit, aus deinen eigenen Läufen am Berg.';

  @override
  String get courseCheckpoints => 'Kontrollpunkte';

  @override
  String get courseCheckpointAdd => 'Kontrollpunkt hinzufügen';

  @override
  String get courseCheckpointName => 'Name';

  @override
  String get courseCutoffAfterStart => 'Zeitlimit (h:mm nach Start)';

  @override
  String get courseSetStartFirst =>
      'Leg die Startzeit fest, um Zeitlimits einzutragen.';

  @override
  String get courseReplace => 'Strecke ersetzen';

  @override
  String get courseRemove => 'Strecke entfernen';

  @override
  String get courseSearchLibrary => 'Rennname oder Ort';

  @override
  String get courseNoRaceFound =>
      'Kein Rennen gefunden. Versuch den Ort oder füge die GPX-Datei selbst hinzu.';

  @override
  String courseAidStations(int count) {
    return '$count Verpflegungsstellen';
  }

  @override
  String courseRun(String km) {
    return '$km km gelaufen';
  }

  @override
  String get courseRaceDay => 'Renntag';

  @override
  String get courseHigh => 'Erwartete Höchsttemperatur (°C)';

  @override
  String get courseHighNote =>
      'Über 15 °C verlangsamt jedes Grad den Tag um etwa 0,55 % (0,34–0,77 %, Wegelin & Hoffman 2011).';

  @override
  String get courseNight => 'Langsamer im Dunkeln';

  @override
  String get courseNightNote =>
      'Deine eigene Schätzung: wie viel langsamer du mit Stirnlampe läufst.';

  @override
  String get courseStop => 'Minuten an jeder Verpflegungsstelle';

  @override
  String courseInDark(String time) {
    return '$time im Dunkeln';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g Kohlenhydrate, $fluid ml, $sodium mg Natrium pro Stunde';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => 'Bereit für diese Strecke?';

  @override
  String get courseReadinessNote =>
      'Deine Läufe der letzten acht Wochen neben dem, was die Strecke verlangt.';

  @override
  String get courseLongestRun => 'Längster Lauf';

  @override
  String get courseWeekClimb => 'Meiste Höhenmeter in einer Woche';

  @override
  String get courseBiggestClimb => 'Größter Anstieg am Stück';

  @override
  String get courseBiggestDescent => 'Größter Abstieg am Stück';

  @override
  String courseVersus(String you, String course) {
    return '$you · Strecke $course';
  }

  @override
  String get courseResult => 'Geplant und gelaufen';

  @override
  String get courseResultNote =>
      'Jeder Kontrollpunkt beim gleichen Anteil der Uhr-Distanz wie der Strecke.';

  @override
  String courseFaster(String time) {
    return '$time schneller';
  }

  @override
  String courseSlower(String time) {
    return '$time langsamer';
  }

  @override
  String get crewCard => 'Crew-Karte';

  @override
  String get crewCheckpoint => 'Kontrollpunkt';

  @override
  String get crewUpDown => 'Auf / ab';

  @override
  String get crewDue => 'Erwartet';

  @override
  String get crewHandOver => 'Übergabe für den nächsten Abschnitt';

  @override
  String crewStart(String time) {
    return 'Start $time';
  }

  @override
  String crewFinishRange(String time, String from, String to) {
    return 'Ziel $time ($from–$to)';
  }

  @override
  String crewFuel(int carbs, String litres, int sodium) {
    return '$carbs g Kohlenhydrate · $litres l · $sodium mg Natrium';
  }

  @override
  String get crewFooter =>
      'Mit Fjelia aus meinen eigenen Läufen am Berg geplant.';

  @override
  String get messagesTitle => 'Nachrichten';

  @override
  String get messagesEmpty =>
      'Du und dein Coach lernt euch kennen, wenn dieses Handy in der Nähe mit dem Computer des Coachs synchronisiert. Danach könnt ihr euch von überall schreiben.';

  @override
  String get messagesNoThreads => 'Noch keine Nachrichten.';

  @override
  String messagesWriteTo(String name) {
    return '$name schreiben';
  }

  @override
  String get messagesYourName => 'Dein Name';

  @override
  String get messagesYourNameHelp =>
      'Der Name, den dein Coach und deine Gruppe sehen.';

  @override
  String get messagesHint => 'Nachricht';

  @override
  String get messagesSend => 'Senden';

  @override
  String get messagesWaiting => 'wird gesendet, sobald möglich';

  @override
  String get messagesLeaveGroup => 'Gruppe verlassen';

  @override
  String get messagesGone => 'Du bist nicht mehr in dieser Gruppe.';

  @override
  String get messagesYou => 'Du';

  @override
  String messagesStarted(String who, String title) {
    return '$who hat „$title“ gestartet';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who hat $names hinzugefügt';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who hat $names entfernt';
  }

  @override
  String messagesLeft(String who) {
    return '$who hat die Gruppe verlassen';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who hat die Gruppe in „$title“ umbenannt';
  }

  @override
  String get messagesPrivacy =>
      'Auf diesem Handy für jedes Gerät im Gespräch verschlüsselt. Fjelias Server leitet Nachrichten nur weiter und kann sie nicht lesen.';

  @override
  String get messagesRecovery => 'Wiederherstellungscode';

  @override
  String get messagesRecoveryMake => 'Neuen Wiederherstellungscode erstellen';

  @override
  String get messagesRecoveryHelp =>
      'Geht dieses Handy verloren, macht ein neues mit diesem Code als du weiter: dein Coach, deine Gruppen, deine künftigen Nachrichten. Ein neuer Code macht den alten ungültig.';

  @override
  String get messagesRecoveryShown =>
      'Schreib dir diesen Code auf oder bewahre ihn in deinem Passwortmanager auf. Er wird nur jetzt angezeigt.';

  @override
  String get messagesRecoveryUnreachable =>
      'Keine Verbindung zum Server von Fjelia. Versuch es später noch einmal.';

  @override
  String get messagesRestore => 'Ich habe einen Wiederherstellungscode';

  @override
  String get messagesRestoreHint => 'Wiederherstellungscode';

  @override
  String get messagesRestoreWrong =>
      'Dieser Code wurde nicht gefunden oder passt nicht.';

  @override
  String get messagesCopy => 'Kopieren';

  @override
  String get messagesDone => 'Fertig';

  @override
  String get coachingTitle => 'Coaching';

  @override
  String get coachingSubtitle => 'Dein Coach und was er sieht';

  @override
  String get coachingNone =>
      'Noch kein Coach. Wenn dich ein Coach einlädt, öffne seinen Link hier.';

  @override
  String get coachingJoin => 'Einem Coach beitreten';

  @override
  String get coachingJoinHelp =>
      'Füge den Einladungslink ein, den dein Coach dir geschickt hat.';

  @override
  String get coachingNotInvite => 'Das ist keine Fjelia-Coaching-Einladung.';

  @override
  String get coachingOwnInvite => 'Das ist deine eigene Einladung.';

  @override
  String get coachingCoachUnknown =>
      'Die Geräte dieses Coachs sind noch nicht bekannt. Bitte ihn, Fjelia zu öffnen, und versuche es dann erneut.';

  @override
  String get coachingUnreachable =>
      'Fjelias Server ist nicht erreichbar. Versuche es erneut, wenn du online bist.';

  @override
  String coachingConsentTitle(String name) {
    return 'Von $name coachen lassen?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name hat dich eingeladen. Wähle, was $name sehen darf. Du kannst das jederzeit ändern oder das Coaching beenden.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Gesundheit, EKG und Ernährung sind Gesundheitsdaten: Sie erreichen $name nur, wenn du sie einschaltest.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Auf diesem Telefon für die Geräte von $name verschlüsselt. Fjelias Server leitet es nur weiter und kann es nicht lesen.';
  }

  @override
  String coachingConsentCode(String name) {
    return 'Auf dem Bildschirm von $name steht dieser Code. Lies ihn vor, persönlich oder am Telefon:';
  }

  @override
  String get coachingConsentShare => 'Teilen und senden';

  @override
  String get coachingCancel => 'Abbrechen';

  @override
  String get coachingContinue => 'Weiter';

  @override
  String coachingReadCode(String name, String code) {
    return 'Lies $name diesen Code vor: $code. Sobald $name annimmt, sieht $name, was du gewählt hast.';
  }

  @override
  String coachingWaiting(String name) {
    return 'Warte, bis $name annimmt';
  }

  @override
  String coachingSince(String date) {
    return 'Gecoacht seit $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Beendet am $date';
  }

  @override
  String coachingShares(String name) {
    return 'Was $name sieht';
  }

  @override
  String get coachingEnd => 'Coaching beenden';

  @override
  String coachingEndConfirm(String name) {
    return 'Coaching mit $name beenden?';
  }

  @override
  String coachingEndBody(String name) {
    return 'Nichts Neues erreicht $name mehr. Was bereits angekommen ist, bleibt dort.';
  }

  @override
  String get coachingEndAction => 'Beenden';

  @override
  String get coachingScopePlan => 'Plan';

  @override
  String get coachingScopeActivities => 'Aktivitäten';

  @override
  String get coachingScopeHealth => 'Gesundheit';

  @override
  String get coachingScopeEcg => 'EKG';

  @override
  String get coachingScopeNutrition => 'Ernährung';

  @override
  String get coachingScopeAiCoach => 'FjeliaAI-Notizen';

  @override
  String get coachingScopeMedia => 'Fotos und Dateien';

  @override
  String get messagesChoosePhoto => 'Foto wählen';

  @override
  String get messagesRemovePhoto => 'Foto entfernen';

  @override
  String get messagesRelayProblem =>
      'Fjelias Server kann gerade keine Nachrichten weitergeben. Sie warten auf diesem Telefon und gehen von selbst raus, sobald es wieder geht.';

  @override
  String get sessionComments => 'Kommentare mit deinem Coach';

  @override
  String get sessionCommentHint => 'Schreib deinem Coach zu dieser Einheit';

  @override
  String coachingConsentAssistant(String name) {
    return '$name ist Assistenz-Coach: sieht, was du teilst, und kann kommentieren, ändert aber deinen Plan nicht.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Teilen';

  @override
  String get messagesSavePhoto => 'In Fotos sichern';

  @override
  String get messagesPhotoSaved => 'In Fotos gesichert.';

  @override
  String get messagesPhotoNotSaved =>
      'Nicht gesichert. Fjelia braucht eventuell die Erlaubnis, Fotos hinzuzufügen (Einstellungen › Fjelia › Fotos).';

  @override
  String coachingAi(String name) {
    return 'FjeliaAI darf es für $name auswerten';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Deine geteilten Daten gehen dann über Fjelia an einen KI-Anbieter, nur wenn $name FjeliaAI nach dir fragt. Aus, bis du es einschaltest.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name hat deinen Plan geändert';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Neu: $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Verschoben: $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Geändert: $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Gestrichen: $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Verstanden';

  @override
  String get coachPlanReply => 'Antworten';

  @override
  String get notificationChannelMessages => 'Nachrichten';

  @override
  String get relayNotificationPhoto => 'Foto';

  @override
  String get coachingRecoveryNudgeTitle =>
      'Lege einen Wiederherstellungscode an';

  @override
  String get coachingRecoveryNudge =>
      'Geht dieses Handy verloren, bringt der Code deine Coaching-Verbindungen und Unterhaltungen auf ein neues. Niemand sonst kann sie für dich wiederherstellen.';

  @override
  String get coachingNothingSent => 'Noch nichts gesendet';

  @override
  String coachingLastSent(String when) {
    return 'Zuletzt gesendet $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Freigabe geändert $day';
  }

  @override
  String get findCoachAsk => 'Um Coaching bitten';

  @override
  String get findCoachReport => 'Melden';

  @override
  String get findCoachReported => 'Danke, jemand bei Fjelia sieht es sich an.';

  @override
  String get messagesTakePhoto => 'Foto aufnehmen';

  @override
  String get findCoachQualifications => 'Lizenzen & Qualifikationen';

  @override
  String get findCoachQualificationsNote =>
      'Wie der Coach sie angibt; von Fjelia nicht geprüft.';

  @override
  String get directoryOrder =>
      'Reihenfolge: Coaches, die Athleten nehmen, zuerst, dann jeden Tag neu gemischt. Niemand zahlt für einen Platz.';

  @override
  String get coachingMyCoaches => 'Meine Coaches';

  @override
  String get askSend => 'Anfrage senden';

  @override
  String askNoteHint(String name) {
    return 'Ein paar Worte an $name: dein Ziel, deine Erfahrung (optional)';
  }

  @override
  String get askSentTitle => 'Anfrage gesendet';

  @override
  String askSentBody(String name) {
    return '$name hat deine Anfrage jetzt. Du bekommst eine Nachricht, sobald $name zusagt; bis dahin steht $name unter Meine Coaches.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Karte';

  @override
  String get payTransfer => 'Überweisung';

  @override
  String get payInvoice => 'Rechnung';

  @override
  String get payOther => 'Anderes';

  @override
  String coachPayment(String methods) {
    return 'Bezahlung: $methods';
  }

  @override
  String get safePayTitle => 'Sicher bezahlen';

  @override
  String get safePayBody =>
      'Fjelia wickelt kein Geld ab: Du bezahlst deinen Coach direkt. Zahle Monat für Monat, nie große Beträge im Voraus, und nimm am besten eine Zahlung mit Käuferschutz (PayPal Waren und Dienstleistungen, Karte).';

  @override
  String get verifiedBadge => 'Von Fjelia geprüft';

  @override
  String coachingMayChange(String name) {
    return 'Was $name ändern darf';
  }

  @override
  String get coachingWritePlan => 'Einheiten, Wettkämpfe, Abwesenheiten';

  @override
  String get coachingWriteActivities => 'Titel, Sportart, Kraftprotokolle';

  @override
  String get coachingWriteHealth => 'Herzfrequenzzonen und Schwellen';

  @override
  String get addCoach => 'Coach hinzufügen';

  @override
  String get addCoachTile => 'Mit dem Code deines Coaches';

  @override
  String get addCoachHelp =>
      'Dein Coach gibt dir seinen Coach-Code. Gib ihn ein, um zu sehen, wer es ist, und ihn um Coaching zu bitten.';

  @override
  String get addCoachCode => 'Coach-Code';

  @override
  String get addCoachFind => 'Coach finden';

  @override
  String get addCoachNotFound =>
      'Kein Coach hat diesen Code. Prüfe ihn mit deinem Coach.';

  @override
  String get addCoachUnreachable =>
      'Fjelia ist gerade nicht erreichbar. Versuche es später noch einmal.';

  @override
  String get addCoachForCoaches =>
      'Du bist Coach? Fjelia für Mac gibt dir deinen Coach-Code.';

  @override
  String get inviteCoachTitle => 'Dein Coach ist noch nicht bei Fjelia?';

  @override
  String get inviteCoach => 'Coach einladen';

  @override
  String inviteCoachText(String link) {
    return 'Ich trainiere mit Fjelia und möchte, dass du mich damit coachst. Für mich ist es kostenlos, Fjelia nimmt nichts von deinem Honorar, und du siehst meine Trainingsdaten direkt. So funktioniert es: $link';
  }

  @override
  String coachingEndForget(String name) {
    return '$name auch bitten, meine Daten zu löschen';
  }

  @override
  String get bestPowerRide => 'Beste Leistung, Rad';

  @override
  String bestPowerYears(String year, String last) {
    return '$year gegen $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Kritische Leistung $cp W · W′ $wPrime kJ in diesem Jahr';
  }

  @override
  String get addCoachOwnCode =>
      'Das ist dein eigener Coach-Code. Gib ihn deinen Athleten.';

  @override
  String get btwopBleConnection => 'Direkte Bluetooth-Verbindung';

  @override
  String get btwopConnectionTitle =>
      'Bluetooth-Import für WHOOP-Bänder (inoffiziell)';

  @override
  String get btwopBleIntro =>
      'Synchronisiere den gespeicherten Sensorverlauf direkt von deinem WHOOP-Armband. Du brauchst weder ein WHOOP-Konto noch Internet.';

  @override
  String get btwopPairingHint =>
      'Trenne zuerst die WHOOP-App und andere Geräte. Versetze dein Armband in den Kopplungsmodus und halte es in der Nähe. Prüfe bei Problemen die Bluetooth-Berechtigung und alte Kopplungen in den Bluetooth-Einstellungen deines Telefons.';

  @override
  String btwopLastSync(String date) {
    return 'Letzte abgeschlossene Synchronisation: $date';
  }

  @override
  String get btwopDeepData => 'Zusätzliche WHOOP-5-Daten aktivieren';

  @override
  String get btwopDeepDataHint =>
      'Schreibt bei der nächsten Synchronisation dauerhafte Sensoreinstellungen auf das Armband. Ausschalten macht frühere Änderungen nicht rückgängig.';

  @override
  String get btwopSyncNow => 'Jetzt synchronisieren';

  @override
  String get btwopScanning => 'WHOOP wird gesucht…';

  @override
  String get btwopConnecting => 'Verbindung und Kopplung…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Verlauf wird gespeichert. Datenpakete: $frames; Pulswerte: $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Übertragung beendet. Gespeicherte Datenpakete: $frames; Pulswerte: $samples.';
  }

  @override
  String get btwopSyncError =>
      'Synchronisation nicht abgeschlossen. Prüfe Bluetooth, trage das Armband, schließe die WHOOP-App und versuche es erneut. Gespeicherte Blöcke bleiben erhalten; unbestätigter Verlauf wird erneut angefordert.';

  @override
  String btwopBattery(int percent) {
    return 'Akku: $percent%';
  }

  @override
  String get btwopScan => 'WHOOP suchen';

  @override
  String get btwopDataLimits =>
      'Der Puls wird live angezeigt; erkannte Verlaufsdaten erscheinen im Pulsdiagramm. Alle Datenpakete einschließlich RR-Intervallen und Rohsensorwerten bleiben lokal zur späteren Auswertung gespeichert. Schlafphasen, SpO₂ und Erholung werden noch nicht berechnet. Der Rohverlauf bleibt auf diesem Gerät.';

  @override
  String get btwopNoDevices =>
      'Kein WHOOP gefunden. Aktiviere den Kopplungsmodus und versuche es erneut.';

  @override
  String get sleepReference => 'SCHLAFORIENTIERUNG';

  @override
  String get sleepDeviceEstimate => 'GERÄTESCHÄTZUNG';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Automatischer Vergleich aus $nights vorherigen Nächten; kein gemessener persönlicher Schlafbedarf.';
  }

  @override
  String get sleepReferenceDefault =>
      '8 h als Orientierung, solange weniger als 14 Nächte erfasst sind.';

  @override
  String get sleepReferenceCaution =>
      'Eine längere Nacht belegt nach wiederholt kurzem Schlaf keine vollständige Erholung.';

  @override
  String get sleepOwnModel => 'Fjelia-Schlaforientierung';

  @override
  String get sleepModelMissingTime =>
      'Der Schlafbeginn fehlt; es gilt die historische Referenz.';

  @override
  String get sleepModelSparse =>
      'Zu wenig vergleichbare Historie; es gilt die Referenz.';

  @override
  String get sleepModelIncomplete =>
      'Die Schlaf-/Wachhistorie hat Lücken; es gilt die historische Referenz.';

  @override
  String get sleepModelAdjusted =>
      'Experimentelle Anpassung aus deiner Schlaf-/Wachhistorie.';

  @override
  String sleepModelTime(String time) {
    return 'Vergleich für den Schlafbeginn $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Modellspanne: $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Schlaf-/Wachabdeckung in den vorherigen 24 h: $percent %.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Geeignete Kalibrierungsnächte: $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'Die persönliche Kalibrierung ist unvollständig; das Modell nutzt seinen Referenzzustand.';

  @override
  String get sleepModelSourceChanged =>
      'Ein Quellenwechsel hat die persönliche Kalibrierung unterbrochen.';

  @override
  String get sleepModelLimited =>
      'Die Schätzung hat die Modellgrenze erreicht.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short von $count aufgezeichneten Nächten der letzten 7 Tage lagen unter der Referenz.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Geräteschätzung: $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Forschungsarchiv für Hilo-BLE-Frames und Herstellerwerte für Blutdruck und Puls. Eine Aufnahme kann viele Frames umfassen. Ergebnisse bleiben bis zur ausdrücklichen Verknüpfung unzugeordnet. Eine lokale Blutdruckberechnung ist noch nicht verfügbar.';

  @override
  String get hiloArchiveExportJson => 'Vollständiges Archiv exportieren (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'HEX-/BP-/HR-Tabelle exportieren (Markdown)';

  @override
  String get hiloArchiveImportJson =>
      'Archiv oder Aufnahmezuordnungen importieren (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'Diese separate Forschungsdatenbank ist nicht im normalen App-Backup oder Geräte-Sync enthalten. Den vollständigen JSON-Export als Sicherung aufbewahren. Speicherfehler werden hier angezeigt; der produktive Hilo-Sync läuft unverändert weiter.';

  @override
  String get chestStrapReminderTitle => 'Brustgurt anlegen';

  @override
  String get chestStrapReminderBody =>
      'Heute steht ein DFA-α1-Training im Plan. Trage deinen Brustgurt, um RR-Intervalle aufzuzeichnen; optische Handgelenksensoren liefern die benötigten Daten nicht.';

  @override
  String get hiloCalibrationTitle => 'Blutdruckmessung (offline)';

  @override
  String get hiloMeasureNowTitle => 'Blutdruck messen';

  @override
  String get hiloMeasureNowSubtitle =>
      'Manschette und Wearables wählen; drei Runden im Abstand einer Minute, bleibt auf diesem Telefon';

  @override
  String get hiloMeasureReady => 'Bereit zur Messung.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Messung $round von $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Nächste Messung in $seconds s. Sitz still, Arm locker.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Mittelwert $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo ist beschäftigt, vermutlich mit dem Synchronisieren. Neuer Versuch in $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Geräte';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Manschette';

  @override
  String get hiloDeviceNotPaired => 'Nicht gekoppelt';

  @override
  String get hiloDevicesRole =>
      'Der Pod zeichnet die Pulswelle auf, die Manschette misst den Druck. Zusammen legen sie das Niveau der Offline-Schätzung fest.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod und Manschette gemeinsam, bleibt auf diesem Telefon';

  @override
  String get hiloCalibrationRequired =>
      'Kopple zuerst den Pod und die Manschette unter Verbindungen.';

  @override
  String get hiloCalibrationReady => 'Bereit zur Kalibrierung';

  @override
  String get hiloCalibrationPreparing => 'Pod und Manschette werden verbunden…';

  @override
  String get hiloCalibrationQuality => 'Das Signal des Pods wird geprüft…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Nächste Messung in $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Messung $round von 3';
  }

  @override
  String get hiloCalibrationUploading =>
      'Die zusammengehörigen Messungen werden an Hilo gesendet…';

  @override
  String get hiloCalibrationSuccess => 'Hilo hat die Kalibrierung angenommen.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo fordert einen weiteren Schritt an. Öffne die Hilo-App für die Anleitung.';

  @override
  String get hiloCalibrationStopped => 'Messung gestoppt.';

  @override
  String get hiloCalibrationUnavailable =>
      'Kalibrierung ist in dieser Version nicht verfügbar.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'Die Manschette hat ein nicht unterstütztes Messformat gesendet. Kalibriere mit der Hilo-App.';

  @override
  String get hiloCalibrationBusy =>
      'Ein Hilo-Vorgang läuft bereits. Warte, bis er abgeschlossen ist.';

  @override
  String get hiloCalibrationSignal =>
      'Bewegung oder schlechtes Signal erkannt. Prüfe den Sitz, halte dich ruhig und versuche es erneut.';

  @override
  String get hiloCalibrationError =>
      'Die Messung hat nicht geklappt. Prüfe Bluetooth und die Geräte und versuche es erneut.';

  @override
  String get hiloResearchTitle => '24-h-Blutdruckmessung (offline)';

  @override
  String hiloResearchCount(int count) {
    return 'Auf diesem Telefon gespeichert: $count';
  }

  @override
  String get hiloResearchMeasure => 'Jetzt messen';

  @override
  String get hiloResearchSaved => 'Auf diesem Telefon gespeichert.';

  @override
  String get hiloResearchSeries =>
      'Automatisch: 24 Stunden lang jede Stunde eine Messung. Sie läuft auch bei gesperrtem Bildschirm oder in einer anderen App weiter: Solange sie läuft, hält Fjelia eine grobe Standortsitzung offen (blaue Anzeige; keine Position wird verwendet). Lass das Telefon in der Nähe von Pod und Manschette, am besten am Ladegerät.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Misst jede Stunde bis $time';
  }

  @override
  String get hiloResearchSeriesStart => '24-h-Kalibrierung starten';

  @override
  String get hiloResearchSeriesStop => 'Messung beenden';

  @override
  String hiloResearchNext(String time) {
    return 'Nächste Messung: $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done gute Paare, $blocks von 8 Drei-Stunden-Blöcken abgedeckt';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod und Manschette 24 Stunden lang stündlich, bleibt auf diesem Telefon';

  @override
  String hiloAutoNextIn(String time) {
    return 'Nächste Messung in $time';
  }

  @override
  String get hiloAutoOff => 'Nicht gestartet. Starte sie unten.';

  @override
  String hiloStepRecording(int seconds) {
    return 'Der Pod nimmt deinen Puls auf: noch $seconds s. Halte still.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'Messung $round von 3 beginnt in $seconds s. Sitz ruhig, Arm locker.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'Die Messung beginnt in $seconds s. Sitz ruhig, Arm locker.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'Die Manschette pumpt auf, der Pod misst: noch etwa $seconds s. Nicht bewegen, nicht sprechen.';
  }

  @override
  String get hiloStepFinishing =>
      'Gleich fertig: Die Manschette lässt Luft ab…';

  @override
  String get bluetoothDevicesTitle => 'Bluetooth-Geräte';

  @override
  String get bpCuffLegend => 'Manschettenmessung';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messungen',
      one: '$count Messung',
    );
    return 'Manschette $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'Lokal';

  @override
  String get briefingSourceRules => 'Fjelia-Regeln';

  @override
  String get sleepStagesNotMeasured =>
      'Dieses Gerät erfasst, wann du schläfst, nicht deine Schlafphasen.';

  @override
  String get hrvByDeviceTitle => 'Schlaf-HRV nach Gerät';

  @override
  String get hrvByDeviceNote =>
      'Jedes Gerät misst die HRV auf seine Weise, deshalb wird jede Linie nur mit sich selbst verglichen. Der Wert des Armbands ist aus dem Puls am Handgelenk geschätzt.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nächte',
      one: '1 Nacht',
    );
    return '$_temp0';
  }

  @override
  String get bpOfflineLegend => 'Offline-Schätzung';

  @override
  String bpOfflineAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufnahmen',
      one: '$count Aufnahme',
    );
    return 'Offline $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get bpHiloReferenceLegend => 'Hilo (Referenz)';

  @override
  String bpHiloReferenceAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messungen',
      one: '$count Messung',
    );
    return 'Hilo $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get recCameraSpeed => 'Tempo von der iPhone-Kamera';

  @override
  String get recCameraSpeedHelp =>
      'Experimentell: Telefon auf der Konsole, Kamera aufs Band. Tippen, um festzulegen, wo gemessen wird.';

  @override
  String get recCameraMeasuring => 'Kamera misst';

  @override
  String get recCameraFinding => 'Kamera: sucht das Band';

  @override
  String get recCameraLost => 'Kamera: Band nicht im Blick';

  @override
  String get offlineBpCalibrationTitle => 'Offline-Kalibrierung';

  @override
  String get offlineBpCalibrate => 'Kalibrieren';

  @override
  String get offlineBpCheckPushTitle => 'Blutdruck-Kontrolle';

  @override
  String get offlineBpCheckPushBody =>
      'Miss einmal mit Manschette und Pod, um die Offline-Kalibrierung zu prüfen.';

  @override
  String get offlineBpCalibratePushTitle => 'Offline-Kalibrierung abgelaufen';

  @override
  String get offlineBpCalibratePushBody =>
      'Drei Messungen mit Manschette und Pod oder eine 24-h-Messung kalibrieren neu.';

  @override
  String get bpNotWornLegend => 'Nicht getragen';

  @override
  String get bpNoPulseLegend => 'Getragen, kein Puls erkannt';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % niedriger in der Nacht';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'Letztes Mal ($date): $result';
  }

  @override
  String get strengthRestOverTitle => 'Pause vorbei';

  @override
  String strengthRestOverBody(String next) {
    return 'Weiter: $next';
  }

  @override
  String get strengthRestNotify => 'Benachrichtigen, wenn die Pause vorbei ist';

  @override
  String strengthRestTarget(String time) {
    return 'Ziel $time';
  }

  @override
  String get strengthRestLess => '15 s weniger';

  @override
  String get strengthRestMore => '15 s mehr';

  @override
  String strengthRecordNew(String records) {
    return 'Neuer Bestwert: $records';
  }

  @override
  String get strengthRecordHeaviest => 'schwerstes Gewicht';

  @override
  String get strengthRecordOneRm => 'bestes geschätztes 1RM';

  @override
  String get strengthRecordVolume => 'bestes Satzvolumen';

  @override
  String strengthRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bestwerte',
      one: '1 Bestwert',
    );
    return '$_temp0';
  }

  @override
  String get zwiftExport => 'Für Zwift, Incyclist, MyWhoosh exportieren (.zwo)';

  @override
  String get zwiftExportNote =>
      'Eine Datei für die Trainer-App; Leistung als Anteil deiner FTP.';

  @override
  String get ecgZoomIn => 'Vergrößern';

  @override
  String get ecgZoomOut => 'Verkleinern';

  @override
  String get courseWeatherTitle => 'Wetter entlang der Strecke';

  @override
  String get courseWeatherNone =>
      'Noch keine Vorhersage für den Renntag: Sie kommt etwa zwei Wochen vorher.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'Gegenwind $kmh km/h';
  }

  @override
  String courseWeatherTailwind(int kmh) {
    return 'Rückenwind $kmh km/h';
  }

  @override
  String courseWeatherCrosswind(int kmh) {
    return 'Seitenwind $kmh km/h';
  }

  @override
  String get courseWeatherDark => 'dunkel';

  @override
  String get bpNow => 'jetzt';

  @override
  String get bpTileRange => 'Bereich';

  @override
  String get bpTileNight => 'Nacht';

  @override
  String get bpSourceOffline => 'offline';

  @override
  String bpPulse(int bpm) {
    return 'Puls $bpm';
  }

  @override
  String get garminPushActive => 'Aktivitäts-Mitteilungen aktiv';

  @override
  String garminPushLastActivity(String when) {
    return 'letzte Aktivität empfangen $when';
  }

  @override
  String get garminPushSettingUp =>
      'Aktivitäts-Mitteilungen: werden eingerichtet …';

  @override
  String get garminPushWaiting =>
      'Aktivitäts-Mitteilungen: warten auf den nächsten Garmin-Abgleich';

  @override
  String get garminPushNeedsPro => 'Aktivitäts-Mitteilungen brauchen FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Aktivitäts-Mitteilungen: vom Server abgelehnt ($code), neuer Versuch folgt';
  }

  @override
  String get garminPushNoLogin =>
      'Aktivitäts-Mitteilungen: Garmin-Anmeldung fehlt, bitte erneut bei Garmin anmelden';

  @override
  String get garminPushOtherAccount =>
      'Aktivitäts-Mitteilungen: anderes Garmin-Konto, wird neu eingerichtet';

  @override
  String get garminPushUnsupported =>
      'Aktivitäts-Mitteilungen: in dieser Version nicht verfügbar';

  @override
  String get livePublish => 'Live-Aktivität veröffentlichen';

  @override
  String get livePublishHelp =>
      'Aus: Es wird nichts gesendet. An: Andere verfolgen dich auf einer Karte bei races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Position und Strecke gehen alle 300 m raus, mindestens alle 5 Minuten, beim Start, bei Pause und Ziel sofort. Ohne Verbindung warten sie auf dem Handy. Puls und andere Gesundheitsdaten werden nie gesendet.';

  @override
  String get liveTitle => 'Live-Aktivität';

  @override
  String get liveRaceToday => 'Rennen heute';

  @override
  String get liveWithRoute => 'mit Strecke';

  @override
  String get liveOwnActivity => 'Eigene Aktivität';

  @override
  String get liveName => 'Name der Aktivität';

  @override
  String get liveDescription => 'Beschreibung (optional)';

  @override
  String get livePlannedKm => 'Geplante Distanz in km (optional)';

  @override
  String get liveExpectedFinish => 'Erwartete Ankunft (optional)';

  @override
  String get liveAddGpx => 'GPX-Strecke hinzufügen (optional)';

  @override
  String liveGpxAdded(String km) {
    return 'Strecke: $km km';
  }

  @override
  String get liveGpxUnreadable => 'Diese Datei enthält keine Strecke.';

  @override
  String get liveVisibility => 'Wer es sehen kann';

  @override
  String get liveVisibilityPublic => 'Öffentlich';

  @override
  String get liveVisibilityUnlisted => 'Nur mit Link';

  @override
  String get liveVisibilityPrivate => 'Privat';

  @override
  String get liveVisibilityPublicHelp =>
      'Über den Link, auf Rennseiten und in der Liste der Live-Rennen';

  @override
  String get liveVisibilityUnlistedHelp => 'Nur wer den Link hat';

  @override
  String get liveVisibilityPrivateHelp => 'Nur du; der Link zeigt nichts';

  @override
  String get liveStart => 'Veröffentlichen';

  @override
  String get liveConsentTitle => 'Standort veröffentlichen?';

  @override
  String get liveConsentBody =>
      'Während du aufzeichnest, sendet Fjelia deine Position und Strecke mit Anzeigename und Bild an races.fjelia.com. Puls und andere Gesundheitsdaten werden nie gesendet. Du bestimmst, wer es sieht, und kannst es jederzeit beenden, verbergen oder löschen. Ein Konto ist nicht nötig.';

  @override
  String get liveConsentAgree => 'Zustimmen';

  @override
  String get liveDisplayName => 'Anzeigename';

  @override
  String get liveStatusWaiting => 'Startet mit der Aufzeichnung';

  @override
  String get liveStatusSending => 'Wird gesendet…';

  @override
  String liveStatusSynced(String time) {
    return 'Gesendet $time';
  }

  @override
  String liveNextSync(String time) {
    return 'nächste etwa $time';
  }

  @override
  String get liveStatusOffline =>
      'Keine Verbindung. Auf dem Handy gespeichert und später gesendet.';

  @override
  String liveStatusFailed(String error) {
    return 'Nicht gesendet: $error';
  }

  @override
  String get liveShare => 'Link teilen';

  @override
  String get liveStop => 'Veröffentlichen beenden';

  @override
  String get liveStopConfirm =>
      'Die Seite verschwindet sofort für alle. Deine Aufzeichnung läuft weiter.';

  @override
  String get liveProfileTitle => 'Live-Tracking-Profil';

  @override
  String get liveAvatarChoose => 'Bild wählen';

  @override
  String get liveAvatarRemove => 'Bild entfernen';

  @override
  String get liveAvatarHelp =>
      'Ohne Bild werden deine Initialen gezeigt. Bilder werden verkleinert und verlieren Standort- und Kameradaten.';

  @override
  String get liveTrackColor => 'Streckenfarbe';

  @override
  String get liveColorAuto => 'Automatisch';

  @override
  String get liveDefaults => 'Voreinstellungen';

  @override
  String get liveDefaultOn => 'Standardmäßig veröffentlichen';

  @override
  String get liveDefaultOnHelp =>
      'Der Schalter ist an, wenn du eine Outdoor-Aufzeichnung startest.';

  @override
  String get liveDefaultVisibility => 'Sichtbarkeit';

  @override
  String get livePrivacy => 'Privatsphäre';

  @override
  String get liveHideEnds => 'Start und Ziel verbergen';

  @override
  String get liveHideEndsOff => 'Sichtbar';

  @override
  String liveMetres(int m) {
    return '$m m';
  }

  @override
  String get liveRetention => 'Aktivitäten behalten';

  @override
  String liveRetainDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Bis ich sie lösche';

  @override
  String get liveZones => 'Privatsphäre-Zonen';

  @override
  String get liveZonesHelp => 'Nichts innerhalb einer Zone wird je gesendet.';

  @override
  String get liveZoneAddHere => 'Zone um meinen Standort hinzufügen';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m um $place';
  }

  @override
  String get liveNoLocation => 'Dein Standort ist nicht verfügbar.';

  @override
  String get liveOpenList => 'Live-Rennen öffnen';

  @override
  String get liveDeleteAll => 'Alle Live-Daten löschen';

  @override
  String get liveDeleteAllConfirm =>
      'Live-Profil, Bild und alle veröffentlichten Aktivitäten und Strecken bei races.fjelia.com löschen?';

  @override
  String get liveDeleted => 'Gelöscht';

  @override
  String get liveProfileNote =>
      'Ein Fjelia-Konto ist nicht nötig. Das Profil bei races.fjelia.com entsteht mit deiner ersten Veröffentlichung; nur dieses Handy kann es ändern oder löschen.';

  @override
  String get proBenefitLive =>
      'Live-Tracking: andere verfolgen dein Rennen auf einer Karte';

  @override
  String get liveProTeaser =>
      'Mit FjeliaPro verfolgen andere dein Rennen oder deine Tour live auf einer Karte bei races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Verlauf auf dem Armband löschen';

  @override
  String get btwopClearStrapHint =>
      'Für ein gebrauchtes Armband: Fjelia liest den gespeicherten Verlauf einmal aus und bestätigt ihn, ohne etwas zu behalten, sodass das Armband ihn löscht. Halte das Armband in der Nähe, bis es fertig ist.';

  @override
  String get btwopClearStrapConfirm =>
      'Verlauf auf dem Armband löschen? Er lässt sich nicht wiederherstellen.';

  @override
  String get btwopClearOnPair =>
      'Bisherigen Verlauf des Armbands beim Koppeln verwerfen';

  @override
  String btwopClearComplete(int frames) {
    return 'Verlauf auf dem Armband gelöscht; $frames Datenpakete verworfen.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'Verlauf auf dem Armband wird gelöscht; nichts wird gespeichert. Verworfene Datenpakete: $frames.';
  }

  @override
  String get btwopDeleteOlder =>
      'Frühere Armbanddaten auf diesem Telefon löschen…';

  @override
  String get btwopDeleteOlderHint =>
      'Für Daten, die ein gebrauchtes Armband mitgebracht hat: entfernt seine Pulswerte vor diesem Zeitpunkt aus deinen Diagrammen und seinen Rohverlauf auf diesem Telefon. Daten anderer Geräte bleiben.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return 'Daten des Armbands vor $time löschen?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Gelöscht: $count Pulswerte.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (Forschung)';

  @override
  String get bpBtwopUncheckedShow => 'Ungeprüfte Schätzung zeigen';

  @override
  String get bpBtwopUncheckedNote =>
      'Nur Forschung: nicht gespeichert, nicht in Zusammenfassung oder Status, nicht an den Mac.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (ungeprüft)';

  @override
  String get rhrByDeviceTitle => 'Ruhepuls im Schlaf nach Gerät';

  @override
  String get rhrByDeviceNote =>
      'Jedes Gerät misst den Ruhepuls auf seine Weise, deshalb wird jede Linie nur mit sich selbst verglichen.';

  @override
  String get noRhrReadingsInThis => 'Kein Ruhepuls in diesem Zeitraum';

  @override
  String get btwopWhoopWarnTitle =>
      'WHOOP-Nutzer: Verbinde dich nicht wieder mit der WHOOP-App';

  @override
  String get btwopWhoopWarnBody =>
      'Wenn du OpenStrap oder eine andere Open-Source-App nutzt oder später zu einer wechseln möchtest, verbinde dein Band nicht wieder mit der offiziellen WHOOP-App. Sie kann Firmware-Updates automatisch installieren. Deinstalliere oder deaktiviere die WHOOP-App, damit sie dein Band nicht aktualisiert.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Berichte zur WHOOP 5.0 / MG Firmware 50.43.1.0 und 50.43.2.0 beschreiben einen blockierten Datenzugriff. Bluetooth kann sich weiterhin verbinden. OpenStrap kann das von WHOOP signierte Mitgliedschafts-Token nicht ausstellen, das betroffene Bänder entsperrt. Wir arbeiten an einer Lösung, aber es gibt noch keine Abhilfe.';

  @override
  String get otherCuffMeasureNow => 'Jetzt mit deiner Manschette messen';

  @override
  String get otherCuffEnter => 'Wert der Manschette eintragen';

  @override
  String get otherCuffSave => 'Wert speichern';

  @override
  String get otherCuffOptical => 'Optische Daten (braucht Akku)';

  @override
  String get bpMeasureCuff => 'Manschette';

  @override
  String get bpMeasureCuffHilo => 'Hilo-Manschette';

  @override
  String get bpMeasureCuffOther => 'Andere (Wert eintragen)';

  @override
  String get bpMeasureAlong => 'Zusätzlich messen';

  @override
  String get bpMeasureCuffNone => 'Keine';

  @override
  String bpMeasureWith(String device) {
    return 'Jetzt mit $device messen';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Wert von $device holen';
  }

  @override
  String get bpMeasureFetchNone =>
      'Noch kein neuer Wert auf dem Gerät. Messen, dann erneut versuchen.';

  @override
  String get bpBtwopTitle => 'WHOOP-Kalibrierung';

  @override
  String get bpBtwopWaiting => 'Warte auf die Daten des Bands …';

  @override
  String get bpBtwopDone =>
      'Kalibriert und geprüft: Der Blutdruck des Bands wird angezeigt.';

  @override
  String get bpBtwopFlat =>
      'Kalibriert, aber die Schätzung schwankt noch nicht. Messungen an anderen Tagen helfen.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Noch $count Messungen mit Manschette und Band, jede an einem eigenen Tag',
      one: 'Noch 1 Messung mit Manschette und Band, an einem noch nicht gemessenen Tag',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Hilo-Paare: $have von $need. Sie entstehen von selbst, wenn Pod und Band gleichzeitig messen.';
  }

  @override
  String get bpBtwop247 => 'WHOOP rund um die Uhr';

  @override
  String get bpBtwop247Hint =>
      'Tagsüber alle 30 min, nachts alle 60 min, je 2 min; ein gekoppelter Hilo-Pod misst mit.';

  @override
  String bpBtwop247Next(String time) {
    return 'An: nächstes Fenster um $time';
  }

  @override
  String get bpBtwopPreparing =>
      'Optische Daten des Bands werden eingeschaltet …';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'Im Mittel $estimate mmHg daneben in $count Prüfungen; der Mittelwert deiner Manschette allein: $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Geprüft, aber noch nicht näher an der Manschette als ihr Mittelwert allein, deshalb nicht angezeigt. Weitere Messungen helfen.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get hrPickerNoSignal => 'Kein Puls';

  @override
  String get hrPickerEcgNote =>
      'Das EKG braucht den H10: ein anderes Gerät schaltet das EKG aus.';

  @override
  String get backupMediaTitle => 'Fotos und Videos einschließen?';

  @override
  String backupMediaMessage(String size) {
    return 'Deine Fotos und Videos belegen $size. Ohne sie ist das Backup viel kleiner. Auf diesem iPhone wiederhergestellt, bleiben sie erhalten; auf einem neuen Gerät fehlen sie.';
  }

  @override
  String get backupWithMedia => 'Mit Fotos und Videos';

  @override
  String get backupWithoutMedia => 'Ohne Fotos und Videos';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years Jahre jünger als dein Alter';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years Jahre über deinem Alter';
  }

  @override
  String get bioAgeSameAsAge => 'Wie dein Alter';

  @override
  String bioAgeRange(String low, String high) {
    return 'Spanne $low–$high Jahre';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change Jahre in 4 Wochen';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Fitnessalter nach VO₂max: $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return '$years Jahre jünger';
  }

  @override
  String bioAgeOlderShort(String years) {
    return '$years Jahre älter';
  }

  @override
  String get calendarAge => 'Kalenderalter';

  @override
  String get ageYearsUnit => 'Jahre';

  @override
  String proposalMoveLine(String title, String day) {
    return '$title → $day';
  }

  @override
  String proposalSwapInLine(String title) {
    return 'Heute stattdessen: $title';
  }

  @override
  String get revisionMoved => 'Verschoben';

  @override
  String get bpCuffShort => 'Manschette';

  @override
  String loadWeekN(String week) {
    return 'Woche $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Woche $week, Tag $day von 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where: noch keine Aktivität erfasst.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where: $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount bisher';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where: $amount, etwa wie an denselben Tagen der Vorwoche.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where: $amount, etwa wie in der Vorwoche.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent mehr als an denselben Tagen der Vorwoche.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent mehr als in der Vorwoche.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent weniger als an denselben Tagen der Vorwoche.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent weniger als in der Vorwoche.';
  }

  @override
  String get loadPoints => 'Pkt.';

  @override
  String loadRemainingToMax(String amount) {
    return 'noch $amount bis zum empfohlenen Maximum';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount über dem empfohlenen Maximum';
  }

  @override
  String get loadLimitLegend => '10-%-Grenze';

  @override
  String get loadThisWeekSoFar => 'diese Woche (bisher)';

  @override
  String get loadSelectedWeek => 'gewählte Woche';

  @override
  String get loadSoFarParen => '(bisher)';

  @override
  String get a11yRising => 'steigend';

  @override
  String get a11yFalling => 'fallend';

  @override
  String get a11ySteady => 'gleichbleibend';

  @override
  String get a11yOpenDetails => 'Öffnet Details';

  @override
  String get briefingLocal => 'Lokal';

  @override
  String get briefingLocalHint =>
      'Auf diesem Gerät: nichts verlässt das iPhone, keine Tokens.';

  @override
  String get briefingCloud => 'Cloud';

  @override
  String get briefingCloudHint =>
      'Fjelia AI schreibt es (mit FjeliaPro das Pro-Modell). Dafür gehen Readiness, Plan und Gesundheitsübersicht an Fjelia AI; antwortet es nicht, schreibt das Gerät.';

  @override
  String get workoutsToWatch => 'Workouts auf die Uhr';

  @override
  String get workoutAutoSend => 'Plan automatisch senden';

  @override
  String workoutAutoSendHint(String names) {
    return 'Neue und synchronisierte Einheiten gehen von selbst an $names. Aus: Du sendest ein Workout, wenn du es willst; eines, das schon auf der Uhr ist, wird bei Änderungen weiter aktualisiert.';
  }

  @override
  String get workoutSendWeek => 'Nächste 7 Tage jetzt senden';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Workouts gesendet',
      one: '1 Workout gesendet',
      zero: 'Nichts Neues zu senden',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'Hauttemperatur, Ruhepuls und Atemfrequenz sind gemeinsam gestiegen.';

  @override
  String get blOne => 'Ein Wert liegt außerhalb deines Normalbereichs.';

  @override
  String get blOneClearly =>
      'Ein Wert liegt deutlich außerhalb deines Normalbereichs.';

  @override
  String get blTwo => 'Zwei Werte liegen außerhalb deines Normalbereichs.';

  @override
  String get blTwoClearly =>
      'Zwei Werte liegen deutlich außerhalb deines Normalbereichs.';

  @override
  String get blCombination => 'Zwei Werte weichen gleichzeitig leicht ab.';

  @override
  String get blTrend =>
      'Ein Wert entfernt sich seit einer Woche von deinem Normalbereich.';

  @override
  String get blTrendTwo =>
      'Zwei Werte entfernen sich seit einer Woche von deinem Normalbereich.';

  @override
  String get blMissed => 'Die geplante Einheit heute ist ausgefallen.';

  @override
  String get blHarder => 'Heute war deutlich härter als geplant.';

  @override
  String blMarkerRange(
    String marker,
    String value,
    String unit,
    String low,
    String high,
  ) {
    return '$marker $value $unit (normal $low–$high)';
  }

  @override
  String blMarkerUsual(String marker, String value, String unit, String usual) {
    return '$marker $value $unit (sonst $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker im 7-Tage-Mittel $value $unit (sonst $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Geplant war: $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Absolviert: $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'Heute: $sessions';
  }

  @override
  String get blTodayRest => 'Heute: Ruhetag laut Plan';

  @override
  String get blTodayNothing => 'Heute: nichts mehr geplant';

  @override
  String blTodayAway(String kind) {
    return 'Heute: $kind, kein Training';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'Heute: $done statt $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'Heute: $sessions erledigt';
  }

  @override
  String blTomorrow(String sessions) {
    return 'Morgen: $sessions';
  }

  @override
  String get blTomorrowRest => 'Morgen: Ruhetag';

  @override
  String get blTomorrowNothing => 'Morgen: nichts geplant';

  @override
  String blTomorrowAway(String kind) {
    return 'Morgen: $kind, kein Training';
  }

  @override
  String get blHrv => 'HRV';

  @override
  String get blRhr => 'Ruhepuls';

  @override
  String get blSleep => 'Schlaf';

  @override
  String get blResp => 'Atemfrequenz';

  @override
  String get blSkinTemp => 'Hauttemperatur';

  @override
  String get blSpo2 => 'Blutsauerstoff';

  @override
  String get blStress => 'Stress gestern';

  @override
  String get blSystolic => 'Blutdruck';

  @override
  String get blTipIllness =>
      'Ruh dich gut aus, trink genug und achte auf Halsschmerzen oder Fieber.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Geh heute Abend etwa $minutes min früher ins Bett.';
  }

  @override
  String get blTipRefuel =>
      'Iss in den nächsten Stunden Kohlenhydrate und Eiweiß.';

  @override
  String get blTipNoCatchUp => 'Nachholen ist nicht nötig.';

  @override
  String get blTipSleepRoutine => 'Geh zur gewohnten Zeit ins Bett.';

  @override
  String get blTipListenToBody => 'Achte heute darauf, wie du dich fühlst.';

  @override
  String get blTipCalmDay =>
      'Plane heute Pausen ein und iss und trink ausreichend.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/h im Schnitt';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace im Schnitt';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace im Schnitt, $flat im Flachen';
  }

  @override
  String txExample(String value) {
    return 'z. B. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'z. B. $value (freiwillig)';
  }

  @override
  String get txGoalATime => 'Eine Zeit';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return '$activities Aktivitäten · $sessions geplante Einheiten · $workouts eingeplante Trainings';
  }

  @override
  String get txSingleSession => '1 — Eine Einheit';

  @override
  String get txDoubleDay => '2 — Doppeltag möglich';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Deine letzten 12 Wochen: im Schnitt $average h, stärkste Woche $peak h.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours h liegen weit darüber; der Plan baut auf dem auf, was du machst, und bleibt darunter.';
  }

  @override
  String get txGenerating => 'Trainings werden erstellt …';

  @override
  String get txRebuildSchedule =>
      'Künftige Trainings ersetzen und mit deinem aktuellen Wochenplan neu aufbauen?';

  @override
  String txRebuildGoal(String goal) {
    return 'Künftige Trainings ersetzen und mit deinem aktuellen Wochenplan auf $goal hin neu aufbauen?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return 'Künftige Trainings ersetzen und mit deinem aktuellen Wochenplan auf $goal und deine weiteren Ziele ($count) hin neu aufbauen?';
  }

  @override
  String get txRecoveryEasy => 'Regeneration / Locker';

  @override
  String get txDeleteChatQ => 'Chat löschen?';

  @override
  String get txDeleteChatBody =>
      'Dieser Chat und seine Nachrichten werden nur auf diesem Gerät gelöscht.';

  @override
  String get txDeleteChat => 'Chat löschen';

  @override
  String get txArchiveChat => 'Chat archivieren';

  @override
  String get txRestoreChat => 'Chat zurückholen';

  @override
  String get txArchive => 'Archiv';

  @override
  String txGoalFaster(String percent) {
    return 'Ziel $percent % schneller';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day gehört $event. Wähle einen anderen Tag.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day ist ein Ruhetag in deinem Plan.';
  }

  @override
  String txDayHas(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einheiten',
      one: '1 Einheit',
    );
    return '$day hat schon $_temp0.';
  }

  @override
  String get txStepOnScale =>
      'Stell dich auf deine RENPHO-Waage und bleib stehen, bis der Wert erscheint.';

  @override
  String get txBpRange => 'Blutdruck: Minimum, Maximum und Durchschnitt';

  @override
  String get txDailyLoad => 'Tagesbelastung';

  @override
  String get txWeekHours => 'Stunden diese Woche';

  @override
  String get txPrevWeekHours => 'Stunden letzte Woche';

  @override
  String get txWeekKm => 'Strecke diese Woche (km)';

  @override
  String get txPrevWeekKm => 'Strecke letzte Woche (km)';

  @override
  String get txActiveRecovery => 'Aktive Erholung';

  @override
  String txHistorySince(String date) {
    return 'Verlauf seit $date';
  }

  @override
  String get txBuildingBaseline => 'Grundlage wird noch aufgebaut';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'Meine Trainingsbelastung liegt diese Woche bei $current Punkten$change, letzte Woche waren es $previous. $question, und welche Einheiten haben dazu geführt?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent % gegenüber demselben Zeitpunkt letzte Woche';
  }

  @override
  String get tx5MinMax => '5 Minuten maximal';

  @override
  String get tx5MinTitle => '5-MIN-MAXIMALTEST — VO2MAX-TEMPO';

  @override
  String get txLowDrift =>
      'Eine geringe Drift zeigt, dass dieses gleichmäßige Tempo an oder unter deiner aeroben Schwelle liegt.';

  @override
  String get txLt2Pace => 'LT2-Tempo';

  @override
  String txDaysAvg(String days) {
    return '$days-Tage-Schnitt';
  }

  @override
  String txWholeNumber(String what) {
    return '$what muss eine ganze Zahl sein.';
  }

  @override
  String get txRecent => 'Zuletzt genutzt';

  @override
  String get txTrendAfterTwo =>
      'Ein Verlauf erscheint nach zwei erfassten Einheiten mit dieser Übung, diesem Gerät und dieser Lastart.';

  @override
  String txSetsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätze geschafft',
      one: '1 Satz geschafft',
    );
    return '$_temp0';
  }

  @override
  String txTopLoad(String load) {
    return 'höchste Last $load';
  }

  @override
  String txWarmups(String count) {
    return '$count zum Aufwärmen';
  }

  @override
  String get txDetailsUnaffected =>
      'Die Angaben zum Training oben sind davon nicht betroffen.';

  @override
  String get txActivityUnaffected =>
      'Die Aktivität selbst ist davon nicht betroffen.';

  @override
  String txReps(String reps) {
    return '$reps Wdh.';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps Wdh. bekannt ($count Sätze unbekannt)';
  }

  @override
  String txTimedWork(String time) {
    return '$time Übungen auf Zeit';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Pause im Schnitt $time ($count erfasst)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Verglichen mit „$plan“, nach dem Training ausgewählt.';
  }

  @override
  String get txASavedWorkout => 'einem gespeicherten Training';

  @override
  String get txAdded => 'Hinzugefügt';

  @override
  String txPlanSummary(String exercises, String sets) {
    return '$exercises Übungen · $sets Arbeitssätze';
  }

  @override
  String txSetsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätze sind',
      one: '1 Satz ist',
    );
    return '$_temp0 nicht erfasst. Das bleibt so; durch das Beenden gilt nichts davon als geschafft.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return '$done von $total Sätzen erfasst';
  }

  @override
  String txTarget(String value) {
    return 'Ziel $value';
  }

  @override
  String txPerSide(String reps) {
    return '$reps/Seite';
  }

  @override
  String txEach(String load) {
    return 'je $load';
  }

  @override
  String txBetweenExercises(String time) {
    return '$time zwischen den Übungen';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time zwischen den Runden';
  }

  @override
  String txRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden',
      one: '1 Runde',
    );
    return '$_temp0';
  }

  @override
  String txLastTime(String result) {
    return 'Letztes Mal: $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'älter als $weeks Wochen';
  }

  @override
  String get txSignInCoros =>
      'Melde dich mit deinem Coros-Konto an, um nächtliche HRV, Ruhepuls, VO₂max und Schlafphasen zu übernehmen.';

  @override
  String get txPairHiloIntro =>
      'Verbinde dein Hilo-/Aktiia-Armband über Bluetooth, um die Blutdruck-Rohdaten direkt vom Pod zu übernehmen.';

  @override
  String get txPairH10Intro =>
      'Miss mit deinem Polar-H10-Brustgurt die HRV vor und nach dem Training, zusätzlich zur nächtlichen HRV.';

  @override
  String get txPairRenphoIntro =>
      'Verbinde deine RENPHO-Waage über Bluetooth, um Gewicht und Körperzusammensetzung direkt von der Waage zu übernehmen.';

  @override
  String get txSignInGarmin =>
      'Melde dich mit deinem Garmin-Connect-Konto an, um HRV, Schlaf und Aktivitäten zu übernehmen.';

  @override
  String get txGarminMfa =>
      'Garmin verlangt eine Bestätigung in zwei Schritten. Den Code findest du in der Garmin-Connect-App oder in deinen E-Mails.';

  @override
  String get txSignInSuunto =>
      'Melde dich mit deinem Suunto-Konto an, um Schlaf, Erholung, HRV und Aktivitäten zu übernehmen.';

  @override
  String get txSignInHealth =>
      'Verbinde Apple Health, um Schlaf, Herzfrequenz, HRV, Schritte und SpO₂ automatisch zu übernehmen.';

  @override
  String get txSignInPolar =>
      'Melde dich mit deinem Polar-Flow-Konto an, um Schlafphasen, nächtliche HRV, Ruhepuls und Trainings zu übernehmen.';

  @override
  String get txSignInRenpho =>
      'Melde dich mit deinem Renpho-Konto an, um Gewicht und Körperzusammensetzung zu übernehmen.';

  @override
  String get txSignInHilo =>
      'Melde dich mit deinem Hilo-Konto an, um laufende Blutdruckwerte zu übernehmen.';

  @override
  String get txSleepStages => 'Schlafphasen';

  @override
  String get txSleepStagesList => 'Tief, REM, leicht, wach';

  @override
  String get txDailySteps => 'Schritte pro Tag';

  @override
  String get txSpo2Breathing => 'SpO₂ & Atmung';

  @override
  String get txSpo2BreathingSub => 'Blutsauerstoff & Atemfrequenz';

  @override
  String get txBodyTemp => 'Körpertemperatur';

  @override
  String get txSkinTempDelta => 'Abweichung der Hauttemperatur in der Nacht';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · $humidity % Luftfeuchtigkeit · $wind km/h Wind. $surface · Anstieg $ascent m · Höhe $altitude m.';
  }

  @override
  String get txGCarbs => 'g Kohlenhydrate';

  @override
  String get txMgSodium => 'mg Natrium';

  @override
  String get txMgCaffeine => 'mg Koffein';

  @override
  String get txGProtein => 'g Eiweiß';

  @override
  String get txAllPhases => 'Alle Phasen';

  @override
  String txSavedPlan(String rate) {
    return 'gespeicherter Plan $rate g/h';
  }

  @override
  String get txEditLabelValues => 'Werte vom Etikett eintragen';

  @override
  String get txGelCarbs => 'Kohlenhydrate in deinem Gel, g / Portion';

  @override
  String get txBottleSize => 'Größe der Flasche, ml';

  @override
  String get txDrinkCarbs =>
      'Kohlenhydrate im Getränk, g / volle Flasche (0 für Wasser)';

  @override
  String get txSweatRate =>
      'Gemessener Schweiß, ml/h bei vergleichbaren Bedingungen';

  @override
  String get txSweatSodium => 'Gemessenes Natrium im Schweiß, mg/l';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes Minuten nach dem Ende des Trainings';
  }

  @override
  String get txHideDetails => 'Details ausblenden';

  @override
  String get txDetails => 'Details';

  @override
  String txAssociation(String how) {
    return 'Zuordnung: $how';
  }

  @override
  String get txAssocAuto => 'automatisch gefunden';

  @override
  String get txAssocByYou => 'von dir festgelegt';

  @override
  String get txAssocOneSide => 'nur eine Messung';

  @override
  String get txAssocUnclear => 'unklar (Trainings überschneiden sich)';

  @override
  String get txAssocNone => 'keine';

  @override
  String get txNotAssigned => 'nicht zugeordnet';

  @override
  String txTimeAfter(String time) {
    return '+$time danach';
  }

  @override
  String get txFromPlanSession => 'aus deiner geplanten Einheit';

  @override
  String get tx14Days => '14 TAGE';

  @override
  String txReadingsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messungen hinzugefügt',
      one: '1 Messung hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String txWrittenToHealth(String count) {
    return '$count in Apple Health geschrieben';
  }

  @override
  String txReadingsRange(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messungen',
      one: '1 Messung',
    );
    return '$_temp0, $from bis $to';
  }

  @override
  String txNewStored(String added, String stored) {
    return '$added neu, $stored schon gespeichert';
  }

  @override
  String txSkippedImplausible(String count) {
    return '$count ausgelassen (unplausibel)';
  }

  @override
  String get txWeekView => 'Wochenansicht';

  @override
  String get txListView => 'Listenansicht';

  @override
  String txSamples(String count) {
    return '$count Messpunkte';
  }

  @override
  String get recAutoLap => 'Automatische Runden';

  @override
  String recAutoLapHelp(String km) {
    return 'Alle $km km eine neue Runde. Zum Ändern antippen.';
  }

  @override
  String get recAutoLapOff =>
      'Nach einer festen Strecke beginnt eine neue Runde.';

  @override
  String get recSpoken => 'Zeiten ansagen';

  @override
  String get recSpokenRun =>
      'Zeit, Tempo und Puls nach jedem Kilometer, auch bei gesperrtem Handy.';

  @override
  String get recSpokenRide =>
      'Zeit, Geschwindigkeit und Puls alle 5 km, auch bei gesperrtem Handy.';

  @override
  String sayKilometres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kilometer',
      one: '1 Kilometer',
    );
    return '$_temp0';
  }

  @override
  String sayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String sayMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String saySeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String sayTime(String time) {
    return 'Zeit: $time';
  }

  @override
  String sayLastKilometre(String time) {
    return 'Letzter Kilometer: $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return 'Letzte $km Kilometer: $speed Kilometer pro Stunde';
  }

  @override
  String sayHeartRate(String bpm) {
    return 'Puls: $bpm';
  }

  @override
  String sayMetres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Meter',
      one: '1 Meter',
    );
    return '$_temp0';
  }

  @override
  String sayHeartRateRange(String low, String high) {
    return 'Puls $low bis $high';
  }

  @override
  String sayWattRange(String low, String high) {
    return '$low bis $high Watt';
  }

  @override
  String sayPaceRange(String low, String high) {
    return 'Tempo von $low bis $high';
  }

  @override
  String sayZone(String zone) {
    return 'Zone $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'In $seconds Sekunden: $step';
  }

  @override
  String get recSpokenPlan => 'Jeder Abschnitt mit Ziel und jeder Kilometer.';

  @override
  String get recPlanWithout => 'Ohne Plan aufzeichnen';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Übung $exercise von $total';
  }

  @override
  String gymGoal(String target) {
    return 'Ziel: $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Satz $set starten';
  }

  @override
  String gymSetDone(String set) {
    return 'Satz $set fertig';
  }

  @override
  String gymWhatDone(String set) {
    return 'Satz $set: Was hast du geschafft?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Satz $set auslassen';
  }

  @override
  String get gymClockWaits => 'Die Zeit läuft ab deinem ersten Satz';

  @override
  String get gymCorrectDuration => 'Dauer korrigieren';

  @override
  String gymCorrectDurationHint(String time) {
    return 'Das Training endete um $time Uhr. Das bleibt so, nur der Beginn verschiebt sich.';
  }

  @override
  String get gymMinutes => 'Minuten';

  @override
  String get gymMinutesRange => 'Gib 1 bis 600 Minuten ein.';

  @override
  String vo2maxWatch(String value) {
    return 'Uhr $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia berechnet den Wert selbst aus Puls und Tempo von $count gleichmäßigen Läufen der letzten vier Monate. Wahrscheinlicher Bereich: $low–$high. Verwendeter Maximalpuls: $hr bpm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia berechnet den Wert selbst aus Puls und gemessener Leistung von $count gleichmäßigen Fahrten der letzten vier Monate. Wahrscheinlicher Bereich: $low–$high. Verwendeter Maximalpuls: $hr bpm.';
  }

  @override
  String get vo2maxFromWatch =>
      'Dieser Wert kommt von deiner Uhr. Fjelia berechnet einen eigenen, sobald fünf gleichmäßige Einheiten mit Puls vorliegen, beim Radfahren auch mit Leistungsmesser.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aus deinem Training, $count Einheiten',
      one: 'Aus deinem Training, $count Einheit',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Wahrscheinlich $low–$high bpm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'Der Puls ist bei diesem Lauf um $drift % gedriftet: Er lag über LT1. Der Test braucht einen Lauf mit weniger als 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'Dieser Lauf war zu locker, um LT1 zu zeigen. Nach deinem Training liegt sie bei $low–$high bpm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'Erst $devices in Ruhe, dann die Manschette: Sie drückt den Arm ab und würde das Signal stören.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP nimmt deinen Puls auf: noch $seconds s. Halte still.';
  }

  @override
  String get bpMeasureCuffAfter =>
      'Danach kommt die Manschette. Starte sie noch nicht.';

  @override
  String get bpMeasureCuffRunning =>
      'Die Manschette misst. Nicht bewegen, nicht sprechen.';

  @override
  String get bpMeasureCuffFailed =>
      'Die Manschette hat keinen Wert geliefert. Schalte sie ein, halte sie in der Nähe und versuche es erneut.';

  @override
  String get bpMeasurePodConnecting => 'Pod wird verbunden…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms: keine rechtzeitige Antwort, die Verbindung war zu schwach. Fjelia versucht es beim nächsten Sync erneut.';
  }
}
