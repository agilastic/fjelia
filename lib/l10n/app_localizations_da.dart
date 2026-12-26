// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'Så Free AI fortsat fungerer pålideligt for alle, sender vi et tilfældigt installations-id. Det hjælper os med at opdage usædvanlig brug og blokere anmodninger, der misbruger tjenesten. Id\'et indeholder hverken dit navn eller kontooplysninger.';

  @override
  String freeAiDescription(String host) {
    return 'Gratis AI-chat og opsummeringer via $host. Ingen separat konto eller API-nøgle er nødvendig. Efter din bekræftelse sendes beskeder og en opsummering af helbred og træning til tjenesten.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI er ikke tilgængelig i denne version. Vælg en anden udbyder.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'En opsummering af dine helbreds- og træningsdata sendes til $name. Dette engangssamtykke gælder også fremtidige cloudbaserede AI-udbydere, du vælger til briefinger.';
  }

  @override
  String get language => 'Sprog';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get settings => 'Indstillinger';

  @override
  String get profile => 'Profil';

  @override
  String get training => 'Træning';

  @override
  String get weatherLocation => 'Vejr og placering';

  @override
  String get display => 'Visning';

  @override
  String get connections => 'Forbindelser';

  @override
  String get aiAndMore => 'AI og mere';

  @override
  String get system => 'System';

  @override
  String get runSetupAgain => 'Kør opsætningen igen';

  @override
  String get runSetupAgainSubtitle => 'Konti, løbsmål og træningsplan';

  @override
  String get back => 'Tilbage';

  @override
  String get close => 'Luk';

  @override
  String get dataExport => 'Dataeksport';

  @override
  String get dataExportSubtitle => 'CSV-eksport, sikkerhedskopi og gendannelse';

  @override
  String get developer => 'Udvikler';

  @override
  String get developerSubtitle => 'Fejlfindingstilstand, diagnostik';

  @override
  String get debug => 'Fejlfinding';

  @override
  String get debugMode => 'Fejlfindingstilstand';

  @override
  String get debugModeSubtitle => 'Viser fanen DEBUG';

  @override
  String get support => 'Support';

  @override
  String get reportBug => 'Rapportér en fejl';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'Aktivér FjeliaAI';

  @override
  String get onDeviceAiOrCloud => 'AI på enheden eller cloududbyder';

  @override
  String get provider => 'Udbyder';

  @override
  String get model => 'Model';

  @override
  String get chatAndAiBriefingsUse =>
      'Chat og AI-briefinger bruger Apple Intelligence på denne enhed. Ingen API-nøgle nødvendig. Hvis modellen ikke er tilgængelig, viser briefingerne et resumé uden AI.';

  @override
  String get briefing => 'Briefing';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Brug Apple Intelligence til briefinger';

  @override
  String get useOnDeviceAiFor =>
      'Brug AI på enheden til briefinger, og behold den valgte udbyder til chat.';

  @override
  String get healthDataSharing => 'Deling af sundhedsdata';

  @override
  String get askOncePerChatSession => 'Spørg én gang pr. chatsession';

  @override
  String get otherwiseAskBeforeEveryCloud =>
      'Ellers spørg før hver cloudbesked';

  @override
  String get reportABug => 'Rapportér en fejl';

  @override
  String get weatherData => 'Vejrdata';

  @override
  String get openSourceLibraries => 'Open source-biblioteker';

  @override
  String get license => 'Licens';

  @override
  String get licenses => 'Licenser';

  @override
  String get apiKey => 'API-nøgle';

  @override
  String get saveApiKey => 'Gem API-nøgle';

  @override
  String get feedbackBugReport => 'Feedback og fejlrapport';

  @override
  String get reportSentThankYou => 'Rapport sendt. Tak!';

  @override
  String get weReadEveryMessageIf =>
      'Vi læser alle beskeder. Hvis du har angivet din e-mail, kan du få et svar.';

  @override
  String get done => 'Færdig';

  @override
  String get shareAnIdeaSuggestAn =>
      'Del en idé, foreslå en forbedring, eller fortæl, hvad der skete, og hvad du forventede.';

  @override
  String get whatHappenedAndWhatDid => 'Hvad skete der, og hvad forventede du?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Udelad adgangskoder, API-nøgler og personlige sundhedsmålinger.';

  @override
  String get includeDiagnostics => 'Inkludér diagnostik';

  @override
  String get optionalLogsMayContainAccount =>
      'Valgfrit. Logfiler kan indeholde konto- eller sundhedsoplysninger. Gennemgå dem nedenfor, før du sender.';

  @override
  String get diagnosticsPreview => 'FORHÅNDSVISNING AF DIAGNOSTIK';

  @override
  String get sendingSharesYourEmailSubject =>
      'Ved afsendelse deles din e-mail, emne, besked og valgt diagnostik med Fjelia-support på www.fjelia.com.';

  @override
  String get copyReport => 'Kopiér rapport';

  @override
  String get shareReport => 'Del rapport';

  @override
  String get appleHealth => 'Apple Sundhed';

  @override
  String get connectedServices => 'Tilsluttede tjenester';

  @override
  String get hiloBloodPressureBle => 'Hilo blodtryk (BLE)';

  @override
  String get writeHeartDataToApple => 'Skriv hjertedata til Apple Sundhed';

  @override
  String get writeWeightDataToApple => 'Skriv vægtdata til Apple Sundhed';

  @override
  String get renphoScaleBle => 'Renpho-vægt (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (HRV-bælte, BLE)';

  @override
  String get dataSourcePriority => 'Prioritet for datakilder';

  @override
  String get whenMultipleSourcesProvideThe =>
      'Når flere kilder leverer samme måling, vinder den højeste kilde. Træk for at ændre rækkefølgen.';

  @override
  String get resetToDefault => 'Nulstil til standard';

  @override
  String get disconnect => 'Afbryd forbindelsen';

  @override
  String get healthPage => 'Sundhedsside';

  @override
  String get loadPage => 'Belastningsside';

  @override
  String get healthMonitor => 'Sundhedsmonitor';

  @override
  String get hrZones => 'Pulszoner';

  @override
  String get t30MinTtAvailableSync =>
      '30-min TT tilgængelig – synkronisér pulszoner';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SYNK';

  @override
  String get autoadjust => 'AUTOJUSTÉR';

  @override
  String zoneI(Object i) {
    return 'Zone $i';
  }

  @override
  String get hrZones2 => 'PULSZONER';

  @override
  String ageRound(Object round) {
    return 'alder $round';
  }

  @override
  String get basics => 'Grundoplysninger';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Opdatér taljemålet månedligt – bruges til at estimere visceralt fedt.';

  @override
  String get alcohol => 'Alkohol';

  @override
  String get t1Drink033L => '1 drink ≈ 0,33 l øl / 0,2 l vin / 4 cl spiritus';

  @override
  String get clinicalLabsOptional => 'Laboratorieværdier (valgfrit)';

  @override
  String get glycemic => 'Blodsukker';

  @override
  String get optimalForLongevity48 =>
      'Optimalt for lang levetid: 4,8–5,4 % · Prædiabetes: 5,7–6,4 %';

  @override
  String get lipids => 'Lipider';

  @override
  String get apobReplacesLdlWhenBoth =>
      'ApoB erstatter LDL, når begge er indtastet.';

  @override
  String get inflammationKidney => 'Inflammation og nyrer';

  @override
  String get changesAreSavedAutomatically => 'Ændringer gemmes automatisk';

  @override
  String get optionalTotalClimbingForThis =>
      'Valgfri samlet stigning for dette løb.';

  @override
  String get moreAboutThisEvent => 'Mere om dette arrangement';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return 'Distance på $distanceKm km?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return 'Behold $distanceKm km';
  }

  @override
  String useLikelyKm(Object likely) {
    return 'Brug $likely km';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'Denne sikkerhedskopi indeholder ingen kalenderaktiviteter.';

  @override
  String get activities => 'Aktiviteter';

  @override
  String get exportActivitiesCsv => 'Eksportér aktiviteter som CSV';

  @override
  String get backupRestore => 'Sikkerhedskopi og gendannelse';

  @override
  String get backup => 'Sikkerhedskopi';

  @override
  String get restoreFromBackup => 'Gendan fra sikkerhedskopi';

  @override
  String get backupRestoredRestartTheApp =>
      'Sikkerhedskopi gendannet. Genstart appen for at indlæse alle indstillinger.';

  @override
  String get raceGoals => 'Løbsmål';

  @override
  String get casualGoalTitle => 'Uden løb';

  @override
  String get casualGoalHint =>
      'Intet løb planlagt? Fjelia planlægger alligevel ud fra dit niveau. Uden tidligere træning starter planen med et roligt pas på 25 minutter.';

  @override
  String get casualFun => 'Sjov';

  @override
  String get casualFunHint =>
      'Rolige pas i dine sportsgrene, for glæden ved at bevæge dig.';

  @override
  String get casualFitness => 'Form';

  @override
  String get casualFitnessHint => 'Byg roligt op med ét hårdere pas om ugen.';

  @override
  String get casualNone => 'Intet';

  @override
  String get casualGoalAfterRace => 'Gælder, når der ikke er et løbsmål.';

  @override
  String get yourActivities => 'Dine aktiviteter';

  @override
  String get usedByAiCoachAnd =>
      'Bruges af FjeliaAI og træningsplanen. Sportsgrene i planen er markeret med ✦.';

  @override
  String get calendarWeekStart => 'Ugestart i kalenderen';

  @override
  String get trainingSecGoals => 'Mål og sportsgrene';

  @override
  String get trainingSecGoalsHint => 'Løbsmål og dine sportsgrene';

  @override
  String get trainingSecSchedule => 'Uge og tider';

  @override
  String get trainingSecScheduleHint =>
      'Ugestart, hvile- og styrkedage, træningstider, timer';

  @override
  String get trainingSecDetails => 'Styrke og ernæring';

  @override
  String get trainingSecDetailsHint => 'Vægtenhed og energi';

  @override
  String get trainingSecReminders => 'Påmindelser og varme';

  @override
  String get trainingSecRemindersHint => 'Mistede pas og varmetilvænning';

  @override
  String get trainingSecPlanHint => 'Generér eller slet planlagte pas';

  @override
  String get planDefaultView => 'Standardvisning for planen';

  @override
  String get weeklySchedule => 'Ugeplan';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek træningsdage',
      one: '$trainingDaysPerWeek træningsdag',
    );
    return '$_temp0 · tryk for at skifte mellem Træning / Hvile / Styrke';
  }

  @override
  String get updatePlanToThisSchedule => 'Opdatér planen til denne ugeplan';

  @override
  String get updateStrengthSessions => 'Opdatér styrkesessionerne';

  @override
  String get sessionsPerDay => 'Sessioner pr. dag';

  @override
  String get canYouFitTwoWorkouts => 'Kan du nå to træninger på én dag?';

  @override
  String get strengthLoadUnit => 'Enhed for styrkebelastning';

  @override
  String get weightsThemselvesAreSetIn =>
      'Selve vægtene indstilles i hver træning og huskes fra din historik.';

  @override
  String get hoursAvailableWeek => 'Tilgængelige timer / uge';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek t / uge';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek t';
  }

  @override
  String get heatAcclimation => 'Varmetilvænning';

  @override
  String get showHeatAcclimation => 'Vis varmetilvænning';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'Vejret vurderes for et valgfrit sted.';

  @override
  String get trainingPlan => 'Træningsplan';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Gendan erstatter fremtidige sessioner og genopbygger planen fra i dag med de aktuelle indstillinger.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$value kommende træninger oprettet',
      one: '$value kommende træning oprettet',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Oprettelsen mislykkedes. Tjek dit løbsmål, og prøv igen.';

  @override
  String get deleteAllWorkouts => 'Slet alle træninger';

  @override
  String get changesAreSavedAutomatically2 => '✓ Ændringer gemmes automatisk';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommende træninger oprettet',
      one: '$count kommende træning oprettet',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin => 'Importér løbsmål fra Garmin';

  @override
  String get addRaceGoal => 'Tilføj løbsmål';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Prioritet $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Mål deles med FjeliaAI. Prioritet A, B og C afgør, hvordan planen vægter dine løb mod hinanden.';

  @override
  String get deletingWorkouts => 'Sletter træninger';

  @override
  String get cityOrTown => 'By eller stad';

  @override
  String get eGHannoverOrPalma => 'fx Hannover eller Palma';

  @override
  String get noCitiesFoundTryA => 'Ingen byer fundet. Prøv en by i nærheden.';

  @override
  String get chooseTheLocationForThe =>
      'Vælg stedet til planens vejrudsigt, radar og varmetilvænning. Vejret virker også, når varmetilvænning er slået fra.';

  @override
  String get none => 'Ingen';

  @override
  String get disableLocalWeatherAndLocation =>
      'Deaktivér lokalt vejr og positionsforespørgsler';

  @override
  String get currentLocation => 'Nuværende placering';

  @override
  String get followYourDeviceLocation => 'Følg enhedens placering';

  @override
  String get fixedLocation => 'Fast placering';

  @override
  String get chooseACityOrEnter => 'Vælg en by, eller indtast koordinater';

  @override
  String get chooseCity => 'Vælg by';

  @override
  String get coordinates => 'Koordinater';

  @override
  String get latitude => 'Breddegrad';

  @override
  String get longitude => 'Længdegrad';

  @override
  String get saveLocation => 'Gem placering';

  @override
  String get refreshCurrentLocation => 'Opdatér nuværende placering';

  @override
  String get citySearchOpenMeteoGeonames => 'Bysøgning: Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'Bynavne: © OpenStreetMap';

  @override
  String get energy => 'ENERGI';

  @override
  String get currentEnergy => 'NUVÆRENDE ENERGI';

  @override
  String get dailyTimeline => 'DAGSFORLØB';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Energi';

  @override
  String get noData => 'Ingen data';

  @override
  String get bloodPressureInsights => 'BLODTRYKSANALYSE';

  @override
  String get sys => ' Sys';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod => 'Forrige blodtryksperiode';

  @override
  String get nextBloodPressurePeriod => 'Næste blodtryksperiode';

  @override
  String get nightDipping => 'Natligt fald';

  @override
  String get noMeasurementsInThisPeriod => 'Ingen målinger i denne periode';

  @override
  String get fullscreenBloodPressureChart => 'Blodtryksdiagram i fuld skærm';

  @override
  String get barsMinMaxLineDots =>
      'Søjler: min–maks · prikker: gennemsnit · tryk for detaljer';

  @override
  String get noMeasurements => 'Ingen målinger';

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
      other: '$length målinger',
      one: '$length måling',
    );
    return '$_temp0 · gennemsnit / min–maks';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'BLODTRYK · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Luk blodtryksdiagrammet i fuld skærm';

  @override
  String get chooseScale => 'Vælg vægt';

  @override
  String get noScalesFoundStepOn =>
      'Ingen vægte fundet. Stil dig på vægten, og prøv igen.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO gemt:';

  @override
  String get renphoScaleBle2 => 'RENPHO-vægt (BLE)';

  @override
  String get changeMeasurementType => 'Skift målingstype';

  @override
  String get addMeasurement => 'Tilføj måling';

  @override
  String get whatAreYouMeasuring => 'Hvad måler du?';

  @override
  String get chooseAnotherMeasurement => 'Vælg en anden måling';

  @override
  String get saveMeasurement => 'Gem måling';

  @override
  String get skip => 'Spring over';

  @override
  String get connectHiloService => 'Tilslut Hilo-tjenesten';

  @override
  String get connectHilo => 'Tilslut Hilo';

  @override
  String get connectCoros => 'Tilslut Coros';

  @override
  String get europe => 'Europa';

  @override
  String get unitedStates => 'USA';

  @override
  String get asia => 'Asien';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · blodtryk';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, standard, Hilo-manchet';

  @override
  String get onbIndoorTile => 'Bluetooth · Concept2, romaskiner, cykler';

  @override
  String get cloudCuffData => 'Cloud · manchetdata';

  @override
  String get apiSync => 'API-synkronisering';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · HRV-bælte';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'Systemets sundhedsdata';

  @override
  String get cloudScaleHistory => 'Cloud · vægthistorik';

  @override
  String get bluetoothWeightBody => 'Bluetooth · vægt og krop';

  @override
  String get connectYourDevices => 'Tilslut dine enheder';

  @override
  String get continueLabel => 'Fortsæt';

  @override
  String get connectGarmin => 'Tilslut Garmin';

  @override
  String get connectAppleHealth => 'Tilslut Apple Sundhed';

  @override
  String get dataSynced => 'DATA SYNKRONISERET';

  @override
  String get pairHiloPod => 'Par Hilo Pod';

  @override
  String get chooseStrap => 'Vælg bælte';

  @override
  String namePaired(Object name) {
    return '$name er parret.';
  }

  @override
  String get pairPolarH10 => 'Par Polar H10';

  @override
  String get forget => 'Glem';

  @override
  String get sendWorkoutToPolar => 'Send træning til Polar';

  @override
  String get connectPolar => 'Tilslut Polar';

  @override
  String get signInWithPolarFlow => 'Log ind med Polar Flow';

  @override
  String get syncsSleepStagesHrvResting =>
      'Synkroniserer søvnfaser · HRV · hvilepuls · træninger · skridt';

  @override
  String savedForV(Object v) {
    return 'Gemt for $v';
  }

  @override
  String get remove => 'Fjern';

  @override
  String get polarEMail => 'Polar-e-mail';

  @override
  String get polarPassword => 'Polar-adgangskode';

  @override
  String get pairRenphoScale => 'Par RENPHO-vægt';

  @override
  String get connectRenpho => 'Tilslut Renpho';

  @override
  String get connectSuunto => 'Tilslut Suunto';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS sendt til $trim';
  }

  @override
  String get resendSms => 'Send SMS igen';

  @override
  String get retryLoadingPreferences => 'Prøv at indlæse indstillingerne igen';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'UGENTLIG TRÆNINGSTID · $toStringAsFixed t';
  }

  @override
  String get tapADayToCycle =>
      'Tryk på en dag for at skifte mellem Træning / Hvile / Styrke.';

  @override
  String get wipeAllData => 'Slet alle data';

  @override
  String get wipeAllDataSubtitle =>
      'Alt på denne enhed, som efter en ny installation';

  @override
  String get wipeTitle => 'Slet alle data?';

  @override
  String get wipeMessage =>
      'Dette sletter alt, hvad Fjelia gemmer på denne enhed: aktiviteter, planer, sundhedsværdier, fotos og videoer, indstillinger og logins. Det kan ikke fortrydes. Lav en sikkerhedskopi først, hvis du vil beholde dine data.';

  @override
  String get wipeMakeBackup => 'Lav sikkerhedskopi';

  @override
  String get wipeContinue => 'Fortsæt';

  @override
  String get wipeSureTitle => 'Vil du virkelig slette alt?';

  @override
  String get wipeSureMessage =>
      'Fjelia starter derefter som efter en ny installation. Apple Health og de tilsluttede tjenester beholder deres egne data; downloadede AI-modeller bliver.';

  @override
  String get wipeConfirm => 'Slet alt';

  @override
  String get wipeRunning => 'Sletter alle data…';

  @override
  String get wipeRecordingActive => 'Stop optagelsen først.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport: to forskellige zonesæt';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia havde gemt dine zoner to steder, og de er forskellige. Hvilke er rigtige? Dit valg gælder fra starten af de nuværende zoner.';

  @override
  String get hrZoneConflictHistory => 'Zonehistorik';

  @override
  String get hrZoneConflictSettings => 'Tidligere indstillinger';

  @override
  String get hrZoneConflictEstimate => 'Skøn (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Tjek dine zoner';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Målt med zonerne fra $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Målt med dine første zoner';

  @override
  String get zoneSourceManual => 'sat af dig';

  @override
  String get zoneSourceDevice => 'fra dit ur';

  @override
  String get zoneSourceLt1 => 'LT1-test';

  @override
  String get zoneSourceLt2 => 'LT2-test';

  @override
  String get zoneSourceLt2Bike => 'cykeltærskel';

  @override
  String get zoneSourceDerived => 'fra dine løbezoner';

  @override
  String get zoneSourceEstimate => 'skøn (Karvonen)';

  @override
  String get zoneSourceResolved => 'dit valg';

  @override
  String get zoneSourceInitial => 'første zoner';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport: Dine zoner ligger over 10 slag fra skønnet ($zones). Tjek dem?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Dine cykelzoner ligger over dine løbezoner. Normalt er de ca. 5 slag lavere. Tjek dem?';

  @override
  String get hrZoneUseEstimate => 'Brug skønnet';

  @override
  String get zoneChangeStart => 'Skift startdato';

  @override
  String get hrZoneNoticeTitle => 'Dine pulszoner er ændret';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source): $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone fra $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'Pulszoner';

  @override
  String get hrZoneNoticeSetting => 'Giv besked, når mine zoner ændres';

  @override
  String get hrZoneNoticeSettingHint =>
      'Når dit ur ændrer dine pulszoner. Højst én gang om dagen.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport: nye pulszoner siden $date';
  }

  @override
  String get doubleDayOk => 'Dobbeltdag ok';

  @override
  String get doubleDayNeedsHours => 'Dobbeltdage kræver mindst 5 t om ugen.';

  @override
  String get birthYearOptional => 'Fødselsår (valgfrit)';

  @override
  String get addAnother => 'Tilføj en til';

  @override
  String get knowYourBodyTrainSmarter => 'Kend din krop.\nTræn smartere.';

  @override
  String get allYourHealthDevicesOne =>
      'Alle dine sundhedsenheder. Ét intelligent overblik.';

  @override
  String get areYouReadyToTrain => 'Er du klar til at træne i dag?';

  @override
  String get hrvRecoveryScoreRestingHr => 'HRV · Restitutionsscore · Hvilepuls';

  @override
  String get didYouActuallyRecoverLast => 'Fik du virkelig restitueret i nat?';

  @override
  String get sleepStagesDeepSleepSpo => 'Søvnfaser · Dyb søvn · SpO₂';

  @override
  String get isYourBloodPressureUnder => 'Er dit blodtryk under kontrol?';

  @override
  String get continuousBpNightDippingTrends =>
      'Kontinuerligt blodtryk · Natligt fald · Tendenser';

  @override
  String get howHardDidYouPush => 'Hvor hårdt pressede du dig i denne uge?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Træningsbelastning · TRIMP · Strain-score';

  @override
  String get isYourBodyCompositionImproving =>
      'Forbedres din kropssammensætning?';

  @override
  String get weightBodyFatMuscleMass => 'Vægt · Kropsfedt · Muskelmasse';

  @override
  String get getStarted => 'Kom i gang';

  @override
  String get yourDataStaysOnYour => 'Dine data. Du vælger, hvad du deler.';

  @override
  String get bodyScale => 'Kropsvægt';

  @override
  String get bodyComposition => 'Kropssammensætning';

  @override
  String get sleep => 'SØVN';

  @override
  String get sleepPerformance => 'SØVNPRÆSTATION';

  @override
  String get sleepHistory => 'Søvnhistorik';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String lessLabel(Object label) {
    return 'Mindre $label';
  }

  @override
  String moreLabel(Object label) {
    return 'Mere $label';
  }

  @override
  String get gymMode => 'Fitnessmodus';

  @override
  String get finishWorkout => 'Afslut træning';

  @override
  String get workoutActions => 'Træningshandlinger';

  @override
  String get discardWorkout => 'Kassér træning';

  @override
  String get allSetsRecorded => 'Alle sæt registreret';

  @override
  String get reviewSets => 'Gennemse sæt';

  @override
  String get rest => 'HVILE';

  @override
  String plannedResttarget(Object restTarget) {
    return 'Planlagt $restTarget';
  }

  @override
  String get seconds => 'Sekunder';

  @override
  String get everySetIsSavedAs =>
      'Hvert sæt gemmes undervejs. Luk skærmen når som helst, og fortsæt fra den planlagte træning.';

  @override
  String get cancel => 'Annuller';

  @override
  String get unofficialTitle => 'Uofficiel forbindelse';

  @override
  String unofficialAccountBody(String service) {
    return '$service tilbydes eller understøttes ikke af producenten: Fjelia logger ind, som producentens egen app gør. Forbindelsen kan holde op med at virke når som helst, og brugen kan stride mod ${service}s vilkår. Brug den kun med din egen konto. Dine loginoplysninger bliver på denne enhed.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia læser $service direkte via Bluetooth uden producentens app, konto eller servere. Det tilbydes eller understøttes ikke af producenten. Det kan holde op med at virke når som helst, og brugen kan stride mod producentens vilkår. Brug det kun med din egen enhed.';
  }

  @override
  String get unofficialAccept => 'Forstået';

  @override
  String get apply => 'Anvend';

  @override
  String get effortScale => 'Anstrengelsesskala';

  @override
  String get setType => 'Sættype';

  @override
  String get reps => 'Gentagelser';

  @override
  String get range => 'Interval';

  @override
  String get time => 'Tid';

  @override
  String get t45Or100 => '45 eller 1:00';

  @override
  String get blankWhenNotSet => 'Tomt, hvis ikke angivet';

  @override
  String get redBand => 'Rødt bånd';

  @override
  String get t90Or130 => '90 eller 1:30';

  @override
  String get blankWhenUnknown => 'Tomt, hvis ukendt';

  @override
  String get usePlannedLoad => 'Brug planlagt belastning';

  @override
  String get blankWhenNotMeasured => 'Tomt, hvis ikke målt';

  @override
  String get exercise => 'Øvelse';

  @override
  String get changingTheLoadConventionStarts =>
      'Hvis du ændrer belastningskonventionen, startes en separat historik for denne øvelse.';

  @override
  String get barbellMachine => 'Stang, maskine …';

  @override
  String get load => 'Belastning';

  @override
  String get loadRefersTo => 'Belastning refererer til';

  @override
  String get t2ForAPair => '2 for et par';

  @override
  String get repetitions => 'Gentagelser';

  @override
  String get availablePlatesOrDumbbells =>
      'Tilgængelige skiver eller håndvægte';

  @override
  String get rememberForThisEquipment => 'Husk til dette udstyr';

  @override
  String get findOrNameAnExercise => 'Find eller navngiv en øvelse';

  @override
  String createTrim(Object trim) {
    return 'Opret “$trim”';
  }

  @override
  String get customExercise => 'Egen øvelse';

  @override
  String get smallestLoadStep => 'Mindste belastningstrin';

  @override
  String whatRemoved(Object what) {
    return '$what fjernet';
  }

  @override
  String get undo => 'Fortryd';

  @override
  String get retry => 'Prøv igen';

  @override
  String get performance => 'Præstation';

  @override
  String get addExercise => 'Tilføj øvelse';

  @override
  String get finishLog => 'Afslut log';

  @override
  String get keepAsDraft => 'Behold som kladde';

  @override
  String actionsForName(Object name) {
    return 'Handlinger for $name';
  }

  @override
  String get editExercise => 'Redigér øvelse';

  @override
  String get moveUp => 'Flyt op';

  @override
  String get moveDown => 'Flyt ned';

  @override
  String get addSet => 'Tilføj sæt';

  @override
  String get removeLastSet => 'Fjern sidste sæt';

  @override
  String get saveAsTemplate => 'Gem som skabelon';

  @override
  String savedTitleAsATemplate(Object title) {
    return '“$title” gemt som skabelon. Denne træning er uændret, indtil du gemmer den.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Sæt $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · Alle arbejdssæt';
  }

  @override
  String labelRest(Object label) {
    return '$label hvile';
  }

  @override
  String get secondsOrMSs => 'Sekunder eller m:ss';

  @override
  String get applyToAllSets => 'Anvend på alle sæt';

  @override
  String get duplicate => 'Duplikér';

  @override
  String get supersetWithNext => 'Superset med næste';

  @override
  String get circuitWithNext => 'Cirkel med næste';

  @override
  String actionsForSetN(Object n) {
    return 'Handlinger for sæt $n';
  }

  @override
  String get editSet => 'Redigér sæt';

  @override
  String get duplicateSet => 'Duplikér sæt';

  @override
  String get removeSet => 'Fjern sæt';

  @override
  String labelActions(Object label) {
    return '$label-handlinger';
  }

  @override
  String get editRests => 'Redigér pauser';

  @override
  String get ungroup => 'Opdel gruppering';

  @override
  String get editExercises => 'Redigér øvelser';

  @override
  String get unsavedChanges => 'Ikke-gemte ændringer';

  @override
  String couldNotSaveError(Object error) {
    return 'Kunne ikke gemme: $error';
  }

  @override
  String get history => 'Historik';

  @override
  String get exercises => 'Øvelser';

  @override
  String get noExercisesArePlannedFor =>
      'Der er endnu ikke planlagt øvelser til denne træning. Noterne ovenfor beskriver den.';

  @override
  String get addExercises => 'Tilføj øvelser';

  @override
  String get fromTheBuiltInTemplate =>
      'Fra den indbyggede skabelon. Belastningerne indstiller du selv; historik vises, når du har logget en træning.';

  @override
  String get shareExerciseList => 'Del øvelsesliste';

  @override
  String get noSavedStrengthTemplatesYet =>
      'Ingen gemte styrkeskabeloner endnu. Gem først en fra en planlagt træning.';

  @override
  String get compareWith => 'Sammenlign med';

  @override
  String estimated1rmUnit(Object unit) {
    return 'Estimeret 1RM $unit';
  }

  @override
  String get plannedNotRecorded => 'Planlagt, ikke registreret';

  @override
  String get notes => 'Noter';

  @override
  String get editPerformance => 'Redigér præstation';

  @override
  String get compareWithASavedWorkout => 'Sammenlign med en gemt træning';

  @override
  String get sessions => 'Sessioner';

  @override
  String get radarUnavailableRetry => 'Radar utilgængelig · Prøv igen';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Vejrdata fra RainViewer';

  @override
  String get openstreetmapContributors => '© OpenStreetMap-bidragydere';

  @override
  String get weather => 'Vejr';

  @override
  String get weatherUnavailableRetry => 'Vejr utilgængeligt · Prøv igen';

  @override
  String get chooseAFixedLocationIn =>
      'Vælg en fast placering i indstillingerne for Vejr og placering, eller tillad adgang til placering for lokalt vejr.';

  @override
  String get locationSettings => 'Placeringsindstillinger';

  @override
  String get retryLocation => 'Prøv placering igen';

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
    return 'Våd temp. $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Forrige prognosedag';

  @override
  String get nextForecastDay => 'Næste prognosedag';

  @override
  String daysDayForecast(Object days) {
    return '$days-dages prognose';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'Denne udbyder leverer i øjeblikket $days af $days2 prognosedage.';
  }

  @override
  String get now => 'Nu';

  @override
  String get sunriseSunset => 'Solopgang / solnedgang';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Brug';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Øvelsesdetaljer blev ikke leveret af denne aktivitetskilde.';

  @override
  String get logFromPlan => 'Log fra plan';

  @override
  String get addExerciseDetails => 'Tilføj øvelsesdetaljer';

  @override
  String get loadSuggestion => 'Belastningsforslag';

  @override
  String get applyToThisWorkout => 'Anvend på denne træning';

  @override
  String get keepCurrentLoad => 'Behold nuværende belastning';

  @override
  String get setLoadStep => 'Angiv belastningstrin';

  @override
  String get viewSupportingSets => 'Se understøttende sæt';

  @override
  String get supportingSets => 'Understøttende sæt';

  @override
  String get noRecordedSessionsYet => 'Ingen registrerede sessioner endnu.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return 'Demonstration af $name. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'Ingen vægte fundet. Stil dig på vægten, og prøv igen.';

  @override
  String get scalePaired => 'Vægt parret';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Parret – klar til at måle';

  @override
  String get chooseHiloCuff => 'Vælg Hilo-manchet';

  @override
  String get noCuffFoundWakeYour =>
      'Ingen manchet fundet. Væk din manchet, og søg igen.';

  @override
  String get hiloCuffAktiiaC => 'Hilo-manchet (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia => 'Blodtryk efter behov via BLE';

  @override
  String get selectHiloPodWristband => 'Vælg Hilo Pod (armbånd)';

  @override
  String get rescan => 'Søg igen';

  @override
  String get noDevicesFoundTapTo =>
      'Ingen enheder fundet. Tryk på ↻ for at søge igen.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · Spot-HRV';

  @override
  String get aSeparateHrvReadingBefore =>
      'En separat HRV-måling før eller efter træning. Disse målinger erstatter ikke Garmins HRV om natten og ændrer ikke din parathedsscore.';

  @override
  String get wearTheStrapWithMoist =>
      'Tag båndet på med fugtede elektroder. Hold dig stille, og træk vejret normalt. Brug samme kropsposition og optagelseslængde til sammenligninger. Efter træning: noter, hvor længe du hvilede først.';

  @override
  String get measurement => 'Måling';

  @override
  String get posture => 'Kropsposition';

  @override
  String get recordingLengthPlus1Min =>
      'Optagelseslængde · plus 1 min hvile før optagelse';

  @override
  String get t2Minutes => '2 minutter';

  @override
  String get t5Minutes => '5 minutter';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minutter siden træningen sluttede (valgfrit)';

  @override
  String get sessionOrNotesOptional => 'Session eller noter (valgfrit)';

  @override
  String connectName(Object name) {
    return 'Tilslut $name';
  }

  @override
  String get findPolarH10 => 'Find Polar H10';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Forbundet: $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'Venter på puls og RR-intervaller. Tjek bæltets kontakt.';

  @override
  String get startMeasurement => 'Start måling';

  @override
  String get cancelMeasurement => 'Annuller måling';

  @override
  String get spotHrvRmssd => 'Spot-HRV · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length brugbare intervaller · $toStringAsFixed % dækning';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD: $lnRmssd · Rå RMSSD: $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'Signalkvaliteten er for lav til at gemme. Gentag målingen med god kontakt til bæltet. Mindst 95 % brugbare intervaller og 90 % dækning kræves.';

  @override
  String get savedToSpotHrvHistory => 'Gemt i Spot-HRV-historikken.';

  @override
  String get newMeasurement => 'Ny måling';

  @override
  String get signalScreeningExcludesPoorContact =>
      'Signalfiltreringen udelukker dårlig kontakt, RR uden for 250–2500 ms og intervaller mere end 25 % fra den lokale median. Huller udfyldes ikke. Dette er ikke en medicinsk test og ingen selvstændig parathedsscore.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'Historik · $label · $label2 · $duration min';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Kun målinger med samme kontekst, kropsposition og varighed vises sammen.';

  @override
  String get noMatchingMeasurementsYet => 'Ingen tilsvarende målinger endnu.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'Eksportér RR-intervaller (CSV)';

  @override
  String get deleteMeasurement => 'Slet måling';

  @override
  String get remindMeToMeasureHrv => 'Påmind mig om at måle HRV efter træning';

  @override
  String get appleHealthIsNoLonger =>
      'Apple Sundhed er ikke længere tilgængelig';

  @override
  String get later => 'Senere';

  @override
  String get reconnect => 'Tilslut igen';

  @override
  String get gripStrength => 'Grebstyrke';

  @override
  String get leftKg => 'Venstre (kg)';

  @override
  String get rightKg => 'Højre (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'V $leftKg · H $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Notifikationer er slået fra. Du kan stadig måle fra din træning.';

  @override
  String get noRemindersFrom2200 => 'Ingen påmindelser fra 22:00 til 07:00';

  @override
  String get aReminderThatWouldFall =>
      'En påmindelse, der ville falde i dette tidsrum, springes over og flyttes ikke til morgenen.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Påmindelser kommer lydløst i notifikationslisten.';

  @override
  String get noForecastForThisDay => 'Ingen prognose for denne dag';

  @override
  String get fullscreen => 'Fuld skærm';

  @override
  String source(Object source) {
    return '● $source';
  }

  @override
  String get temperatureC => '● Temperatur °C';

  @override
  String get rainMm => '▥ Regn mm';

  @override
  String get uvIndex => '— UV-indeks';

  @override
  String get closeFullscreenWeatherChart => 'Luk vejrdiagrammet i fuld skærm';

  @override
  String get sleepStages => 'SØVNFASER';

  @override
  String get noStageTimelineForThis => 'Ingen faseoversigt for denne nat.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Kun eksempler: tjek og indtast værdierne fra produktetiketten pr. portion. Lad ukendte næringsstoffer stå tomme; indtast kun 0, hvis værdien er kendt.';

  @override
  String get nutritionStrategy => 'Ernæringsstrategi';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'Der blev ikke gemt nogen ernæringsstrategi før træningen.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g kulhydrater/t · $fluid ml/t · $sodium mg natrium/t';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Prognosen er opdateret – gennemgå eller genberegn den gemte strategi.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Strategi gemt $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'I alt under: $totalCarbs g kulhydrater · $totalFluid ml · $totalSodium mg natrium';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Hvert 20. minut: ca. $carbs g kulhydrater og $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Pakkemængderne omfatter hele beholdere; du behøver ikke indtage det hele.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Træningen er ændret – gennemgå eller genberegn den gemte strategi.';

  @override
  String get conditionsAndFeedingPlan => 'Forhold og ernæringsplan';

  @override
  String get editStrategy => 'Redigér strategi';

  @override
  String get recalculate => 'Genberegn';

  @override
  String get actualNutrition => 'Faktisk ernæring';

  @override
  String get someProductValuesAreUnknown =>
      'Nogle produktværdier er ukendte; totalerne er ufuldstændige.';

  @override
  String get logFoodAndFluids => 'Log mad og væske';

  @override
  String get recordWhatYouActuallyHad =>
      'Registrer, hvad du faktisk indtog. Planlagt indtag kopieres ikke til denne log.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Forløbne minutter inkl. stop (valgfrit)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Registreret varighed: $activity min';
  }

  @override
  String get compareWithSavedStrategy => 'Sammenlign med gemt strategi';

  @override
  String get useMatchedSessionIfAvailable =>
      'Brug den matchende session, hvis den findes';

  @override
  String get noPlanComparison => 'Ingen sammenligning med planen';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable => 'Tilknyttet strategi er utilgængelig';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Fjern indtag';

  @override
  String get addFoodOrDrink => 'Tilføj mad eller drikke';

  @override
  String get iHadNoIntake => 'Jeg indtog ingenting';

  @override
  String get giGutComfort => 'Mavekomfort';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'Hvad virkede / symptomer / adgangsproblemer';

  @override
  String get saveDraft => 'Gem kladde';

  @override
  String get skipLoggingThisActivity =>
      'Spring logning af denne aktivitet over';

  @override
  String get nutritionAndFluids => 'Ernæring og væske';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Produkter, tolerance og målte sveddtab';

  @override
  String get postWorkoutIntakeReminder => 'Påmindelse om indtag efter træning';

  @override
  String get onceAfterARecentEndurance =>
      'Én gang efter en nylig udholdenhedstræning; stille timer 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Tilføj Hilo-blodtryksrapport';

  @override
  String get readingPdfReportsIsOnly =>
      'Læsning af PDF-rapporter er kun tilgængelig på iOS og macOS.';

  @override
  String get chooseAnotherReport => 'Vælg en anden rapport';

  @override
  String get biologicalAge => 'Biologisk alder';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂max $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Faktorernes bidrag';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Anslået interval $round–$round2 år. Et modelestimat, ikke en medicinsk diagnose.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'Ingen energimålinger for denne dag';

  @override
  String get scanningStepOnTheScale =>
      'Søger … stil dig på vægten, når du er klar.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Talje: $waist cm – opdatér månedligt i Profil';
  }

  @override
  String get measuring => 'Måler …';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get systolic => 'Systolisk';

  @override
  String get diastolic => 'Diastolisk';

  @override
  String get heartRate => 'Puls';

  @override
  String get weight => 'Vægt';

  @override
  String get bodyFat => 'Kropsfedt';

  @override
  String get duration => 'Varighed';

  @override
  String get deep => 'Dyb';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Aktivitetsnavn';

  @override
  String get sport => 'Sportsgren';

  @override
  String get distance => 'Distance';

  @override
  String get saved => 'Gemt';

  @override
  String get connectionFailedCheckYourInternet =>
      'Forbindelsen mislykkedes. Tjek din internetforbindelse.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Adgangskode';

  @override
  String get passwordTooShort => 'Adgangskoden er for kort';

  @override
  String get loginFailedCheckYourEmail =>
      'Login mislykkedes. Tjek din e-mail og adgangskode.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Forbindelsen mislykkedes. Tjek dine loginoplysninger og internetforbindelsen.';

  @override
  String get region => 'Region';

  @override
  String get hiloPod => 'Hilo Pod';

  @override
  String get hiloAccount => 'Hilo-konto';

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
  String get renphoAccount => 'Renpho-konto';

  @override
  String get garminConnectEmail => 'Garmin Connect-e-mail';

  @override
  String get verifyMfaCode => 'Bekræft MFA-kode';

  @override
  String get verificationCode => 'Bekræftelseskode';

  @override
  String errorE(Object e) {
    return 'Fejl: $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'Ingen Hilo Pod fundet. Sørg for, at den er opladet og i nærheden.';

  @override
  String scanFailedE(Object e) {
    return 'Søgningen mislykkedes: $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Søg efter pod';

  @override
  String get scanForPolarH10 => 'Søg efter Polar H10';

  @override
  String get couldNotReachPolarCheck =>
      'Kunne ikke nå Polar. Tjek din forbindelse.';

  @override
  String get signInAndSendWorkout => 'Log ind og send træning';

  @override
  String get scanForScale => 'Søg efter vægt';

  @override
  String get passwordRequired => 'Adgangskode påkrævet';

  @override
  String get enterYourPhoneNumberWith =>
      'Indtast dit telefonnummer (med landekode, fx +45 …) og din Suunto-e-mail.';

  @override
  String get enterThePinFromThe => 'Indtast PIN-koden fra SMS\'en.';

  @override
  String get incorrectPinPleaseTryAgain => 'Forkert PIN-kode. Prøv igen.';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get suuntoAccountEmail => 'E-mail til Suunto-konto';

  @override
  String get enterPinFromSms => 'Indtast PIN fra SMS';

  @override
  String get verifyConnect => 'Bekræft og tilslut';

  @override
  String get sendSmsCode => 'Send SMS-kode';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'Kunne ikke gemme indstillingerne: $e';
  }

  @override
  String get mon => 'Man';

  @override
  String get tue => 'Tir';

  @override
  String get wed => 'Ons';

  @override
  String get thu => 'Tor';

  @override
  String get fri => 'Fre';

  @override
  String get sat => 'Lør';

  @override
  String get sun => 'Søn';

  @override
  String get male => 'Mand';

  @override
  String get female => 'Kvinde';

  @override
  String get other => 'Andet';

  @override
  String get running => 'Løb';

  @override
  String get trailRunning => 'Trailløb';

  @override
  String get cycling => 'Cykling';

  @override
  String get swimming => 'Svømning';

  @override
  String get triathlon => 'Triatlon';

  @override
  String get hiking => 'Vandring';

  @override
  String get rowing => 'Roning';

  @override
  String get buildMyPlan => 'Opret min plan';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Hold faste sengetider og opstandstider for at støtte din søvnrutine.';

  @override
  String get thisWorkoutHasNoSets => 'Denne træning har ingen sæt.';

  @override
  String loadName(Object name) {
    return 'Belastning ($name)';
  }

  @override
  String get setLabel => 'Sæt';

  @override
  String get lowestReps => 'Laveste gentagelser';

  @override
  String get highestReps => 'Højeste gentagelser';

  @override
  String get repsPerSide => 'Gentagelser pr. side';

  @override
  String get fromReps => 'Fra (gent.)';

  @override
  String get toReps => 'Til (gent.)';

  @override
  String get addedLoad => 'Tillægsbelastning';

  @override
  String get assistance => 'Assistance';

  @override
  String get tempoOptional => 'Tempo (valgfrit)';

  @override
  String get notesOptional => 'Noter (valgfrit)';

  @override
  String get enterTheRepetitionsDone => 'Indtast de udførte gentagelser.';

  @override
  String plannedUnit(Object unit) {
    return 'Planlagt $unit';
  }

  @override
  String get repsDone => 'Udførte gentagelser';

  @override
  String get resistance => 'Modstand';

  @override
  String get implementsLabel => 'Redskaber';

  @override
  String get name => 'Navn';

  @override
  String get instructionsOptional => 'Instruktioner (valgfrit)';

  @override
  String get remember => 'Husk';

  @override
  String get notSavedYet => 'Endnu ikke gemt';

  @override
  String get saving => 'Gemmer …';

  @override
  String get couldNotSave => 'Kunne ikke gemme';

  @override
  String get plannedValuesAreHintsNot =>
      'Planlagte værdier er vejledende, ikke resultater. Tryk på et sæt for at registrere det.';

  @override
  String get completedAsPlanned => 'Gennemført som planlagt';

  @override
  String get save => 'Gem';

  @override
  String get nameTheTemplate => 'Giv skabelonen et navn.';

  @override
  String setN(Object n) {
    return 'Sæt $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Ændringerne gælder kun denne træning. Gennemførte træninger og andre sessioner forbliver uændrede.';

  @override
  String get saveForThisWorkout => 'Gem til denne træning';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Kendt for $known af $of sæt med belastning';
  }

  @override
  String get sessionEstimate => 'Sessionsestimat';

  @override
  String get calculatedRange => 'Beregnet interval';

  @override
  String get timedWork => 'Tidsbaseret arbejde';

  @override
  String get strengthTraining => 'Styrketræning';

  @override
  String get theExercisesCouldNotBe => 'Øvelserne kunne ikke indlæses.';

  @override
  String get resumeWorkout => 'Genoptag træning';

  @override
  String get strengthWorkout => 'Styrketræning';

  @override
  String get untitledTemplate => 'Unavngiven skabelon';

  @override
  String get theRecordedExercisesCouldNot =>
      'De registrerede øvelser kunne ikke indlæses.';

  @override
  String get exercisesPerformed => 'Udførte øvelser';

  @override
  String get comparedWithThePlanAs =>
      'Sammenlignet med planen, som den var, da loggingen startede.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Højeste arbejdsbelastning ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => 'Estimeret 1RM, midt i intervallet';

  @override
  String get noLoggedSessionsYet => 'Ingen loggede sessioner endnu.';

  @override
  String get noRadarFramesAvailable => 'Ingen radarbilleder tilgængelige';

  @override
  String get playRadar => 'Afspil radar';

  @override
  String get pauseRadar => 'Sæt radar på pause';

  @override
  String get high => 'Høj';

  @override
  String get clear => 'Klart';

  @override
  String get bodyweight => 'Kropsvægt';

  @override
  String get resistance2 => 'Modstand —';

  @override
  String assistUnit(Object unit) {
    return 'Assistance $unit';
  }

  @override
  String get reps2 => 'Gent. —';

  @override
  String get notRecorded => 'Ikke registreret';

  @override
  String get skipped => 'Sprunget over';

  @override
  String get health => 'Sundhed';

  @override
  String get manual => 'Manuel';

  @override
  String expandName(Object name) {
    return 'Udvid $name';
  }

  @override
  String get open => 'Åbn';

  @override
  String get noScalePaired => 'Ingen vægt parret';

  @override
  String get paired => 'Parret';

  @override
  String get change => 'Skift';

  @override
  String get noCuffPaired => 'Ingen manchet parret';

  @override
  String get noPolarH10FoundWear =>
      'Ingen Polar H10 fundet. Tag båndet på, fugt elektroderne, og tjek at ingen anden app bruger begge Bluetooth-forbindelser.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Indtast minutter siden træningen sluttede, fra 0 til 1440.';

  @override
  String get timingFollowsYourWorkout => 'Timingen følger din træning.';

  @override
  String get recordingStayStill => 'Optagelse · hold dig stille';

  @override
  String get meanHrBpm => 'Gns. puls · bpm';

  @override
  String get pairAPolarH10First => 'Par først en Polar H10.';

  @override
  String get around30MinutesAfterTraining =>
      'Omkring 30 minutter efter træning, når træningen er tilgængelig i tide.';

  @override
  String get reminderDiagnostics => 'Påmindelsesdiagnostik';

  @override
  String get forecast => 'Prognose';

  @override
  String forecastRange(int count) {
    return 'Skraveret: spænd fra $count prognoser';
  }

  @override
  String get enterAName => 'Indtast et navn';

  @override
  String get enterAValidAmount => 'Indtast en gyldig mængde';

  @override
  String get enterAPositiveAmount => 'Indtast en positiv mængde';

  @override
  String get maximum120GH => 'Maksimalt 120 g/t';

  @override
  String get carbohydrateTargetGH => 'Kulhydratmål g/t';

  @override
  String get fluidTargetMlH => 'Væskemål ml/t';

  @override
  String get sodiumTargetMgHNot => 'Natriummål mg/t (ikke salt)';

  @override
  String get surfaceFeedingAccess => 'Underlag / adgang til forplejning';

  @override
  String get expectedAscentM => 'Forventet stigning m';

  @override
  String get expectedAltitudeM => 'Forventet højde m';

  @override
  String get humidity => 'Luftfugtighed %';

  @override
  String get windKmH => 'Vind km/t';

  @override
  String get dayForecast => 'Dagsprognose';

  @override
  String get enteredConditions => 'Indtastede forhold';

  @override
  String get productFoodName => 'Produkt- / madnavn';

  @override
  String get servingsQuantity => 'Portioner / mængde';

  @override
  String get when => 'Hvornår';

  @override
  String get carbohydrateGServing => 'Kulhydrater g / portion';

  @override
  String get fluidMlServing => 'Væske ml / portion';

  @override
  String get caffeineMgServing => 'Koffein mg / portion';

  @override
  String get proteinGServing => 'Protein g / portion';

  @override
  String get gel => 'Gel';

  @override
  String get water => 'Vand';

  @override
  String get sportsDrink => 'Sportsdrik';

  @override
  String get bar => 'Bar';

  @override
  String get finishIntakeLog => 'Afslut indtagslog';

  @override
  String get importing => 'Importerer …';

  @override
  String importNewreadings(Object newReadings) {
    return 'Importér $newReadings';
  }

  @override
  String get reading => 'Læser …';

  @override
  String get chooseReportPdf => 'Vælg rapport (PDF)';

  @override
  String get yourTrainingHistoryIsReady => 'Din træningshistorik er klar';

  @override
  String get importingYourTrainingHistory => 'Din træningshistorik importeres';

  @override
  String get stopImport => 'Stop importen';

  @override
  String get dismiss => 'Afvis';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Briefing uden AI';

  @override
  String get noBriefing => 'Ingen briefing';

  @override
  String get ruleBasedSummaryFromYour =>
      'Regelbaseret resumé af dine sundhedsdata – ingen API-kald';

  @override
  String get hideTheBriefingCard => 'Skjul briefingkortet';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'Tilstandshåndtering';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Interaktive kort';

  @override
  String get chartsGraphs => 'Diagrammer og grafer';

  @override
  String get secureCredentialStorage => 'Sikker lagring af loginoplysninger';

  @override
  String get markdownRendering => 'Markdown-visning';

  @override
  String get appleOnDeviceAi => 'Apples AI på enheden';

  @override
  String get cryptography => 'Kryptografi';

  @override
  String get appleHealthHealthConnect => 'Apple Sundhed og Health Connect';

  @override
  String get runtimePermissions => 'Kørselstidstilladelser';

  @override
  String get shareExport => 'Deling og eksport';

  @override
  String get openUrls => 'Åbn URL\'er';

  @override
  String get internationalisation => 'Internationalisering';

  @override
  String get utilities => 'Hjælpeprogrammer';

  @override
  String get icons => 'Ikoner';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Fjelia-feedback';

  @override
  String get couldNotSendTheReport =>
      'Rapporten kunne ikke sendes. Din tekst er stadig her. Prøv igen.';

  @override
  String get yourEmail => 'Din e-mail';

  @override
  String get enterAValidEmailAddress => 'Indtast en gyldig e-mailadresse.';

  @override
  String get subject => 'Emne';

  @override
  String get sending => 'Sender …';

  @override
  String get sendReport => 'Send rapport';

  @override
  String get sleepRecovery => 'Søvn og restitution';

  @override
  String get activitiesTraining => 'Aktiviteter og træning';

  @override
  String get bodyWellness => 'Krop og velvære';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Renpho-vægt';

  @override
  String get connected => 'Forbundet';

  @override
  String get notConnected => 'Ikke forbundet';

  @override
  String get manage => 'Administrer';

  @override
  String get connect => 'Tilslut';

  @override
  String get habits => 'Vaner';

  @override
  String get smokingAlcohol => 'Rygning, alkohol';

  @override
  String get clinicalLab => 'Laboratorieværdier';

  @override
  String get hba1cLipidsKidney => 'HbA1c, lipider, nyrer';

  @override
  String get sex => 'Køn';

  @override
  String get smoking => 'Rygning';

  @override
  String get never => 'Aldrig';

  @override
  String get former => 'Tidligere';

  @override
  String get current => 'Nuværende';

  @override
  String get hba1c => 'HbA1c';

  @override
  String get diabetes => 'Diabetes';

  @override
  String get prediabetes => 'Prædiabetes';

  @override
  String get type1 => 'Type 1';

  @override
  String get type2 => 'Type 2';

  @override
  String get apob => 'ApoB';

  @override
  String get optionalPlansAndPaceGuides =>
      'Valgfrit. Planer og tempovejledning bruger det; stigningen ovenfor former også træningen.';

  @override
  String get addRaceGoal2 => 'Tilføj løbsmål';

  @override
  String get editRaceGoal => 'Redigér løbsmål';

  @override
  String get trailRunning2 => 'Trailløb';

  @override
  String get roadCycling => 'Landevejscykling';

  @override
  String get gravel => 'Gravel';

  @override
  String get indoorRowing => 'Indendørs roning';

  @override
  String get selectDate => 'Vælg dato';

  @override
  String get committed => 'Forpligtet';

  @override
  String get flexible => 'Fleksibel';

  @override
  String get notGoing => 'Deltager ikke';

  @override
  String get notSaid => 'Ikke oplyst';

  @override
  String get finish => 'Sluttid';

  @override
  String get saveGoal => 'Gem mål';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Eksportér alle registrerede træninger som regneark.';

  @override
  String get backupsIncludeYourHealthData =>
      'Sikkerhedskopier omfatter dine sundhedsdata, træningsplaner og profilindstillinger. Loginoplysninger er udeladt. Gendannelse erstatter lokale data.';

  @override
  String get trail => 'Trail';

  @override
  String get inlineSkating => 'Inlineskating';

  @override
  String get nordicClassic => 'Klassisk langrend';

  @override
  String get skateSkiing => 'Skating (langrend)';

  @override
  String get strength => 'Styrke';

  @override
  String get walking => 'Gang';

  @override
  String get yoga => 'Yoga';

  @override
  String get skiing => 'Skiløb';

  @override
  String get climbing => 'Klatring';

  @override
  String get monday => 'Mandag';

  @override
  String get sunday => 'Søndag';

  @override
  String get month => 'Måned';

  @override
  String get week => 'Uge';

  @override
  String get list => 'Liste';

  @override
  String get train => 'Træning';

  @override
  String get restDay => 'Hvile';

  @override
  String get kilogramsKg => 'Kilogram (kg)';

  @override
  String get poundsLb => 'Pund (lb)';

  @override
  String get regenerateWorkouts => 'Genopret træninger';

  @override
  String get starting => 'Starter';

  @override
  String get allPlannedWorkoutsDeleted =>
      'Alle planlagte træninger er slettet.';

  @override
  String get searching => 'Søger …';

  @override
  String get searchCity => 'Søg efter by';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Fast placering gemt. Vejret opdateres.';

  @override
  String get locationDisabledThePlanWeather =>
      'Placering deaktiveret. Vejrkortet i planen er skjult.';

  @override
  String locationSetToName(Object name) {
    return 'Placering sat til $name';
  }

  @override
  String get notEnoughDaytimeAndNighttime => 'Ikke nok dag- og natmålinger';

  @override
  String get onlyTheWeightWasReceived =>
      'Kun vægten blev modtaget. For kropsfedt, muskler og de øvrige værdier skal du stå barfodet på metalelektroderne, til vægten er færdig.';

  @override
  String get addYourWaistInProfile =>
      'Tilføj taljemål i Profil for visceralt fedt.';

  @override
  String get manualActivity => 'Manuel aktivitet';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'Disse loginoplysninger gemmes krypteret på din enhed (iOS-nøglering / Android Keystore). De sendes aldrig til andre servere end Hilo.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Coros-loginoplysninger gemmes krypteret på din enhed. Fjelia læser data direkte fra Coros\' cloud-API, det samme som webappen Coros Training Hub bruger.';

  @override
  String get connectAnyCombinationYouCan =>
      'Tilslut en vilkårlig kombination – du kan altid tilføje flere senere i Indstillinger.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Garmin-loginoplysninger gemmes krypteret på din enhed. Fjelia bruger den uofficielle Garmin Connect-API – samme tilgang som mange community-apps.';

  @override
  String get enterTheVerificationCode => 'Indtast bekræftelseskoden';

  @override
  String get appleHealthDataAccess =>
      'Fjelia læser dine sundhedsdata fra Apple Sundhed. Med din tilladelse kan den også skrive synkroniserede data til Apple Sundhed. Administrer adgangen i enhedens indstillinger.';

  @override
  String get scanAgain => 'Søg igen';

  @override
  String get wearTheHiloBandDuring =>
      'Bær Hilo-båndet under søvn for kontinuerlig blodtryksmåling. Data synkroniseres automatisk hver morgen, når appen åbnes.';

  @override
  String get noPolarH10FoundWear2 =>
      'Ingen Polar H10 fundet. Tag båndet på med fugtige elektroder, og sørg for, at ingen anden app (eller ur) er forbundet til det; søg derefter igen.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Tag båndet på med fugtige elektroder før søgningen. Mål senere med + → Polar H10 HRV-måling; resultaterne vises ved siden af din natlige HRV.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Logget ind. Planlagte træninger kan nu sendes til Polar. Ældre sessioner importeres ved næste fulde historiksynkronisering.';

  @override
  String get saveYourPolarFlowLogin =>
      'Gem dit Polar Flow-login for at sende planlagte træninger og importere sessioner ældre end 30 dage. Det bliver i nøgleringen på denne enhed og sendes kun til Polar. Send en træning fra planlæggerarket, og synkronisér derefter Polar Flow til dit ur. Tjek, at dine pulszoner i Polar passer med Fjelia.';

  @override
  String get signInToSendThis =>
      'Log ind for at sende denne træning til din Polar Flow-kalender. Dit login bliver i nøgleringen på denne enhed og sendes kun til Polar. Efter afsendelse synkroniserer du Polar Flow til dit ur.';

  @override
  String get checkAndSave => 'Tjek og gem';

  @override
  String get noScaleFoundStepOn =>
      'Ingen vægt fundet. Stil dig på vægten, så den vågner, og søg igen.';

  @override
  String get stepOnTheScaleBefore =>
      'Stil dig på vægten før søgningen, så den vågner. Senere bruger du + → RENPHO-vægt til at måle.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Renpho-loginoplysninger gemmes krypteret på din enhed. Fjelia taler direkte med Renphos cloud-API.';

  @override
  String get couldNotSendSmsCheck =>
      'SMS kunne ikke sendes. Tjek dit telefonnummer og din internetforbindelse.';

  @override
  String get theEmailIsUsedFor =>
      'E-mailen bruges til sikker signering af forespørgsler og sendes ikke til Suunto-servere.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto bruger SMS-verifikation (ligesom Suunto-appen). En engangs-PIN sendes til din telefon. Dine loginoplysninger gemmes kun krypteret på enheden.';

  @override
  String get tellUsAboutYourRace =>
      'Fortæl os om dit løb og din tidsplan. Fjelia opbygger din plan nu og finder dit niveau ud fra dine tidligere aktiviteter (Garmin, Suunto, Polar, COROS, Apple Sundhed), når de er hentet.';

  @override
  String get noAccountConnectedSoFjelia =>
      'Ingen konto er forbundet, så Fjelia har ingen historik at lære af. Tilslut Garmin, Suunto, Polar, COROS eller Apple Sundhed, så afgør din faktiske træning.';

  @override
  String get yourPastActivitiesAreStill =>
      'Dine tidligere aktiviteter importeres stadig. Du kan opbygge din plan nu – den finjusteres automatisk, når importen er færdig.';

  @override
  String get buildingYourPlan => 'Opbygger din plan …';

  @override
  String get saveContinue => 'Gem og fortsæt';

  @override
  String get addYourMainPriorityA =>
      'Tilføj dit hovedløb (prioritet A). Planen periodiseres frem mod det: grundlag, opbygning, top og nedtrapning.';

  @override
  String get noMeasurementsYet => 'Ingen målinger endnu';

  @override
  String get date => 'Dato';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'Dyb søvn er under det optimale ($round %). Undgå alkohol og tunge måltider 3 timer før sengetid.';
  }

  @override
  String get finishWithSetsOpen => 'Afslutte med åbne sæt?';

  @override
  String get completeThePlannedWorkout => 'Fuldføre den planlagte træning?';

  @override
  String get marksThePlannedSessionAs =>
      'Markerer den planlagte session som gennemført med denne træning.';

  @override
  String get discardThisWorkout => 'Kassere denne træning?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Fjerner træningen og alle sæt, der er registreret i den.';

  @override
  String assistanceName(Object name) {
    return 'Assistance ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Indtast sekunder eller m:ss.';

  @override
  String get enterTheLoadAsA => 'Indtast belastningen som et tal.';

  @override
  String get loadCannotBeNegative => 'Belastningen kan ikke være negativ.';

  @override
  String get enterTheEffortValue => 'Indtast anstrengelsesværdien.';

  @override
  String get nameTheExercise => 'Giv øvelsen et navn.';

  @override
  String get atLeastOneImplement => 'Mindst ét redskab.';

  @override
  String get anIncrementMustBePositive => 'Et trin skal være positivt.';

  @override
  String get enterAPositiveStep => 'Indtast et positivt trin.';

  @override
  String get repsInReserve => 'Gentagelser i reserve';

  @override
  String get loadPerImplement => 'Belastning pr. redskab';

  @override
  String get restAfterThisSet => 'Pause efter dette sæt';

  @override
  String get enterHowLongTheSet => 'Indtast, hvor længe sættet varede.';

  @override
  String get repsDonePerSide => 'Udførte gentagelser pr. side';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Planlagt $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext => 'Hvile holdt før næste sæt';

  @override
  String get equipment => 'Udstyr';

  @override
  String get implementsUsedTogether => 'Redskaber brugt sammen';

  @override
  String get smallestLoadStepOptional => 'Mindste belastningstrin (valgfrit)';

  @override
  String get theSmallestChangeYourPlates =>
      'Den mindste ændring, dine skiver, håndvægte eller maskine tillader, husket til dette udstyr.';

  @override
  String get loadStep => 'Belastningstrin';

  @override
  String get finishWithIncompleteData => 'Afslutte med ufuldstændige data?';

  @override
  String get leaveWithoutSaving => 'Forlade uden at gemme?';

  @override
  String get theLastChangeCouldNot => 'Den seneste ændring kunne ikke gemmes.';

  @override
  String get comparedWithAPlanChosen =>
      'Sammenlignet med en plan valgt efter træningen. Planlagte værdier er vejledende, ikke resultater.';

  @override
  String get lastSet => 'Sidste sæt';

  @override
  String get templateName => 'Skabelonnavn';

  @override
  String get betweenExercises => 'Mellem øvelser';

  @override
  String get betweenRounds => 'Mellem runder';

  @override
  String get discardChanges => 'Kassere ændringer?';

  @override
  String get yourEditsToThisWorkout =>
      'Dine ændringer af denne træning er ikke gemt.';

  @override
  String get estimatedDuration => 'Estimeret varighed';

  @override
  String get workingSets => 'Arbejdssæt';

  @override
  String get estimatedExternalVolume => 'Estimeret eksternt volumen';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Belastning øget fra $unit til $unit2 efter din gennemgang (regel v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'Den planlagte træning har ingen øvelser at logge fra.';

  @override
  String get completedSets => 'Gennemførte sæt';

  @override
  String get knownExternalVolume => 'Kendt eksternt volumen';

  @override
  String get updateStrengthSessions2 => 'Opdatere styrkesessionerne?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Kommende sessioner planlægges igen fra i dag: styrke følger dine løbsmål hver styrkedag med varierede sessioner. Gennemførte og oversprungne træninger bevares; øvelser, du har ændret i en kommende styrkesession, erstattes.';

  @override
  String get thisSessionUsesAnEarlier =>
      'Denne session bruger en tidligere styrkeskabelon. Opdaterede planer varierer styrke efter fase og løbsmål og bruger hver styrkedag.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'Estimeret 1RM bruger Epley og Brzycki på gennemførte arbejdssæt med 1–10 gentagelser og kendt belastning, vist som intervallet imellem. Det er et estimat, ikke et testet maksimum.';

  @override
  String get localWeather => 'Lokalt vejr';

  @override
  String get today => 'I dag';

  @override
  String get low => 'Lav';

  @override
  String get moderate => 'Moderat';

  @override
  String get overcast => 'Overskyet';

  @override
  String get partlyCloudy => 'Delvist skyet';

  @override
  String collapseName(Object name) {
    return 'Skjul $name';
  }

  @override
  String get variableLoads => 'Variable belastninger';

  @override
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  ) {
    return 'Regel v$strengthProgressionRuleVersion: de seneste $strengthProgressionMinSessions sammenlignelige sessioner, hvert sæt i toppen af gentagelsesmålet, med registreret anstrengelse og ikke hårdere end tilsigtet. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Stil dig på vægten før søgningen';

  @override
  String get scanning => 'Søger …';

  @override
  String get pair => 'Par';

  @override
  String get selectYourAktiiaPWristband =>
      'Vælg dit AKTIIA P…-armbånd. Læg det på opladeren for at vække det, hvis det ikke vises.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Målingen blev afbrudt, mens appen var i baggrunden. Gentag den.';

  @override
  String get noRecentRrDataWith =>
      'Ingen nylige RR-data med god kontakt. Tjek båndet, og gentag målingen.';

  @override
  String get settlingStayStill => 'Falder til ro · hold dig i ro';

  @override
  String get deleteSpotHrvMeasurement => 'Slette Spot-HRV-målingen?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'Dette fjerner optagelsen og dens rå RR-intervaller.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Sundhed holdt op med at svare, så Fjelia afbrød forbindelsen og læser eller skriver ikke længere sundhedsdata.\n\nTillad Fjelia igen under Indstillinger → Sundhed → Dataadgang og enheder → Fjelia, og tilslut derefter Apple Sundhed igen.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'Dette fjerner den valgte grebstyrkemåling.';

  @override
  String get hideReminderDiagnostics => 'Skjul påmindelsesdiagnostik';

  @override
  String get loading => 'Indlæser …';

  @override
  String get touchTheChartForDetails => 'Tryk på diagrammet for detaljer';

  @override
  String get indoor => 'Indendørs';

  @override
  String get road => 'Vej';

  @override
  String get technical => 'Teknisk';

  @override
  String get snow => 'Sne';

  @override
  String get pool => 'Pool';

  @override
  String get openWater => 'Åbent vand';

  @override
  String get ambientTemperatureC => 'Omgivelsestemperatur °C';

  @override
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  ) {
    return 'Medbring omkring $gels geler ($gelCarbs g kulhydrater hver) + $bottles × $bottleMl ml flasker. $drinkCarbs g kulhydrater kommer fra drikkepulveret.';
  }

  @override
  String get intakeNotRecorded => 'Indtag ikke registreret';

  @override
  String get loggingDeclinedIntakeUnknown => 'Logning afvist – indtag ukendt';

  @override
  String get confirmedNoIntake => 'Bekræftet: intet indtag';

  @override
  String get draft => 'Kladde · ';

  @override
  String get actualIntakePerServing => 'Faktisk indtag · pr. portion';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minut i træningen (kun under, valgfrit)';

  @override
  String get sodiumMgServingNotSalt => 'Natrium mg / portion (ikke salt)';

  @override
  String get comfortable => 'Behageligt';

  @override
  String get mildSymptoms => 'Milde symptomer';

  @override
  String get moderateSymptoms => 'Moderate symptomer';

  @override
  String get severeSymptoms => 'Alvorlige symptomer';

  @override
  String get personalNutritionSettings => 'Personlige ernæringsindstillinger';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Trænet kulhydrattolerance g/t (op til 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Eksportér månedsrapporten som PDF i Hilo-appen, og vælg den her. Kun målingerne importeres; navn, e-mail og kropsdata i rapporten ignoreres.';

  @override
  String get nothingNewAllReadingsWere =>
      'Intet nyt: alle målinger var allerede gemt.';

  @override
  String get historyImportIncomplete => 'Historikimport ufuldstændig';

  @override
  String get youCanKeepUsingFjelia =>
      'Du kan fortsætte med at bruge Fjelia, men hold den åben: iOS sætter importen på pause, når appen er i baggrunden, og den fortsætter næste gang, du åbner Fjelia. Din plan kalibreres, når importen er færdig.';

  @override
  String get addYourBirthYearIn =>
      'Tilføj dit fødselsår under Indstillinger → Profil for at se dit estimat.';

  @override
  String get fitnessAge => 'Konditionsalder';

  @override
  String get estLifespan => 'Est. levetid';

  @override
  String get delta => 'Forskel';

  @override
  String couldNotOpenKey(Object key) {
    return 'Kunne ikke åbne $key';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence er ikke tilgængelig på denne enhed. Brug Free AI, eller vælg en anden udbyder.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Personligt resumé for morgen/frokost/eftermiddag/aften';

  @override
  String get enterASubject => 'Indtast et emne.';

  @override
  String get message => 'Besked';

  @override
  String get enterAMessageOfAt => 'Indtast en besked på mindst 10 tegn.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (blodtryk)';

  @override
  String get renphoBodyScale => 'Renpho (kropsvægt)';

  @override
  String get hiloPodCuff => 'Hilo Pod / manchet';

  @override
  String disconnectLabel(Object label) {
    return 'Afbryde forbindelsen til $label?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'Dine gemte målinger forbliver på denne enhed.';

  @override
  String get notEnoughRecentHeartRate =>
      'Ikke nok nylige pulsdata til at justere zonerne.';

  @override
  String get aerobicBase => 'Aerob base';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Laktattærskel';

  @override
  String get birthYearHeightWaist => 'Fødselsår, højde, talje';

  @override
  String get enterAValidValue => 'Indtast en gyldig værdi';

  @override
  String get birthYear => 'Fødselsår';

  @override
  String get height => 'Højde';

  @override
  String get waist => 'Talje';

  @override
  String get yearsSinceQuit => 'År siden du stoppede';

  @override
  String get cigarettesPerDay => 'Cigaretter pr. dag';

  @override
  String get standardDrinksPerMonth => 'Standarddrinks pr. måned';

  @override
  String get enterAValidNumber => 'Indtast et gyldigt tal';

  @override
  String get enterARaceName => 'Indtast et løbsnavn';

  @override
  String get useHMmOrH =>
      'Brug t:mm eller t:mm:ss, en tid du virkelig kunne løbe';

  @override
  String get flexibleThePlanMayDrop =>
      'Fleksibel: Planen kan droppe dette arrangement, hvis det kolliderer med et vigtigere.';

  @override
  String get selectARaceDate => 'Vælg en løbsdato';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'Det er ti gange (eller en tiendedel af) de sædvanlige $likely km. Brug $likely km i stedet?';
  }

  @override
  String get addGoal => 'Tilføj mål';

  @override
  String get restoreFailed => 'Gendannelse mislykkedes';

  @override
  String get replaceLocalData => 'Erstatte lokale data?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Gendannelse af denne sikkerhedskopi erstatter alle lokale sundheds- og træningsdata. Eksisterende loginoplysninger bevares.';

  @override
  String get openingBackupZip => 'Åbner sikkerhedskopi-ZIP';

  @override
  String get addAFutureRaceGoal => 'Tilføj først et fremtidigt løbsmål.';

  @override
  String get deleteAllWorkouts2 => 'Slette alle træninger?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'Dette sletter planlagte træninger på denne telefon og på din tilsluttede urplatform. Gennemførte aktiviteter bevares.';

  @override
  String get regenerateWorkouts2 => 'Genoprette træninger?';

  @override
  String get noRaceGoalsYetAdd =>
      'Ingen løbsmål endnu. Tilføj et eller synkronisér fra Garmin.';

  @override
  String get deleteRaceGoal => 'Slette løbsmålet?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Sletning mislykkedes: $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'Alle planlagte træninger er slettet. Fjernet fra dine platforme: $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Bruger nuværende placering: $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Søvn';

  @override
  String get typeBloodPressure => 'Blodtryk';

  @override
  String get addHiloBpReportPdf => 'Tilføj Hilo-blodtryksrapport (PDF)';

  @override
  String get hiloCuffBle => 'Hilo-manchet (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / pulsoximeter';

  @override
  String get typeWeightScale => 'Personvægt';

  @override
  String get polarH10HrvMeasurement => 'Polar H10 HRV-måling';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'Målingen ville starte omkring $minutes min efter, at træningen sluttede.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'Målingen startede $minutes min efter, at træningen sluttede.';
  }

  @override
  String get unknown => 'Ukendt';

  @override
  String get before => 'Før';

  @override
  String get during => 'Under';

  @override
  String get after => 'Efter';

  @override
  String get enumWarmUp => 'Opvarmning';

  @override
  String get enumWorking => 'Arbejdssæt';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Teknik';

  @override
  String get enumExternalLoad => 'Ekstern belastning';

  @override
  String get enumBandResistance => 'Bånd / modstand';

  @override
  String get enumTotalLoad => 'Samlet belastning';

  @override
  String get enumPerImplement => 'Pr. redskab';

  @override
  String get enumOneImplement => 'Ét redskab';

  @override
  String get enumBothSides => 'Begge sider';

  @override
  String get enumAlternatingTotalReps => 'Vekslende, gentagelser i alt';

  @override
  String get enumPartial => 'Delvist';

  @override
  String get enumFailed => 'Mislykket';

  @override
  String get enumStraightSets => 'Almindelige sæt';

  @override
  String get enumSuperset => 'Superset';

  @override
  String get enumCircuit => 'Cirkel';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Før træning';

  @override
  String get enumAfterTraining => 'Efter træning';

  @override
  String get enumResting => 'I hvile';

  @override
  String get enumSeated => 'Siddende';

  @override
  String get enumLyingDown => 'Liggende';

  @override
  String get duringRoutineGelsAreNot =>
      'Under: Almindelige geler er ikke nødvendige til denne korte/lette session. Drik efter tørst.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'Under: Fordel kulhydrater og drikke over små, regelmæssige indtag. Tæl drikkens kulhydrater med i samme total som geler og mad.';

  @override
  String get fluidIsAnEditableStarting =>
      'Væske er et redigerbart startestimat, ikke en kvote. Brug tørst, indøvet indtag og målte sveddtab; tving ikke ekstra vand i dig.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'Efter: spis kulhydrater og et måltid med protein. Prioritér genopfyldning og rehydrering, når der snart er en ny session.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Svømning: sæt en mærket flaske ved bassinkanten, og brug pauserne mellem sæt til slurke eller forplejning. Forholdene i bassinet kan afvige fra vejret udenfor.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Løb: tag lettilgængelige geler/flasker med, eller planlæg forplejning ved poster; øv de samme produkter og timing før løbet.';

  @override
  String get servingSizesAndToleranceMust =>
      'Portionsstørrelser og tolerance skal være positive.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Indtast endelige, ikke-negative målinger.';

  @override
  String get targetsMustBeFiniteAnd =>
      'Mål skal være endelige og ikke-negative.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Forhold skal være endelige eller ukendte.';

  @override
  String get humidityMustBeBetween0 =>
      'Luftfugtigheden skal være mellem 0 og 100 %.';

  @override
  String get noIntakeCannotIncludeFood =>
      '“Intet indtag” kan ikke indeholde mad eller drikke.';

  @override
  String get addAnItemOrConfirm =>
      'Tilføj en post, eller bekræft, at du ikke indtog noget.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Hvert indtag kræver et produkt og et gyldigt tidspunkt.';

  @override
  String get quantityMustBePositive => 'Mængden skal være positiv.';

  @override
  String get thisActivityNoLongerExists =>
      'Denne aktivitet findes ikke længere.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'Trænet kulhydrattolerance må ikke overstige 120 g/t.';

  @override
  String get measuredSweatRateMustBe =>
      'Målt svedrate skal være positiv eller stå ukendt.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Øg trænet tolerance i ernæringsindstillingerne, før du vælger et højere mål.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'Væskemålet overstiger din målte svedrate. Gennemgå målingen eller målet.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'Forløbet træningstid skal være positiv eller stå tom.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Indtagsmængder skal være endelige og ikke-negative.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'Den valgte strategi er ikke tilgængelig. Vælg en anden strategi eller ingen sammenligning.';

  @override
  String get recordYourWorkoutNutrition => 'Registrer din træningsernæring';

  @override
  String get addTheFoodAndFluids =>
      'Tilføj den mad og væske, du faktisk indtog, i din aktivitetshistorik.';

  @override
  String get logIntake => 'Log indtag';

  @override
  String nutritionReminderTitle(String name) {
    return 'Ny aktivitet: $name';
  }

  @override
  String get nutritionReminderBody => 'Tilføj, hvad du har spist og drukket.';

  @override
  String get nutritionReminderHrvHint =>
      'Din HRV efter træning er ikke målt endnu.';

  @override
  String get in30Minutes => 'Om 30 minutter';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Belastningsforslag dækker kun almindelige sæt med gentagelser.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Kræver $strengthProgressionMinSessions registrerede sessioner med denne øvelse.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'Den seneste historik er for gammel til et forslag.';

  @override
  String get theLastSessionDidNot =>
      'Den seneste session brugte ikke én kendt belastning.';

  @override
  String get theLoadChangedBetweenThe =>
      'Belastningen ændrede sig mellem de seneste sessioner.';

  @override
  String get notEverySetReachedThe =>
      'Ikke alle sæt nåede toppen af gentagelsesmålet.';

  @override
  String get recordEffortRirOrRpe =>
      'Registrér anstrengelse (RIR eller RPE) på sidste sæt for at få forslag.';

  @override
  String get recentSetsWereHarderThan =>
      'De seneste sæt var hårdere end tilsigtet.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'Denne træning har allerede sin egen belastning; den forbliver som indstillet.';

  @override
  String get yourRecentSetsMetThe =>
      'Dine seneste sæt opfyldte progressionsreglen. Angiv det mindste belastningstrin for dette udstyr for at gennemgå en belastning.';

  @override
  String get thisWorkoutNoLongerExists => 'Denne træning findes ikke længere.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'Denne styrkeplan kan ikke læses ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 => 'Denne styrkeplan kan ikke læses.';

  @override
  String get addAtLeastOneExercise => 'Tilføj mindst én øvelse.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'Denne træning blev ændret et andet sted. Dine ændringer bevares; genindlæs for at se den nyere version.';

  @override
  String get thePlanThisWorkoutIs =>
      'Den plan, som denne træning sammenlignes med, kan ikke læses.';

  @override
  String get thisLogWasChangedElsewhere =>
      'Denne log blev ændret et andet sted. Dine poster bevares; genindlæs for at se den nyere version.';

  @override
  String get thisZipIsNotA =>
      'Denne ZIP er ikke en understøttet Fjelia-sikkerhedskopi.';

  @override
  String get theBackupDatabaseIsDamaged =>
      'Sikkerhedskopiens database er beskadiget.';

  @override
  String get invalidBackupData => 'Ugyldige sikkerhedskopidata.';

  @override
  String get backupTablesDoNotMatch =>
      'Sikkerhedskopiens tabeller passer ikke.';

  @override
  String get invalidBackupColumns => 'Ugyldige kolonner i sikkerhedskopien.';

  @override
  String get migratingOriginalAppBackup =>
      'Migrerer sikkerhedskopi fra den oprindelige app';

  @override
  String get theOriginalBackupIsMissing =>
      'Den oprindelige sikkerhedskopi mangler nødvendige tabeller.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'Sikkerhedskopiens format eller databaseversion passer ikke.';

  @override
  String get restoringRecords => 'Gendanner poster';

  @override
  String get restoringSettings => 'Gendanner indstillinger';

  @override
  String get restoreComplete => 'Gendannelse fuldført';

  @override
  String get effortMustBeANumber => 'Anstrengelse skal være et tal.';

  @override
  String get theDurationEstimateMustBe =>
      'Varighedsestimatet skal være positivt.';

  @override
  String get restCannotBeNegative => 'Hvilen kan ikke være negativ.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Indtast de udførte gentagelser; planen har et interval.';

  @override
  String get enterTheLoadThePlan => 'Indtast belastningen; planen har ingen.';

  @override
  String get enterTheResistanceThePlan =>
      'Indtast modstanden; planen har ingen.';

  @override
  String get poorSensorContact => 'Dårlig sensorkontakt';

  @override
  String get moreThan25FromLocal => 'Mere end 25 % fra den lokale median';

  @override
  String get workoutNutrition => 'Træningsernæring';

  @override
  String get postWorkoutFoodAndFluid =>
      'Påmindelse om mad- og væskelog efter træning';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Påmindelse om HRV-måling efter træning';

  @override
  String get rirRunsFrom0To => 'RIR går fra 0 til 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE går fra 1 til 10.';

  @override
  String get repetitionsCannotBeNegative =>
      'Gentagelser kan ikke være negative.';

  @override
  String get timedWorkMustBeLonger =>
      'Tidsbaseret arbejde skal vare længere end nul sekunder.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Vælg gentagelser eller tidsbaseret arbejde, ikke begge.';

  @override
  String get loadMustBeAFinite =>
      'Belastningen skal være et endeligt, ikke-negativt tal.';

  @override
  String get durationCannotBeNegative => 'Varigheden kan ikke være negativ.';

  @override
  String get hrTimeline => 'Pulsforløb';

  @override
  String get dayTrainingLoad => 'Daglig træningsbelastning';

  @override
  String get weekdayComparison => 'Ugedagssammenligning';

  @override
  String get weeklyTrainingLoad => 'Ugentlig træningsbelastning';

  @override
  String get zonePolarization => 'Zonepolarisering';

  @override
  String get elevationOverview => 'Højdeoversigt';

  @override
  String get trainingMonitor => 'Træningsmonitor';

  @override
  String get formAtlCtlTsb => 'ATL / CTL / TSB-form';

  @override
  String get trainingPlanProgress => 'Fremdrift i træningsplanen';

  @override
  String get rhrSleep => 'Hvilepuls under søvn';

  @override
  String get hrvSleep => 'HRV under søvn';

  @override
  String get spo2Sleep => 'SpO₂ under søvn';

  @override
  String get respRate => 'Respirationsfrekvens';

  @override
  String get stress => 'Stress';

  @override
  String get skinTemp => 'Hudtemperatur';

  @override
  String get steps => 'Skridt';

  @override
  String get tonightsSleep => 'Søvnbehov';

  @override
  String get activityLog => 'Aktivitetslog';

  @override
  String get activityLog2 => 'Aktivitetslog';

  @override
  String get history2 => 'HISTORIK';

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
  String get heatAcclimation2 => 'VARMETILVÆNNING';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'HØJDEMETER';

  @override
  String get t12WeekHistory => '12-UGERS HISTORIK';

  @override
  String get zonePolarization2 => 'ZONEPOLARISERING';

  @override
  String get t5WeekHistory => '5-UGERS HISTORIK';

  @override
  String get easy => 'LET %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones af $recorded aktiviteter med pulszonedata';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples rekonstrueret fra registrerede pulsmålinger';
  }

  @override
  String get easyZ12ModerateZ3 => 'Let: Z1–2 · Moderat: Z3 · Hård: Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Aktiviteter uden pulszonedata udelades fra procenterne.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'GNS $average $unit';
  }

  @override
  String get weekdayComparison2 => 'UGEDAGSSAMMENLIGNING';

  @override
  String get trainingPlanProgress2 => 'FREMDRIFT I TRÆNINGSPLANEN';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Uge $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => '30-MIN TIDSKØRSEL – LT2';

  @override
  String get run30MinutesAtThe =>
      'Løb 30 minutter med den hårdeste indsats, du kan holde – kontrolleret, ikke sprint. Byg op i indsatsen; start ikke for hurtigt. Gennemsnitstempo og puls de sidste 20 minutter er din LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Registrér det som en almindelig udendørs løbetur. Start dit ur, notér tiden, og løb 30 min med løbsindsats.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 min i alt · flad rute · ikke efter hård træning';

  @override
  String get doNotStartTooFast =>
      'Start ikke for hurtigt. Sigt efter jævne mellemtider.';

  @override
  String get theAppAveragesHrAnd =>
      'Appen beregner gennemsnittet af puls og tempo over testens sidste 20 minutter, efter opvarmningen og de første 10 minutter. Vælg den registrerede aktivitet under Beregn.';

  @override
  String get lt2Pace => 'LT2-TEMPO';

  @override
  String get activityRunningEnoughTimeFor =>
      'Aktivitet (løb, nok tid til opvarmning + 30 min, med puls)';

  @override
  String get selectTheTtActivity => 'Vælg TT-aktiviteten';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Opvarmning før testen';

  @override
  String roundMin(Object round) {
    return '$round min';
  }

  @override
  String get clearResults => 'Ryd resultater';

  @override
  String get heartRate2 => 'PULS';

  @override
  String get paceSecKmLowerIs => 'Tempo (sek/km – lavere er hurtigere)';

  @override
  String get thresholdsFitnessTests => 'Tærskler og konditionstests';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'VO₂-tempo';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'Angiv FTP manuelt';

  @override
  String get calculateFromAnActivity => 'Beregn ud fra en aktivitet';

  @override
  String get setFtp => 'Angiv FTP';

  @override
  String get ftpWatts => 'FTP (watt)';

  @override
  String get ftpCyclingThresholdPower => 'FTP – TÆRSKELEFFEKT I CYKLING';

  @override
  String get ftpHistory => 'FTP-HISTORIK';

  @override
  String get updateFromActivity => 'OPDATÉR FRA AKTIVITET';

  @override
  String get tapAnActivityFtpBest =>
      'Tryk på en aktivitet – FTP = bedste 20-min-effekt × 0,95';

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
      'Ingen ture med 20 minutters sammenhængende effektdata.';

  @override
  String get enterFtpManually => 'Indtast FTP manuelt';

  @override
  String get selectTheTestActivity => 'Vælg testaktiviteten';

  @override
  String get formAtlCtlTsb2 => 'FORM · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen => 'Luk træningsformen i fuld skærm';

  @override
  String get expandTrainingForm => 'Udvid træningsformen';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Beregnet fra den første tilgængelige belastningsregistrering. Dage uden registreret belastning tæller som nul; tidligere træning er ukendt.';

  @override
  String get trainingMonitor2 => 'TRÆNINGSMONITOR';

  @override
  String get cyclingPowerZones => 'EFFEKTZONER I CYKLING';

  @override
  String get weeklyTrainingLoad2 => 'UGENTLIG TRÆNINGSBELASTNING';

  @override
  String get prevWeek => 'FORRIGE UGE';

  @override
  String get bySport => 'EFTER SPORTSGREN';

  @override
  String get noActivitiesThisWeek => 'Ingen aktiviteter denne uge';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Garmin-træning · $scheduledDate';
  }

  @override
  String get yourNote => 'Din note';

  @override
  String get askAiCoach => 'Spørg FjeliaAI';

  @override
  String get aiSettings => 'AI-indstillinger';

  @override
  String get askYourCoach => 'Spørg FjeliaAI …';

  @override
  String get sendMessage => 'Send besked';

  @override
  String get sendFeedbackOrReportA => 'Send feedback eller rapportér en fejl';

  @override
  String get addMeasurement2 => 'Tilføj måling';

  @override
  String get syncLabel2 => 'Synkroniser';

  @override
  String get syncToday => 'Synkroniser i dag';

  @override
  String get fullSync1Year => 'Fuld synkronisering · 1 år';

  @override
  String get fullSyncComplete => 'Fuld synkronisering · Fuldført';

  @override
  String get syncingYourData => 'Synkroniserer dine data …';

  @override
  String lLeftkgRRightkgKg2(Object leftKg, Object rightKg) {
    return 'V $leftKg  H $rightKg kg';
  }

  @override
  String weightKgFatBodyfatMuscle(
    Object weight,
    Object bodyFat,
    Object muscleMass,
  ) {
    return '$weight kg · Fedt $bodyFat % · Muskler $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Vejr utilgængeligt · Tryk for at prøve igen';

  @override
  String get weatherSetYourLocation => 'Vejr · Angiv din placering';

  @override
  String get t7DayForecast => '7-DAGES PROGNOSE';

  @override
  String get minMax => 'min/maks';

  @override
  String get rainMm2 => 'regn mm';

  @override
  String get uvMax => 'UV maks';

  @override
  String get kmH => 'km/t';

  @override
  String alt(Object alt) {
    return '→ $alt';
  }

  @override
  String raceGoalsLength(Object length) {
    return 'Løbsmål · $length';
  }

  @override
  String gWk(Object g) {
    return '$g uger';
  }

  @override
  String weeks(Object weeks) {
    return '$weeks';
  }

  @override
  String get weeks2 => 'uger';

  @override
  String get upcoming => 'KOMMENDE';

  @override
  String lengthMoreDays(Object length) {
    return '+ $length dage mere';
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
      '○ Planlagt   ● Gennemført   ✕ Sprunget over';

  @override
  String get heartRate3 => 'Puls';

  @override
  String get watts => 'Watt';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'Trinene summerer til $total; planen tæller $plannedDurationMin min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Typisk fordeling for denne type session; ingen trin at beregne den ud fra.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label får hver øvelse med sæt, gentagelser og belastning. Gentagelsesintervaller, anstrengelse og tempo bliver i Fjelia.';
  }

  @override
  String get markAsRest => 'Markér som hvile';

  @override
  String get changeSport => 'Skift sport';

  @override
  String get replacementSport => 'Erstatningssport';

  @override
  String get replacementLoadNote =>
      'Varighed, planlagte pulszoner og belastningsmål bevares. Tempo- og wattmål tilpasses den nye sport.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'Den oprindelige træning fjernes fra disse træningskalendere: $platforms.';
  }

  @override
  String get applySportChange => 'Planlæg erstatningstræning';

  @override
  String get restoreWorkout => 'Gendan træning';

  @override
  String get skipThisWorkout => 'Springe denne træning over?';

  @override
  String get previousWeek => 'Forrige uge';

  @override
  String get backToThisWeek => 'Tilbage til denne uge';

  @override
  String get thisWeek => 'Denne uge';

  @override
  String get nextWeek => 'Næste uge';

  @override
  String get today2 => 'I DAG';

  @override
  String get route => 'RUTE';

  @override
  String get feedback => 'Feedback';

  @override
  String get plannedWorkout => 'Planlagt træning';

  @override
  String get delete => 'Slet';

  @override
  String get chatAi => 'AI-chat';

  @override
  String get trainingLoad => 'Træningsbelastning';

  @override
  String get dayTrainingLoad2 => 'DAGLIG TRÆNINGSBELASTNING';

  @override
  String get trimp => ' TRIMP';

  @override
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter) {
    return '$scoreBefore → $scoreAfter';
  }

  @override
  String get temperatureOverTime => 'TEMPERATUR OVER TID';

  @override
  String roundh(Object round) {
    return '${round}h';
  }

  @override
  String get timeInHrZones => 'Tid i pulszoner';

  @override
  String get route2 => 'Rute';

  @override
  String get start => 'Start';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return '$toUpperCase$substring-briefing';
  }

  @override
  String get chatWithAiAboutThis => 'Chat med AI om denne briefing';

  @override
  String get whyThisRecommendation => 'Hvorfor denne anbefaling?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Forrige dag';

  @override
  String get nextDay => 'Næste dag';

  @override
  String get updating => 'Opdaterer';

  @override
  String get resting => 'I HVILE';

  @override
  String get noTimedReadings => 'Ingen tidsstemplede målinger';

  @override
  String get avg => 'GNS';

  @override
  String get peak => 'TOP';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return '$avgHeartRate bpm gns.';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Tidsvægtet gennemsnit over registrerede perioder. Huller uden målinger er udeladt.';

  @override
  String get previousHeartRatePeriod => 'Forrige pulsperiode';

  @override
  String get nextHeartRatePeriod => 'Næste pulsperiode';

  @override
  String get avgHr => 'Gns. puls';

  @override
  String get restingHr => 'Hvilepuls';

  @override
  String get both => 'Begge';

  @override
  String averagelabelFixedMs(Object averageLabel, Object fixed) {
    return '$averageLabel $fixed ms';
  }

  @override
  String get measureWithPolarH10 => 'Mål med Polar H10';

  @override
  String get ms => 'ms';

  @override
  String get noWorkoutInThisPeriod =>
      'Ingen træning i denne periode har et sammenligneligt før/efter-par.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Hver træning tæller én gang; dette beskriver dine par, det scorer dem ikke.';
  }

  @override
  String get workoutFinished => 'Træning færdig?';

  @override
  String get yourWorkoutIsNotIn =>
      'Din træning er ikke i Fjelia endnu. Hvis den er slut, så sig hvornår, så kan påmindelsen følge dens faktiske slutning. Ellers vises den, når dit ur synkroniserer.';

  @override
  String get workoutFinished2 => 'Træning færdig';

  @override
  String get theWorkoutMustStartAfter =>
      'Træningen skal starte efter målingen og slutte efter sin start, ikke i fremtiden.';

  @override
  String daysDAvg(Object days) {
    return '$days D gns.';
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
  String get previousPeriod => 'Forrige periode';

  @override
  String get nextPeriod => 'Næste periode';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'HRV om natten afspejler restitution. Sammenlign dine målinger med din egen baseline over tid.';

  @override
  String get moveThisWorkout => 'FLYT DENNE TRÆNING';

  @override
  String get pickDate => 'Vælg dato';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Flyttet fra $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'HRV omkring denne træning';

  @override
  String get measureAfterTraining => 'Mål efter træning';

  @override
  String get measureAgain => 'Mål igen';

  @override
  String get explainWithAi => 'Forklar med AI';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Før sluttede $preGap før start.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length yderligere måling(er) efter denne træning bevares som ekstra observationer.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'Ingen HRV-måling registreret omkring denne træning.';

  @override
  String get measureHrv => 'Mål HRV';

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
      'En beskrivelse af dette par, ikke en score for træningen.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Endnu ikke nok sammenlignelige træninger, $eligible af $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Endnu ikke nok sammenlignelige træninger ($eligible af $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Dine $eligible lignende træninger · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Midterste halvdel $q1Ms til $q3Ms ms · median $medianMs ms · denne træning $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'let';

  @override
  String get allOut => 'Alt hvad du har';

  @override
  String workoutProfileDescription(Object description) {
    return 'Træningsprofil: $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'Ingen aktiviteter i denne periode';

  @override
  String get enableHeatAcclimationInTraining =>
      'Slå varmetilvænning til i træningsindstillingerne.';

  @override
  String get noElevationThisWeek => 'Ingen højdemeter denne uge';

  @override
  String get noActivitiesSynced => 'Ingen aktiviteter synkroniseret';

  @override
  String get noHrZoneData => 'Ingen pulszonedata';

  @override
  String get easyJogGetHrElevated => 'Let løbetur – få pulsen op, løse ben';

  @override
  String get fastestSustainablePaceLikeA =>
      'Hurtigste holdbare tempo – som et 30-min-løb';

  @override
  String get walkCardiacRecovery => 'Gang – hjerterestitution';

  @override
  String get selectTheTtActivityFirst => 'Vælg først TT-aktiviteten.';

  @override
  String get calculating => 'Beregner …';

  @override
  String get calculateLt2 => 'Beregn LT2';

  @override
  String get enterFtpBetween30And => 'Indtast en FTP mellem 30 og 1000 W.';

  @override
  String get aerobicThreshold => 'Aerob tærskel';

  @override
  String get functionalThresholdPower => 'Funktionel tærskeleffekt';

  @override
  String get estimated => 'Estimeret';

  @override
  String get afterWarmingUpRunFive =>
      'Løb efter opvarmningen fem minutter med din hurtigste holdbare indsats. Registrér løbet med fart- eller distancedata.';

  @override
  String get recordAtLeast40Minutes =>
      'Registrér mindst 40 minutters jævnt løb med konstant indsats. Testen sammenligner pulsen i hver halvdel for at estimere aerob drift.';

  @override
  String get theFastestFiveMinuteWindow =>
      'Det hurtigste fem-minutters vindue giver dit VO2max-tempo.';

  @override
  String get noResultYet => 'Intet resultat endnu';

  @override
  String get calculateVo2maxPace => 'Beregn VO2max-tempo';

  @override
  String get calculateLt1 => 'Beregn LT1';

  @override
  String get loading2 => 'Indlæser';

  @override
  String get unavailable => 'Utilgængelig';

  @override
  String get noTrainingHistory => 'Ingen træningshistorik';

  @override
  String get fitnessCtl => 'Fitness (CTL)';

  @override
  String get fatigueAtl => 'Træthed (ATL)';

  @override
  String get formTsb => 'Dagsform (TSB)';

  @override
  String get noHistory => 'Ingen historik';

  @override
  String get fresh => 'Frisk';

  @override
  String get optimal => 'Optimal';

  @override
  String get neutral => 'Neutral';

  @override
  String get tired => 'Træt';

  @override
  String get veryFatigued => 'Meget træt';

  @override
  String get garminRunningVo2max => 'Garmin VO2max løb';

  @override
  String get garminCyclingVo2max => 'Garmin VO2max cykling';

  @override
  String get aerobicThreshold2 => 'Aerob tærskel';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Drift $drift % · $at';
  }

  @override
  String get activityHours => 'Aktivitetstimer';

  @override
  String get activityKm => 'Aktivitets-km';

  @override
  String get tap5MinuteMaxTest => 'Tryk · 5-min maksimaltest';

  @override
  String get setFtpToCalculatePower => 'Angiv FTP for at beregne effektzoner';

  @override
  String get cyclingPowerZones2 => 'Effektzoner i cykling';

  @override
  String get setFtpToCalculatePower2 => 'Angiv FTP for at beregne effektzoner.';

  @override
  String get endurance => 'Udholdenhed';

  @override
  String get threshold => 'Tærskel';

  @override
  String get anaerobic => 'Anaerob';

  @override
  String get whatExplainsThisRise => 'Hvad forklarer denne stigning?';

  @override
  String get whatExplainsThisDrop => 'Hvad forklarer dette fald';

  @override
  String get whatExplainsThisRise2 => 'Hvad forklarer denne stigning';

  @override
  String get editsAreKeptInFjelia =>
      'Ændringer gemmes i Fjelia som en lokal kopi for denne dato. Træningen hos Garmin ændres ikke.';

  @override
  String get howDoIExecuteThis => 'Hvordan gennemfører jeg denne træning?';

  @override
  String shareHealthContextWithName(Object name) {
    return 'Dele sundhedskontekst med $name?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Din besked og et sundheds-/træningsresumé sendes til denne cloud-AI-udbyder. Navne og GPS udelades fra det genererede resumé.';

  @override
  String get couldNotGetAReply =>
      'Kunne ikke få et svar. Tjek dine AI-indstillinger, og prøv igen.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Spørg om din restitution, træning eller dagens plan.';

  @override
  String get noSyncYet => 'Endnu ikke synkroniseret';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Seneste synkronisering: $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Sæson: med kompromisser';

  @override
  String get seasonNeedsYourDecision => 'Sæson: kræver din beslutning';

  @override
  String get seasonCannotBeCombined => 'Sæson: kan ikke kombineres';

  @override
  String get seasonProvisional => 'Sæson: foreløbig';

  @override
  String get season => 'Sæson';

  @override
  String get allGoalsFit => 'Alle mål passer.';

  @override
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal) {
    return 'Mål $targetFinishSeconds$goal';
  }

  @override
  String estEstimateestimate2(Object estimate, Object estimate2) {
    return 'Est. $estimate$estimate2';
  }

  @override
  String doneDoneby(Object doneBy) {
    return 'Færdig · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Garmin-træning · $workout';
  }

  @override
  String get moveAnyway => 'Flytte alligevel?';

  @override
  String get wattsNeedYourFtpSet =>
      'Watt kræver din FTP: angiv den under Belastning, Tærskler.';

  @override
  String get mainTargetInWattsFrom =>
      'Hovedmål i watt ud fra din FTP, puls som rettesnor.';

  @override
  String get mainTargetHeartRateWatts =>
      'Hovedmål puls; watt er ikke angivet på uret.';

  @override
  String get taperPhase => 'Nedtrapningsfase';

  @override
  String get recoverySession => 'Restitutionssession';

  @override
  String get closeToYourEvent => 'Tæt på dit arrangement';

  @override
  String get noWorkoutStructureAvailable =>
      'Ingen træningsstruktur tilgængelig.';

  @override
  String get aerobic => 'Aerob';

  @override
  String get pushAgainToUpdateYour =>
      'Send igen for at opdatere dit urs kalender.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Træning sendt til $label';
  }

  @override
  String get updating2 => 'Opdaterer …';

  @override
  String pushToLabel(Object label) {
    return 'Send til $label';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Del øvelsesliste til $label';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Del træning til $label';
  }

  @override
  String get whyNothingIsAddedTo =>
      'Hvorfor? Der tilføjes intet for at udfylde det.';

  @override
  String get workout => 'Træning';

  @override
  String get recordedActivityLinkedToThis =>
      'Registreret aktivitet knyttet til denne træning';

  @override
  String get matchedToTheRecordedWorkout =>
      'Matchet med starten på den registrerede træning';

  @override
  String get matchedByWorkoutNameSport =>
      'Matchet efter træningsnavn, sportsgren og dato';

  @override
  String get matchedBySportDateAnd =>
      'Matchet efter sportsgren, dato og varighed';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plan $plannedMinutes min';
  }

  @override
  String get maxHr => 'Maks. puls';

  @override
  String get trainingLoad2 => 'Træningsbelastning';

  @override
  String get active => 'Aktiv';

  @override
  String get avgPace => 'Gns. tempo';

  @override
  String get avgSpeed => 'Gns. fart';

  @override
  String get avgPower => 'Gns. effekt';

  @override
  String get elevation2 => 'Højdemeter';

  @override
  String get altitude => 'Højde';

  @override
  String get explainMyHrvBeforeAnd =>
      'Forklar min HRV før og efter denne træning. Hvad er sammenligneligt, hvad er ikke, og hvad er stadig ukendt?';

  @override
  String get deleteActivity => 'Slette aktiviteten?';

  @override
  String get removeThisActivityFromThe =>
      'Slet denne aktivitet? Den forbliver slettet, også når dine enheder synkroniserer igen. Du kan gendanne den i Indstillinger under Senest slettet.';

  @override
  String get howDidThisSessionGo =>
      'Hvordan gik denne session, og hvad betyder den for mine næste dage?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Nuværende $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings => 'Opsæt i træningsindstillingerne';

  @override
  String get couldNotLoadHeatData =>
      'Kunne ikke indlæse varmedata – tryk for detaljer';

  @override
  String get loadingHeatHistory => 'Indlæser varmehistorik …';

  @override
  String get noHeatDataYet => 'Ingen varmedata endnu';

  @override
  String optimalLowHigh(Object low, Object high) {
    return 'Optimalt $low–$high';
  }

  @override
  String optimalLowHighTrimp(Object low, Object high) {
    return 'Optimalt: $low–$high TRIMP';
  }

  @override
  String get targetUnavailableSyncTrainingHistory =>
      'Mål utilgængeligt – synkroniser træningshistorikken';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'Træningen tællede med i varmeakkumuleringen.';

  @override
  String get workoutDidNotAddHeat =>
      'Træningen tilføjede ikke varmeakkumulering.';

  @override
  String get performanceTime => 'Præstation / Tid';

  @override
  String get performanceDistance => 'Præstation / Distance';

  @override
  String get noRecordedRoute => 'Ingen registreret rute';

  @override
  String get zoomIn => 'Zoom ind';

  @override
  String get zoomOut => 'Zoom ud';

  @override
  String get fitRoute => 'Tilpas rute';

  @override
  String get fullscreenMap => 'Kort i fuld skærm';

  @override
  String get openstreetmapContributors2 => 'OpenStreetMap-bidragydere';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence er ikke tilgængelig. Viser et resumé uden AI.';

  @override
  String get generateAiBriefing => 'Generere AI-briefing?';

  @override
  String get retryAiBriefing => 'Prøv AI-briefing igen';

  @override
  String get generateBriefing => 'Generer briefing';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Diskutér denne briefing med mig, og foreslå den bedste næste handling.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return 'Hvorfor denne anbefaling? Hvilke af mine tal og hvilke huller i data førte til den, og hvad ville ændre den?\n\n$text';
  }

  @override
  String get avg2 => 'Gns.';

  @override
  String get peak2 => 'Top';

  @override
  String get notEnoughContinuousReadingsFor =>
      'Ikke nok sammenhængende målinger til et gennemsnit.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Registreret dækning: $inHours t $inMinutes min · tidsvægtet gennemsnit';
  }

  @override
  String get lying => 'Liggende';

  @override
  String get noHrvReadingsInThis => 'Ingen HRV-målinger i denne periode';

  @override
  String get overnightHrvComesFromYour =>
      'HRV om natten kommer fra dit ur, spotmålinger fra Polar H10 (RMSSD). Metoderne er forskellige: sammenlign tendenser, ikke enkeltværdier.';

  @override
  String get noReadings => 'Ingen målinger';

  @override
  String get whenDidTheWorkoutStart => 'Hvornår startede træningen?';

  @override
  String get whenDidItEnd => 'Hvornår sluttede den?';

  @override
  String get last3Months => 'Seneste 3 måneder';

  @override
  String get lastYear => 'Seneste år';

  @override
  String lastDaysDays(Object days) {
    return 'Seneste $days dage';
  }

  @override
  String get monthView => 'Månedsvisning';

  @override
  String get syncing => 'Synkroniserer';

  @override
  String get trendUnavailable => 'Tendens utilgængelig';

  @override
  String get stable => 'Stabil';

  @override
  String get increasing => 'Stigende';

  @override
  String get decreasing => 'Faldende';

  @override
  String get unclear => 'Uklar';

  @override
  String get notComparable => 'Ikke sammenlignelig';

  @override
  String get waitingForAfter => 'Venter på efter';

  @override
  String get afterOnly => 'Kun efter';

  @override
  String get waitingForTheActualWorkout =>
      'Venter på træningens faktiske slutning.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Påmindelse omkring $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'Påmindelsen er klar. Mål, når du er klar.';

  @override
  String get thisReminderIsNoLonger =>
      'Denne påmindelse er ikke længere aktuel. Åbn træningen for at se dine målinger.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Før $fixed millisekunder. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'Efter $fixed millisekunder';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Ændring $deltaMs millisekunder, $deltaPercent procent.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'Ingen måling før træning registreret.';

  @override
  String get notMeasuredYet => 'Endnu ikke målt';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Udeladt fra sammenligningen: $excludedTotal træninger ($c).';
  }

  @override
  String get notFromThisWorkout => 'Ikke fra denne træning';

  @override
  String get useAsBefore => 'Brug som før';

  @override
  String get useAsAfter => 'Brug som efter';

  @override
  String get beforeNotMeasured => 'Før · ikke målt';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Før · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Træning · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'Efter · endnu ikke målt';

  @override
  String afterTolocal(Object toLocal) {
    return 'Efter · $toLocal';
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
    return 'Dine lignende træninger ($eligible, $toLocal–$toLocal2): median $medianMs ms, midterste halvdel $q1Ms til $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => 'Hvor hårdt føltes det? (RPE)';

  @override
  String get loadMetric => 'Belastning';

  @override
  String get clearAction => 'Ryd';

  @override
  String get routeFinish => 'Mål';

  @override
  String get month2 => 'MÅNED';

  @override
  String get week2 => 'UGE';

  @override
  String get quarter => 'KVARTAL';

  @override
  String get year => 'ÅR';

  @override
  String get easy3 => 'LET';

  @override
  String get mod => 'MOD.';

  @override
  String get hard => 'HÅRD';

  @override
  String get protocol => 'PROTOKOL';

  @override
  String get calculate => 'BEREGN';

  @override
  String get warmUp => 'OPVARMNING';

  @override
  String get coolDown => 'NEDKØLING';

  @override
  String get ftpCycling => 'FTP cykling';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'DENNE UGE · INDTIL NU';

  @override
  String get duration2 => 'VARIGHED';

  @override
  String get distance2 => 'DISTANCE';

  @override
  String get sport2 => 'SPORTSGREN';

  @override
  String get repeatSets => 'GENTAGELSESSÆT';

  @override
  String get aboutThisWorkout => 'OM DENNE TRÆNING';

  @override
  String get workoutStructure => 'TRÆNINGSSTRUKTUR';

  @override
  String get health2 => 'SUNDHED';

  @override
  String get high2 => 'HØJ';

  @override
  String get elevated => 'FORHØJET';

  @override
  String get normal => 'NORMAL';

  @override
  String get tomorrow => 'I MORGEN';

  @override
  String get skipped2 => 'SPRUNGET OVER';

  @override
  String get weeklyPlan => 'UGEPLAN';

  @override
  String get activityLog3 => 'AKTIVITETSLOG';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'SPRUNGET OVER · $toUpperCase';
  }

  @override
  String get primaryZone => 'HOVEDZONE';

  @override
  String get coachingCues => 'TRÆNERTIPS';

  @override
  String get targets => 'MÅL';

  @override
  String get adaptation => 'TILPASNING';

  @override
  String get done2 => 'FÆRDIG';

  @override
  String get notRecorded2 => 'IKKE REGISTRERET';

  @override
  String get planned => 'PLANLAGT';

  @override
  String get extra => 'EKSTRA';

  @override
  String get optimal2 => 'OPTIMAL';

  @override
  String get qualified => 'KVALIFICERET';

  @override
  String get temp => 'TEMP.';

  @override
  String get humidity2 => 'LUFTFUGTIGHED';

  @override
  String get pressure => 'LUFTTRYK';

  @override
  String get wetBulb => 'VÅD TEMP.';

  @override
  String get paceMinKm => 'Tempo (min/km)';

  @override
  String get speedKmH => 'Fart (km/t)';

  @override
  String get elevationM => 'Højde (m)';

  @override
  String get powerW => 'EFFEKT (W)';

  @override
  String get performanceTime2 => 'PRÆSTATION / TID';

  @override
  String get performanceDistance2 => 'PRÆSTATION / DISTANCE';

  @override
  String get load2 => 'BELASTNING';

  @override
  String get day2 => 'DAG';

  @override
  String get allTime => 'SAMLET';

  @override
  String get hrvAroundThisWorkout2 => 'HRV omkring denne træning. ';

  @override
  String get lowReserve => 'LAV RESERVE';

  @override
  String get goodReserve => 'GOD RESERVE';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Seneste måling kl. $toLocal';
  }

  @override
  String get weeklyAvg => 'UGEGENNEMSNIT';

  @override
  String get monthlyAvg => 'MÅNEDSGENNEMSNIT';

  @override
  String get systolic2 => 'SYSTOLISK';

  @override
  String get diastolic2 => 'DIASTOLISK';

  @override
  String get hourlyVariation => 'TIMEVARIATION';

  @override
  String get dailyVariation => 'DØGNVARIATION';

  @override
  String get sys2 => 'SYS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'BLUETOOTH-ENHEDER';

  @override
  String get accountsServices => 'KONTI OG TJENESTER';

  @override
  String get flowLoginOptional => 'FLOW-LOGIN (VALGFRIT)';

  @override
  String get polarFlowLogin => 'POLAR FLOW-LOGIN';

  @override
  String get raceGoal => 'LØBSMÅL';

  @override
  String get experienceLevel => 'ERFARINGSNIVEAU';

  @override
  String get weeklySchedule2 => 'UGEPLAN';

  @override
  String get sessionsPerDay2 => 'SESSIONER PR. DAG';

  @override
  String get aboutYou => 'OM DIG';

  @override
  String get yourActivities2 => 'DINE AKTIVITETER';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Seneste måling kl. $timestamp';
  }

  @override
  String get poorSleep => 'DÅRLIG SØVN';

  @override
  String get fairSleep => 'MIDDEL SØVN';

  @override
  String get goodSleep => 'GOD SØVN';

  @override
  String get hoursOfSleep => 'TIMERS SØVN';

  @override
  String get sleepNeeded => 'NØDVENDIG SØVN';

  @override
  String get deepSleep => 'DYB SØVN';

  @override
  String get sleepRem => 'REM-SØVN';

  @override
  String get sleepEfficiency => 'EFFEKTIVITET';

  @override
  String get sleepFellAsleep => 'FALDT I SØVN';

  @override
  String get sleepWokeUp => 'VÅGNEDE';

  @override
  String get exercises2 => 'ØVELSER';

  @override
  String get strengthSummary => 'STYRKERESUMÉ';

  @override
  String get strengthDraft => 'STYRKE · KLADDE';

  @override
  String get strengthFinishedWithGaps => 'STYRKE · AFSLUTTET MED HULLER';

  @override
  String get strength2 => 'STYRKE';

  @override
  String get wind => 'VIND';

  @override
  String get sun2 => 'SOL';

  @override
  String get cloud => 'SKYER';

  @override
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt) {
    return 'Data: $source · Opdateret $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'NU';

  @override
  String get awake => 'VÅGEN';

  @override
  String get light => 'LET';

  @override
  String get deep2 => 'DYB';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'HTTP-klienter';

  @override
  String get gpsLocation => 'GPS-placering';

  @override
  String get hdlCholesterol => 'HDL-kolesterol';

  @override
  String get ldlCholesterol => 'LDL-kolesterol';

  @override
  String get raceName => 'LØBSNAVN';

  @override
  String get mtb => 'MTB';

  @override
  String get distanceKm => 'Distance (km)';

  @override
  String get priority => 'PRIORITET';

  @override
  String get elevationGainM => 'Stigning (m)';

  @override
  String get targetTime => 'MÅLTID';

  @override
  String get raceDate => 'LØBSDATO';

  @override
  String get participation => 'DELTAGELSE';

  @override
  String get whatIWantFromIt => 'HVAD JEG VIL HAVE UD AF DET';

  @override
  String periodTimeline(Object period) {
    return '$period · FORLØB';
  }

  @override
  String get tabPlan => 'PLAN';

  @override
  String get tabLoad => 'LOAD';

  @override
  String get tabCoach => 'TRÆNER';

  @override
  String get hrDriftTestLt1 => 'PULSDRIFTTEST – LT1';

  @override
  String get asSentByGarmin => 'SOM SENDT AF GARMIN';

  @override
  String get noData2 => 'INGEN DATA';

  @override
  String get noTarget => 'INTET MÅL';

  @override
  String get noHeatLoad => 'INGEN VARMEBELASTNING';

  @override
  String get hrBpm => 'Puls (bpm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'AI-briefing er ikke tilgængelig. Viser et resumé uden AI.';

  @override
  String get uvIndex2 => 'UV-INDEKS';

  @override
  String get aiBriefing => 'AI-briefing';

  @override
  String get uiFrameworkByGoogle => 'UI-framework fra Google';

  @override
  String get unableToLoadData => 'Kunne ikke indlæse data';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Restitution $recovery / 100. Søvn $sleep / 100. Dagens træningsbelastning er $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Morgenbriefing';

  @override
  String get lunchBriefing => 'Frokostbriefing';

  @override
  String get afternoonBriefing => 'Eftermiddagsbriefing';

  @override
  String get eveningBriefing => 'Aftenbriefing';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence kunne ikke give et brugbart svar: den gentog sig selv eller dine data. Omformulér spørgsmålet, eller vælg en anden AI-udbyder i indstillingerne.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence kunne ikke svare. Prøv igen.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence er ikke tilgængelig på denne enhed.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence afviste forespørgslens sprog. Prøv et kort spørgsmål på engelsk. Tjek også sprogindstillingerne for iPhone og Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence kunne ikke rumme denne forespørgsel. Prøv et kortere spørgsmål.';

  @override
  String get messageTooLongForApple =>
      'Denne besked er for lang til Apple Intelligence. Forkort den, og send igen.';

  @override
  String get vo2maxRunning => 'VO₂max løb';

  @override
  String get vo2maxCycling => 'VO₂max cykling';

  @override
  String get vo2maxPaceLabel => 'VO₂max-tempo';

  @override
  String get lt1Threshold => 'LT1-tærskel';

  @override
  String get lt2Threshold => 'LT2-tærskel';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value t sidste uge';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km sidste uge';
  }

  @override
  String get thirtyMinuteTimeTrial => '30-minutters tidskørsel';

  @override
  String thirtyMinTtDate(Object date) {
    return '30-min TT · $date';
  }

  @override
  String get yesterday2 => 'I GÅR';

  @override
  String get briefHeadGreen => 'Du er godt restitueret.';

  @override
  String get briefHeadYellow => 'Du er lidt belastet.';

  @override
  String get briefHeadRed => 'Du er tydeligt belastet.';

  @override
  String briefMain(Object reasons) {
    return 'Hovedårsager: $reasons.';
  }

  @override
  String get briefAllClear => 'Ingen af dine værdier viser et advarselssignal.';

  @override
  String get briefAdviceGreen => 'Træn som planlagt.';

  @override
  String get briefAdviceYellow =>
      'Behold din plan, men tilføj ingen ekstra intensitet.';

  @override
  String get briefAdviceRed => 'Restitution først: tag en let dag eller hvil.';

  @override
  String get briefProposalShorter =>
      'Fjelia foreslår at gøre dagens træninger kortere og lettere; se forslaget.';

  @override
  String get briefProposalRest =>
      'Fjelia foreslår at springe en træning over i dag; se forslaget.';

  @override
  String get briefProposalReplan =>
      'Fjelia foreslår at bygge din træningsplan op på ny; se forslaget.';

  @override
  String get briefReasonHrvLow => 'lav søvn-HRV';

  @override
  String get briefReasonHrvHigh => 'høj søvn-HRV';

  @override
  String get briefReasonRhrUp => 'forhøjet hvilepuls';

  @override
  String get briefReasonRhrDown => 'lav hvilepuls';

  @override
  String get briefReasonSleepShort => 'for lidt søvn';

  @override
  String get briefReasonSleepGood => 'søvnbehovet er dækket';

  @override
  String get briefReasonEnergyLow => 'lidt energi';

  @override
  String get briefReasonEnergyHigh => 'god energi';

  @override
  String get briefReasonStressHigh => 'højt stressniveau';

  @override
  String get briefReasonRespHigh => 'forhøjet respirationsfrekvens';

  @override
  String get briefReasonSpo2Low => 'lavt ilt i blodet';

  @override
  String get briefReasonSkinTempOff => 'usædvanlig hudtemperatur';

  @override
  String get briefReasonFormTired => 'ophobet træningstræthed';

  @override
  String get briefReasonFormVeryTired => 'meget høj træningstræthed';

  @override
  String get briefReasonFormFresh => 'frisk og udhvilet';

  @override
  String get briefTrainingHrvUp =>
      'Din HRV steg efter træningen, et godt tegn.';

  @override
  String get briefTrainingHrvDown =>
      'Din HRV faldt efter træningen, et mindre godt tegn.';

  @override
  String get reminderNeedsNotifications =>
      'Påmindelsen kræver notifikationer. Tillad dem for Fjelia i systemindstillingerne, og slå den til igen.';

  @override
  String get whatDidYouHave => 'Hvad indtog du?';

  @override
  String get intakeSomething => 'Jeg indtog noget';

  @override
  String get intakeNothing => 'Intet';

  @override
  String get totalIntake => 'Samlet indtag';

  @override
  String get carbsLabel => 'Kulhydrater';

  @override
  String get fluidLabel => 'Væske';

  @override
  String get sodiumLabel => 'Natrium';

  @override
  String get caffeineLabel => 'Koffein';

  @override
  String get detailsOptional => 'Detaljer (valgfrit)';

  @override
  String atMinute(Object minute) {
    return 'minut $minute';
  }

  @override
  String get nothingAddedYet =>
      'Intet tilføjet endnu. Tilføj, hvad du spiste eller drak, eller vælg “Intet”.';

  @override
  String get followFocusWeek => 'Hvad skal jeg fokusere på i denne uge?';

  @override
  String get followRecoveryTrend => 'Hvordan udvikler min restitution sig?';

  @override
  String get followLoadTooHigh => 'Er min træningsbelastning for høj?';

  @override
  String get followImproveSleep => 'Hvad ville forbedre min søvn?';

  @override
  String get followIntervalsFeel => 'Hvordan skal intervallerne føles?';

  @override
  String get followTiredToday => 'Hvad hvis jeg er træt i dag?';

  @override
  String get followEatBefore => 'Hvad skal jeg spise før?';

  @override
  String get followAdjustToday => 'Skal jeg justere den i dag?';

  @override
  String get followNextDays => 'Hvad betyder det for mine næste dage?';

  @override
  String get followCompareSimilar =>
      'Hvordan er det i forhold til lignende sessioner?';

  @override
  String get followRecover => 'Hvad skal jeg gøre for at restituere?';

  @override
  String get followIntensityRight => 'Var intensiteten rigtig?';

  @override
  String get statusPlanned => 'Planlagt';

  @override
  String get statusAdapted => 'Tilpasset';

  @override
  String get statusCompleted => 'Gennemført';

  @override
  String get statusRest => 'Hvile';

  @override
  String loadValue(Object value) {
    return 'Belastning $value';
  }

  @override
  String get actIntensityEasy => 'Det var en let aerob session.';

  @override
  String get actIntensityModerate => 'Det var en moderat session.';

  @override
  String get actIntensityHard => 'Det var en hård session.';

  @override
  String get actIntensityUnknown => 'Sessionen er registreret.';

  @override
  String get actLenLonger => 'Den var længere end dine lignende sessioner.';

  @override
  String get actLenShorter => 'Den var kortere end dine lignende sessioner.';

  @override
  String get actLoadHigher => 'Belastningen var højere end normalt.';

  @override
  String get actLoadLower => 'Belastningen var lavere end normalt.';

  @override
  String get actLoadSame => 'Belastningen var omtrent som normalt.';

  @override
  String get actHrLower =>
      'Din puls var lavere end normalt, det føltes lettere.';

  @override
  String get actHrHigher =>
      'Din puls var højere end normalt, det føltes hårdere.';

  @override
  String get actAdviceUnknown =>
      'Planlæg dine næste dage efter, hvordan du har det.';

  @override
  String briefOutlookRest(Object days) {
    return 'Med omkring $days rolige dage er din form tilbage i det optimale område.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'Først $first ($firstWhen), derefter $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'Først $first, derefter $second, helst med nogle timers mellemrum.';
  }

  @override
  String get briefOutlookLongRest =>
      'Din form har brug for mere end nogle få rolige dage for at komme sig.';

  @override
  String get briefOutlookPlanTired =>
      'Hvis du følger planen, forbliver din form lav de næste dage.';

  @override
  String get localQwen => 'Qwen3.5 · lokal';

  @override
  String get localModelDescription =>
      'Valgfri Qwen3.5, 4-bit MLX. Download én gang, og brug chat og opsummeringer på denne enhed uden API-nøgle. Dine sundhedsdata bliver på denne enhed.';

  @override
  String localModelSizeMb(Object megabytes) {
    return '$megabytes MB download · der kræves ekstra hukommelse under brug.';
  }

  @override
  String get localModelDownload => 'Download model';

  @override
  String get localModelResumeDownload => 'Fortsæt download';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total MB';
  }

  @override
  String get localModelInstalled => 'Downloadet · tilgængelig offline';

  @override
  String get localModelRemove => 'Slet model';

  @override
  String get localModelUnsupported =>
      'Denne MLX-model kræver en iPhone med iOS 17 eller nyere og en A14-chip eller nyere. Ældre enheder understøttes ikke.';

  @override
  String get localModelMemoryUnsupported =>
      'Denne enhed har ikke nok hukommelse til at køre den lokale model.';

  @override
  String get localModelDownloadFailed =>
      'Download mislykkedes. Prøv igen; komplette filer bevares.';

  @override
  String get localModelDownloadFirst =>
      'Download først Qwen under Indstillinger → AI og mere.';

  @override
  String get localModelContextTooLong =>
      'Denne samtale er for lang til den lokale model. Start en ny chat, eller forkort spørgsmålet.';

  @override
  String get localModelBusy =>
      'Den lokale model besvarer en anden forespørgsel. Prøv igen om lidt.';

  @override
  String get localModelInterrupted =>
      'Lokal generering blev afbrudt. Hold Fjelia åben, og prøv igen.';

  @override
  String get localModelCouldNotAnswer =>
      'Den lokale model kunne ikke svare. Tjek modellen under Indstillinger → AI og mere, og prøv igen.';

  @override
  String get localModelBriefingUnavailable =>
      'Lokal AI-opsummering er utilgængelig. Viser appens opsummering.';

  @override
  String get localModelInfo => 'Modeldetaljer og licens';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Kræver mindst $gigabytes GB arbejdshukommelse.';
  }

  @override
  String get localModelIPhone18 => '4B er tilgængelig på iPhone 18 og nyere.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Der er planlagt $count træningspas i dag.',
      one: 'Der er planlagt 1 træningspas i dag.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'Modellens svar modsiger dataene. Her er Fjelias opsummering:';

  @override
  String get coachSevenDayAverage => '7-dages gennemsnit';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Søvnbehov: $need t; underskud: $shortfall t.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Aktuel form (TSB): $value point.';
  }

  @override
  String get aiOnboardingStep => 'Trin 2 af 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nPå din måde.';

  @override
  String get aiOnboardingSubtitle =>
      'Gør dine sundhedsdata til råd om bedre træning og restitution.';

  @override
  String get aiOnboardingChoose => 'KONFIGURER FJELIAAI';

  @override
  String get aiOnboardingFreeDetail => 'Gratis · Ingen AI-konto nødvendig';

  @override
  String get aiOnboardingFreeBody => 'AI i skyen til træning og restitution.';

  @override
  String get aiOnboardingRecommended => 'Anbefalet';

  @override
  String get aiOnboardingOnDevice => 'På din enhed';

  @override
  String get aiOnboardingLocalBody =>
      'Dine AI-forespørgsler bliver på denne enhed.';

  @override
  String get aiOnboardingUnavailable => 'Ikke tilgængelig lige nu';

  @override
  String get aiOnboardingMore => 'Flere AI-modeller';

  @override
  String get aiOnboardingMoreBody => 'Lokal Qwen eller din egen cloududbyder';

  @override
  String get aiOnboardingConsent =>
      'Cloudforespørgsler kræver din bekræftelse.';

  @override
  String get aiOnboardingError =>
      'Dit AI-valg kunne ikke gemmes eller indlæses. Prøv igen.';

  @override
  String get aiOnboardingWithout => 'Fortsæt uden AI';

  @override
  String get aiOnboardingConfigure => 'Konfigurer model';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Fortsæt med $provider';
  }

  @override
  String get aiOnboardingChangeLater =>
      'Du kan altid ændre dette i indstillingerne.';

  @override
  String get creditsAndLicenses => 'Licenser og tak';

  @override
  String get bioAgeActivity => 'Aktivitet';

  @override
  String get bioAgeActivityBasis => 'Aktivitetsdata · seneste 7 dage';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes minutters udholdenhed (ur og aktiviteter)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes gangminutter anslået ud fra skridt';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Data for $days af 7 dage';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Antagelse: 100 skridt ≈ 1 gangminut. Daglige skridttal viser hverken tempo eller intensitet. Registrerede minutter har forrang hver dag; skridtene fra samme dag tælles ikke med igen.';

  @override
  String get bioAgeActivityIncomplete =>
      'Der mangler aktivitetsdata. Aktivitetens bidrag i år beregnes først, når alle 7 dage har data.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'Aktiviteten indeholder anslået gangtid.';

  @override
  String get bioAgeActivityUnknownLabel => 'Aktivitetsdata er ufuldstændige';

  @override
  String get mixTitle => 'Bland en drik';

  @override
  String get mixMyBottle => 'Bland min flaske';

  @override
  String get mixRecipes => 'Opskrifter';

  @override
  String get mixIngredients => 'Ingredienser';

  @override
  String get mixAddIngredient => 'Tilføj ingrediens';

  @override
  String get mixBottle => 'Flaske';

  @override
  String get mixFilledWithWater => 'fyldt op med vand';

  @override
  String mixPerBottle(String ml) {
    return 'pr. $ml ml flaske';
  }

  @override
  String get mixStrength => 'Koncentration';

  @override
  String get mixRatio => 'Glukose : fruktose';

  @override
  String get mixGlucose => 'Glukose';

  @override
  String get mixFructose => 'Fruktose';

  @override
  String get mixGlucoseOnly => 'Kun glukose';

  @override
  String get mixGentle => 'Skånsom for maven – op til 8 %.';

  @override
  String get mixStrong => 'Koncentreret – kun med en trænet mave.';

  @override
  String get mixTooStrong => 'Meget koncentreret – tilsæt vand.';

  @override
  String get mixNoFructoseHint =>
      'Kun glukose: over cirka 60 g kulhydrat i timen bør du tilsætte fruktose (sukker) – omkring 2:1 optages bedre.';

  @override
  String get mixFructoseHeavyHint =>
      'Mere fruktose end glukose kan give maveproblemer – tilsæt maltodextrin eller druesukker.';

  @override
  String get mixSpoonNote =>
      'Skeer er forskellige. Vej din ske én gang, eller brug gram for præcise værdier.';

  @override
  String get mixTooMuchLiquid =>
      'Juice og cola alene er mere, end flasken kan rumme – gør flasken større.';

  @override
  String get mixAddToIntake => 'Tilføj til indtag';

  @override
  String get mixUseAsBottle => 'Brug som min flaske';

  @override
  String get mixDefaultName => 'Drikkeblanding';

  @override
  String get mixEmpty => 'Vælg en opskrift eller tilføj en ingrediens.';

  @override
  String get mixRemove => 'Fjern';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Gemt som din flaske: $carbs g kulhydrat pr. $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodextrin';

  @override
  String get mixSugar => 'Sukker';

  @override
  String get mixDextrose => 'Druesukker';

  @override
  String get mixHoney => 'Honning';

  @override
  String get mixSalt => 'Salt';

  @override
  String get mixOrangeJuice => 'Appelsinjuice';

  @override
  String get mixAppleJuice => 'Æblejuice';

  @override
  String get mixCola => 'Cola';

  @override
  String get unitTspLevel => 'struken tsk';

  @override
  String get unitTspHeaped => 'topfyldt tsk';

  @override
  String get unitTbspLevel => 'struken spsk';

  @override
  String get unitTbspHeaped => 'topfyldt spsk';

  @override
  String get unitPinch => 'knivspids';

  @override
  String get unitTsp => 'tsk';

  @override
  String get unitTbsp => 'spsk';

  @override
  String get mixRecipeMaltoSugar => 'Malto + sukker 2:1';

  @override
  String get mixRecipeJuice => 'Juice med vand';

  @override
  String get mixRecipeJuicePlus => 'Juice med vand + malto';

  @override
  String get mixRecipeCola => 'Cola med vand';

  @override
  String get missedWorkoutTitle => 'Stadig på planen i dag';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. Stadig i dag, flytte eller springe over?';
  }

  @override
  String get stillToday => 'Stadig i dag';

  @override
  String get moveWorkoutAction => 'Flyt…';

  @override
  String get missedWorkoutChannel => 'Glemte træninger';

  @override
  String get missedWorkoutChannelDescription =>
      'Aftenpåmindelse om planlagte træninger, der stadig er åbne';

  @override
  String get missedWorkoutReminder => 'Påmindelse om glemt træning';

  @override
  String get missedWorkoutReminderSubtitle =>
      'Om aftenen, hvis en planlagt træning stadig er åben';

  @override
  String get moveWithinDays => 'Flyt inden for';

  @override
  String daysN(int count) {
    return '$count dage';
  }

  @override
  String get notificationsAreOff =>
      'Notifikationer er slået fra for Fjelia. Tillad dem for at få denne påmindelse.';

  @override
  String get openNotificationSettings => 'Åbn indstillinger for notifikationer';

  @override
  String get allowNotifications => 'Tillad notifikationer';

  @override
  String get openWorkoutToday => 'Stadig åbent i dag';

  @override
  String get checkingForWorkout => 'Leder efter din træning…';

  @override
  String get alreadyDone => 'Allerede klaret ✓';

  @override
  String get alreadyDoneBody =>
      'Din træning er registreret. Intet tilbage i dag.';

  @override
  String get dropIt => 'Drop den';

  @override
  String askCoachSends(String provider) {
    return 'Sender din træningsoversigt til $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI tænker…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI kunne ikke svare. Forslaget ovenfor gælder stadig.';

  @override
  String get whySkip => 'Hvorfor springe over?';

  @override
  String get skipReasonIllness => 'Sygdom';

  @override
  String get skipReasonInjury => 'Skade eller smerte';

  @override
  String get skipReasonFatigue => 'Træthed';

  @override
  String get skipReasonNoTime => 'Ingen tid';

  @override
  String get skipReasonTravel => 'Rejse';

  @override
  String get skipReasonConditions => 'Forhold';

  @override
  String get skipReasonMyChoice => 'Mit valg';

  @override
  String get onbReminderTitle => 'Hold kursen';

  @override
  String get onbReminderSubtitle =>
      'Er en planlagt træning stadig åben om aftenen, minder Fjelia dig om det én gang, så du stadig kan tage den, flytte den eller springe over.';

  @override
  String get onbExampleWorkout => 'Rolig løbetur (45 min)';

  @override
  String get onbReminderToggle => 'Påmindelse om aftenen';

  @override
  String get onbReminderTime => 'Mind mig om kl.';

  @override
  String get onbReminderFootnote =>
      'Du kan ændre det når som helst under Indstillinger → Træning.';

  @override
  String get nowLabel => 'nu';

  @override
  String get coachSuggests => 'FjeliaAI foreslår';

  @override
  String get suggestionLabel => 'Forslag';

  @override
  String get askCoachShort => 'Spørg FjeliaAI';

  @override
  String get otherDay => 'Anden dag';

  @override
  String get skipEllipsis => 'Spring over…';

  @override
  String get pickADay => 'Tryk på en dag ovenfor';

  @override
  String get dayDoesNotFit => 'Den dag passer ikke ind i planen.';

  @override
  String get planUpdated => 'Planen er opdateret';

  @override
  String get missedTodayTag => 'glemt i dag';

  @override
  String summaryMove(String day) {
    return 'Flyt den til $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Flyt den til $day, indendørs – der er meldt regn.';
  }

  @override
  String get summaryDropEasy =>
      'Drop den – en rolig træning er ikke værd at tage igen.';

  @override
  String summaryDropNoDay(int days) {
    return 'Drop den – ingen dag passer de næste $days dage.';
  }

  @override
  String get tagIndoor => 'inde';

  @override
  String get tagEasier => 'lettere';

  @override
  String get tagRecovery => 'restitution';

  @override
  String summaryMoveEasier(String day) {
    return 'Flyt den til $day, lidt lettere – den ligger ved siden af en hård dag.';
  }

  @override
  String get briefRestDayToday => 'I dag er en planlagt hviledag.';

  @override
  String briefAwayToday(String kind) {
    return 'Registreret i dag: $kind, ingen træning.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Registreret i morgen: $kind, ingen træning.';
  }

  @override
  String get briefRestDayTomorrow => 'I morgen er en planlagt hviledag.';

  @override
  String briefBackFrom(String kind) {
    return 'Første uge efter $kind: let og kort.';
  }

  @override
  String get restDayPlannedNote => 'Restitution er en del af din plan.';

  @override
  String get restDayTitle => 'Hviledag';

  @override
  String get importActivityFile => 'Importér aktivitetsfil';

  @override
  String get activityFileImportHint =>
      'FIT-, GPX- eller TCX-filer (også zippede, som Garmin Connect eksporterer dem) fra en cykelcomputer, Zwift, Strava eller en anden app. Du kan også dele en fil til Fjelia fra appen Filer eller delingsmenuen.';

  @override
  String get chooseActivityFiles => 'Vælg filer';

  @override
  String get chooseOtherFiles => 'Vælg andre filer';

  @override
  String get activityFileUnreadable => 'Ikke en læsbar aktivitetsfil';

  @override
  String get activityFileAlreadyImported => 'Allerede importeret';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Findes allerede i Fjelia fra $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importér $count aktiviteter',
      one: 'Importér $count aktivitet',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiviteter importeret.',
      one: '$count aktivitet importeret.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'Fil';

  @override
  String get dfaAlpha1Title => 'Aerob tærskel (DFA α1)';

  @override
  String get dfaHrvt1 => 'Aerob tærskel (HRVT1)';

  @override
  String get dfaHrvt2 => 'Anaerob tærskel (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % af træningen under din aerobe tærskel (α1 ≥ 0,75).';
  }

  @override
  String get dfaNoThreshold =>
      'Træningen krydsede ikke en tærskel tydeligt. En trappetest, eller en træning der bygger op fra let til hårdt, giver et estimat.';

  @override
  String get dfaNoProgression =>
      'Intet tærskelestimat: ikke et progressivt løb. Tærskler kommer kun fra pas, der bygger op fra let til hårdt, fx 10 min opvarmning og derefter lidt hurtigere hvert 3. min.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats slag · $artifacts % artefakter';
  }

  @override
  String get dfaArtifactsHigh =>
      'Mange artefakter: tjek at pulsbæltet sidder fast og at elektroderne er fugtige.';

  @override
  String get dfaExplainer =>
      'Fra slag-til-slag-data fra et pulsbælte. α1 omkring 1 er let, 0,75 markerer den aerobe tærskel og 0,5 den anaerobe. Et estimat, ikke en labtest.';

  @override
  String get thresholdOrderNote =>
      'Fjelia finder selv LT1 og LT2 ud fra din træning og sammenligner alle kilder: først din træning og appens egne tests, så dit ur, så DFA α1 over flere træninger og derefter Polar-profilen og formler. Intet ændres, før du anvender det.';

  @override
  String thresholdInUse(String value) {
    return 'I brug: $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Forslag: $value fra $source';
  }

  @override
  String get keepCurrent => 'Behold';

  @override
  String get lt2Cycling => 'LT2 · Cykling';

  @override
  String get thresholdSourceTt => '30-minutters enkeltstart';

  @override
  String get thresholdSourceDrift => 'Pulsdrift-test';

  @override
  String get thresholdSourceDfaRamp => 'DFA α1-trappetest';

  @override
  String get rampTestsSetting => 'Trappetest i planen';

  @override
  String get rampTestsSettingHint =>
      'Cirka hver 4. uge, sidst i en restitutionsuge: tærskler fra DFA α1. Kun med brystbælte.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count træninger',
      one: 'DFA α1, $count træning',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP fra cykelture';

  @override
  String get thresholdSourcePolarProfile => 'Polar-profil';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 bpm';

  @override
  String get thresholdFormulaMaxHr => '77 % af maks. puls';

  @override
  String get thresholdStale => 'ældre end 6 måneder';

  @override
  String get thresholdsCoachLocked =>
      'Din træner styrer dine tærskler, så de kan ikke ændres her.';

  @override
  String get mediaTitle => 'Fotos og videoer';

  @override
  String get mediaAdd => 'Tilføj';

  @override
  String get mediaFromLibrary => 'Vælg fra biblioteket';

  @override
  String get mediaTakePhoto => 'Tag foto';

  @override
  String get mediaRecordVideo => 'Optag video';

  @override
  String mediaAdding(int done, int total) {
    return 'Tilføjer $done af $total …';
  }

  @override
  String get mediaMoveEarlier => 'Flyt frem';

  @override
  String get mediaMoveLater => 'Flyt tilbage';

  @override
  String get mediaDeleteTitle => 'Slet fra Fjelia?';

  @override
  String get mediaDeleteMessage =>
      'Fotoet eller videoen fjernes fra Fjelia. Originalen i dit fotobibliotek bliver.';

  @override
  String get mediaAddFailed => 'Nogle filer kunne ikke tilføjes.';

  @override
  String get mediaHint => 'Tryk for at se, hold for at flytte eller slette.';

  @override
  String get mediaShareCard => 'Del som kort';

  @override
  String get mediaShareCardHint =>
      'Træk feltet eller ruten for at flytte dem. Knib og træk billedet for at beskære det; dobbelttryk nulstiller.';

  @override
  String get shareGymPhoto => 'Foto fra fitnesscenter';

  @override
  String get shareWithoutPhoto => 'Uden foto';

  @override
  String get shareStyleGlass => 'Glas';

  @override
  String get shareStylePoster => 'Plakat';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Neon';

  @override
  String get shareStyleSticker => 'Klistermærke';

  @override
  String get shareStyleReceipt => 'Kvittering';

  @override
  String get shareStyleKpop => 'K-pop';

  @override
  String get shareStylePixel => 'Pixel';

  @override
  String get shareStyleRobot => 'Robot';

  @override
  String get shareStyleScifi => 'Sci-fi';

  @override
  String get shareStyleCard => 'Samlekort';

  @override
  String get shareStyleComic => 'Tegneserie';

  @override
  String get shareStyleOutdoor => 'Friluft';

  @override
  String get shareStyleHolo => 'Holokort';

  @override
  String get shareStyleHoloFull => 'Fuldbilledkort';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Regn om ca. $minutes min';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Det regner · tørvejr om ca. $minutes min';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Det regner, mindst $minutes min endnu';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Tørvejr de næste $minutes min';
  }

  @override
  String get sunAndMoon => 'Sol og måne';

  @override
  String get moonNew => 'Nymåne';

  @override
  String get moonWaxingCrescent => 'Tiltagende månesegl';

  @override
  String get moonFirstQuarter => 'Første kvarter';

  @override
  String get moonWaxingGibbous => 'Tiltagende måne';

  @override
  String get moonFull => 'Fuldmåne';

  @override
  String get moonWaningGibbous => 'Aftagende måne';

  @override
  String get moonLastQuarter => 'Sidste kvarter';

  @override
  String get moonWaningCrescent => 'Aftagende månesegl';

  @override
  String moonLit(int percent) {
    return '$percent % oplyst';
  }

  @override
  String daylightLength(int hours, int minutes) {
    return '$hours t $minutes min dagslys';
  }

  @override
  String h10Battery(int level) {
    return 'Batteri $level %';
  }

  @override
  String get h10BatteryUnknown => 'Batteriet er ikke læst endnu';

  @override
  String h10BatteryChecked(String date) {
    return 'Tjekket $date';
  }

  @override
  String get h10BatteryLowHint => 'Lavt: skift CR2025-knapcellen snart.';

  @override
  String get h10BatteryCheck => 'Tjek batteri';

  @override
  String get h10BatteryUnreachable =>
      'H10 svarede ikke. Tag den på (eller fugt kontakterne) og prøv igen.';

  @override
  String get shareRaceCalendar => 'Del løbskalender';

  @override
  String get raceSeasonTitle => 'Min løbssæson';

  @override
  String get raceShareStylePoster => 'Plakat';

  @override
  String get raceShareStyleTickets => 'Billetter';

  @override
  String get raceShareStyleTimeline => 'Neon-tidslinje';

  @override
  String get raceShareStyleMagazine => 'Magasin';

  @override
  String get raceShareShowTarget => 'Vis måltider';

  @override
  String get bpOptimal => 'OPTIMALT';

  @override
  String get bpHighNormal => 'HØJ NORMAL';

  @override
  String get bpLow => 'LAVT';

  @override
  String get bpLowHint =>
      'Lavt blodtryk: betyder kun noget, hvis du bliver svimmel.';

  @override
  String get waistCircumference => 'Taljeomkreds';

  @override
  String get hipOptional => 'Hofte (valgfri)';

  @override
  String get waistToHeightRatio => 'Talje-højde-forhold';

  @override
  String get waistToHipRatio => 'Talje-hofte-forhold';

  @override
  String get waistRiskLow => 'Meget slank';

  @override
  String get waistRiskHealthy => 'Sund';

  @override
  String get waistRiskIncreased => 'Øget risiko';

  @override
  String get waistRiskHigh => 'Høj risiko';

  @override
  String get waistHowToMeasure =>
      'Mål om morgenen, stående, efter udånding: taljen midt mellem nederste ribben og toppen af hoftebenet, hoften på det bredeste sted.';

  @override
  String get waistNeedsHeight =>
      'Tilføj din højde under Indstillinger → Profil.';

  @override
  String get waistNeedsHip => 'Mål din hofte én gang for WHR.';

  @override
  String get waistSyncsProfile =>
      'Den nyeste måling er også din talje i indstillingerne.';

  @override
  String get waistChange30d => '30 dage';

  @override
  String get waistChange90d => '90 dage';

  @override
  String get waistChange1y => '1 år';

  @override
  String get waistDeleteText => 'Dette sletter den valgte taljemåling.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · hofte $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Hofte $hip cm';
  }

  @override
  String get whtrTargetHint => 'Hold taljen under halvdelen af din højde.';

  @override
  String get noWaistYet => 'Ingen talje målt endnu.';

  @override
  String get enterValidWaist => 'Indtast talje og hofte mellem 20 og 300 cm.';

  @override
  String get waistFromProfile => 'Fra din profil, uden dato';

  @override
  String get phaseBase => 'GRUNDLAG';

  @override
  String get phaseBuild => 'OPBYGNING';

  @override
  String get phasePeak => 'TOP';

  @override
  String get phaseTaper => 'NEDTRAPNING';

  @override
  String get phaseRecovery => 'RESTITUTION';

  @override
  String get phaseRace => 'LØB';

  @override
  String get sessionTypeKey => 'NØGLE';

  @override
  String get sessionTypeLong => 'LANG';

  @override
  String get sessionTypeRecovery => 'RESTITUTION';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'UDHOLDENHED';

  @override
  String get sessionTypeStrength => 'STYRKE';

  @override
  String get sessionTypeYoga => 'YOGA';

  @override
  String get sessionStatusCompleted => 'GENNEMFØRT';

  @override
  String get sessionStatusAdapted => 'TILPASSET';

  @override
  String get stepWarmUp => 'Opvarmning';

  @override
  String get stepCoolDown => 'Nedkøling';

  @override
  String get stepRecovery => 'Pause';

  @override
  String get stepRest => 'Hvil';

  @override
  String get stepInterval => 'Interval';

  @override
  String get stepWorkout => 'Træning';

  @override
  String stepRepeat(int n) {
    return '$n× gentag';
  }

  @override
  String get stepOpenEnded => 'Uden slut';

  @override
  String stepSeconds(int n) {
    return '$n sek.';
  }

  @override
  String get objectiveOptionalVariety =>
      'Valgfri variation, du valgte i indstillingerne';

  @override
  String get objectiveStrengthSupport =>
      'Styrke til at understøtte din træning';

  @override
  String get objectiveRecoveryCore => 'Core og stabilitet i restitutionsugen';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervaller til $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return '$sport: jævn kvalitetstræning til $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return 'Rolig $sport: restitution omkring $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return '$sport: rolig udholdenhed til $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return '$sport: langtur til $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'Ugen har $minutes min, for lidt til en langtur ($sport) til $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'Ugen har $hours t, for lidt til: $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'Ikke nok træningsdage til: $what.';
  }

  @override
  String get altMoveOneEvent => 'Flyt et af arrangementerne';

  @override
  String get altMarkOneCancelled => 'Markér et som aflyst';

  @override
  String altMakePriorityB(String goal) {
    return 'Giv $goal prioritet B';
  }

  @override
  String altSkipGoal(String goal) {
    return 'Spring $goal over';
  }

  @override
  String altTreatAsTraining(String goal) {
    return 'Brug $goal som træningsløb';
  }

  @override
  String altControlledEffort(String goal) {
    return 'Gennemfør $goal med kontrolleret indsats';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a og $b er samme dag. Kun ét kan gennemføres.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a og $b har begge prioritet A, med $gap dage imellem. Restitution efter det første og tilspidsning til det andet kræver $more dage mere.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a og $b har $gap dage imellem og overlapper med $overlap dage. $skip er markeret som fleksibel: at droppe det frigør ugerne før det andet arrangement.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a og $b har $gap dage imellem: restitutionen efter det første overlapper tilspidsningen til det andet med $overlap dage. Forberedelsen med lavest prioritet begrænses for at beskytte den anden.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a og $b har $gap dage imellem. Restitution og tilspidsning passer med $spare dage til overs, så et tilbageslag giver ikke plads.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'I $n af $of uger rummer ugens tid ikke alle de lange ture for hvert mål, så de forkortes sammen.';
  }

  @override
  String seasonAlternating(int n) {
    return 'I $n uger kan ugen ikke rumme alle lange ture; sportsgrenene skiftes.';
  }

  @override
  String seasonLongAway(int n) {
    return 'I $n uger ligger en langtur på over to en halv time på en anden dag end normalt på grund af dine hviledage og de andre træninger.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n træninger, du flyttede, ligger på en arrangementsdag eller hviledagen før. Planen lader dem ligge, hvor du satte dem.',
      one: '1 træning, du flyttede, ligger på en arrangementsdag eller hviledagen før. Planen lader den ligge, hvor du satte den.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n træninger blev udeladt, fordi de valgte træninger var længere end den tid, der var tilbage i ugen.',
      one: '1 træning blev udeladt, fordi den valgte træning var længere end den tid, der var tilbage i ugen.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n hårde træninger, du flyttede, ligger i de rolige dage efter et arrangement. Planen lader dem ligge, hvor du satte dem.',
      one: '1 hård træning, du flyttede, ligger i de rolige dage efter et arrangement. Planen lader den ligge, hvor du satte den.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'I arrangementsuger tæller arrangementet som træning, så resten af ugen er lettere.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'I $n uger rummer træningsdagene ikke alle beskyttede træninger: $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'Din historik har ingen nylig træning ($sport), så planen for $priority-målet er foreløbig.';
  }

  @override
  String get zoneRecovery => 'Restitution';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'Sendt til $provider. Kun i Fjelia: $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Tempoguide $low til $high';
  }

  @override
  String get paceGuideFromGoal => ', beregnet ud fra dit mål';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · måltempo på fladt terræn $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'Pulsen bestemmer.';

  @override
  String get moveKeyRestDay => 'hviledag';

  @override
  String get moveKeyEvent => 'arrangement';

  @override
  String get moveKeyEasyOnly => 'kun rolig';

  @override
  String get moveKeyHasSession => 'har en træning';

  @override
  String get calendarCompleted => 'Gennemført';

  @override
  String get calendarPlanned => 'Planlagt';

  @override
  String get recentlyDeleted => 'Senest slettet';

  @override
  String get recentlyDeletedExplain =>
      'Slettede aktiviteter forbliver slettet, også når dine enheder synkroniserer igen. Gendan en for at få den tilbage; kilden sender så rute og kurver igen, hvis den stadig har dem.';

  @override
  String get noDeletedActivities => 'Ingen slettede aktiviteter.';

  @override
  String activityDeleted(String name) {
    return '$name slettet';
  }

  @override
  String activityRestored(String name) {
    return '$name gendannet';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name gendannet med totalerne; kilden sender ikke længere rute og kurver.';
  }

  @override
  String deletedOn(String date) {
    return 'slettet $date';
  }

  @override
  String get restore => 'Gendan';

  @override
  String get coachWhyThisToday => 'Hvorfor denne træning i dag?';

  @override
  String get coachHowDidItGo => 'Hvordan gik denne træning?';

  @override
  String get coachWhyRestDay => 'Hvorfor er det en hviledag?';

  @override
  String get coachWhatInstead => 'Hvad skal jeg gøre i stedet?';

  @override
  String get newChat => 'Ny chat';

  @override
  String weekOfPlanned(String duration) {
    return 'af $duration planlagt';
  }

  @override
  String get weekDoneNothingPlanned => 'gennemført · ingen træninger planlagt';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration droppet';
  }

  @override
  String get importTitle => 'Importér';

  @override
  String get stravaArchive => 'Strava-arkiv';

  @override
  String get stravaArchiveZip => 'Strava-arkiv (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Hele din Strava-historik med ruter og fotos';

  @override
  String get stravaIntro =>
      'Tag hele din Strava-historik med til Fjelia: aktiviteter med rute, puls og watt samt deres fotos.';

  @override
  String get stravaHowTo =>
      'På strava.com: Indstillinger → Min konto → Download eller slet din konto → Anmod om dit arkiv. Strava sender dig en ZIP pr. e-mail; vælg den her, som den er, uden at pakke den ud.';

  @override
  String get stravaChooseZip => 'Vælg ZIP';

  @override
  String get stravaReading => 'Læser arkivet …';

  @override
  String get stravaNotArchive =>
      'Denne ZIP er ikke et Strava-kontoarkiv: activities.csv mangler.';

  @override
  String stravaFound(int count) {
    return '$count aktiviteter fundet';
  }

  @override
  String stravaWithFiles(int count) {
    return '$count med optagelse (rute og kurver)';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return '$photos fotos, $videos videoer';
  }

  @override
  String stravaAlready(int count) {
    return '$count dubletter, allerede i Fjelia eller dobbelt i Strava: kun manglende fotos tilføjes';
  }

  @override
  String stravaDeletedSkip(int count) {
    return '$count slettet tidligere, sprunget over';
  }

  @override
  String stravaNew(int count) {
    return '$count nye';
  }

  @override
  String stravaStorage(int mb) {
    return 'cirka $mb MB til fotos og videoer';
  }

  @override
  String get stravaPrivacy =>
      'Alt læses på denne enhed. Intet uploades, og der kræves intet Strava-login.';

  @override
  String stravaImportButton(int count) {
    return 'Importér $count aktiviteter';
  }

  @override
  String get stravaImporting => 'Importerer Strava-arkivet';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Aktiviteter: $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    return '$count aktiviteter importeret';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Fotos: $count importeret';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Dubletter: $count sprunget over';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Slettet tidligere: $count sprunget over';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Fejl: $count';
  }

  @override
  String get stravaKeepOpen =>
      'Du kan bruge appen imens. Hold Fjelia åben, til importen er færdig.';

  @override
  String get stravaComplete => 'Strava-import fuldført';

  @override
  String get stravaPartial => 'Strava-import ufuldstændig';

  @override
  String get stravaCancelled => 'Strava-import annulleret';

  @override
  String get stravaShowErrors => 'Vis fejl';

  @override
  String get stravaAgainHint =>
      'Importerer du samme arkiv igen, tilføjes kun det, der stadig mangler.';

  @override
  String get renameActivity => 'Omdøb aktivitet';

  @override
  String get activityTitleLabel => 'Titel';

  @override
  String get activityTitleKept =>
      'Din titel bliver, når aktiviteten synkroniseres igen. Den ændres kun i Fjelia, ikke på platformen, den kom fra.';

  @override
  String originalTitle(String name) {
    return 'Oprindelig: $name';
  }

  @override
  String get useOriginalTitle => 'Brug oprindelig titel';

  @override
  String get loadOlderActivities => 'Indlæs ældre aktiviteter';

  @override
  String get noOlderActivities => 'Ingen ældre aktiviteter';

  @override
  String get maxSpeed => 'Maks. fart';

  @override
  String get caloriesLabel => 'Kalorier';

  @override
  String get activityDescription => 'Beskrivelse';

  @override
  String get nightCurves => 'Natkurver';

  @override
  String get noPhaseTimeline =>
      'Dette ur viser ikke, hvornår hver søvnfase var, kun summerne ovenfor. Her er HRV og stress målt gennem natten.';

  @override
  String get stagesEstimated =>
      'Anslået af Fjelia ud fra den HRV og stress, dit COROS-ur målte i nat. Summerne for faserne er COROS’ egne; hvornår hver fase var, er en tilnærmelse.';

  @override
  String get nightCurvesBasis =>
      'HRV og stress målt gennem natten. Faseestimatet ovenfor er lavet ud fra dem.';

  @override
  String get swimShort =>
      'Vand er som regel nok. Ingen gel nødvendig: et almindeligt måltid før og efter dækker denne træning.';

  @override
  String get swimPoolLong =>
      'Tag en kulhydratholdig drik i de længere pauser mellem sættene, især hvis træningen er hård. Gel er ikke nødvendigt i bassinet.';

  @override
  String get swimOpenFeeds =>
      'Planlæg kulhydrat og væske omkring forplejningsmulighederne (båd, kajak, bred). Stol ikke på forplejning, du ikke sikkert kan nå under svømningen.';

  @override
  String get swimOpenUnsupported =>
      'Uden følgebåd er der ingen forplejning undervejs: spis godt før, tilpas svømmeturen og fyld op lige efter.';

  @override
  String get swimOpenFeedsUnknown =>
      'Åbent vand: angiv under »Rediger strategi«, om forplejning er mulig (med eller uden følgebåd).';

  @override
  String get swimFluidPool =>
      'Væske tæller også i bassinet: du sveder mindre i vand end på land, men ikke ingenting. Stil en mærket flaske på kanten og drik i pauserne.';

  @override
  String get swimFluidOpen =>
      'Vejrudsigten giver ikke vandtemperaturen, og koldt vand dæmper tørsten: drik før start, ved hver forplejning og lige efter.';

  @override
  String get swimBeforeAfter =>
      'Før: et velkendt kulhydratrigt måltid 1–4 t før. Efter: omkring 1 g kulhydrat pr. kg med 20–25 g protein; hvis du har vejet dig, drik omkring 1,5 l pr. tabt kg, med lidt natrium.';

  @override
  String get swimNoDuration =>
      'Ingen planlagt varighed: vand på kanten er nok til de fleste træninger; kulhydratdrik først over 90 minutter.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'Ingen gel. Flaske på kanten: $bottles × $bottleMl ml; $drinkCarbs g kulhydrat kommer fra drikkepulveret.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'Ingen gel under svømningen. Ved forplejning: $bottles × $bottleMl ml; $drinkCarbs g kulhydrat kommer fra drikkepulveret.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Pr. 20 minutter, i en pause eller ved forplejning: omkring $carbs g kulhydrat og $fluid ml.';
  }

  @override
  String get feedsLabel => 'Forplejning (åbent vand)';

  @override
  String get feedsSupported => 'Med følgebåd (båd, kajak, bred)';

  @override
  String get feedsUnsupported => 'Uden følgebåd';

  @override
  String get feedsUnknown => 'Ukendt';

  @override
  String get ecgTitle => 'EKG';

  @override
  String get ecgChooseDevice => 'Vælg Polar H10';

  @override
  String get ecgStart => 'Optag EKG';

  @override
  String get ecgStopSave => 'Stop og gem';

  @override
  String get ecgImport => 'Importér EKG-fil';

  @override
  String get ecgHistory => 'EKG-historik';

  @override
  String get ecgWaveform => 'Kurve';

  @override
  String get ecgReport => 'Rapport';

  @override
  String get ecgExportCsv => 'Eksportér kurve (CSV)';

  @override
  String get ecgExportMetadata => 'Eksportér EKG-metadata';

  @override
  String get ecgExportOriginal => 'Del originalfil';

  @override
  String get ecgRecording => 'Optager EKG';

  @override
  String get ecgRecordingDate => 'Dato og tid for optagelsen';

  @override
  String get ecgLinkedWorkout => 'Tilknyttet træning';

  @override
  String get ecgIndependent => 'Ingen tilknyttet træning';

  @override
  String get ecgNoRecordings => 'Ingen EKG-optagelser endnu.';

  @override
  String ecgSamples(int count) {
    return '$count målepunkter';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count signalbrud';
  }

  @override
  String get ecgDeleteConfirm =>
      'Slet denne optagelse og originalfilen permanent?';

  @override
  String get ecgDescription =>
      'Optag med Polar H10, importér CSV-kurver eller gem PDF-rapporter.';

  @override
  String get ecgPrivacy =>
      'Gemmes på denne enhed og medtages i sikkerhedskopier. Råsignaler sendes ikke til FjeliaAI.';

  @override
  String get ecgLimitations =>
      'Til personlig optagelse og gennemgang. EKG-baseret HRV og signalkvalitet er ikke valideret her; der beregnes ingen diagnose eller restitutionsscore.';

  @override
  String get ecgImportLimitations =>
      'PDF-eksporter fra Garmin og Apple Watch er rapporter. Kurver kræver CSV-kolonnerne time_seconds (eller time_ms) og ecg_uv (eller ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Kun rapport. Ingen råkurve er tilgængelig. Del originalfilen for at se rapporten.';

  @override
  String get indoorTitle => 'Indendørstræning';

  @override
  String get indoorEquipment => 'Træningsudstyr';

  @override
  String get indoorChooseEquipment => 'Vælg udstyr';

  @override
  String get indoorChooseHeartRate => 'Vælg pulssensor';

  @override
  String get indoorStart => 'Start optagelse';

  @override
  String get indoorPause => 'Sæt optagelsen på pause';

  @override
  String get indoorFinish => 'Afslut og gem';

  @override
  String get indoorSaved => 'Gemt i aktivitetshistorikken';

  @override
  String get indoorExportFit => 'Del FIT-aktivitet';

  @override
  String get indoorUnfinished => 'Uafsluttede optagelser';

  @override
  String get indoorReviewResume => 'Se eller genoptag';

  @override
  String get indoorDiscard => 'Kassér optagelse';

  @override
  String get indoorDiscardConfirm =>
      'Kassér denne uafsluttede optagelse permanent?';

  @override
  String get indoorExternalHeartRate => 'Brug ekstern pulssensor';

  @override
  String get indoorEquipmentHeartRate => 'Fra: brug puls fra udstyret';

  @override
  String get indoorCurrentInterval => 'Aktuelt interval';

  @override
  String get indoorNextInterval => 'Næste interval';

  @override
  String get indoorPlanComplete => 'Planlagte intervaller gennemført';

  @override
  String get indoorAuthorizeControl => 'Tillad styring af udstyr';

  @override
  String get indoorManualOverride => 'Brug manuel styring';

  @override
  String get indoorAutoPower => 'Følg intervaleffekten automatisk';

  @override
  String get indoorApplyTarget => 'Anvend målværdi';

  @override
  String get indoorDescription =>
      'Tilslut Bluetooth FTMS-udstyr, og optag en indendørstræning.';

  @override
  String get indoorKeepOpen =>
      'Optagelsen fortsætter i en anden app eller med låst skærm. Pause stopper målingerne; brug maskinens knapper til at sætte den på pause.';

  @override
  String get indoorFitHint =>
      'Gem FIT-filen, eller åbn den i en kompatibel træningsapp via delingsmenuen.';

  @override
  String get indoorNoEquipment =>
      'Intet FTMS-udstyr fundet. Tænd maskinen, og aktivér Bluetooth-forbindelsen.';

  @override
  String get indoorControlPrompt =>
      'Tillad Fjelia at ændre mål for denne træning? Hold dig nær maskinens kontroller. Du kan skifte til manuel styring når som helst.';

  @override
  String get indoorTreadmillSafety =>
      'Fastgør sikkerhedsnøglen, og hold dig nær kontrollerne. Bekræft kun små ændringer, op til 0,5 km/t eller 1% stigning. Brug maskinen til større ændringer.';

  @override
  String get recordingTime => 'Optagelsestid';

  @override
  String get recordingSpeed => 'Hastighed';

  @override
  String get recordingPower => 'Effekt';

  @override
  String get recordingCadence => 'Kadence / tagfrekvens';

  @override
  String get recordingIncline => 'Stigning';

  @override
  String get recordingResistance => 'Modstand';

  @override
  String get recordingSource => 'Kilde';

  @override
  String get recordingNext => 'Næste trin';

  @override
  String get recordingConnecting => 'Opretter forbindelse';

  @override
  String get recordingReconnecting => 'Genopretter forbindelse';

  @override
  String get recordingInterrupted => 'Afbrudt';

  @override
  String get recordingPaused => 'På pause';

  @override
  String get indoorMatrixReadOnly =>
      'Kun optagelse på Matrix-løbebånd. Brug konsollen til hastighed og stigning; fjernstyring er ikke bekræftet for denne model.';

  @override
  String ecgCoverage(String value) {
    return '$value% af målepunkterne registreret';
  }

  @override
  String get recordingBeforeRestore =>
      'Afslut optagelsen, før du gendanner en sikkerhedskopi.';

  @override
  String get gymTitle => 'Løbebånd i fitnesscentret';

  @override
  String get gymDescription =>
      'Optag med telefonen, importér xID-træning, eller scan konsollens oversigt.';

  @override
  String get gymDirectConnection => 'Direkte forbindelse';

  @override
  String get gymConsoleSupport =>
      'Forbindelsen afhænger af konsollen. Ældre Matrix-konsoller kan tilbyde xID i stedet for Bluetooth-livedata.';

  @override
  String get gymFindEquipment => 'Find træningsudstyr';

  @override
  String get gymLiveAvailable =>
      'Denne konsol kan sende træningsdata direkte til Fjelia.';

  @override
  String get gymLiveUnavailable =>
      'Ingen understøttede livedata fundet. Importér xID-træning, eller gem en konsoloversigt.';

  @override
  String get gymSpeedOnly =>
      'Hastighed og kadence er tilgængelige. Forbindelsen tilbyder ikke hældning eller fjernstyring.';

  @override
  String get gymUseMachine => 'Brug dette udstyr';

  @override
  String get gymConnectionReport => 'Forbindelsesrapport';

  @override
  String get gymShareReport => 'Del forbindelsesrapport';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Importér løbebåndstræning gemt af fitnesscentrets xID-netværk.';

  @override
  String get gymPortal => 'Centrets Netpulse-portal';

  @override
  String get gymPortalHelp =>
      'Indtast Netpulse-portalens adresse fra dit fitnesscenter.';

  @override
  String get gymPasscode => 'xID-kode';

  @override
  String get gymSessionHelp =>
      'Din session gemmes sikkert. Din kode gemmes ikke.';

  @override
  String get gymAutoSync => 'Synkroniser xID-træning automatisk';

  @override
  String gymLastDays(int days) {
    return 'Seneste $days dage';
  }

  @override
  String get gymLoadWorkouts => 'Hent træning';

  @override
  String get gymNoWorkouts => 'Ingen løbebåndstræning fundet for perioden.';

  @override
  String gymSkipped(int count) {
    return '$count ulæselige træningspas sprunget over.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count træningspas importeret; $duplicates dubletter sprunget over.';
  }

  @override
  String get gymSummary => 'Løbebåndsoversigt';

  @override
  String get gymSummaryDescription =>
      'Fotografér konsollens slutskærm, og kontrollér værdierne, før du gemmer.';

  @override
  String get gymTakePhoto => 'Tag foto';

  @override
  String get gymChoosePhoto => 'Vælg foto';

  @override
  String get gymReview =>
      'Kontrollér enheder, starttid og værdier. Fotos læses på din telefon. Kun træningsoversigten gemmes.';

  @override
  String get gymStartTime => 'Træningsstart';

  @override
  String get gymDurationHelp =>
      'Indtast mm:ss eller hh:mm:ss, for eksempel 30:00.';

  @override
  String get gymDistanceUnit => 'Afstandsenhed';

  @override
  String get gymCalories => 'Kalorier';

  @override
  String get manualRecordTitle => 'Optag aktivitet';

  @override
  String get manualRecordDescription =>
      'Optag en aktivitet med valgfri GPS, EKG og puls. Optagelsen fortsætter, når du skifter app eller låser skærmen, indtil du trykker Pause eller Stop.';

  @override
  String get manualTreadmill => 'Løb på løbebånd';

  @override
  String get manualChooseH10 => 'Vælg Polar H10';

  @override
  String get manualRecordEcg => 'Optag EKG med Polar H10';

  @override
  String get manualChooseHelp => 'Vælg en Polar H10 for at optage EKG og puls.';

  @override
  String manualEcgSegments(int count) {
    return 'Tilknyttede EKG-segmenter: $count';
  }

  @override
  String get manualEcgInterrupted =>
      'EKG stoppet. Aktivitetens timer fortsætter.';

  @override
  String get manualRestartEcg => 'Genstart EKG-optagelse';

  @override
  String get manualFinalDistance => 'Endelig afstand (valgfrit)';

  @override
  String get manualDiscardNote =>
      'Kassér denne aktivitet? EKG-optagelser bliver i EKG-historikken.';

  @override
  String get manualRecordHeartRate => 'Optag puls';

  @override
  String get manualChooseHr => 'Vælg en pulssensor';

  @override
  String get manualHrWithEcg => 'Bruger samme H10-forbindelse som EKG.';

  @override
  String get manualRecordGps => 'Optag GPS-rute og distance';

  @override
  String get manualGpsHelp =>
      'Til udendørs aktiviteter. Tillad præcis placering for at optage med slukket skærm.';

  @override
  String get manualGpsWaiting => 'Venter på en præcis GPS-position';

  @override
  String manualGpsAccuracy(int meters) {
    return 'GPS-nøjagtighed: $meters m';
  }

  @override
  String get manualRecordBp => 'Medtag blodtryksmålinger';

  @override
  String get manualBpHelp =>
      'Viser målinger fra Hilo, Aktiia og Health taget under optagelsen, også efter senere synkronisering.';

  @override
  String get manualBpUnavailable => 'Blodtryksmålinger kunne ikke indlæses.';

  @override
  String get manualBpEmpty => 'Ingen blodtryksmålinger under denne optagelse.';

  @override
  String get manualHrDisconnected => 'Pulssensor afbrudt.';

  @override
  String get manualReconnectHr => 'Tilslut pulssensor igen';

  @override
  String get manualBackgroundNotification =>
      'Optagelsen fortsætter med slukket skærm';

  @override
  String get ecgAskCoach => 'Tal med FjeliaAI om det';

  @override
  String get ecgCoachWarningTitle => 'Ikke medicinsk rådgivning';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI er ikke læge og kan ikke stille en diagnose. Et EKG fra brystbælte har kun én afledning: det kan ikke udelukke et hjerteanfald eller anden hjertesygdom, og analysen kan være forkert.\n\nBrystsmerter eller trykken i brystet, åndenød, smerter i arm, kæbe eller ryg, koldsved eller besvimelse: ring 112 nu. Vent ikke på svar fra AI\'en.\n\nDe analyserede værdier og 10 sekunder af råsignalet sendes til den AI-model, der er valgt i AI-indstillinger.';

  @override
  String get ecgCoachUnderstood => 'Jeg forstår';

  @override
  String get ecgCoachBanner =>
      'Ikke medicinsk rådgivning. AI\'en er ikke læge og kan ikke udelukke et hjerteanfald. Nødsituation: ring 112.';

  @override
  String get ecgCoachCardTitle => 'EKG-forhåndsanalyse';

  @override
  String get statusMeasured => 'Målt';

  @override
  String get ecgQuestionOverview => 'Hvad viser mit EKG?';

  @override
  String get ecgQuestionRhythm => 'Er min hjerterytme regelmæssig?';

  @override
  String get ecgQuestionDoctor => 'Bør en læge se på det?';

  @override
  String get ecgFollowSymptoms =>
      'Hvilke symptomer betyder, at jeg skal til lægen?';

  @override
  String get ecgFollowRiskFactors => 'Hvad ændrer mine risikofaktorer?';

  @override
  String get ecgFollowTraining => 'Kan jeg træne normalt?';

  @override
  String get ecgFollowBetterRecording => 'Hvordan optager jeg et bedre EKG?';

  @override
  String get manualTreadmillConnect => 'Forbind løbebånd (Bluetooth, valgfrit)';

  @override
  String get manualTreadmillHelp =>
      'Fart, distance og stigning kommer så fra løbebåndet. Uden forbindelse indtaster du distancen til sidst.';

  @override
  String get sportIndoorCycling => 'Indendørscykling';

  @override
  String get sportElliptical => 'Crosstrainer';

  @override
  String get sportStairClimber => 'Stepmaskine';

  @override
  String get manualWrongMachine =>
      'Dette udstyr passer ikke til den valgte sport.';

  @override
  String get manualEquipmentHelp =>
      'Forbind Bluetooth-udstyr (FTMS). Fart, effekt, kadence og distance kommer fra maskinen.';

  @override
  String get plusTitle => 'Registrér';

  @override
  String get plusStartWorkout => 'Start træning';

  @override
  String get plusStartWorkoutHint =>
      'Live med GPS, løbebånd eller indendørscykel · EKG og puls';

  @override
  String get plusGroupTraining => 'Træning';

  @override
  String get plusGroupHeart => 'Hjerte og kredsløb';

  @override
  String get plusGroupBody => 'Krop';

  @override
  String get plusGroupRecovery => 'Restitution';

  @override
  String get plusLogWorkout => 'Tilføj træning';

  @override
  String get plusLogWorkoutHint => 'En tidligere træning, manuelt';

  @override
  String get plusImport => 'Importér';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, løbebånd i centret';

  @override
  String get plusEcg => 'Optag EKG';

  @override
  String get plusEcgHint => 'Polar H10 eller EKG-fil';

  @override
  String get plusHrv => 'HRV-tjek';

  @override
  String get plusHrvHint => 'Kort måling med Polar H10';

  @override
  String get plusBpMeasure => 'Mål med Hilo-manchet';

  @override
  String get plusBpMeasureHint => 'Parr Hilo-blodtryksmanchetten via Bluetooth';

  @override
  String get plusBpLog => 'Indtast blodtryk';

  @override
  String get plusBpLogHint => 'Skriv en måling';

  @override
  String get plusBpReport => 'Hilo-rapport';

  @override
  String get plusBpReportHint => 'Importér PDF';

  @override
  String get plusSpo2 => 'SpO₂ og puls';

  @override
  String get plusSpo2Hint => 'Fra pulsoximeter';

  @override
  String get plusWeigh => 'Vej dig';

  @override
  String get plusWeighHint => 'RENPHO-vægt via Bluetooth';

  @override
  String get plusWeightLog => 'Indtast vægt';

  @override
  String get plusWeightLogHint => 'Vægt, fedt, BMI';

  @override
  String get plusWaist => 'Talje';

  @override
  String get plusWaistHint => 'Omkreds og forhold';

  @override
  String get plusGrip => 'Grebsstyrke';

  @override
  String get plusGripHint => 'Værdi fra dynamometer';

  @override
  String get plusSleep => 'Indtast søvn';

  @override
  String get plusSleepHint => 'Varighed, dyb og REM';

  @override
  String get recPace => 'Tempo (min/km)';

  @override
  String get recAvgPace => 'Gns. tempo';

  @override
  String get recPace500 => 'Tempo (min/500 m)';

  @override
  String get recSpeedKmh => 'Fart (km/t)';

  @override
  String get recPowerW => 'Effekt (W)';

  @override
  String get recDistanceKm => 'Distance (km)';

  @override
  String get recHeartRate => 'Puls';

  @override
  String get recMap => 'Kort';

  @override
  String get recStart => 'Start';

  @override
  String get recResume => 'Fortsæt';

  @override
  String get recFinish => 'Færdig';

  @override
  String get recDiscard => 'Kassér';

  @override
  String get recLive => 'Optager';

  @override
  String get recNew => 'Ny aktivitet';

  @override
  String get recCadence => 'Kadence';

  @override
  String get recMachine => 'Udstyr';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'EKG';

  @override
  String get recBloodPressure => 'Blodtryk';

  @override
  String get recBannerOpen => 'Tryk for at åbne';

  @override
  String get bpActivityHint =>
      'Manchetter måler ofte ikke, mens du bevæger dig. Målinger før eller efter aktiviteten vises ikke her.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return '$sport: nøglelangtur til $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'I $n uger øges en nøglelangtur mod halvdelen af løbet, én gang pr. blok og aldrig ved siden af et andet løb.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'I $n uger er et andet løb langturen til et større mål.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return '$sport ved tærskel til $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return '$sport i bakker til $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Korte åbnere til $goal';
  }

  @override
  String get planAdjustedTitle => 'Planen er justeret automatisk';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session: gennemført $day i stedet for $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity tæller som $session fra $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity dækker benstyrken i $session.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session flyttes til $day, som blev ledig.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session flyttes til $day, roligere: benene restituerer efter $activity.';
  }

  @override
  String get planAdjUndone => 'Ændringen er fortrudt.';

  @override
  String get shortSessionTitle => 'Kortere end planlagt – hvorfor?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session: $done af $planned min';
  }

  @override
  String get shortReasonTime => 'Ingen tid';

  @override
  String get shortReasonWeather => 'Vejr';

  @override
  String get shortReasonFatigue => 'Træt';

  @override
  String get shortReasonPain => 'Smerter';

  @override
  String get shortReasonOther => 'Andet';

  @override
  String get styleTitle => 'Stil';

  @override
  String get styleAuto => 'Automatisk';

  @override
  String get styleAutoHint =>
      'Følger telefonen: LightFjelia om dagen, DarkFjelia om natten.';

  @override
  String get connectMyWhoosh => 'Forbind MyWhoosh';

  @override
  String get myWhooshSubtitle =>
      'Log ind med din MyWhoosh-konto for at hente dine indendørsture med watt, kadence og puls.';

  @override
  String get myWhooshCredentialsInfo =>
      'MyWhoosh-loginoplysninger gemmes krypteret på din enhed. Fjelia læser dine ture direkte fra MyWhoosh via MyWhoosh-appens grænseflade. Fjelia er ikke tilknyttet MyWhoosh.';

  @override
  String get myWhooshTile => 'Indendørsture';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh tillader kun én session pr. konto, og du er logget ind på en anden enhed. Luk MyWhoosh der (log ud om nødvendigt), og prøv igen.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform: log ind igen under Indstillinger → Forbindelser.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform: intet kunne hentes. Fjelia prøver igen ved næste synkronisering.';
  }

  @override
  String get recAutoPause => 'Autopause';

  @override
  String get recAutoPauseHelp =>
      'Stopper tiden, mens du står stille, for eksempel ved et lyskryds.';

  @override
  String get recAutoPaused => 'Automatisk på pause';

  @override
  String get recLap => 'Omgang';

  @override
  String get recLastKm => 'Seneste km';

  @override
  String get splitsTitle => 'Kilometertider';

  @override
  String get lapsTitle => 'Omgange';

  @override
  String get errOffline => 'Ingen forbindelse. Tjek internettet, og prøv igen.';

  @override
  String get errSignInAgain =>
      'Dit login gælder ikke længere. Log ind igen under Indstillinger → Forbindelser.';

  @override
  String get errWrongLogin =>
      'Login eller adgangskode er forkert. Tjek begge dele.';

  @override
  String get errLoginBlocked =>
      'For mange loginforsøg. Prøv igen om 30 minutter.';

  @override
  String get errWrongCode => 'Koden virkede ikke. Indtast den nyeste igen.';

  @override
  String get errService =>
      'Tjenesten kunne ikke gøre det lige nu. Prøv igen senere.';

  @override
  String get errBluetoothOff =>
      'Bluetooth er slået fra eller ikke tilladt. Slå det til, og tillad det for Fjelia.';

  @override
  String get errScanBusy =>
      'En anden Bluetooth-søgning er i gang. Prøv igen om lidt.';

  @override
  String get errOtherRecording =>
      'Afslut først den anden optagelse eller måling.';

  @override
  String get errKeepOpen => 'Hold Fjelia åben, indtil optagelsen kører.';

  @override
  String get errSensorLost =>
      'Sensoren mistede forbindelsen. Tilslut den igen, og gentag.';

  @override
  String get errSensorUnsupported =>
      'Denne enhed leverer ikke de nødvendige data.';

  @override
  String get errMachineReconnecting =>
      'Forbindelsen blev afbrudt. Fjelia opretter forbindelse igen; tiden kører videre.';

  @override
  String get errMachineLost =>
      'Tilslut maskinen igen, eller afslut og gem det, der er.';

  @override
  String get errMachineRefused =>
      'Maskinen accepterede det ikke. Brug dens egen betjening.';

  @override
  String get errLocationOff =>
      'Placering er slået fra eller ikke tilladt. Tillad den i indstillingerne, eller optag uden GPS.';

  @override
  String get errGpsGone => 'Ingen GPS lige nu. Tid og sensorer kører videre.';

  @override
  String get errCheckValues => 'Tjek de indtastede værdier.';

  @override
  String get errGone => 'Denne post findes ikke længere.';

  @override
  String get errNotInBuild => 'Dette findes ikke i denne version af Fjelia.';

  @override
  String get errFile => 'Filen kunne ikke læses.';

  @override
  String get errMatchEquipment =>
      'Tilslut udstyr, der passer til den planlagte sport.';

  @override
  String get errNotSaved =>
      'Det kunne ikke gemmes. Sæt på pause, og prøv igen.';

  @override
  String get errAi => 'Fjelia AI kunne ikke svare. Prøv igen senere.';

  @override
  String get errMonitor =>
      'Blodtryksmåleren sendte intet. Start overførslen eller parringen igen, og hold den tæt på.';

  @override
  String get errUnknown => 'Noget gik galt. Prøv igen.';

  @override
  String get histConnecting => 'Opretter forbindelse til dine konti…';

  @override
  String histLoading(String name) {
    return '$name: henter aktiviteter og sundhedsdata…';
  }

  @override
  String histDone(String name) {
    return '$name: aktiviteter og sundhedsdata hentet';
  }

  @override
  String histOlder(String name) {
    return '$name: henter ældre træninger…';
  }

  @override
  String get histZones => 'Anvender pulszoner…';

  @override
  String get histPlan => 'Tilpasser din træningsplan…';

  @override
  String get histStopped =>
      'Importen af historikken stoppede. Du kan starte den igen med synkroniseringsknappen.';

  @override
  String get openActivity => 'Åbn aktivitet';

  @override
  String get shareWorkout => 'Del træning';

  @override
  String get shareFitFile => 'Del som FIT-fil';

  @override
  String get shareFitFileHint =>
      'Til Strava, COROS, TrainingPeaks og andre apps';

  @override
  String get sendToGarmin => 'Send til Garmin Connect';

  @override
  String get sendToGarminHint => 'Uploader træningen til din Garmin-konto';

  @override
  String get sentToGarmin => 'Sendt til Garmin Connect';

  @override
  String get alreadyOnGarmin => 'Denne træning er allerede i Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Misset træning';

  @override
  String get leaveIt => 'Lad det være';

  @override
  String get reviewChange => 'Se';

  @override
  String get keepPlan => 'Behold planen';

  @override
  String get missedYesterdayTitle => 'Misset i går';

  @override
  String get proposalReplanTitle => 'Lav planen om?';

  @override
  String get proposalRestTitle => 'Hviledag i dag?';

  @override
  String get proposalRecoveryTitle => 'Kun roligt i dag?';

  @override
  String get proposalEasierTitle => 'Lidt lettere i dag?';

  @override
  String get proposalReplanBody => 'Belastning eller HRV taler for en ny plan.';

  @override
  String get proposalCardTitle => 'Forslag til i dag';

  @override
  String get replanMissed => 'Planlæg igen';

  @override
  String get askBeforePlanChanges => 'Spørg før planen ændres';

  @override
  String get askBeforePlanChangesHint =>
      'Parathed og tendenser foreslår ændringer, du bestemmer. Fra: Fjelia tilpasser planen selv.';

  @override
  String missedOnDayTitle(String day) {
    return 'Misset $day';
  }

  @override
  String missedPastBody(String names) {
    return '$names. Flyt eller spring over?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title udgår';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered =>
      'Allerede besvaret, intet tilbage at beslutte.';

  @override
  String get ecgTrainingWarningTitle => 'Kun til træning';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia tolker ikke EKG medicinsk. FjeliaAI forklarer kun puls, HRV og signalkvalitet til din træning. Den siger intet om hjertesygdomme eller rytmeforstyrrelser: eksportér optagelsen og vis den til en læge.\n\nBrystsmerter eller trykken i brystet, åndenød, smerter i arm, kæbe eller ryg, koldsved eller besvimelse: ring 112 nu.\n\nPuls, HRV og signalkvalitet sendes til den AI-model, der er valgt i AI-indstillingerne.';

  @override
  String get ecgQuestionTraining => 'Hvad siger mit EKG om træningen?';

  @override
  String get ecgFollowHrv => 'Hvad siger HRV om min restitution?';

  @override
  String get ecgFollowHeartRate => 'Hvordan udviklede min puls sig?';

  @override
  String get bioLeanMuchYounger => 'Godt yngre på vej';

  @override
  String get bioLeanYounger => 'Yngre på vej';

  @override
  String get bioLeanEven => 'Lige i snittet';

  @override
  String get bioLeanOlder => 'Lidt plads til mere';

  @override
  String get bioLeanMuchOlder => 'Masser af plads til mere';

  @override
  String get fitnessSameAsAge => 'Form som din alder';

  @override
  String get lifespanBandTitle => 'Dit livsspænd';

  @override
  String get lifespanBandNote =>
      'Et spænd fra statistik for folk med lignende værdier, ikke en forudsigelse for dig.';

  @override
  String get factorHelps => 'Hjælper dig';

  @override
  String get factorSlows => 'Bremser dig';

  @override
  String get bioFactorBloodPressure => 'Blodtryk';

  @override
  String get bioFactorVisceralFat => 'Visceralt fedt';

  @override
  String get bioFactorLipids => 'Blodfedt';

  @override
  String get bioFactorInflammation => 'Inflammation (CRP)';

  @override
  String get bioFactorKidney => 'Nyrefunktion';

  @override
  String get bioAgeModelNote =>
      'Formalderen sammenligner din VO₂max med aldersnormer. Livsspændet kommer fra en model bygget på studier: ingen medicinsk udtalelse og ingen personlig forudsigelse.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år yngre end din alder',
      one: '1 år yngre end din alder',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år over din alder',
      one: '1 år over din alder',
    );
    return '$_temp0';
  }

  @override
  String lifespanBandYears(int low, int high) {
    return '$low–$high';
  }

  @override
  String todayAge(int age) {
    return 'I dag $age';
  }

  @override
  String get vo2ClassBelowAvg => 'under gennemsnittet';

  @override
  String get vo2ClassAverage => 'gennemsnitligt';

  @override
  String get vo2ClassAboveAvg => 'over gennemsnittet';

  @override
  String get vo2ClassGood => 'god';

  @override
  String get vo2ClassExcellent => 'fremragende';

  @override
  String get vo2ClassElite => 'elite';

  @override
  String get fjeliaProHint =>
      'FjeliaPro giver dig mere detaljerede oplysninger og analyser.';

  @override
  String get rowingStrokeRate => 'Tag / min';

  @override
  String rowingStrokeAverage(int count) {
    return 'Ø $count tag';
  }

  @override
  String get rowingTapToSwitch => 'Tryk for at skifte';

  @override
  String get copyAnswer => 'Kopiér svar';

  @override
  String get answerCopied => 'Kopieret ✨';

  @override
  String get coachMemories => 'Memory-kort';

  @override
  String get coachMemoriesIntro =>
      'Fortæl FjeliaAI, hvad den altid skal vide. Dine kort sendes med i hver chat.';

  @override
  String get coachMemoryNew => 'Nyt kort';

  @override
  String get coachMemoryTitle => 'Titel';

  @override
  String get coachMemoryTitleHint => 'fx Venstre knæ';

  @override
  String get coachMemoryBody => 'Hvad skal FjeliaAI vide?';

  @override
  String get coachMemoryBodyHint =>
      'fx Løb ned ad bakke gør ondt siden foråret. Op ad bakke er fint.';

  @override
  String get coachMemoryEmpty => 'Ingen kort endnu. Lav dit første 🔥';

  @override
  String get coachMemoryDeleteQuestion => 'Slet dette kort?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kort i FjeliaAIs hukommelse',
      one: '1 kort i FjeliaAIs hukommelse',
      zero: 'Ingen kort',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (langrend indendørs)';

  @override
  String get weatherRain => 'REGN';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Lav $low° · Høj $high°';
  }

  @override
  String get weatherDayPeak => 'Dagens top';

  @override
  String get weatherDayTotal => 'Samlet for dagen';

  @override
  String get proTagline => 'FjeliaAI. På pro-niveau.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI med Pro-modellen: hurtigere, grundigere, egen kvote';

  @override
  String get proBenefitMemory => 'Memory-kort: det FjeliaAI altid skal vide';

  @override
  String get proBenefitEcg => 'Detaljeret EKG-analyse';

  @override
  String get proBenefitCopy => 'Kopiér svar med ét tryk';

  @override
  String get proMonthly => 'Månedlig';

  @override
  String get proYearly => 'Årlig';

  @override
  String proPerMonth(String price) {
    return '$price / måned';
  }

  @override
  String proPerYear(String price) {
    return '$price / år';
  }

  @override
  String get proBestValue => 'BEDSTE KØB';

  @override
  String get proSubscribe => 'Få FjeliaPro';

  @override
  String get proRestore => 'Gendan køb';

  @override
  String get proManage => 'Administrer abonnement';

  @override
  String proActiveUntil(String date) {
    return 'Pro er aktiv til $date';
  }

  @override
  String get proAutoRenew =>
      'Abonnementet fornyes automatisk, medmindre du opsiger det mindst 24 timer før periodens udløb i indstillingerne for din Apple-konto. Betalingen trækkes fra din Apple-konto.';

  @override
  String get proTerms => 'Vilkår for brug';

  @override
  String get proPrivacy => 'Privatliv';

  @override
  String get proProblemStore => 'App Store gennemførte ikke købet.';

  @override
  String get proProblemService =>
      'Dit køb er registreret, men kunne ikke kontrolleres endnu. Fjelia prøver igen ved næste start.';

  @override
  String get proProblemNothing => 'Intet FjeliaPro-abonnement at gendanne.';

  @override
  String get proProblemNotActive => 'Dette abonnement er udløbet.';

  @override
  String get proUnavailable =>
      'Abonnementerne kan ikke indlæses lige nu. Prøv igen senere.';

  @override
  String get proWelcome => 'Velkommen til FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'Pro-modellen svarer, når \"Fjelia AI\" er valgt i AI-indstillingerne.';

  @override
  String get proToolsTitle => 'Pro-analyser';

  @override
  String get proPlanCheck => 'Dagens plan-tjek';

  @override
  String get proPlanCheckHint => 'Passer dagens plan til din restitution?';

  @override
  String get proWeekReview => 'Ugentlig tilbageblik';

  @override
  String get weeklyReviewPushTitle => 'Din uge i tilbageblik';

  @override
  String get weeklyReviewPushBody =>
      'Ugen er slut. Tryk for at se, hvordan den gik.';

  @override
  String get weeklyReviewReadyTitle => 'Dit ugetilbageblik er klar';

  @override
  String get weeklyReviewReadyBody => 'Tryk for at læse, hvordan ugen gik.';

  @override
  String get weeklyReviewChannel => 'Ugens tilbageblik';

  @override
  String get weeklyReviewAuto => 'Ugens tilbageblik automatisk';

  @override
  String get weeklyReviewAutoHint =>
      'Ved starten af hver uge (00:00) en notifikation, og Fjelia AI Pro skriver sidste uges tilbageblik, så snart appen kører. Din træningskontekst sendes til Fjelia AI Pro til dette.';

  @override
  String get weekDiaryTitle => 'Ugens tilbageblik';

  @override
  String get weekDiaryOpen => 'Tidligere tilbageblik';

  @override
  String get weekDiaryEmpty =>
      'Ingen tilbageblik endnu. Fjelia skriver det første ved starten af næste uge, eller du laver et nu.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger',
      one: '1 uge',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'Uge $week';
  }

  @override
  String get weekDiaryHours => 'Timer';

  @override
  String get proWeekReviewHint => 'Hvad virkede, og hvad du ændrer næste uge';

  @override
  String get proRacePlan => 'Løbsplan';

  @override
  String proRacePlanHint(String race) {
    return '$race: nedtrapning, pacing, energi';
  }

  @override
  String get proSeason => 'Sæsonanalyse';

  @override
  String get proSeasonHint => 'Mål, faser og risici i din sæson';

  @override
  String get proAnalysisCreate => 'Lav analyse';

  @override
  String get proAnalysisRedo => 'Lav igen';

  @override
  String proAnalysisFrom(String time) {
    return 'Oprettet $time';
  }

  @override
  String get proAnalysisWorking => 'Den store model analyserer …';

  @override
  String get proAnalysisFailed => 'Analysen lykkedes ikke. Prøv igen.';

  @override
  String get proBenefitPlanCheck =>
      'Morgenforslag og plantjek: FjeliaAI tilpasser dagens træning';

  @override
  String get proBenefitReview => 'Ugentligt tilbageblik og sæsonanalyse';

  @override
  String get proBenefitRacePlan => 'Løbsplan: nedtrapning, pacing, energi';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsLast4Weeks => 'Seneste 4 uger · pr. uge';

  @override
  String get statsElevation => 'Højdemeter';

  @override
  String get statsAllTimeTotals => 'I alt';

  @override
  String get statsBestEfforts => 'Bedste præstationer';

  @override
  String get statsLongest => 'Længste';

  @override
  String get statsMostElevation => 'Flest højdemeter';

  @override
  String get statsNone => 'Ingen aktiviteter endnu.';

  @override
  String get proBenefitStats =>
      'Statistik: bedste præstationer, i år og de seneste 4 uger';

  @override
  String get statsFourWeeks => '4 uger';

  @override
  String get statsTickerWeek => 'pr. uge, seneste 4 uger';

  @override
  String statsTickerYear(String year) {
    return 'i $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Bedste $distance';
  }

  @override
  String get statsPerWeekShort => '/ uge';

  @override
  String get gripLeft => 'Venstre';

  @override
  String get gripRight => 'Højre';

  @override
  String get muscleShort => 'Muskler';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. i går';
  }

  @override
  String get proposalProCoach => 'FjeliaAI skriver morgenbeskeden';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro: dagens parathed, plan og sundhedskontekst sendes til Fjelia AI Pro, som formulerer forslaget kort efter morgensynkroniseringen.';

  @override
  String get proCoachAskTitle => 'Skal FjeliaAI skrive morgenbeskeden?';

  @override
  String get proCoachAskBody =>
      'Når formtjekket foreslår at ændre dagens træning, kan FjeliaPro formulere morgenbeskeden. Til det sender Fjelia dagens og næste dags pas, resten af ugen, dine træningsindstillinger, vejrudsigten, løbsmål uden navne og helbredsoversigten til Fjelia AI Pro (Mistral i EU, OpenAI som reserve), uden at spørge hver gang.\n\nUden dette laves forslagene på din enhed efter faste regler. Du kan ændre det når som helst under Indstillinger → Træning.';

  @override
  String get proCoachAskAllow => 'Tillad';

  @override
  String get proCoachAskDeny => 'Behold på enheden';

  @override
  String get heatShort => 'Varme';

  @override
  String get coachRevisionLabel => 'FjeliaAIs forslag';

  @override
  String get revisionBefore => 'Før';

  @override
  String get revisionAfter => 'Efter';

  @override
  String get revisionSwapped => 'Byttet';

  @override
  String get revisionRestDay => 'Hviledag i stedet';

  @override
  String get revisionDropped => 'udeladt';

  @override
  String get revisionAccept => 'Brug det';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Test morgenforslag';

  @override
  String get testMorningProposalHint =>
      'Kører morgentjekket nu med gul parathed; beskeden kommer om 5 sekunder.';

  @override
  String get proposalRulesEasier =>
      'Restitutionen er ikke helt der: dagens træning bliver kortere og lettere, formålet bliver.';

  @override
  String get proposalRulesRecovery =>
      'Tydelige tegn på træthed: i dag kun roligt eller hvile.';

  @override
  String get proposalCoachUnavailable =>
      'FjeliaAI kunne ikke nås lige nu; dette er forslaget efter reglerne.';

  @override
  String get revisionKeep => 'Forbliver som planlagt';

  @override
  String get revisionAlternative => 'Alternativ';

  @override
  String get revisionTakeAlternative => 'Brug dette i stedet';

  @override
  String proposalForDay(String day) {
    return 'Forslag for $day';
  }

  @override
  String get proposalDayTomorrow => 'i morgen';

  @override
  String get feelingQuestion => 'Hvordan har du det i dag?';

  @override
  String get feelingGood => 'Godt';

  @override
  String get feelingTired => 'Træt';

  @override
  String get feelingSore => 'Øm';

  @override
  String get feelingIll => 'Syg';

  @override
  String get feelingShort => 'Lidt tid';

  @override
  String get feelingAsking => 'FjeliaAI tænker igen…';

  @override
  String get proSwitchTitle => 'Skift til ProAI?';

  @override
  String proSwitchBody(String provider) {
    return 'Dit FjeliaPro-abonnement er aktivt. Skal FjeliaAI bruge ProAI fra nu af i stedet for $provider?';
  }

  @override
  String get proAiRouting =>
      'FjeliaAI og de daglige forslag bruger ProAI; løbsplanen og sæsonanalysen bruger selv den større ProAI-deep.';

  @override
  String proActiveUntilShort(String date) {
    return 'Aktiv til $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Kortere end planlagt ($done af $planned min)';
  }

  @override
  String get noteForCoach => 'Note til coachen (valgfri)';

  @override
  String get activityNote => 'Note';

  @override
  String get activityNoteAdd => 'Tilføj en note til coachen';

  @override
  String get plusOmronBle => 'Find BLE-blodtryksmålere';

  @override
  String get plusOmronBleHint =>
      'Søg efter standard Bluetooth-blodtryksmålere og understøttede Omron-profiler.';

  @override
  String get bpMonitorsTitle => 'Bluetooth-blodtryksmålere';

  @override
  String get bpMonitorsNone =>
      'Ingen måler gemt endnu. Tilføj din Hilo-manchet, Omron- eller standard-Bluetooth-måler.';

  @override
  String get bpMonitorAdd => 'Tilføj måler';

  @override
  String get bpMonitorKindMemory => 'Omron eller standard';

  @override
  String get bpMonitorKindHiloCuff => 'Hilo-manchet';

  @override
  String get bpMonitorKindOmron => 'Omron eller Bluetooth-blodtryksmåler';

  @override
  String get bpMonitorLive => 'Måler på forespørgsel';

  @override
  String get bpMonitorMemory => 'Læser gemte målinger';

  @override
  String get bpMonitorModel => 'Målermodel';

  @override
  String get bpMonitorStandard => 'Standard-Bluetooth-blodtryksmåler';

  @override
  String get bpMonitorFound => 'Fundet måler';

  @override
  String get bpMonitorSearch => 'Søg efter målere';

  @override
  String get bpMonitorNoneFound =>
      'Ingen måler fundet. Slå Bluetooth til, og væk måleren.';

  @override
  String get bpMonitorChoose => 'Hvilken måler måler du med?';

  @override
  String get plusBpBle => 'Blodtryk via Bluetooth';

  @override
  String get plusBpBleHint =>
      'Mål med din gemte måler, eller hent dens målinger';

  @override
  String get sleepEcgTitle => 'Record sleep';

  @override
  String get sleepEcgHint => 'ECG and movement with Polar H10';

  @override
  String get sleepEcgDescription =>
      'Optager samtidig EKG ved 130 Hz og bevægelse i tre akser ved 25 Hz. Bær Polar H10, og hold din iPhone inden for Bluetooth-rækkevidde. Estimering af søvnstadier er valgfri og køres separat; vejrtrækningsfrekvens og medicinske fund beregnes ikke.';

  @override
  String get sleepEcgStart => 'Start overnight recording';

  @override
  String sleepEcgMotionSamples(int count) {
    return 'Movement samples: $count';
  }

  @override
  String get sleepEcgKeepOpenHint =>
      'You can leave this screen while recording continues. Keep Fjelia open in the app switcher and your iPhone near the H10. Force quitting the app interrupts the recording.';

  @override
  String get sleepEcgRawNote =>
      'Rådata fra nattens EKG- og bevægelsesoptagelse. Du kan separat starte en eksperimentel estimering af søvnstadier. Vejrtrækningsfrekvens og medicinske fund beregnes ikke.';

  @override
  String get sleepEcgExportRaw => 'Export raw ECG + movement CSVs';

  @override
  String get sleepEcgStagesTitle => 'Estimerede søvnstadier';

  @override
  String get sleepEcgStagesButton => 'Estimér søvnstadier';

  @override
  String get sleepEcgStagesAgain => 'Estimér igen';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Eksperimentelt estimat ud fra Polar H10-EKG med en forskningsmodel, der kun bruger EKG. N1 og N2 vises samlet som let søvn. Det er ikke en PSG-måling eller en medicinsk måling.';

  @override
  String get sleepEcgStagesWorking => 'Beregner søvnstadier…';

  @override
  String get sleepEcgStagesFailed =>
      'Søvnstadierne kunne ikke beregnes. Kontrollér, at optagelsen er fuldført, og prøv igen.';

  @override
  String get replacementPreviewTitle => 'Gennemgå erstatningstræningen';

  @override
  String replacementGoalLoad(String objective, int load) {
    return 'Mål: $objective · $load planlagt belastning';
  }

  @override
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  ) {
    return 'Anslået ud fra $count nylige træninger i denne sportsgren: $sampleCount med rå pulsdata sorteret i dine zoner, $averageCount kun med gennemsnitspuls.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Brugbare nylige træninger i denne sportsgren: $count. Det er for få til din personlige historik, så Fjelia bruger et forsigtigt skøn for sportsgrenen.';
  }

  @override
  String get replacementFallbackEstimate =>
      'Der er ikke nok nylige træningsdata for denne sport. Varigheden er et forsigtigt skøn.';

  @override
  String get replacementEstimateDisclaimer =>
      'Varigheden anslår en lignende belastning af hjerte og kredsløb. Teknik, muskelbelastning og mekanisk belastning kan stadig være forskellig.';

  @override
  String get replacementRestSuggestion =>
      'Hvile kan være det bedre valg for din nuværende træningsplan.';

  @override
  String get replacementObjectiveRecovery => 'Restitution';

  @override
  String get replacementObjectiveBase => 'Grundudholdenhed';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Tærskel';

  @override
  String get replacementObjectiveVo2 => 'VO₂max';

  @override
  String get replacementObjectiveLong => 'Lang udholdenhed';

  @override
  String get replacementWarningNoHistory =>
      'Der er ikke nok nylig belastningshistorik for denne sport.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Brugbare nylige træninger i denne sportsgren: $count af 5 nødvendige. Varigheden er et forsigtigt skøn.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Arbejds- og pauseintervaller bevares som planlagt, derfor er erstatningen længere end den anslåede varighed.';

  @override
  String get replacementWarningRunningStructure =>
      'Intervallerne ville overskride grænsen for løb. Fjelia foreslår i stedet et roligt løb inden for grænsen.';

  @override
  String get replacementWarningRunningCap =>
      'Løbemængden er begrænset forsigtigt for at holde den mekaniske belastning nede.';

  @override
  String get replacementWarningLong =>
      'Lange træninger kan ikke erstattes helt af en anden sportsgren. Tjek varigheden, eller vælg hvile.';

  @override
  String get replacementWarningRace =>
      'Denne træning har konkurrenceprioritet; dens sportsspecifikke udbytte bevares måske ikke.';

  @override
  String get replacementWarningSwim =>
      'Noget af den aerobe stimulus overføres, men ikke svømmeteknik eller sportsspecifikke muskelkrav.';

  @override
  String get replacementWarningStrength =>
      'Styrke- og udholdenhedstræning er ikke ligeværdige og kan ikke give samme træningseffekt.';

  @override
  String get replacementWarningNearby =>
      'En anden hård træning ligger inden for 72 timer. Tjek restitution og afstand mellem træningerne.';

  @override
  String get replacementWarningWeekly =>
      'Denne træning udgør en stor del af den øvrige planlagte træningsbelastning i denne uge.';

  @override
  String get replacementWarningLowRecovery =>
      'Din senest gemte restitutionsscore er lav. Overvej at sænke intensiteten eller holde hvil.';

  @override
  String get replacementWarningRecentVolume =>
      'Din træningsbelastning de seneste syv dage er tydeligt højere end i de syv dage før.';

  @override
  String replacementPartial(int minutes) {
    return 'For en lignende belastning ville der skulle bruges omkring $minutes min. Denne erstatning dækker kun en del af den oprindelige træning.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Din længste træning i denne sportsgren de seneste 60 dage varede $minutes min, så erstatningen er højst omkring 10 % længere: dine muskler er endnu ikke vant til mere i denne sportsgren.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'Du har ikke trænet denne sportsgren de seneste 60 dage, så erstatningen varer højst 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'Intervallerne kan ikke være inden for denne grænse. Fjelia foreslår i stedet en rolig træning inden for grænsen.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Kun $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'TRÆNINGSMÅL';

  @override
  String get replacementPreviewWarnings => 'BEMÆRKNINGER TIL PLANEN';

  @override
  String get skipReasonReplaced => 'Erstattet med en anden sportsgren';

  @override
  String get skipReasonRestInstead => 'Hvile i stedet for erstatning';

  @override
  String replacesWorkout(String title) {
    return 'Erstatter: $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Erstattet af: $title';
  }

  @override
  String get adaptationReadiness => 'Tilpasset din dagsform.';

  @override
  String get adaptationMorningCheck => 'Tilpasset af morgentjekket af planen.';

  @override
  String get corosPushNote =>
      'Synkroniser COROS med dit ur efter afsendelse. En ændret eller flyttet træning erstatter den tidligere i Training Hub.';

  @override
  String get polarPushNote =>
      'Bruger pulszonerne i din Polar-sportsprofil; tjek at de passer med Fjelia. Én træning: 16:00. To træninger: 09:00 og 18:00. Synkroniser Polar Flow med dit ur efter afsendelse.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'Den fjernes også fra din kalender i $platforms. Der lægges ikke noget ind for at indhente den.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider modtager ikke styrkeøvelser fra Fjelia. Del listen, og indtast den i $provider-appen.';
  }

  @override
  String get sharedAsText => 'Delt som tekst.';

  @override
  String get bpPeriodDay => 'Dag';

  @override
  String get bpTodaysReading => 'DAGENS MÅLING';

  @override
  String get metricHrvSleep => 'HRV søvn';

  @override
  String get metricRhrSleep => 'Hvilepuls søvn';

  @override
  String get metricSpo2Sleep => 'SpO2 søvn';

  @override
  String get metricRespRate => 'Vejrtrækningsfrekvens';

  @override
  String get metricSkinTemp => 'Hudtemperatur';

  @override
  String get metricTonightSleep => 'Søvnbehov';

  @override
  String get metricMuscleMass => 'Muskelmasse';

  @override
  String get metricBmi => 'BMI';

  @override
  String get metricBodyWater => 'Kropsvand';

  @override
  String get metricProtein => 'Protein';

  @override
  String get metricVisceralFat => 'Visceralt fedt';

  @override
  String get metricBmr => 'Hvilestofskifte';

  @override
  String get metricBoneMass => 'Knoglemasse';

  @override
  String get metricHintLower => 'Lavere er bedre';

  @override
  String get metricHintHigher => 'Højere er bedre';

  @override
  String get metricHintUsual => 'Inden for dit sædvanlige område er bedre';

  @override
  String get metricHintSteps => 'Arbejd hen imod dit daglige skridtmål';

  @override
  String get metricHintSleep => 'Sigt efter din anbefalede søvnlængde';

  @override
  String metricPeriodDays(int days) {
    return '$days dage';
  }

  @override
  String metricAvgShort(int days) {
    return 'Gns. $days d';
  }

  @override
  String metricAvgLegend(int days) {
    return 'Gns. $days dage';
  }

  @override
  String get metricAverage => 'Gennemsnit';

  @override
  String get metricRecommended => 'til i nat';

  @override
  String get metricStepGoal => '/ 10.000 skridt';

  @override
  String get unitSteps => 'skridt';

  @override
  String get briefingReadMore => 'læs mere';

  @override
  String get briefingShowLess => 'vis mindre';

  @override
  String get hrvSeriesSleep => 'Søvn';

  @override
  String get hrvSeriesBefore => 'Før træning';

  @override
  String get hrvSeriesAfter => 'Efter træning';

  @override
  String get hrvSeriesResting => 'Hvile';

  @override
  String hrvReadingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger',
      one: '1 måling',
    );
    return '$_temp0';
  }

  @override
  String hrvReadingsMixed(int count) {
    return 'Målinger: $count · blandede stillinger';
  }

  @override
  String hrvPairSummary(int pairs, String ms, String pct) {
    return 'Sammenlignelige træningspar: $pairs · medianændring $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'ældre måling, kvalitet ikke registreret';

  @override
  String hrvEndedBefore(String time) {
    return 'sluttede $time før træningen';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time efter træningen';
  }

  @override
  String get hrvExtraAfter => 'ekstra måling efter træningen';

  @override
  String get hrvNotAssigned => 'ikke knyttet til en træning';

  @override
  String get metricBaseline7 => '7 D BASIS';

  @override
  String get sportVirtualRide => 'Virtuel cykling';

  @override
  String get sportVirtualRun => 'Virtuelt løb';

  @override
  String get sportMountainBike => 'Mountainbike';

  @override
  String get activitySportKept =>
      'Ændres kun i Fjelia og bliver, når aktiviteten synkroniseres igen. Belastning, zoner og statistik bruger den nye sport.';

  @override
  String get useOriginalSport => 'Brug oprindelig sport';

  @override
  String get markNotDone => 'Ikke gjort';

  @override
  String get markDoneTitle => 'Markér som gjort';

  @override
  String get markDoneWhich => 'Med hvilken aktivitet?';

  @override
  String get markDoneWithoutActivity => 'Uden aktivitet';

  @override
  String get plusAbsence => 'Fravær';

  @override
  String get plusAbsenceHint => 'Syg, ferie, off-season';

  @override
  String get absenceIllness => 'Syg';

  @override
  String get absenceInjury => 'Skadet';

  @override
  String get absenceVacation => 'Ferie';

  @override
  String get absenceOffseason => 'Off-season';

  @override
  String get absencePeriod => 'Vælg datoer';

  @override
  String get absenceNote => 'Note (valgfri)';

  @override
  String get absenceExplain =>
      'Planlagte træninger i perioden aflyses, og planen bygges igen omkring den. Efter sygdom eller skade er den første uge tilbage let og kort.';

  @override
  String get absenceSave => 'Registrér fravær';

  @override
  String get absenceEntered => 'Registreret';

  @override
  String get absenceRemove => 'Fjern fravær';

  @override
  String get trainingWindowsTitle => 'Træningstider';

  @override
  String get trainingWindowsHint =>
      'Markér, hvornår du kan træne. Dage uden vindue bliver hviledage, ingen træning planlægges længere end dagens længste vindue, og påmindelsen kommer en time før det sidste vindue slutter.';

  @override
  String get trainingWindowsPaint => 'Kan træne';

  @override
  String get trainingWindowsErase => 'Ingen tid';

  @override
  String get trainingWindowsNotSet => 'Ikke sat: planen bruger dine hviledage';

  @override
  String get trainingWindowsClear => 'Ryd alt';

  @override
  String get windowPresetMorning => 'Før arbejde';

  @override
  String get windowPresetLunch => 'Frokostpause';

  @override
  String get windowPresetEvening => 'Aften';

  @override
  String get windowPresetWeekend => 'Weekend';

  @override
  String get missedWorkoutWindowsNote =>
      'Med træningstider kommer påmindelsen en time før det sidste vindue slutter; dette tidspunkt gælder dage uden vindue.';

  @override
  String moveIntoAbsence(String kind) {
    return 'Den dag ligger i dit fravær ($kind). Vælg en anden dag.';
  }

  @override
  String get absenceOpenEnd => 'Slut ikke kendt endnu';

  @override
  String get absenceOpenEndHint =>
      'Fjelia holder dagene fri én ad gangen, indtil du siger, at du er rask igen.';

  @override
  String absenceSince(String date) {
    return 'Siden $date';
  }

  @override
  String get absenceFitAgain => 'Rask igen';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Siden $date (dag $days). Træningerne forbliver aflyst dag for dag; når du er rask igen, er den første uge let.';
  }

  @override
  String get ownKeys => 'Egne nøgler';

  @override
  String get ownKeysIntro =>
      'Fjelia CE bruger dine egne nøgler til disse tjenester. De bliver på denne telefon og sendes kun til den tjeneste, de hører til.';

  @override
  String get ownKeysGet => 'Hent nøgle';

  @override
  String get ownKeysSaved => 'Gemt. Gem et tomt felt for at fjerne den.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Opret en AccessLink-klient, og angiv $url som omdirigerings-URL. Indtast derefter klient-id og hemmelighed her; du logger ind med din Polar-konto under Forbindelser.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Valgfrit: endnu en vejrkilde ud over Open-Meteo og Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'AI-nøgler indtastes under $section.';
  }

  @override
  String get aiOnboardingMoreBodyCloud => 'Din egen cloududbyder med API-nøgle';

  @override
  String get raceLibraryWhichDistance => 'Hvilken distance?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Udfyldt fra løbsbiblioteket ($source). Tjek arrangørens hjemmeside, før du tilmelder dig.';
  }

  @override
  String get hrZoneTrendsTitle => 'Pulszoner over tid';

  @override
  String get hrZoneTrendsHint =>
      'Tid i Z1–Z5 over uger og måneder, sammenlignet med din plan';

  @override
  String hrZoneWindowDays(int count) {
    return '$count dage';
  }

  @override
  String hrZoneWindowMonths(int count) {
    return '$count måneder';
  }

  @override
  String get hrZoneUnitTime => 'Tid';

  @override
  String get hrZoneUnitShare => 'Andel';

  @override
  String get hrZoneAllSports => 'Alle sportsgrene';

  @override
  String get hrZoneOtherSports => 'Andre sportsgrene';

  @override
  String get hrZoneNoHr => 'Ingen puls';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr med puls af $total træningstid ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Træninger: $count';
  }

  @override
  String get hrZonePartial => 'Perioden er ikke færdig';

  @override
  String get hrZoneMixedSports =>
      'Alle sportsgrene samlet: zonegrænserne er forskellige for hver sportsgren.';

  @override
  String get hrZoneHistoricalNote =>
      'Hver træning beholder de zoner, der gjaldt, da den blev optaget.';

  @override
  String get hrZoneEmpty => 'Ingen træninger med puls i denne periode.';

  @override
  String get hrZoneTapHint => 'Tryk på en søjle for de præcise tider.';

  @override
  String get hrZoneCompareTitle => 'Seneste 28 dage mod de 28 før';

  @override
  String get hrZoneTrainingTime => 'Træningstid';

  @override
  String get hrZoneCoverageLabel => 'Pulsdækning';

  @override
  String get hrZonePerZone => 'Per zone';

  @override
  String get hrZoneObservationsNote =>
      'Observationer, ikke vurderinger: hvad de betyder, afhænger af dit mål, din fase og din restitution.';

  @override
  String get hrZoneObsInsufficient =>
      'For lidt pulstid i en af de to perioder til at sammenligne.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'Træningstiden steg med $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'Træningstiden faldt med $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady => 'Træningstiden var omtrent den samme.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'Tiden i Z4+Z5 steg, mens den samlede træningstid også steg.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'Tiden i Z4+Z5 steg, mens den samlede træningstid faldt.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'Tiden i Z4+Z5 steg ved omtrent samme træningstid.';

  @override
  String get hrZoneObsHardDown => 'Tiden i Z4+Z5 faldt.';

  @override
  String get hrZoneObsEasyShareUp =>
      'Rolig tid (Z1+Z2) udgør en større del af pulstiden.';

  @override
  String get hrZoneObsEasyShareDown =>
      'Rolig tid (Z1+Z2) udgør en mindre del af pulstiden.';

  @override
  String get hrZoneObsMiddleUp => 'Tiden i Z3 steg.';

  @override
  String get hrZoneObsMiddleDown => 'Tiden i Z3 faldt.';

  @override
  String get hrZoneObsCoverage =>
      'Pulsdækningen er forskellig mellem perioderne: en del af en ændring kan skyldes manglende data.';

  @override
  String get hrZonePlanTitle => 'Planlagt og optaget';

  @override
  String get hrZoneThisWeek => 'Denne uge';

  @override
  String get hrZoneLastWeek => 'Sidste uge';

  @override
  String get hrZonePlanned => 'Planlagt';

  @override
  String get hrZoneRecorded => 'Optaget';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Sammenlignelige: $comparable af $total planlagte træninger';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Misset: $count (ikke med i den planlagte tid)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Planlagt efter watt: $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Planlagt efter tempo: $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Uden pulsmål: $count';
  }

  @override
  String get hrZonePlanNone =>
      'Ingen sammenlignelige planlagte træninger i denne uge.';

  @override
  String get hrZoneDeviation => 'Tydelig forskel';

  @override
  String get hrZonePlanNote =>
      'Kun træninger planlagt i pulszoner sammenlignes; den optagne tid kommer fra de samme sportsgrene.';

  @override
  String get hrZoneBoundsTitle => 'Brugte zoner';

  @override
  String get hrZoneHistoryTitle => 'Zonegrænser over tid';

  @override
  String hrZoneSince(String date) {
    return 'fra $date';
  }

  @override
  String get hrZoneFromStart => 'fra starten';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % let';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time med puls';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m denne uge';
  }

  @override
  String get myZones => 'Mine zoner';

  @override
  String get myZonesHeartRate => 'Puls';

  @override
  String get myZonesPower => 'Watt';

  @override
  String get exerciseAbout => 'Om';

  @override
  String get exerciseMuscles => 'Muskler';

  @override
  String get exerciseNoMuscleData => 'Ingen muskeldata for dine egne øvelser.';

  @override
  String get musclePrimary => 'Primære';

  @override
  String get muscleSecondary => 'Sekundære';

  @override
  String get muscleQuads => 'Forlår';

  @override
  String get muscleHamstrings => 'Baglår';

  @override
  String get muscleGlutes => 'Baller';

  @override
  String get muscleCalves => 'Lægge';

  @override
  String get muscleAdductors => 'Adduktorer';

  @override
  String get muscleCore => 'Core';

  @override
  String get muscleObliques => 'Skrå mavemuskler';

  @override
  String get muscleLowerBack => 'Lænd';

  @override
  String get muscleLats => 'Latissimus';

  @override
  String get muscleUpperBack => 'Øvre ryg';

  @override
  String get muscleChest => 'Bryst';

  @override
  String get muscleShoulders => 'Skuldre';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleForearms => 'Underarme';

  @override
  String get pinnedNote => 'Fastgjort note';

  @override
  String get pinnedNoteHint =>
      'Vises hver gang du laver denne øvelse, i hver træning.';

  @override
  String get searchYoutube => 'Søg på YouTube';

  @override
  String get searchYoutubeHint =>
      'Åbner YouTube med øvelsens navn. Intet andet forlader appen.';

  @override
  String get exerciseVideos => 'Videoer';

  @override
  String get exerciseVideosHint =>
      'Fundet på YouTube alene ud fra øvelsens navn. Tryk på en for at se den.';

  @override
  String get workoutNote => 'Træningsnote';

  @override
  String get exerciseNoteToday => 'Note for i dag';

  @override
  String get routineNote => 'Rutinenote';

  @override
  String get routineNoteHint =>
      'Vises i træningsmodus hver gang du starter denne træning.';

  @override
  String get quickStartEmpty =>
      'Ingen øvelser endnu. Tilføj hver, når du starter den.';

  @override
  String get plusQuickStrength => 'Fri styrke';

  @override
  String get plusQuickStrengthHint => 'Træningsmodus uden plan';

  @override
  String get reflectionTitle => 'Refleksion';

  @override
  String get reflectionPrompt => 'Hvordan gik det? Et par ord hjælper coachen.';

  @override
  String get reflectionFeltStrong => 'Følte mig stærk';

  @override
  String get reflectionLegsHeavy => 'Tunge ben';

  @override
  String get reflectionTired => 'Træt';

  @override
  String get reflectionSleptBadly => 'Sov dårligt';

  @override
  String get reflectionPain => 'Noget gjorde ondt';

  @override
  String get reflectionHeat => 'For varmt';

  @override
  String get metricNoReading => 'Ingen måling';

  @override
  String metricGapTitle(String date) {
    return 'Ingen måling for $date';
  }

  @override
  String get metricGapNight =>
      'Der kom intet for denne nat. Bær uret eller ringen om natten og synkroniser – natten vises, når en kilde sender den.';

  @override
  String get metricGapDay =>
      'Der er endnu intet kommet for denne dag. Synkroniser for at hente det; disse værdier kommer fra uret i løbet af dagen.';

  @override
  String metricGapLast(String value, String date) {
    return 'Seneste måling: $value den $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'Ingen søvn registreret for $date';
  }

  @override
  String get coachMessage => 'Besked fra FjeliaAI';

  @override
  String coachDayTitle(String date) {
    return '$date · Overblik';
  }

  @override
  String get coachDayEmpty => 'FjeliaAI efterlod ingen briefing for denne dag.';

  @override
  String get coachDayKept => 'Briefinger gemmes i 400 dage på denne enhed.';

  @override
  String coachDayOverview(int count) {
    return 'Dagens overblik ($count)';
  }

  @override
  String get coachDayMessages => 'Beskeder fra FjeliaAI i løbet af dagen';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro: når dit stress stiger tydeligt, eller din energi bliver lav, sendes dagens værdier og sundhedsoversigten til Fjelia AI Pro, som efterlader en kort besked på Hjem. Højst 3 om dagen, ingen notifikationer.';

  @override
  String get proBriefing => 'FjeliaAI skriver briefingen';

  @override
  String get proBriefingHint =>
      'FjeliaPro: Fjelia AI Pro (den lille model) skriver dine briefinger i stedet for Apple Intelligence. Parathed, plan og sundhedsoversigt sendes til Fjelia AI Pro (Mistral i EU, OpenAI som reserve). Svarer den ikke, skriver Apple Intelligence den som hidtil.';

  @override
  String get homeSky => 'Vejrhimmel på Hjem';

  @override
  String get homeSkyHint =>
      'En blød himmel øverst på Hjem, der følger dagens vejr og tidspunktet på dagen.';

  @override
  String get syncComputers => 'Computere';

  @override
  String get syncComputersSubtitle =>
      'Synkroniser med Fjelia på en Mac eller pc';

  @override
  String get syncComputersFooter =>
      'Din computer får en kopi af dine aktiviteter, planer og sundhedsdata over det lokale netværk og via internettet, hvis du tillader det nedenfor.';

  @override
  String get syncOverInternet => 'Synkroniser via internettet';

  @override
  String get syncOverInternetHint =>
      'Når din computer ikke er på samme netværk, sendes din træning til den via Fjelias relæ, end-to-end-krypteret. Billeder og videoer venter på det lokale netværk.';

  @override
  String get syncViaInternet =>
      'Ikke på samme netværk: din træning sendes til den via internettet.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sender via internettet … $countString ændringer sendt';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sidst sendt via internettet $when · $countString ændringer';
  }

  @override
  String get syncPairComputer => 'Par med en computer';

  @override
  String get syncScanHint =>
      'Åbn Fjelia på din computer, og vælg Par telefon. Scan derefter den viste kode.';

  @override
  String get syncNotAPairingCode => 'Det er ikke en Fjelia-parringskode.';

  @override
  String get syncNow => 'Synkroniser nu';

  @override
  String get syncUnpair => 'Ophæv parring';

  @override
  String syncUnpairTitle(String name) {
    return 'Ophæv parring med $name?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name beholder de data, den allerede har, men får ikke flere ændringer fra denne telefon.';
  }

  @override
  String syncInProgress(int count) {
    return 'Synkroniserer … $count ændringer sendt';
  }

  @override
  String syncDone(int count) {
    return 'Opdateret · $count ændringer sendt';
  }

  @override
  String get syncUnreachable =>
      'Computeren kan ikke nås. Sørg for, at Fjelia er åben på den, og at begge enheder er på samme netværk.';

  @override
  String get syncCodeExpired =>
      'Koden er ikke længere gyldig. Vis en ny kode på computeren.';

  @override
  String get syncUpdateBoth =>
      'Opdater Fjelia på begge enheder, og synkroniser igen.';

  @override
  String get syncPairAgain =>
      'Computeren kender ikke længere denne telefon. Par den igen.';

  @override
  String get syncNoComputers => 'Ingen computer parret endnu.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'Opdateret · $sent sendt, $received modtaget';
  }

  @override
  String get thresholdSourceLab => 'Laboratorietest';

  @override
  String get gearTitle => 'Udstyr';

  @override
  String get gearEmpty =>
      'Tilføj sko og cykler for at se, hvor langt de har været, og hvornår de skal udskiftes.';

  @override
  String get gearAdd => 'Tilføj udstyr';

  @override
  String get gearEdit => 'Rediger udstyr';

  @override
  String get gearKindShoes => 'Sko';

  @override
  String get gearKindBike => 'Cykel';

  @override
  String get gearKindOther => 'Andet';

  @override
  String get gearName => 'Navn';

  @override
  String get gearBrand => 'Mærke';

  @override
  String get gearStartKm => 'Distance før Fjelia (km)';

  @override
  String get gearRetireAt => 'Udskift ved (km)';

  @override
  String get gearDefault =>
      'Tæl hvert løb eller hver tur med, medmindre andet er valgt';

  @override
  String get gearRetire => 'Pensioner';

  @override
  String get gearUseAgain => 'Brug igen';

  @override
  String get gearRetired => 'Pensioneret';

  @override
  String gearLeft(int km, int limit) {
    return '$km km tilbage af $limit';
  }

  @override
  String gearDue(int limit) {
    return 'Tid til udskiftning: over $limit km';
  }

  @override
  String gearActivities(int count) {
    return '$count aktiviteter';
  }

  @override
  String get gearNone => 'Ingen';

  @override
  String get diaryTitle => 'Dagbog';

  @override
  String get diaryEmpty =>
      'Noter om aktiviteter, træninger og hvordan en træning føltes, samles her ét sted.';

  @override
  String get diarySearch => 'Søg i noter';

  @override
  String get diaryKindActivity => 'Aktivitetsnote';

  @override
  String get diaryKindSession => 'Træningsnote';

  @override
  String get diaryKindFeeling => 'Sådan føltes det';

  @override
  String get diaryKindCoach => 'Note til træneren';

  @override
  String get diaryKindAbsence => 'Fravær';

  @override
  String get diaryKindEcg => 'EKG-note';

  @override
  String diaryEffort(int n) {
    return 'Anstrengelse $n af 10';
  }

  @override
  String get diaryNoResults => 'Ingen note indeholder det.';

  @override
  String get labTitle => 'Laboratorietests';

  @override
  String get labEmpty =>
      'Indtast en laktat-trinstest for at finde din aerobe og anaerobe tærskel.';

  @override
  String get labEnter => 'Indtast en test';

  @override
  String get labBike => 'Cykel';

  @override
  String get labRun => 'Løb';

  @override
  String get labPower => 'Watt (W)';

  @override
  String get labPace => 'Tempo (min:s pr. km)';

  @override
  String get labHr => 'Puls';

  @override
  String get labLactate => 'Laktat (mmol/l)';

  @override
  String get labAddStep => 'Tilføj trin';

  @override
  String get labSave => 'Gem test';

  @override
  String get labLt1 => 'Aerob tærskel (LT1)';

  @override
  String get labLt2 => 'Anaerob tærskel (LT2)';

  @override
  String get labUse => 'Brug som tærskler';

  @override
  String get labUsed => 'Gemt i dine tærskler.';

  @override
  String get labDelete => 'Slet test';

  @override
  String get labTooFew => 'Der skal mindst tre trin til.';

  @override
  String get labExplain =>
      'LT1 er, hvor laktat først stiger 0,5 mmol/l over hvile; LT2, hvor det begynder at stige stejlt. Rolig træning holdes under LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Synkroniserer… $sent af $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Sidst synkroniseret $when';
  }

  @override
  String get courseTitle => 'Rute';

  @override
  String get courseAdd => 'Tilføj ruten';

  @override
  String get courseAddHint =>
      'Mange løb har deres rute i løbsbiblioteket med depoter og tidsgrænser. Ellers tilføj arrangørens GPX-fil.';

  @override
  String get courseFromLibrary => 'Find i løbsbiblioteket';

  @override
  String get courseFromFile => 'Åbn GPX-fil';

  @override
  String get courseNoLibraryCourse => 'Ingen rute i biblioteket';

  @override
  String get courseNotFetched =>
      'Arrangørens rute kunne ikke hentes. Prøv igen, eller tilføj selv GPX-filen.';

  @override
  String get courseUnreadable => 'Der er ingen rute i denne fil.';

  @override
  String get courseNoElevation =>
      'Denne rute har ingen højder, så stigningerne kan ikke vises. Prøv arrangørens fil.';

  @override
  String get courseDistance => 'Distance';

  @override
  String get courseClimb => 'Stigning';

  @override
  String get courseDescent => 'Nedstigning';

  @override
  String get courseEffort => 'Indsats';

  @override
  String get courseEffortNote => 'km + stigning / 100 (ITRA)';

  @override
  String get courseSteep => 'Stejle stykker';

  @override
  String get courseSteepNote => 'stejleste 5 % af 100 m';

  @override
  String get courseHighest => 'Højeste punkt';

  @override
  String get courseClimbs => 'Stigninger';

  @override
  String courseClimbsCount(int count) {
    return '$count på 50 m eller mere';
  }

  @override
  String get courseNoClimbs => 'Ingen stigning på 50 m eller mere';

  @override
  String get courseGradients => 'Hældninger';

  @override
  String get courseBandSteepDown => 'Stejlt ned';

  @override
  String get courseBandDown => 'Ned';

  @override
  String get courseBandGentlyDown => 'Svagt ned';

  @override
  String get courseBandFlat => 'Fladt';

  @override
  String get courseBandGentlyUp => 'Svagt op';

  @override
  String get courseBandUp => 'Op';

  @override
  String get courseBandSteepUp => 'Stejlt op';

  @override
  String get coursePlan => 'Dit løb';

  @override
  String get coursePlanFrom => 'Fra dine løb i bakker de seneste seks måneder';

  @override
  String get coursePlanNeedsRuns =>
      'Optag et par løb med højde i bakker: din tid på ruten beregnes ud fra dem.';

  @override
  String get courseFinish => 'Mål';

  @override
  String get courseArrival => 'Ankomst';

  @override
  String get courseSetStart => 'Angiv start';

  @override
  String courseStartAt(String time) {
    return 'Start $time';
  }

  @override
  String get courseLegTo => 'Til';

  @override
  String get courseLeg => 'Etape';

  @override
  String get courseTotal => 'I alt';

  @override
  String get courseCutoff => 'Tidsgrænse';

  @override
  String courseAhead(String time) {
    return '$time foran';
  }

  @override
  String courseLate(String time) {
    return '$time for sent';
  }

  @override
  String get coursePlanNote =>
      'Tid i bevægelse i dit tempo på hver hældning, sat ned for løbets længde, mørket og varmen du angiver, med dine pauser ved depoterne.';

  @override
  String get coursePace => 'Dit tempo i bakker';

  @override
  String coursePaceNote(String pace) {
    return 'Hældningsjusteret tempo $pace · hældninger under 2 km bruger Minetti-formlen';
  }

  @override
  String get courseProTeaser =>
      'Din sluttid, tiden ved hvert kontrolpunkt og marginen til hver tidsgrænse ud fra dine egne løb i bakker.';

  @override
  String get courseCheckpoints => 'Kontrolpunkter';

  @override
  String get courseCheckpointAdd => 'Tilføj kontrolpunkt';

  @override
  String get courseCheckpointName => 'Navn';

  @override
  String get courseCutoffAfterStart => 'Tidsgrænse (t:mm efter start)';

  @override
  String get courseSetStartFirst =>
      'Angiv starttidspunktet for at indtaste tidsgrænser.';

  @override
  String get courseReplace => 'Erstat rute';

  @override
  String get courseRemove => 'Fjern rute';

  @override
  String get courseSearchLibrary => 'Løbsnavn eller by';

  @override
  String get courseNoRaceFound =>
      'Intet løb fundet. Prøv byen, eller tilføj selv GPX-filen.';

  @override
  String courseAidStations(int count) {
    return '$count depoter';
  }

  @override
  String courseRun(String km) {
    return '$km km løbet';
  }

  @override
  String get courseRaceDay => 'Løbsdag';

  @override
  String get courseHigh => 'Forventet højeste temperatur (°C)';

  @override
  String get courseHighNote =>
      'Over 15 °C sinker hver grad dagslyset med omkring 0,55 % (0,34–0,77 %, Wegelin & Hoffman 2011).';

  @override
  String get courseNight => 'Langsommere i mørke';

  @override
  String get courseNightNote =>
      'Dit eget skøn: hvor meget langsommere du løber med pandelampe.';

  @override
  String get courseStop => 'Minutter ved hvert depot';

  @override
  String courseInDark(String time) {
    return '$time i mørke';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g kulhydrat, $fluid ml, $sodium mg natrium i timen';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => 'Klar til denne rute?';

  @override
  String get courseReadinessNote =>
      'Dine løb de seneste otte uger ved siden af det, ruten kræver.';

  @override
  String get courseLongestRun => 'Længste løb';

  @override
  String get courseWeekClimb => 'Flest højdemeter på en uge';

  @override
  String get courseBiggestClimb => 'Største stigning i ét stræk';

  @override
  String get courseBiggestDescent => 'Største nedstigning i ét stræk';

  @override
  String courseVersus(String you, String course) {
    return '$you · rute $course';
  }

  @override
  String get courseResult => 'Planlagt og løbet';

  @override
  String get courseResultNote =>
      'Hvert kontrolpunkt ved samme andel af urets distance som af rutens.';

  @override
  String courseFaster(String time) {
    return '$time hurtigere';
  }

  @override
  String courseSlower(String time) {
    return '$time langsommere';
  }

  @override
  String get crewCard => 'Crew-kort';

  @override
  String get crewCheckpoint => 'Kontrolpunkt';

  @override
  String get crewUpDown => 'Op / ned';

  @override
  String get crewDue => 'Forventet';

  @override
  String get crewHandOver => 'Udlevér til næste etape';

  @override
  String crewStart(String time) {
    return 'Start $time';
  }

  @override
  String crewFinishRange(String time, String from, String to) {
    return 'Mål $time ($from–$to)';
  }

  @override
  String crewFuel(int carbs, String litres, int sodium) {
    return '$carbs g kulhydrat · $litres l · $sodium mg natrium';
  }

  @override
  String get crewFooter => 'Planlagt med Fjelia ud fra mine egne løb i bakker.';

  @override
  String get messagesTitle => 'Beskeder';

  @override
  String get messagesEmpty =>
      'Du og din træner lærer hinanden at kende, når denne telefon synkroniserer i nærheden af trænerens computer. Derefter kan I skrive til hinanden hvor som helst fra.';

  @override
  String get messagesNoThreads => 'Ingen beskeder endnu.';

  @override
  String messagesWriteTo(String name) {
    return 'Skriv til $name';
  }

  @override
  String get messagesYourName => 'Dit navn';

  @override
  String get messagesYourNameHelp => 'Det navn, din træner og din gruppe ser.';

  @override
  String get messagesHint => 'Besked';

  @override
  String get messagesSend => 'Send';

  @override
  String get messagesWaiting => 'venter på at blive sendt';

  @override
  String get messagesLeaveGroup => 'Forlad gruppen';

  @override
  String get messagesGone => 'Du er ikke længere med i denne gruppe.';

  @override
  String get messagesYou => 'Dig';

  @override
  String messagesStarted(String who, String title) {
    return '$who oprettede \"$title\"';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who tilføjede $names';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who fjernede $names';
  }

  @override
  String messagesLeft(String who) {
    return '$who forlod gruppen';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who omdøbte gruppen til \"$title\"';
  }

  @override
  String get messagesPrivacy =>
      'Krypteret på denne telefon til hver enhed i samtalen. Fjelias server videresender kun beskederne og kan ikke læse dem.';

  @override
  String get messagesRecovery => 'Gendannelseskode';

  @override
  String get messagesRecoveryMake => 'Lav en ny gendannelseskode';

  @override
  String get messagesRecoveryHelp =>
      'Hvis denne telefon bliver væk, fortsætter en ny som dig med denne kode: din træner, dine grupper, dine kommende beskeder. En ny kode gør den gamle ugyldig.';

  @override
  String get messagesRecoveryShown =>
      'Skriv koden ned, eller gem den i din adgangskodeadministrator. Den vises kun nu.';

  @override
  String get messagesRecoveryUnreachable =>
      'Ingen forbindelse til Fjelias server. Prøv igen senere.';

  @override
  String get messagesRestore => 'Jeg har en gendannelseskode';

  @override
  String get messagesRestoreHint => 'Gendannelseskode';

  @override
  String get messagesRestoreWrong =>
      'Koden blev ikke fundet eller passer ikke.';

  @override
  String get messagesCopy => 'Kopiér';

  @override
  String get messagesDone => 'Færdig';

  @override
  String get coachingTitle => 'Coaching';

  @override
  String get coachingSubtitle => 'Din coach og hvad de ser';

  @override
  String get coachingNone =>
      'Ingen coach endnu. Når en coach inviterer dig, så åbn deres link her.';

  @override
  String get coachingJoin => 'Følg en coach';

  @override
  String get coachingJoinHelp =>
      'Indsæt det invitationslink, din coach sendte dig.';

  @override
  String get coachingNotInvite => 'Dette er ikke en Fjelia-coachinginvitation.';

  @override
  String get coachingOwnInvite => 'Denne invitation er din egen.';

  @override
  String get coachingCoachUnknown =>
      'Denne coachs enheder kendes ikke endnu. Bed dem åbne Fjelia, og prøv igen.';

  @override
  String get coachingUnreachable =>
      'Fjelias server kan ikke nås. Prøv igen, når du er online.';

  @override
  String coachingConsentTitle(String name) {
    return 'Vil du coaches af $name?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name har inviteret dig. Vælg, hvad $name må se. Du kan ændre det eller stoppe coachingen når som helst.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Sundhed, EKG og ernæring er helbredsdata: de når kun $name, hvis du slår dem til.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Krypteret på denne telefon til ${name}s enheder. Fjelias server sender det kun videre og kan ikke læse det.';
  }

  @override
  String coachingConsentCode(String name) {
    return '${name}s skærm viser denne kode. Læs den op, personligt eller i telefonen:';
  }

  @override
  String get coachingConsentShare => 'Del og send';

  @override
  String get coachingCancel => 'Annuller';

  @override
  String get coachingContinue => 'Fortsæt';

  @override
  String coachingReadCode(String name, String code) {
    return 'Læs denne kode for $name: $code. Når $name accepterer, ser de det, du valgte.';
  }

  @override
  String coachingWaiting(String name) {
    return 'Venter på, at $name accepterer';
  }

  @override
  String coachingSince(String date) {
    return 'Coachet siden $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Stoppet $date';
  }

  @override
  String coachingShares(String name) {
    return 'Hvad $name ser';
  }

  @override
  String get coachingEnd => 'Stop coaching';

  @override
  String coachingEndConfirm(String name) {
    return 'Stop coaching med $name?';
  }

  @override
  String coachingEndBody(String name) {
    return 'Intet nyt når $name. Det, de allerede har fået, bliver hos dem.';
  }

  @override
  String get coachingEndAction => 'Stop';

  @override
  String get coachingScopePlan => 'Plan';

  @override
  String get coachingScopeActivities => 'Aktiviteter';

  @override
  String get coachingScopeHealth => 'Sundhed';

  @override
  String get coachingScopeEcg => 'EKG';

  @override
  String get coachingScopeNutrition => 'Ernæring';

  @override
  String get coachingScopeAiCoach => 'FjeliaAI-noter';

  @override
  String get coachingScopeMedia => 'Fotos og filer';

  @override
  String get messagesChoosePhoto => 'Vælg foto';

  @override
  String get messagesRemovePhoto => 'Fjern foto';

  @override
  String get messagesRelayProblem =>
      'Fjelias server kan ikke sende beskeder videre lige nu. De venter på denne telefon og sendes af sig selv, så snart det går.';

  @override
  String get sessionComments => 'Kommentarer med din coach';

  @override
  String get sessionCommentHint => 'Skriv til din coach om denne træning';

  @override
  String coachingConsentAssistant(String name) {
    return '$name er assistenttræner: ser det, du deler, og kan kommentere, men ændrer ikke din plan.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Del';

  @override
  String get messagesSavePhoto => 'Gem i Fotos';

  @override
  String get messagesPhotoSaved => 'Gemt i Fotos.';

  @override
  String get messagesPhotoNotSaved =>
      'Ikke gemt. Fjelia skal måske have tilladelse til at tilføje fotos (Indstillinger › Fjelia › Fotos).';

  @override
  String coachingAi(String name) {
    return 'Lad FjeliaAI analysere det for $name';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Dine delte data går så gennem Fjelia til en AI-udbyder, kun når $name spørger FjeliaAI om dig. Slået fra, indtil du slår det til.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name har ændret din plan';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Tilføjet: $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Flyttet: $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Ændret: $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Fjernet: $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Forstået';

  @override
  String get coachPlanReply => 'Svar';

  @override
  String get notificationChannelMessages => 'Beskeder';

  @override
  String get relayNotificationPhoto => 'Foto';

  @override
  String get coachingRecoveryNudgeTitle => 'Gem en gendannelseskode';

  @override
  String get coachingRecoveryNudge =>
      'Mister du denne telefon, bringer koden dine træningsforbindelser og samtaler over på en ny. Ingen andre kan gendanne dem for dig.';

  @override
  String get coachingNothingSent => 'Intet sendt endnu';

  @override
  String coachingLastSent(String when) {
    return 'Sidst sendt $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Deling ændret $day';
  }

  @override
  String get findCoachAsk => 'Spørg om coaching';

  @override
  String get findCoachReport => 'Anmeld';

  @override
  String get findCoachReported => 'Tak, nogen hos Fjelia ser på det.';

  @override
  String get messagesTakePhoto => 'Tag et foto';

  @override
  String get findCoachQualifications => 'Licenser og kvalifikationer';

  @override
  String get findCoachQualificationsNote =>
      'Som træneren selv angiver dem; ikke tjekket af Fjelia.';

  @override
  String get directoryOrder =>
      'Rækkefølge: trænere der tager atleter først, derefter blandet på ny hver dag. Ingen betaler for en plads.';

  @override
  String get coachingMyCoaches => 'Mine trænere';

  @override
  String get askSend => 'Send anmodning';

  @override
  String askNoteHint(String name) {
    return 'Et par ord til $name: dit mål, din erfaring (valgfrit)';
  }

  @override
  String get askSentTitle => 'Anmodning sendt';

  @override
  String askSentBody(String name) {
    return '$name har din anmodning nu. Du får en besked, så snart $name siger ja; indtil da står $name under Mine trænere.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Kort';

  @override
  String get payTransfer => 'Bankoverførsel';

  @override
  String get payInvoice => 'Faktura';

  @override
  String get payOther => 'Andet';

  @override
  String coachPayment(String methods) {
    return 'Betaling: $methods';
  }

  @override
  String get safePayTitle => 'Betal sikkert';

  @override
  String get safePayBody =>
      'Fjelia håndterer ingen penge: du betaler din coach direkte. Betal måned for måned, aldrig store beløb på forhånd, og vælg helst betaling med køberbeskyttelse (PayPal varer og tjenester, kort).';

  @override
  String get verifiedBadge => 'Tjekket af Fjelia';

  @override
  String coachingMayChange(String name) {
    return 'Hvad $name må ændre';
  }

  @override
  String get coachingWritePlan => 'Træninger, løb, fravær';

  @override
  String get coachingWriteActivities => 'Titel, sport, styrkelogs';

  @override
  String get coachingWriteHealth => 'Pulszoner og tærskler';

  @override
  String get addCoach => 'Tilføj din coach';

  @override
  String get addCoachTile => 'Med koden fra din coach';

  @override
  String get addCoachHelp =>
      'Din coach giver dig sin coachkode. Indtast den for at se, hvem det er, og bede om coaching.';

  @override
  String get addCoachCode => 'Coachkode';

  @override
  String get addCoachFind => 'Find coach';

  @override
  String get addCoachNotFound =>
      'Ingen coach har denne kode. Tjek den med din coach.';

  @override
  String get addCoachUnreachable =>
      'Fjelia kan ikke nås lige nu. Prøv igen senere.';

  @override
  String get addCoachForCoaches =>
      'Er du coach? Fjelia til Mac giver dig din coachkode.';

  @override
  String get inviteCoachTitle => 'Er din coach ikke på Fjelia endnu?';

  @override
  String get inviteCoach => 'Invitér din coach';

  @override
  String inviteCoachText(String link) {
    return 'Jeg træner med Fjelia og vil gerne have, at du coacher mig med den. Det er gratis for mig, Fjelia tager intet af dit honorar, og du ser mine træningsdata direkte. Sådan virker det: $link';
  }

  @override
  String coachingEndForget(String name) {
    return 'Bed også $name om at slette mine data';
  }

  @override
  String get bestPowerRide => 'Bedste watt, cykel';

  @override
  String bestPowerYears(String year, String last) {
    return '$year mod $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Kritisk effekt $cp W · W′ $wPrime kJ i år';
  }

  @override
  String get addCoachOwnCode =>
      'Det er din egen coachkode. Giv den til dine atleter.';

  @override
  String get btwopBleConnection => 'Direkte Bluetooth-forbindelse';

  @override
  String get btwopConnectionTitle =>
      'Bluetooth-import til WHOOP-bånd (uofficiel)';

  @override
  String get btwopBleIntro =>
      'Synkroniser sensorhistorik direkte fra dit WHOOP-armbånd. Du behøver hverken WHOOP-konto eller internet.';

  @override
  String get btwopPairingHint =>
      'Afbryd først WHOOP-appen og andre enheder. Sæt armbåndet i parringstilstand, og hold det tæt på. Tjek Bluetooth-tilladelsen og gamle parringer i telefonens indstillinger, hvis det mislykkes.';

  @override
  String btwopLastSync(String date) {
    return 'Senest fuldførte synkronisering: $date';
  }

  @override
  String get btwopDeepData => 'Aktivér ekstra WHOOP 5-data';

  @override
  String get btwopDeepDataHint =>
      'Skriver vedvarende sensorindstillinger til armbåndet ved næste synkronisering. At slå dette fra fortryder ikke tidligere ændringer.';

  @override
  String get btwopSyncNow => 'Synkroniser nu';

  @override
  String get btwopScanning => 'Søger efter WHOOP…';

  @override
  String get btwopConnecting => 'Forbinder og parrer…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Gemmer historik. Pakker: $frames; pulsmålinger: $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Overførsel afsluttet. Gemte pakker: $frames; pulsmålinger: $samples.';
  }

  @override
  String get btwopSyncError =>
      'Synkroniseringen blev ikke færdig. Tjek Bluetooth, tag armbåndet på, luk WHOOP, og prøv igen. Gemte blokke bevares; ubekræftet historik hentes igen.';

  @override
  String btwopBattery(int percent) {
    return 'Batteri: $percent%';
  }

  @override
  String get btwopScan => 'Find WHOOP';

  @override
  String get btwopDataLimits =>
      'Pulsen vises live, og genkendt historik tilføjes pulsgrafen. Alle pakker, inklusive RR-intervaller og rå sensorer, gemmes lokalt til senere afkodning. Søvnstadier, SpO₂ og restitution beregnes endnu ikke. Rå historik bliver på denne enhed.';

  @override
  String get btwopNoDevices =>
      'Ingen WHOOP fundet. Slå parringstilstand til, og prøv igen.';

  @override
  String get sleepReference => 'SØVNREFERENCE';

  @override
  String get sleepDeviceEstimate => 'ENHEDENS ESTIMAT';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Automatisk sammenligning fra $nights tidligere nætter; ikke et målt personligt søvnbehov.';
  }

  @override
  String get sleepReferenceDefault =>
      '8 t som reference, så længe der er registreret færre end 14 nætter.';

  @override
  String get sleepReferenceCaution =>
      'En længere nat dokumenterer ikke fuld restitution efter gentagen kort søvn.';

  @override
  String get sleepOwnModel => 'Fjelias søvnvejledning';

  @override
  String get sleepModelMissingTime =>
      'Søvnstart mangler; den historiske reference bruges.';

  @override
  String get sleepModelSparse =>
      'For lidt sammenlignelig historik; referencen bruges.';

  @override
  String get sleepModelIncomplete =>
      'Søvn-/vågenhistorikken har huller; den historiske reference bruges.';

  @override
  String get sleepModelAdjusted =>
      'Eksperimentel justering fra din søvn-/vågenhistorik.';

  @override
  String sleepModelTime(String time) {
    return 'Sammenligning for søvn med start $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Modelinterval: $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Søvn-/vågendækning i de foregående 24 t: $percent %.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Egnede kalibreringsnætter: $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'Personlig kalibrering er ufuldstændig; modellen bruger sin referencetilstand.';

  @override
  String get sleepModelSourceChanged =>
      'Et kildeskift afbrød den personlige kalibrering.';

  @override
  String get sleepModelLimited => 'Estimatet nåede modellens grænse.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short af $count registrerede nætter de sidste 7 dage var under referencen.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Enhedens estimat: $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Forskningsarkiv med Hilo BLE-pakker og producentens blodtryks- og pulsresultater. En optagelse kan omfatte mange pakker. Resultater forbliver uden tilknytning, indtil de forbindes eksplicit. Lokal blodtryksberegning er endnu ikke tilgængelig.';

  @override
  String get hiloArchiveExportJson => 'Eksportér hele arkivet (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'Eksportér HEX / blodtryk / puls (Markdown)';

  @override
  String get hiloArchiveImportJson =>
      'Importér arkiv eller optagelsesnoter (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'Denne separate forskningsdatabase indgår ikke i den normale sikkerhedskopi eller enhedssynkronisering. Gem den fulde JSON-eksport som sikkerhedskopi. Lagerfejl vises her; Hilo-synkroniseringen fortsætter uændret.';

  @override
  String get chestStrapReminderTitle => 'Tag dit pulsbælte på';

  @override
  String get chestStrapReminderBody =>
      'Dagens plan indeholder en DFA α1-træning. Brug dit pulsbælte til at registrere RR-intervaller; optiske håndledssensorer kan ikke levere de nødvendige data.';

  @override
  String get hiloCalibrationTitle => 'Blodtryksmåling (offline)';

  @override
  String get hiloMeasureNowTitle => 'Mål blodtryk';

  @override
  String get hiloMeasureNowSubtitle =>
      'Vælg manchet og wearables; tre runder med et minuts mellemrum, bliver på denne telefon';

  @override
  String get hiloMeasureReady => 'Klar til at måle.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Måling $round af $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Næste måling om $seconds s. Sid stille, armen afslappet.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Gennemsnit $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo er optaget, sandsynligvis med synkronisering. Prøver igen om $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Enheder';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Manchet';

  @override
  String get hiloDeviceNotPaired => 'Ikke parret';

  @override
  String get hiloDevicesRole =>
      'Podden optager pulsbølgen, manchetten måler trykket. Sammen fastlægger de niveauet for offline-estimatet.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod og manchet sammen, gemmes på denne telefon';

  @override
  String get hiloCalibrationRequired =>
      'Par først pod og manchet under Forbindelser.';

  @override
  String get hiloCalibrationReady => 'Klar til kalibrering';

  @override
  String get hiloCalibrationPreparing => 'Forbinder pod og manchet…';

  @override
  String get hiloCalibrationQuality => 'Kontrollerer poddens signal…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Næste måling om $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Måling $round af 3';
  }

  @override
  String get hiloCalibrationUploading => 'Sender de parrede målinger til Hilo…';

  @override
  String get hiloCalibrationSuccess => 'Hilo har accepteret kalibreringen.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo beder om et ekstra trin. Åbn Hilo-appen for at se instruktionerne.';

  @override
  String get hiloCalibrationStopped => 'Måling stoppet.';

  @override
  String get hiloCalibrationUnavailable =>
      'Kalibrering er ikke tilgængelig i denne version.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'Manchetten returnerede et måleformat, der ikke understøttes. Kalibrer med Hilo-appen.';

  @override
  String get hiloCalibrationBusy =>
      'En Hilo-handling er allerede i gang. Vent, til den er færdig.';

  @override
  String get hiloCalibrationSignal =>
      'Bevægelse eller svagt signal registreret. Kontroller placeringen, sid stille, og prøv igen.';

  @override
  String get hiloCalibrationError =>
      'Målingen mislykkedes. Kontroller Bluetooth og enhederne, og prøv igen.';

  @override
  String get hiloResearchTitle => '24-timers blodtryksmåling (offline)';

  @override
  String hiloResearchCount(int count) {
    return 'Gemt på denne telefon: $count';
  }

  @override
  String get hiloResearchMeasure => 'Mål nu';

  @override
  String get hiloResearchSaved => 'Gemt på denne telefon.';

  @override
  String get hiloResearchSeries =>
      'Automatisk: en måling hver time i 24 timer. Den fortsætter med låst skærm eller i en anden app: mens den kører, holder Fjelia en grov placeringssession åben (blå indikator; ingen position bruges). Hold telefonen nær pod og manchet, helst i opladeren.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Måler hver time indtil $time';
  }

  @override
  String get hiloResearchSeriesStart => 'Start 24-timers kalibrering';

  @override
  String get hiloResearchSeriesStop => 'Stop måling';

  @override
  String hiloResearchNext(String time) {
    return 'Næste måling: $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done gode par, $blocks af 8 tretimersblokke dækket';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod og manchet hver time i 24 timer, gemmes på denne telefon';

  @override
  String hiloAutoNextIn(String time) {
    return 'Næste måling om $time';
  }

  @override
  String get hiloAutoOff => 'Kører ikke. Start den nedenfor.';

  @override
  String hiloStepRecording(int seconds) {
    return 'Podden optager din puls: $seconds s tilbage. Hold dig i ro.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'Måling $round af 3 starter om $seconds s. Sid stille, armen afslappet.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'Målingen starter om $seconds s. Sid stille, armen afslappet.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'Manchetten pumpes op, mens podden måler: ca. $seconds s tilbage. Bevæg dig ikke, og tal ikke.';
  }

  @override
  String get hiloStepFinishing => 'Næsten færdig: manchetten tømmes…';

  @override
  String get bluetoothDevicesTitle => 'Bluetooth-enheder';

  @override
  String get bpCuffLegend => 'Manchetmåling';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger',
      one: '$count måling',
    );
    return 'Manchet $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'På enheden';

  @override
  String get briefingSourceRules => 'Fjelias regler';

  @override
  String get sleepStagesNotMeasured =>
      'Denne enhed registrerer, hvornår du sover, ikke dine søvnfaser.';

  @override
  String get hrvByDeviceTitle => 'Søvn-HRV pr. enhed';

  @override
  String get hrvByDeviceNote =>
      'Hver enhed måler HRV på sin egen måde, så hver linje sammenlignes kun med sig selv. Armbåndets værdi er estimeret ud fra pulsen ved håndleddet.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nætter',
      one: '1 nat',
    );
    return '$_temp0';
  }

  @override
  String get bpOfflineLegend => 'Offline-estimat';

  @override
  String bpOfflineAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count optagelser',
      one: '$count optagelse',
    );
    return 'Offline $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get bpHiloReferenceLegend => 'Hilo (reference)';

  @override
  String bpHiloReferenceAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger',
      one: '$count måling',
    );
    return 'Hilo $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get recCameraSpeed => 'Fart fra iPhone-kameraet';

  @override
  String get recCameraSpeedHelp =>
      'Eksperimentelt: telefonen på konsollen, kameraet mod båndet. Tryk for at vælge, hvor der måles.';

  @override
  String get recCameraMeasuring => 'Kameraet måler';

  @override
  String get recCameraFinding => 'Kamera: leder efter båndet';

  @override
  String get recCameraLost => 'Kamera: båndet er ikke i billedet';

  @override
  String get offlineBpCalibrationTitle => 'Offline-kalibrering';

  @override
  String get offlineBpCalibrate => 'Kalibrér';

  @override
  String get offlineBpCheckPushTitle => 'Blodtrykskontrol';

  @override
  String get offlineBpCheckPushBody =>
      'Mål én gang med manchet og pod for at kontrollere offline-kalibreringen.';

  @override
  String get offlineBpCalibratePushTitle => 'Offline-kalibrering udløbet';

  @override
  String get offlineBpCalibratePushBody =>
      'Tre målinger med manchet og pod, eller en 24-timers måling, kalibrerer igen.';

  @override
  String get bpNotWornLegend => 'Ikke båret';

  @override
  String get bpNoPulseLegend => 'Båret, ingen puls aflæst';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % lavere om natten';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'Sidste gang ($date): $result';
  }

  @override
  String get strengthRestOverTitle => 'Pausen er slut';

  @override
  String strengthRestOverBody(String next) {
    return 'Næste: $next';
  }

  @override
  String get strengthRestNotify => 'Giv besked, når pausen er slut';

  @override
  String strengthRestTarget(String time) {
    return 'Mål $time';
  }

  @override
  String get strengthRestLess => '15 s mindre';

  @override
  String get strengthRestMore => '15 s mere';

  @override
  String strengthRecordNew(String records) {
    return 'Ny personlig rekord: $records';
  }

  @override
  String get strengthRecordHeaviest => 'tungeste vægt';

  @override
  String get strengthRecordOneRm => 'bedste estimerede 1RM';

  @override
  String get strengthRecordVolume => 'bedste sætvolumen';

  @override
  String strengthRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personlige rekorder',
      one: '1 personlig rekord',
    );
    return '$_temp0';
  }

  @override
  String get zwiftExport => 'Eksportér til Zwift, Incyclist, MyWhoosh (.zwo)';

  @override
  String get zwiftExportNote =>
      'En fil til trainer-appen; watt som andel af din FTP.';

  @override
  String get ecgZoomIn => 'Zoom ind';

  @override
  String get ecgZoomOut => 'Zoom ud';

  @override
  String get courseWeatherTitle => 'Vejret langs ruten';

  @override
  String get courseWeatherNone =>
      'Endnu ingen prognose for løbsdagen: den kommer cirka to uger før.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'modvind $kmh km/h';
  }

  @override
  String courseWeatherTailwind(int kmh) {
    return 'medvind $kmh km/h';
  }

  @override
  String courseWeatherCrosswind(int kmh) {
    return 'sidevind $kmh km/h';
  }

  @override
  String get courseWeatherDark => 'mørkt';

  @override
  String get bpNow => 'nu';

  @override
  String get bpTileRange => 'Interval';

  @override
  String get bpTileNight => 'Nat';

  @override
  String get bpSourceOffline => 'offline';

  @override
  String bpPulse(int bpm) {
    return 'puls $bpm';
  }

  @override
  String get garminPushActive => 'Aktivitetsnotifikationer aktive';

  @override
  String garminPushLastActivity(String when) {
    return 'seneste aktivitet modtaget $when';
  }

  @override
  String get garminPushSettingUp => 'Aktivitetsnotifikationer: sættes op …';

  @override
  String get garminPushWaiting =>
      'Aktivitetsnotifikationer: venter på næste Garmin-synkronisering';

  @override
  String get garminPushNeedsPro => 'Aktivitetsnotifikationer kræver FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Aktivitetsnotifikationer: afvist af serveren ($code), prøver igen';
  }

  @override
  String get garminPushNoLogin =>
      'Aktivitetsnotifikationer: Garmin-login mangler, log ind på Garmin igen';

  @override
  String get garminPushOtherAccount =>
      'Aktivitetsnotifikationer: en anden Garmin-konto, sættes op igen';

  @override
  String get garminPushUnsupported =>
      'Aktivitetsnotifikationer: ikke tilgængelige i denne version';

  @override
  String get livePublish => 'Udgiv live-aktivitet';

  @override
  String get livePublishHelp =>
      'Fra: intet sendes. Til: andre følger dig på et kort på races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Din position og rute sendes for hver 300 m, mindst hvert 5. minut, og straks ved start, pause og mål. Uden forbindelse venter de på telefonen. Puls og andre helbredsdata sendes aldrig.';

  @override
  String get liveTitle => 'Live-aktivitet';

  @override
  String get liveRaceToday => 'Løb i dag';

  @override
  String get liveWithRoute => 'med rute';

  @override
  String get liveOwnActivity => 'Egen aktivitet';

  @override
  String get liveName => 'Aktivitetens navn';

  @override
  String get liveDescription => 'Beskrivelse (valgfri)';

  @override
  String get livePlannedKm => 'Planlagt distance i km (valgfri)';

  @override
  String get liveExpectedFinish => 'Forventet målgang (valgfri)';

  @override
  String get liveAddGpx => 'Tilføj en GPX-rute (valgfri)';

  @override
  String liveGpxAdded(String km) {
    return 'Rute: $km km';
  }

  @override
  String get liveGpxUnreadable => 'Denne fil indeholder ingen rute.';

  @override
  String get liveVisibility => 'Hvem kan se den';

  @override
  String get liveVisibilityPublic => 'Offentlig';

  @override
  String get liveVisibilityUnlisted => 'Kun med link';

  @override
  String get liveVisibilityPrivate => 'Privat';

  @override
  String get liveVisibilityPublicHelp =>
      'Via linket, på løbssider og i listen over live-løb';

  @override
  String get liveVisibilityUnlistedHelp => 'Kun dem, der har linket';

  @override
  String get liveVisibilityPrivateHelp => 'Kun dig; linket viser intet';

  @override
  String get liveStart => 'Udgiv';

  @override
  String get liveConsentTitle => 'Udgive din position?';

  @override
  String get liveConsentBody =>
      'Mens du optager, sender Fjelia din position og rute til races.fjelia.com med dit visningsnavn og billede. Puls og andre helbredsdata sendes aldrig. Du bestemmer, hvem der ser den, og du kan stoppe, skjule eller slette den når som helst. Der kræves ingen konto.';

  @override
  String get liveConsentAgree => 'Accepter';

  @override
  String get liveDisplayName => 'Visningsnavn';

  @override
  String get liveStatusWaiting => 'Starter med optagelsen';

  @override
  String get liveStatusSending => 'Sender…';

  @override
  String liveStatusSynced(String time) {
    return 'Sendt $time';
  }

  @override
  String liveNextSync(String time) {
    return 'næste omkring $time';
  }

  @override
  String get liveStatusOffline =>
      'Ingen forbindelse. Gemt på telefonen og sendt senere.';

  @override
  String liveStatusFailed(String error) {
    return 'Ikke sendt: $error';
  }

  @override
  String get liveShare => 'Del link';

  @override
  String get liveStop => 'Stop udgivelse';

  @override
  String get liveStopConfirm =>
      'Siden forsvinder straks for alle. Din optagelse fortsætter.';

  @override
  String get liveProfileTitle => 'Live-tracking-profil';

  @override
  String get liveAvatarChoose => 'Vælg billede';

  @override
  String get liveAvatarRemove => 'Fjern billede';

  @override
  String get liveAvatarHelp =>
      'Uden billede vises dine initialer. Billeder gøres små og mister deres placerings- og kameradata.';

  @override
  String get liveTrackColor => 'Rutefarve';

  @override
  String get liveColorAuto => 'Automatisk';

  @override
  String get liveDefaults => 'Standard';

  @override
  String get liveDefaultOn => 'Udgiv som standard';

  @override
  String get liveDefaultOnHelp =>
      'Kontakten er slået til, når du starter en udendørs optagelse.';

  @override
  String get liveDefaultVisibility => 'Synlighed';

  @override
  String get livePrivacy => 'Privatliv';

  @override
  String get liveHideEnds => 'Skjul start og mål';

  @override
  String get liveHideEndsOff => 'Vises';

  @override
  String liveMetres(int m) {
    return '$m m';
  }

  @override
  String get liveRetention => 'Behold aktiviteter';

  @override
  String liveRetainDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dage',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Indtil jeg sletter dem';

  @override
  String get liveZones => 'Privatlivszoner';

  @override
  String get liveZonesHelp => 'Intet inden for en zone sendes nogensinde.';

  @override
  String get liveZoneAddHere => 'Tilføj en zone omkring min position';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m omkring $place';
  }

  @override
  String get liveNoLocation => 'Din position er ikke tilgængelig.';

  @override
  String get liveOpenList => 'Åbn live-løb';

  @override
  String get liveDeleteAll => 'Slet alle live-data';

  @override
  String get liveDeleteAllConfirm =>
      'Slet din live-profil, dit billede og alle udgivne aktiviteter og ruter fra races.fjelia.com?';

  @override
  String get liveDeleted => 'Slettet';

  @override
  String get liveProfileNote =>
      'Der kræves ingen Fjelia-konto. Profilen på races.fjelia.com oprettes ved din første udgivelse; kun denne telefon kan ændre eller slette den.';

  @override
  String get proBenefitLive => 'Live-tracking: andre følger dit løb på et kort';

  @override
  String get liveProTeaser =>
      'Med FjeliaPro følger andre dit løb eller din tur live på et kort på races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Ryd historikken på båndet';

  @override
  String get btwopClearStrapHint =>
      'Til et brugt bånd: Fjelia læser den gemte historik én gang og bekræfter den uden at gemme noget, så båndet sletter den. Hold båndet tæt på, til det er færdigt.';

  @override
  String get btwopClearStrapConfirm =>
      'Ryd historikken på båndet? Den kan ikke gendannes.';

  @override
  String get btwopClearOnPair =>
      'Kassér båndets tidligere historik ved parring';

  @override
  String btwopClearComplete(int frames) {
    return 'Historikken på båndet er ryddet; $frames datapakker kasseret.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'Historikken på båndet ryddes; intet gemmes. Kasserede datapakker: $frames.';
  }

  @override
  String get btwopDeleteOlder => 'Slet tidligere bånddata på denne telefon…';

  @override
  String get btwopDeleteOlderHint =>
      'Til data, som et brugt bånd havde med: fjerner dets puls fra før dette tidspunkt fra dine grafer og dets rå historik på denne telefon. Data fra andre enheder bliver.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return 'Slet båndets data fra før $time?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Slettet: $count pulsværdier.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (forskning)';

  @override
  String get bpBtwopUncheckedShow => 'Vis ukontrolleret estimat';

  @override
  String get bpBtwopUncheckedNote =>
      'Kun forskning: gemmes ikke, ikke i oversigt eller status, sendes ikke til Mac.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (ukontrolleret)';

  @override
  String get rhrByDeviceTitle => 'Hvilepuls under søvn pr. enhed';

  @override
  String get rhrByDeviceNote =>
      'Hver enhed måler hvilepuls på sin egen måde, så hver linje sammenlignes kun med sig selv.';

  @override
  String get noRhrReadingsInThis => 'Ingen hvilepuls i denne periode';

  @override
  String get btwopWhoopWarnTitle =>
      'WHOOP-brugere: tilslut ikke WHOOP-appen igen';

  @override
  String get btwopWhoopWarnBody =>
      'Hvis du bruger OpenStrap eller en anden open source-app, eller måske skifter til en senere, så tilslut ikke dit bånd til den officielle WHOOP-app igen. Den kan installere firmwareopdateringer automatisk. Afinstallér eller deaktivér WHOOP-appen, så den ikke opdaterer dit bånd.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Rapporter om WHOOP 5.0 / MG-firmware 50.43.1.0 og 50.43.2.0 beskriver blokeret dataadgang. Bluetooth kan stadig forbinde. OpenStrap kan ikke udstede det WHOOP-signerede medlemskabstoken, der låser berørte bånd op. Der arbejdes på en løsning, men der er ingen endnu.';

  @override
  String get otherCuffMeasureNow => 'Mål nu med din manchet';

  @override
  String get otherCuffEnter => 'Indtast manchettens værdi';

  @override
  String get otherCuffSave => 'Gem værdi';

  @override
  String get otherCuffOptical => 'Optiske data (bruger batteri)';

  @override
  String get bpMeasureCuff => 'Manchet';

  @override
  String get bpMeasureCuffHilo => 'Hilo-manchet';

  @override
  String get bpMeasureCuffOther => 'Anden (indtast værdi)';

  @override
  String get bpMeasureAlong => 'Måler med';

  @override
  String get bpMeasureCuffNone => 'Ingen';

  @override
  String bpMeasureWith(String device) {
    return 'Mål nu med $device';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Hent værdien fra $device';
  }

  @override
  String get bpMeasureFetchNone =>
      'Ingen ny værdi på apparatet endnu. Mål, og prøv igen.';

  @override
  String get bpBtwopTitle => 'WHOOP-kalibrering';

  @override
  String get bpBtwopWaiting => 'Venter på båndets data …';

  @override
  String get bpBtwopDone =>
      'Kalibreret og kontrolleret: båndets blodtryk vises.';

  @override
  String get bpBtwopFlat =>
      'Kalibreret, men estimatet varierer endnu ikke. Målinger på andre dage hjælper.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger mere med manchet og bånd, hver på sin egen dag',
      one: '1 måling mere med manchet og bånd, på en dag uden måling endnu',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Hilo-par: $have af $need. De kommer af sig selv, når poden og båndet måler samtidig.';
  }

  @override
  String get bpBtwop247 => 'WHOOP døgnet rundt';

  @override
  String get bpBtwop247Hint =>
      'Hver 30. min om dagen, hver 60. min om natten, 2 min ad gangen; en parret Hilo-pod måler med.';

  @override
  String bpBtwop247Next(String time) {
    return 'Til: næste vindue kl. $time';
  }

  @override
  String get bpBtwopPreparing => 'Båndets optiske data slås til …';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'I gennemsnit $estimate mmHg ved siden af i $count kontroller; manchettens gennemsnit alene: $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Kontrolleret, men endnu ikke tættere på manchetten end dens gennemsnit alene, så den vises ikke. Flere målinger hjælper.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get hrPickerNoSignal => 'Ingen puls';

  @override
  String get hrPickerEcgNote => 'EKG kræver H10: en anden enhed slår EKG fra.';

  @override
  String get backupMediaTitle => 'Medtag fotos og videoer?';

  @override
  String backupMediaMessage(String size) {
    return 'Dine fotos og videoer fylder $size. Uden dem er backuppen meget mindre. Gendannet på denne telefon bevares de; på en ny telefon mangler de.';
  }

  @override
  String get backupWithMedia => 'Med fotos og videoer';

  @override
  String get backupWithoutMedia => 'Uden fotos og videoer';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years år yngre end din alder';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years år over din alder';
  }

  @override
  String get bioAgeSameAsAge => 'Som din alder';

  @override
  String bioAgeRange(String low, String high) {
    return 'Spænd $low–$high år';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change år på 4 uger';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Fitnessalder ud fra VO₂max: $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return '$years år yngre';
  }

  @override
  String bioAgeOlderShort(String years) {
    return '$years år ældre';
  }

  @override
  String get calendarAge => 'Kalenderalder';

  @override
  String get ageYearsUnit => 'år';

  @override
  String proposalMoveLine(String title, String day) {
    return '$title → $day';
  }

  @override
  String proposalSwapInLine(String title) {
    return 'I dag i stedet: $title';
  }

  @override
  String get revisionMoved => 'Flyttet';

  @override
  String get bpCuffShort => 'Manchet';

  @override
  String loadWeekN(String week) {
    return 'Uge $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Uge $week, dag $day af 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where: ingen aktivitet registreret endnu.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where: $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount indtil nu';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where: $amount, omtrent som de samme dage sidste uge.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where: $amount, omtrent som ugen før.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent mere end de samme dage sidste uge.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent mere end ugen før.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent mindre end de samme dage sidste uge.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent mindre end ugen før.';
  }

  @override
  String get loadPoints => 'pt.';

  @override
  String loadRemainingToMax(String amount) {
    return '$amount tilbage til det anbefalede maksimum';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount over det anbefalede maksimum';
  }

  @override
  String get loadLimitLegend => '10 %-grænse';

  @override
  String get loadThisWeekSoFar => 'denne uge (indtil nu)';

  @override
  String get loadSelectedWeek => 'valgt uge';

  @override
  String get loadSoFarParen => '(indtil nu)';

  @override
  String get a11yRising => 'stigende';

  @override
  String get a11yFalling => 'faldende';

  @override
  String get a11ySteady => 'stabil';

  @override
  String get a11yOpenDetails => 'Åbner detaljer';

  @override
  String get briefingLocal => 'Lokal';

  @override
  String get briefingLocalHint =>
      'På denne enhed: intet forlader telefonen, ingen tokens.';

  @override
  String get briefingCloud => 'Sky';

  @override
  String get briefingCloudHint =>
      'Fjelia AI skriver den (Pro-modellen med FjeliaPro). Parathed, plan og sundhedsoversigt sendes dertil; svarer den ikke, skriver enheden.';

  @override
  String get workoutsToWatch => 'Træninger til uret';

  @override
  String get workoutAutoSend => 'Send planen automatisk';

  @override
  String workoutAutoSendHint(String names) {
    return 'Nye og synkroniserede pas går selv til $names. Fra: du sender en træning, når du vil; en, der allerede er på uret, opdateres stadig ved ændringer.';
  }

  @override
  String get workoutSendWeek => 'Send de næste 7 dage nu';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count træninger sendt',
      one: '1 træning sendt',
      zero: 'Intet nyt at sende',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'Hudtemperatur, hvilepuls og vejrtrækningsfrekvens er steget sammen.';

  @override
  String get blOne => 'En værdi ligger uden for dit normale område.';

  @override
  String get blOneClearly =>
      'En værdi ligger tydeligt uden for dit normale område.';

  @override
  String get blTwo => 'To værdier ligger uden for dit normale område.';

  @override
  String get blTwoClearly =>
      'To værdier ligger tydeligt uden for dit normale område.';

  @override
  String get blCombination => 'To værdier afviger let på samme tid.';

  @override
  String get blTrend =>
      'En værdi har i en uge bevæget sig væk fra dit normale område.';

  @override
  String get blTrendTwo =>
      'To værdier har i en uge bevæget sig væk fra dit normale område.';

  @override
  String get blMissed => 'Dagens planlagte træning blev ikke til noget.';

  @override
  String get blHarder => 'I dag var tydeligt hårdere end planlagt.';

  @override
  String blMarkerRange(
    String marker,
    String value,
    String unit,
    String low,
    String high,
  ) {
    return '$marker $value $unit (normalt $low–$high)';
  }

  @override
  String blMarkerUsual(String marker, String value, String unit, String usual) {
    return '$marker $value $unit (normalt $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker 7-dages gennemsnit $value $unit (normalt $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Planlagt: $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Gennemført: $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'I dag: $sessions';
  }

  @override
  String get blTodayRest => 'I dag: hviledag i planen';

  @override
  String get blTodayNothing => 'I dag: intet mere planlagt';

  @override
  String blTodayAway(String kind) {
    return 'I dag: $kind, ingen træning';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'I dag: $done i stedet for $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'I dag: $sessions gennemført';
  }

  @override
  String blTomorrow(String sessions) {
    return 'I morgen: $sessions';
  }

  @override
  String get blTomorrowRest => 'I morgen: hviledag';

  @override
  String get blTomorrowNothing => 'I morgen: intet planlagt';

  @override
  String blTomorrowAway(String kind) {
    return 'I morgen: $kind, ingen træning';
  }

  @override
  String get blHrv => 'HRV';

  @override
  String get blRhr => 'Hvilepuls';

  @override
  String get blSleep => 'Søvn';

  @override
  String get blResp => 'Vejrtrækningsfrekvens';

  @override
  String get blSkinTemp => 'Hudtemperatur';

  @override
  String get blSpo2 => 'Blodets iltmætning';

  @override
  String get blStress => 'Gårsdagens stress';

  @override
  String get blSystolic => 'Blodtryk';

  @override
  String get blTipIllness =>
      'Hvil godt, drik nok og hold øje med ondt i halsen eller feber.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Gå i seng ca. $minutes min tidligere i aften.';
  }

  @override
  String get blTipRefuel => 'Spis kulhydrater og protein i de næste timer.';

  @override
  String get blTipNoCatchUp => 'Det er ikke nødvendigt at indhente træningen.';

  @override
  String get blTipSleepRoutine => 'Gå i seng på dit sædvanlige tidspunkt.';

  @override
  String get blTipListenToBody => 'Læg mærke til, hvordan du har det i dag.';

  @override
  String get blTipCalmDay => 'Planlæg pauser i dag, og spis og drik nok.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/t i snit';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace i snit';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace i snit, $flat på flad vej';
  }

  @override
  String txExample(String value) {
    return 'f.eks. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'f.eks. $value (valgfrit)';
  }

  @override
  String get txGoalATime => 'En tid';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return '$activities aktiviteter · $sessions planlagte pas · $workouts skemalagte træninger';
  }

  @override
  String get txSingleSession => '1 — Ét pas';

  @override
  String get txDoubleDay => '2 — Dobbeltdag mulig';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Dine seneste 12 uger: $average t i snit, travleste uge $peak t.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours t er langt over det; planen bygger på det, du gør, og holder sig under.';
  }

  @override
  String get txGenerating => 'Opretter træninger …';

  @override
  String get txRebuildSchedule =>
      'Erstat kommende træninger og byg dem op igen med din nuværende ugeplan?';

  @override
  String txRebuildGoal(String goal) {
    return 'Erstat kommende træninger og byg dem op mod $goal med din nuværende ugeplan?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return 'Erstat kommende træninger og byg dem op mod $goal og dine andre mål ($count) med din nuværende ugeplan?';
  }

  @override
  String get txRecoveryEasy => 'Restitution / Let';

  @override
  String get txDeleteChatQ => 'Slet chatten?';

  @override
  String get txDeleteChatBody =>
      'Denne chat og dens beskeder slettes kun på denne enhed.';

  @override
  String get txDeleteChat => 'Slet chat';

  @override
  String get txArchiveChat => 'Arkivér chat';

  @override
  String get txRestoreChat => 'Gendan chat';

  @override
  String get txArchive => 'Arkiv';

  @override
  String txGoalFaster(String percent) {
    return 'mål $percent % hurtigere';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day er reserveret til $event. Vælg en anden dag.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day er en hviledag i din plan.';
  }

  @override
  String txDayHas(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pas',
      one: '1 pas',
    );
    return '$day har allerede $_temp0.';
  }

  @override
  String get txStepOnScale =>
      'Stil dig på din RENPHO-vægt, og bliv stående, til målingen vises.';

  @override
  String get txBpRange => 'Blodtryk: minimum, maksimum og gennemsnit';

  @override
  String get txDailyLoad => 'Dagsbelastning';

  @override
  String get txWeekHours => 'Timer denne uge';

  @override
  String get txPrevWeekHours => 'Timer sidste uge';

  @override
  String get txWeekKm => 'Distance denne uge (km)';

  @override
  String get txPrevWeekKm => 'Distance sidste uge (km)';

  @override
  String get txActiveRecovery => 'Aktiv restitution';

  @override
  String txHistorySince(String date) {
    return 'Historik siden $date';
  }

  @override
  String get txBuildingBaseline => 'grundlag opbygges';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'Min træningsbelastning er denne uge $current point$change, sidste uge var den $previous. $question, og hvilke pas førte til det?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent % mod samme tidspunkt sidste uge';
  }

  @override
  String get tx5MinMax => '5 minutter maks';

  @override
  String get tx5MinTitle => '5-MIN MAKSTEST — VO2MAX-TEMPO';

  @override
  String get txLowDrift =>
      'Lav drift tyder på, at denne jævne indsats ligger på eller under din aerobe tærskel.';

  @override
  String get txLt2Pace => 'LT2-tempo';

  @override
  String txDaysAvg(String days) {
    return '$days-dages snit';
  }

  @override
  String txWholeNumber(String what) {
    return '$what skal være et helt tal.';
  }

  @override
  String get txRecent => 'Nylig';

  @override
  String get txTrendAfterTwo =>
      'En tendens vises efter to registrerede pas med denne øvelse, dette udstyr og denne belastningstype.';

  @override
  String txSetsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gennemførte sæt',
      one: '1 gennemført sæt',
    );
    return '$_temp0';
  }

  @override
  String txTopLoad(String load) {
    return 'top $load';
  }

  @override
  String txWarmups(String count) {
    return '$count til opvarmning';
  }

  @override
  String get txDetailsUnaffected =>
      'Træningsdetaljerne ovenfor er ikke berørt.';

  @override
  String get txActivityUnaffected => 'Selve aktiviteten er ikke berørt.';

  @override
  String txReps(String reps) {
    return '$reps gent.';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps gent. kendt ($count sæt ukendt)';
  }

  @override
  String txTimedWork(String time) {
    return '$time arbejde på tid';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Gennemsnitlig hvil $time ($count registreret)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Sammenlignet med “$plan”, valgt efter træningen.';
  }

  @override
  String get txASavedWorkout => 'en gemt træning';

  @override
  String get txAdded => 'Tilføjet';

  @override
  String txPlanSummary(String exercises, String sets) {
    return '$exercises øvelser · $sets arbejdssæt';
  }

  @override
  String txSetsOpen(int count) {
    return '$count sæt er ikke registreret. Det forbliver sådan; at afslutte markerer dem ikke som udført.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return '$done af $total sæt registreret';
  }

  @override
  String txTarget(String value) {
    return 'mål $value';
  }

  @override
  String txPerSide(String reps) {
    return '$reps/side';
  }

  @override
  String txEach(String load) {
    return '$load hver';
  }

  @override
  String txBetweenExercises(String time) {
    return '$time mellem øvelser';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time mellem runder';
  }

  @override
  String txRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runder',
      one: '1 runde',
    );
    return '$_temp0';
  }

  @override
  String txLastTime(String result) {
    return 'Sidste gang: $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'ældre end $weeks uger';
  }

  @override
  String get txSignInCoros =>
      'Log ind med din Coros-konto for at synkronisere natlig HRV, hvilepuls, VO₂max og søvnfaser.';

  @override
  String get txPairHiloIntro =>
      'Forbind dit Hilo / Aktiia-armbånd via Bluetooth for at hente rå blodtryksdata direkte fra podden.';

  @override
  String get txPairH10Intro =>
      'Brug dit Polar H10-brystbælte til at måle HRV før og efter træning, ud over natlig HRV.';

  @override
  String get txPairRenphoIntro =>
      'Forbind din RENPHO-vægt via Bluetooth for at hente vægt og kropssammensætning direkte fra vægten.';

  @override
  String get txSignInGarmin =>
      'Log ind med din Garmin Connect-konto for at importere HRV, søvn og aktiviteter.';

  @override
  String get txGarminMfa =>
      'Garmin kræver tofaktorgodkendelse. Du finder koden i Garmin Connect-appen eller i din e-mail.';

  @override
  String get txSignInSuunto =>
      'Log ind med din Suunto-konto for at synkronisere søvn, restitution, HRV og aktiviteter.';

  @override
  String get txSignInHealth =>
      'Forbind Apple Sundhed for automatisk at synkronisere søvn, puls, HRV, skridt og SpO₂.';

  @override
  String get txSignInPolar =>
      'Log ind med din Polar Flow-konto for at synkronisere søvnfaser, natlig HRV, hvilepuls og træninger.';

  @override
  String get txSignInRenpho =>
      'Log ind med din Renpho-konto for at importere vægt og kropssammensætning.';

  @override
  String get txSignInHilo =>
      'Log ind med din Hilo-konto for at importere løbende blodtryksdata.';

  @override
  String get txSleepStages => 'Søvnfaser';

  @override
  String get txSleepStagesList => 'Dyb, REM, let, vågen';

  @override
  String get txDailySteps => 'Skridt pr. dag';

  @override
  String get txSpo2Breathing => 'SpO₂ og vejrtrækning';

  @override
  String get txSpo2BreathingSub => 'Blodets iltmætning og åndedrætsfrekvens';

  @override
  String get txBodyTemp => 'Kropstemperatur';

  @override
  String get txSkinTempDelta => 'Afvigelse i hudtemperatur om natten';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · $humidity % luftfugtighed · vind $wind km/t. $surface · stigning $ascent m · højde $altitude m.';
  }

  @override
  String get txGCarbs => 'g kulhydrater';

  @override
  String get txMgSodium => 'mg natrium';

  @override
  String get txMgCaffeine => 'mg koffein';

  @override
  String get txGProtein => 'g protein';

  @override
  String get txAllPhases => 'Alle faser';

  @override
  String txSavedPlan(String rate) {
    return 'gemt plan $rate g/t';
  }

  @override
  String get txEditLabelValues => 'indtast værdier fra etiketten';

  @override
  String get txGelCarbs => 'Kulhydrater i din gel, g / portion';

  @override
  String get txBottleSize => 'Flaskestørrelse, ml';

  @override
  String get txDrinkCarbs =>
      'Kulhydrater i drikken, g / fuld flaske (0 for vand)';

  @override
  String get txSweatRate => 'Målt sved, ml/t under lignende forhold';

  @override
  String get txSweatSodium => 'Målt natrium i sveden, mg/l';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes minutter efter træningens afslutning';
  }

  @override
  String get txHideDetails => 'Skjul detaljer';

  @override
  String get txDetails => 'Detaljer';

  @override
  String txAssociation(String how) {
    return 'Tilknytning: $how';
  }

  @override
  String get txAssocAuto => 'fundet automatisk';

  @override
  String get txAssocByYou => 'valgt af dig';

  @override
  String get txAssocOneSide => 'kun én måling';

  @override
  String get txAssocUnclear => 'uklar (overlappende træninger)';

  @override
  String get txAssocNone => 'ingen';

  @override
  String get txNotAssigned => 'ikke tilknyttet';

  @override
  String txTimeAfter(String time) {
    return '+$time efter';
  }

  @override
  String get txFromPlanSession => 'fra dit planlagte pas';

  @override
  String get tx14Days => '14 DAGE';

  @override
  String txReadingsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger tilføjet',
      one: '1 måling tilføjet',
    );
    return '$_temp0';
  }

  @override
  String txWrittenToHealth(String count) {
    return '$count skrevet til Apple Sundhed';
  }

  @override
  String txReadingsRange(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger',
      one: '1 måling',
    );
    return '$_temp0, $from til $to';
  }

  @override
  String txNewStored(String added, String stored) {
    return '$added nye, $stored allerede gemt';
  }

  @override
  String txSkippedImplausible(String count) {
    return '$count sprunget over (usandsynlige)';
  }

  @override
  String get txWeekView => 'Ugevisning';

  @override
  String get txListView => 'Listevisning';

  @override
  String txSamples(String count) {
    return '$count målepunkter';
  }

  @override
  String get recAutoLap => 'Automatiske omgange';

  @override
  String recAutoLapHelp(String km) {
    return 'En ny omgang for hver $km km. Tryk for at ændre.';
  }

  @override
  String get recAutoLapOff => 'En ny omgang efter en fast distance.';

  @override
  String get recSpoken => 'Oplæsning af tider';

  @override
  String get recSpokenRun =>
      'Tid, tempo og puls efter hver kilometer, også med låst telefon.';

  @override
  String get recSpokenRide =>
      'Tid, hastighed og puls for hver 5 km, også med låst telefon.';

  @override
  String sayKilometres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kilometer',
      one: '1 kilometer',
    );
    return '$_temp0';
  }

  @override
  String sayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String sayMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String saySeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekunder',
      one: '1 sekund',
    );
    return '$_temp0';
  }

  @override
  String sayTime(String time) {
    return 'Tid: $time';
  }

  @override
  String sayLastKilometre(String time) {
    return 'Seneste kilometer: $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return 'Seneste $km kilometer: $speed kilometer i timen';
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
      other: '$count meter',
      one: '1 meter',
    );
    return '$_temp0';
  }

  @override
  String sayHeartRateRange(String low, String high) {
    return 'Puls $low til $high';
  }

  @override
  String sayWattRange(String low, String high) {
    return '$low til $high watt';
  }

  @override
  String sayPaceRange(String low, String high) {
    return 'Tempo fra $low til $high';
  }

  @override
  String sayZone(String zone) {
    return 'Zone $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'Om $seconds sekunder: $step';
  }

  @override
  String get recSpokenPlan => 'Hvert trin med sit mål og hver kilometer.';

  @override
  String get recPlanWithout => 'Optag uden planen';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Øvelse $exercise af $total';
  }

  @override
  String gymGoal(String target) {
    return 'Mål: $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Start sæt $set';
  }

  @override
  String gymSetDone(String set) {
    return 'Sæt $set færdigt';
  }

  @override
  String gymWhatDone(String set) {
    return 'Sæt $set: Hvad klarede du?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Spring sæt $set over';
  }

  @override
  String get gymClockWaits => 'Tiden starter med dit første sæt';

  @override
  String get gymCorrectDuration => 'Ret varighed';

  @override
  String gymCorrectDurationHint(String time) {
    return 'Træningen sluttede kl. $time. Det står fast; starten flyttes.';
  }

  @override
  String get gymMinutes => 'Minutter';

  @override
  String get gymMinutesRange => 'Indtast 1 til 600 minutter.';

  @override
  String vo2maxWatch(String value) {
    return 'Ur $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia beregner selv værdien ud fra puls og fart på $count jævne løbeture i de seneste fire måneder. Sandsynligt område: $low–$high. Anvendt makspuls: $hr bpm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia beregner selv værdien ud fra puls og målt effekt på $count jævne cykelture i de seneste fire måneder. Sandsynligt område: $low–$high. Anvendt makspuls: $hr bpm.';
  }

  @override
  String get vo2maxFromWatch =>
      'Denne værdi kommer fra dit ur. Fjelia beregner sin egen, når den har fem jævne træninger med puls, for cykling også med wattmåler.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fra din træning, $count pas',
      one: 'Fra din træning, $count pas',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Sandsynligvis $low–$high bpm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'Pulsen drev $drift % på denne løbetur: den lå over LT1. Testen kræver en tur med under 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'Denne løbetur var for rolig til at vise LT1. Efter din træning ligger den på $low–$high bpm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'Først $devices i ro, så manchetten: Den klemmer armen og ville forstyrre signalet.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP optager din puls: $seconds s tilbage. Hold dig i ro.';
  }

  @override
  String get bpMeasureCuffAfter =>
      'Manchetten kommer bagefter, start den ikke endnu.';

  @override
  String get bpMeasureCuffRunning =>
      'Manchetten måler. Bevæg dig ikke, og tal ikke.';

  @override
  String get bpMeasureCuffFailed =>
      'Manchetten gav ingen værdi. Tænd den, hold den tæt på, og prøv igen.';

  @override
  String get bpMeasurePodConnecting => 'Forbinder podden…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms: intet svar i tide, forbindelsen var for svag. Fjelia prøver igen ved næste synkronisering.';
  }
}
