// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'For at Free AI skal fortsette å fungere pålitelig for alle, sender vi en tilfeldig installasjons-ID. Den hjelper oss med å oppdage uvanlig bruk og blokkere forespørsler som misbruker tjenesten. ID-en inneholder verken navnet ditt eller kontoopplysninger.';

  @override
  String freeAiDescription(String host) {
    return 'Gratis KI-chat og oppsummeringer via $host. Ingen egen konto eller API-nøkkel er nødvendig. Etter din bekreftelse sendes meldinger og en oppsummering av helse og trening til tjenesten.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI er ikke tilgjengelig i denne versjonen. Velg en annen leverandør.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'En oppsummering av helse- og treningsdataene dine sendes til $name. Dette engangssamtykket gjelder også fremtidige skybaserte KI-tjenester du velger for briefinger.';
  }

  @override
  String get language => 'Språk';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get settings => 'Innstillinger';

  @override
  String get profile => 'Profil';

  @override
  String get training => 'Trening';

  @override
  String get weatherLocation => 'Vær og posisjon';

  @override
  String get display => 'Visning';

  @override
  String get connections => 'Tilkoblinger';

  @override
  String get aiAndMore => 'KI og mer';

  @override
  String get system => 'System';

  @override
  String get runSetupAgain => 'Kjør oppsettet på nytt';

  @override
  String get runSetupAgainSubtitle => 'Kontoer, løpsmål og treningsplan';

  @override
  String get back => 'Tilbake';

  @override
  String get close => 'Lukk';

  @override
  String get dataExport => 'Dataeksport';

  @override
  String get dataExportSubtitle =>
      'CSV-eksport, sikkerhetskopi og gjenoppretting';

  @override
  String get developer => 'Utvikler';

  @override
  String get developerSubtitle => 'Feilsøkingsmodus, diagnostikk';

  @override
  String get debug => 'Feilsøking';

  @override
  String get debugMode => 'Feilsøkingsmodus';

  @override
  String get debugModeSubtitle => 'Viser DEBUG-fanen';

  @override
  String get support => 'Støtte';

  @override
  String get reportBug => 'Rapporter en feil';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'Aktiver FjeliaAI';

  @override
  String get onDeviceAiOrCloud => 'KI på enheten eller skyleverandør';

  @override
  String get provider => 'Leverandør';

  @override
  String get model => 'Modell';

  @override
  String get chatAndAiBriefingsUse =>
      'Chat og KI-oppsummeringer bruker Apple Intelligence på denne enheten. Ingen API-nøkkel kreves. Hvis modellen ikke er tilgjengelig, viser oppsummeringene en sammenfatning uten KI.';

  @override
  String get briefing => 'Oppsummering';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Bruk Apple Intelligence til oppsummeringer';

  @override
  String get useOnDeviceAiFor =>
      'Bruk KI på enheten til oppsummeringer, og behold den valgte leverandøren for chat.';

  @override
  String get healthDataSharing => 'Deling av helsedata';

  @override
  String get askOncePerChatSession => 'Spør én gang per chatøkt';

  @override
  String get otherwiseAskBeforeEveryCloud => 'Ellers spør før hver skymelding';

  @override
  String get reportABug => 'Rapporter en feil';

  @override
  String get weatherData => 'Værdata';

  @override
  String get openSourceLibraries => 'Åpen kildekode-biblioteker';

  @override
  String get license => 'Lisens';

  @override
  String get licenses => 'Lisenser';

  @override
  String get apiKey => 'API-nøkkel';

  @override
  String get saveApiKey => 'Lagre API-nøkkel';

  @override
  String get feedbackBugReport => 'Tilbakemelding og feilrapport';

  @override
  String get reportSentThankYou => 'Rapport sendt. Takk!';

  @override
  String get weReadEveryMessageIf =>
      'Vi leser alle meldinger. Hvis du la igjen e-postadressen din, kan du få svar.';

  @override
  String get done => 'Ferdig';

  @override
  String get shareAnIdeaSuggestAn =>
      'Del en idé, foreslå en forbedring, eller fortell hva som skjedde og hva du forventet.';

  @override
  String get whatHappenedAndWhatDid => 'Hva skjedde, og hva forventet du?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Ikke ta med passord, API-nøkler eller personlige helsemålinger.';

  @override
  String get includeDiagnostics => 'Ta med diagnostikk';

  @override
  String get optionalLogsMayContainAccount =>
      'Valgfritt. Logger kan inneholde konto- eller helseopplysninger. Se dem gjennom nedenfor før du sender.';

  @override
  String get diagnosticsPreview => 'FORHÅNDSVISNING AV DIAGNOSTIKK';

  @override
  String get sendingSharesYourEmailSubject =>
      'Ved sending deles e-postadressen din, emnet, meldingen og valgt diagnostikk med Fjelia-støtten på www.fjelia.com.';

  @override
  String get copyReport => 'Kopier rapport';

  @override
  String get shareReport => 'Del rapport';

  @override
  String get appleHealth => 'Apple Helse';

  @override
  String get connectedServices => 'Tilkoblede tjenester';

  @override
  String get hiloBloodPressureBle => 'Hilo blodtrykk (BLE)';

  @override
  String get writeHeartDataToApple => 'Skriv hjertedata til Apple Helse';

  @override
  String get writeWeightDataToApple => 'Skriv vektdata til Apple Helse';

  @override
  String get renphoScaleBle => 'Renpho-vekt (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (HRV-belte, BLE)';

  @override
  String get dataSourcePriority => 'Prioritet for datakilder';

  @override
  String get whenMultipleSourcesProvideThe =>
      'Når flere kilder gir samme måling, vinner den øverste kilden. Dra for å endre rekkefølge.';

  @override
  String get resetToDefault => 'Tilbakestill til standard';

  @override
  String get disconnect => 'Koble fra';

  @override
  String get healthPage => 'Helseside';

  @override
  String get loadPage => 'Belastningsside';

  @override
  String get healthMonitor => 'Helsemonitor';

  @override
  String get hrZones => 'Pulssoner';

  @override
  String get t30MinTtAvailableSync =>
      '30-min TT tilgjengelig – synkroniser pulssoner';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SYNK';

  @override
  String get autoadjust => 'AUTOJUSTER';

  @override
  String zoneI(Object i) {
    return 'Sone $i';
  }

  @override
  String get hrZones2 => 'PULSSONER';

  @override
  String ageRound(Object round) {
    return 'alder $round';
  }

  @override
  String get basics => 'Grunnleggende';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Oppdater livvidden hver måned – brukes til å anslå visceralt fett.';

  @override
  String get alcohol => 'Alkohol';

  @override
  String get t1Drink033L => '1 drink ≈ 0,33 l øl / 0,2 l vin / 4 cl sprit';

  @override
  String get clinicalLabsOptional => 'Laboratorieverdier (valgfritt)';

  @override
  String get glycemic => 'Blodsukker';

  @override
  String get optimalForLongevity48 =>
      'Optimalt for lang levetid: 4,8–5,4 % · Prediabetes: 5,7–6,4 %';

  @override
  String get lipids => 'Lipider';

  @override
  String get apobReplacesLdlWhenBoth =>
      'ApoB erstatter LDL når begge er oppgitt.';

  @override
  String get inflammationKidney => 'Betennelse og nyrer';

  @override
  String get changesAreSavedAutomatically => 'Endringer lagres automatisk';

  @override
  String get optionalTotalClimbingForThis =>
      'Valgfri total stigning for dette løpet.';

  @override
  String get moreAboutThisEvent => 'Mer om dette arrangementet';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return 'Distanse på $distanceKm km?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return 'Behold $distanceKm km';
  }

  @override
  String useLikelyKm(Object likely) {
    return 'Bruk $likely km';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'Denne sikkerhetskopien inneholder ingen kalenderaktiviteter.';

  @override
  String get activities => 'Aktiviteter';

  @override
  String get exportActivitiesCsv => 'Eksporter aktiviteter som CSV';

  @override
  String get backupRestore => 'Sikkerhetskopi og gjenoppretting';

  @override
  String get backup => 'Sikkerhetskopi';

  @override
  String get restoreFromBackup => 'Gjenopprett fra sikkerhetskopi';

  @override
  String get backupRestoredRestartTheApp =>
      'Sikkerhetskopi gjenopprettet. Start appen på nytt for å laste inn alle innstillinger.';

  @override
  String get raceGoals => 'Løpsmål';

  @override
  String get casualGoalTitle => 'Uten løp';

  @override
  String get casualGoalHint =>
      'Ingen løp planlagt? Fjelia planlegger likevel ut fra nivået ditt. Uten tidligere trening starter planen med en rolig økt på 25 minutter.';

  @override
  String get casualFun => 'Moro';

  @override
  String get casualFunHint =>
      'Rolige økter i idrettene dine, for gleden ved å bevege deg.';

  @override
  String get casualFitness => 'Form';

  @override
  String get casualFitnessHint => 'Bygg opp rolig, med én hardere økt i uken.';

  @override
  String get casualNone => 'Ingen';

  @override
  String get casualGoalAfterRace => 'Gjelder når det ikke er noe løpsmål.';

  @override
  String get yourActivities => 'Dine aktiviteter';

  @override
  String get usedByAiCoachAnd =>
      'Brukes av FjeliaAI og treningsplanen. Idretter i planen er merket med ✦.';

  @override
  String get calendarWeekStart => 'Ukestart i kalenderen';

  @override
  String get trainingSecGoals => 'Mål og idretter';

  @override
  String get trainingSecGoalsHint => 'Løpsmål og idrettene dine';

  @override
  String get trainingSecSchedule => 'Uke og tider';

  @override
  String get trainingSecScheduleHint =>
      'Ukestart, hvile- og styrkedager, treningstider, timer';

  @override
  String get trainingSecDetails => 'Styrke og ernæring';

  @override
  String get trainingSecDetailsHint => 'Vektenhet og energi';

  @override
  String get trainingSecReminders => 'Påminnelser og varme';

  @override
  String get trainingSecRemindersHint => 'Tapte økter og varmetilvenning';

  @override
  String get trainingSecPlanHint => 'Generer eller slett planlagte økter';

  @override
  String get planDefaultView => 'Standardvisning for planen';

  @override
  String get weeklySchedule => 'Ukeplan';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek treningsdager',
      one: '$trainingDaysPerWeek treningsdag',
    );
    return '$_temp0 · trykk for å bytte mellom Trening / Hvile / Styrke';
  }

  @override
  String get updatePlanToThisSchedule => 'Oppdater planen til denne ukeplanen';

  @override
  String get updateStrengthSessions => 'Oppdater styrkeøktene';

  @override
  String get sessionsPerDay => 'Økter per dag';

  @override
  String get canYouFitTwoWorkouts => 'Har du plass til to økter på én dag?';

  @override
  String get strengthLoadUnit => 'Enhet for styrkebelastning';

  @override
  String get weightsThemselvesAreSetIn =>
      'Selve vektene settes i hver økt og huskes fra historikken din.';

  @override
  String get hoursAvailableWeek => 'Tilgjengelige timer / uke';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek t / uke';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek t';
  }

  @override
  String get heatAcclimation => 'Varmetilvenning';

  @override
  String get showHeatAcclimation => 'Vis varmetilvenning';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'Været vurderes for et valgfritt sted.';

  @override
  String get trainingPlan => 'Treningsplan';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Generer på nytt erstatter fremtidige økter og bygger planen om fra i dag med gjeldende innstillinger.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$value kommende økter opprettet',
      one: '$value kommende økt opprettet',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Opprettelsen mislyktes. Sjekk løpsmålet ditt og prøv igjen.';

  @override
  String get deleteAllWorkouts => 'Slett alle økter';

  @override
  String get changesAreSavedAutomatically2 => '✓ Endringer lagres automatisk';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommende økter opprettet',
      one: '$count kommende økt opprettet',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin => 'Importer løpsmål fra Garmin';

  @override
  String get addRaceGoal => 'Legg til løpsmål';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Prioritet $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Målene deles med FjeliaAI. Prioritet A, B og C avgjør hvordan planen vekter løpene dine mot hverandre.';

  @override
  String get deletingWorkouts => 'Sletter økter';

  @override
  String get cityOrTown => 'By eller tettsted';

  @override
  String get eGHannoverOrPalma => 'f.eks. Hannover eller Palma';

  @override
  String get noCitiesFoundTryA =>
      'Fant ingen byer. Prøv et tettsted i nærheten.';

  @override
  String get chooseTheLocationForThe =>
      'Velg stedet for værmeldingen i planen, radaren og varmetilvenning. Været fungerer også når varmetilvenning er av.';

  @override
  String get none => 'Ingen';

  @override
  String get disableLocalWeatherAndLocation =>
      'Slå av lokalt vær og posisjonsforespørsler';

  @override
  String get currentLocation => 'Nåværende posisjon';

  @override
  String get followYourDeviceLocation => 'Følg enhetens posisjon';

  @override
  String get fixedLocation => 'Fast posisjon';

  @override
  String get chooseACityOrEnter => 'Velg en by eller skriv inn koordinater';

  @override
  String get chooseCity => 'Velg by';

  @override
  String get coordinates => 'Koordinater';

  @override
  String get latitude => 'Breddegrad';

  @override
  String get longitude => 'Lengdegrad';

  @override
  String get saveLocation => 'Lagre posisjon';

  @override
  String get refreshCurrentLocation => 'Oppdater nåværende posisjon';

  @override
  String get citySearchOpenMeteoGeonames => 'Bysøk: Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'Bynavn: © OpenStreetMap';

  @override
  String get energy => 'ENERGI';

  @override
  String get currentEnergy => 'NÅVÆRENDE ENERGI';

  @override
  String get dailyTimeline => 'DAGSFORLØP';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Energi';

  @override
  String get noData => 'Ingen data';

  @override
  String get bloodPressureInsights => 'BLODTRYKKSANALYSE';

  @override
  String get sys => ' Sys';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod => 'Forrige blodtrykksperiode';

  @override
  String get nextBloodPressurePeriod => 'Neste blodtrykksperiode';

  @override
  String get nightDipping => 'Nattlig fall';

  @override
  String get noMeasurementsInThisPeriod => 'Ingen målinger i denne perioden';

  @override
  String get fullscreenBloodPressureChart => 'Blodtrykksdiagram i fullskjerm';

  @override
  String get barsMinMaxLineDots =>
      'Stolper: min–maks · prikker: gjennomsnitt · trykk for detaljer';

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
    return '$_temp0 · gjennomsnitt / min–maks';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'BLODTRYKK · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Lukk blodtrykksdiagrammet i fullskjerm';

  @override
  String get chooseScale => 'Velg vekt';

  @override
  String get noScalesFoundStepOn =>
      'Fant ingen vekter. Stå på vekten og prøv igjen.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO lagret:';

  @override
  String get renphoScaleBle2 => 'RENPHO-vekt (BLE)';

  @override
  String get changeMeasurementType => 'Endre målingstype';

  @override
  String get addMeasurement => 'Legg til måling';

  @override
  String get whatAreYouMeasuring => 'Hva måler du?';

  @override
  String get chooseAnotherMeasurement => 'Velg en annen måling';

  @override
  String get saveMeasurement => 'Lagre måling';

  @override
  String get skip => 'Hopp over';

  @override
  String get connectHiloService => 'Koble til Hilo-tjenesten';

  @override
  String get connectHilo => 'Koble til Hilo';

  @override
  String get connectCoros => 'Koble til Coros';

  @override
  String get europe => 'Europa';

  @override
  String get unitedStates => 'USA';

  @override
  String get asia => 'Asia';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · blodtrykk';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, standard, Hilo-mansjett';

  @override
  String get onbIndoorTile => 'Bluetooth · Concept2, romaskiner, sykler';

  @override
  String get cloudCuffData => 'Sky · mansjettdata';

  @override
  String get apiSync => 'API-synkronisering';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · HRV-belte';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'Systemets helsedata';

  @override
  String get cloudScaleHistory => 'Sky · vektlogg';

  @override
  String get bluetoothWeightBody => 'Bluetooth · vekt og kropp';

  @override
  String get connectYourDevices => 'Koble til enhetene dine';

  @override
  String get continueLabel => 'Fortsett';

  @override
  String get connectGarmin => 'Koble til Garmin';

  @override
  String get connectAppleHealth => 'Koble til Apple Helse';

  @override
  String get dataSynced => 'DATA SYNKRONISERT';

  @override
  String get pairHiloPod => 'Koble sammen Hilo Pod';

  @override
  String get chooseStrap => 'Velg belte';

  @override
  String namePaired(Object name) {
    return '$name er koblet sammen.';
  }

  @override
  String get pairPolarH10 => 'Koble sammen Polar H10';

  @override
  String get forget => 'Glem';

  @override
  String get sendWorkoutToPolar => 'Send økt til Polar';

  @override
  String get connectPolar => 'Koble til Polar';

  @override
  String get signInWithPolarFlow => 'Logg inn med Polar Flow';

  @override
  String get syncsSleepStagesHrvResting =>
      'Synkroniserer søvnfaser · HRV · hvilepuls · økter · skritt';

  @override
  String savedForV(Object v) {
    return 'Lagret for $v';
  }

  @override
  String get remove => 'Fjern';

  @override
  String get polarEMail => 'Polar-e-post';

  @override
  String get polarPassword => 'Polar-passord';

  @override
  String get pairRenphoScale => 'Koble sammen RENPHO-vekt';

  @override
  String get connectRenpho => 'Koble til Renpho';

  @override
  String get connectSuunto => 'Koble til Suunto';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS sendt til $trim';
  }

  @override
  String get resendSms => 'Send SMS på nytt';

  @override
  String get retryLoadingPreferences => 'Prøv å laste innstillingene på nytt';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'UKENTLIG TRENINGSTID · $toStringAsFixed t';
  }

  @override
  String get tapADayToCycle =>
      'Trykk på en dag for å bytte mellom Trening / Hvile / Styrke.';

  @override
  String get wipeAllData => 'Slett alle data';

  @override
  String get wipeAllDataSubtitle =>
      'Alt på denne enheten, som etter en ny installasjon';

  @override
  String get wipeTitle => 'Slette alle data?';

  @override
  String get wipeMessage =>
      'Dette sletter alt Fjelia lagrer på denne enheten: aktiviteter, planer, helseverdier, bilder og videoer, innstillinger og pålogginger. Det kan ikke angres. Ta en sikkerhetskopi først hvis du vil beholde dataene.';

  @override
  String get wipeMakeBackup => 'Ta sikkerhetskopi';

  @override
  String get wipeContinue => 'Fortsett';

  @override
  String get wipeSureTitle => 'Vil du virkelig slette alt?';

  @override
  String get wipeSureMessage =>
      'Fjelia starter deretter som etter en ny installasjon. Apple Helse og de tilkoblede tjenestene beholder sine egne data; nedlastede KI-modeller blir.';

  @override
  String get wipeConfirm => 'Slett alt';

  @override
  String get wipeRunning => 'Sletter alle data…';

  @override
  String get wipeRecordingActive => 'Stopp opptaket først.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport: to ulike sett med soner';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia hadde lagret sonene dine to steder, og de er ulike. Hvilke stemmer? Valget ditt gjelder fra starten av de nåværende sonene.';

  @override
  String get hrZoneConflictHistory => 'Sonehistorikk';

  @override
  String get hrZoneConflictSettings => 'Tidligere innstillinger';

  @override
  String get hrZoneConflictEstimate => 'Anslag (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Sjekk sonene dine';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Målt med sonene fra $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Målt med dine første soner';

  @override
  String get zoneSourceManual => 'satt av deg';

  @override
  String get zoneSourceDevice => 'fra klokken din';

  @override
  String get zoneSourceLt1 => 'LT1-test';

  @override
  String get zoneSourceLt2 => 'LT2-test';

  @override
  String get zoneSourceLt2Bike => 'sykkelterskel';

  @override
  String get zoneSourceDerived => 'fra løpesonene dine';

  @override
  String get zoneSourceEstimate => 'anslag (Karvonen)';

  @override
  String get zoneSourceResolved => 'ditt valg';

  @override
  String get zoneSourceInitial => 'første soner';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport: Sonene dine ligger over 10 slag fra anslaget ($zones). Sjekke dem?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Sykkelsonene dine ligger over løpesonene. Vanligvis er de rundt 5 slag lavere. Sjekke dem?';

  @override
  String get hrZoneUseEstimate => 'Bruk anslaget';

  @override
  String get zoneChangeStart => 'Endre startdato';

  @override
  String get hrZoneNoticeTitle => 'Pulssonene dine er endret';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source): $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone fra $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'Pulssoner';

  @override
  String get hrZoneNoticeSetting => 'Gi beskjed når sonene mine endres';

  @override
  String get hrZoneNoticeSettingHint =>
      'Når klokken endrer pulssonene dine. Høyst én gang om dagen.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport: nye pulssoner siden $date';
  }

  @override
  String get doubleDayOk => 'Dobbeltdag ok';

  @override
  String get doubleDayNeedsHours => 'Dobbeltdager krever minst 5 t i uken.';

  @override
  String get birthYearOptional => 'Fødselsår (valgfritt)';

  @override
  String get addAnother => 'Legg til en til';

  @override
  String get knowYourBodyTrainSmarter => 'Kjenn kroppen din.\nTren smartere.';

  @override
  String get allYourHealthDevicesOne =>
      'Alle helseenhetene dine. Én smart oversikt.';

  @override
  String get areYouReadyToTrain => 'Er du klar for trening i dag?';

  @override
  String get hrvRecoveryScoreRestingHr => 'HRV · Restitusjonsscore · Hvilepuls';

  @override
  String get didYouActuallyRecoverLast => 'Kom du deg virkelig i form i natt?';

  @override
  String get sleepStagesDeepSleepSpo => 'Søvnfaser · Dyp søvn · SpO₂';

  @override
  String get isYourBloodPressureUnder => 'Er blodtrykket ditt under kontroll?';

  @override
  String get continuousBpNightDippingTrends =>
      'Kontinuerlig blodtrykk · Nattlig fall · Trender';

  @override
  String get howHardDidYouPush => 'Hvor hardt presset du deg denne uken?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Treningsbelastning · TRIMP · Strain-score';

  @override
  String get isYourBodyCompositionImproving =>
      'Bedres kroppssammensetningen din?';

  @override
  String get weightBodyFatMuscleMass => 'Vekt · Kroppsfett · Muskelmasse';

  @override
  String get getStarted => 'Kom i gang';

  @override
  String get yourDataStaysOnYour => 'Dine data. Du velger hva du deler.';

  @override
  String get bodyScale => 'Kroppsvekt';

  @override
  String get bodyComposition => 'Kroppssammensetning';

  @override
  String get sleep => 'SØVN';

  @override
  String get sleepPerformance => 'SØVNPRESTASJON';

  @override
  String get sleepHistory => 'Søvnhistorikk';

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
    return 'Mer $label';
  }

  @override
  String get gymMode => 'Treningssenter-modus';

  @override
  String get finishWorkout => 'Avslutt økten';

  @override
  String get workoutActions => 'Øktvalg';

  @override
  String get discardWorkout => 'Forkast økten';

  @override
  String get allSetsRecorded => 'Alle sett registrert';

  @override
  String get reviewSets => 'Se gjennom sett';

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
      'Hvert sett lagres underveis. Lukk skjermen når som helst og fortsett fra den planlagte økten.';

  @override
  String get cancel => 'Avbryt';

  @override
  String get unofficialTitle => 'Uoffisiell tilkobling';

  @override
  String unofficialAccountBody(String service) {
    return '$service tilbys eller støttes ikke av produsenten: Fjelia logger inn slik produsentens egen app gjør. Tilkoblingen kan slutte å virke når som helst, og bruken kan stride mot vilkårene til $service. Bruk den bare med din egen konto. Innloggingsopplysningene dine blir på denne enheten.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia leser $service direkte via Bluetooth, uten produsentens app, konto eller servere. Dette tilbys eller støttes ikke av produsenten. Det kan slutte å virke når som helst, og bruken kan stride mot produsentens vilkår. Bruk det bare med din egen enhet.';
  }

  @override
  String get unofficialAccept => 'Forstått';

  @override
  String get apply => 'Bruk';

  @override
  String get effortScale => 'Anstrengelsesskala';

  @override
  String get setType => 'Settype';

  @override
  String get reps => 'Repetisjoner';

  @override
  String get range => 'Område';

  @override
  String get time => 'Tid';

  @override
  String get t45Or100 => '45 eller 1:00';

  @override
  String get blankWhenNotSet => 'Tomt hvis ikke satt';

  @override
  String get redBand => 'Rødt strikk';

  @override
  String get t90Or130 => '90 eller 1:30';

  @override
  String get blankWhenUnknown => 'Tomt hvis ukjent';

  @override
  String get usePlannedLoad => 'Bruk planlagt belastning';

  @override
  String get blankWhenNotMeasured => 'Tomt hvis ikke målt';

  @override
  String get exercise => 'Øvelse';

  @override
  String get changingTheLoadConventionStarts =>
      'Hvis du endrer belastningskonvensjonen, startes en egen historikk for denne øvelsen.';

  @override
  String get barbellMachine => 'Stang, maskin …';

  @override
  String get load => 'Belastning';

  @override
  String get loadRefersTo => 'Belastning gjelder';

  @override
  String get t2ForAPair => '2 for et par';

  @override
  String get repetitions => 'Repetisjoner';

  @override
  String get availablePlatesOrDumbbells =>
      'Tilgjengelige skiver eller manualer';

  @override
  String get rememberForThisEquipment => 'Husk for dette utstyret';

  @override
  String get findOrNameAnExercise => 'Finn eller navngi en øvelse';

  @override
  String createTrim(Object trim) {
    return 'Opprett «$trim»';
  }

  @override
  String get customExercise => 'Egendefinert øvelse';

  @override
  String get smallestLoadStep => 'Minste belastningssteg';

  @override
  String whatRemoved(Object what) {
    return '$what fjernet';
  }

  @override
  String get undo => 'Angre';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get performance => 'Prestasjon';

  @override
  String get addExercise => 'Legg til øvelse';

  @override
  String get finishLog => 'Fullfør logg';

  @override
  String get keepAsDraft => 'Behold som utkast';

  @override
  String actionsForName(Object name) {
    return 'Valg for $name';
  }

  @override
  String get editExercise => 'Rediger øvelse';

  @override
  String get moveUp => 'Flytt opp';

  @override
  String get moveDown => 'Flytt ned';

  @override
  String get addSet => 'Legg til sett';

  @override
  String get removeLastSet => 'Fjern siste sett';

  @override
  String get saveAsTemplate => 'Lagre som mal';

  @override
  String savedTitleAsATemplate(Object title) {
    return '«$title» lagret som mal. Denne økten er uendret til du lagrer den.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Sett $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · Alle arbeidssett';
  }

  @override
  String labelRest(Object label) {
    return '$label hvile';
  }

  @override
  String get secondsOrMSs => 'Sekunder eller m:ss';

  @override
  String get applyToAllSets => 'Bruk på alle sett';

  @override
  String get duplicate => 'Dupliser';

  @override
  String get supersetWithNext => 'Supersett med neste';

  @override
  String get circuitWithNext => 'Sirkel med neste';

  @override
  String actionsForSetN(Object n) {
    return 'Valg for sett $n';
  }

  @override
  String get editSet => 'Rediger sett';

  @override
  String get duplicateSet => 'Dupliser sett';

  @override
  String get removeSet => 'Fjern sett';

  @override
  String labelActions(Object label) {
    return '$label-valg';
  }

  @override
  String get editRests => 'Rediger pauser';

  @override
  String get ungroup => 'Opphev gruppering';

  @override
  String get editExercises => 'Rediger øvelser';

  @override
  String get unsavedChanges => 'Ulagrede endringer';

  @override
  String couldNotSaveError(Object error) {
    return 'Kunne ikke lagre: $error';
  }

  @override
  String get history => 'Historikk';

  @override
  String get exercises => 'Øvelser';

  @override
  String get noExercisesArePlannedFor =>
      'Ingen øvelser er planlagt for denne økten ennå. Notatene over beskriver den.';

  @override
  String get addExercises => 'Legg til øvelser';

  @override
  String get fromTheBuiltInTemplate =>
      'Fra den innebygde malen. Belastningene setter du selv; historikk vises når du har logget en økt.';

  @override
  String get shareExerciseList => 'Del øvelsesliste';

  @override
  String get noSavedStrengthTemplatesYet =>
      'Ingen lagrede styrkemaler ennå. Lagre en fra en planlagt økt først.';

  @override
  String get compareWith => 'Sammenlign med';

  @override
  String estimated1rmUnit(Object unit) {
    return 'Estimert 1RM $unit';
  }

  @override
  String get plannedNotRecorded => 'Planlagt, ikke registrert';

  @override
  String get notes => 'Notater';

  @override
  String get editPerformance => 'Rediger prestasjon';

  @override
  String get compareWithASavedWorkout => 'Sammenlign med en lagret økt';

  @override
  String get sessions => 'Økter';

  @override
  String get radarUnavailableRetry => 'Radar utilgjengelig · Prøv igjen';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Værdata fra RainViewer';

  @override
  String get openstreetmapContributors => '© OpenStreetMap-bidragsytere';

  @override
  String get weather => 'Vær';

  @override
  String get weatherUnavailableRetry => 'Vær utilgjengelig · Prøv igjen';

  @override
  String get chooseAFixedLocationIn =>
      'Velg en fast posisjon i innstillingene for Vær og posisjon, eller tillat posisjonstilgang for lokalt vær.';

  @override
  String get locationSettings => 'Posisjonsinnstillinger';

  @override
  String get retryLocation => 'Prøv posisjon igjen';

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
    return 'Våt temp. $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Forrige varseldag';

  @override
  String get nextForecastDay => 'Neste varseldag';

  @override
  String daysDayForecast(Object days) {
    return '$days-dagers varsel';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'Denne leverandøren gir for øyeblikket $days av $days2 varseldager.';
  }

  @override
  String get now => 'Nå';

  @override
  String get sunriseSunset => 'Soloppgang / solnedgang';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Bruk';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Øvelsesdetaljer ble ikke levert av denne aktivitetskilden.';

  @override
  String get logFromPlan => 'Logg fra plan';

  @override
  String get addExerciseDetails => 'Legg til øvelsesdetaljer';

  @override
  String get loadSuggestion => 'Belastningsforslag';

  @override
  String get applyToThisWorkout => 'Bruk på denne økten';

  @override
  String get keepCurrentLoad => 'Behold nåværende belastning';

  @override
  String get setLoadStep => 'Angi belastningssteg';

  @override
  String get viewSupportingSets => 'Se underliggende sett';

  @override
  String get supportingSets => 'Underliggende sett';

  @override
  String get noRecordedSessionsYet => 'Ingen registrerte økter ennå.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return 'Demonstrasjon av $name. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'Fant ingen vekter. Stå på vekten og prøv igjen.';

  @override
  String get scalePaired => 'Vekt koblet sammen';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Koblet sammen – klar til å måle';

  @override
  String get chooseHiloCuff => 'Velg Hilo-mansjett';

  @override
  String get noCuffFoundWakeYour =>
      'Fant ingen mansjett. Våkne opp mansjetten og søk på nytt.';

  @override
  String get hiloCuffAktiiaC => 'Hilo-mansjett (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia => 'Blodtrykk på forespørsel via BLE';

  @override
  String get selectHiloPodWristband => 'Velg Hilo Pod (armbånd)';

  @override
  String get rescan => 'Søk på nytt';

  @override
  String get noDevicesFoundTapTo =>
      'Fant ingen enheter. Trykk ↻ for å søke på nytt.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · Spot-HRV';

  @override
  String get aSeparateHrvReadingBefore =>
      'En separat HRV-måling før eller etter trening. Disse målingene erstatter ikke Garmins HRV om natten og endrer ikke beredskapsscoren din.';

  @override
  String get wearTheStrapWithMoist =>
      'Ta på beltet med fuktige elektroder. Sitt stille og pust normalt. Bruk samme kroppsposisjon og opptakslengde ved sammenligning. Etter trening: noter hvor lenge du hvilte først.';

  @override
  String get measurement => 'Måling';

  @override
  String get posture => 'Kroppsposisjon';

  @override
  String get recordingLengthPlus1Min =>
      'Opptakslengde · pluss 1 min hvile før opptak';

  @override
  String get t2Minutes => '2 minutter';

  @override
  String get t5Minutes => '5 minutter';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minutter siden treningen sluttet (valgfritt)';

  @override
  String get sessionOrNotesOptional => 'Økt eller notater (valgfritt)';

  @override
  String connectName(Object name) {
    return 'Koble til $name';
  }

  @override
  String get findPolarH10 => 'Finn Polar H10';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Tilkoblet: $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'Venter på puls og RR-intervaller. Sjekk kontakten til beltet.';

  @override
  String get startMeasurement => 'Start måling';

  @override
  String get cancelMeasurement => 'Avbryt måling';

  @override
  String get spotHrvRmssd => 'Spot-HRV · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length brukbare intervaller · $toStringAsFixed % dekning';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD: $lnRmssd · Rå RMSSD: $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'Signalkvaliteten er for lav til å lagre. Gjenta målingen med god kontakt mellom belte og hud. Minst 95 % brukbare intervaller og 90 % dekning kreves.';

  @override
  String get savedToSpotHrvHistory => 'Lagret i Spot-HRV-historikken.';

  @override
  String get newMeasurement => 'Ny måling';

  @override
  String get signalScreeningExcludesPoorContact =>
      'Signalfiltreringen utelukker dårlig kontakt, RR utenfor 250–2500 ms og intervaller mer enn 25 % fra lokal median. Hull fylles ikke. Dette er ikke en medisinsk test og ingen selvstendig beredskapsscore.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'Historikk · $label · $label2 · $duration min';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Bare målinger med samme kontekst, kroppsposisjon og varighet vises sammen.';

  @override
  String get noMatchingMeasurementsYet => 'Ingen samsvarende målinger ennå.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'Eksporter RR-intervaller (CSV)';

  @override
  String get deleteMeasurement => 'Slett måling';

  @override
  String get remindMeToMeasureHrv => 'Påminn meg om å måle HRV etter trening';

  @override
  String get appleHealthIsNoLonger => 'Apple Helse er ikke lenger tilgjengelig';

  @override
  String get later => 'Senere';

  @override
  String get reconnect => 'Koble til på nytt';

  @override
  String get gripStrength => 'Gripestyrke';

  @override
  String get leftKg => 'Venstre (kg)';

  @override
  String get rightKg => 'Høyre (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'V $leftKg · H $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Varsler er av. Du kan fortsatt måle fra økten din.';

  @override
  String get noRemindersFrom2200 => 'Ingen påminnelser fra 22:00 til 07:00';

  @override
  String get aReminderThatWouldFall =>
      'En påminnelse som ville falt i dette tidsrommet, hoppes over og flyttes ikke til morgenen.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Påminnelser kommer stille i varsellisten.';

  @override
  String get noForecastForThisDay => 'Ingen varsel for denne dagen';

  @override
  String get fullscreen => 'Fullskjerm';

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
  String get closeFullscreenWeatherChart => 'Lukk værdiagrammet i fullskjerm';

  @override
  String get sleepStages => 'SØVNFASER';

  @override
  String get noStageTimelineForThis => 'Ingen faseoversikt for denne natten.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Kun eksempler: sjekk og skriv inn verdiene fra produktetiketten per porsjon. La ukjente næringsstoffer stå tomme; skriv 0 bare når verdien er kjent.';

  @override
  String get nutritionStrategy => 'Ernæringsstrategi';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'Ingen ernæringsstrategi før økten ble lagret.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g karbohydrater/t · $fluid ml/t · $sodium mg natrium/t';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Varselet er oppdatert – gjennomgå eller beregn den lagrede strategien på nytt.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Strategi lagret $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'Totalt underveis: $totalCarbs g karbohydrater · $totalFluid ml · $totalSodium mg natrium';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Hvert 20. minutt: omtrent $carbs g karbohydrater og $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Pakkemengdene inkluderer hele beholdere; du trenger ikke å innta alt.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Økten er endret – gjennomgå eller beregn den lagrede strategien på nytt.';

  @override
  String get conditionsAndFeedingPlan => 'Forhold og matingsplan';

  @override
  String get editStrategy => 'Rediger strategi';

  @override
  String get recalculate => 'Beregn på nytt';

  @override
  String get actualNutrition => 'Faktisk ernæring';

  @override
  String get someProductValuesAreUnknown =>
      'Noen produktverdier er ukjente; summene er ufullstendige.';

  @override
  String get logFoodAndFluids => 'Logg mat og drikke';

  @override
  String get recordWhatYouActuallyHad =>
      'Registrer det du faktisk fikk i deg. Planlagt inntak kopieres ikke inn i denne loggen.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Medgåtte minutter inkl. stopp (valgfritt)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Registrert varighet: $activity min';
  }

  @override
  String get compareWithSavedStrategy => 'Sammenlign med lagret strategi';

  @override
  String get useMatchedSessionIfAvailable =>
      'Bruk samsvarende økt hvis tilgjengelig';

  @override
  String get noPlanComparison => 'Ingen planssammenligning';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable =>
      'Tilknyttet strategi er utilgjengelig';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Fjern inntak';

  @override
  String get addFoodOrDrink => 'Legg til mat eller drikke';

  @override
  String get iHadNoIntake => 'Jeg fikk ikke i meg noe';

  @override
  String get giGutComfort => 'Magekomfort';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'Hva som fungerte / symptomer / tilgangsproblemer';

  @override
  String get saveDraft => 'Lagre utkast';

  @override
  String get skipLoggingThisActivity =>
      'Hopp over logging av denne aktiviteten';

  @override
  String get nutritionAndFluids => 'Ernæring og væske';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Produkter, toleranse og målte svettetap';

  @override
  String get postWorkoutIntakeReminder => 'Påminnelse om inntak etter økten';

  @override
  String get onceAfterARecentEndurance =>
      'Én gang etter en nylig utholdenhetsøkt; stille timer 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Legg til Hilo-blodtrykksrapport';

  @override
  String get readingPdfReportsIsOnly =>
      'Lesing av PDF-rapporter er bare tilgjengelig på iOS og macOS.';

  @override
  String get chooseAnotherReport => 'Velg en annen rapport';

  @override
  String get biologicalAge => 'Biologisk alder';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂maks $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Faktorbidrag';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Anslått intervall $round–$round2 år. Et modellestimat, ikke en medisinsk diagnose.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'Ingen energimålinger for denne dagen';

  @override
  String get scanningStepOnTheScale => 'Søker … stå på vekten når du er klar.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Liv: $waist cm – oppdater månedlig i Profil';
  }

  @override
  String get measuring => 'Måler …';

  @override
  String get tryAgain => 'Prøv igjen';

  @override
  String get systolic => 'Systolisk';

  @override
  String get diastolic => 'Diastolisk';

  @override
  String get heartRate => 'Puls';

  @override
  String get weight => 'Vekt';

  @override
  String get bodyFat => 'Kroppsfett';

  @override
  String get duration => 'Varighet';

  @override
  String get deep => 'Dyp';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Aktivitetsnavn';

  @override
  String get sport => 'Idrett';

  @override
  String get distance => 'Distanse';

  @override
  String get saved => 'Lagret';

  @override
  String get connectionFailedCheckYourInternet =>
      'Tilkoblingen mislyktes. Sjekk internettforbindelsen din.';

  @override
  String get email => 'E-post';

  @override
  String get password => 'Passord';

  @override
  String get passwordTooShort => 'Passordet er for kort';

  @override
  String get loginFailedCheckYourEmail =>
      'Innloggingen mislyktes. Sjekk e-post og passord.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Tilkoblingen mislyktes. Sjekk påloggingsinformasjonen og internettforbindelsen.';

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
  String get garminConnectEmail => 'Garmin Connect-e-post';

  @override
  String get verifyMfaCode => 'Bekreft MFA-kode';

  @override
  String get verificationCode => 'Bekreftelseskode';

  @override
  String errorE(Object e) {
    return 'Feil: $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'Fant ingen Hilo Pod. Sørg for at den er ladet og i nærheten.';

  @override
  String scanFailedE(Object e) {
    return 'Søket mislyktes: $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Søk etter pod';

  @override
  String get scanForPolarH10 => 'Søk etter Polar H10';

  @override
  String get couldNotReachPolarCheck =>
      'Fikk ikke kontakt med Polar. Sjekk tilkoblingen din.';

  @override
  String get signInAndSendWorkout => 'Logg inn og send økt';

  @override
  String get scanForScale => 'Søk etter vekt';

  @override
  String get passwordRequired => 'Passord kreves';

  @override
  String get enterYourPhoneNumberWith =>
      'Skriv inn telefonnummeret ditt (med landskode, f.eks. +47 …) og Suunto-e-posten din.';

  @override
  String get enterThePinFromThe => 'Skriv inn PIN-koden fra SMS-en.';

  @override
  String get incorrectPinPleaseTryAgain => 'Feil PIN-kode. Prøv igjen.';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get suuntoAccountEmail => 'E-post for Suunto-konto';

  @override
  String get enterPinFromSms => 'Skriv inn PIN fra SMS';

  @override
  String get verifyConnect => 'Bekreft og koble til';

  @override
  String get sendSmsCode => 'Send SMS-kode';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'Kunne ikke lagre innstillingene: $e';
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
  String get male => 'Mann';

  @override
  String get female => 'Kvinne';

  @override
  String get other => 'Annet';

  @override
  String get running => 'Løping';

  @override
  String get trailRunning => 'Terrengløping';

  @override
  String get cycling => 'Sykling';

  @override
  String get swimming => 'Svømming';

  @override
  String get triathlon => 'Triatlon';

  @override
  String get hiking => 'Fotturer';

  @override
  String get rowing => 'Roing';

  @override
  String get buildMyPlan => 'Lag planen min';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Hold faste leggetider og oppstått for å støtte søvnrutinen din.';

  @override
  String get thisWorkoutHasNoSets => 'Denne økten har ingen sett.';

  @override
  String loadName(Object name) {
    return 'Belastning ($name)';
  }

  @override
  String get setLabel => 'Sett';

  @override
  String get lowestReps => 'Færrest repetisjoner';

  @override
  String get highestReps => 'Flest repetisjoner';

  @override
  String get repsPerSide => 'Repetisjoner per side';

  @override
  String get fromReps => 'Fra (rep.)';

  @override
  String get toReps => 'Til (rep.)';

  @override
  String get addedLoad => 'Tilleggsvekt';

  @override
  String get assistance => 'Assistanse';

  @override
  String get tempoOptional => 'Tempo (valgfritt)';

  @override
  String get notesOptional => 'Notater (valgfritt)';

  @override
  String get enterTheRepetitionsDone => 'Skriv inn utførte repetisjoner.';

  @override
  String plannedUnit(Object unit) {
    return 'Planlagt $unit';
  }

  @override
  String get repsDone => 'Utførte repetisjoner';

  @override
  String get resistance => 'Motstand';

  @override
  String get implementsLabel => 'Redskaper';

  @override
  String get name => 'Navn';

  @override
  String get instructionsOptional => 'Instruksjoner (valgfritt)';

  @override
  String get remember => 'Husk';

  @override
  String get notSavedYet => 'Ikke lagret ennå';

  @override
  String get saving => 'Lagrer …';

  @override
  String get couldNotSave => 'Kunne ikke lagre';

  @override
  String get plannedValuesAreHintsNot =>
      'Planlagte verdier er hint, ikke resultater. Trykk på et sett for å registrere det.';

  @override
  String get completedAsPlanned => 'Fullført som planlagt';

  @override
  String get save => 'Lagre';

  @override
  String get nameTheTemplate => 'Gi malen et navn.';

  @override
  String setN(Object n) {
    return 'Sett $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Endringene gjelder bare denne økten. Fullførte økter og andre økter forblir uendret.';

  @override
  String get saveForThisWorkout => 'Lagre for denne økten';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Kjent for $known av $of sett med belastning';
  }

  @override
  String get sessionEstimate => 'Øktestimat';

  @override
  String get calculatedRange => 'Beregnet område';

  @override
  String get timedWork => 'Tidsbasert arbeid';

  @override
  String get strengthTraining => 'Styrketrening';

  @override
  String get theExercisesCouldNotBe => 'Øvelsene kunne ikke lastes.';

  @override
  String get resumeWorkout => 'Fortsett økten';

  @override
  String get strengthWorkout => 'Styrkeøkt';

  @override
  String get untitledTemplate => 'Mal uten navn';

  @override
  String get theRecordedExercisesCouldNot =>
      'De registrerte øvelsene kunne ikke lastes.';

  @override
  String get exercisesPerformed => 'Utførte øvelser';

  @override
  String get comparedWithThePlanAs =>
      'Sammenlignet med planen slik den var da loggingen startet.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Høyeste arbeidsbelastning ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => 'Estimert 1RM, midt i området';

  @override
  String get noLoggedSessionsYet => 'Ingen loggførte økter ennå.';

  @override
  String get noRadarFramesAvailable => 'Ingen radarbilder tilgjengelig';

  @override
  String get playRadar => 'Spill av radar';

  @override
  String get pauseRadar => 'Pause radar';

  @override
  String get high => 'Høy';

  @override
  String get clear => 'Klart';

  @override
  String get bodyweight => 'Kroppsvekt';

  @override
  String get resistance2 => 'Motstand —';

  @override
  String assistUnit(Object unit) {
    return 'Assistanse $unit';
  }

  @override
  String get reps2 => 'Rep. —';

  @override
  String get notRecorded => 'Ikke registrert';

  @override
  String get skipped => 'Hoppet over';

  @override
  String get health => 'Helse';

  @override
  String get manual => 'Manuell';

  @override
  String expandName(Object name) {
    return 'Utvid $name';
  }

  @override
  String get open => 'Åpne';

  @override
  String get noScalePaired => 'Ingen vekt koblet sammen';

  @override
  String get paired => 'Koblet sammen';

  @override
  String get change => 'Endre';

  @override
  String get noCuffPaired => 'Ingen mansjett koblet sammen';

  @override
  String get noPolarH10FoundWear =>
      'Fant ingen Polar H10. Ta på beltet, fukt elektrodene og sjekk at ingen annen app bruker begge Bluetooth-tilkoblingene.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Skriv inn minutter siden treningen sluttet, fra 0 til 1440.';

  @override
  String get timingFollowsYourWorkout => 'Tidspunktet følger økten din.';

  @override
  String get recordingStayStill => 'Opptak · hold deg i ro';

  @override
  String get meanHrBpm => 'Gj.snitt puls · bpm';

  @override
  String get pairAPolarH10First => 'Koble sammen en Polar H10 først.';

  @override
  String get around30MinutesAfterTraining =>
      'Omtrent 30 minutter etter treningen, når økten er tilgjengelig i tide.';

  @override
  String get reminderDiagnostics => 'Påminnelsesdiagnostikk';

  @override
  String get forecast => 'Værvarsel';

  @override
  String forecastRange(int count) {
    return 'Skravert: spenn fra $count prognoser';
  }

  @override
  String get enterAName => 'Skriv inn et navn';

  @override
  String get enterAValidAmount => 'Skriv inn en gyldig mengde';

  @override
  String get enterAPositiveAmount => 'Skriv inn en positiv mengde';

  @override
  String get maximum120GH => 'Maksimalt 120 g/t';

  @override
  String get carbohydrateTargetGH => 'Karbohydratmål g/t';

  @override
  String get fluidTargetMlH => 'Væskemål ml/t';

  @override
  String get sodiumTargetMgHNot => 'Natriummål mg/t (ikke salt)';

  @override
  String get surfaceFeedingAccess => 'Underlag / tilgang til påfyll';

  @override
  String get expectedAscentM => 'Forventet stigning m';

  @override
  String get expectedAltitudeM => 'Forventet høyde m';

  @override
  String get humidity => 'Luftfuktighet %';

  @override
  String get windKmH => 'Vind km/t';

  @override
  String get dayForecast => 'Dagsvarsel';

  @override
  String get enteredConditions => 'Oppgitte forhold';

  @override
  String get productFoodName => 'Produkt- / matnavn';

  @override
  String get servingsQuantity => 'Porsjoner / mengde';

  @override
  String get when => 'Når';

  @override
  String get carbohydrateGServing => 'Karbohydrater g / porsjon';

  @override
  String get fluidMlServing => 'Væske ml / porsjon';

  @override
  String get caffeineMgServing => 'Koffein mg / porsjon';

  @override
  String get proteinGServing => 'Protein g / porsjon';

  @override
  String get gel => 'Gel';

  @override
  String get water => 'Vann';

  @override
  String get sportsDrink => 'Sportsdrikke';

  @override
  String get bar => 'Bar';

  @override
  String get finishIntakeLog => 'Fullfør inntakslogg';

  @override
  String get importing => 'Importerer …';

  @override
  String importNewreadings(Object newReadings) {
    return 'Importer $newReadings';
  }

  @override
  String get reading => 'Leser …';

  @override
  String get chooseReportPdf => 'Velg rapport (PDF)';

  @override
  String get yourTrainingHistoryIsReady => 'Treningshistorikken din er klar';

  @override
  String get importingYourTrainingHistory =>
      'Importerer treningshistorikken din';

  @override
  String get stopImport => 'Stopp importen';

  @override
  String get dismiss => 'Lukk';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Oppsummering uten KI';

  @override
  String get noBriefing => 'Ingen oppsummering';

  @override
  String get ruleBasedSummaryFromYour =>
      'Regelbasert sammendrag av helsedataene dine – ingen API-kall';

  @override
  String get hideTheBriefingCard => 'Skjul oppsummeringskortet';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'Tilstandshåndtering';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Interaktive kart';

  @override
  String get chartsGraphs => 'Diagrammer og grafer';

  @override
  String get secureCredentialStorage =>
      'Sikker lagring av påloggingsinformasjon';

  @override
  String get markdownRendering => 'Markdown-visning';

  @override
  String get appleOnDeviceAi => 'Apples KI på enheten';

  @override
  String get cryptography => 'Kryptografi';

  @override
  String get appleHealthHealthConnect => 'Apple Helse og Health Connect';

  @override
  String get runtimePermissions => 'Kjøretidstillatelser';

  @override
  String get shareExport => 'Deling og eksport';

  @override
  String get openUrls => 'Åpne URL-er';

  @override
  String get internationalisation => 'Internasjonalisering';

  @override
  String get utilities => 'Verktøy';

  @override
  String get icons => 'Ikoner';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Fjelia-tilbakemelding';

  @override
  String get couldNotSendTheReport =>
      'Kunne ikke sende rapporten. Teksten din er fortsatt her. Prøv igjen.';

  @override
  String get yourEmail => 'Din e-post';

  @override
  String get enterAValidEmailAddress => 'Skriv inn en gyldig e-postadresse.';

  @override
  String get subject => 'Emne';

  @override
  String get sending => 'Sender …';

  @override
  String get sendReport => 'Send rapport';

  @override
  String get sleepRecovery => 'Søvn og restitusjon';

  @override
  String get activitiesTraining => 'Aktiviteter og trening';

  @override
  String get bodyWellness => 'Kropp og velvære';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Renpho-vekt';

  @override
  String get connected => 'Tilkoblet';

  @override
  String get notConnected => 'Ikke tilkoblet';

  @override
  String get manage => 'Administrer';

  @override
  String get connect => 'Koble til';

  @override
  String get habits => 'Vaner';

  @override
  String get smokingAlcohol => 'Røyking, alkohol';

  @override
  String get clinicalLab => 'Laboratorieverdier';

  @override
  String get hba1cLipidsKidney => 'HbA1c, lipider, nyrer';

  @override
  String get sex => 'Kjønn';

  @override
  String get smoking => 'Røyking';

  @override
  String get never => 'Aldri';

  @override
  String get former => 'Tidligere';

  @override
  String get current => 'Nåværende';

  @override
  String get hba1c => 'HbA1c';

  @override
  String get diabetes => 'Diabetes';

  @override
  String get prediabetes => 'Prediabetes';

  @override
  String get type1 => 'Type 1';

  @override
  String get type2 => 'Type 2';

  @override
  String get apob => 'ApoB';

  @override
  String get optionalPlansAndPaceGuides =>
      'Valgfritt. Planer og tempoguider bruker det; stigningen over former også treningen.';

  @override
  String get addRaceGoal2 => 'Legg til løpsmål';

  @override
  String get editRaceGoal => 'Rediger løpsmål';

  @override
  String get trailRunning2 => 'Terrengløping';

  @override
  String get roadCycling => 'Landeveissykling';

  @override
  String get gravel => 'Grus';

  @override
  String get indoorRowing => 'Innendørs roing';

  @override
  String get selectDate => 'Velg dato';

  @override
  String get committed => 'Forpliktet';

  @override
  String get flexible => 'Fleksibel';

  @override
  String get notGoing => 'Skal ikke';

  @override
  String get notSaid => 'Ikke oppgitt';

  @override
  String get finish => 'Måltid';

  @override
  String get saveGoal => 'Lagre mål';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Eksporter alle registrerte økter som regneark.';

  @override
  String get backupsIncludeYourHealthData =>
      'Sikkerhetskopier inkluderer helsedata, treningsplaner og profilinnstillinger. Påloggingsinformasjon er utelatt. Gjenoppretting erstatter lokale data.';

  @override
  String get trail => 'Terreng';

  @override
  String get inlineSkating => 'Inlineskøyter';

  @override
  String get nordicClassic => 'Klassisk langrenn';

  @override
  String get skateSkiing => 'Skøyting (langrenn)';

  @override
  String get strength => 'Styrke';

  @override
  String get walking => 'Gåing';

  @override
  String get yoga => 'Yoga';

  @override
  String get skiing => 'Skikjøring';

  @override
  String get climbing => 'Klatring';

  @override
  String get monday => 'Mandag';

  @override
  String get sunday => 'Søndag';

  @override
  String get month => 'Måned';

  @override
  String get week => 'Uke';

  @override
  String get list => 'Liste';

  @override
  String get train => 'Trening';

  @override
  String get restDay => 'Hvile';

  @override
  String get kilogramsKg => 'Kilogram (kg)';

  @override
  String get poundsLb => 'Pund (lb)';

  @override
  String get regenerateWorkouts => 'Generer økter på nytt';

  @override
  String get starting => 'Starter';

  @override
  String get allPlannedWorkoutsDeleted => 'Alle planlagte økter er slettet.';

  @override
  String get searching => 'Søker …';

  @override
  String get searchCity => 'Søk etter by';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Fast posisjon lagret. Været oppdateres.';

  @override
  String get locationDisabledThePlanWeather =>
      'Posisjon deaktivert. Værkortet i planen er skjult.';

  @override
  String locationSetToName(Object name) {
    return 'Posisjon satt til $name';
  }

  @override
  String get notEnoughDaytimeAndNighttime => 'Ikke nok dag- og nattmålinger';

  @override
  String get onlyTheWeightWasReceived =>
      'Bare vekten ble mottatt. For kroppsfett, muskler og de andre verdiene må du stå barfot på metallelektrodene til vekten er ferdig.';

  @override
  String get addYourWaistInProfile =>
      'Legg inn livvidden i Profil for visceralt fett.';

  @override
  String get manualActivity => 'Manuell aktivitet';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'Disse påloggingsopplysningene lagres kryptert på enheten din (iOS-nøkkelring / Android Keystore). De sendes aldri til andre servere enn Hilo.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Coros-påloggingen lagres kryptert på enheten din. Fjelia leser data direkte fra Coros sky-API, det samme API-et som nettappen Coros Training Hub bruker.';

  @override
  String get connectAnyCombinationYouCan =>
      'Koble til hvilken som helst kombinasjon – du kan alltid legge til flere senere i Innstillinger.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Garmin-påloggingen lagres kryptert på enheten din. Fjelia bruker det uoffisielle Garmin Connect-API-et – samme tilnærming som mange fellesskapsapper.';

  @override
  String get enterTheVerificationCode => 'Skriv inn bekreftelseskoden';

  @override
  String get appleHealthDataAccess =>
      'Fjelia leser helsedataene dine fra Apple Helse. Med din tillatelse kan den også skrive synkroniserte data til Apple Helse. Administrer tilgangen i enhetsinnstillingene.';

  @override
  String get scanAgain => 'Søk på nytt';

  @override
  String get wearTheHiloBandDuring =>
      'Bruk Hilo-båndet under søvn for kontinuerlig blodtrykksregistrering. Dataene synkroniseres automatisk hver morgen når appen åpnes.';

  @override
  String get noPolarH10FoundWear2 =>
      'Fant ingen Polar H10. Ta på beltet med fuktige elektroder og sørg for at ingen annen app (eller klokke) er koblet til det, og søk på nytt.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Ta på beltet med fuktige elektroder før søket. Mål senere med + → Polar H10 HRV-måling; resultatene vises ved siden av HRV-en din fra natten.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Innlogget. Planlagte økter kan nå sendes til Polar. Eldre økter importeres ved neste fulle historikksynkronisering.';

  @override
  String get saveYourPolarFlowLogin =>
      'Lagre Polar Flow-påloggingen for å sende planlagte økter og importere økter eldre enn 30 dager. Den blir i nøkkelringen på denne enheten og sendes bare til Polar. Send en økt fra planleggerarket, og synkroniser deretter Polar Flow til klokken. Sjekk at pulssonene dine i Polar stemmer med Fjelia.';

  @override
  String get signInToSendThis =>
      'Logg inn for å sende denne økten til Polar Flow-kalenderen din. Påloggingen blir i nøkkelringen på denne enheten og sendes bare til Polar. Etter sending synkroniserer du Polar Flow til klokken.';

  @override
  String get checkAndSave => 'Sjekk og lagre';

  @override
  String get noScaleFoundStepOn =>
      'Fant ingen vekt. Stå på vekten så den våkner, og søk på nytt.';

  @override
  String get stepOnTheScaleBefore =>
      'Stå på vekten før søket så den våkner. Senere bruker du + → RENPHO-vekt for å ta en måling.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Renpho-påloggingen lagres kryptert på enheten din. Fjelia snakker direkte med Renphos sky-API.';

  @override
  String get couldNotSendSmsCheck =>
      'Kunne ikke sende SMS. Sjekk telefonnummeret og internettforbindelsen.';

  @override
  String get theEmailIsUsedFor =>
      'E-posten brukes til sikker signering av forespørsler og sendes ikke til Suunto-servere.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto bruker SMS-verifisering (som Suunto-appen). En engangs-PIN sendes til telefonen din. Påloggingen lagres kryptert kun på enheten.';

  @override
  String get tellUsAboutYourRace =>
      'Fortell oss om løpet og timeplanen din. Fjelia bygger planen nå og finner nivået ditt fra tidligere aktiviteter (Garmin, Suunto, Polar, COROS, Apple Helse) så snart de er lastet ned.';

  @override
  String get noAccountConnectedSoFjelia =>
      'Ingen konto er koblet til, så Fjelia har ingen historikk å lære av. Koble til Garmin, Suunto, Polar, COROS eller Apple Helse, så avgjør den faktiske treningen din.';

  @override
  String get yourPastActivitiesAreStill =>
      'Tidligere aktiviteter importeres fortsatt. Du kan bygge planen nå – den finjusteres automatisk når importen er ferdig.';

  @override
  String get buildingYourPlan => 'Bygger planen din …';

  @override
  String get saveContinue => 'Lagre og fortsett';

  @override
  String get addYourMainPriorityA =>
      'Legg til hovedløpet ditt (prioritet A). Planen periodiseres mot det: grunnlag, oppbygging, topp og nedtrapping.';

  @override
  String get noMeasurementsYet => 'Ingen målinger ennå';

  @override
  String get date => 'Dato';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'Dyp søvn er under optimalt ($round %). Unngå alkohol og tunge måltider 3 timer før leggetid.';
  }

  @override
  String get finishWithSetsOpen => 'Avslutte med åpne sett?';

  @override
  String get completeThePlannedWorkout => 'Fullføre den planlagte økten?';

  @override
  String get marksThePlannedSessionAs =>
      'Markerer den planlagte økten som fullført med denne økten.';

  @override
  String get discardThisWorkout => 'Forkaste denne økten?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Fjerner økten og alle sett som er registrert i den.';

  @override
  String assistanceName(Object name) {
    return 'Assistanse ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Skriv inn sekunder eller m:ss.';

  @override
  String get enterTheLoadAsA => 'Skriv inn belastningen som et tall.';

  @override
  String get loadCannotBeNegative => 'Belastningen kan ikke være negativ.';

  @override
  String get enterTheEffortValue => 'Skriv inn anstrengelsesverdien.';

  @override
  String get nameTheExercise => 'Gi øvelsen et navn.';

  @override
  String get atLeastOneImplement => 'Minst ett redskap.';

  @override
  String get anIncrementMustBePositive => 'Et steg må være positivt.';

  @override
  String get enterAPositiveStep => 'Skriv inn et positivt steg.';

  @override
  String get repsInReserve => 'Repetisjoner i reserve';

  @override
  String get loadPerImplement => 'Belastning per redskap';

  @override
  String get restAfterThisSet => 'Pause etter dette settet';

  @override
  String get enterHowLongTheSet => 'Skriv inn hvor lenge settet varte.';

  @override
  String get repsDonePerSide => 'Utførte repetisjoner per side';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Planlagt $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext => 'Hvile tatt før neste sett';

  @override
  String get equipment => 'Utstyr';

  @override
  String get implementsUsedTogether => 'Redskaper brukt sammen';

  @override
  String get smallestLoadStepOptional => 'Minste belastningssteg (valgfritt)';

  @override
  String get theSmallestChangeYourPlates =>
      'Den minste endringen skivene, manualene eller maskinen din tillater, husket for dette utstyret.';

  @override
  String get loadStep => 'Belastningssteg';

  @override
  String get finishWithIncompleteData => 'Avslutte med ufullstendige data?';

  @override
  String get leaveWithoutSaving => 'Forlate uten å lagre?';

  @override
  String get theLastChangeCouldNot => 'Den siste endringen kunne ikke lagres.';

  @override
  String get comparedWithAPlanChosen =>
      'Sammenlignet med en plan valgt etter økten. Planlagte verdier er hint, ikke resultater.';

  @override
  String get lastSet => 'Siste sett';

  @override
  String get templateName => 'Malnavn';

  @override
  String get betweenExercises => 'Mellom øvelser';

  @override
  String get betweenRounds => 'Mellom runder';

  @override
  String get discardChanges => 'Forkaste endringer?';

  @override
  String get yourEditsToThisWorkout =>
      'Endringene dine i denne økten er ikke lagret.';

  @override
  String get estimatedDuration => 'Estimert varighet';

  @override
  String get workingSets => 'Arbeidssett';

  @override
  String get estimatedExternalVolume => 'Estimert ytre volum';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Belastning økt fra $unit til $unit2 etter gjennomgangen din (regel v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'Den planlagte økten har ingen øvelser å logge fra.';

  @override
  String get completedSets => 'Fullførte sett';

  @override
  String get knownExternalVolume => 'Kjent ytre volum';

  @override
  String get updateStrengthSessions2 => 'Oppdatere styrkeøktene?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Kommende økter planlegges på nytt fra i dag: styrke følger løpsmålene dine hver styrkedag, med varierte økter. Fullførte og hoppede over økter beholdes; øvelser du har endret i en kommende styrkeøkt erstattes.';

  @override
  String get thisSessionUsesAnEarlier =>
      'Denne økten bruker en tidligere styrkemal. Oppdaterte planer varierer styrke etter fase og løpsmål og bruker hver styrkedag.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'Estimert 1RM bruker Epley og Brzycki på fullførte arbeidssett med 1–10 repetisjoner og kjent belastning, vist som området mellom dem. Det er et estimat, ikke et testet maksimum.';

  @override
  String get localWeather => 'Lokalt vær';

  @override
  String get today => 'I dag';

  @override
  String get low => 'Lav';

  @override
  String get moderate => 'Moderat';

  @override
  String get overcast => 'Overskyet';

  @override
  String get partlyCloudy => 'Delvis skyet';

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
    return 'Regel v$strengthProgressionRuleVersion: de siste $strengthProgressionMinSessions sammenlignbare øktene, hvert sett på toppen av repetisjonsmålet, med registrert anstrengelse og ikke hardere enn tiltenkt. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Stå på vekten før søket';

  @override
  String get scanning => 'Søker …';

  @override
  String get pair => 'Koble sammen';

  @override
  String get selectYourAktiiaPWristband =>
      'Velg AKTIIA P…-armbåndet ditt. Legg det på laderen for å vekke det hvis det ikke vises.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Målingen ble avbrutt mens appen var i bakgrunnen. Gjenta den.';

  @override
  String get noRecentRrDataWith =>
      'Ingen nylige RR-data med god kontakt. Sjekk beltet og gjenta målingen.';

  @override
  String get settlingStayStill => 'Faller til ro · hold deg i ro';

  @override
  String get deleteSpotHrvMeasurement => 'Slette Spot-HRV-målingen?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'Dette fjerner opptaket og de rå RR-intervallene.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Helse sluttet å svare, så Fjelia koblet det fra og leser eller skriver ikke lenger helsedata.\n\nTillat Fjelia igjen under Innstillinger → Helse → Datatilgang og enheter → Fjelia, og koble deretter til Apple Helse på nytt.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'Dette fjerner den valgte gripestyrkemålingen.';

  @override
  String get hideReminderDiagnostics => 'Skjul påminnelsesdiagnostikk';

  @override
  String get loading => 'Laster …';

  @override
  String get touchTheChartForDetails => 'Trykk på diagrammet for detaljer';

  @override
  String get indoor => 'Innendørs';

  @override
  String get road => 'Vei';

  @override
  String get technical => 'Teknisk';

  @override
  String get snow => 'Snø';

  @override
  String get pool => 'Basseng';

  @override
  String get openWater => 'Åpent vann';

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
    return 'Ta med omtrent $gels geler ($gelCarbs g karbohydrater hver) + $bottles × $bottleMl ml flasker. $drinkCarbs g karbohydrater kommer fra drikkepulveret.';
  }

  @override
  String get intakeNotRecorded => 'Inntak ikke registrert';

  @override
  String get loggingDeclinedIntakeUnknown => 'Logging avslått – inntak ukjent';

  @override
  String get confirmedNoIntake => 'Bekreftet: ingen inntak';

  @override
  String get draft => 'Utkast · ';

  @override
  String get actualIntakePerServing => 'Faktisk inntak · per porsjon';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minutt i økten (kun under, valgfritt)';

  @override
  String get sodiumMgServingNotSalt => 'Natrium mg / porsjon (ikke salt)';

  @override
  String get comfortable => 'Behagelig';

  @override
  String get mildSymptoms => 'Milde symptomer';

  @override
  String get moderateSymptoms => 'Moderate symptomer';

  @override
  String get severeSymptoms => 'Alvorlige symptomer';

  @override
  String get personalNutritionSettings => 'Personlige ernæringsinnstillinger';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Trent karbohydrattoleranse g/t (opptil 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Eksporter månedsrapporten som PDF i Hilo-appen, og velg den her. Bare målingene importeres; navn, e-post og kroppsdata i rapporten ignoreres.';

  @override
  String get nothingNewAllReadingsWere =>
      'Ingenting nytt: alle målingene var allerede lagret.';

  @override
  String get historyImportIncomplete => 'Historikkimport ufullstendig';

  @override
  String get youCanKeepUsingFjelia =>
      'Du kan fortsette å bruke Fjelia, men hold den åpen: iOS setter importen på pause når appen er i bakgrunnen, og den fortsetter neste gang du åpner Fjelia. Planen din kalibreres når importen er ferdig.';

  @override
  String get addYourBirthYearIn =>
      'Legg inn fødselsåret ditt under Innstillinger → Profil for å se estimatet.';

  @override
  String get fitnessAge => 'Kondisjonsalder';

  @override
  String get estLifespan => 'Est. levetid';

  @override
  String get delta => 'Differanse';

  @override
  String couldNotOpenKey(Object key) {
    return 'Kunne ikke åpne $key';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence er ikke tilgjengelig på denne enheten. Bruk Free AI eller velg en annen leverandør.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Personlig oppsummering for morgen/lunsj/ettermiddag/kveld';

  @override
  String get enterASubject => 'Skriv inn et emne.';

  @override
  String get message => 'Melding';

  @override
  String get enterAMessageOfAt => 'Skriv inn en melding på minst 10 tegn.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (blodtrykk)';

  @override
  String get renphoBodyScale => 'Renpho (kroppsvekt)';

  @override
  String get hiloPodCuff => 'Hilo Pod / mansjett';

  @override
  String disconnectLabel(Object label) {
    return 'Koble fra $label?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'De lagrede målingene dine blir værende på denne enheten.';

  @override
  String get notEnoughRecentHeartRate =>
      'Ikke nok nylige pulsdata til å justere sonene.';

  @override
  String get aerobicBase => 'Aerob base';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Laktatterskel';

  @override
  String get birthYearHeightWaist => 'Fødselsår, høyde, liv';

  @override
  String get enterAValidValue => 'Skriv inn en gyldig verdi';

  @override
  String get birthYear => 'Fødselsår';

  @override
  String get height => 'Høyde';

  @override
  String get waist => 'Liv';

  @override
  String get yearsSinceQuit => 'År siden du sluttet';

  @override
  String get cigarettesPerDay => 'Sigaretter per dag';

  @override
  String get standardDrinksPerMonth => 'Standarddrinker per måned';

  @override
  String get enterAValidNumber => 'Skriv inn et gyldig tall';

  @override
  String get enterARaceName => 'Skriv inn et løpsnavn';

  @override
  String get useHMmOrH =>
      'Bruk t:mm eller t:mm:ss, en tid du virkelig kan løpe';

  @override
  String get flexibleThePlanMayDrop =>
      'Fleksibel: Planen kan droppe dette arrangementet hvis det kolliderer med et viktigere.';

  @override
  String get selectARaceDate => 'Velg en løpsdato';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'Det er ti ganger (eller en tidel av) de vanlige $likely km. Bruke $likely km i stedet?';
  }

  @override
  String get addGoal => 'Legg til mål';

  @override
  String get restoreFailed => 'Gjenoppretting mislyktes';

  @override
  String get replaceLocalData => 'Erstatte lokale data?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Gjenoppretting av denne sikkerhetskopien erstatter alle lokale helse- og treningsdata. Eksisterende påloggingsinformasjon beholdes.';

  @override
  String get openingBackupZip => 'Åpner sikkerhetskopi-ZIP';

  @override
  String get addAFutureRaceGoal => 'Legg først til et fremtidig løpsmål.';

  @override
  String get deleteAllWorkouts2 => 'Slette alle økter?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'Dette sletter planlagte økter på denne telefonen og på den tilkoblede klokkeplattformen. Fullførte aktiviteter beholdes.';

  @override
  String get regenerateWorkouts2 => 'Generere økter på nytt?';

  @override
  String get noRaceGoalsYetAdd =>
      'Ingen løpsmål ennå. Legg til ett eller synkroniser fra Garmin.';

  @override
  String get deleteRaceGoal => 'Slette løpsmålet?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Slettingen mislyktes: $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'Alle planlagte økter er slettet. Fjernet fra plattformene dine: $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Bruker nåværende posisjon: $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Søvn';

  @override
  String get typeBloodPressure => 'Blodtrykk';

  @override
  String get addHiloBpReportPdf => 'Legg til Hilo-blodtrykksrapport (PDF)';

  @override
  String get hiloCuffBle => 'Hilo-mansjett (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / pulsoksymeter';

  @override
  String get typeWeightScale => 'Personvekt';

  @override
  String get polarH10HrvMeasurement => 'Polar H10 HRV-måling';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'Målingen ville startet omtrent $minutes min etter at økten sluttet.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'Målingen startet $minutes min etter at økten sluttet.';
  }

  @override
  String get unknown => 'Ukjent';

  @override
  String get before => 'Før';

  @override
  String get during => 'Under';

  @override
  String get after => 'Etter';

  @override
  String get enumWarmUp => 'Oppvarming';

  @override
  String get enumWorking => 'Arbeidssett';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Teknikk';

  @override
  String get enumExternalLoad => 'Ekstern belastning';

  @override
  String get enumBandResistance => 'Strikk / motstand';

  @override
  String get enumTotalLoad => 'Total belastning';

  @override
  String get enumPerImplement => 'Per redskap';

  @override
  String get enumOneImplement => 'Ett redskap';

  @override
  String get enumBothSides => 'Begge sider';

  @override
  String get enumAlternatingTotalReps =>
      'Vekselvis, totalt antall repetisjoner';

  @override
  String get enumPartial => 'Delvis';

  @override
  String get enumFailed => 'Mislyktes';

  @override
  String get enumStraightSets => 'Vanlige sett';

  @override
  String get enumSuperset => 'Supersett';

  @override
  String get enumCircuit => 'Sirkel';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Før trening';

  @override
  String get enumAfterTraining => 'Etter trening';

  @override
  String get enumResting => 'I hvile';

  @override
  String get enumSeated => 'Sittende';

  @override
  String get enumLyingDown => 'Liggende';

  @override
  String get duringRoutineGelsAreNot =>
      'Under: Vanlige geler er ikke nødvendig for denne korte/lette økten. Drikk etter tørst.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'Under: Fordel karbohydrater og drikke på små, jevne inntak. Regn drikkens karbohydrater med i samme sum som geler og mat.';

  @override
  String get fluidIsAnEditableStarting =>
      'Væske er et redigerbart startestimat, ikke en kvote. Bruk tørst, innarbeidet inntak og målte svettetap; ikke tving i deg ekstra vann.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'Etter: ta karbohydrater og et måltid med protein. Prioriter påfyll og rehydrering når neste økt er snart.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Svømming: sett en merket flaske ved bassengkanten og bruk setthvilene til slurker eller påfyll. Forholdene i bassenget kan avvike fra været utendørs.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Løping: ta med lett tilgjengelige geler/flasker eller planlegg påfyll ved drikkestasjoner; øv på de samme produktene og timingen før løpet.';

  @override
  String get servingSizesAndToleranceMust =>
      'Porsjonsstørrelser og toleranse må være positive.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Skriv inn endelige, ikke-negative målinger.';

  @override
  String get targetsMustBeFiniteAnd => 'Mål må være endelige og ikke-negative.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Forhold må være endelige eller ukjente.';

  @override
  String get humidityMustBeBetween0 =>
      'Luftfuktigheten må være mellom 0 og 100 %.';

  @override
  String get noIntakeCannotIncludeFood =>
      '«Intet inntak» kan ikke inneholde mat eller drikke.';

  @override
  String get addAnItemOrConfirm =>
      'Legg til en oppføring eller bekreft at du ikke fikk i deg noe.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Hvert inntak trenger et produkt og et gyldig tidspunkt.';

  @override
  String get quantityMustBePositive => 'Mengden må være positiv.';

  @override
  String get thisActivityNoLongerExists =>
      'Denne aktiviteten finnes ikke lenger.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'Trent karbohydrattoleranse kan ikke overstige 120 g/t.';

  @override
  String get measuredSweatRateMustBe =>
      'Målt svetterate må være positiv eller stå ukjent.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Øk trent toleranse i ernæringsinnstillingene før du velger et høyere mål.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'Væskemålet overstiger din målte svetterate. Gå gjennom målingen eller målet.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'Medgått treningstid må være positiv eller stå tom.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Inntaksmengder må være endelige og ikke-negative.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'Valgt strategi er utilgjengelig. Velg en annen strategi eller ingen sammenligning.';

  @override
  String get recordYourWorkoutNutrition => 'Registrer treningsernæringen din';

  @override
  String get addTheFoodAndFluids =>
      'Legg til maten og væsken du faktisk inntok i aktivitetshistorikken din.';

  @override
  String get logIntake => 'Logg inntak';

  @override
  String nutritionReminderTitle(String name) {
    return 'Ny aktivitet: $name';
  }

  @override
  String get nutritionReminderBody => 'Legg inn hva du har spist og drukket.';

  @override
  String get nutritionReminderHrvHint =>
      'HRV-en etter treningen er ikke målt ennå.';

  @override
  String get in30Minutes => 'Om 30 minutter';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Belastningsforslag gjelder bare vanlige sett med repetisjoner.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Trenger $strengthProgressionMinSessions registrerte økter med denne øvelsen.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'Den nylige historikken er for gammel til et forslag.';

  @override
  String get theLastSessionDidNot =>
      'Den siste økten brukte ikke én kjent belastning.';

  @override
  String get theLoadChangedBetweenThe =>
      'Belastningen endret seg mellom de siste øktene.';

  @override
  String get notEverySetReachedThe =>
      'Ikke alle sett nådde toppen av repetisjonsmålet.';

  @override
  String get recordEffortRirOrRpe =>
      'Registrer anstrengelse (RIR eller RPE) på siste sett for å få forslag.';

  @override
  String get recentSetsWereHarderThan =>
      'De siste settene var hardere enn tiltenkt.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'Denne økten har allerede sin egen belastning; den blir som angitt.';

  @override
  String get yourRecentSetsMetThe =>
      'De siste settene dine oppfylte progresjonsregelen. Angi det minste belastningssteget for dette utstyret for å vurdere en belastning.';

  @override
  String get thisWorkoutNoLongerExists => 'Denne økten finnes ikke lenger.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'Denne styrkeplanen kan ikke leses ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 => 'Denne styrkeplanen kan ikke leses.';

  @override
  String get addAtLeastOneExercise => 'Legg til minst én øvelse.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'Denne økten ble endret et annet sted. Endringene dine beholdes; last på nytt for å se den nyere versjonen.';

  @override
  String get thePlanThisWorkoutIs =>
      'Planen denne økten sammenlignes med kan ikke leses.';

  @override
  String get thisLogWasChangedElsewhere =>
      'Denne loggen ble endret et annet sted. Oppføringene dine beholdes; last på nytt for å se den nyere versjonen.';

  @override
  String get thisZipIsNotA =>
      'Denne ZIP-filen er ikke en støttet Fjelia-sikkerhetskopi.';

  @override
  String get theBackupDatabaseIsDamaged =>
      'Sikkerhetskopiens database er skadet.';

  @override
  String get invalidBackupData => 'Ugyldige sikkerhetskopidata.';

  @override
  String get backupTablesDoNotMatch =>
      'Sikkerhetskopiens tabeller samsvarer ikke.';

  @override
  String get invalidBackupColumns => 'Ugyldige kolonner i sikkerhetskopien.';

  @override
  String get migratingOriginalAppBackup =>
      'Migrerer sikkerhetskopi fra den opprinnelige appen';

  @override
  String get theOriginalBackupIsMissing =>
      'Den opprinnelige sikkerhetskopien mangler nødvendige tabeller.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'Sikkerhetskopiens format eller databaseversjon samsvarer ikke.';

  @override
  String get restoringRecords => 'Gjenoppretter poster';

  @override
  String get restoringSettings => 'Gjenoppretter innstillinger';

  @override
  String get restoreComplete => 'Gjenoppretting fullført';

  @override
  String get effortMustBeANumber => 'Anstrengelse må være et tall.';

  @override
  String get theDurationEstimateMustBe =>
      'Varighetsestimatet må være positivt.';

  @override
  String get restCannotBeNegative => 'Hvilen kan ikke være negativ.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Skriv inn utførte repetisjoner; planen har et område.';

  @override
  String get enterTheLoadThePlan => 'Skriv inn belastningen; planen har ingen.';

  @override
  String get enterTheResistanceThePlan =>
      'Skriv inn motstanden; planen har ingen.';

  @override
  String get poorSensorContact => 'Dårlig sensorkontakt';

  @override
  String get moreThan25FromLocal => 'Mer enn 25 % fra lokal median';

  @override
  String get workoutNutrition => 'Treningsernæring';

  @override
  String get postWorkoutFoodAndFluid =>
      'Påminnelse om mat- og væskelogg etter trening';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Påminnelse om HRV-måling etter trening';

  @override
  String get rirRunsFrom0To => 'RIR går fra 0 til 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE går fra 1 til 10.';

  @override
  String get repetitionsCannotBeNegative =>
      'Repetisjoner kan ikke være negative.';

  @override
  String get timedWorkMustBeLonger =>
      'Tidsbasert arbeid må vare lenger enn null sekunder.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Velg repetisjoner eller tidsbasert arbeid, ikke begge.';

  @override
  String get loadMustBeAFinite =>
      'Belastningen må være et endelig, ikke-negativt tall.';

  @override
  String get durationCannotBeNegative => 'Varigheten kan ikke være negativ.';

  @override
  String get hrTimeline => 'Pulsforløp';

  @override
  String get dayTrainingLoad => 'Daglig treningsbelastning';

  @override
  String get weekdayComparison => 'Ukedagssammenligning';

  @override
  String get weeklyTrainingLoad => 'Ukentlig treningsbelastning';

  @override
  String get zonePolarization => 'Sonepolarisering';

  @override
  String get elevationOverview => 'Høydeoversikt';

  @override
  String get trainingMonitor => 'Treningsmonitor';

  @override
  String get formAtlCtlTsb => 'ATL / CTL / TSB-form';

  @override
  String get trainingPlanProgress => 'Fremdrift i treningsplanen';

  @override
  String get rhrSleep => 'Hvilepuls i søvn';

  @override
  String get hrvSleep => 'HRV i søvn';

  @override
  String get spo2Sleep => 'SpO₂ i søvn';

  @override
  String get respRate => 'Respirasjonsfrekvens';

  @override
  String get stress => 'Stress';

  @override
  String get skinTemp => 'Hudtemperatur';

  @override
  String get steps => 'Skritt';

  @override
  String get tonightsSleep => 'Søvnbehov';

  @override
  String get activityLog => 'Aktivitetslogg';

  @override
  String get activityLog2 => 'Aktivitetslogg';

  @override
  String get history2 => 'HISTORIKK';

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
  String get heatAcclimation2 => 'VARMETILVENNING';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'HØYDEMETER';

  @override
  String get t12WeekHistory => '12-UKERS HISTORIKK';

  @override
  String get zonePolarization2 => 'SONEPOLARISERING';

  @override
  String get t5WeekHistory => '5-UKERS HISTORIKK';

  @override
  String get easy => 'LETT %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones av $recorded aktiviteter med pulssonedata';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples rekonstruert fra registrerte pulsmålinger';
  }

  @override
  String get easyZ12ModerateZ3 => 'Lett: Z1–2 · Moderat: Z3 · Hardt: Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Aktiviteter uten pulssonedata er utelatt fra prosentene.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'SNITT $average $unit';
  }

  @override
  String get weekdayComparison2 => 'UKEDAGSSAMMENLIGNING';

  @override
  String get trainingPlanProgress2 => 'FREMDRIFT I TRENINGSPLANEN';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Uke $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => '30-MIN TIDTRENING – LT2';

  @override
  String get run30MinutesAtThe =>
      'Løp 30 minutter med den hardeste innsatsen du kan holde – kontrollert, ikke sprint. Bygg opp innsatsen; ikke start for fort. Gjennomsnittlig tempo og puls de siste 20 minuttene er din LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Registrer det som en vanlig utendørstur. Start klokken, noter tiden og løp 30 min med konkurranseinnsats.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 min totalt · flat rute · ikke etter hard trening';

  @override
  String get doNotStartTooFast =>
      'Ikke start for fort. Sikt mot jevne mellomtider.';

  @override
  String get theAppAveragesHrAnd =>
      'Appen beregner gjennomsnittet av puls og tempo over de siste 20 minuttene av testen, etter oppvarmingen og de første 10 minuttene. Velg den registrerte aktiviteten under Beregn.';

  @override
  String get lt2Pace => 'LT2-TEMPO';

  @override
  String get activityRunningEnoughTimeFor =>
      'Aktivitet (løping, nok tid til oppvarming + 30 min, med puls)';

  @override
  String get selectTheTtActivity => 'Velg TT-aktiviteten';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Oppvarming før testen';

  @override
  String roundMin(Object round) {
    return '$round min';
  }

  @override
  String get clearResults => 'Tøm resultater';

  @override
  String get heartRate2 => 'PULS';

  @override
  String get paceSecKmLowerIs => 'Tempo (sek/km – lavere er raskere)';

  @override
  String get thresholdsFitnessTests => 'Terskler og formtester';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'VO₂-tempo';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'Angi FTP manuelt';

  @override
  String get calculateFromAnActivity => 'Beregn fra en aktivitet';

  @override
  String get setFtp => 'Angi FTP';

  @override
  String get ftpWatts => 'FTP (watt)';

  @override
  String get ftpCyclingThresholdPower => 'FTP – TERSKELEFFEKT I SYKLING';

  @override
  String get ftpHistory => 'FTP-HISTORIKK';

  @override
  String get updateFromActivity => 'OPPDATER FRA AKTIVITET';

  @override
  String get tapAnActivityFtpBest =>
      'Trykk på en aktivitet – FTP = beste 20-min-effekt × 0,95';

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
      'Ingen turer med 20 minutter sammenhengende effektdata.';

  @override
  String get enterFtpManually => 'Skriv inn FTP manuelt';

  @override
  String get selectTheTestActivity => 'Velg testaktiviteten';

  @override
  String get formAtlCtlTsb2 => 'FORM · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen => 'Lukk treningsformen i fullskjerm';

  @override
  String get expandTrainingForm => 'Utvid treningsformen';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Beregnet fra første tilgjengelige belastningsregistrering. Dager uten registrert belastning telles som null; tidligere trening er ukjent.';

  @override
  String get trainingMonitor2 => 'TRENINGSMONITOR';

  @override
  String get cyclingPowerZones => 'EFFEKTSONER I SYKLING';

  @override
  String get weeklyTrainingLoad2 => 'UKENTLIG TRENINGSBELASTNING';

  @override
  String get prevWeek => 'FORRIGE UKE';

  @override
  String get bySport => 'ETTER IDRETT';

  @override
  String get noActivitiesThisWeek => 'Ingen aktiviteter denne uken';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Garmin-økt · $scheduledDate';
  }

  @override
  String get yourNote => 'Notatet ditt';

  @override
  String get askAiCoach => 'Spør FjeliaAI';

  @override
  String get aiSettings => 'KI-innstillinger';

  @override
  String get askYourCoach => 'Spør FjeliaAI …';

  @override
  String get sendMessage => 'Send melding';

  @override
  String get sendFeedbackOrReportA =>
      'Send tilbakemelding eller rapporter en feil';

  @override
  String get addMeasurement2 => 'Legg til måling';

  @override
  String get syncLabel2 => 'Synkroniser';

  @override
  String get syncToday => 'Synkroniser i dag';

  @override
  String get fullSync1Year => 'Full synkronisering · 1 år';

  @override
  String get fullSyncComplete => 'Full synkronisering · Fullført';

  @override
  String get syncingYourData => 'Synkroniserer dataene dine …';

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
    return '$weight kg · Fett $bodyFat % · Muskler $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Vær utilgjengelig · Trykk for å prøve igjen';

  @override
  String get weatherSetYourLocation => 'Vær · Angi posisjonen din';

  @override
  String get t7DayForecast => '7-DAGERSVARSEL';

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
    return 'Løpsmål · $length';
  }

  @override
  String gWk(Object g) {
    return '$g uker';
  }

  @override
  String weeks(Object weeks) {
    return '$weeks';
  }

  @override
  String get weeks2 => 'uker';

  @override
  String get upcoming => 'KOMMENDE';

  @override
  String lengthMoreDays(Object length) {
    return '+ $length dager til';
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
      '○ Planlagt   ● Fullført   ✕ Hoppet over';

  @override
  String get heartRate3 => 'Puls';

  @override
  String get watts => 'Watt';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'Trinnene summerer seg til $total; planen teller $plannedDurationMin min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Typisk fordeling for denne typen økt; ingen trinn å beregne den fra.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label får hver øvelse med sett, repetisjoner og belastning. Repetisjonsområder, anstrengelse og tempo blir i Fjelia.';
  }

  @override
  String get markAsRest => 'Merk som hvile';

  @override
  String get changeSport => 'Bytt idrett';

  @override
  String get replacementSport => 'Erstatningsidrett';

  @override
  String get replacementLoadNote =>
      'Varighet, planlagte pulssoner og belastningsmål beholdes. Tempo- og wattmål tilpasses den nye idretten.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'Den opprinnelige økten fjernes fra disse treningskalenderne: $platforms.';
  }

  @override
  String get applySportChange => 'Planlegg erstatningsøkt';

  @override
  String get restoreWorkout => 'Gjenopprett økten';

  @override
  String get skipThisWorkout => 'Hoppe over denne økten?';

  @override
  String get previousWeek => 'Forrige uke';

  @override
  String get backToThisWeek => 'Tilbake til denne uken';

  @override
  String get thisWeek => 'Denne uken';

  @override
  String get nextWeek => 'Neste uke';

  @override
  String get today2 => 'I DAG';

  @override
  String get route => 'RUTE';

  @override
  String get feedback => 'Tilbakemelding';

  @override
  String get plannedWorkout => 'Planlagt økt';

  @override
  String get delete => 'Slett';

  @override
  String get chatAi => 'KI-chat';

  @override
  String get trainingLoad => 'Treningsbelastning';

  @override
  String get dayTrainingLoad2 => 'DAGLIG TRENINGSBELASTNING';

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
  String get timeInHrZones => 'Tid i pulssoner';

  @override
  String get route2 => 'Rute';

  @override
  String get start => 'Start';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return '$toUpperCase$substring-oppsummering';
  }

  @override
  String get chatWithAiAboutThis => 'Chat med KI om denne oppsummeringen';

  @override
  String get whyThisRecommendation => 'Hvorfor denne anbefalingen?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Forrige dag';

  @override
  String get nextDay => 'Neste dag';

  @override
  String get updating => 'Oppdaterer';

  @override
  String get resting => 'I HVILE';

  @override
  String get noTimedReadings => 'Ingen tidfestede målinger';

  @override
  String get avg => 'SNITT';

  @override
  String get peak => 'TOPP';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return '$avgHeartRate bpm snitt';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Tidsvektet gjennomsnitt over registrerte perioder. Hull uten målinger er utelatt.';

  @override
  String get previousHeartRatePeriod => 'Forrige pulsperiode';

  @override
  String get nextHeartRatePeriod => 'Neste pulsperiode';

  @override
  String get avgHr => 'Snittpuls';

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
      'Ingen økt i denne perioden har et sammenlignbart før/etter-par.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Hver økt teller én gang; dette beskriver parene dine, det gir dem ikke poeng.';
  }

  @override
  String get workoutFinished => 'Økten ferdig?';

  @override
  String get yourWorkoutIsNotIn =>
      'Økten din er ikke i Fjelia ennå. Hvis den er ferdig, si når, så kan påminnelsen følge den faktiske slutten. Ellers vises den når klokken synkroniserer.';

  @override
  String get workoutFinished2 => 'Økten ferdig';

  @override
  String get theWorkoutMustStartAfter =>
      'Økten må starte etter målingen og slutte etter at den startet, ikke i fremtiden.';

  @override
  String daysDAvg(Object days) {
    return '$days D snitt';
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
  String get nextPeriod => 'Neste periode';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'HRV om natten gjenspeiler restitusjon. Sammenlign målingene dine med din egen baseline over tid.';

  @override
  String get moveThisWorkout => 'FLYTT DENNE ØKTEN';

  @override
  String get pickDate => 'Velg dato';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Flyttet fra $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'HRV rundt denne økten';

  @override
  String get measureAfterTraining => 'Mål etter trening';

  @override
  String get measureAgain => 'Mål på nytt';

  @override
  String get explainWithAi => 'Forklar med KI';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Før endte $preGap før start.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length ytterligere måling(er) etter denne økten beholdes som ekstra observasjoner.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'Ingen HRV-måling registrert rundt denne økten.';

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
      'En beskrivelse av dette paret, ikke en score for økten.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Ikke nok sammenlignbare økter ennå, $eligible av $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Ikke nok sammenlignbare økter ennå ($eligible av $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Dine $eligible lignende økter · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Midtre halvdel $q1Ms til $q3Ms ms · median $medianMs ms · denne økten $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'lett';

  @override
  String get allOut => 'Maks innsats';

  @override
  String workoutProfileDescription(Object description) {
    return 'Øktprofil: $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'Ingen aktiviteter i denne perioden';

  @override
  String get enableHeatAcclimationInTraining =>
      'Slå på varmetilvenning i treningsinnstillingene.';

  @override
  String get noElevationThisWeek => 'Ingen høydemeter denne uken';

  @override
  String get noActivitiesSynced => 'Ingen aktiviteter synkronisert';

  @override
  String get noHrZoneData => 'Ingen pulssonedata';

  @override
  String get easyJogGetHrElevated => 'Rolig jogg – få pulsen opp, løse bein';

  @override
  String get fastestSustainablePaceLikeA =>
      'Raskeste holdbare tempo – som et 30-min-løp';

  @override
  String get walkCardiacRecovery => 'Gange – hjerterestitusjon';

  @override
  String get selectTheTtActivityFirst => 'Velg TT-aktiviteten først.';

  @override
  String get calculating => 'Beregner …';

  @override
  String get calculateLt2 => 'Beregn LT2';

  @override
  String get enterFtpBetween30And => 'Skriv inn en FTP mellom 30 og 1000 W.';

  @override
  String get aerobicThreshold => 'Aerob terskel';

  @override
  String get functionalThresholdPower => 'Funksjonell terskeleffekt';

  @override
  String get estimated => 'Estimert';

  @override
  String get afterWarmingUpRunFive =>
      'Etter oppvarming løper du fem minutter med den raskeste innsatsen du kan holde. Registrer løpet med fart- eller distansedata.';

  @override
  String get recordAtLeast40Minutes =>
      'Registrer minst 40 minutter jevn løping med konstant innsats. Testen sammenligner pulsen i hver halvdel for å anslå aerob drift.';

  @override
  String get theFastestFiveMinuteWindow =>
      'Det raskeste fem-minuttersvinduet gir VO2max-tempoet ditt.';

  @override
  String get noResultYet => 'Ingen resultat ennå';

  @override
  String get calculateVo2maxPace => 'Beregn VO2max-tempo';

  @override
  String get calculateLt1 => 'Beregn LT1';

  @override
  String get loading2 => 'Laster';

  @override
  String get unavailable => 'Utilgjengelig';

  @override
  String get noTrainingHistory => 'Ingen treningshistorikk';

  @override
  String get fitnessCtl => 'Form (CTL)';

  @override
  String get fatigueAtl => 'Tretthet (ATL)';

  @override
  String get formTsb => 'Dagsform (TSB)';

  @override
  String get noHistory => 'Ingen historikk';

  @override
  String get fresh => 'Uthvilt';

  @override
  String get optimal => 'Optimal';

  @override
  String get neutral => 'Nøytral';

  @override
  String get tired => 'Sliten';

  @override
  String get veryFatigued => 'Svært sliten';

  @override
  String get garminRunningVo2max => 'Garmin VO2max løping';

  @override
  String get garminCyclingVo2max => 'Garmin VO2max sykling';

  @override
  String get aerobicThreshold2 => 'Aerob terskel';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Drift $drift % · $at';
  }

  @override
  String get activityHours => 'Aktivitetstimer';

  @override
  String get activityKm => 'Aktivitets-km';

  @override
  String get tap5MinuteMaxTest => 'Trykk · 5-min maksimaltest';

  @override
  String get setFtpToCalculatePower => 'Angi FTP for å beregne effektsoner';

  @override
  String get cyclingPowerZones2 => 'Effektsoner i sykling';

  @override
  String get setFtpToCalculatePower2 => 'Angi FTP for å beregne effektsoner.';

  @override
  String get endurance => 'Utholdenhet';

  @override
  String get threshold => 'Terskel';

  @override
  String get anaerobic => 'Anaerob';

  @override
  String get whatExplainsThisRise => 'Hva forklarer denne økningen?';

  @override
  String get whatExplainsThisDrop => 'Hva forklarer dette fallet';

  @override
  String get whatExplainsThisRise2 => 'Hva forklarer denne økningen';

  @override
  String get editsAreKeptInFjelia =>
      'Endringer beholdes i Fjelia som en lokal kopi for denne datoen. Økten hos Garmin endres ikke.';

  @override
  String get howDoIExecuteThis => 'Hvordan gjennomfører jeg denne økten?';

  @override
  String shareHealthContextWithName(Object name) {
    return 'Dele helsekontekst med $name?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Meldingen din og en helse-/treningssammenfatning sendes til denne sky-KI-leverandøren. Navn og GPS er utelatt fra den genererte sammenfatningen.';

  @override
  String get couldNotGetAReply =>
      'Fikk ikke svar. Sjekk KI-innstillingene dine og prøv igjen.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Spør om restitusjon, trening eller dagens plan.';

  @override
  String get noSyncYet => 'Ikke synkronisert ennå';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Siste synkronisering: $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Sesong: med kompromisser';

  @override
  String get seasonNeedsYourDecision => 'Sesong: trenger din avgjørelse';

  @override
  String get seasonCannotBeCombined => 'Sesong: kan ikke kombineres';

  @override
  String get seasonProvisional => 'Sesong: foreløpig';

  @override
  String get season => 'Sesong';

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
    return 'Ferdig · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Garmin-økt · $workout';
  }

  @override
  String get moveAnyway => 'Flytte likevel?';

  @override
  String get wattsNeedYourFtpSet =>
      'Watt krever din FTP: angi den under Belastning, Terskler.';

  @override
  String get mainTargetInWattsFrom =>
      'Hovedmål i watt fra din FTP, puls som veiledning.';

  @override
  String get mainTargetHeartRateWatts =>
      'Hovedmål puls; watt er ikke angitt på klokken.';

  @override
  String get taperPhase => 'Nedtrappingsfase';

  @override
  String get recoverySession => 'Restitusjonsøkt';

  @override
  String get closeToYourEvent => 'Nær arrangementet ditt';

  @override
  String get noWorkoutStructureAvailable => 'Ingen øktstruktur tilgjengelig.';

  @override
  String get aerobic => 'Aerob';

  @override
  String get pushAgainToUpdateYour =>
      'Send på nytt for å oppdatere klokkekalenderen din.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Økt sendt til $label';
  }

  @override
  String get updating2 => 'Oppdaterer …';

  @override
  String pushToLabel(Object label) {
    return 'Send til $label';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Del øvelsesliste for $label';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Del økt for $label';
  }

  @override
  String get whyNothingIsAddedTo =>
      'Hvorfor? Ingenting legges til for å fylle det ut.';

  @override
  String get workout => 'Økt';

  @override
  String get recordedActivityLinkedToThis =>
      'Registrert aktivitet knyttet til denne økten';

  @override
  String get matchedToTheRecordedWorkout =>
      'Koblet til starten på den registrerte økten';

  @override
  String get matchedByWorkoutNameSport =>
      'Koblet etter øktnavn, idrett og dato';

  @override
  String get matchedBySportDateAnd => 'Koblet etter idrett, dato og varighet';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plan $plannedMinutes min';
  }

  @override
  String get maxHr => 'Makspuls';

  @override
  String get trainingLoad2 => 'Treningsbelastning';

  @override
  String get active => 'Aktiv';

  @override
  String get avgPace => 'Snitt-tempo';

  @override
  String get avgSpeed => 'Snittfart';

  @override
  String get avgPower => 'Snitteffekt';

  @override
  String get elevation2 => 'Høydemeter';

  @override
  String get altitude => 'Høyde';

  @override
  String get explainMyHrvBeforeAnd =>
      'Forklar HRV-en min før og etter denne økten. Hva er sammenlignbart, hva er det ikke, og hva er fortsatt ukjent?';

  @override
  String get deleteActivity => 'Slette aktiviteten?';

  @override
  String get removeThisActivityFromThe =>
      'Slette denne aktiviteten? Den forblir slettet, også når enhetene dine synkroniserer igjen. Du kan gjenopprette den i Innstillinger under Nylig slettet.';

  @override
  String get howDidThisSessionGo =>
      'Hvordan gikk denne økten, og hva betyr den for de neste dagene mine?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Nåværende $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings => 'Sett opp i treningsinnstillingene';

  @override
  String get couldNotLoadHeatData =>
      'Kunne ikke laste varmedata – trykk for detaljer';

  @override
  String get loadingHeatHistory => 'Laster varmehistorikk …';

  @override
  String get noHeatDataYet => 'Ingen varmedata ennå';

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
      'Mål utilgjengelig – synkroniser treningshistorikken';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'Økten kvalifiserte for varmeopphopning.';

  @override
  String get workoutDidNotAddHeat => 'Økten ga ikke varmeopphopning.';

  @override
  String get performanceTime => 'Prestasjon / Tid';

  @override
  String get performanceDistance => 'Prestasjon / Distanse';

  @override
  String get noRecordedRoute => 'Ingen registrert rute';

  @override
  String get zoomIn => 'Zoom inn';

  @override
  String get zoomOut => 'Zoom ut';

  @override
  String get fitRoute => 'Tilpass rute';

  @override
  String get fullscreenMap => 'Kart i fullskjerm';

  @override
  String get openstreetmapContributors2 => 'OpenStreetMap-bidragsytere';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence er ikke tilgjengelig. Viser en oppsummering uten KI.';

  @override
  String get generateAiBriefing => 'Generere KI-oppsummering?';

  @override
  String get retryAiBriefing => 'Prøv KI-oppsummering igjen';

  @override
  String get generateBriefing => 'Generer oppsummering';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Diskuter denne oppsummeringen med meg og foreslå den beste neste handlingen.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return 'Hvorfor denne anbefalingen? Hvilke av tallene mine og hvilke hull i dataene førte til den, og hva ville endret den?\n\n$text';
  }

  @override
  String get avg2 => 'Snitt';

  @override
  String get peak2 => 'Topp';

  @override
  String get notEnoughContinuousReadingsFor =>
      'Ikke nok sammenhengende målinger til et gjennomsnitt.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Registrert dekning: $inHours t $inMinutes min · tidsvektet gjennomsnitt';
  }

  @override
  String get lying => 'Liggende';

  @override
  String get noHrvReadingsInThis => 'Ingen HRV-målinger i denne perioden';

  @override
  String get overnightHrvComesFromYour =>
      'HRV om natten kommer fra klokken din, spotmålinger fra Polar H10 (RMSSD). Metodene er forskjellige: sammenlign trender, ikke enkeltverdier.';

  @override
  String get noReadings => 'Ingen målinger';

  @override
  String get whenDidTheWorkoutStart => 'Når startet økten?';

  @override
  String get whenDidItEnd => 'Når sluttet den?';

  @override
  String get last3Months => 'Siste 3 måneder';

  @override
  String get lastYear => 'Siste år';

  @override
  String lastDaysDays(Object days) {
    return 'Siste $days dager';
  }

  @override
  String get monthView => 'Månedsvisning';

  @override
  String get syncing => 'Synkroniserer';

  @override
  String get trendUnavailable => 'Trend utilgjengelig';

  @override
  String get stable => 'Stabil';

  @override
  String get increasing => 'Økende';

  @override
  String get decreasing => 'Synkende';

  @override
  String get unclear => 'Uklart';

  @override
  String get notComparable => 'Ikke sammenlignbar';

  @override
  String get waitingForAfter => 'Venter på etter';

  @override
  String get afterOnly => 'Bare etter';

  @override
  String get waitingForTheActualWorkout =>
      'Venter på det faktiske slutten av økten.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Påminnelse rundt $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'Påminnelsen er klar. Mål når du er klar.';

  @override
  String get thisReminderIsNoLonger =>
      'Denne påminnelsen er ikke lenger aktuell. Åpne økten for å se målingene dine.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Før $fixed millisekunder. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'Etter $fixed millisekunder';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Endring $deltaMs millisekunder, $deltaPercent prosent.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'Ingen måling før trening registrert.';

  @override
  String get notMeasuredYet => 'Ikke målt ennå';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Utelatt fra sammenligningen: $excludedTotal økter ($c).';
  }

  @override
  String get notFromThisWorkout => 'Ikke fra denne økten';

  @override
  String get useAsBefore => 'Bruk som før';

  @override
  String get useAsAfter => 'Bruk som etter';

  @override
  String get beforeNotMeasured => 'Før · ikke målt';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Før · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Økt · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'Etter · ikke målt ennå';

  @override
  String afterTolocal(Object toLocal) {
    return 'Etter · $toLocal';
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
    return 'Dine lignende økter ($eligible, $toLocal–$toLocal2): median $medianMs ms, midtre halvdel $q1Ms til $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => 'Hvor hardt føltes det? (RPE)';

  @override
  String get loadMetric => 'Belastning';

  @override
  String get clearAction => 'Tøm';

  @override
  String get routeFinish => 'Mål';

  @override
  String get month2 => 'MÅNED';

  @override
  String get week2 => 'UKE';

  @override
  String get quarter => 'KVARTAL';

  @override
  String get year => 'ÅR';

  @override
  String get easy3 => 'LETT';

  @override
  String get mod => 'MOD.';

  @override
  String get hard => 'HARDT';

  @override
  String get protocol => 'PROTOKOLL';

  @override
  String get calculate => 'BEREGN';

  @override
  String get warmUp => 'OPPVARMING';

  @override
  String get coolDown => 'NEDKJØLING';

  @override
  String get ftpCycling => 'FTP sykling';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'DENNE UKEN · SÅ LANGT';

  @override
  String get duration2 => 'VARIGHET';

  @override
  String get distance2 => 'DISTANSE';

  @override
  String get sport2 => 'IDRETT';

  @override
  String get repeatSets => 'REPETISJONSSETT';

  @override
  String get aboutThisWorkout => 'OM DENNE ØKTEN';

  @override
  String get workoutStructure => 'ØKTSTRUKTUR';

  @override
  String get health2 => 'HELSE';

  @override
  String get high2 => 'HØY';

  @override
  String get elevated => 'FORHØYET';

  @override
  String get normal => 'NORMAL';

  @override
  String get tomorrow => 'I MORGEN';

  @override
  String get skipped2 => 'HOPPET OVER';

  @override
  String get weeklyPlan => 'UKEPLAN';

  @override
  String get activityLog3 => 'AKTIVITETSLOGG';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'HOPPET OVER · $toUpperCase';
  }

  @override
  String get primaryZone => 'HOVEDSONE';

  @override
  String get coachingCues => 'TRENINGSTIPS';

  @override
  String get targets => 'MÅL';

  @override
  String get adaptation => 'TILPASNING';

  @override
  String get done2 => 'FERDIG';

  @override
  String get notRecorded2 => 'IKKE REGISTRERT';

  @override
  String get planned => 'PLANLAGT';

  @override
  String get extra => 'EKSTRA';

  @override
  String get optimal2 => 'OPTIMAL';

  @override
  String get qualified => 'KVALIFISERT';

  @override
  String get temp => 'TEMP.';

  @override
  String get humidity2 => 'LUFTFUKTIGHET';

  @override
  String get pressure => 'LUFTTRYKK';

  @override
  String get wetBulb => 'VÅT TEMP.';

  @override
  String get paceMinKm => 'Tempo (min/km)';

  @override
  String get speedKmH => 'Fart (km/t)';

  @override
  String get elevationM => 'Høyde (m)';

  @override
  String get powerW => 'EFFEKT (W)';

  @override
  String get performanceTime2 => 'PRESTASJON / TID';

  @override
  String get performanceDistance2 => 'PRESTASJON / DISTANSE';

  @override
  String get load2 => 'BELASTNING';

  @override
  String get day2 => 'DAG';

  @override
  String get allTime => 'TOTALT';

  @override
  String get hrvAroundThisWorkout2 => 'HRV rundt denne økten. ';

  @override
  String get lowReserve => 'LAV RESERVE';

  @override
  String get goodReserve => 'GOD RESERVE';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Siste måling kl. $toLocal';
  }

  @override
  String get weeklyAvg => 'UKESNITT';

  @override
  String get monthlyAvg => 'MÅNEDSSNITT';

  @override
  String get systolic2 => 'SYSTOLISK';

  @override
  String get diastolic2 => 'DIASTOLISK';

  @override
  String get hourlyVariation => 'TIMEVARIASJON';

  @override
  String get dailyVariation => 'DØGNVARIASJON';

  @override
  String get sys2 => 'SYS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'BLUETOOTH-ENHETER';

  @override
  String get accountsServices => 'KONTOER OG TJENESTER';

  @override
  String get flowLoginOptional => 'FLOW-PÅLOGGING (VALGFRITT)';

  @override
  String get polarFlowLogin => 'POLAR FLOW-PÅLOGGING';

  @override
  String get raceGoal => 'LØPSMÅL';

  @override
  String get experienceLevel => 'ERFARINGSNIVÅ';

  @override
  String get weeklySchedule2 => 'UKEPLAN';

  @override
  String get sessionsPerDay2 => 'ØKTER PER DAG';

  @override
  String get aboutYou => 'OM DEG';

  @override
  String get yourActivities2 => 'DINE AKTIVITETER';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Siste måling kl. $timestamp';
  }

  @override
  String get poorSleep => 'DÅRLIG SØVN';

  @override
  String get fairSleep => 'MIDDELS SØVN';

  @override
  String get goodSleep => 'GOD SØVN';

  @override
  String get hoursOfSleep => 'TIMER SØVN';

  @override
  String get sleepNeeded => 'NØDVENDIG SØVN';

  @override
  String get deepSleep => 'DYP SØVN';

  @override
  String get sleepRem => 'REM-SØVN';

  @override
  String get sleepEfficiency => 'EFFEKTIVITET';

  @override
  String get sleepFellAsleep => 'SOVNET';

  @override
  String get sleepWokeUp => 'VÅKNET';

  @override
  String get exercises2 => 'ØVELSER';

  @override
  String get strengthSummary => 'STYRKEOPPSUMMERING';

  @override
  String get strengthDraft => 'STYRKE · UTKAST';

  @override
  String get strengthFinishedWithGaps => 'STYRKE · FULLFØRT MED HULL';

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
    return 'Data: $source · Oppdatert $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'NÅ';

  @override
  String get awake => 'VÅKEN';

  @override
  String get light => 'LETT';

  @override
  String get deep2 => 'DYP';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'HTTP-klienter';

  @override
  String get gpsLocation => 'GPS-posisjon';

  @override
  String get hdlCholesterol => 'HDL-kolesterol';

  @override
  String get ldlCholesterol => 'LDL-kolesterol';

  @override
  String get raceName => 'LØPSNAVN';

  @override
  String get mtb => 'MTB';

  @override
  String get distanceKm => 'Distanse (km)';

  @override
  String get priority => 'PRIORITET';

  @override
  String get elevationGainM => 'Stigning (m)';

  @override
  String get targetTime => 'MÅLTID';

  @override
  String get raceDate => 'LØPSDATO';

  @override
  String get participation => 'DELTAKELSE';

  @override
  String get whatIWantFromIt => 'HVA JEG VIL HA UT AV DET';

  @override
  String periodTimeline(Object period) {
    return '$period · FORLØP';
  }

  @override
  String get tabPlan => 'PLAN';

  @override
  String get tabLoad => 'LOAD';

  @override
  String get tabCoach => 'TRENER';

  @override
  String get hrDriftTestLt1 => 'PULSDRIFTTEST – LT1';

  @override
  String get asSentByGarmin => 'SLIK GARMIN SENDTE DET';

  @override
  String get noData2 => 'INGEN DATA';

  @override
  String get noTarget => 'INGEN MÅL';

  @override
  String get noHeatLoad => 'INGEN VARMEBELASTNING';

  @override
  String get hrBpm => 'Puls (bpm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'KI-oppsummering utilgjengelig. Viser en oppsummering uten KI.';

  @override
  String get uvIndex2 => 'UV-INDEKS';

  @override
  String get aiBriefing => 'KI-oppsummering';

  @override
  String get uiFrameworkByGoogle => 'UI-rammeverk fra Google';

  @override
  String get unableToLoadData => 'Kunne ikke laste data';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Restitusjon $recovery / 100. Søvn $sleep / 100. Dagens treningsbelastning er $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Morgenoppsummering';

  @override
  String get lunchBriefing => 'Lunsjoppsummering';

  @override
  String get afternoonBriefing => 'Ettermiddagsoppsummering';

  @override
  String get eveningBriefing => 'Kveldsoppsummering';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence klarte ikke å gi et brukbart svar: den gjentok seg selv eller dataene dine. Omformuler spørsmålet, eller velg en annen KI-leverandør i innstillingene.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence kunne ikke svare. Prøv igjen.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence er ikke tilgjengelig på denne enheten.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence avviste språket i forespørselen. Prøv et kort spørsmål på engelsk. Sjekk også språkinnstillingene for iPhone og Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence klarte ikke å behandle forespørselen. Prøv et kortere spørsmål.';

  @override
  String get messageTooLongForApple =>
      'Denne meldingen er for lang for Apple Intelligence. Kort den ned og send på nytt.';

  @override
  String get vo2maxRunning => 'VO₂max løping';

  @override
  String get vo2maxCycling => 'VO₂max sykling';

  @override
  String get vo2maxPaceLabel => 'VO₂max-tempo';

  @override
  String get lt1Threshold => 'LT1-terskel';

  @override
  String get lt2Threshold => 'LT2-terskel';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value t forrige uke';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km forrige uke';
  }

  @override
  String get thirtyMinuteTimeTrial => '30-minutters tidtrening';

  @override
  String thirtyMinTtDate(Object date) {
    return '30-min TT · $date';
  }

  @override
  String get yesterday2 => 'I GÅR';

  @override
  String get briefHeadGreen => 'Du er godt restituert.';

  @override
  String get briefHeadYellow => 'Du er litt belastet.';

  @override
  String get briefHeadRed => 'Du er tydelig belastet.';

  @override
  String briefMain(Object reasons) {
    return 'Hovedgrunner: $reasons.';
  }

  @override
  String get briefAllClear => 'Ingen av verdiene dine viser et varselsignal.';

  @override
  String get briefAdviceGreen => 'Tren som planlagt.';

  @override
  String get briefAdviceYellow =>
      'Behold planen, men legg ikke på ekstra intensitet.';

  @override
  String get briefAdviceRed =>
      'Restitusjon først: ta en rolig dag eller hvile.';

  @override
  String get briefProposalShorter =>
      'Fjelia foreslår å gjøre dagens økter kortere og lettere; se på forslaget.';

  @override
  String get briefProposalRest =>
      'Fjelia foreslår å droppe en økt i dag; se på forslaget.';

  @override
  String get briefProposalReplan =>
      'Fjelia foreslår å bygge treningsplanen din på nytt; se på forslaget.';

  @override
  String get briefReasonHrvLow => 'lav søvn-HRV';

  @override
  String get briefReasonHrvHigh => 'høy søvn-HRV';

  @override
  String get briefReasonRhrUp => 'forhøyet hvilepuls';

  @override
  String get briefReasonRhrDown => 'lav hvilepuls';

  @override
  String get briefReasonSleepShort => 'for lite søvn';

  @override
  String get briefReasonSleepGood => 'søvnbehovet er dekket';

  @override
  String get briefReasonEnergyLow => 'lite energi';

  @override
  String get briefReasonEnergyHigh => 'god energi';

  @override
  String get briefReasonStressHigh => 'høyt stressnivå';

  @override
  String get briefReasonRespHigh => 'forhøyet respirasjonsfrekvens';

  @override
  String get briefReasonSpo2Low => 'lavt oksygen i blodet';

  @override
  String get briefReasonSkinTempOff => 'uvanlig hudtemperatur';

  @override
  String get briefReasonFormTired => 'opphopet treningstretthet';

  @override
  String get briefReasonFormVeryTired => 'svært høy treningstretthet';

  @override
  String get briefReasonFormFresh => 'uthvilt og opplagt';

  @override
  String get briefTrainingHrvUp =>
      'HRV-en din økte etter treningen, et godt tegn.';

  @override
  String get briefTrainingHrvDown =>
      'HRV-en din falt etter treningen, et mindre godt tegn.';

  @override
  String get reminderNeedsNotifications =>
      'Påminnelsen trenger varsler. Tillat dem for Fjelia i systeminnstillingene, og slå den på igjen.';

  @override
  String get whatDidYouHave => 'Hva fikk du i deg?';

  @override
  String get intakeSomething => 'Jeg fikk i meg noe';

  @override
  String get intakeNothing => 'Ingenting';

  @override
  String get totalIntake => 'Totalt inntak';

  @override
  String get carbsLabel => 'Karbohydrater';

  @override
  String get fluidLabel => 'Væske';

  @override
  String get sodiumLabel => 'Natrium';

  @override
  String get caffeineLabel => 'Koffein';

  @override
  String get detailsOptional => 'Detaljer (valgfritt)';

  @override
  String atMinute(Object minute) {
    return 'minutt $minute';
  }

  @override
  String get nothingAddedYet =>
      'Ingenting lagt til ennå. Legg til hva du spiste eller drakk, eller velg «Ingenting».';

  @override
  String get followFocusWeek => 'Hva bør jeg fokusere på denne uken?';

  @override
  String get followRecoveryTrend => 'Hvordan utvikler restitusjonen min seg?';

  @override
  String get followLoadTooHigh => 'Er treningsbelastningen min for høy?';

  @override
  String get followImproveSleep => 'Hva ville forbedret søvnen min?';

  @override
  String get followIntervalsFeel => 'Hvordan bør intervallene kjennes?';

  @override
  String get followTiredToday => 'Hva om jeg er trett i dag?';

  @override
  String get followEatBefore => 'Hva bør jeg spise før?';

  @override
  String get followAdjustToday => 'Bør jeg justere den i dag?';

  @override
  String get followNextDays => 'Hva betyr det for de neste dagene mine?';

  @override
  String get followCompareSimilar =>
      'Hvordan er det sammenlignet med lignende økter?';

  @override
  String get followRecover => 'Hva bør jeg gjøre for å restituere?';

  @override
  String get followIntensityRight => 'Var intensiteten riktig?';

  @override
  String get statusPlanned => 'Planlagt';

  @override
  String get statusAdapted => 'Tilpasset';

  @override
  String get statusCompleted => 'Fullført';

  @override
  String get statusRest => 'Hvile';

  @override
  String loadValue(Object value) {
    return 'Belastning $value';
  }

  @override
  String get actIntensityEasy => 'Dette var en rolig aerob økt.';

  @override
  String get actIntensityModerate => 'Dette var en moderat økt.';

  @override
  String get actIntensityHard => 'Dette var en hard økt.';

  @override
  String get actIntensityUnknown => 'Økten er registrert.';

  @override
  String get actLenLonger => 'Den var lengre enn lignende økter.';

  @override
  String get actLenShorter => 'Den var kortere enn lignende økter.';

  @override
  String get actLoadHigher => 'Belastningen var høyere enn vanlig.';

  @override
  String get actLoadLower => 'Belastningen var lavere enn vanlig.';

  @override
  String get actLoadSame => 'Belastningen var omtrent som vanlig.';

  @override
  String get actHrLower =>
      'Pulsen din var lavere enn vanlig, det føltes lettere.';

  @override
  String get actHrHigher =>
      'Pulsen din var høyere enn vanlig, det føltes hardere.';

  @override
  String get actAdviceUnknown =>
      'Planlegg de neste dagene etter hvordan du føler deg.';

  @override
  String briefOutlookRest(Object days) {
    return 'Med omtrent $days rolige dager er formen din tilbake i optimalt område.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'Først $first ($firstWhen), deretter $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'Først $first, deretter $second, helst med noen timers mellomrom.';
  }

  @override
  String get briefOutlookLongRest =>
      'Formen din trenger mer enn noen få rolige dager for å komme seg.';

  @override
  String get briefOutlookPlanTired =>
      'Hvis du følger planen, holder formen din seg lav de neste dagene.';

  @override
  String get localQwen => 'Qwen3.5 · lokal';

  @override
  String get localModelDescription =>
      'Valgfri Qwen3.5, 4-bits MLX. Last ned én gang, og bruk chat og oppsummeringer på denne enheten uten API-nøkkel. Helsedataene dine blir på denne enheten.';

  @override
  String localModelSizeMb(Object megabytes) {
    return '$megabytes MB nedlasting · ekstra minne er nødvendig under bruk.';
  }

  @override
  String get localModelDownload => 'Last ned modell';

  @override
  String get localModelResumeDownload => 'Fortsett nedlasting';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total MB';
  }

  @override
  String get localModelInstalled => 'Lastet ned · tilgjengelig uten nett';

  @override
  String get localModelRemove => 'Slett modell';

  @override
  String get localModelUnsupported =>
      'Denne MLX-modellen krever en iPhone med iOS 17 eller nyere og en A14-brikke eller nyere. Eldre enheter støttes ikke.';

  @override
  String get localModelMemoryUnsupported =>
      'Denne enheten har ikke nok minne til å kjøre den lokale modellen.';

  @override
  String get localModelDownloadFailed =>
      'Nedlastingen mislyktes. Prøv igjen; fullstendige filer beholdes.';

  @override
  String get localModelDownloadFirst =>
      'Last først ned Qwen under Innstillinger → KI og mer.';

  @override
  String get localModelContextTooLong =>
      'Denne samtalen er for lang for den lokale modellen. Start en ny chat eller forkort spørsmålet.';

  @override
  String get localModelBusy =>
      'Den lokale modellen svarer på en annen forespørsel. Prøv igjen om litt.';

  @override
  String get localModelInterrupted =>
      'Lokal generering ble avbrutt. Hold Fjelia åpen og prøv igjen.';

  @override
  String get localModelCouldNotAnswer =>
      'Den lokale modellen kunne ikke svare. Sjekk modellen under Innstillinger → KI og mer, og prøv igjen.';

  @override
  String get localModelBriefingUnavailable =>
      'Lokal KI-oppsummering er utilgjengelig. Viser appens oppsummering.';

  @override
  String get localModelInfo => 'Modelldetaljer og lisens';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Krever minst $gigabytes GB arbeidsminne.';
  }

  @override
  String get localModelIPhone18 => '4B er tilgjengelig på iPhone 18 og nyere.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Det er planlagt $count treningsøkter i dag.',
      one: 'Det er planlagt 1 treningsøkt i dag.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'Modellens svar motsier dataene. Her er Fjelias oppsummering:';

  @override
  String get coachSevenDayAverage => '7-dagers gjennomsnitt';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Søvnbehov: $need t; underskudd: $shortfall t.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Nåværende form (TSB): $value poeng.';
  }

  @override
  String get aiOnboardingStep => 'Trinn 2 av 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nPå din måte.';

  @override
  String get aiOnboardingSubtitle =>
      'Gjør helsedataene dine til nyttige råd for trening og restitusjon.';

  @override
  String get aiOnboardingChoose => 'SETT OPP FJELIAAI';

  @override
  String get aiOnboardingFreeDetail => 'Gratis · Ingen KI-konto nødvendig';

  @override
  String get aiOnboardingFreeBody => 'KI i skyen for trening og restitusjon.';

  @override
  String get aiOnboardingRecommended => 'Anbefalt';

  @override
  String get aiOnboardingOnDevice => 'På enheten din';

  @override
  String get aiOnboardingLocalBody =>
      'KI-forespørslene dine blir på denne enheten.';

  @override
  String get aiOnboardingUnavailable => 'Ikke tilgjengelig nå';

  @override
  String get aiOnboardingMore => 'Flere KI-modeller';

  @override
  String get aiOnboardingMoreBody => 'Lokal Qwen eller din egen skyleverandør';

  @override
  String get aiOnboardingConsent =>
      'Forespørsler til skyen krever din bekreftelse.';

  @override
  String get aiOnboardingError =>
      'KI-valget ditt kunne ikke lagres eller lastes inn. Prøv igjen.';

  @override
  String get aiOnboardingWithout => 'Fortsett uten KI';

  @override
  String get aiOnboardingConfigure => 'Konfigurer modell';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Fortsett med $provider';
  }

  @override
  String get aiOnboardingChangeLater =>
      'Du kan endre dette når som helst i innstillingene.';

  @override
  String get creditsAndLicenses => 'Lisenser og takk';

  @override
  String get bioAgeActivity => 'Aktivitet';

  @override
  String get bioAgeActivityBasis => 'Aktivitetsdata · siste 7 dager';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes minutter utholdenhet (klokke og aktiviteter)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes gangminutter beregnet fra skritt';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Data for $days av 7 dager';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Antakelse: 100 skritt ≈ 1 gangminutt. Daglige skrittall viser verken tempo eller intensitet. Rapporterte minutter prioriteres hver dag; skrittene samme dag telles ikke i tillegg.';

  @override
  String get bioAgeActivityIncomplete =>
      'Aktivitetsdata mangler. Aktivitetens bidrag i år beregnes først når alle 7 dager har data.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'Aktiviteten inkluderer anslått gangtid.';

  @override
  String get bioAgeActivityUnknownLabel => 'Aktivitetsdata er ufullstendige';

  @override
  String get mixTitle => 'Bland en drikke';

  @override
  String get mixMyBottle => 'Bland flasken min';

  @override
  String get mixRecipes => 'Oppskrifter';

  @override
  String get mixIngredients => 'Ingredienser';

  @override
  String get mixAddIngredient => 'Legg til ingrediens';

  @override
  String get mixBottle => 'Flaske';

  @override
  String get mixFilledWithWater => 'fylt opp med vann';

  @override
  String mixPerBottle(String ml) {
    return 'per $ml ml flaske';
  }

  @override
  String get mixStrength => 'Konsentrasjon';

  @override
  String get mixRatio => 'Glukose : fruktose';

  @override
  String get mixGlucose => 'Glukose';

  @override
  String get mixFructose => 'Fruktose';

  @override
  String get mixGlucoseOnly => 'Bare glukose';

  @override
  String get mixGentle => 'Skånsom for magen – opptil 8 %.';

  @override
  String get mixStrong => 'Konsentrert – bare med trent mage.';

  @override
  String get mixTooStrong => 'Svært konsentrert – tilsett vann.';

  @override
  String get mixNoFructoseHint =>
      'Bare glukose: over omtrent 60 g karbohydrat i timen bør du tilsette fruktose (sukker) – omtrent 2:1 tas bedre opp.';

  @override
  String get mixFructoseHeavyHint =>
      'Mer fruktose enn glukose kan gi mageproblemer – tilsett maltodekstrin eller druesukker.';

  @override
  String get mixSpoonNote =>
      'Skjeer er ulike. Vei skjeen din én gang, eller bruk gram for nøyaktige verdier.';

  @override
  String get mixTooMuchLiquid =>
      'Juice og cola alene er mer enn flasken rommer – gjør flasken større.';

  @override
  String get mixAddToIntake => 'Legg til inntak';

  @override
  String get mixUseAsBottle => 'Bruk som flasken min';

  @override
  String get mixDefaultName => 'Drikkeblanding';

  @override
  String get mixEmpty => 'Velg en oppskrift eller legg til en ingrediens.';

  @override
  String get mixRemove => 'Fjern';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Lagret som flasken din: $carbs g karbohydrat per $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodekstrin';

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
  String get mixAppleJuice => 'Eplejuice';

  @override
  String get mixCola => 'Cola';

  @override
  String get unitTspLevel => 'struket ts';

  @override
  String get unitTspHeaped => 'toppet ts';

  @override
  String get unitTbspLevel => 'struket ss';

  @override
  String get unitTbspHeaped => 'toppet ss';

  @override
  String get unitPinch => 'klype';

  @override
  String get unitTsp => 'ts';

  @override
  String get unitTbsp => 'ss';

  @override
  String get mixRecipeMaltoSugar => 'Malto + sukker 2:1';

  @override
  String get mixRecipeJuice => 'Juice med vann';

  @override
  String get mixRecipeJuicePlus => 'Juice med vann + malto';

  @override
  String get mixRecipeCola => 'Cola med vann';

  @override
  String get missedWorkoutTitle => 'Fortsatt på planen i dag';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. Fortsatt i dag, flytte eller hoppe over?';
  }

  @override
  String get stillToday => 'Fortsatt i dag';

  @override
  String get moveWorkoutAction => 'Flytt…';

  @override
  String get missedWorkoutChannel => 'Glemte økter';

  @override
  String get missedWorkoutChannelDescription =>
      'Kveldspåminnelse om planlagte økter som fortsatt er åpne';

  @override
  String get missedWorkoutReminder => 'Påminnelse om glemt økt';

  @override
  String get missedWorkoutReminderSubtitle =>
      'Om kvelden, hvis en planlagt økt fortsatt er åpen';

  @override
  String get moveWithinDays => 'Flytt innen';

  @override
  String daysN(int count) {
    return '$count dager';
  }

  @override
  String get notificationsAreOff =>
      'Varsler er av for Fjelia. Tillat dem for å få denne påminnelsen.';

  @override
  String get openNotificationSettings => 'Åpne varslingsinnstillinger';

  @override
  String get allowNotifications => 'Tillat varsler';

  @override
  String get openWorkoutToday => 'Fortsatt åpent i dag';

  @override
  String get checkingForWorkout => 'Ser etter økten din…';

  @override
  String get alreadyDone => 'Allerede gjort ✓';

  @override
  String get alreadyDoneBody =>
      'Økten din er registrert. Ingenting igjen i dag.';

  @override
  String get dropIt => 'Dropp den';

  @override
  String askCoachSends(String provider) {
    return 'Sender treningsoversikten din til $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI tenker…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI kunne ikke svare. Forslaget over gjelder fortsatt.';

  @override
  String get whySkip => 'Hvorfor hoppe over?';

  @override
  String get skipReasonIllness => 'Sykdom';

  @override
  String get skipReasonInjury => 'Skade eller smerte';

  @override
  String get skipReasonFatigue => 'Slitenhet';

  @override
  String get skipReasonNoTime => 'Ikke tid';

  @override
  String get skipReasonTravel => 'Reise';

  @override
  String get skipReasonConditions => 'Forhold';

  @override
  String get skipReasonMyChoice => 'Mitt valg';

  @override
  String get onbReminderTitle => 'Hold kursen';

  @override
  String get onbReminderSubtitle =>
      'Er en planlagt økt fortsatt åpen om kvelden, minner Fjelia deg på det én gang, så du fortsatt kan ta den, flytte den eller hoppe over.';

  @override
  String get onbExampleWorkout => 'Rolig løpetur (45 min)';

  @override
  String get onbReminderToggle => 'Påminnelse om kvelden';

  @override
  String get onbReminderTime => 'Minn meg på kl.';

  @override
  String get onbReminderFootnote =>
      'Du kan endre dette når som helst under Innstillinger → Trening.';

  @override
  String get nowLabel => 'nå';

  @override
  String get coachSuggests => 'FjeliaAI foreslår';

  @override
  String get suggestionLabel => 'Forslag';

  @override
  String get askCoachShort => 'Spør FjeliaAI';

  @override
  String get otherDay => 'Annen dag';

  @override
  String get skipEllipsis => 'Hopp over…';

  @override
  String get pickADay => 'Trykk på en dag over';

  @override
  String get dayDoesNotFit => 'Den dagen passer ikke i planen.';

  @override
  String get planUpdated => 'Planen er oppdatert';

  @override
  String get missedTodayTag => 'glemt i dag';

  @override
  String summaryMove(String day) {
    return 'Flytt den til $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Flytt den til $day, innendørs – det er meldt regn.';
  }

  @override
  String get summaryDropEasy =>
      'Dropp den – en rolig økt er ikke verdt å ta igjen.';

  @override
  String summaryDropNoDay(int days) {
    return 'Dropp den – ingen dag passer de neste $days dagene.';
  }

  @override
  String get tagIndoor => 'inne';

  @override
  String get tagEasier => 'lettere';

  @override
  String get tagRecovery => 'restitusjon';

  @override
  String summaryMoveEasier(String day) {
    return 'Flytt den til $day, litt lettere – den ligger ved siden av en hard dag.';
  }

  @override
  String get briefRestDayToday => 'I dag er en planlagt hviledag.';

  @override
  String briefAwayToday(String kind) {
    return 'Registrert i dag: $kind, ingen trening.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Registrert i morgen: $kind, ingen trening.';
  }

  @override
  String get briefRestDayTomorrow => 'I morgen er en planlagt hviledag.';

  @override
  String briefBackFrom(String kind) {
    return 'Første uke etter $kind: rolig og kort.';
  }

  @override
  String get restDayPlannedNote => 'Restitusjon er en del av planen din.';

  @override
  String get restDayTitle => 'Hviledag';

  @override
  String get importActivityFile => 'Importer aktivitetsfil';

  @override
  String get activityFileImportHint =>
      'FIT-, GPX- eller TCX-filer (også zippet, slik Garmin Connect eksporterer dem) fra en sykkelcomputer, Zwift, Strava eller en annen app. Du kan også dele en fil til Fjelia fra Filer-appen eller delingsmenyen.';

  @override
  String get chooseActivityFiles => 'Velg filer';

  @override
  String get chooseOtherFiles => 'Velg andre filer';

  @override
  String get activityFileUnreadable => 'Ikke en lesbar aktivitetsfil';

  @override
  String get activityFileAlreadyImported => 'Allerede importert';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Finnes allerede i Fjelia fra $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count aktiviteter',
      one: 'Importer $count aktivitet',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiviteter importert.',
      one: '$count aktivitet importert.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'Fil';

  @override
  String get dfaAlpha1Title => 'Aerob terskel (DFA α1)';

  @override
  String get dfaHrvt1 => 'Aerob terskel (HRVT1)';

  @override
  String get dfaHrvt2 => 'Anaerob terskel (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % av økten under den aerobe terskelen din (α1 ≥ 0,75).';
  }

  @override
  String get dfaNoThreshold =>
      'Økten krysset ingen terskel tydelig. En trappetest, eller en økt som bygger seg opp fra rolig til hardt, gir et estimat.';

  @override
  String get dfaNoProgression =>
      'Ingen terskelestimat: ikke en progressiv økt. Terskler hentes bare fra økter som bygger seg opp fra rolig til hardt, f.eks. 10 min oppvarming og deretter litt raskere hvert 3. min.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats slag · $artifacts % artefakter';
  }

  @override
  String get dfaArtifactsHigh =>
      'Mange artefakter: sjekk at pulsbeltet sitter godt og at elektrodene er fuktige.';

  @override
  String get dfaExplainer =>
      'Fra slag-til-slag-data fra et pulsbelte. α1 rundt 1 er rolig, 0,75 markerer den aerobe terskelen og 0,5 den anaerobe. Et estimat, ikke en labtest.';

  @override
  String get thresholdOrderNote =>
      'Fjelia finner selv LT1 og LT2 ut fra treningen din og sammenligner alle kilder: først treningen din og appens egne tester, så klokken din, så DFA α1 over flere økter, og deretter Polar-profilen og formler. Ingenting endres før du tar det i bruk.';

  @override
  String thresholdInUse(String value) {
    return 'I bruk: $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Forslag: $value fra $source';
  }

  @override
  String get keepCurrent => 'Behold';

  @override
  String get lt2Cycling => 'LT2 · Sykling';

  @override
  String get thresholdSourceTt => '30-minutters tempotest';

  @override
  String get thresholdSourceDrift => 'Pulsdrift-test';

  @override
  String get thresholdSourceDfaRamp => 'DFA α1-trappetest';

  @override
  String get rampTestsSetting => 'Trappetest i planen';

  @override
  String get rampTestsSettingHint =>
      'Omtrent hver 4. uke, på slutten av en restitusjonsuke: terskler fra DFA α1. Bare med pulsbelte.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count økter',
      one: 'DFA α1, $count økt',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP fra sykkelturer';

  @override
  String get thresholdSourcePolarProfile => 'Polar-profil';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 bpm';

  @override
  String get thresholdFormulaMaxHr => '77 % av makspuls';

  @override
  String get thresholdStale => 'eldre enn 6 måneder';

  @override
  String get thresholdsCoachLocked =>
      'Treneren din styrer tersklene dine, så de kan ikke endres her.';

  @override
  String get mediaTitle => 'Bilder og videoer';

  @override
  String get mediaAdd => 'Legg til';

  @override
  String get mediaFromLibrary => 'Velg fra biblioteket';

  @override
  String get mediaTakePhoto => 'Ta bilde';

  @override
  String get mediaRecordVideo => 'Ta opp video';

  @override
  String mediaAdding(int done, int total) {
    return 'Legger til $done av $total …';
  }

  @override
  String get mediaMoveEarlier => 'Flytt fram';

  @override
  String get mediaMoveLater => 'Flytt bak';

  @override
  String get mediaDeleteTitle => 'Slette fra Fjelia?';

  @override
  String get mediaDeleteMessage =>
      'Bildet eller videoen fjernes fra Fjelia. Originalen i bildebiblioteket ditt blir værende.';

  @override
  String get mediaAddFailed => 'Noen filer kunne ikke legges til.';

  @override
  String get mediaHint => 'Trykk for å se, hold for å flytte eller slette.';

  @override
  String get mediaShareCard => 'Del som kort';

  @override
  String get mediaShareCardHint =>
      'Dra feltet eller ruten for å flytte dem. Knip og dra bildet for å beskjære det; dobbelttrykk tilbakestiller.';

  @override
  String get shareGymPhoto => 'Bilde fra treningssenter';

  @override
  String get shareWithoutPhoto => 'Uten bilde';

  @override
  String get shareStyleGlass => 'Glass';

  @override
  String get shareStylePoster => 'Plakat';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Neon';

  @override
  String get shareStyleSticker => 'Klistremerke';

  @override
  String get shareStyleReceipt => 'Kvittering';

  @override
  String get shareStyleKpop => 'K-pop';

  @override
  String get shareStylePixel => 'Piksel';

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
  String get shareStyleHoloFull => 'Fullbildekort';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Regn om ca. $minutes min';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Det regner · opphold om ca. $minutes min';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Det regner, minst $minutes min til';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Oppholdsvær de neste $minutes min';
  }

  @override
  String get sunAndMoon => 'Sol og måne';

  @override
  String get moonNew => 'Nymåne';

  @override
  String get moonWaxingCrescent => 'Voksende månesigd';

  @override
  String get moonFirstQuarter => 'Første kvarter';

  @override
  String get moonWaxingGibbous => 'Voksende måne';

  @override
  String get moonFull => 'Fullmåne';

  @override
  String get moonWaningGibbous => 'Minkende måne';

  @override
  String get moonLastQuarter => 'Siste kvarter';

  @override
  String get moonWaningCrescent => 'Minkende månesigd';

  @override
  String moonLit(int percent) {
    return '$percent % opplyst';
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
  String get h10BatteryUnknown => 'Batteriet er ikke lest ennå';

  @override
  String h10BatteryChecked(String date) {
    return 'Sjekket $date';
  }

  @override
  String get h10BatteryLowHint => 'Lavt: bytt CR2025-knappcellen snart.';

  @override
  String get h10BatteryCheck => 'Sjekk batteriet';

  @override
  String get h10BatteryUnreachable =>
      'H10 svarte ikke. Ta den på (eller fukt kontaktene) og prøv igjen.';

  @override
  String get shareRaceCalendar => 'Del løpskalender';

  @override
  String get raceSeasonTitle => 'Min løpssesong';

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
  String get bpHighNormal => 'HØY NORMAL';

  @override
  String get bpLow => 'LAVT';

  @override
  String get bpLowHint =>
      'Lavt blodtrykk: betyr bare noe hvis du blir svimmel.';

  @override
  String get waistCircumference => 'Livvidde';

  @override
  String get hipOptional => 'Hofte (valgfritt)';

  @override
  String get waistToHeightRatio => 'Midje-høyde-forhold';

  @override
  String get waistToHipRatio => 'Midje-hofte-forhold';

  @override
  String get waistRiskLow => 'Svært slank';

  @override
  String get waistRiskHealthy => 'Sunn';

  @override
  String get waistRiskIncreased => 'Økt risiko';

  @override
  String get waistRiskHigh => 'Høy risiko';

  @override
  String get waistHowToMeasure =>
      'Mål om morgenen, stående, etter utpust: midjen midt mellom nederste ribbein og toppen av hoftebeinet, hoften på det bredeste.';

  @override
  String get waistNeedsHeight =>
      'Legg inn høyden din under Innstillinger → Profil.';

  @override
  String get waistNeedsHip => 'Mål hoften én gang for WHR.';

  @override
  String get waistSyncsProfile =>
      'Den nyeste målingen er også livvidden din i innstillingene.';

  @override
  String get waistChange30d => '30 dager';

  @override
  String get waistChange90d => '90 dager';

  @override
  String get waistChange1y => '1 år';

  @override
  String get waistDeleteText => 'Dette sletter den valgte livviddemålingen.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · hofte $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Hofte $hip cm';
  }

  @override
  String get whtrTargetHint => 'Hold midjen under halvparten av høyden din.';

  @override
  String get noWaistYet => 'Ingen livvidde målt ennå.';

  @override
  String get enterValidWaist => 'Skriv inn midje og hofte mellom 20 og 300 cm.';

  @override
  String get waistFromProfile => 'Fra profilen din, uten dato';

  @override
  String get phaseBase => 'GRUNNLAG';

  @override
  String get phaseBuild => 'OPPBYGGING';

  @override
  String get phasePeak => 'TOPP';

  @override
  String get phaseTaper => 'NEDTRAPPING';

  @override
  String get phaseRecovery => 'RESTITUSJON';

  @override
  String get phaseRace => 'KONKURRANSE';

  @override
  String get sessionTypeKey => 'NØKKEL';

  @override
  String get sessionTypeLong => 'LANG';

  @override
  String get sessionTypeRecovery => 'RESTITUSJON';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'UTHOLDENHET';

  @override
  String get sessionTypeStrength => 'STYRKE';

  @override
  String get sessionTypeYoga => 'YOGA';

  @override
  String get sessionStatusCompleted => 'FULLFØRT';

  @override
  String get sessionStatusAdapted => 'TILPASSET';

  @override
  String get stepWarmUp => 'Oppvarming';

  @override
  String get stepCoolDown => 'Nedtrapping';

  @override
  String get stepRecovery => 'Pause';

  @override
  String get stepRest => 'Hvile';

  @override
  String get stepInterval => 'Intervall';

  @override
  String get stepWorkout => 'Økt';

  @override
  String stepRepeat(int n) {
    return '$n× gjenta';
  }

  @override
  String get stepOpenEnded => 'Uten slutt';

  @override
  String stepSeconds(int n) {
    return '$n sek';
  }

  @override
  String get objectiveOptionalVariety =>
      'Valgfri variasjon du valgte i innstillingene';

  @override
  String get objectiveStrengthSupport => 'Styrke som støtter treningen din';

  @override
  String get objectiveRecoveryCore => 'Kjerne og stabilitet i restitusjonsuken';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervaller for $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return '$sport: jevn kvalitetsøkt for $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return 'Rolig $sport: restitusjon rundt $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return '$sport: rolig utholdenhet for $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return '$sport: langtur for $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'Uka har $minutes min, for lite til en langtur ($sport) for $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'Uka har $hours t, for lite til: $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'Ikke nok treningsdager til: $what.';
  }

  @override
  String get altMoveOneEvent => 'Flytt ett av arrangementene';

  @override
  String get altMarkOneCancelled => 'Merk ett som avlyst';

  @override
  String altMakePriorityB(String goal) {
    return 'Gi $goal prioritet B';
  }

  @override
  String altSkipGoal(String goal) {
    return 'Dropp $goal';
  }

  @override
  String altTreatAsTraining(String goal) {
    return 'Bruk $goal som treningskonkurranse';
  }

  @override
  String altControlledEffort(String goal) {
    return 'Gjennomfør $goal med kontrollert innsats';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a og $b er samme dag. Bare én kan gjennomføres.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a og $b har begge prioritet A, med $gap dager imellom. Restitusjon etter den første og spissing mot den andre trenger $more dager mer.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a og $b har $gap dager imellom og overlapper med $overlap dager. $skip er merket fleksibel: å droppe det frigjør ukene før det andre arrangementet.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a og $b har $gap dager imellom: restitusjonen etter den første overlapper spissingen mot den andre med $overlap dager. Forberedelsen med lavest prioritet begrenses for å beskytte den andre.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a og $b har $gap dager imellom. Restitusjon og spissing passer med $spare dager til overs, så et tilbakeslag gir ikke rom.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'I $n av $of uker rommer ikke ukens tid alle de lange øktene for hvert mål, så de forkortes sammen.';
  }

  @override
  String seasonAlternating(int n) {
    return 'I $n uker får ikke uka plass til alle langøktene; idrettene bytter på.';
  }

  @override
  String seasonLongAway(int n) {
    return 'I $n uker ligger en langøkt på over to og en halv time på en annen dag enn vanlig, på grunn av hviledagene dine og de andre øktene.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n økter du flyttet ligger på en arrangementsdag eller hviledagen før. Planen lar dem ligge der du satte dem.',
      one: '1 økt du flyttet ligger på en arrangementsdag eller hviledagen før. Planen lar den ligge der du satte den.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n økter ble utelatt fordi de valgte øktene var lengre enn tiden som var igjen i uka.',
      one: '1 økt ble utelatt fordi den valgte økta var lengre enn tiden som var igjen i uka.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n harde økter du flyttet ligger i de rolige dagene etter et arrangement. Planen lar dem ligge der du satte dem.',
      one: '1 hard økt du flyttet ligger i de rolige dagene etter et arrangement. Planen lar den ligge der du satte den.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'I arrangementsuker teller arrangementet som trening, så resten av uka er lettere.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'I $n uker rommer ikke treningsdagene alle beskyttede økter: $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'Historikken din har ingen nylig trening ($sport), så planen for $priority-målet er foreløpig.';
  }

  @override
  String get zoneRecovery => 'Restitusjon';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'Sendt til $provider. Bare i Fjelia: $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Tempoguide $low til $high';
  }

  @override
  String get paceGuideFromGoal => ', beregnet ut fra målet ditt';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · måltempo på flatt $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'Pulsen bestemmer.';

  @override
  String get moveKeyRestDay => 'hviledag';

  @override
  String get moveKeyEvent => 'arrangement';

  @override
  String get moveKeyEasyOnly => 'bare rolig';

  @override
  String get moveKeyHasSession => 'har en økt';

  @override
  String get calendarCompleted => 'Fullført';

  @override
  String get calendarPlanned => 'Planlagt';

  @override
  String get recentlyDeleted => 'Nylig slettet';

  @override
  String get recentlyDeletedExplain =>
      'Slettede aktiviteter forblir slettet, også når enhetene dine synkroniserer igjen. Gjenopprett en for å få den tilbake; kilden sender da rute og kurver igjen hvis den fortsatt har dem.';

  @override
  String get noDeletedActivities => 'Ingen slettede aktiviteter.';

  @override
  String activityDeleted(String name) {
    return '$name slettet';
  }

  @override
  String activityRestored(String name) {
    return '$name gjenopprettet';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name gjenopprettet med totalverdiene; kilden sender ikke lenger rute og kurver.';
  }

  @override
  String deletedOn(String date) {
    return 'slettet $date';
  }

  @override
  String get restore => 'Gjenopprett';

  @override
  String get coachWhyThisToday => 'Hvorfor denne økta i dag?';

  @override
  String get coachHowDidItGo => 'Hvordan gikk denne økta?';

  @override
  String get coachWhyRestDay => 'Hvorfor er dette en hviledag?';

  @override
  String get coachWhatInstead => 'Hva bør jeg gjøre i stedet?';

  @override
  String get newChat => 'Ny chat';

  @override
  String weekOfPlanned(String duration) {
    return 'av $duration planlagt';
  }

  @override
  String get weekDoneNothingPlanned => 'fullført · ingen økter planlagt';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration droppet';
  }

  @override
  String get importTitle => 'Importer';

  @override
  String get stravaArchive => 'Strava-arkiv';

  @override
  String get stravaArchiveZip => 'Strava-arkiv (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Hele Strava-historikken din med ruter og bilder';

  @override
  String get stravaIntro =>
      'Ta med hele Strava-historikken til Fjelia: aktiviteter med rute, puls og effekt, og bildene deres.';

  @override
  String get stravaHowTo =>
      'På strava.com: Innstillinger → Min konto → Last ned eller slett kontoen → Be om arkivet. Strava sender deg en ZIP på e-post; velg den her som den er, uten å pakke den ut.';

  @override
  String get stravaChooseZip => 'Velg ZIP';

  @override
  String get stravaReading => 'Leser arkivet …';

  @override
  String get stravaNotArchive =>
      'Denne ZIP-filen er ikke et Strava-kontoarkiv: activities.csv mangler.';

  @override
  String stravaFound(int count) {
    return '$count aktiviteter funnet';
  }

  @override
  String stravaWithFiles(int count) {
    return '$count med opptak (rute og kurver)';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return '$photos bilder, $videos videoer';
  }

  @override
  String stravaAlready(int count) {
    return '$count duplikater, allerede i Fjelia eller dobbelt i Strava: bare manglende bilder legges til';
  }

  @override
  String stravaDeletedSkip(int count) {
    return '$count slettet tidligere, hoppet over';
  }

  @override
  String stravaNew(int count) {
    return '$count nye';
  }

  @override
  String stravaStorage(int mb) {
    return 'omtrent $mb MB for bilder og videoer';
  }

  @override
  String get stravaPrivacy =>
      'Alt leses på denne enheten. Ingenting lastes opp, og det trengs ingen Strava-innlogging.';

  @override
  String stravaImportButton(int count) {
    return 'Importer $count aktiviteter';
  }

  @override
  String get stravaImporting => 'Importerer Strava-arkivet';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Aktiviteter: $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    return '$count aktiviteter importert';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Bilder: $count importert';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Duplikater: $count hoppet over';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Slettet tidligere: $count hoppet over';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Feil: $count';
  }

  @override
  String get stravaKeepOpen =>
      'Du kan bruke appen så lenge. Hold Fjelia åpen til importen er ferdig.';

  @override
  String get stravaComplete => 'Strava-import fullført';

  @override
  String get stravaPartial => 'Strava-import ufullstendig';

  @override
  String get stravaCancelled => 'Strava-import avbrutt';

  @override
  String get stravaShowErrors => 'Vis feil';

  @override
  String get stravaAgainHint =>
      'Å importere samme arkiv på nytt legger bare til det som fortsatt mangler.';

  @override
  String get renameActivity => 'Gi aktiviteten nytt navn';

  @override
  String get activityTitleLabel => 'Tittel';

  @override
  String get activityTitleKept =>
      'Tittelen din blir stående når aktiviteten synkroniseres igjen. Den endres bare i Fjelia, ikke på plattformen den kom fra.';

  @override
  String originalTitle(String name) {
    return 'Opprinnelig: $name';
  }

  @override
  String get useOriginalTitle => 'Bruk opprinnelig tittel';

  @override
  String get loadOlderActivities => 'Last inn eldre aktiviteter';

  @override
  String get noOlderActivities => 'Ingen eldre aktiviteter';

  @override
  String get maxSpeed => 'Maks. fart';

  @override
  String get caloriesLabel => 'Kalorier';

  @override
  String get activityDescription => 'Beskrivelse';

  @override
  String get nightCurves => 'Nattkurver';

  @override
  String get noPhaseTimeline =>
      'Denne klokken viser ikke når hver søvnfase var, bare summene over. Dette er HRV og stress den målte gjennom natten.';

  @override
  String get stagesEstimated =>
      'Anslått av Fjelia ut fra HRV og stress som COROS-klokken målte i natt. Summene for fasene er COROS’ egne; når hver fase var, er en tilnærming.';

  @override
  String get nightCurvesBasis =>
      'HRV og stress målt gjennom natten. Faseanslaget over er laget ut fra dem.';

  @override
  String get swimShort =>
      'Vann holder som regel. Ingen gel nødvendig: et vanlig måltid før og etter dekker denne økta.';

  @override
  String get swimPoolLong =>
      'Ta en karbohydratholdig drikk i de lengre pausene mellom seriene, særlig hvis økta er hard. Gel trengs ikke i bassenget.';

  @override
  String get swimOpenFeeds =>
      'Planlegg karbohydrater og væske rundt matingsmulighetene (båt, kajakk, land). Ikke stol på næring du ikke trygt når mens du svømmer.';

  @override
  String get swimOpenUnsupported =>
      'Uten følge er det ingen mating underveis: spis godt før, tilpass svømmeturen og fyll på rett etter.';

  @override
  String get swimOpenFeedsUnknown =>
      'Åpent vann: angi under «Rediger strategi» om mating er mulig (med eller uten følge).';

  @override
  String get swimFluidPool =>
      'Drikke teller også i bassenget: du svetter mindre i vann enn på land, men ikke ingenting. Sett en merket flaske på kanten og drikk i pausene.';

  @override
  String get swimFluidOpen =>
      'Værmeldingen gir ikke vanntemperaturen, og kaldt vann demper tørsten: drikk før start, ved hver mating og rett etter.';

  @override
  String get swimBeforeAfter =>
      'Før: et kjent karbohydratrikt måltid 1–4 t før. Etter: rundt 1 g karbohydrat per kg med 20–25 g protein; hvis du har veid deg, drikk rundt 1,5 l per tapt kg, med litt natrium.';

  @override
  String get swimNoDuration =>
      'Ingen planlagt varighet: vann på kanten holder for de fleste økter; karbohydratdrikk først over 90 minutter.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'Ingen gel. Flaske på kanten: $bottles × $bottleMl ml; $drinkCarbs g karbohydrat kommer fra drikkepulveret.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'Ingen gel mens du svømmer. Ved mating: $bottles × $bottleMl ml; $drinkCarbs g karbohydrat kommer fra drikkepulveret.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Per 20 minutter, i en pause eller ved mating: rundt $carbs g karbohydrat og $fluid ml.';
  }

  @override
  String get feedsLabel => 'Mating (åpent vann)';

  @override
  String get feedsSupported => 'Med følge (båt, kajakk, land)';

  @override
  String get feedsUnsupported => 'Uten følge';

  @override
  String get feedsUnknown => 'Ukjent';

  @override
  String get ecgTitle => 'EKG';

  @override
  String get ecgChooseDevice => 'Velg Polar H10';

  @override
  String get ecgStart => 'Registrer EKG';

  @override
  String get ecgStopSave => 'Stopp og lagre';

  @override
  String get ecgImport => 'Importer EKG-fil';

  @override
  String get ecgHistory => 'EKG-historikk';

  @override
  String get ecgWaveform => 'Kurve';

  @override
  String get ecgReport => 'Rapport';

  @override
  String get ecgExportCsv => 'Eksporter kurve (CSV)';

  @override
  String get ecgExportMetadata => 'Eksporter EKG-metadata';

  @override
  String get ecgExportOriginal => 'Del originalfil';

  @override
  String get ecgRecording => 'Registrerer EKG';

  @override
  String get ecgRecordingDate => 'Dato og tid for opptaket';

  @override
  String get ecgLinkedWorkout => 'Tilknyttet økt';

  @override
  String get ecgIndependent => 'Ingen tilknyttet økt';

  @override
  String get ecgNoRecordings => 'Ingen EKG-opptak ennå.';

  @override
  String ecgSamples(int count) {
    return '$count målepunkter';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count signalbrudd';
  }

  @override
  String get ecgDeleteConfirm =>
      'Slette dette opptaket og originalfilen permanent?';

  @override
  String get ecgDescription =>
      'Registrer med Polar H10, importer CSV-kurver eller lagre PDF-rapporter.';

  @override
  String get ecgPrivacy =>
      'Lagres på denne enheten og tas med i sikkerhetskopier. Råsignaler sendes ikke til FjeliaAI.';

  @override
  String get ecgLimitations =>
      'For personlig registrering og gjennomgang. EKG-basert HRV og signalkvalitet er ikke validert her; det beregnes ingen diagnose eller restitusjonsscore.';

  @override
  String get ecgImportLimitations =>
      'PDF-eksporter fra Garmin og Apple Watch er rapporter. Kurver krever CSV-kolonnene time_seconds (eller time_ms) og ecg_uv (eller ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Kun rapport. Ingen råkurve er tilgjengelig. Del originalfilen for å se rapporten.';

  @override
  String get indoorTitle => 'Innendørstrening';

  @override
  String get indoorEquipment => 'Treningsapparat';

  @override
  String get indoorChooseEquipment => 'Velg apparat';

  @override
  String get indoorChooseHeartRate => 'Velg pulssensor';

  @override
  String get indoorStart => 'Start opptak';

  @override
  String get indoorPause => 'Sett opptak på pause';

  @override
  String get indoorFinish => 'Avslutt og lagre';

  @override
  String get indoorSaved => 'Lagret i aktivitetshistorikken';

  @override
  String get indoorExportFit => 'Del FIT-aktivitet';

  @override
  String get indoorUnfinished => 'Uferdige opptak';

  @override
  String get indoorReviewResume => 'Se eller fortsett';

  @override
  String get indoorDiscard => 'Forkast opptak';

  @override
  String get indoorDiscardConfirm =>
      'Forkaste dette uferdige opptaket permanent?';

  @override
  String get indoorExternalHeartRate => 'Bruk ekstern pulssensor';

  @override
  String get indoorEquipmentHeartRate => 'Av: bruk puls fra apparatet';

  @override
  String get indoorCurrentInterval => 'Gjeldende intervall';

  @override
  String get indoorNextInterval => 'Neste intervall';

  @override
  String get indoorPlanComplete => 'Planlagte intervaller fullført';

  @override
  String get indoorAuthorizeControl => 'Tillat apparatstyring';

  @override
  String get indoorManualOverride => 'Bruk manuell styring';

  @override
  String get indoorAutoPower => 'Følg intervalleffekten automatisk';

  @override
  String get indoorApplyTarget => 'Bruk målverdi';

  @override
  String get indoorDescription =>
      'Koble til Bluetooth FTMS-utstyr og registrer en innendørsøkt.';

  @override
  String get indoorKeepOpen =>
      'Opptaket fortsetter i en annen app eller med låst skjerm. Pause stopper målingene; bruk maskinens kontroller for å sette den på pause.';

  @override
  String get indoorFitHint =>
      'Lagre FIT-filen eller åpne den i en kompatibel treningsapp via delingsmenyen.';

  @override
  String get indoorNoEquipment =>
      'Fant ikke FTMS-utstyr. Slå på apparatet og aktiver Bluetooth-tilkoblingen.';

  @override
  String get indoorControlPrompt =>
      'Tillate Fjelia å endre mål for denne økten? Hold deg nær apparatets kontroller. Du kan bytte til manuell styring når som helst.';

  @override
  String get indoorTreadmillSafety =>
      'Fest sikkerhetsnøkkelen og hold deg nær kontrollene. Bekreft bare små endringer, opptil 0,5 km/t eller 1% stigning. Bruk apparatet for større endringer.';

  @override
  String get recordingTime => 'Opptakstid';

  @override
  String get recordingSpeed => 'Hastighet';

  @override
  String get recordingPower => 'Effekt';

  @override
  String get recordingCadence => 'Tråkk- / taktfrekvens';

  @override
  String get recordingIncline => 'Stigning';

  @override
  String get recordingResistance => 'Motstand';

  @override
  String get recordingSource => 'Kilde';

  @override
  String get recordingNext => 'Neste trinn';

  @override
  String get recordingConnecting => 'Kobler til';

  @override
  String get recordingReconnecting => 'Kobler til igjen';

  @override
  String get recordingInterrupted => 'Avbrutt';

  @override
  String get recordingPaused => 'På pause';

  @override
  String get indoorMatrixReadOnly =>
      'Kun opptak på Matrix-tredemøller. Bruk konsollen for hastighet og stigning; fjernstyring er ikke bekreftet for denne modellen.';

  @override
  String ecgCoverage(String value) {
    return '$value% av målepunktene registrert';
  }

  @override
  String get recordingBeforeRestore =>
      'Avslutt opptaket før du gjenoppretter en sikkerhetskopi.';

  @override
  String get gymTitle => 'Tredemøller på treningssenteret';

  @override
  String get gymDescription =>
      'Registrer med telefonen, importer xID-økter eller skann konsollens oppsummering.';

  @override
  String get gymDirectConnection => 'Direkte tilkobling';

  @override
  String get gymConsoleSupport =>
      'Tilkoblingen avhenger av konsollen. Eldre Matrix-konsoller kan tilby xID i stedet for Bluetooth-sanntidsdata.';

  @override
  String get gymFindEquipment => 'Finn treningsutstyr';

  @override
  String get gymLiveAvailable =>
      'Denne konsollen kan sende treningsdata direkte til Fjelia.';

  @override
  String get gymLiveUnavailable =>
      'Ingen støttede sanntidsdata funnet. Importer xID-økter eller lagre en konsolloppsummering.';

  @override
  String get gymSpeedOnly =>
      'Hastighet og kadens er tilgjengelig. Denne tilkoblingen tilbyr ikke stigning eller fjernstyring.';

  @override
  String get gymUseMachine => 'Bruk dette utstyret';

  @override
  String get gymConnectionReport => 'Tilkoblingsrapport';

  @override
  String get gymShareReport => 'Del tilkoblingsrapport';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Importer tredemølleøkter lagret av treningssenterets xID-nettverk.';

  @override
  String get gymPortal => 'Senterets Netpulse-portal';

  @override
  String get gymPortalHelp =>
      'Skriv inn Netpulse-portaladressen du har fått fra treningssenteret.';

  @override
  String get gymPasscode => 'xID-kode';

  @override
  String get gymSessionHelp =>
      'Økten din lagres sikkert. Koden din lagres ikke.';

  @override
  String get gymAutoSync => 'Synkroniser xID-økter automatisk';

  @override
  String gymLastDays(int days) {
    return 'Siste $days dager';
  }

  @override
  String get gymLoadWorkouts => 'Hent treningsøkter';

  @override
  String get gymNoWorkouts =>
      'Ingen tredemølleøkter funnet for denne perioden.';

  @override
  String gymSkipped(int count) {
    return '$count uleselige treningsøkter hoppet over.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count treningsøkter importert; $duplicates duplikater hoppet over.';
  }

  @override
  String get gymSummary => 'Tredemølleoppsummering';

  @override
  String get gymSummaryDescription =>
      'Fotografer konsollens sluttskjerm og kontroller verdiene før du lagrer.';

  @override
  String get gymTakePhoto => 'Ta bilde';

  @override
  String get gymChoosePhoto => 'Velg bilde';

  @override
  String get gymReview =>
      'Kontroller enheter, starttid og verdier. Bilder leses på telefonen din. Bare treningsoppsummeringen lagres.';

  @override
  String get gymStartTime => 'Treningsstart';

  @override
  String get gymDurationHelp =>
      'Skriv inn mm:ss eller hh:mm:ss, for eksempel 30:00.';

  @override
  String get gymDistanceUnit => 'Avstandsenhet';

  @override
  String get gymCalories => 'Kalorier';

  @override
  String get manualRecordTitle => 'Registrer aktivitet';

  @override
  String get manualRecordDescription =>
      'Ta opp en aktivitet med valgfri GPS, EKG og puls. Opptaket fortsetter når du bytter app eller låser skjermen, til du trykker Pause eller Stopp.';

  @override
  String get manualTreadmill => 'Løping på tredemølle';

  @override
  String get manualChooseH10 => 'Velg Polar H10';

  @override
  String get manualRecordEcg => 'Registrer EKG med Polar H10';

  @override
  String get manualChooseHelp => 'Velg en Polar H10 for å ta opp EKG og puls.';

  @override
  String manualEcgSegments(int count) {
    return 'Tilknyttede EKG-segmenter: $count';
  }

  @override
  String get manualEcgInterrupted =>
      'EKG stoppet. Aktivitetens tidtaker fortsetter.';

  @override
  String get manualRestartEcg => 'Start EKG-opptak på nytt';

  @override
  String get manualFinalDistance => 'Endelig avstand (valgfritt)';

  @override
  String get manualDiscardNote =>
      'Forkaste denne aktiviteten? EKG-opptakene blir i EKG-historikken.';

  @override
  String get manualRecordHeartRate => 'Ta opp puls';

  @override
  String get manualChooseHr => 'Velg en pulssensor';

  @override
  String get manualHrWithEcg => 'Bruker samme H10-tilkobling som EKG.';

  @override
  String get manualRecordGps => 'Ta opp GPS-rute og distanse';

  @override
  String get manualGpsHelp =>
      'For utendørsaktiviteter. Tillat nøyaktig posisjon for opptak med avslått skjerm.';

  @override
  String get manualGpsWaiting => 'Venter på en nøyaktig GPS-posisjon';

  @override
  String manualGpsAccuracy(int meters) {
    return 'GPS-nøyaktighet: $meters m';
  }

  @override
  String get manualRecordBp => 'Ta med blodtrykksmålinger';

  @override
  String get manualBpHelp =>
      'Viser målinger fra Hilo, Aktiia og Health tatt under opptaket, også etter senere synkronisering.';

  @override
  String get manualBpUnavailable => 'Kunne ikke laste blodtrykksmålinger.';

  @override
  String get manualBpEmpty => 'Ingen blodtrykksmålinger under dette opptaket.';

  @override
  String get manualHrDisconnected => 'Pulssensor frakoblet.';

  @override
  String get manualReconnectHr => 'Koble til pulssensor igjen';

  @override
  String get manualBackgroundNotification =>
      'Opptaket fortsetter med avslått skjerm';

  @override
  String get ecgAskCoach => 'Snakk med FjeliaAI om dette';

  @override
  String get ecgCoachWarningTitle => 'Ikke medisinsk råd';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI er ikke lege og kan ikke stille en diagnose. Et EKG fra brystbelte har bare én avledning: det kan ikke utelukke hjerteinfarkt eller annen hjertesykdom, og analysen kan være feil.\n\nBrystsmerter eller trykk i brystet, tungpust, smerter i arm, kjeve eller rygg, kaldsvette eller besvimelse: ring 113 nå. Ikke vent på svar fra KI-en.\n\nDe analyserte verdiene og 10 sekunder av råsignalet går til KI-modellen som er valgt i KI-innstillinger.';

  @override
  String get ecgCoachUnderstood => 'Jeg forstår';

  @override
  String get ecgCoachBanner =>
      'Ikke medisinsk råd. KI-en er ikke lege og kan ikke utelukke hjerteinfarkt. Nødsituasjon: ring 113.';

  @override
  String get ecgCoachCardTitle => 'EKG-foranalyse';

  @override
  String get statusMeasured => 'Målt';

  @override
  String get ecgQuestionOverview => 'Hva viser EKG-et mitt?';

  @override
  String get ecgQuestionRhythm => 'Er hjerterytmen min regelmessig?';

  @override
  String get ecgQuestionDoctor => 'Bør en lege se på dette?';

  @override
  String get ecgFollowSymptoms =>
      'Hvilke symptomer betyr at jeg bør gå til lege?';

  @override
  String get ecgFollowRiskFactors => 'Hva endrer risikofaktorene mine?';

  @override
  String get ecgFollowTraining => 'Kan jeg trene som normalt?';

  @override
  String get ecgFollowBetterRecording => 'Hvordan tar jeg opp et bedre EKG?';

  @override
  String get manualTreadmillConnect =>
      'Koble til tredemølle (Bluetooth, valgfritt)';

  @override
  String get manualTreadmillHelp =>
      'Fart, distanse og stigning kommer da fra tredemøllen. Uten tilkobling legger du inn distansen til slutt.';

  @override
  String get sportIndoorCycling => 'Innendørssykling';

  @override
  String get sportElliptical => 'Crosstrainer';

  @override
  String get sportStairClimber => 'Trappemaskin';

  @override
  String get manualWrongMachine =>
      'Dette apparatet passer ikke til valgt idrett.';

  @override
  String get manualEquipmentHelp =>
      'Koble til et Bluetooth-apparat (FTMS). Fart, effekt, kadens og distanse kommer fra apparatet.';

  @override
  String get plusTitle => 'Registrer';

  @override
  String get plusStartWorkout => 'Start trening';

  @override
  String get plusStartWorkoutHint =>
      'Live med GPS, tredemølle eller innendørssykkel · EKG og puls';

  @override
  String get plusGroupTraining => 'Trening';

  @override
  String get plusGroupHeart => 'Hjerte og sirkulasjon';

  @override
  String get plusGroupBody => 'Kropp';

  @override
  String get plusGroupRecovery => 'Restitusjon';

  @override
  String get plusLogWorkout => 'Legg inn trening';

  @override
  String get plusLogWorkoutHint => 'En tidligere økt, manuelt';

  @override
  String get plusImport => 'Importer';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, tredemølle på senteret';

  @override
  String get plusEcg => 'Ta opp EKG';

  @override
  String get plusEcgHint => 'Polar H10 eller EKG-fil';

  @override
  String get plusHrv => 'HRV-sjekk';

  @override
  String get plusHrvHint => 'Kort måling med Polar H10';

  @override
  String get plusBpMeasure => 'Mål med Hilo-mansjett';

  @override
  String get plusBpMeasureHint =>
      'Koble til Hilo-blodtrykksmansjetten via Bluetooth';

  @override
  String get plusBpLog => 'Legg inn blodtrykk';

  @override
  String get plusBpLogHint => 'Skriv inn en måling';

  @override
  String get plusBpReport => 'Hilo-rapport';

  @override
  String get plusBpReportHint => 'Importer PDF';

  @override
  String get plusSpo2 => 'SpO₂ og puls';

  @override
  String get plusSpo2Hint => 'Fra pulsoksymeter';

  @override
  String get plusWeigh => 'Vei deg';

  @override
  String get plusWeighHint => 'RENPHO-vekt via Bluetooth';

  @override
  String get plusWeightLog => 'Legg inn vekt';

  @override
  String get plusWeightLogHint => 'Vekt, fett, BMI';

  @override
  String get plusWaist => 'Midje';

  @override
  String get plusWaistHint => 'Omkrets og forhold';

  @override
  String get plusGrip => 'Grepsstyrke';

  @override
  String get plusGripHint => 'Verdi fra dynamometer';

  @override
  String get plusSleep => 'Legg inn søvn';

  @override
  String get plusSleepHint => 'Varighet, dyp og REM';

  @override
  String get recPace => 'Tempo (min/km)';

  @override
  String get recAvgPace => 'Snittempo';

  @override
  String get recPace500 => 'Tempo (min/500 m)';

  @override
  String get recSpeedKmh => 'Fart (km/t)';

  @override
  String get recPowerW => 'Effekt (W)';

  @override
  String get recDistanceKm => 'Distanse (km)';

  @override
  String get recHeartRate => 'Puls';

  @override
  String get recMap => 'Kart';

  @override
  String get recStart => 'Start';

  @override
  String get recResume => 'Fortsett';

  @override
  String get recFinish => 'Ferdig';

  @override
  String get recDiscard => 'Forkast';

  @override
  String get recLive => 'Tar opp';

  @override
  String get recNew => 'Ny aktivitet';

  @override
  String get recCadence => 'Kadens';

  @override
  String get recMachine => 'Apparat';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'EKG';

  @override
  String get recBloodPressure => 'Blodtrykk';

  @override
  String get recBannerOpen => 'Trykk for å åpne';

  @override
  String get bpActivityHint =>
      'Mansjetter måler ofte ikke mens du beveger deg. Målinger før eller etter aktiviteten vises ikke her.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return '$sport: nøkkellangtur for $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'I $n uker øker en nøkkellangtur mot halve løpet, én gang per blokk og aldri ved siden av et annet løp.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'I $n uker er et annet løp langturen for et større mål.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return '$sport på terskel for $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return '$sport i bakker for $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Korte åpnere for $goal';
  }

  @override
  String get planAdjustedTitle => 'Planen er justert automatisk';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session: gjort $day i stedet for $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity teller som $session fra $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity dekker beinstyrken i $session.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session flyttes til $day, som ble ledig.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session flyttes til $day, roligere: beina hviler etter $activity.';
  }

  @override
  String get planAdjUndone => 'Endringen er angret.';

  @override
  String get shortSessionTitle => 'Kortere enn planlagt – hvorfor?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session: $done av $planned min';
  }

  @override
  String get shortReasonTime => 'Ikke tid';

  @override
  String get shortReasonWeather => 'Vær';

  @override
  String get shortReasonFatigue => 'Sliten';

  @override
  String get shortReasonPain => 'Smerter';

  @override
  String get shortReasonOther => 'Annet';

  @override
  String get styleTitle => 'Stil';

  @override
  String get styleAuto => 'Automatisk';

  @override
  String get styleAutoHint =>
      'Følger telefonen: LightFjelia om dagen, DarkFjelia om natten.';

  @override
  String get connectMyWhoosh => 'Koble til MyWhoosh';

  @override
  String get myWhooshSubtitle =>
      'Logg inn med MyWhoosh-kontoen din for å hente innendørsturene med watt, tråkkfrekvens og puls.';

  @override
  String get myWhooshCredentialsInfo =>
      'MyWhoosh-innloggingen lagres kryptert på enheten din. Fjelia leser turene direkte fra MyWhoosh, via grensesnittet til MyWhoosh-appen. Fjelia er ikke tilknyttet MyWhoosh.';

  @override
  String get myWhooshTile => 'Innendørsturer';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh tillater bare én økt per konto, og du er logget inn på en annen enhet. Lukk MyWhoosh der (logg ut om nødvendig), og prøv igjen.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform: logg inn på nytt under Innstillinger → Tilkoblinger.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform: ingenting kunne lastes inn. Fjelia prøver igjen ved neste synkronisering.';
  }

  @override
  String get recAutoPause => 'Autopause';

  @override
  String get recAutoPauseHelp =>
      'Stopper tiden mens du står stille, for eksempel ved et lyskryss.';

  @override
  String get recAutoPaused => 'Automatisk pause';

  @override
  String get recLap => 'Runde';

  @override
  String get recLastKm => 'Siste km';

  @override
  String get splitsTitle => 'Kilometertider';

  @override
  String get lapsTitle => 'Runder';

  @override
  String get errOffline => 'Ingen tilkobling. Sjekk internett og prøv igjen.';

  @override
  String get errSignInAgain =>
      'Innloggingen din gjelder ikke lenger. Logg inn på nytt under Innstillinger → Tilkoblinger.';

  @override
  String get errWrongLogin => 'Brukernavn eller passord er feil. Sjekk begge.';

  @override
  String get errLoginBlocked =>
      'For mange innloggingsforsøk. Prøv igjen om 30 minutter.';

  @override
  String get errWrongCode => 'Koden virket ikke. Skriv inn den nyeste på nytt.';

  @override
  String get errService =>
      'Tjenesten kunne ikke gjøre dette nå. Prøv igjen senere.';

  @override
  String get errBluetoothOff =>
      'Bluetooth er av eller ikke tillatt. Slå det på og tillat det for Fjelia.';

  @override
  String get errScanBusy => 'Et annet Bluetooth-søk pågår. Prøv igjen om litt.';

  @override
  String get errOtherRecording =>
      'Avslutt det andre opptaket eller målingen først.';

  @override
  String get errKeepOpen => 'Hold Fjelia åpen til opptaket er i gang.';

  @override
  String get errSensorLost =>
      'Sensoren mistet tilkoblingen. Koble den til igjen og gjenta.';

  @override
  String get errSensorUnsupported =>
      'Denne enheten gir ikke de nødvendige dataene.';

  @override
  String get errMachineReconnecting =>
      'Tilkoblingen ble brutt. Fjelia kobler til igjen; tiden går videre.';

  @override
  String get errMachineLost =>
      'Koble til apparatet igjen, eller avslutt og lagre det som finnes.';

  @override
  String get errMachineRefused =>
      'Apparatet godtok ikke dette. Bruk dets egne kontroller.';

  @override
  String get errLocationOff =>
      'Posisjon er av eller ikke tillatt. Tillat den i innstillingene, eller ta opp uten GPS.';

  @override
  String get errGpsGone => 'Ingen GPS akkurat nå. Tid og sensorer går videre.';

  @override
  String get errCheckValues => 'Sjekk verdiene du skrev inn.';

  @override
  String get errGone => 'Denne oppføringen finnes ikke lenger.';

  @override
  String get errNotInBuild => 'Dette finnes ikke i denne versjonen av Fjelia.';

  @override
  String get errFile => 'Filen kunne ikke leses.';

  @override
  String get errMatchEquipment =>
      'Koble til utstyr som passer til den planlagte sporten.';

  @override
  String get errNotSaved => 'Lagringen mislyktes. Ta pause og prøv igjen.';

  @override
  String get errAi => 'Fjelia AI kunne ikke svare. Prøv igjen senere.';

  @override
  String get errMonitor =>
      'Blodtrykksmåleren sendte ingenting. Start overføringen eller paringen på nytt og hold den i nærheten.';

  @override
  String get errUnknown => 'Noe gikk galt. Prøv igjen.';

  @override
  String get histConnecting => 'Kobler til kontoene dine…';

  @override
  String histLoading(String name) {
    return '$name: laster inn aktiviteter og helsedata…';
  }

  @override
  String histDone(String name) {
    return '$name: aktiviteter og helsedata lastet inn';
  }

  @override
  String histOlder(String name) {
    return '$name: laster inn eldre økter…';
  }

  @override
  String get histZones => 'Bruker pulssoner…';

  @override
  String get histPlan => 'Tilpasser treningsplanen din…';

  @override
  String get histStopped =>
      'Importen av historikken stoppet. Du kan starte den igjen med synkroniseringsknappen.';

  @override
  String get openActivity => 'Åpne aktivitet';

  @override
  String get shareWorkout => 'Del økten';

  @override
  String get shareFitFile => 'Del som FIT-fil';

  @override
  String get shareFitFileHint =>
      'For Strava, COROS, TrainingPeaks og andre apper';

  @override
  String get sendToGarmin => 'Send til Garmin Connect';

  @override
  String get sendToGarminHint => 'Laster opp økten til Garmin-kontoen din';

  @override
  String get sentToGarmin => 'Sendt til Garmin Connect';

  @override
  String get alreadyOnGarmin => 'Denne økten er allerede i Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Tapt økt';

  @override
  String get leaveIt => 'La det være';

  @override
  String get reviewChange => 'Se';

  @override
  String get keepPlan => 'Behold planen';

  @override
  String get missedYesterdayTitle => 'Tapt i går';

  @override
  String get proposalReplanTitle => 'Lage planen på nytt?';

  @override
  String get proposalRestTitle => 'Hviledag i dag?';

  @override
  String get proposalRecoveryTitle => 'Bare rolig i dag?';

  @override
  String get proposalEasierTitle => 'Litt lettere i dag?';

  @override
  String get proposalReplanBody => 'Belastning eller HRV tilsier en ny plan.';

  @override
  String get proposalCardTitle => 'Forslag for i dag';

  @override
  String get replanMissed => 'Planlegg på nytt';

  @override
  String get askBeforePlanChanges => 'Spør før planen endres';

  @override
  String get askBeforePlanChangesHint =>
      'Dagsform og trender foreslår endringer, du bestemmer. Av: Fjelia justerer planen selv.';

  @override
  String missedOnDayTitle(String day) {
    return 'Tapt på $day';
  }

  @override
  String missedPastBody(String names) {
    return '$names. Flytte eller hoppe over?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title utgår';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered => 'Allerede besvart, ingenting igjen å avgjøre.';

  @override
  String get ecgTrainingWarningTitle => 'Kun for trening';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia tolker ikke EKG medisinsk. FjeliaAI forklarer bare puls, HRV og signalkvalitet for treningen din. Den sier ingenting om hjertesykdom eller rytmeforstyrrelser: eksporter opptaket og vis det til en lege.\n\nBrystsmerter eller trykk i brystet, pustebesvær, smerter i arm, kjeve eller rygg, kaldsvette eller besvimelse: ring 113 nå.\n\nPuls, HRV og signalkvalitet sendes til KI-modellen som er valgt i KI-innstillingene.';

  @override
  String get ecgQuestionTraining => 'Hva sier EKG-et mitt om treningen?';

  @override
  String get ecgFollowHrv => 'Hva sier HRV om restitusjonen min?';

  @override
  String get ecgFollowHeartRate => 'Hvordan utviklet pulsen seg?';

  @override
  String get bioLeanMuchYounger => 'Godt yngre på vei';

  @override
  String get bioLeanYounger => 'Yngre på vei';

  @override
  String get bioLeanEven => 'Midt i snittet';

  @override
  String get bioLeanOlder => 'Litt rom for mer';

  @override
  String get bioLeanMuchOlder => 'Mye rom for mer';

  @override
  String get fitnessSameAsAge => 'Form som alderen din';

  @override
  String get lifespanBandTitle => 'Ditt livsspenn';

  @override
  String get lifespanBandNote =>
      'Et spenn fra statistikk for folk med lignende verdier, ikke en prognose for deg.';

  @override
  String get factorHelps => 'Hjelper deg';

  @override
  String get factorSlows => 'Bremser deg';

  @override
  String get bioFactorBloodPressure => 'Blodtrykk';

  @override
  String get bioFactorVisceralFat => 'Visceralt fett';

  @override
  String get bioFactorLipids => 'Blodfett';

  @override
  String get bioFactorInflammation => 'Betennelse (CRP)';

  @override
  String get bioFactorKidney => 'Nyrefunksjon';

  @override
  String get bioAgeModelNote =>
      'Formalderen sammenligner VO₂maks med aldersnormer. Livsspennet kommer fra en modell bygget på studier: ingen medisinsk uttalelse og ingen personlig prognose.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år yngre enn alderen din',
      one: '1 år yngre enn alderen din',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år over alderen din',
      one: '1 år over alderen din',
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
  String get vo2ClassBelowAvg => 'under snittet';

  @override
  String get vo2ClassAverage => 'snitt';

  @override
  String get vo2ClassAboveAvg => 'over snittet';

  @override
  String get vo2ClassGood => 'god';

  @override
  String get vo2ClassExcellent => 'utmerket';

  @override
  String get vo2ClassElite => 'elite';

  @override
  String get fjeliaProHint =>
      'FjeliaPro gir deg mer detaljert informasjon og analyser.';

  @override
  String get rowingStrokeRate => 'Tak / min';

  @override
  String rowingStrokeAverage(int count) {
    return 'Ø $count tak';
  }

  @override
  String get rowingTapToSwitch => 'Trykk for å bytte';

  @override
  String get copyAnswer => 'Kopier svar';

  @override
  String get answerCopied => 'Kopiert ✨';

  @override
  String get coachMemories => 'Minnekort';

  @override
  String get coachMemoriesIntro =>
      'Fortell FjeliaAI hva den alltid skal vite. Kortene dine følger med i hver chat.';

  @override
  String get coachMemoryNew => 'Nytt kort';

  @override
  String get coachMemoryTitle => 'Tittel';

  @override
  String get coachMemoryTitleHint => 'f.eks. Venstre kne';

  @override
  String get coachMemoryBody => 'Hva skal FjeliaAI vite?';

  @override
  String get coachMemoryBodyHint =>
      'f.eks. Løping nedover har gjort vondt siden våren. Oppover går fint.';

  @override
  String get coachMemoryEmpty => 'Ingen kort ennå. Lag ditt første 🔥';

  @override
  String get coachMemoryDeleteQuestion => 'Slette dette kortet?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kort i minnet til FjeliaAI',
      one: '1 kort i minnet til FjeliaAI',
      zero: 'Ingen kort',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (langrenn innendørs)';

  @override
  String get weatherRain => 'REGN';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Lav $low° · Høy $high°';
  }

  @override
  String get weatherDayPeak => 'Dagens topp';

  @override
  String get weatherDayTotal => 'Totalt for dagen';

  @override
  String get proTagline => 'FjeliaAI. På pro-nivå.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI med Pro-modellen: raskere, grundigere, egen kvote';

  @override
  String get proBenefitMemory => 'Minnekort: det FjeliaAI alltid skal vite';

  @override
  String get proBenefitEcg => 'Detaljert EKG-analyse';

  @override
  String get proBenefitCopy => 'Kopier svar med ett trykk';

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
  String get proBestValue => 'BESTE KJØP';

  @override
  String get proSubscribe => 'Få FjeliaPro';

  @override
  String get proRestore => 'Gjenopprett kjøp';

  @override
  String get proManage => 'Administrer abonnement';

  @override
  String proActiveUntil(String date) {
    return 'Pro er aktiv til $date';
  }

  @override
  String get proAutoRenew =>
      'Abonnementet fornyes automatisk med mindre du sier det opp minst 24 timer før periodens slutt i innstillingene for Apple-kontoen din. Betalingen belastes Apple-kontoen din.';

  @override
  String get proTerms => 'Vilkår for bruk';

  @override
  String get proPrivacy => 'Personvern';

  @override
  String get proProblemStore => 'App Store fullførte ikke kjøpet.';

  @override
  String get proProblemService =>
      'Kjøpet ditt er registrert, men kunne ikke kontrolleres ennå. Fjelia prøver igjen ved neste oppstart.';

  @override
  String get proProblemNothing =>
      'Fant ikke noe FjeliaPro-abonnement å gjenopprette.';

  @override
  String get proProblemNotActive => 'Dette abonnementet er utløpt.';

  @override
  String get proUnavailable =>
      'Abonnementene kan ikke lastes akkurat nå. Prøv igjen senere.';

  @override
  String get proWelcome => 'Velkommen til FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'Pro-modellen svarer når «Fjelia AI» er valgt i AI-innstillingene.';

  @override
  String get proToolsTitle => 'Pro-analyser';

  @override
  String get proPlanCheck => 'Dagens plansjekk';

  @override
  String get proPlanCheckHint => 'Passer dagens plan med restitusjonen din?';

  @override
  String get proWeekReview => 'Ukentlig tilbakeblikk';

  @override
  String get weeklyReviewPushTitle => 'Uken din i tilbakeblikk';

  @override
  String get weeklyReviewPushBody =>
      'Uken er over. Trykk for å se hvordan den gikk.';

  @override
  String get weeklyReviewReadyTitle => 'Ukens tilbakeblikk er klart';

  @override
  String get weeklyReviewReadyBody => 'Trykk for å lese hvordan uken gikk.';

  @override
  String get weeklyReviewChannel => 'Ukens tilbakeblikk';

  @override
  String get weeklyReviewAuto => 'Ukens tilbakeblikk automatisk';

  @override
  String get weeklyReviewAutoHint =>
      'Ved starten av hver uke (00:00) et varsel, og Fjelia AI Pro skriver forrige ukes tilbakeblikk så snart appen kjører. Treningskonteksten din sendes til Fjelia AI Pro for dette.';

  @override
  String get weekDiaryTitle => 'Ukens tilbakeblikk';

  @override
  String get weekDiaryOpen => 'Tidligere tilbakeblikk';

  @override
  String get weekDiaryEmpty =>
      'Ingen tilbakeblikk ennå. Fjelia skriver det første ved starten av neste uke, eller du lager et nå.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uker',
      one: '1 uke',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'Uke $week';
  }

  @override
  String get weekDiaryHours => 'Timer';

  @override
  String get proWeekReviewHint =>
      'Hva som fungerte, og hva du endrer neste uke';

  @override
  String get proRacePlan => 'Løpsplan';

  @override
  String proRacePlanHint(String race) {
    return '$race: nedtrapping, pacing, energi';
  }

  @override
  String get proSeason => 'Sesonganalyse';

  @override
  String get proSeasonHint => 'Mål, faser og risikoer i sesongen din';

  @override
  String get proAnalysisCreate => 'Lag analyse';

  @override
  String get proAnalysisRedo => 'Lag på nytt';

  @override
  String proAnalysisFrom(String time) {
    return 'Laget $time';
  }

  @override
  String get proAnalysisWorking => 'Den store modellen analyserer …';

  @override
  String get proAnalysisFailed => 'Analysen fungerte ikke. Prøv igjen.';

  @override
  String get proBenefitPlanCheck =>
      'Morgenforslag og plansjekk: FjeliaAI tilpasser dagens trening';

  @override
  String get proBenefitReview => 'Ukentlig tilbakeblikk og sesonganalyse';

  @override
  String get proBenefitRacePlan => 'Løpsplan: nedtrapping, pacing, energi';

  @override
  String get statsTitle => 'Statistikk';

  @override
  String get statsLast4Weeks => 'Siste 4 uker · per uke';

  @override
  String get statsElevation => 'Høydemeter';

  @override
  String get statsAllTimeTotals => 'Totalt';

  @override
  String get statsBestEfforts => 'Beste prestasjoner';

  @override
  String get statsLongest => 'Lengste';

  @override
  String get statsMostElevation => 'Flest høydemeter';

  @override
  String get statsNone => 'Ingen aktiviteter ennå.';

  @override
  String get proBenefitStats =>
      'Statistikk: beste prestasjoner, i år og de siste 4 ukene';

  @override
  String get statsFourWeeks => '4 uker';

  @override
  String get statsTickerWeek => 'per uke, siste 4 uker';

  @override
  String statsTickerYear(String year) {
    return 'i $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Beste $distance';
  }

  @override
  String get statsPerWeekShort => '/ uke';

  @override
  String get gripLeft => 'Venstre';

  @override
  String get gripRight => 'Høyre';

  @override
  String get muscleShort => 'Muskler';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. i går';
  }

  @override
  String get proposalProCoach => 'FjeliaAI skriver morgenvarselet';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro: dagens beredskap, plan og helsekontekst sendes til Fjelia AI Pro, som formulerer forslaget kort etter morgensynkroniseringen.';

  @override
  String get proCoachAskTitle => 'Skal FjeliaAI skrive morgenvarselet?';

  @override
  String get proCoachAskBody =>
      'Når formsjekken foreslår å endre dagens trening, kan FjeliaPro formulere morgenvarselet. Da sender Fjelia øktene for dagen og dagen etter, resten av uken, treningsinnstillingene dine, værmeldingen, løpsmål uten navn og helseoversikten til Fjelia AI Pro (Mistral i EU, OpenAI som reserve), uten å spørre hver gang.\n\nUten dette lages forslagene på enheten din etter faste regler. Du kan endre dette når som helst under Innstillinger → Trening.';

  @override
  String get proCoachAskAllow => 'Tillat';

  @override
  String get proCoachAskDeny => 'Behold på enheten';

  @override
  String get heatShort => 'Varme';

  @override
  String get coachRevisionLabel => 'FjeliaAIs forslag';

  @override
  String get revisionBefore => 'Før';

  @override
  String get revisionAfter => 'Etter';

  @override
  String get revisionSwapped => 'Byttet';

  @override
  String get revisionRestDay => 'Hviledag i stedet';

  @override
  String get revisionDropped => 'utelatt';

  @override
  String get revisionAccept => 'Bruk';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Test morgenforslag';

  @override
  String get testMorningProposalHint =>
      'Kjører morgensjekken nå med gul beredskap; varselet kommer om 5 sekunder.';

  @override
  String get proposalRulesEasier =>
      'Restitusjonen er ikke helt der: dagens økter blir kortere og lettere, formålet består.';

  @override
  String get proposalRulesRecovery =>
      'Tydelige tegn på tretthet: i dag bare rolig eller hvile.';

  @override
  String get proposalCoachUnavailable =>
      'FjeliaAI kunne ikke nås akkurat nå; dette er forslaget etter reglene.';

  @override
  String get revisionKeep => 'Blir som planlagt';

  @override
  String get revisionAlternative => 'Alternativ';

  @override
  String get revisionTakeAlternative => 'Bruk dette i stedet';

  @override
  String proposalForDay(String day) {
    return 'Forslag for $day';
  }

  @override
  String get proposalDayTomorrow => 'i morgen';

  @override
  String get feelingQuestion => 'Hvordan har du det i dag?';

  @override
  String get feelingGood => 'Bra';

  @override
  String get feelingTired => 'Trøtt';

  @override
  String get feelingSore => 'Støl';

  @override
  String get feelingIll => 'Syk';

  @override
  String get feelingShort => 'Lite tid';

  @override
  String get feelingAsking => 'FjeliaAI tenker på nytt…';

  @override
  String get proSwitchTitle => 'Bytte til ProAI?';

  @override
  String proSwitchBody(String provider) {
    return 'FjeliaPro-abonnementet ditt er aktivt. Skal FjeliaAI bruke ProAI fra nå av i stedet for $provider?';
  }

  @override
  String get proAiRouting =>
      'FjeliaAI og de daglige forslagene bruker ProAI; løpsplanen og sesonganalysen bruker selv den større ProAI-deep.';

  @override
  String proActiveUntilShort(String date) {
    return 'Aktiv til $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Kortere enn planlagt ($done av $planned min)';
  }

  @override
  String get noteForCoach => 'Notat til coachen (valgfritt)';

  @override
  String get activityNote => 'Notat';

  @override
  String get activityNoteAdd => 'Legg til et notat til coachen';

  @override
  String get plusOmronBle => 'Finn BLE-blodtrykksmålere';

  @override
  String get plusOmronBleHint =>
      'Søk etter standard Bluetooth-blodtrykksmålere og støttede Omron-profiler.';

  @override
  String get bpMonitorsTitle => 'Bluetooth-blodtrykksmålere';

  @override
  String get bpMonitorsNone =>
      'Ingen måler lagret ennå. Legg til Hilo-mansjetten, Omron- eller standard-Bluetooth-måleren.';

  @override
  String get bpMonitorAdd => 'Legg til måler';

  @override
  String get bpMonitorKindMemory => 'Omron eller standard';

  @override
  String get bpMonitorKindHiloCuff => 'Hilo-mansjett';

  @override
  String get bpMonitorKindOmron => 'Omron eller Bluetooth-blodtrykksmåler';

  @override
  String get bpMonitorLive => 'Måler på forespørsel';

  @override
  String get bpMonitorMemory => 'Leser lagrede målinger';

  @override
  String get bpMonitorModel => 'Målermodell';

  @override
  String get bpMonitorStandard => 'Standard Bluetooth-blodtrykksmåler';

  @override
  String get bpMonitorFound => 'Funnet måler';

  @override
  String get bpMonitorSearch => 'Søk etter målere';

  @override
  String get bpMonitorNoneFound =>
      'Ingen måler funnet. Slå på Bluetooth og vekk måleren.';

  @override
  String get bpMonitorChoose => 'Hvilken måler måler du med?';

  @override
  String get plusBpBle => 'Blodtrykk via Bluetooth';

  @override
  String get plusBpBleHint =>
      'Mål med den lagrede måleren eller hent målingene';

  @override
  String get sleepEcgTitle => 'Record sleep';

  @override
  String get sleepEcgHint => 'ECG and movement with Polar H10';

  @override
  String get sleepEcgDescription =>
      'Registrerer samtidig EKG ved 130 Hz og bevegelse i tre akser ved 25 Hz. Bruk Polar H10 og hold iPhone innenfor Bluetooth-rekkevidde. Beregning av søvnfaser er valgfri og kjøres separat; pustefrekvens og medisinske funn beregnes ikke.';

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
      'Rådata fra nattens EKG- og bevegelsesopptak. Du kan starte et eksperimentelt estimat av søvnfaser separat. Pustefrekvens og medisinske funn beregnes ikke.';

  @override
  String get sleepEcgExportRaw => 'Export raw ECG + movement CSVs';

  @override
  String get sleepEcgStagesTitle => 'Estimerte søvnfaser';

  @override
  String get sleepEcgStagesButton => 'Beregn søvnfaser';

  @override
  String get sleepEcgStagesAgain => 'Beregn på nytt';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Eksperimentelt estimat fra Polar H10-EKG med en forskningsmodell som bare bruker EKG. N1 og N2 grupperes som lett søvn. Dette er ikke en PSG- eller medisinsk måling.';

  @override
  String get sleepEcgStagesWorking => 'Beregner søvnfaser…';

  @override
  String get sleepEcgStagesFailed =>
      'Kunne ikke beregne søvnfasene. Kontroller at opptaket er fullført, og prøv igjen.';

  @override
  String get replacementPreviewTitle => 'Se over erstatningsøkten';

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
    return 'Beregnet fra $count nylige økter i denne idretten: $sampleCount med rå pulsdata sortert i sonene dine, $averageCount bare med snittpuls.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Brukbare nylige økter i denne idretten: $count. Det er for få for din personlige historikk, så Fjelia bruker et forsiktig anslag for idretten.';
  }

  @override
  String get replacementFallbackEstimate =>
      'Det finnes for lite nylig treningsdata for denne idretten. Varigheten er et forsiktig anslag.';

  @override
  String get replacementEstimateDisclaimer =>
      'Varigheten anslår en lignende belastning på hjerte og kretsløp. Teknikk, muskelbelastning og mekanisk belastning kan likevel være forskjellig.';

  @override
  String get replacementRestSuggestion =>
      'Hvile kan være det beste valget for treningsplanen din nå.';

  @override
  String get replacementObjectiveRecovery => 'Restitusjon';

  @override
  String get replacementObjectiveBase => 'Grunnutholdenhet';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Terskel';

  @override
  String get replacementObjectiveVo2 => 'VO₂maks';

  @override
  String get replacementObjectiveLong => 'Lang utholdenhet';

  @override
  String get replacementWarningNoHistory =>
      'Det finnes for lite nylig belastningshistorikk for denne idretten.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Brukbare nylige økter i denne idretten: $count av 5 nødvendige. Varigheten er et forsiktig anslag.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Drag og pauser beholdes som planlagt, derfor er erstatningen lengre enn den beregnede varigheten.';

  @override
  String get replacementWarningRunningStructure =>
      'Dragene ville gått over grensen for løping. Fjelia foreslår i stedet en rolig løpetur innenfor grensen.';

  @override
  String get replacementWarningRunningCap =>
      'Løpsmengden er begrenset forsiktig for å holde den mekaniske belastningen nede.';

  @override
  String get replacementWarningLong =>
      'Lange økter kan ikke erstattes helt av en annen idrett. Sjekk varigheten, eller velg hvile.';

  @override
  String get replacementWarningRace =>
      'Denne økten har konkurranseprioritet; den idrettsspesifikke nytten blir kanskje ikke bevart.';

  @override
  String get replacementWarningSwim =>
      'Noe av den aerobe stimulansen overføres, men ikke svømmeteknikk eller idrettsspesifikk muskelbelastning.';

  @override
  String get replacementWarningStrength =>
      'Styrke- og utholdenhetsøkter er ikke likeverdige og kan ikke gi samme treningseffekt.';

  @override
  String get replacementWarningNearby =>
      'En annen hard økt ligger innenfor 72 timer. Sjekk restitusjon og avstand mellom øktene.';

  @override
  String get replacementWarningWeekly =>
      'Denne økten utgjør en stor del av den øvrige planlagte treningsbelastningen denne uken.';

  @override
  String get replacementWarningLowRecovery =>
      'Den sist lagrede restitusjonsverdien din er lav. Vurder å senke intensiteten eller hvile.';

  @override
  String get replacementWarningRecentVolume =>
      'Treningsbelastningen din de siste sju dagene er tydelig høyere enn i de sju dagene før.';

  @override
  String replacementPartial(int minutes) {
    return 'For en lignende belastning ville det trengs omtrent $minutes min. Denne erstatningen dekker bare en del av den opprinnelige økten.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Den lengste økten din i denne idretten de siste 60 dagene varte $minutes min, så erstatningen er høyst omtrent 10 % lengre: musklene dine er ennå ikke vant til mer i denne idretten.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'Du har ikke trent denne idretten de siste 60 dagene, så erstatningen varer høyst 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'Intervallene får ikke plass innenfor denne grensen. Fjelia foreslår i stedet en rolig økt innenfor grensen.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Bare $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'TRENINGSMÅL';

  @override
  String get replacementPreviewWarnings => 'MERKNADER TIL PLANEN';

  @override
  String get skipReasonReplaced => 'Erstattet med en annen idrett';

  @override
  String get skipReasonRestInstead => 'Hvile i stedet for erstatning';

  @override
  String replacesWorkout(String title) {
    return 'Erstatter: $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Erstattet av: $title';
  }

  @override
  String get adaptationReadiness => 'Tilpasset dagsformen din.';

  @override
  String get adaptationMorningCheck => 'Tilpasset av morgensjekken av planen.';

  @override
  String get corosPushNote =>
      'Synkroniser COROS med klokken etter sending. En endret eller flyttet økt erstatter den forrige i Training Hub.';

  @override
  String get polarPushNote =>
      'Bruker pulssonene i Polar-sportsprofilen din; sjekk at de stemmer med Fjelia. Én økt: 16:00. To økter: 09:00 og 18:00. Synkroniser Polar Flow med klokken etter sending.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'Den fjernes også fra kalenderen din i $platforms. Ingenting legges til for å ta den igjen.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider tar ikke imot styrkeøvelser fra Fjelia. Del listen og legg den inn i $provider-appen.';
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
  String get metricRespRate => 'Pustefrekvens';

  @override
  String get metricSkinTemp => 'Hudtemperatur';

  @override
  String get metricTonightSleep => 'Søvnbehov';

  @override
  String get metricMuscleMass => 'Muskelmasse';

  @override
  String get metricBmi => 'KMI';

  @override
  String get metricBodyWater => 'Kroppsvann';

  @override
  String get metricProtein => 'Protein';

  @override
  String get metricVisceralFat => 'Visceralt fett';

  @override
  String get metricBmr => 'Hvilemetabolisme';

  @override
  String get metricBoneMass => 'Benmasse';

  @override
  String get metricHintLower => 'Lavere er bedre';

  @override
  String get metricHintHigher => 'Høyere er bedre';

  @override
  String get metricHintUsual => 'Innenfor ditt vanlige område er bedre';

  @override
  String get metricHintSteps => 'Jobb mot ditt daglige skrittmål';

  @override
  String get metricHintSleep => 'Sikt mot anbefalt søvnlengde';

  @override
  String metricPeriodDays(int days) {
    return '$days dager';
  }

  @override
  String metricAvgShort(int days) {
    return 'Snitt $days d';
  }

  @override
  String metricAvgLegend(int days) {
    return 'Snitt $days dager';
  }

  @override
  String get metricAverage => 'Snitt';

  @override
  String get metricRecommended => 'for i natt';

  @override
  String get metricStepGoal => '/ 10 000 skritt';

  @override
  String get unitSteps => 'skritt';

  @override
  String get briefingReadMore => 'les mer';

  @override
  String get briefingShowLess => 'vis mindre';

  @override
  String get hrvSeriesSleep => 'Søvn';

  @override
  String get hrvSeriesBefore => 'Før trening';

  @override
  String get hrvSeriesAfter => 'Etter trening';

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
    return 'Sammenlignbare øktpar: $pairs · medianendring $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'eldre måling, kvalitet ikke registrert';

  @override
  String hrvEndedBefore(String time) {
    return 'sluttet $time før økten';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time etter økten';
  }

  @override
  String get hrvExtraAfter => 'ekstra måling etter økten';

  @override
  String get hrvNotAssigned => 'ikke knyttet til en økt';

  @override
  String get metricBaseline7 => '7 D BASIS';

  @override
  String get sportVirtualRide => 'Virtuell sykling';

  @override
  String get sportVirtualRun => 'Virtuell løping';

  @override
  String get sportMountainBike => 'Terrengsykling';

  @override
  String get activitySportKept =>
      'Endres bare i Fjelia og blir værende når aktiviteten synkroniseres igjen. Belastning, soner og statistikk bruker den nye sporten.';

  @override
  String get useOriginalSport => 'Bruk opprinnelig sport';

  @override
  String get markNotDone => 'Ikke gjort';

  @override
  String get markDoneTitle => 'Merk som gjort';

  @override
  String get markDoneWhich => 'Med hvilken aktivitet?';

  @override
  String get markDoneWithoutActivity => 'Uten aktivitet';

  @override
  String get plusAbsence => 'Fravær';

  @override
  String get plusAbsenceHint => 'Syk, ferie, off-season';

  @override
  String get absenceIllness => 'Syk';

  @override
  String get absenceInjury => 'Skadet';

  @override
  String get absenceVacation => 'Ferie';

  @override
  String get absenceOffseason => 'Off-season';

  @override
  String get absencePeriod => 'Velg datoer';

  @override
  String get absenceNote => 'Notat (valgfritt)';

  @override
  String get absenceExplain =>
      'Planlagte økter i perioden avlyses, og planen bygges på nytt rundt den. Etter sykdom eller skade er den første uken tilbake rolig og kort.';

  @override
  String get absenceSave => 'Legg inn fravær';

  @override
  String get absenceEntered => 'Lagt inn';

  @override
  String get absenceRemove => 'Fjern fravær';

  @override
  String get trainingWindowsTitle => 'Treningstider';

  @override
  String get trainingWindowsHint =>
      'Marker når du kan trene. Dager uten vindu blir hviledager, ingen økt planlegges lenger enn dagens lengste vindu, og påminnelsen kommer en time før det siste vinduet slutter.';

  @override
  String get trainingWindowsPaint => 'Kan trene';

  @override
  String get trainingWindowsErase => 'Ikke tid';

  @override
  String get trainingWindowsNotSet =>
      'Ikke satt: planen bruker hviledagene dine';

  @override
  String get trainingWindowsClear => 'Fjern alt';

  @override
  String get windowPresetMorning => 'Før jobb';

  @override
  String get windowPresetLunch => 'Lunsjpause';

  @override
  String get windowPresetEvening => 'Kveld';

  @override
  String get windowPresetWeekend => 'Helg';

  @override
  String get missedWorkoutWindowsNote =>
      'Med treningstider kommer påminnelsen en time før det siste vinduet slutter; dette klokkeslettet gjelder dager uten vindu.';

  @override
  String moveIntoAbsence(String kind) {
    return 'Den dagen er i fraværet ditt ($kind). Velg en annen dag.';
  }

  @override
  String get absenceOpenEnd => 'Slutt ikke kjent ennå';

  @override
  String get absenceOpenEndHint =>
      'Fjelia holder dagene frie én etter én til du sier at du er frisk igjen.';

  @override
  String absenceSince(String date) {
    return 'Siden $date';
  }

  @override
  String get absenceFitAgain => 'Frisk igjen';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Siden $date (dag $days). Øktene forblir avlyst dag for dag; når du er frisk igjen, er den første uken rolig.';
  }

  @override
  String get ownKeys => 'Egne nøkler';

  @override
  String get ownKeysIntro =>
      'Fjelia CE bruker dine egne nøkler for disse tjenestene. De blir på denne telefonen og sendes bare til tjenesten de hører til.';

  @override
  String get ownKeysGet => 'Hent nøkkel';

  @override
  String get ownKeysSaved => 'Lagret. Lagre et tomt felt for å fjerne den.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Opprett en AccessLink-klient og oppgi $url som omdirigerings-URL. Skriv deretter inn klient-ID og hemmelighet her; du logger inn med Polar-kontoen under Tilkoblinger.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Valgfritt: én værkilde til i tillegg til Open-Meteo og Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'AI-nøkler legges inn under $section.';
  }

  @override
  String get aiOnboardingMoreBodyCloud =>
      'Din egen skyleverandør med API-nøkkel';

  @override
  String get raceLibraryWhichDistance => 'Hvilken distanse?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Fylt ut fra løpsbiblioteket ($source). Sjekk arrangørens nettside før du melder deg på.';
  }

  @override
  String get hrZoneTrendsTitle => 'Pulssoner over tid';

  @override
  String get hrZoneTrendsHint =>
      'Tid i Z1–Z5 over uker og måneder, sammenlignet med planen din';

  @override
  String hrZoneWindowDays(int count) {
    return '$count dager';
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
  String get hrZoneAllSports => 'Alle idretter';

  @override
  String get hrZoneOtherSports => 'Andre idretter';

  @override
  String get hrZoneNoHr => 'Ingen puls';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr med puls av $total treningstid ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Økter: $count';
  }

  @override
  String get hrZonePartial => 'Perioden er ikke ferdig';

  @override
  String get hrZoneMixedSports =>
      'Alle idretter samlet: sonegrensene er ulike for hver idrett.';

  @override
  String get hrZoneHistoricalNote =>
      'Hver økt beholder sonene som gjaldt da den ble registrert.';

  @override
  String get hrZoneEmpty => 'Ingen økter med puls i denne perioden.';

  @override
  String get hrZoneTapHint => 'Trykk på en søyle for nøyaktige tider.';

  @override
  String get hrZoneCompareTitle => 'Siste 28 dager mot de 28 før';

  @override
  String get hrZoneTrainingTime => 'Treningstid';

  @override
  String get hrZoneCoverageLabel => 'Pulsdekning';

  @override
  String get hrZonePerZone => 'Per sone';

  @override
  String get hrZoneObservationsNote =>
      'Observasjoner, ikke vurderinger: hva de betyr, avhenger av målet ditt, fasen og restitusjonen.';

  @override
  String get hrZoneObsInsufficient =>
      'For lite pulstid i en av de to periodene til å sammenligne.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'Treningstiden økte med $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'Treningstiden gikk ned med $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady => 'Treningstiden var omtrent den samme.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'Tiden i Z4+Z5 økte mens den samlede treningstiden også økte.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'Tiden i Z4+Z5 økte mens den samlede treningstiden gikk ned.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'Tiden i Z4+Z5 økte ved omtrent samme treningstid.';

  @override
  String get hrZoneObsHardDown => 'Tiden i Z4+Z5 gikk ned.';

  @override
  String get hrZoneObsEasyShareUp =>
      'Rolig tid (Z1+Z2) er en større del av pulstiden.';

  @override
  String get hrZoneObsEasyShareDown =>
      'Rolig tid (Z1+Z2) er en mindre del av pulstiden.';

  @override
  String get hrZoneObsMiddleUp => 'Tiden i Z3 økte.';

  @override
  String get hrZoneObsMiddleDown => 'Tiden i Z3 gikk ned.';

  @override
  String get hrZoneObsCoverage =>
      'Pulsdekningen er ulik mellom periodene: en del av en endring kan skyldes manglende data.';

  @override
  String get hrZonePlanTitle => 'Planlagt og registrert';

  @override
  String get hrZoneThisWeek => 'Denne uken';

  @override
  String get hrZoneLastWeek => 'Forrige uke';

  @override
  String get hrZonePlanned => 'Planlagt';

  @override
  String get hrZoneRecorded => 'Registrert';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Sammenlignbare: $comparable av $total planlagte økter';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Gått glipp av: $count (holdt utenfor den planlagte tiden)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Planlagt etter watt: $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Planlagt etter tempo: $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Uten pulsmål: $count';
  }

  @override
  String get hrZonePlanNone =>
      'Ingen sammenlignbare planlagte økter denne uken.';

  @override
  String get hrZoneDeviation => 'Tydelig forskjell';

  @override
  String get hrZonePlanNote =>
      'Bare økter planlagt i pulssoner sammenlignes; den registrerte tiden kommer fra de samme idrettene.';

  @override
  String get hrZoneBoundsTitle => 'Brukte soner';

  @override
  String get hrZoneHistoryTitle => 'Sonegrenser over tid';

  @override
  String hrZoneSince(String date) {
    return 'fra $date';
  }

  @override
  String get hrZoneFromStart => 'fra starten';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % lett';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time med puls';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m denne uken';
  }

  @override
  String get myZones => 'Mine soner';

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
  String get muscleQuads => 'Lårforside';

  @override
  String get muscleHamstrings => 'Hamstrings';

  @override
  String get muscleGlutes => 'Sete';

  @override
  String get muscleCalves => 'Legger';

  @override
  String get muscleAdductors => 'Adduktorer';

  @override
  String get muscleCore => 'Kjerne';

  @override
  String get muscleObliques => 'Skrå magemuskler';

  @override
  String get muscleLowerBack => 'Korsrygg';

  @override
  String get muscleLats => 'Latissimus';

  @override
  String get muscleUpperBack => 'Øvre rygg';

  @override
  String get muscleChest => 'Bryst';

  @override
  String get muscleShoulders => 'Skuldre';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleForearms => 'Underarmer';

  @override
  String get pinnedNote => 'Festet notat';

  @override
  String get pinnedNoteHint =>
      'Vises hver gang du gjør denne øvelsen, i hver økt.';

  @override
  String get searchYoutube => 'Søk på YouTube';

  @override
  String get searchYoutubeHint =>
      'Åpner YouTube med navnet på øvelsen. Ingenting annet forlater appen.';

  @override
  String get exerciseVideos => 'Videoer';

  @override
  String get exerciseVideosHint =>
      'Funnet på YouTube bare med navnet på øvelsen. Trykk på en for å se den.';

  @override
  String get workoutNote => 'Øktnotat';

  @override
  String get exerciseNoteToday => 'Notat for i dag';

  @override
  String get routineNote => 'Rutinenotat';

  @override
  String get routineNoteHint =>
      'Vises i treningsmodus hver gang du starter denne økten.';

  @override
  String get quickStartEmpty =>
      'Ingen øvelser ennå. Legg til hver når du starter den.';

  @override
  String get plusQuickStrength => 'Fri styrke';

  @override
  String get plusQuickStrengthHint => 'Treningsmodus uten plan';

  @override
  String get reflectionTitle => 'Refleksjon';

  @override
  String get reflectionPrompt => 'Hvordan gikk det? Noen ord hjelper treneren.';

  @override
  String get reflectionFeltStrong => 'Følte meg sterk';

  @override
  String get reflectionLegsHeavy => 'Tunge bein';

  @override
  String get reflectionTired => 'Sliten';

  @override
  String get reflectionSleptBadly => 'Sov dårlig';

  @override
  String get reflectionPain => 'Noe gjorde vondt';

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
      'Ingenting kom inn for denne natten. Ha på klokken eller ringen om natten og synkroniser – natten vises når en kilde sender den.';

  @override
  String get metricGapDay =>
      'Ingenting har kommet inn for denne dagen ennå. Synkroniser for å hente det; disse verdiene kommer fra klokken i løpet av dagen.';

  @override
  String metricGapLast(String value, String date) {
    return 'Siste måling: $value den $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'Ingen søvn registrert for $date';
  }

  @override
  String get coachMessage => 'Melding fra FjeliaAI';

  @override
  String coachDayTitle(String date) {
    return '$date · Oversikt';
  }

  @override
  String get coachDayEmpty =>
      'FjeliaAI la ikke igjen noen briefing denne dagen.';

  @override
  String get coachDayKept => 'Briefinger lagres i 400 dager på denne enheten.';

  @override
  String coachDayOverview(int count) {
    return 'Dagsoversikt ($count)';
  }

  @override
  String get coachDayMessages => 'Meldinger fra FjeliaAI i løpet av dagen';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro: når stresset ditt stiger tydelig eller energien blir lav, sendes dagens verdier og helsesammendraget til Fjelia AI Pro, som legger igjen en kort melding på Hjem. Maks 3 om dagen, ingen varsler.';

  @override
  String get proBriefing => 'FjeliaAI skriver briefingen';

  @override
  String get proBriefingHint =>
      'FjeliaPro: Fjelia AI Pro (den lille modellen) skriver briefingene dine i stedet for Apple Intelligence. Beredskap, plan og helseoversikt sendes til Fjelia AI Pro (Mistral i EU, OpenAI som reserve). Svarer den ikke, skriver Apple Intelligence den som før.';

  @override
  String get homeSky => 'Værhimmel på Hjem';

  @override
  String get homeSkyHint =>
      'En myk himmel øverst på Hjem som følger dagens vær og tiden på døgnet.';

  @override
  String get syncComputers => 'Datamaskiner';

  @override
  String get syncComputersSubtitle =>
      'Synkroniser med Fjelia på en Mac eller PC';

  @override
  String get syncComputersFooter =>
      'Datamaskinen får en kopi av aktivitetene, planene og helsedataene dine over det lokale nettverket, og via internett hvis du tillater det nedenfor.';

  @override
  String get syncOverInternet => 'Synkroniser via internett';

  @override
  String get syncOverInternetHint =>
      'Når datamaskinen ikke er på samme nettverk, går treningen din til den via Fjelias relé, ende-til-ende-kryptert. Bilder og videoer venter på det lokale nettverket.';

  @override
  String get syncViaInternet =>
      'Ikke på samme nettverk: treningen din går til den via internett.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sender via internett … $countString endringer sendt';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sist sendt via internett $when · $countString endringer';
  }

  @override
  String get syncPairComputer => 'Koble til en datamaskin';

  @override
  String get syncScanHint =>
      'Åpne Fjelia på datamaskinen og velg Koble til telefon. Skann deretter koden som vises.';

  @override
  String get syncNotAPairingCode => 'Dette er ikke en Fjelia-tilkoblingskode.';

  @override
  String get syncNow => 'Synkroniser nå';

  @override
  String get syncUnpair => 'Koble fra';

  @override
  String syncUnpairTitle(String name) {
    return 'Koble fra $name?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name beholder dataene den allerede har, men får ikke flere endringer fra denne telefonen.';
  }

  @override
  String syncInProgress(int count) {
    return 'Synkroniserer … $count endringer sendt';
  }

  @override
  String syncDone(int count) {
    return 'Oppdatert · $count endringer sendt';
  }

  @override
  String get syncUnreachable =>
      'Får ikke kontakt med datamaskinen. Sjekk at Fjelia er åpen der og at begge enhetene er på samme nettverk.';

  @override
  String get syncCodeExpired =>
      'Koden er ikke lenger gyldig. Vis en ny kode på datamaskinen.';

  @override
  String get syncUpdateBoth =>
      'Oppdater Fjelia på begge enhetene, og synkroniser på nytt.';

  @override
  String get syncPairAgain =>
      'Datamaskinen kjenner ikke lenger denne telefonen. Koble den til på nytt.';

  @override
  String get syncNoComputers => 'Ingen datamaskin tilkoblet ennå.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'Oppdatert · $sent sendt, $received mottatt';
  }

  @override
  String get thresholdSourceLab => 'Laboratorietest';

  @override
  String get gearTitle => 'Utstyr';

  @override
  String get gearEmpty =>
      'Legg til sko og sykler for å se hvor langt de har gått og når de bør byttes.';

  @override
  String get gearAdd => 'Legg til utstyr';

  @override
  String get gearEdit => 'Rediger utstyr';

  @override
  String get gearKindShoes => 'Sko';

  @override
  String get gearKindBike => 'Sykkel';

  @override
  String get gearKindOther => 'Annet';

  @override
  String get gearName => 'Navn';

  @override
  String get gearBrand => 'Merke';

  @override
  String get gearStartKm => 'Distanse før Fjelia (km)';

  @override
  String get gearRetireAt => 'Bytt ved (km)';

  @override
  String get gearDefault =>
      'Tell hver løpetur eller sykkeltur for dette med mindre noe annet er valgt';

  @override
  String get gearRetire => 'Pensjoner';

  @override
  String get gearUseAgain => 'Bruk igjen';

  @override
  String get gearRetired => 'Pensjonert';

  @override
  String gearLeft(int km, int limit) {
    return '$km km igjen av $limit';
  }

  @override
  String gearDue(int limit) {
    return 'På tide å bytte: over $limit km';
  }

  @override
  String gearActivities(int count) {
    return '$count aktiviteter';
  }

  @override
  String get gearNone => 'Ingen';

  @override
  String get diaryTitle => 'Dagbok';

  @override
  String get diaryEmpty =>
      'Notater om aktiviteter, økter og hvordan en økt føltes, samles her på ett sted.';

  @override
  String get diarySearch => 'Søk i notater';

  @override
  String get diaryKindActivity => 'Aktivitetsnotat';

  @override
  String get diaryKindSession => 'Øktnotat';

  @override
  String get diaryKindFeeling => 'Slik føltes det';

  @override
  String get diaryKindCoach => 'Notat til treneren';

  @override
  String get diaryKindAbsence => 'Fravær';

  @override
  String get diaryKindEcg => 'EKG-notat';

  @override
  String diaryEffort(int n) {
    return 'Anstrengelse $n av 10';
  }

  @override
  String get diaryNoResults => 'Ingen notater inneholder det.';

  @override
  String get labTitle => 'Laboratorietester';

  @override
  String get labEmpty =>
      'Legg inn en laktat-trinntest for å finne aerob og anaerob terskel.';

  @override
  String get labEnter => 'Legg inn en test';

  @override
  String get labBike => 'Sykkel';

  @override
  String get labRun => 'Løp';

  @override
  String get labPower => 'Watt (W)';

  @override
  String get labPace => 'Tempo (min:s per km)';

  @override
  String get labHr => 'Puls';

  @override
  String get labLactate => 'Laktat (mmol/l)';

  @override
  String get labAddStep => 'Legg til trinn';

  @override
  String get labSave => 'Lagre test';

  @override
  String get labLt1 => 'Aerob terskel (LT1)';

  @override
  String get labLt2 => 'Anaerob terskel (LT2)';

  @override
  String get labUse => 'Bruk som terskler';

  @override
  String get labUsed => 'Lagret i tersklene dine.';

  @override
  String get labDelete => 'Slett test';

  @override
  String get labTooFew => 'Minst tre trinn trengs.';

  @override
  String get labExplain =>
      'LT1 er der laktat først stiger 0,5 mmol/l over hvile; LT2 der det begynner å stige bratt. Rolig trening holdes under LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Synkroniserer… $sent av $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Sist synkronisert $when';
  }

  @override
  String get courseTitle => 'Løype';

  @override
  String get courseAdd => 'Legg til løypa';

  @override
  String get courseAddHint =>
      'Mange løp har løypa i løpsbiblioteket, med matstasjoner og tidsgrenser. Ellers legg til arrangørens GPX-fil.';

  @override
  String get courseFromLibrary => 'Finn i løpsbiblioteket';

  @override
  String get courseFromFile => 'Åpne GPX-fil';

  @override
  String get courseNoLibraryCourse => 'Ingen løype i biblioteket';

  @override
  String get courseNotFetched =>
      'Arrangørens løype kunne ikke hentes. Prøv igjen, eller legg til GPX-filen selv.';

  @override
  String get courseUnreadable => 'Det er ingen løype i denne filen.';

  @override
  String get courseNoElevation =>
      'Denne løypa har ingen høyder, så stigningene kan ikke vises. Prøv arrangørens fil.';

  @override
  String get courseDistance => 'Distanse';

  @override
  String get courseClimb => 'Stigning';

  @override
  String get courseDescent => 'Nedstigning';

  @override
  String get courseEffort => 'Innsats';

  @override
  String get courseEffortNote => 'km + stigning / 100 (ITRA)';

  @override
  String get courseSteep => 'Bratte partier';

  @override
  String get courseSteepNote => 'bratteste 5 % av 100 m';

  @override
  String get courseHighest => 'Høyeste punkt';

  @override
  String get courseClimbs => 'Stigninger';

  @override
  String courseClimbsCount(int count) {
    return '$count på 50 m eller mer';
  }

  @override
  String get courseNoClimbs => 'Ingen stigning på 50 m eller mer';

  @override
  String get courseGradients => 'Helninger';

  @override
  String get courseBandSteepDown => 'Bratt ned';

  @override
  String get courseBandDown => 'Ned';

  @override
  String get courseBandGentlyDown => 'Svakt ned';

  @override
  String get courseBandFlat => 'Flatt';

  @override
  String get courseBandGentlyUp => 'Svakt opp';

  @override
  String get courseBandUp => 'Opp';

  @override
  String get courseBandSteepUp => 'Bratt opp';

  @override
  String get coursePlan => 'Ditt løp';

  @override
  String get coursePlanFrom =>
      'Fra løpene dine i bakker de siste seks månedene';

  @override
  String get coursePlanNeedsRuns =>
      'Ta opp noen løp med høyde i bakker: tiden din i løypa regnes ut fra dem.';

  @override
  String get courseFinish => 'Mål';

  @override
  String get courseArrival => 'Ankomst';

  @override
  String get courseSetStart => 'Angi start';

  @override
  String courseStartAt(String time) {
    return 'Start $time';
  }

  @override
  String get courseLegTo => 'Til';

  @override
  String get courseLeg => 'Etappe';

  @override
  String get courseTotal => 'Totalt';

  @override
  String get courseCutoff => 'Tidsgrense';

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
      'Tid i bevegelse i ditt tempo i hver helning, senket for løpets lengde, mørket og varmen du oppgir, med pausene dine ved matstasjonene.';

  @override
  String get coursePace => 'Ditt tempo i bakker';

  @override
  String coursePaceNote(String pace) {
    return 'Helningsjustert tempo $pace · helninger under 2 km bruker Minetti-formelen';
  }

  @override
  String get courseProTeaser =>
      'Sluttiden din, tiden ved hvert kontrollpunkt og marginen til hver tidsgrense ut fra dine egne løp i bakker.';

  @override
  String get courseCheckpoints => 'Kontrollpunkter';

  @override
  String get courseCheckpointAdd => 'Legg til kontrollpunkt';

  @override
  String get courseCheckpointName => 'Navn';

  @override
  String get courseCutoffAfterStart => 'Tidsgrense (t:mm etter start)';

  @override
  String get courseSetStartFirst =>
      'Angi starttiden for å legge inn tidsgrenser.';

  @override
  String get courseReplace => 'Erstatt løype';

  @override
  String get courseRemove => 'Fjern løype';

  @override
  String get courseSearchLibrary => 'Løpsnavn eller sted';

  @override
  String get courseNoRaceFound =>
      'Fant ikke noe løp. Prøv stedet, eller legg til GPX-filen selv.';

  @override
  String courseAidStations(int count) {
    return '$count matstasjoner';
  }

  @override
  String courseRun(String km) {
    return '$km km løpt';
  }

  @override
  String get courseRaceDay => 'Løpsdag';

  @override
  String get courseHigh => 'Forventet høyeste temperatur (°C)';

  @override
  String get courseHighNote =>
      'Over 15 °C senker hver grad dagslyset med omtrent 0,55 % (0,34–0,77 %, Wegelin & Hoffman 2011).';

  @override
  String get courseNight => 'Langsommere i mørket';

  @override
  String get courseNightNote =>
      'Ditt eget anslag: hvor mye langsommere du løper med hodelykt.';

  @override
  String get courseStop => 'Minutter ved hver matstasjon';

  @override
  String courseInDark(String time) {
    return '$time i mørket';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g karbohydrat, $fluid ml, $sodium mg natrium i timen';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => 'Klar for denne løypa?';

  @override
  String get courseReadinessNote =>
      'Løpene dine de siste åtte ukene ved siden av det løypa krever.';

  @override
  String get courseLongestRun => 'Lengste løp';

  @override
  String get courseWeekClimb => 'Mest stigning på en uke';

  @override
  String get courseBiggestClimb => 'Største stigning i ett strekk';

  @override
  String get courseBiggestDescent => 'Største nedstigning i ett strekk';

  @override
  String courseVersus(String you, String course) {
    return '$you · løype $course';
  }

  @override
  String get courseResult => 'Planlagt og løpt';

  @override
  String get courseResultNote =>
      'Hvert kontrollpunkt ved samme andel av klokkas distanse som av løypas.';

  @override
  String courseFaster(String time) {
    return '$time raskere';
  }

  @override
  String courseSlower(String time) {
    return '$time saktere';
  }

  @override
  String get crewCard => 'Crew-kort';

  @override
  String get crewCheckpoint => 'Kontrollpunkt';

  @override
  String get crewUpDown => 'Opp / ned';

  @override
  String get crewDue => 'Forventet';

  @override
  String get crewHandOver => 'Lever for neste etappe';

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
    return '$carbs g karbohydrat · $litres l · $sodium mg natrium';
  }

  @override
  String get crewFooter => 'Planlagt med Fjelia ut fra mine egne løp i bakker.';

  @override
  String get messagesTitle => 'Meldinger';

  @override
  String get messagesEmpty =>
      'Du og treneren din blir kjent når denne telefonen synkroniserer i nærheten av trenerens datamaskin. Etterpå kan dere skrive til hverandre fra hvor som helst.';

  @override
  String get messagesNoThreads => 'Ingen meldinger ennå.';

  @override
  String messagesWriteTo(String name) {
    return 'Skriv til $name';
  }

  @override
  String get messagesYourName => 'Navnet ditt';

  @override
  String get messagesYourNameHelp => 'Navnet treneren og gruppen din ser.';

  @override
  String get messagesHint => 'Melding';

  @override
  String get messagesSend => 'Send';

  @override
  String get messagesWaiting => 'venter på å bli sendt';

  @override
  String get messagesLeaveGroup => 'Forlat gruppen';

  @override
  String get messagesGone => 'Du er ikke lenger med i denne gruppen.';

  @override
  String get messagesYou => 'Du';

  @override
  String messagesStarted(String who, String title) {
    return '$who opprettet «$title»';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who la til $names';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who fjernet $names';
  }

  @override
  String messagesLeft(String who) {
    return '$who forlot gruppen';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who ga gruppen nytt navn: «$title»';
  }

  @override
  String get messagesPrivacy =>
      'Kryptert på denne telefonen for hver enhet i samtalen. Fjelias server sender bare meldingene videre og kan ikke lese dem.';

  @override
  String get messagesRecovery => 'Gjenopprettingskode';

  @override
  String get messagesRecoveryMake => 'Lag en ny gjenopprettingskode';

  @override
  String get messagesRecoveryHelp =>
      'Hvis denne telefonen blir borte, fortsetter en ny som deg med denne koden: treneren din, gruppene dine, de neste meldingene dine. En ny kode gjør den gamle ugyldig.';

  @override
  String get messagesRecoveryShown =>
      'Skriv ned koden eller lagre den i passordbehandleren din. Den vises bare nå.';

  @override
  String get messagesRecoveryUnreachable =>
      'Ingen forbindelse til Fjelias server. Prøv igjen senere.';

  @override
  String get messagesRestore => 'Jeg har en gjenopprettingskode';

  @override
  String get messagesRestoreHint => 'Gjenopprettingskode';

  @override
  String get messagesRestoreWrong => 'Koden ble ikke funnet eller passer ikke.';

  @override
  String get messagesCopy => 'Kopier';

  @override
  String get messagesDone => 'Ferdig';

  @override
  String get coachingTitle => 'Coaching';

  @override
  String get coachingSubtitle => 'Treneren din og hva de ser';

  @override
  String get coachingNone =>
      'Ingen trener ennå. Når en trener inviterer deg, åpner du lenken deres her.';

  @override
  String get coachingJoin => 'Bli med hos en trener';

  @override
  String get coachingJoinHelp =>
      'Lim inn invitasjonslenken treneren sendte deg.';

  @override
  String get coachingNotInvite => 'Dette er ikke en Fjelia-coachinginvitasjon.';

  @override
  String get coachingOwnInvite => 'Denne invitasjonen er din egen.';

  @override
  String get coachingCoachUnknown =>
      'Enhetene til denne treneren er ikke kjent ennå. Be dem åpne Fjelia, og prøv igjen.';

  @override
  String get coachingUnreachable =>
      'Fjelias server kan ikke nås. Prøv igjen når du er på nett.';

  @override
  String coachingConsentTitle(String name) {
    return 'Vil du trenes av $name?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name har invitert deg. Velg hva $name får se. Du kan endre det eller avslutte når som helst.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Helse, EKG og ernæring er helsedata: de når bare $name hvis du slår dem på.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Kryptert på denne telefonen for enhetene til $name. Fjelias server sender det bare videre og kan ikke lese det.';
  }

  @override
  String coachingConsentCode(String name) {
    return 'Skjermen til $name viser denne koden. Les den opp, ansikt til ansikt eller på telefon:';
  }

  @override
  String get coachingConsentShare => 'Del og send';

  @override
  String get coachingCancel => 'Avbryt';

  @override
  String get coachingContinue => 'Fortsett';

  @override
  String coachingReadCode(String name, String code) {
    return 'Les denne koden for $name: $code. Når $name godtar, ser de det du valgte.';
  }

  @override
  String coachingWaiting(String name) {
    return 'Venter på at $name godtar';
  }

  @override
  String coachingSince(String date) {
    return 'Trent siden $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Avsluttet $date';
  }

  @override
  String coachingShares(String name) {
    return 'Hva $name ser';
  }

  @override
  String get coachingEnd => 'Avslutt coaching';

  @override
  String coachingEndConfirm(String name) {
    return 'Avslutte coaching med $name?';
  }

  @override
  String coachingEndBody(String name) {
    return 'Ikke noe nytt når $name. Det de allerede har fått, blir hos dem.';
  }

  @override
  String get coachingEndAction => 'Avslutt';

  @override
  String get coachingScopePlan => 'Plan';

  @override
  String get coachingScopeActivities => 'Aktiviteter';

  @override
  String get coachingScopeHealth => 'Helse';

  @override
  String get coachingScopeEcg => 'EKG';

  @override
  String get coachingScopeNutrition => 'Ernæring';

  @override
  String get coachingScopeAiCoach => 'FjeliaAI-notater';

  @override
  String get coachingScopeMedia => 'Bilder og filer';

  @override
  String get messagesChoosePhoto => 'Velg bilde';

  @override
  String get messagesRemovePhoto => 'Fjern bilde';

  @override
  String get messagesRelayProblem =>
      'Fjelias server kan ikke sende meldinger videre akkurat nå. De venter på denne telefonen og sendes av seg selv så snart det går.';

  @override
  String get sessionComments => 'Kommentarer med treneren din';

  @override
  String get sessionCommentHint => 'Skriv til treneren din om denne økta';

  @override
  String coachingConsentAssistant(String name) {
    return '$name er assistenttrener: ser det du deler og kan kommentere, men endrer ikke planen din.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Del';

  @override
  String get messagesSavePhoto => 'Lagre i Bilder';

  @override
  String get messagesPhotoSaved => 'Lagret i Bilder.';

  @override
  String get messagesPhotoNotSaved =>
      'Ikke lagret. Fjelia trenger kanskje tillatelse til å legge til bilder (Innstillinger › Fjelia › Bilder).';

  @override
  String coachingAi(String name) {
    return 'La FjeliaAI analysere det for $name';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Dataene du deler går da gjennom Fjelia til en AI-leverandør, bare når $name spør FjeliaAI om deg. Av til du slår det på.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name har endret planen din';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Lagt til: $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Flyttet: $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Endret: $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Fjernet: $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Skjønner';

  @override
  String get coachPlanReply => 'Svar';

  @override
  String get notificationChannelMessages => 'Meldinger';

  @override
  String get relayNotificationPhoto => 'Bilde';

  @override
  String get coachingRecoveryNudgeTitle => 'Ta vare på en gjenopprettingskode';

  @override
  String get coachingRecoveryNudge =>
      'Mister du denne telefonen, tar koden med treningskoblingene og samtalene dine til en ny. Ingen andre kan gjenopprette dem for deg.';

  @override
  String get coachingNothingSent => 'Ingenting sendt ennå';

  @override
  String coachingLastSent(String when) {
    return 'Sist sendt $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Deling endret $day';
  }

  @override
  String get findCoachAsk => 'Be om coaching';

  @override
  String get findCoachReport => 'Rapporter';

  @override
  String get findCoachReported => 'Takk, noen i Fjelia ser på det.';

  @override
  String get messagesTakePhoto => 'Ta et bilde';

  @override
  String get findCoachQualifications => 'Lisenser og kvalifikasjoner';

  @override
  String get findCoachQualificationsNote =>
      'Slik treneren oppgir dem; ikke kontrollert av Fjelia.';

  @override
  String get directoryOrder =>
      'Rekkefølge: trenere som tar utøvere først, deretter stokket på nytt hver dag. Ingen betaler for en plass.';

  @override
  String get coachingMyCoaches => 'Mine trenere';

  @override
  String get askSend => 'Send forespørsel';

  @override
  String askNoteHint(String name) {
    return 'Noen ord til $name: målet ditt, erfaringen din (valgfritt)';
  }

  @override
  String get askSentTitle => 'Forespørsel sendt';

  @override
  String askSentBody(String name) {
    return '$name har forespørselen din nå. Du får en melding så snart $name sier ja; til da står $name under Mine trenere.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Kort';

  @override
  String get payTransfer => 'Bankoverføring';

  @override
  String get payInvoice => 'Faktura';

  @override
  String get payOther => 'Annet';

  @override
  String coachPayment(String methods) {
    return 'Betaling: $methods';
  }

  @override
  String get safePayTitle => 'Betal trygt';

  @override
  String get safePayBody =>
      'Fjelia håndterer ingen penger: du betaler treneren direkte. Betal måned for måned, aldri store beløp på forhånd, og velg helst betaling med kjøperbeskyttelse (PayPal varer og tjenester, kort).';

  @override
  String get verifiedBadge => 'Sjekket av Fjelia';

  @override
  String coachingMayChange(String name) {
    return 'Hva $name kan endre';
  }

  @override
  String get coachingWritePlan => 'Økter, løp, fravær';

  @override
  String get coachingWriteActivities => 'Tittel, idrett, styrkelogger';

  @override
  String get coachingWriteHealth => 'Pulssoner og terskler';

  @override
  String get addCoach => 'Legg til treneren din';

  @override
  String get addCoachTile => 'Med koden fra treneren din';

  @override
  String get addCoachHelp =>
      'Treneren din gir deg sin trenerkode. Skriv den inn for å se hvem det er og be om coaching.';

  @override
  String get addCoachCode => 'Trenerkode';

  @override
  String get addCoachFind => 'Finn trener';

  @override
  String get addCoachNotFound =>
      'Ingen trener har denne koden. Sjekk den med treneren din.';

  @override
  String get addCoachUnreachable =>
      'Fjelia kan ikke nås akkurat nå. Prøv igjen senere.';

  @override
  String get addCoachForCoaches =>
      'Er du trener? Fjelia for Mac gir deg trenerkoden din.';

  @override
  String get inviteCoachTitle => 'Er ikke treneren din på Fjelia ennå?';

  @override
  String get inviteCoach => 'Inviter treneren din';

  @override
  String inviteCoachText(String link) {
    return 'Jeg trener med Fjelia og vil gjerne at du trener meg med den. Det er gratis for meg, Fjelia tar ingenting av honoraret ditt, og du ser treningsdataene mine direkte. Slik fungerer det: $link';
  }

  @override
  String coachingEndForget(String name) {
    return 'Be også $name om å slette dataene mine';
  }

  @override
  String get bestPowerRide => 'Beste effekt, sykkel';

  @override
  String bestPowerYears(String year, String last) {
    return '$year mot $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Kritisk effekt $cp W · W′ $wPrime kJ i år';
  }

  @override
  String get addCoachOwnCode =>
      'Det er din egen trenerkode. Gi den til utøverne dine.';

  @override
  String get btwopBleConnection => 'Direkte Bluetooth-tilkobling';

  @override
  String get btwopConnectionTitle =>
      'Bluetooth-import for WHOOP-bånd (uoffisiell)';

  @override
  String get btwopBleIntro =>
      'Synkroniser sensorhistorikk direkte fra WHOOP-armbåndet ditt. Du trenger verken WHOOP-konto eller internett.';

  @override
  String get btwopPairingHint =>
      'Koble først fra WHOOP-appen og andre enheter. Sett armbåndet i paringsmodus og hold det i nærheten. Sjekk Bluetooth-tillatelsen og gamle paringer i telefoninnstillingene hvis det mislykkes.';

  @override
  String btwopLastSync(String date) {
    return 'Siste fullførte synkronisering: $date';
  }

  @override
  String get btwopDeepData => 'Aktiver ekstra WHOOP 5-data';

  @override
  String get btwopDeepDataHint =>
      'Skriver varige sensorinnstillinger til armbåndet ved neste synkronisering. Å slå dette av opphever ikke tidligere endringer.';

  @override
  String get btwopSyncNow => 'Synkroniser nå';

  @override
  String get btwopScanning => 'Søker etter WHOOP…';

  @override
  String get btwopConnecting => 'Kobler til og parer…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Lagrer historikk. Pakker: $frames; pulsmålinger: $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Overføring fullført. Lagrede pakker: $frames; pulsmålinger: $samples.';
  }

  @override
  String get btwopSyncError =>
      'Synkroniseringen ble ikke ferdig. Sjekk Bluetooth, ta på armbåndet, lukk WHOOP og prøv igjen. Lagrede blokker beholdes; ubekreftet historikk hentes igjen.';

  @override
  String btwopBattery(int percent) {
    return 'Batteri: $percent%';
  }

  @override
  String get btwopScan => 'Finn WHOOP';

  @override
  String get btwopDataLimits =>
      'Pulsen vises direkte, og gjenkjent historikk legges til pulsgrafen. Alle pakker, inkludert RR-intervaller og rå sensorer, lagres lokalt for senere dekoding. Søvnstadier, SpO₂ og restitusjon beregnes ikke ennå. Rå historikk blir på denne enheten.';

  @override
  String get btwopNoDevices =>
      'Ingen WHOOP funnet. Slå på paringsmodus og prøv igjen.';

  @override
  String get sleepReference => 'SØVNREFERANSE';

  @override
  String get sleepDeviceEstimate => 'ENHETENS ESTIMAT';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Automatisk sammenligning fra $nights tidligere netter; ikke et målt personlig søvnbehov.';
  }

  @override
  String get sleepReferenceDefault =>
      '8 t som referanse så lenge færre enn 14 netter er registrert.';

  @override
  String get sleepReferenceCaution =>
      'En lengre natt dokumenterer ikke full restitusjon etter gjentatt kort søvn.';

  @override
  String get sleepOwnModel => 'Fjelias søvnveiledning';

  @override
  String get sleepModelMissingTime =>
      'Søvnstart mangler; den historiske referansen brukes.';

  @override
  String get sleepModelSparse =>
      'For lite sammenlignbar historikk; referansen brukes.';

  @override
  String get sleepModelIncomplete =>
      'Søvn-/våkenhistorikken har hull; den historiske referansen brukes.';

  @override
  String get sleepModelAdjusted =>
      'Eksperimentell justering fra søvn-/våkenhistorikken din.';

  @override
  String sleepModelTime(String time) {
    return 'Sammenligning for søvn som starter $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Modellintervall: $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Søvn-/våkendekning i de foregående 24 t: $percent %.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Egnede kalibreringsnetter: $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'Personlig kalibrering er ufullstendig; modellen bruker referansetilstanden.';

  @override
  String get sleepModelSourceChanged =>
      'Et kildebytte avbrøt den personlige kalibreringen.';

  @override
  String get sleepModelLimited => 'Estimatet nådde modellens grense.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short av $count registrerte netter de siste 7 dagene var under referansen.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Enhetens estimat: $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Forskningsarkiv med Hilo BLE-rammer og produsentens blodtrykks- og pulsresultater. Et opptak kan omfatte mange rammer. Resultatene forblir uten tilknytning til de kobles eksplisitt. Lokal blodtrykksberegning er ikke tilgjengelig ennå.';

  @override
  String get hiloArchiveExportJson => 'Eksporter hele arkivet (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'Eksporter HEX / blodtrykk / puls (Markdown)';

  @override
  String get hiloArchiveImportJson =>
      'Importer arkiv eller opptaksmerknader (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'Denne separate forskningsdatabasen er ikke med i vanlig sikkerhetskopi eller enhetssynkronisering. Behold den fullstendige JSON-eksporten som sikkerhetskopi. Lagringsfeil vises her; Hilo-synkroniseringen fortsetter uendret.';

  @override
  String get chestStrapReminderTitle => 'Ta på pulsbeltet';

  @override
  String get chestStrapReminderBody =>
      'Dagens plan inneholder en DFA α1-økt. Bruk pulsbeltet til å registrere RR-intervaller; optiske håndleddssensorer gir ikke de nødvendige dataene.';

  @override
  String get hiloCalibrationTitle => 'Blodtrykksmåling (offline)';

  @override
  String get hiloMeasureNowTitle => 'Mål blodtrykk';

  @override
  String get hiloMeasureNowSubtitle =>
      'Velg mansjett og wearables; tre runder med ett minutts mellomrom, blir på denne telefonen';

  @override
  String get hiloMeasureReady => 'Klar til å måle.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Måling $round av $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Neste måling om $seconds s. Sitt stille, armen avslappet.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Gjennomsnitt $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo er opptatt, sannsynligvis med synkronisering. Prøver igjen om $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Enheter';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Mansjett';

  @override
  String get hiloDeviceNotPaired => 'Ikke paret';

  @override
  String get hiloDevicesRole =>
      'Poden registrerer pulsbølgen, mansjetten måler trykket. Sammen fastsetter de nivået for offline-estimatet.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod og mansjett sammen, lagres på denne telefonen';

  @override
  String get hiloCalibrationRequired =>
      'Par først pod og mansjett under Tilkoblinger.';

  @override
  String get hiloCalibrationReady => 'Klar til kalibrering';

  @override
  String get hiloCalibrationPreparing => 'Kobler til pod og mansjett…';

  @override
  String get hiloCalibrationQuality => 'Kontrollerer signalet fra poden…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Neste måling om $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Måling $round av 3';
  }

  @override
  String get hiloCalibrationUploading =>
      'Sender de sammenkoblede målingene til Hilo…';

  @override
  String get hiloCalibrationSuccess => 'Hilo har godtatt kalibreringen.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo ber om et nytt trinn. Åpne Hilo-appen for instruksjoner.';

  @override
  String get hiloCalibrationStopped => 'Måling stoppet.';

  @override
  String get hiloCalibrationUnavailable =>
      'Kalibrering er ikke tilgjengelig i denne versjonen.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'Mansjetten returnerte et måleformat som ikke støttes. Kalibrer med Hilo-appen.';

  @override
  String get hiloCalibrationBusy =>
      'En Hilo-operasjon pågår allerede. Vent til den er ferdig.';

  @override
  String get hiloCalibrationSignal =>
      'Bevegelse eller svakt signal oppdaget. Kontroller plasseringen, sitt stille og prøv igjen.';

  @override
  String get hiloCalibrationError =>
      'Målingen mislyktes. Sjekk Bluetooth og enhetene, og prøv igjen.';

  @override
  String get hiloResearchTitle => '24-timers blodtrykksmåling (offline)';

  @override
  String hiloResearchCount(int count) {
    return 'Lagret på denne telefonen: $count';
  }

  @override
  String get hiloResearchMeasure => 'Mål nå';

  @override
  String get hiloResearchSaved => 'Lagret på denne telefonen.';

  @override
  String get hiloResearchSeries =>
      'Automatisk: en måling hver time i 24 timer. Den fortsetter med låst skjerm eller i en annen app: mens den kjører, holder Fjelia en grov posisjonsøkt åpen (blå indikator; ingen posisjon brukes). Ha telefonen nær pod og mansjett, helst på lading.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Måler hver time til $time';
  }

  @override
  String get hiloResearchSeriesStart => 'Start 24-timers kalibrering';

  @override
  String get hiloResearchSeriesStop => 'Stopp måling';

  @override
  String hiloResearchNext(String time) {
    return 'Neste måling: $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done gode par, $blocks av 8 tretimersblokker dekket';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod og mansjett hver time i 24 timer, lagres på denne telefonen';

  @override
  String hiloAutoNextIn(String time) {
    return 'Neste måling om $time';
  }

  @override
  String get hiloAutoOff => 'Kjører ikke. Start den nedenfor.';

  @override
  String hiloStepRecording(int seconds) {
    return 'Poden registrerer pulsen din: $seconds s igjen. Hold deg i ro.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'Måling $round av 3 starter om $seconds s. Sitt stille, armen avslappet.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'Målingen starter om $seconds s. Sitt stille, armen avslappet.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'Mansjetten pumpes opp mens poden måler: omtrent $seconds s igjen. Ikke beveg deg, ikke snakk.';
  }

  @override
  String get hiloStepFinishing => 'Nesten ferdig: mansjetten tømmes…';

  @override
  String get bluetoothDevicesTitle => 'Bluetooth-enheter';

  @override
  String get bpCuffLegend => 'Mansjettmåling';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger',
      one: '$count måling',
    );
    return 'Mansjett $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'På enheten';

  @override
  String get briefingSourceRules => 'Fjelias regler';

  @override
  String get sleepStagesNotMeasured =>
      'Denne enheten registrerer når du sover, ikke søvnfasene dine.';

  @override
  String get hrvByDeviceTitle => 'Søvn-HRV per enhet';

  @override
  String get hrvByDeviceNote =>
      'Hver enhet måler HRV på sin egen måte, så hver linje sammenlignes bare med seg selv. Armbåndets verdi er estimert fra pulsen ved håndleddet.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count netter',
      one: '1 natt',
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
      other: '$count opptak',
      one: '$count opptak',
    );
    return 'Offline $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get bpHiloReferenceLegend => 'Hilo (referanse)';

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
      'Eksperimentelt: telefonen på konsollen, kameraet mot båndet. Trykk for å velge hvor det måles.';

  @override
  String get recCameraMeasuring => 'Kameraet måler';

  @override
  String get recCameraFinding => 'Kamera: leter etter båndet';

  @override
  String get recCameraLost => 'Kamera: båndet er ikke i bildet';

  @override
  String get offlineBpCalibrationTitle => 'Offline-kalibrering';

  @override
  String get offlineBpCalibrate => 'Kalibrer';

  @override
  String get offlineBpCheckPushTitle => 'Blodtrykkskontroll';

  @override
  String get offlineBpCheckPushBody =>
      'Mål én gang med mansjett og pod for å kontrollere offline-kalibreringen.';

  @override
  String get offlineBpCalibratePushTitle => 'Offline-kalibrering utløpt';

  @override
  String get offlineBpCalibratePushBody =>
      'Tre målinger med mansjett og pod, eller en 24-timers måling, kalibrerer på nytt.';

  @override
  String get bpNotWornLegend => 'Ikke brukt';

  @override
  String get bpNoPulseLegend => 'Brukt, ingen puls lest';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % lavere om natten';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'Forrige gang ($date): $result';
  }

  @override
  String get strengthRestOverTitle => 'Pausen er over';

  @override
  String strengthRestOverBody(String next) {
    return 'Neste: $next';
  }

  @override
  String get strengthRestNotify => 'Varsle meg når pausen er over';

  @override
  String strengthRestTarget(String time) {
    return 'Mål $time';
  }

  @override
  String get strengthRestLess => '15 s mindre';

  @override
  String get strengthRestMore => '15 s mer';

  @override
  String strengthRecordNew(String records) {
    return 'Ny personlig rekord: $records';
  }

  @override
  String get strengthRecordHeaviest => 'tyngste vekt';

  @override
  String get strengthRecordOneRm => 'beste estimerte 1RM';

  @override
  String get strengthRecordVolume => 'beste settvolum';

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
  String get zwiftExport => 'Eksporter til Zwift, Incyclist, MyWhoosh (.zwo)';

  @override
  String get zwiftExportNote =>
      'En fil til trainer-appen; watt som andel av din FTP.';

  @override
  String get ecgZoomIn => 'Zoom inn';

  @override
  String get ecgZoomOut => 'Zoom ut';

  @override
  String get courseWeatherTitle => 'Været langs løypa';

  @override
  String get courseWeatherNone =>
      'Ingen prognose for løpsdagen ennå: den kommer omtrent to uker før.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'motvind $kmh km/h';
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
  String get bpNow => 'nå';

  @override
  String get bpTileRange => 'Intervall';

  @override
  String get bpTileNight => 'Natt';

  @override
  String get bpSourceOffline => 'frakoblet';

  @override
  String bpPulse(int bpm) {
    return 'puls $bpm';
  }

  @override
  String get garminPushActive => 'Aktivitetsvarsler aktive';

  @override
  String garminPushLastActivity(String when) {
    return 'siste aktivitet mottatt $when';
  }

  @override
  String get garminPushSettingUp => 'Aktivitetsvarsler: settes opp …';

  @override
  String get garminPushWaiting =>
      'Aktivitetsvarsler: venter på neste Garmin-synkronisering';

  @override
  String get garminPushNeedsPro => 'Aktivitetsvarsler krever FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Aktivitetsvarsler: avvist av serveren ($code), prøver igjen';
  }

  @override
  String get garminPushNoLogin =>
      'Aktivitetsvarsler: Garmin-innlogging mangler, logg inn på Garmin igjen';

  @override
  String get garminPushOtherAccount =>
      'Aktivitetsvarsler: en annen Garmin-konto, settes opp på nytt';

  @override
  String get garminPushUnsupported =>
      'Aktivitetsvarsler: ikke tilgjengelig i denne versjonen';

  @override
  String get livePublish => 'Publiser live-aktivitet';

  @override
  String get livePublishHelp =>
      'Av: ingenting sendes. På: andre følger deg på et kart på races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Posisjonen og ruten din sendes for hver 300 m, minst hvert 5. minutt, og straks ved start, pause og mål. Uten forbindelse venter de på telefonen. Puls og andre helsedata sendes aldri.';

  @override
  String get liveTitle => 'Live-aktivitet';

  @override
  String get liveRaceToday => 'Løp i dag';

  @override
  String get liveWithRoute => 'med løype';

  @override
  String get liveOwnActivity => 'Egen aktivitet';

  @override
  String get liveName => 'Navn på aktiviteten';

  @override
  String get liveDescription => 'Beskrivelse (valgfritt)';

  @override
  String get livePlannedKm => 'Planlagt distanse i km (valgfritt)';

  @override
  String get liveExpectedFinish => 'Forventet målgang (valgfritt)';

  @override
  String get liveAddGpx => 'Legg til en GPX-rute (valgfritt)';

  @override
  String liveGpxAdded(String km) {
    return 'Rute: $km km';
  }

  @override
  String get liveGpxUnreadable => 'Denne filen inneholder ingen rute.';

  @override
  String get liveVisibility => 'Hvem kan se den';

  @override
  String get liveVisibilityPublic => 'Offentlig';

  @override
  String get liveVisibilityUnlisted => 'Bare med lenke';

  @override
  String get liveVisibilityPrivate => 'Privat';

  @override
  String get liveVisibilityPublicHelp =>
      'Via lenken, på løpssider og i listen over live-løp';

  @override
  String get liveVisibilityUnlistedHelp => 'Bare de som har lenken';

  @override
  String get liveVisibilityPrivateHelp => 'Bare deg; lenken viser ingenting';

  @override
  String get liveStart => 'Publiser';

  @override
  String get liveConsentTitle => 'Publisere posisjonen din?';

  @override
  String get liveConsentBody =>
      'Mens du tar opp, sender Fjelia posisjonen og ruten din til races.fjelia.com, med visningsnavn og bilde. Puls og andre helsedata sendes aldri. Du bestemmer hvem som ser den, og du kan stoppe, skjule eller slette den når som helst. Ingen konto trengs.';

  @override
  String get liveConsentAgree => 'Godta';

  @override
  String get liveDisplayName => 'Visningsnavn';

  @override
  String get liveStatusWaiting => 'Starter med opptaket';

  @override
  String get liveStatusSending => 'Sender…';

  @override
  String liveStatusSynced(String time) {
    return 'Sendt $time';
  }

  @override
  String liveNextSync(String time) {
    return 'neste rundt $time';
  }

  @override
  String get liveStatusOffline =>
      'Ingen forbindelse. Lagret på telefonen og sendt senere.';

  @override
  String liveStatusFailed(String error) {
    return 'Ikke sendt: $error';
  }

  @override
  String get liveShare => 'Del lenke';

  @override
  String get liveStop => 'Stopp publisering';

  @override
  String get liveStopConfirm =>
      'Siden forsvinner straks for alle. Opptaket fortsetter.';

  @override
  String get liveProfileTitle => 'Live-sporingsprofil';

  @override
  String get liveAvatarChoose => 'Velg bilde';

  @override
  String get liveAvatarRemove => 'Fjern bilde';

  @override
  String get liveAvatarHelp =>
      'Uten bilde vises initialene dine. Bilder gjøres små og mister posisjons- og kameradata.';

  @override
  String get liveTrackColor => 'Rutefarge';

  @override
  String get liveColorAuto => 'Automatisk';

  @override
  String get liveDefaults => 'Standard';

  @override
  String get liveDefaultOn => 'Publiser som standard';

  @override
  String get liveDefaultOnHelp =>
      'Bryteren er på når du starter et utendørsopptak.';

  @override
  String get liveDefaultVisibility => 'Synlighet';

  @override
  String get livePrivacy => 'Personvern';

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
      other: '$days dager',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Til jeg sletter dem';

  @override
  String get liveZones => 'Personvernsoner';

  @override
  String get liveZonesHelp => 'Ingenting innenfor en sone sendes noen gang.';

  @override
  String get liveZoneAddHere => 'Legg til en sone rundt posisjonen min';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m rundt $place';
  }

  @override
  String get liveNoLocation => 'Posisjonen din er ikke tilgjengelig.';

  @override
  String get liveOpenList => 'Åpne live-løp';

  @override
  String get liveDeleteAll => 'Slett alle live-data';

  @override
  String get liveDeleteAllConfirm =>
      'Slette live-profilen, bildet og alle publiserte aktiviteter og ruter fra races.fjelia.com?';

  @override
  String get liveDeleted => 'Slettet';

  @override
  String get liveProfileNote =>
      'Ingen Fjelia-konto trengs. Profilen på races.fjelia.com opprettes ved første publisering; bare denne telefonen kan endre eller slette den.';

  @override
  String get proBenefitLive =>
      'Live-sporing: andre følger løpet ditt på et kart';

  @override
  String get liveProTeaser =>
      'Med FjeliaPro følger andre løpet eller turen din live på et kart på races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Tøm historikken på båndet';

  @override
  String get btwopClearStrapHint =>
      'For et brukt bånd: Fjelia leser den lagrede historikken én gang og bekrefter den uten å beholde noe, slik at båndet sletter den. Hold båndet i nærheten til det er ferdig.';

  @override
  String get btwopClearStrapConfirm =>
      'Tømme historikken på båndet? Den kan ikke gjenopprettes.';

  @override
  String get btwopClearOnPair =>
      'Forkast båndets tidligere historikk ved paring';

  @override
  String btwopClearComplete(int frames) {
    return 'Historikken på båndet er tømt; $frames datapakker forkastet.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'Historikken på båndet tømmes; ingenting lagres. Forkastede datapakker: $frames.';
  }

  @override
  String get btwopDeleteOlder => 'Slett tidligere bånddata på denne telefonen…';

  @override
  String get btwopDeleteOlderHint =>
      'For data et brukt bånd hadde med seg: fjerner pulsen fra før dette tidspunktet fra grafene dine og den rå historikken på denne telefonen. Data fra andre enheter blir værende.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return 'Slette båndets data fra før $time?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Slettet: $count pulsverdier.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (forskning)';

  @override
  String get bpBtwopUncheckedShow => 'Vis ukontrollert estimat';

  @override
  String get bpBtwopUncheckedNote =>
      'Kun forskning: lagres ikke, ikke i oversikt eller status, sendes ikke til Mac.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (ukontrollert)';

  @override
  String get rhrByDeviceTitle => 'Hvilepuls i søvn per enhet';

  @override
  String get rhrByDeviceNote =>
      'Hver enhet måler hvilepuls på sin egen måte, så hver linje sammenlignes bare med seg selv.';

  @override
  String get noRhrReadingsInThis => 'Ingen hvilepuls i denne perioden';

  @override
  String get btwopWhoopWarnTitle =>
      'WHOOP-brukere: ikke koble til WHOOP-appen igjen';

  @override
  String get btwopWhoopWarnBody =>
      'Hvis du bruker OpenStrap eller en annen åpen kildekode-app, eller kan bytte til en senere, må du ikke koble båndet til den offisielle WHOOP-appen igjen. Den kan installere fastvareoppdateringer automatisk. Avinstaller eller deaktiver WHOOP-appen så den ikke oppdaterer båndet ditt.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Rapporter om WHOOP 5.0 / MG-fastvare 50.43.1.0 og 50.43.2.0 beskriver blokkert datatilgang. Bluetooth kan fortsatt koble til. OpenStrap kan ikke utstede det WHOOP-signerte medlemskapstokenet som låser opp berørte bånd. Det jobbes med en løsning, men det finnes ingen ennå.';

  @override
  String get otherCuffMeasureNow => 'Mål nå med mansjetten din';

  @override
  String get otherCuffEnter => 'Skriv inn mansjettens verdi';

  @override
  String get otherCuffSave => 'Lagre verdi';

  @override
  String get otherCuffOptical => 'Optiske data (bruker batteri)';

  @override
  String get bpMeasureCuff => 'Mansjett';

  @override
  String get bpMeasureCuffHilo => 'Hilo-mansjett';

  @override
  String get bpMeasureCuffOther => 'Annen (skriv inn verdi)';

  @override
  String get bpMeasureAlong => 'Måler samtidig';

  @override
  String get bpMeasureCuffNone => 'Ingen';

  @override
  String bpMeasureWith(String device) {
    return 'Mål nå med $device';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Hent verdien fra $device';
  }

  @override
  String get bpMeasureFetchNone =>
      'Ingen ny verdi på apparatet ennå. Mål, og prøv igjen.';

  @override
  String get bpBtwopTitle => 'WHOOP-kalibrering';

  @override
  String get bpBtwopWaiting => 'Venter på båndets data …';

  @override
  String get bpBtwopDone =>
      'Kalibrert og kontrollert: båndets blodtrykk vises.';

  @override
  String get bpBtwopFlat =>
      'Kalibrert, men estimatet varierer ikke ennå. Målinger på andre dager hjelper.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger til med mansjett og bånd, hver på sin egen dag',
      one: '1 måling til med mansjett og bånd, på en dag uten måling ennå',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Hilo-par: $have av $need. De kommer av seg selv når poden og båndet måler samtidig.';
  }

  @override
  String get bpBtwop247 => 'WHOOP døgnet rundt';

  @override
  String get bpBtwop247Hint =>
      'Hvert 30. min om dagen, hvert 60. min om natten, 2 min hver gang; en paret Hilo-pod måler samtidig.';

  @override
  String bpBtwop247Next(String time) {
    return 'På: neste vindu kl. $time';
  }

  @override
  String get bpBtwopPreparing => 'Båndets optiske data slås på …';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'I snitt $estimate mmHg ved siden av i $count kontroller; mansjettens snitt alene: $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Kontrollert, men ennå ikke nærmere mansjetten enn snittet alene, så den vises ikke. Flere målinger hjelper.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get hrPickerNoSignal => 'Ingen puls';

  @override
  String get hrPickerEcgNote => 'EKG krever H10: en annen enhet slår av EKG.';

  @override
  String get backupMediaTitle => 'Ta med bilder og videoer?';

  @override
  String backupMediaMessage(String size) {
    return 'Bildene og videoene dine tar $size. Uten dem blir sikkerhetskopien mye mindre. Gjenopprettet på denne telefonen beholdes de; på en ny telefon mangler de.';
  }

  @override
  String get backupWithMedia => 'Med bilder og videoer';

  @override
  String get backupWithoutMedia => 'Uten bilder og videoer';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years år yngre enn alderen din';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years år over alderen din';
  }

  @override
  String get bioAgeSameAsAge => 'Som alderen din';

  @override
  String bioAgeRange(String low, String high) {
    return 'Spenn $low–$high år';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change år på 4 uker';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Formalder fra VO₂maks: $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return '$years år yngre';
  }

  @override
  String bioAgeOlderShort(String years) {
    return '$years år eldre';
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
  String get bpCuffShort => 'Mansjett';

  @override
  String loadWeekN(String week) {
    return 'Uke $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Uke $week, dag $day av 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where: ingen aktivitet registrert ennå.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where: $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount så langt';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where: $amount, omtrent som de samme dagene forrige uke.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where: $amount, omtrent som uken før.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent mer enn de samme dagene forrige uke.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent mer enn uken før.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent mindre enn de samme dagene forrige uke.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent mindre enn uken før.';
  }

  @override
  String get loadPoints => 'p.';

  @override
  String loadRemainingToMax(String amount) {
    return '$amount igjen til anbefalt maksimum';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount over anbefalt maksimum';
  }

  @override
  String get loadLimitLegend => '10 %-grense';

  @override
  String get loadThisWeekSoFar => 'denne uken (så langt)';

  @override
  String get loadSelectedWeek => 'valgt uke';

  @override
  String get loadSoFarParen => '(så langt)';

  @override
  String get a11yRising => 'stigende';

  @override
  String get a11yFalling => 'synkende';

  @override
  String get a11ySteady => 'stabil';

  @override
  String get a11yOpenDetails => 'Åpner detaljer';

  @override
  String get briefingLocal => 'Lokal';

  @override
  String get briefingLocalHint =>
      'På denne enheten: ingenting forlater telefonen, ingen tokens.';

  @override
  String get briefingCloud => 'Sky';

  @override
  String get briefingCloudHint =>
      'Fjelia AI skriver den (Pro-modellen med FjeliaPro). Beredskap, plan og helseoversikt sendes dit; svarer den ikke, skriver enheten.';

  @override
  String get workoutsToWatch => 'Økter til klokken';

  @override
  String get workoutAutoSend => 'Send planen automatisk';

  @override
  String workoutAutoSendHint(String names) {
    return 'Nye og synkroniserte økter går selv til $names. Av: du sender en økt når du vil; en som allerede er på klokken, oppdateres fortsatt ved endringer.';
  }

  @override
  String get workoutSendWeek => 'Send de neste 7 dagene nå';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count økter sendt',
      one: '1 økt sendt',
      zero: 'Ingenting nytt å sende',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'Hudtemperatur, hvilepuls og pustefrekvens har steget sammen.';

  @override
  String get blOne => 'Én verdi ligger utenfor ditt normalområde.';

  @override
  String get blOneClearly =>
      'Én verdi ligger tydelig utenfor ditt normalområde.';

  @override
  String get blTwo => 'To verdier ligger utenfor ditt normalområde.';

  @override
  String get blTwoClearly =>
      'To verdier ligger tydelig utenfor ditt normalområde.';

  @override
  String get blCombination => 'To verdier avviker litt samtidig.';

  @override
  String get blTrend =>
      'Én verdi har i en uke beveget seg bort fra ditt normalområde.';

  @override
  String get blTrendTwo =>
      'To verdier har i en uke beveget seg bort fra ditt normalområde.';

  @override
  String get blMissed => 'Dagens planlagte økt ble ikke gjennomført.';

  @override
  String get blHarder => 'I dag var tydelig hardere enn planlagt.';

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
    return '$marker $value $unit (vanligvis $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker 7-dagers snitt $value $unit (vanligvis $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Planlagt: $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Gjennomført: $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'I dag: $sessions';
  }

  @override
  String get blTodayRest => 'I dag: hviledag i planen';

  @override
  String get blTodayNothing => 'I dag: ikke noe mer planlagt';

  @override
  String blTodayAway(String kind) {
    return 'I dag: $kind, ingen trening';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'I dag: $done i stedet for $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'I dag: $sessions gjennomført';
  }

  @override
  String blTomorrow(String sessions) {
    return 'I morgen: $sessions';
  }

  @override
  String get blTomorrowRest => 'I morgen: hviledag';

  @override
  String get blTomorrowNothing => 'I morgen: ingenting planlagt';

  @override
  String blTomorrowAway(String kind) {
    return 'I morgen: $kind, ingen trening';
  }

  @override
  String get blHrv => 'HRV';

  @override
  String get blRhr => 'Hvilepuls';

  @override
  String get blSleep => 'Søvn';

  @override
  String get blResp => 'Pustefrekvens';

  @override
  String get blSkinTemp => 'Hudtemperatur';

  @override
  String get blSpo2 => 'Oksygen i blodet';

  @override
  String get blStress => 'Gårsdagens stress';

  @override
  String get blSystolic => 'Blodtrykk';

  @override
  String get blTipIllness =>
      'Hvil godt, drikk nok og følg med på sår hals eller feber.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Legg deg omtrent $minutes min tidligere i kveld.';
  }

  @override
  String get blTipRefuel => 'Spis karbohydrater og protein de neste timene.';

  @override
  String get blTipNoCatchUp => 'Du trenger ikke ta igjen økten.';

  @override
  String get blTipSleepRoutine => 'Legg deg til vanlig tid.';

  @override
  String get blTipListenToBody => 'Legg merke til hvordan du føler deg i dag.';

  @override
  String get blTipCalmDay => 'Planlegg pauser i dag, og spis og drikk nok.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/t i snitt';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace i snitt';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace i snitt, $flat på flatmark';
  }

  @override
  String txExample(String value) {
    return 'f.eks. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'f.eks. $value (valgfritt)';
  }

  @override
  String get txGoalATime => 'En tid';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return '$activities aktiviteter · $sessions planlagte økter · $workouts oppsatte treninger';
  }

  @override
  String get txSingleSession => '1 — Én økt';

  @override
  String get txDoubleDay => '2 — Dobbeltdag mulig';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Dine siste 12 uker: $average t i snitt, travleste uke $peak t.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours t er langt over det; planen bygger på det du gjør, og holder seg under.';
  }

  @override
  String get txGenerating => 'Lager økter …';

  @override
  String get txRebuildSchedule =>
      'Erstatte kommende økter og bygge dem opp igjen med dagens ukeplan?';

  @override
  String txRebuildGoal(String goal) {
    return 'Erstatte kommende økter og bygge dem opp mot $goal med dagens ukeplan?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return 'Erstatte kommende økter og bygge dem opp mot $goal og de andre målene dine ($count) med dagens ukeplan?';
  }

  @override
  String get txRecoveryEasy => 'Restitusjon / Rolig';

  @override
  String get txDeleteChatQ => 'Slette chatten?';

  @override
  String get txDeleteChatBody =>
      'Denne chatten og meldingene slettes bare på denne enheten.';

  @override
  String get txDeleteChat => 'Slett chat';

  @override
  String get txArchiveChat => 'Arkiver chat';

  @override
  String get txRestoreChat => 'Gjenopprett chat';

  @override
  String get txArchive => 'Arkiv';

  @override
  String txGoalFaster(String percent) {
    return 'mål $percent % raskere';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day er satt av til $event. Velg en annen dag.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day er en hviledag i planen din.';
  }

  @override
  String txDayHas(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count økter',
      one: '1 økt',
    );
    return '$day har allerede $_temp0.';
  }

  @override
  String get txStepOnScale =>
      'Gå på RENPHO-vekten og bli stående til målingen vises.';

  @override
  String get txBpRange => 'Blodtrykk: minimum, maksimum og gjennomsnitt';

  @override
  String get txDailyLoad => 'Dagsbelastning';

  @override
  String get txWeekHours => 'Timer denne uken';

  @override
  String get txPrevWeekHours => 'Timer forrige uke';

  @override
  String get txWeekKm => 'Distanse denne uken (km)';

  @override
  String get txPrevWeekKm => 'Distanse forrige uke (km)';

  @override
  String get txActiveRecovery => 'Aktiv restitusjon';

  @override
  String txHistorySince(String date) {
    return 'Historikk siden $date';
  }

  @override
  String get txBuildingBaseline => 'grunnlaget bygges opp';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'Treningsbelastningen min denne uken er $current poeng$change, forrige uke var den $previous. $question, og hvilke økter førte til det?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent % mot samme tidspunkt forrige uke';
  }

  @override
  String get tx5MinMax => '5 minutter maks';

  @override
  String get tx5MinTitle => '5-MIN MAKSTEST — VO2MAX-TEMPO';

  @override
  String get txLowDrift =>
      'Lav drift tyder på at denne jevne innsatsen ligger på eller under den aerobe terskelen din.';

  @override
  String get txLt2Pace => 'LT2-tempo';

  @override
  String txDaysAvg(String days) {
    return '$days-dagers snitt';
  }

  @override
  String txWholeNumber(String what) {
    return '$what må være et helt tall.';
  }

  @override
  String get txRecent => 'Nylig';

  @override
  String get txTrendAfterTwo =>
      'En trend vises etter to loggførte økter med denne øvelsen, dette utstyret og denne belastningstypen.';

  @override
  String txSetsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fullførte sett',
      one: '1 fullført sett',
    );
    return '$_temp0';
  }

  @override
  String txTopLoad(String load) {
    return 'topp $load';
  }

  @override
  String txWarmups(String count) {
    return '$count til oppvarming';
  }

  @override
  String get txDetailsUnaffected => 'Øktdetaljene over er ikke berørt.';

  @override
  String get txActivityUnaffected => 'Selve aktiviteten er ikke berørt.';

  @override
  String txReps(String reps) {
    return '$reps rep.';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps rep. kjent ($count sett ukjent)';
  }

  @override
  String txTimedWork(String time) {
    return '$time arbeid på tid';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Snitthvile $time ($count registrert)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Sammenlignet med «$plan», valgt etter økten.';
  }

  @override
  String get txASavedWorkout => 'en lagret økt';

  @override
  String get txAdded => 'Lagt til';

  @override
  String txPlanSummary(String exercises, String sets) {
    return '$exercises øvelser · $sets arbeidssett';
  }

  @override
  String txSetsOpen(int count) {
    return '$count sett er ikke registrert. Det forblir slik; å avslutte markerer dem ikke som utført.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return '$done av $total sett registrert';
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
    return '$time mellom øvelser';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time mellom runder';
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
    return 'Forrige gang: $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'eldre enn $weeks uker';
  }

  @override
  String get txSignInCoros =>
      'Logg inn med Coros-kontoen din for å synkronisere nattlig HRV, hvilepuls, VO₂max og søvnfaser.';

  @override
  String get txPairHiloIntro =>
      'Koble til Hilo / Aktiia-armbåndet via Bluetooth for å hente rå blodtrykksdata direkte fra poden.';

  @override
  String get txPairH10Intro =>
      'Bruk Polar H10-brystbeltet til å måle HRV før og etter trening, i tillegg til nattlig HRV.';

  @override
  String get txPairRenphoIntro =>
      'Koble til RENPHO-vekten via Bluetooth for å hente vekt og kroppssammensetning rett fra vekten.';

  @override
  String get txSignInGarmin =>
      'Logg inn med Garmin Connect-kontoen din for å importere HRV, søvn og aktiviteter.';

  @override
  String get txGarminMfa =>
      'Garmin krever tofaktorautentisering. Du finner koden i Garmin Connect-appen eller i e-posten din.';

  @override
  String get txSignInSuunto =>
      'Logg inn med Suunto-kontoen din for å synkronisere søvn, restitusjon, HRV og aktiviteter.';

  @override
  String get txSignInHealth =>
      'Koble til Apple Helse for å synkronisere søvn, puls, HRV, skritt og SpO₂ automatisk.';

  @override
  String get txSignInPolar =>
      'Logg inn med Polar Flow-kontoen din for å synkronisere søvnfaser, nattlig HRV, hvilepuls og treninger.';

  @override
  String get txSignInRenpho =>
      'Logg inn med Renpho-kontoen din for å importere vekt og kroppssammensetning.';

  @override
  String get txSignInHilo =>
      'Logg inn med Hilo-kontoen din for å importere kontinuerlige blodtrykksdata.';

  @override
  String get txSleepStages => 'Søvnfaser';

  @override
  String get txSleepStagesList => 'Dyp, REM, lett, våken';

  @override
  String get txDailySteps => 'Skritt per dag';

  @override
  String get txSpo2Breathing => 'SpO₂ og pust';

  @override
  String get txSpo2BreathingSub => 'Oksygen i blodet og pustefrekvens';

  @override
  String get txBodyTemp => 'Kroppstemperatur';

  @override
  String get txSkinTempDelta => 'Avvik i hudtemperatur om natten';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · $humidity % luftfuktighet · vind $wind km/t. $surface · stigning $ascent m · høyde $altitude m.';
  }

  @override
  String get txGCarbs => 'g karbohydrater';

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
    return 'lagret plan $rate g/t';
  }

  @override
  String get txEditLabelValues => 'fyll inn verdier fra etiketten';

  @override
  String get txGelCarbs => 'Karbohydrater i gelen din, g / porsjon';

  @override
  String get txBottleSize => 'Flaskestørrelse, ml';

  @override
  String get txDrinkCarbs =>
      'Karbohydrater i drikken, g / full flaske (0 for vann)';

  @override
  String get txSweatRate => 'Målt svette, ml/t under lignende forhold';

  @override
  String get txSweatSodium => 'Målt natrium i svetten, mg/l';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes minutter etter at økten var slutt';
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
  String get txAssocAuto => 'funnet automatisk';

  @override
  String get txAssocByYou => 'satt av deg';

  @override
  String get txAssocOneSide => 'bare én måling';

  @override
  String get txAssocUnclear => 'uklar (overlappende økter)';

  @override
  String get txAssocNone => 'ingen';

  @override
  String get txNotAssigned => 'ikke tilknyttet';

  @override
  String txTimeAfter(String time) {
    return '+$time etter';
  }

  @override
  String get txFromPlanSession => 'fra den planlagte økten din';

  @override
  String get tx14Days => '14 DAGER';

  @override
  String txReadingsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count målinger lagt til',
      one: '1 måling lagt til',
    );
    return '$_temp0';
  }

  @override
  String txWrittenToHealth(String count) {
    return '$count skrevet til Apple Helse';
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
    return '$added nye, $stored allerede lagret';
  }

  @override
  String txSkippedImplausible(String count) {
    return '$count hoppet over (usannsynlige)';
  }

  @override
  String get txWeekView => 'Ukevisning';

  @override
  String get txListView => 'Listevisning';

  @override
  String txSamples(String count) {
    return '$count målepunkter';
  }

  @override
  String get recAutoLap => 'Automatiske runder';

  @override
  String recAutoLapHelp(String km) {
    return 'En ny runde for hver $km km. Trykk for å endre.';
  }

  @override
  String get recAutoLapOff => 'En ny runde etter en fast distanse.';

  @override
  String get recSpoken => 'Opplesning av tider';

  @override
  String get recSpokenRun =>
      'Tid, tempo og puls etter hver kilometer, også med låst telefon.';

  @override
  String get recSpokenRide =>
      'Tid, fart og puls hver 5. km, også med låst telefon.';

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
      one: '1 minutt',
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
    return 'Siste kilometer: $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return 'Siste $km kilometer: $speed kilometer i timen';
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
    return 'Sone $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'Om $seconds sekunder: $step';
  }

  @override
  String get recSpokenPlan => 'Hvert steg med målet sitt, og hver kilometer.';

  @override
  String get recPlanWithout => 'Ta opp uten planen';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Øvelse $exercise av $total';
  }

  @override
  String gymGoal(String target) {
    return 'Mål: $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Start sett $set';
  }

  @override
  String gymSetDone(String set) {
    return 'Sett $set ferdig';
  }

  @override
  String gymWhatDone(String set) {
    return 'Sett $set: Hva klarte du?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Hopp over sett $set';
  }

  @override
  String get gymClockWaits => 'Tiden starter med ditt første sett';

  @override
  String get gymCorrectDuration => 'Rett varigheten';

  @override
  String gymCorrectDurationHint(String time) {
    return 'Økten sluttet kl. $time. Det står fast; starten flyttes.';
  }

  @override
  String get gymMinutes => 'Minutter';

  @override
  String get gymMinutesRange => 'Skriv inn 1 til 600 minutter.';

  @override
  String vo2maxWatch(String value) {
    return 'Klokke $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia beregner verdien selv fra puls og fart på $count jevne løpeturer de siste fire månedene. Sannsynlig område: $low–$high. Makspuls som er brukt: $hr bpm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia beregner verdien selv fra puls og målt effekt på $count jevne sykkelturer de siste fire månedene. Sannsynlig område: $low–$high. Makspuls som er brukt: $hr bpm.';
  }

  @override
  String get vo2maxFromWatch =>
      'Denne verdien kommer fra klokken din. Fjelia beregner sin egen når den har fem jevne økter med puls, for sykling også med wattmåler.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fra treningen din, $count økter',
      one: 'Fra treningen din, $count økt',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Sannsynligvis $low–$high bpm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'Pulsen drev $drift % på denne løpeturen: den lå over LT1. Testen trenger en tur med under 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'Denne løpeturen var for rolig til å vise LT1. Etter treningen din ligger den på $low–$high bpm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'Først $devices i ro, så mansjetten: Den klemmer armen og ville forstyrre signalet.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP registrerer pulsen din: $seconds s igjen. Hold deg i ro.';
  }

  @override
  String get bpMeasureCuffAfter =>
      'Mansjetten kommer etterpå, ikke start den ennå.';

  @override
  String get bpMeasureCuffRunning =>
      'Mansjetten måler. Ikke beveg deg, ikke snakk.';

  @override
  String get bpMeasureCuffFailed =>
      'Mansjetten ga ingen verdi. Slå den på, hold den i nærheten og prøv igjen.';

  @override
  String get bpMeasurePodConnecting => 'Kobler til poden…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms: ikke noe svar i tide, tilkoblingen var for svak. Fjelia prøver igjen ved neste synkronisering.';
  }
}
