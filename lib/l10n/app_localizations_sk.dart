// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'Aby bola služba Free AI spoľahlivo dostupná pre všetkých, odosielame náhodný identifikátor inštalácie. Pomáha nám rozpoznať neobvyklé používanie a blokovať požiadavky zneužívajúce službu. Identifikátor neobsahuje vaše meno ani údaje o účte.';

  @override
  String freeAiDescription(String host) {
    return 'Bezplatný AI chat a súhrny cez $host. Nepotrebujete vlastný účet ani API kľúč. Po vašom potvrdení sa správy a súhrn zdravotných a tréningových údajov odošlú tejto službe.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI nie je v tejto verzii dostupná. Vyberte iného poskytovateľa.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'Súhrn vašich zdravotných a tréningových údajov sa odošle poskytovateľovi $name. Tento jednorazový súhlas sa vzťahuje aj na budúcich poskytovateľov cloudovej AI, ktorých si vyberiete pre prehľady.';
  }

  @override
  String get language => 'Jazyk';

  @override
  String get languageSystem => 'Predvolené systémom';

  @override
  String get settings => 'Nastavenia';

  @override
  String get profile => 'Profil';

  @override
  String get training => 'Tréning';

  @override
  String get weatherLocation => 'Počasie a poloha';

  @override
  String get display => 'Zobrazenie';

  @override
  String get connections => 'Pripojenia';

  @override
  String get aiAndMore => 'AI a ďalšie';

  @override
  String get system => 'Systém';

  @override
  String get runSetupAgain => 'Spustiť nastavenie znova';

  @override
  String get runSetupAgainSubtitle => 'Účty, cieľ pretekov a tréningový plán';

  @override
  String get back => 'Späť';

  @override
  String get close => 'Zavrieť';

  @override
  String get dataExport => 'Export údajov';

  @override
  String get dataExportSubtitle => 'Export CSV, zálohovanie a obnova';

  @override
  String get developer => 'Vývojár';

  @override
  String get developerSubtitle => 'Režim ladenia, diagnostika';

  @override
  String get debug => 'Ladenie';

  @override
  String get debugMode => 'Režim ladenia';

  @override
  String get debugModeSubtitle => 'Zobrazí kartu DEBUG';

  @override
  String get support => 'Podpora';

  @override
  String get reportBug => 'Nahlásiť chybu';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'Zapnúť FjeliaAI';

  @override
  String get onDeviceAiOrCloud => 'AI v zariadení alebo cloudový poskytovateľ';

  @override
  String get provider => 'Poskytovateľ';

  @override
  String get model => 'Model';

  @override
  String get chatAndAiBriefingsUse =>
      'Chat a AI prehľady používajú Apple Intelligence v tomto zariadení. Nie je potrebný kľúč API. Ak model nie je k dispozícii, prehľady zobrazia súhrn bez AI.';

  @override
  String get briefing => 'Prehľad';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Použiť Apple Intelligence pre prehľady';

  @override
  String get useOnDeviceAiFor =>
      'Použiť AI v zariadení pre prehľady a ponechať vybraného poskytovateľa pre chat.';

  @override
  String get healthDataSharing => 'Zdieľanie zdravotných údajov';

  @override
  String get askOncePerChatSession => 'Opýtať sa raz za reláciu chatu';

  @override
  String get otherwiseAskBeforeEveryCloud =>
      'Inak sa opýtať pred každou cloudovou správou';

  @override
  String get reportABug => 'Nahlásiť chybu';

  @override
  String get weatherData => 'Údaje o počasí';

  @override
  String get openSourceLibraries => 'Knižnice s otvoreným kódom';

  @override
  String get license => 'Licencia';

  @override
  String get licenses => 'Licencie';

  @override
  String get apiKey => 'Kľúč API';

  @override
  String get saveApiKey => 'Uložiť kľúč API';

  @override
  String get feedbackBugReport => 'Spätná väzba a hlásenie chyby';

  @override
  String get reportSentThankYou => 'Hlásenie odoslané. Ďakujeme!';

  @override
  String get weReadEveryMessageIf =>
      'Čítame každú správu. Ak ste uviedli e-mail, môžete dostať odpoveď.';

  @override
  String get done => 'Hotovo';

  @override
  String get shareAnIdeaSuggestAn =>
      'Podeľte sa o nápad, navrhnite zlepšenie alebo nám napíšte, čo sa stalo a čo ste očakávali.';

  @override
  String get whatHappenedAndWhatDid => 'Čo sa stalo a čo ste očakávali?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Neuvádzajte heslá, kľúče API ani osobné zdravotné údaje.';

  @override
  String get includeDiagnostics => 'Pripojiť diagnostiku';

  @override
  String get optionalLogsMayContainAccount =>
      'Voliteľné. Záznamy môžu obsahovať údaje o účte alebo zdraví. Pred odoslaním ich skontrolujte nižšie.';

  @override
  String get diagnosticsPreview => 'NÁHĽAD DIAGNOSTIKY';

  @override
  String get sendingSharesYourEmailSubject =>
      'Odoslaním sa zdieľa váš e-mail, predmet, správa a vybraná diagnostika s podporou Fjelia na www.fjelia.com.';

  @override
  String get copyReport => 'Kopírovať hlásenie';

  @override
  String get shareReport => 'Zdieľať hlásenie';

  @override
  String get appleHealth => 'Apple Zdravie';

  @override
  String get connectedServices => 'Pripojené služby';

  @override
  String get hiloBloodPressureBle => 'Hilo krvný tlak (BLE)';

  @override
  String get writeHeartDataToApple =>
      'Zapisovať údaje o srdci do Apple Zdravie';

  @override
  String get writeWeightDataToApple =>
      'Zapisovať údaje o hmotnosti do Apple Zdravie';

  @override
  String get renphoScaleBle => 'Váha Renpho (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (hrudný pás HRV, BLE)';

  @override
  String get dataSourcePriority => 'Priorita zdrojov údajov';

  @override
  String get whenMultipleSourcesProvideThe =>
      'Ak viac zdrojov poskytuje rovnakú metriku, vyhrá vyššie postavený. Poradie zmeníte presunutím.';

  @override
  String get resetToDefault => 'Obnoviť predvolené';

  @override
  String get disconnect => 'Odpojiť';

  @override
  String get healthPage => 'Stránka Zdravie';

  @override
  String get loadPage => 'Stránka Záťaž';

  @override
  String get healthMonitor => 'Monitor zdravia';

  @override
  String get hrZones => 'Zóny TF';

  @override
  String get t30MinTtAvailableSync =>
      'K dispozícii je 30-min TT – synchronizovať zóny TF';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SYNCH';

  @override
  String get autoadjust => 'AUTOMATICKÉ PRISPÔSOBENIE';

  @override
  String zoneI(Object i) {
    return 'Zóna $i';
  }

  @override
  String get hrZones2 => 'ZÓNY TF';

  @override
  String ageRound(Object round) {
    return 'vek $round';
  }

  @override
  String get basics => 'Základné údaje';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Aktualizujte obvod pásu mesačne – používa sa na odhad viscerálneho tuku.';

  @override
  String get alcohol => 'Alkohol';

  @override
  String get t1Drink033L =>
      '1 nápoj ≈ 0,33 l piva / 0,2 l vína / 4 cl liehoviny';

  @override
  String get clinicalLabsOptional => 'Laboratórne hodnoty (voliteľné)';

  @override
  String get glycemic => 'Glykémia';

  @override
  String get optimalForLongevity48 =>
      'Optimum pre dlhovekosť: 4,8–5,4 % · Prediabetes: 5,7–6,4 %';

  @override
  String get lipids => 'Lipidy';

  @override
  String get apobReplacesLdlWhenBoth => 'ApoB nahrádza LDL, keď sú zadané oba.';

  @override
  String get inflammationKidney => 'Zápal a obličky';

  @override
  String get changesAreSavedAutomatically => 'Zmeny sa ukladajú automaticky';

  @override
  String get optionalTotalClimbingForThis =>
      'Voliteľné celkové prevýšenie pre tieto preteky.';

  @override
  String get moreAboutThisEvent => 'Viac o tomto podujatí';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return 'Vzdialenosť $distanceKm km?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return 'Ponechať $distanceKm km';
  }

  @override
  String useLikelyKm(Object likely) {
    return 'Použiť $likely km';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'Táto záloha neobsahuje žiadne aktivity z kalendára.';

  @override
  String get activities => 'Aktivity';

  @override
  String get exportActivitiesCsv => 'Exportovať aktivity do CSV';

  @override
  String get backupRestore => 'Zálohovanie a obnova';

  @override
  String get backup => 'Záloha';

  @override
  String get restoreFromBackup => 'Obnoviť zo zálohy';

  @override
  String get backupRestoredRestartTheApp =>
      'Záloha bola obnovená. Reštartujte aplikáciu, aby sa načítali všetky nastavenia.';

  @override
  String get raceGoals => 'Ciele pretekov';

  @override
  String get casualGoalTitle => 'Bez pretekov';

  @override
  String get casualGoalHint =>
      'Neplánuješ preteky? Fjelia aj tak naplánuje podľa tvojej úrovne. Bez doterajšieho tréningu začne plán ľahkou 25-minútovou jednotkou.';

  @override
  String get casualFun => 'Radosť';

  @override
  String get casualFunHint =>
      'Ľahké jednotky v tvojich športoch, pre radosť z pohybu.';

  @override
  String get casualFitness => 'Kondícia';

  @override
  String get casualFitnessHint =>
      'Pozvoľný rozvoj s jednou náročnejšou jednotkou týždenne.';

  @override
  String get casualNone => 'Žiadny';

  @override
  String get casualGoalAfterRace =>
      'Platí, keď nie je zadaný pretekársky cieľ.';

  @override
  String get yourActivities => 'Vaše aktivity';

  @override
  String get usedByAiCoachAnd =>
      'Používa ho FjeliaAI a tréningový plán. Športy v pláne sú označené ✦.';

  @override
  String get calendarWeekStart => 'Začiatok týždňa v kalendári';

  @override
  String get trainingSecGoals => 'Ciele a športy';

  @override
  String get trainingSecGoalsHint => 'Pretekárske ciele a tvoje športy';

  @override
  String get trainingSecSchedule => 'Týždeň a časy';

  @override
  String get trainingSecScheduleHint =>
      'Začiatok týždňa, dni oddychu a sily, tréningové časy, hodiny';

  @override
  String get trainingSecDetails => 'Sila a výživa';

  @override
  String get trainingSecDetailsHint => 'Jednotka hmotnosti a dopĺňanie energie';

  @override
  String get trainingSecReminders => 'Pripomienky a horúčava';

  @override
  String get trainingSecRemindersHint =>
      'Vynechané tréningy a aklimatizácia na teplo';

  @override
  String get trainingSecPlanHint =>
      'Znova vytvor alebo vymaž plánované tréningy';

  @override
  String get planDefaultView => 'Predvolené zobrazenie plánu';

  @override
  String get weeklySchedule => 'Týždenný rozvrh';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek tréningových dní',
      few: '$trainingDaysPerWeek tréningové dni',
      one: '$trainingDaysPerWeek tréningový deň',
    );
    return '$_temp0 · ťuknutím prepnete Tréning / Odpočinok / Sila';
  }

  @override
  String get updatePlanToThisSchedule =>
      'Aktualizovať plán podľa tohto rozvrhu';

  @override
  String get updateStrengthSessions => 'Aktualizovať silové tréningy';

  @override
  String get sessionsPerDay => 'Tréningy za deň';

  @override
  String get canYouFitTwoWorkouts => 'Zvládnete dva tréningy v jeden deň?';

  @override
  String get strengthLoadUnit => 'Jednotka silovej záťaže';

  @override
  String get weightsThemselvesAreSetIn =>
      'Samotné váhy nastavujete v každom tréningu a pamätajú sa z vašej histórie.';

  @override
  String get hoursAvailableWeek => 'Dostupné hodiny / týždeň';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek h / týždeň';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek h';
  }

  @override
  String get heatAcclimation => 'Aklimatizácia na teplo';

  @override
  String get showHeatAcclimation => 'Zobraziť aklimatizáciu na teplo';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'Počasie sa vyhodnocuje pre nastaviteľné miesto.';

  @override
  String get trainingPlan => 'Tréningový plán';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Opätovné vytvorenie nahradí budúce tréningy a prebuduje plán od dnes s aktuálnymi nastaveniami.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: 'Vytvorených $value nadchádzajúcich tréningov',
      few: 'Vytvorené $value nadchádzajúce tréningy',
      one: 'Vytvorený $value nadchádzajúci tréning',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Vytvorenie zlyhalo. Skontrolujte cieľ pretekov a skúste to znova.';

  @override
  String get deleteAllWorkouts => 'Odstrániť všetky tréningy';

  @override
  String get changesAreSavedAutomatically2 => '✓ Zmeny sa ukladajú automaticky';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vytvorených $count nadchádzajúcich tréningov',
      few: 'Vytvorené $count nadchádzajúce tréningy',
      one: 'Vytvorený $count nadchádzajúci tréning',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin => 'Importovať ciele pretekov z Garminu';

  @override
  String get addRaceGoal => 'Pridať cieľ pretekov';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Priorita $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Ciele sa zdieľajú s FjeliaAI. Priorita A, B alebo C určuje, ako plán váži vaše preteky voči sebe.';

  @override
  String get deletingWorkouts => 'Odstraňovanie tréningov';

  @override
  String get cityOrTown => 'Mesto alebo obec';

  @override
  String get eGHannoverOrPalma => 'napr. Hannover alebo Palma';

  @override
  String get noCitiesFoundTryA =>
      'Nenašli sa žiadne mestá. Skúste blízku obec.';

  @override
  String get chooseTheLocationForThe =>
      'Vyberte miesto pre predpoveď plánu, radar a aklimatizáciu na teplo. Počasie funguje aj pri vypnutej aklimatizácii.';

  @override
  String get none => 'Žiadna';

  @override
  String get disableLocalWeatherAndLocation =>
      'Vypnúť miestne počasie a požiadavky na polohu';

  @override
  String get currentLocation => 'Aktuálna poloha';

  @override
  String get followYourDeviceLocation => 'Sledovať polohu zariadenia';

  @override
  String get fixedLocation => 'Pevná poloha';

  @override
  String get chooseACityOrEnter => 'Vyberte mesto alebo zadajte súradnice';

  @override
  String get chooseCity => 'Vybrať mesto';

  @override
  String get coordinates => 'Súradnice';

  @override
  String get latitude => 'Zemepisná šírka';

  @override
  String get longitude => 'Zemepisná dĺžka';

  @override
  String get saveLocation => 'Uložiť polohu';

  @override
  String get refreshCurrentLocation => 'Obnoviť aktuálnu polohu';

  @override
  String get citySearchOpenMeteoGeonames =>
      'Vyhľadávanie miest: Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'Názvy miest: © OpenStreetMap';

  @override
  String get energy => 'ENERGIA';

  @override
  String get currentEnergy => 'AKTUÁLNA ENERGIA';

  @override
  String get dailyTimeline => 'DENNÝ PRIEBEH';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Energia';

  @override
  String get noData => 'Žiadne údaje';

  @override
  String get bloodPressureInsights => 'PREHĽAD KRVNÉHO TLAKU';

  @override
  String get sys => ' Sys';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod =>
      'Predchádzajúce obdobie krvného tlaku';

  @override
  String get nextBloodPressurePeriod => 'Nasledujúce obdobie krvného tlaku';

  @override
  String get nightDipping => 'Nočný pokles';

  @override
  String get noMeasurementsInThisPeriod =>
      'V tomto období nie sú žiadne merania';

  @override
  String get fullscreenBloodPressureChart =>
      'Graf krvného tlaku na celú obrazovku';

  @override
  String get barsMinMaxLineDots =>
      'Stĺpce: min–max · body: priemer · ťuknutím zobrazíte detail';

  @override
  String get noMeasurements => 'Žiadne merania';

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
      other: '$length meraní',
      few: '$length merania',
      one: '$length meranie',
    );
    return '$_temp0 · priemer / min–max';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'KRVNÝ TLAK · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Zavrieť graf krvného tlaku na celú obrazovku';

  @override
  String get chooseScale => 'Vybrať váhu';

  @override
  String get noScalesFoundStepOn =>
      'Nenašli sa žiadne váhy. Postavte sa na váhu a skúste to znova.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO uložená:';

  @override
  String get renphoScaleBle2 => 'Váha RENPHO (BLE)';

  @override
  String get changeMeasurementType => 'Zmeniť typ merania';

  @override
  String get addMeasurement => 'Pridať meranie';

  @override
  String get whatAreYouMeasuring => 'Čo meriate?';

  @override
  String get chooseAnotherMeasurement => 'Vybrať iné meranie';

  @override
  String get saveMeasurement => 'Uložiť meranie';

  @override
  String get skip => 'Preskočiť';

  @override
  String get connectHiloService => 'Pripojiť službu Hilo';

  @override
  String get connectHilo => 'Pripojiť Hilo';

  @override
  String get connectCoros => 'Pripojiť Coros';

  @override
  String get europe => 'Európa';

  @override
  String get unitedStates => 'USA';

  @override
  String get asia => 'Ázia';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · krvný tlak';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, štandard, manžeta Hilo';

  @override
  String get onbIndoorTile =>
      'Bluetooth · Concept2, veslovacie trenažéry, bicykle';

  @override
  String get cloudCuffData => 'Cloud · údaje z manžety';

  @override
  String get apiSync => 'Synchronizácia cez API';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · hrudný pás HRV';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'Systémové zdravotné údaje';

  @override
  String get cloudScaleHistory => 'Cloud · história váhy';

  @override
  String get bluetoothWeightBody => 'Bluetooth · hmotnosť a telo';

  @override
  String get connectYourDevices => 'Pripojte svoje zariadenia';

  @override
  String get continueLabel => 'Pokračovať';

  @override
  String get connectGarmin => 'Pripojiť Garmin';

  @override
  String get connectAppleHealth => 'Pripojiť Apple Zdravie';

  @override
  String get dataSynced => 'ÚDAJE SYNCHRONIZOVANÉ';

  @override
  String get pairHiloPod => 'Spárovať Hilo Pod';

  @override
  String get chooseStrap => 'Vybrať pás';

  @override
  String namePaired(Object name) {
    return '$name je spárovaný.';
  }

  @override
  String get pairPolarH10 => 'Spárovať Polar H10';

  @override
  String get forget => 'Zabudnúť';

  @override
  String get sendWorkoutToPolar => 'Odoslať tréning do Polaru';

  @override
  String get connectPolar => 'Pripojiť Polar';

  @override
  String get signInWithPolarFlow => 'Prihlásiť sa cez Polar Flow';

  @override
  String get syncsSleepStagesHrvResting =>
      'Synchronizuje fázy spánku · HRV · pokojovú TF · tréningy · kroky';

  @override
  String savedForV(Object v) {
    return 'Uložené pre $v';
  }

  @override
  String get remove => 'Odstrániť';

  @override
  String get polarEMail => 'E-mail Polar';

  @override
  String get polarPassword => 'Heslo Polar';

  @override
  String get pairRenphoScale => 'Spárovať váhu RENPHO';

  @override
  String get connectRenpho => 'Pripojiť Renpho';

  @override
  String get connectSuunto => 'Pripojiť Suunto';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS odoslaná na $trim';
  }

  @override
  String get resendSms => 'Odoslať SMS znova';

  @override
  String get retryLoadingPreferences => 'Skúsiť znova načítať predvoľby';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'TÝŽDENNÝ ČAS TRÉNINGU · $toStringAsFixed h';
  }

  @override
  String get tapADayToCycle =>
      'Ťuknutím na deň prepnete Tréning / Odpočinok / Sila.';

  @override
  String get wipeAllData => 'Vymazať všetky údaje';

  @override
  String get wipeAllDataSubtitle =>
      'Všetko v tomto zariadení, ako po novej inštalácii';

  @override
  String get wipeTitle => 'Vymazať všetky údaje?';

  @override
  String get wipeMessage =>
      'Týmto sa vymaže všetko, čo Fjelia ukladá v tomto zariadení: aktivity, plány, zdravotné hodnoty, fotky a videá, nastavenia a prihlásenia. Nedá sa to vrátiť späť. Ak si chceš údaje ponechať, najprv vytvor zálohu.';

  @override
  String get wipeMakeBackup => 'Vytvoriť zálohu';

  @override
  String get wipeContinue => 'Pokračovať';

  @override
  String get wipeSureTitle => 'Naozaj všetko vymazať?';

  @override
  String get wipeSureMessage =>
      'Fjelia sa potom spustí ako po novej inštalácii. Apple Zdravie a pripojené služby si ponechajú vlastné údaje; stiahnuté modely AI zostanú.';

  @override
  String get wipeConfirm => 'Vymazať všetko';

  @override
  String get wipeRunning => 'Mažú sa všetky údaje…';

  @override
  String get wipeRecordingActive => 'Najprv zastav nahrávanie.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport: dve rôzne sady zón';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia mala tvoje zóny uložené na dvoch miestach a líšia sa. Ktoré sú správne? Tvoja voľba platí od začiatku aktuálnych zón.';

  @override
  String get hrZoneConflictHistory => 'História zón';

  @override
  String get hrZoneConflictSettings => 'Predchádzajúce nastavenia';

  @override
  String get hrZoneConflictEstimate => 'Odhad (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Skontroluj si zóny';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Merané zónami z $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Merané tvojimi prvými zónami';

  @override
  String get zoneSourceManual => 'nastavené tebou';

  @override
  String get zoneSourceDevice => 'z tvojich hodiniek';

  @override
  String get zoneSourceLt1 => 'test LT1';

  @override
  String get zoneSourceLt2 => 'test LT2';

  @override
  String get zoneSourceLt2Bike => 'cyklistický prah';

  @override
  String get zoneSourceDerived => 'z tvojich bežeckých zón';

  @override
  String get zoneSourceEstimate => 'odhad (Karvonen)';

  @override
  String get zoneSourceResolved => 'tvoja voľba';

  @override
  String get zoneSourceInitial => 'prvé zóny';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport: tvoje zóny sú od odhadu ďalej ako 10 úderov ($zones). Skontrolovať?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Tvoje cyklistické zóny sú nad bežeckými. Zvyčajne sú asi o 5 úderov nižšie. Skontrolovať?';

  @override
  String get hrZoneUseEstimate => 'Použiť odhad';

  @override
  String get zoneChangeStart => 'Zmeniť dátum začiatku';

  @override
  String get hrZoneNoticeTitle => 'Tvoje zóny TF sa zmenili';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source): $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone od $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'Zóny TF';

  @override
  String get hrZoneNoticeSetting => 'Upozorniť, keď sa zmenia moje zóny';

  @override
  String get hrZoneNoticeSettingHint =>
      'Keď hodinky zmenia tvoje zóny TF. Najviac raz denne.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport: nové zóny TF od $date';
  }

  @override
  String get doubleDayOk => 'Dvojitý deň ok';

  @override
  String get doubleDayNeedsHours => 'Dvojité dni vyžadujú aspoň 5 h týždenne.';

  @override
  String get birthYearOptional => 'Rok narodenia (voliteľné)';

  @override
  String get addAnother => 'Pridať ďalší';

  @override
  String get knowYourBodyTrainSmarter =>
      'Poznajte svoje telo.\nTrénujte múdrejšie.';

  @override
  String get allYourHealthDevicesOne =>
      'Všetky vaše zdravotné zariadenia. Jeden inteligentný prehľad.';

  @override
  String get areYouReadyToTrain => 'Ste dnes pripravení trénovať?';

  @override
  String get hrvRecoveryScoreRestingHr =>
      'HRV · Skóre regenerácie · Pokojová TF';

  @override
  String get didYouActuallyRecoverLast => 'Naozaj ste sa v noci zregenerovali?';

  @override
  String get sleepStagesDeepSleepSpo => 'Fázy spánku · Hlboký spánok · SpO₂';

  @override
  String get isYourBloodPressureUnder => 'Je váš krvný tlak pod kontrolou?';

  @override
  String get continuousBpNightDippingTrends =>
      'Nepretržitý krvný tlak · Nočný pokles · Trendy';

  @override
  String get howHardDidYouPush => 'Ako tvrdo ste tento týždeň trénovali?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Tréningová záťaž · TRIMP · Skóre záťaže';

  @override
  String get isYourBodyCompositionImproving =>
      'Zlepšuje sa vaše zloženie tela?';

  @override
  String get weightBodyFatMuscleMass =>
      'Hmotnosť · Telesný tuk · Svalová hmota';

  @override
  String get getStarted => 'Začať';

  @override
  String get yourDataStaysOnYour => 'Tvoje údaje. Ty rozhoduješ, čo zdieľaš.';

  @override
  String get bodyScale => 'Osobná váha';

  @override
  String get bodyComposition => 'Zloženie tela';

  @override
  String get sleep => 'SPÁNOK';

  @override
  String get sleepPerformance => 'VÝKON SPÁNKU';

  @override
  String get sleepHistory => 'História spánku';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String lessLabel(Object label) {
    return 'Menej $label';
  }

  @override
  String moreLabel(Object label) {
    return 'Viac $label';
  }

  @override
  String get gymMode => 'Režim posilňovne';

  @override
  String get finishWorkout => 'Ukončiť tréning';

  @override
  String get workoutActions => 'Akcie tréningu';

  @override
  String get discardWorkout => 'Zahodiť tréning';

  @override
  String get allSetsRecorded => 'Všetky série zaznamenané';

  @override
  String get reviewSets => 'Skontrolovať série';

  @override
  String get rest => 'ODPOČINOK';

  @override
  String plannedResttarget(Object restTarget) {
    return 'Plánované $restTarget';
  }

  @override
  String get seconds => 'Sekundy';

  @override
  String get everySetIsSavedAs =>
      'Každá séria sa ukladá priebežne. Túto obrazovku môžete kedykoľvek zavrieť a pokračovať z plánovaného tréningu.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get unofficialTitle => 'Neoficiálne pripojenie';

  @override
  String unofficialAccountBody(String service) {
    return '$service výrobca neponúka ani nepodporuje: Fjelia sa prihlasuje tak ako aplikácia výrobcu. Pripojenie môže kedykoľvek prestať fungovať a jeho používanie môže byť v rozpore s podmienkami používania $service. Používaj ho iba so svojím vlastným účtom. Tvoje prihlasovacie údaje zostávajú v tomto zariadení.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia číta $service priamo cez Bluetooth, bez aplikácie, účtu či serverov výrobcu. Výrobca to neponúka ani nepodporuje. Môže to kedykoľvek prestať fungovať a používanie môže byť v rozpore s podmienkami výrobcu. Používaj to iba so svojím vlastným zariadením.';
  }

  @override
  String get unofficialAccept => 'Rozumiem';

  @override
  String get apply => 'Použiť';

  @override
  String get effortScale => 'Stupnica námahy';

  @override
  String get setType => 'Typ série';

  @override
  String get reps => 'Opakovania';

  @override
  String get range => 'Rozsah';

  @override
  String get time => 'Čas';

  @override
  String get t45Or100 => '45 alebo 1:00';

  @override
  String get blankWhenNotSet => 'Prázdne, ak nie je nastavené';

  @override
  String get redBand => 'Červená guma';

  @override
  String get t90Or130 => '90 alebo 1:30';

  @override
  String get blankWhenUnknown => 'Prázdne, ak nie je známe';

  @override
  String get usePlannedLoad => 'Použiť plánovanú záťaž';

  @override
  String get blankWhenNotMeasured => 'Prázdne, ak nie je merané';

  @override
  String get exercise => 'Cvik';

  @override
  String get changingTheLoadConventionStarts =>
      'Zmena konvencie záťaže začne pre tento cvik samostatnú históriu.';

  @override
  String get barbellMachine => 'Činka, stroj…';

  @override
  String get load => 'Záťaž';

  @override
  String get loadRefersTo => 'Záťaž sa vzťahuje na';

  @override
  String get t2ForAPair => '2 pre pár';

  @override
  String get repetitions => 'Opakovania';

  @override
  String get availablePlatesOrDumbbells => 'Dostupné kotúče alebo jednoručky';

  @override
  String get rememberForThisEquipment => 'Zapamätať pre toto vybavenie';

  @override
  String get findOrNameAnExercise => 'Nájsť alebo pomenovať cvik';

  @override
  String createTrim(Object trim) {
    return 'Vytvoriť „$trim“';
  }

  @override
  String get customExercise => 'Vlastný cvik';

  @override
  String get smallestLoadStep => 'Najmenší krok záťaže';

  @override
  String whatRemoved(Object what) {
    return '$what odstránené';
  }

  @override
  String get undo => 'Vrátiť späť';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get performance => 'Výkon';

  @override
  String get addExercise => 'Pridať cvik';

  @override
  String get finishLog => 'Dokončiť záznam';

  @override
  String get keepAsDraft => 'Ponechať ako koncept';

  @override
  String actionsForName(Object name) {
    return 'Akcie pre $name';
  }

  @override
  String get editExercise => 'Upraviť cvik';

  @override
  String get moveUp => 'Posunúť hore';

  @override
  String get moveDown => 'Posunúť dole';

  @override
  String get addSet => 'Pridať sériu';

  @override
  String get removeLastSet => 'Odstrániť poslednú sériu';

  @override
  String get saveAsTemplate => 'Uložiť ako šablónu';

  @override
  String savedTitleAsATemplate(Object title) {
    return '„$title“ uložené ako šablóna. Tento tréning zostane nezmenený, kým ho neuložíte.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Séria $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · Všetky pracovné série';
  }

  @override
  String labelRest(Object label) {
    return 'Odpočinok $label';
  }

  @override
  String get secondsOrMSs => 'Sekundy alebo m:ss';

  @override
  String get applyToAllSets => 'Použiť na všetky série';

  @override
  String get duplicate => 'Duplikovať';

  @override
  String get supersetWithNext => 'Superséria s ďalším';

  @override
  String get circuitWithNext => 'Okruh s ďalším';

  @override
  String actionsForSetN(Object n) {
    return 'Akcie pre sériu $n';
  }

  @override
  String get editSet => 'Upraviť sériu';

  @override
  String get duplicateSet => 'Duplikovať sériu';

  @override
  String get removeSet => 'Odstrániť sériu';

  @override
  String labelActions(Object label) {
    return 'Akcie $label';
  }

  @override
  String get editRests => 'Upraviť pauzy';

  @override
  String get ungroup => 'Zrušiť zoskupenie';

  @override
  String get editExercises => 'Upraviť cviky';

  @override
  String get unsavedChanges => 'Neuložené zmeny';

  @override
  String couldNotSaveError(Object error) {
    return 'Nepodarilo sa uložiť: $error';
  }

  @override
  String get history => 'História';

  @override
  String get exercises => 'Cviky';

  @override
  String get noExercisesArePlannedFor =>
      'Pre tento tréning zatiaľ nie sú naplánované žiadne cviky. Opisujú ho poznámky vyššie.';

  @override
  String get addExercises => 'Pridať cviky';

  @override
  String get fromTheBuiltInTemplate =>
      'Z vstavanej šablóny. Záťaž si nastavujete sami; história sa zobrazí po zaznamenaní tréningu.';

  @override
  String get shareExerciseList => 'Zdieľať zoznam cvikov';

  @override
  String get noSavedStrengthTemplatesYet =>
      'Zatiaľ žiadne uložené silové šablóny. Najprv jednu uložte z plánovaného tréningu.';

  @override
  String get compareWith => 'Porovnať s';

  @override
  String estimated1rmUnit(Object unit) {
    return 'Odhadované 1RM $unit';
  }

  @override
  String get plannedNotRecorded => 'Naplánované, nezaznamenané';

  @override
  String get notes => 'Poznámky';

  @override
  String get editPerformance => 'Upraviť výkon';

  @override
  String get compareWithASavedWorkout => 'Porovnať s uloženým tréningom';

  @override
  String get sessions => 'Tréningy';

  @override
  String get radarUnavailableRetry => 'Radar nedostupný · Skúsiť znova';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Údaje o počasí od RainViewer';

  @override
  String get openstreetmapContributors => '© prispievatelia OpenStreetMap';

  @override
  String get weather => 'Počasie';

  @override
  String get weatherUnavailableRetry => 'Počasie nedostupné · Skúsiť znova';

  @override
  String get chooseAFixedLocationIn =>
      'Vyberte pevnú polohu v nastaveniach Počasie a poloha alebo povoľte prístup k polohe pre miestne počasie.';

  @override
  String get locationSettings => 'Nastavenia polohy';

  @override
  String get retryLocation => 'Skúsiť polohu znova';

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
    return 'Mokrý teplomer $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Predchádzajúci deň predpovede';

  @override
  String get nextForecastDay => 'Nasledujúci deň predpovede';

  @override
  String daysDayForecast(Object days) {
    return '$days-dňová predpoveď';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'Tento poskytovateľ momentálne dodáva $days z $days2 dní predpovede.';
  }

  @override
  String get now => 'Teraz';

  @override
  String get sunriseSunset => 'Východ / západ slnka';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Použiť';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Zdroj tejto aktivity neposkytol podrobnosti o cvikoch.';

  @override
  String get logFromPlan => 'Zaznamenať z plánu';

  @override
  String get addExerciseDetails => 'Pridať podrobnosti o cvikoch';

  @override
  String get loadSuggestion => 'Návrh záťaže';

  @override
  String get applyToThisWorkout => 'Použiť na tento tréning';

  @override
  String get keepCurrentLoad => 'Ponechať aktuálnu záťaž';

  @override
  String get setLoadStep => 'Nastaviť krok záťaže';

  @override
  String get viewSupportingSets => 'Zobraziť podporné série';

  @override
  String get supportingSets => 'Podporné série';

  @override
  String get noRecordedSessionsYet => 'Zatiaľ žiadne zaznamenané tréningy.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return 'Ukážka cviku $name. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'Nenašli sa žiadne váhy. Postavte sa na váhu a skúste to znova.';

  @override
  String get scalePaired => 'Váha spárovaná';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Spárované – pripravené na meranie';

  @override
  String get chooseHiloCuff => 'Vybrať manžetu Hilo';

  @override
  String get noCuffFoundWakeYour =>
      'Nenašla sa žiadna manžeta. Zobuďte manžetu a skúste hľadať znova.';

  @override
  String get hiloCuffAktiiaC => 'Manžeta Hilo (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia => 'Krvný tlak na požiadanie cez BLE';

  @override
  String get selectHiloPodWristband => 'Vybrať Hilo Pod (náramok)';

  @override
  String get rescan => 'Hľadať znova';

  @override
  String get noDevicesFoundTapTo =>
      'Nenašli sa žiadne zariadenia. Ťuknutím na ↻ vyhľadáte znova.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · Bodové HRV';

  @override
  String get aSeparateHrvReadingBefore =>
      'Samostatné meranie HRV pred tréningom alebo po ňom. Tieto merania nenahrádzajú nočné HRV z Garminu ani nemenia vaše skóre pripravenosti.';

  @override
  String get wearTheStrapWithMoist =>
      'Pás noste s navlhčenými elektródami. Zostaňte v pokoji a dýchajte normálne. Na porovnávanie používajte rovnakú polohu a dĺžku záznamu. Po tréningu si poznačte, ako dlho ste najprv odpočívali.';

  @override
  String get measurement => 'Meranie';

  @override
  String get posture => 'Poloha';

  @override
  String get recordingLengthPlus1Min => 'Dĺžka záznamu · plus 1 min ustálenia';

  @override
  String get t2Minutes => '2 minúty';

  @override
  String get t5Minutes => '5 minút';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minúty od skončenia tréningu (voliteľné)';

  @override
  String get sessionOrNotesOptional => 'Tréning alebo poznámky (voliteľné)';

  @override
  String connectName(Object name) {
    return 'Pripojiť $name';
  }

  @override
  String get findPolarH10 => 'Nájsť Polar H10';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Signál $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Pripojené: $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'Čaká sa na tepovú frekvenciu a intervaly RR. Skontrolujte kontakt pásu.';

  @override
  String get startMeasurement => 'Spustiť meranie';

  @override
  String get cancelMeasurement => 'Zrušiť meranie';

  @override
  String get spotHrvRmssd => 'Bodové HRV · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length použiteľných intervalov · $toStringAsFixed % pokrytie';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD: $lnRmssd · Surové RMSSD: $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'Kvalita signálu je príliš nízka na uloženie. Zopakujte meranie s dobrým kontaktom pásu. Vyžaduje sa aspoň 95 % použiteľných intervalov a 90 % pokrytie.';

  @override
  String get savedToSpotHrvHistory => 'Uložené do histórie bodového HRV.';

  @override
  String get newMeasurement => 'Nové meranie';

  @override
  String get signalScreeningExcludesPoorContact =>
      'Filtrovanie signálu vylučuje slabý kontakt, RR mimo 250–2500 ms a intervaly s odchýlkou viac než 25 % od lokálneho mediánu. Medzery sa nedopĺňajú. Nejde o lekársky test ani samostatné skóre pripravenosti.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'História · $label · $label2 · $duration min';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Spolu sa zobrazujú iba merania s rovnakým kontextom, polohou a dĺžkou.';

  @override
  String get noMatchingMeasurementsYet =>
      'Zatiaľ žiadne zodpovedajúce merania.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'Exportovať intervaly RR (CSV)';

  @override
  String get deleteMeasurement => 'Odstrániť meranie';

  @override
  String get remindMeToMeasureHrv => 'Pripomenúť mi meranie HRV po tréningu';

  @override
  String get appleHealthIsNoLonger => 'Apple Zdravie už nie je dostupné';

  @override
  String get later => 'Neskôr';

  @override
  String get reconnect => 'Pripojiť znova';

  @override
  String get gripStrength => 'Sila stisku';

  @override
  String get leftKg => 'Ľavá (kg)';

  @override
  String get rightKg => 'Pravá (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'Ľ $leftKg · P $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Upozornenia sú vypnuté. Stále môžete merať z tréningu.';

  @override
  String get noRemindersFrom2200 => 'Žiadne pripomienky od 22:00 do 07:00';

  @override
  String get aReminderThatWouldFall =>
      'Pripomienka, ktorá by pripadla na toto obdobie, sa preskočí a neposunie na ráno.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Pripomienky prichádzajú ticho do zoznamu upozornení.';

  @override
  String get noForecastForThisDay => 'Žiadna predpoveď pre tento deň';

  @override
  String get fullscreen => 'Celá obrazovka';

  @override
  String source(Object source) {
    return '● $source';
  }

  @override
  String get temperatureC => '● Teplota °C';

  @override
  String get rainMm => '▥ Dážď mm';

  @override
  String get uvIndex => '— UV index';

  @override
  String get closeFullscreenWeatherChart =>
      'Zavrieť graf počasia na celú obrazovku';

  @override
  String get sleepStages => 'FÁZY SPÁNKU';

  @override
  String get noStageTimelineForThis =>
      'Pre túto noc nie je k dispozícii časová os fáz.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Iba príklady: skontrolujte a zadajte hodnoty z etikety produktu na porciu. Neznáme živiny nechajte prázdne; 0 zadajte, iba ak je hodnota známa.';

  @override
  String get nutritionStrategy => 'Výživová stratégia';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'Nebola uložená žiadna výživová stratégia pred tréningom.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g sacharidov/h · $fluid ml/h · $sodium mg sodíka/h';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Predpoveď bola aktualizovaná – skontrolujte alebo prepočítajte uloženú stratégiu.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Stratégia uložená $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'Spolu počas: $totalCarbs g sacharidov · $totalFluid ml · $totalSodium mg sodíka';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Každých 20 min: približne $carbs g sacharidov a $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Množstvá na zbalenie zahŕňajú celé obaly; nie je nutné všetko skonzumovať.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Tréning sa zmenil – skontrolujte alebo prepočítajte uloženú stratégiu.';

  @override
  String get conditionsAndFeedingPlan => 'Podmienky a plán príjmu stravy';

  @override
  String get editStrategy => 'Upraviť stratégiu';

  @override
  String get recalculate => 'Prepočítať';

  @override
  String get actualNutrition => 'Skutočná výživa';

  @override
  String get someProductValuesAreUnknown =>
      'Niektoré hodnoty produktov nie sú známe; súčty sú neúplné.';

  @override
  String get logFoodAndFluids => 'Zaznamenať jedlo a tekutiny';

  @override
  String get recordWhatYouActuallyHad =>
      'Zapíšte, čo ste skutočne skonzumovali. Plánovaný príjem sa do tohto záznamu nekopíruje.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Uplynuté minúty vrátane zastavení (voliteľné)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Zaznamenané trvanie: $activity min';
  }

  @override
  String get compareWithSavedStrategy => 'Porovnať s uloženou stratégiou';

  @override
  String get useMatchedSessionIfAvailable =>
      'Použiť zodpovedajúci tréning, ak je k dispozícii';

  @override
  String get noPlanComparison => 'Bez porovnania s plánom';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable =>
      'Prepojená stratégia nie je k dispozícii';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Odstrániť príjem';

  @override
  String get addFoodOrDrink => 'Pridať jedlo alebo nápoj';

  @override
  String get iHadNoIntake => 'Nič som neskonzumoval';

  @override
  String get giGutComfort => 'Tráviaci komfort';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'Čo fungovalo / príznaky / problémy s prístupom';

  @override
  String get saveDraft => 'Uložiť koncept';

  @override
  String get skipLoggingThisActivity =>
      'Preskočiť zaznamenávanie tejto aktivity';

  @override
  String get nutritionAndFluids => 'Výživa a tekutiny';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Produkty, tolerancia a namerané straty potu';

  @override
  String get postWorkoutIntakeReminder => 'Pripomienka príjmu po tréningu';

  @override
  String get onceAfterARecentEndurance =>
      'Raz po nedávnom vytrvalostnom tréningu; tiché hodiny 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Pridať správu o tlaku Hilo';

  @override
  String get readingPdfReportsIsOnly =>
      'Čítanie správ vo formáte PDF je dostupné iba v iOS a macOS.';

  @override
  String get chooseAnotherReport => 'Vybrať inú správu';

  @override
  String get biologicalAge => 'Biologický vek';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂max $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Príspevky faktorov';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Odhadovaný rozsah $round–$round2 rokov. Ide o odhad modelu, nie lekársku diagnózu.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'Pre tento deň nie sú žiadne merania energie';

  @override
  String get scanningStepOnTheScale =>
      'Vyhľadávam… keď budete pripravení, postavte sa na váhu.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Pás: $waist cm – aktualizujte mesačne v Profile';
  }

  @override
  String get measuring => 'Meriam…';

  @override
  String get tryAgain => 'Skúsiť znova';

  @override
  String get systolic => 'Systolický';

  @override
  String get diastolic => 'Diastolický';

  @override
  String get heartRate => 'Tepová frekvencia';

  @override
  String get weight => 'Hmotnosť';

  @override
  String get bodyFat => 'Telesný tuk';

  @override
  String get duration => 'Trvanie';

  @override
  String get deep => 'Hlboký';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Názov aktivity';

  @override
  String get sport => 'Šport';

  @override
  String get distance => 'Vzdialenosť';

  @override
  String get saved => 'Uložené';

  @override
  String get connectionFailedCheckYourInternet =>
      'Pripojenie zlyhalo. Skontrolujte internetové pripojenie.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Heslo';

  @override
  String get passwordTooShort => 'Heslo je príliš krátke';

  @override
  String get loginFailedCheckYourEmail =>
      'Prihlásenie zlyhalo. Skontrolujte e-mail a heslo.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Pripojenie zlyhalo. Skontrolujte prihlasovacie údaje a internetové pripojenie.';

  @override
  String get region => 'Región';

  @override
  String get hiloPod => 'Hilo Pod';

  @override
  String get hiloAccount => 'Účet Hilo';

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
  String get renphoAccount => 'Účet Renpho';

  @override
  String get garminConnectEmail => 'E-mail Garmin Connect';

  @override
  String get verifyMfaCode => 'Overiť kód MFA';

  @override
  String get verificationCode => 'Overovací kód';

  @override
  String errorE(Object e) {
    return 'Chyba: $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'Nenašiel sa žiadny Hilo Pod. Uistite sa, že je nabitý a nablízku.';

  @override
  String scanFailedE(Object e) {
    return 'Vyhľadávanie zlyhalo: $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Vyhľadať pod';

  @override
  String get scanForPolarH10 => 'Vyhľadať Polar H10';

  @override
  String get couldNotReachPolarCheck =>
      'Polar sa nepodarilo kontaktovať. Skontrolujte pripojenie.';

  @override
  String get signInAndSendWorkout => 'Prihlásiť sa a odoslať tréning';

  @override
  String get scanForScale => 'Vyhľadať váhu';

  @override
  String get passwordRequired => 'Heslo je povinné';

  @override
  String get enterYourPhoneNumberWith =>
      'Zadajte telefónne číslo (s predvoľbou krajiny, napr. +421…) a e-mail Suunto.';

  @override
  String get enterThePinFromThe => 'Zadajte PIN z SMS.';

  @override
  String get incorrectPinPleaseTryAgain => 'Nesprávny PIN. Skúste to znova.';

  @override
  String get phoneNumber => 'Telefónne číslo';

  @override
  String get suuntoAccountEmail => 'E-mail účtu Suunto';

  @override
  String get enterPinFromSms => 'Zadať PIN z SMS';

  @override
  String get verifyConnect => 'Overiť a pripojiť';

  @override
  String get sendSmsCode => 'Odoslať SMS kód';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'Predvoľby sa nepodarilo uložiť: $e';
  }

  @override
  String get mon => 'Po';

  @override
  String get tue => 'Ut';

  @override
  String get wed => 'St';

  @override
  String get thu => 'Št';

  @override
  String get fri => 'Pi';

  @override
  String get sat => 'So';

  @override
  String get sun => 'Ne';

  @override
  String get male => 'Muž';

  @override
  String get female => 'Žena';

  @override
  String get other => 'Iné';

  @override
  String get running => 'Beh';

  @override
  String get trailRunning => 'Trailový beh';

  @override
  String get cycling => 'Cyklistika';

  @override
  String get swimming => 'Plávanie';

  @override
  String get triathlon => 'Triatlon';

  @override
  String get hiking => 'Turistika';

  @override
  String get rowing => 'Veslovanie';

  @override
  String get buildMyPlan => 'Vytvoriť môj plán';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Dodržiavajte pravidelný čas ukladania a vstávania, aby ste podporili spánkovú rutinu.';

  @override
  String get thisWorkoutHasNoSets => 'Tento tréning nemá žiadne série.';

  @override
  String loadName(Object name) {
    return 'Záťaž ($name)';
  }

  @override
  String get setLabel => 'Séria';

  @override
  String get lowestReps => 'Najnižší počet opakovaní';

  @override
  String get highestReps => 'Najvyšší počet opakovaní';

  @override
  String get repsPerSide => 'Opakovania na stranu';

  @override
  String get fromReps => 'Od (opak.)';

  @override
  String get toReps => 'Do (opak.)';

  @override
  String get addedLoad => 'Pridaná záťaž';

  @override
  String get assistance => 'Asistencia';

  @override
  String get tempoOptional => 'Tempo (voliteľné)';

  @override
  String get notesOptional => 'Poznámky (voliteľné)';

  @override
  String get enterTheRepetitionsDone => 'Zadajte vykonané opakovania.';

  @override
  String plannedUnit(Object unit) {
    return 'Plánované $unit';
  }

  @override
  String get repsDone => 'Vykonané opakovania';

  @override
  String get resistance => 'Odpor';

  @override
  String get implementsLabel => 'Náradie';

  @override
  String get name => 'Názov';

  @override
  String get instructionsOptional => 'Pokyny (voliteľné)';

  @override
  String get remember => 'Zapamätať';

  @override
  String get notSavedYet => 'Zatiaľ neuložené';

  @override
  String get saving => 'Ukladám…';

  @override
  String get couldNotSave => 'Nepodarilo sa uložiť';

  @override
  String get plannedValuesAreHintsNot =>
      'Plánované hodnoty sú len orientačné, nie výsledky. Ťuknutím na sériu ju zaznamenáte.';

  @override
  String get completedAsPlanned => 'Dokončené podľa plánu';

  @override
  String get save => 'Uložiť';

  @override
  String get nameTheTemplate => 'Pomenujte šablónu.';

  @override
  String setN(Object n) {
    return 'Séria $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Zmeny sa vzťahujú iba na tento tréning. Dokončené tréningy a ostatné tréningy zostanú nezmenené.';

  @override
  String get saveForThisWorkout => 'Uložiť pre tento tréning';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Známe pre $known z $of sérií so záťažou';
  }

  @override
  String get sessionEstimate => 'Odhad tréningu';

  @override
  String get calculatedRange => 'Vypočítaný rozsah';

  @override
  String get timedWork => 'Časovaná práca';

  @override
  String get strengthTraining => 'Silový tréning';

  @override
  String get theExercisesCouldNotBe => 'Cviky sa nepodarilo načítať.';

  @override
  String get resumeWorkout => 'Pokračovať v tréningu';

  @override
  String get strengthWorkout => 'Silový tréning';

  @override
  String get untitledTemplate => 'Šablóna bez názvu';

  @override
  String get theRecordedExercisesCouldNot =>
      'Zaznamenané cviky sa nepodarilo načítať.';

  @override
  String get exercisesPerformed => 'Vykonané cviky';

  @override
  String get comparedWithThePlanAs =>
      'Porovnané s plánom v stave, v akom bol na začiatku zaznamenávania.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Najvyššia pracovná záťaž ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => 'Odhadované 1RM, stred rozsahu';

  @override
  String get noLoggedSessionsYet => 'Zatiaľ žiadne zaznamenané tréningy.';

  @override
  String get noRadarFramesAvailable =>
      'Nie sú k dispozícii žiadne radarové snímky';

  @override
  String get playRadar => 'Prehrať radar';

  @override
  String get pauseRadar => 'Pozastaviť radar';

  @override
  String get high => 'Vysoký';

  @override
  String get clear => 'Jasno';

  @override
  String get bodyweight => 'Vlastná hmotnosť';

  @override
  String get resistance2 => 'Odpor —';

  @override
  String assistUnit(Object unit) {
    return 'Asistencia $unit';
  }

  @override
  String get reps2 => 'Opak. —';

  @override
  String get notRecorded => 'Nezaznamenané';

  @override
  String get skipped => 'Preskočené';

  @override
  String get health => 'Zdravie';

  @override
  String get manual => 'Ručne';

  @override
  String expandName(Object name) {
    return 'Rozbaliť $name';
  }

  @override
  String get open => 'Otvoriť';

  @override
  String get noScalePaired => 'Žiadna spárovaná váha';

  @override
  String get paired => 'Spárované';

  @override
  String get change => 'Zmeniť';

  @override
  String get noCuffPaired => 'Žiadna spárovaná manžeta';

  @override
  String get noPolarH10FoundWear =>
      'Nenašiel sa žiadny Polar H10. Nasaďte si pás, navlhčite elektródy a skontrolujte, či obe pripojenia Bluetooth nepoužíva iná aplikácia.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Zadajte minúty od skončenia tréningu, od 0 do 1440.';

  @override
  String get timingFollowsYourWorkout =>
      'Načasovanie sa riadi vaším tréningom.';

  @override
  String get recordingStayStill => 'Záznam · zostaňte v pokoji';

  @override
  String get meanHrBpm => 'Priemerná TF · bpm';

  @override
  String get pairAPolarH10First => 'Najprv spárujte Polar H10.';

  @override
  String get around30MinutesAfterTraining =>
      'Približne 30 minút po tréningu, keď je tréning včas k dispozícii.';

  @override
  String get reminderDiagnostics => 'Diagnostika pripomienok';

  @override
  String get forecast => 'Predpoveď';

  @override
  String forecastRange(int count) {
    return 'Tieňované: rozpätie z $count predpovedí';
  }

  @override
  String get enterAName => 'Zadajte názov';

  @override
  String get enterAValidAmount => 'Zadajte platné množstvo';

  @override
  String get enterAPositiveAmount => 'Zadajte kladné množstvo';

  @override
  String get maximum120GH => 'Maximum 120 g/h';

  @override
  String get carbohydrateTargetGH => 'Cieľ sacharidov g/h';

  @override
  String get fluidTargetMlH => 'Cieľ tekutín ml/h';

  @override
  String get sodiumTargetMgHNot => 'Cieľ sodíka mg/h (nie soli)';

  @override
  String get surfaceFeedingAccess => 'Povrch / prístup k občerstveniu';

  @override
  String get expectedAscentM => 'Očakávané prevýšenie m';

  @override
  String get expectedAltitudeM => 'Očakávaná nadmorská výška m';

  @override
  String get humidity => 'Vlhkosť %';

  @override
  String get windKmH => 'Vietor km/h';

  @override
  String get dayForecast => 'Predpoveď na deň';

  @override
  String get enteredConditions => 'Zadané podmienky';

  @override
  String get productFoodName => 'Názov produktu / potraviny';

  @override
  String get servingsQuantity => 'Porcie / množstvo';

  @override
  String get when => 'Kedy';

  @override
  String get carbohydrateGServing => 'Sacharidy g / porcia';

  @override
  String get fluidMlServing => 'Tekutiny ml / porcia';

  @override
  String get caffeineMgServing => 'Kofeín mg / porcia';

  @override
  String get proteinGServing => 'Bielkoviny g / porcia';

  @override
  String get gel => 'Gél';

  @override
  String get water => 'Voda';

  @override
  String get sportsDrink => 'Športový nápoj';

  @override
  String get bar => 'Tyčinka';

  @override
  String get finishIntakeLog => 'Dokončiť záznam príjmu';

  @override
  String get importing => 'Importujem…';

  @override
  String importNewreadings(Object newReadings) {
    return 'Importovať $newReadings';
  }

  @override
  String get reading => 'Čítam…';

  @override
  String get chooseReportPdf => 'Vybrať správu (PDF)';

  @override
  String get yourTrainingHistoryIsReady =>
      'Vaša tréningová história je pripravená';

  @override
  String get importingYourTrainingHistory =>
      'Importuje sa vaša tréningová história';

  @override
  String get stopImport => 'Zastaviť import';

  @override
  String get dismiss => 'Zavrieť';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Prehľad bez AI';

  @override
  String get noBriefing => 'Žiadny prehľad';

  @override
  String get ruleBasedSummaryFromYour =>
      'Súhrn založený na pravidlách z vašich zdravotných údajov – bez volaní API';

  @override
  String get hideTheBriefingCard => 'Skryť kartu prehľadu';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'Správa stavu';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Interaktívne mapy';

  @override
  String get chartsGraphs => 'Grafy a diagramy';

  @override
  String get secureCredentialStorage =>
      'Bezpečné ukladanie prihlasovacích údajov';

  @override
  String get markdownRendering => 'Vykresľovanie Markdown';

  @override
  String get appleOnDeviceAi => 'AI od Apple v zariadení';

  @override
  String get cryptography => 'Kryptografia';

  @override
  String get appleHealthHealthConnect => 'Apple Zdravie a Health Connect';

  @override
  String get runtimePermissions => 'Povolenia za behu';

  @override
  String get shareExport => 'Zdieľanie a export';

  @override
  String get openUrls => 'Otváranie URL';

  @override
  String get internationalisation => 'Internacionalizácia';

  @override
  String get utilities => 'Pomocné nástroje';

  @override
  String get icons => 'Ikony';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Spätná väzba k Fjelia';

  @override
  String get couldNotSendTheReport =>
      'Hlásenie sa nepodarilo odoslať. Váš text tu stále je. Skúste to znova.';

  @override
  String get yourEmail => 'Váš e-mail';

  @override
  String get enterAValidEmailAddress => 'Zadajte platnú e-mailovú adresu.';

  @override
  String get subject => 'Predmet';

  @override
  String get sending => 'Odosielam…';

  @override
  String get sendReport => 'Odoslať hlásenie';

  @override
  String get sleepRecovery => 'Spánok a regenerácia';

  @override
  String get activitiesTraining => 'Aktivity a tréning';

  @override
  String get bodyWellness => 'Telo a pohoda';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Váha Renpho';

  @override
  String get connected => 'Pripojené';

  @override
  String get notConnected => 'Nepripojené';

  @override
  String get manage => 'Spravovať';

  @override
  String get connect => 'Pripojiť';

  @override
  String get habits => 'Návyky';

  @override
  String get smokingAlcohol => 'Fajčenie, alkohol';

  @override
  String get clinicalLab => 'Laboratórne hodnoty';

  @override
  String get hba1cLipidsKidney => 'HbA1c, lipidy, obličky';

  @override
  String get sex => 'Pohlavie';

  @override
  String get smoking => 'Fajčenie';

  @override
  String get never => 'Nikdy';

  @override
  String get former => 'Bývalý';

  @override
  String get current => 'Súčasný';

  @override
  String get hba1c => 'HbA1c';

  @override
  String get diabetes => 'Cukrovka';

  @override
  String get prediabetes => 'Prediabetes';

  @override
  String get type1 => 'Typ 1';

  @override
  String get type2 => 'Typ 2';

  @override
  String get apob => 'ApoB';

  @override
  String get optionalPlansAndPaceGuides =>
      'Voliteľné. Využívajú ho plány a tempové odporúčania; tréning ovplyvňuje aj prevýšenie vyššie.';

  @override
  String get addRaceGoal2 => 'Pridať cieľ pretekov';

  @override
  String get editRaceGoal => 'Upraviť cieľ pretekov';

  @override
  String get trailRunning2 => 'Trailový beh';

  @override
  String get roadCycling => 'Cestná cyklistika';

  @override
  String get gravel => 'Gravel';

  @override
  String get indoorRowing => 'Veslovanie v interiéri';

  @override
  String get selectDate => 'Vybrať dátum';

  @override
  String get committed => 'Potvrdené';

  @override
  String get flexible => 'Flexibilné';

  @override
  String get notGoing => 'Nezúčastním sa';

  @override
  String get notSaid => 'Neuvedené';

  @override
  String get finish => 'Cieľový čas';

  @override
  String get saveGoal => 'Uložiť cieľ';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Exportovať všetky zaznamenané tréningy ako tabuľku.';

  @override
  String get backupsIncludeYourHealthData =>
      'Zálohy obsahujú vaše zdravotné údaje, tréningové plány a nastavenia profilu. Prihlasovacie údaje sú vylúčené. Obnova nahradí lokálne údaje.';

  @override
  String get trail => 'Trail';

  @override
  String get inlineSkating => 'Kolieskovanie';

  @override
  String get nordicClassic => 'Klasické bežecké lyžovanie';

  @override
  String get skateSkiing => 'Korčuľovanie na lyžiach';

  @override
  String get strength => 'Sila';

  @override
  String get walking => 'Chôdza';

  @override
  String get yoga => 'Joga';

  @override
  String get skiing => 'Lyžovanie';

  @override
  String get climbing => 'Lezenie';

  @override
  String get monday => 'Pondelok';

  @override
  String get sunday => 'Nedeľa';

  @override
  String get month => 'Mesiac';

  @override
  String get week => 'Týždeň';

  @override
  String get list => 'Zoznam';

  @override
  String get train => 'Tréning';

  @override
  String get restDay => 'Odpočinok';

  @override
  String get kilogramsKg => 'Kilogramy (kg)';

  @override
  String get poundsLb => 'Libry (lb)';

  @override
  String get regenerateWorkouts => 'Znovu vytvoriť tréningy';

  @override
  String get starting => 'Spúšťa sa';

  @override
  String get allPlannedWorkoutsDeleted =>
      'Všetky plánované tréningy boli odstránené.';

  @override
  String get searching => 'Hľadám…';

  @override
  String get searchCity => 'Hľadať mesto';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Pevná poloha bola uložená. Počasie sa obnoví.';

  @override
  String get locationDisabledThePlanWeather =>
      'Poloha je vypnutá. Karta počasia v pláne je skrytá.';

  @override
  String locationSetToName(Object name) {
    return 'Poloha nastavená na $name';
  }

  @override
  String get notEnoughDaytimeAndNighttime =>
      'Nedostatok denných a nočných meraní';

  @override
  String get onlyTheWeightWasReceived =>
      'Prijatá bola iba hmotnosť. Pre telesný tuk, svaly a ďalšie hodnoty stojte naboso na kovových elektródach, kým váha neskončí.';

  @override
  String get addYourWaistInProfile =>
      'Pridajte obvod pásu v Profile pre viscerálny tuk.';

  @override
  String get manualActivity => 'Manuálna aktivita';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'Tieto prihlasovacie údaje sú uložené zašifrované vo vašom zariadení (kľúčenka iOS / Android Keystore). Nikdy sa neposielajú na iný server ako Hilo.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Prihlasovacie údaje Coros sú uložené zašifrované vo vašom zariadení. Fjelia číta údaje priamo z cloudového API Coros, rovnakého ako webová aplikácia Coros Training Hub.';

  @override
  String get connectAnyCombinationYouCan =>
      'Pripojte ľubovoľnú kombináciu – ďalšie môžete kedykoľvek pridať neskôr v Nastaveniach.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Prihlasovacie údaje Garmin sú uložené zašifrované vo vašom zariadení. Fjelia používa neoficiálne API Garmin Connect – rovnaký prístup ako mnohé komunitné aplikácie.';

  @override
  String get enterTheVerificationCode => 'Zadajte overovací kód';

  @override
  String get appleHealthDataAccess =>
      'Fjelia číta vaše zdravotné údaje z Apple Zdravie. S vaším povolením môže do Apple Zdravie aj zapisovať synchronizované údaje. Prístup spravujete v nastaveniach zariadenia.';

  @override
  String get scanAgain => 'Hľadať znova';

  @override
  String get wearTheHiloBandDuring =>
      'Noste Hilo pás počas spánku pre nepretržité zaznamenávanie krvného tlaku. Údaje sa synchronizujú automaticky každé ráno pri otvorení aplikácie.';

  @override
  String get noPolarH10FoundWear2 =>
      'Nenašiel sa žiadny Polar H10. Nasaďte si pás s navlhčenými elektródami a uistite sa, že k nemu nie je pripojená iná aplikácia (ani hodinky); potom hľadajte znova.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Pred hľadaním si nasaďte pás s navlhčenými elektródami. Neskôr merajte cez + → Meranie HRV Polar H10; výsledky sa zobrazia vedľa nočného HRV.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Prihlásenie úspešné. Plánované tréningy sa teraz dajú odoslať do Polaru. Staršie tréningy sa importujú pri ďalšej úplnej synchronizácii histórie.';

  @override
  String get saveYourPolarFlowLogin =>
      'Uložte prihlásenie do Polar Flow, aby ste mohli odosielať plánované tréningy a importovať tréningy staršie ako 30 dní. Zostáva v kľúčenke tohto zariadenia a posiela sa iba do Polaru. Odošlite tréning z listu plánovača a potom synchronizujte Polar Flow s hodinkami. Skontrolujte, či sa zóny tepovej frekvencie v Polare zhodujú s Fjeliou.';

  @override
  String get signInToSendThis =>
      'Prihláste sa, aby ste mohli odoslať tento tréning do kalendára Polar Flow. Prihlásenie zostáva v kľúčenke tohto zariadenia a posiela sa iba do Polaru. Po odoslaní synchronizujte Polar Flow s hodinkami.';

  @override
  String get checkAndSave => 'Skontrolovať a uložiť';

  @override
  String get noScaleFoundStepOn =>
      'Nenašla sa žiadna váha. Postavte sa na váhu, aby sa prebudila, a hľadajte znova.';

  @override
  String get stepOnTheScaleBefore =>
      'Pred hľadaním sa postavte na váhu, aby sa prebudila. Neskôr merajte cez + → Váha RENPHO.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Prihlasovacie údaje Renpho sú uložené zašifrované vo vašom zariadení. Fjelia komunikuje priamo s cloudovým API Renpho.';

  @override
  String get couldNotSendSmsCheck =>
      'SMS sa nepodarilo odoslať. Skontrolujte telefónne číslo a internetové pripojenie.';

  @override
  String get theEmailIsUsedFor =>
      'E-mail sa používa na bezpečné podpisovanie požiadaviek a neposiela sa na servery Suunto.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto používa overenie cez SMS (rovnako ako aplikácia Suunto). Na váš telefón sa pošle jednorazový PIN. Prihlasovacie údaje sú uložené zašifrované iba v zariadení.';

  @override
  String get tellUsAboutYourRace =>
      'Povedzte nám o svojich pretekoch a rozvrhu. Fjelia vytvorí plán hneď a vašu úroveň zistí z minulých aktivít (Garmin, Suunto, Polar, COROS, Apple Zdravie), keď sa stiahnu.';

  @override
  String get noAccountConnectedSoFjelia =>
      'Nie je pripojený žiadny účet, takže Fjelia nemá históriu, z ktorej by sa učila. Pripojte Garmin, Suunto, Polar, COROS alebo Apple Zdravie a rozhodne váš skutočný tréning.';

  @override
  String get yourPastActivitiesAreStill =>
      'Vaše minulé aktivity sa ešte importujú. Plán môžete vytvoriť hneď – po dokončení importu sa automaticky spresní.';

  @override
  String get buildingYourPlan => 'Vytváram váš plán…';

  @override
  String get saveContinue => 'Uložiť a pokračovať';

  @override
  String get addYourMainPriorityA =>
      'Pridajte svoje hlavné preteky (priorita A). Plán sa periodizuje smerom k nim: základ, budovanie, vrchol a zníženie záťaže.';

  @override
  String get noMeasurementsYet => 'Zatiaľ žiadne merania';

  @override
  String get date => 'Dátum';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'Hlboký spánok je pod optimom ($round %). Vyhnite sa alkoholu a ťažkým jedlám 3 h pred spaním.';
  }

  @override
  String get finishWithSetsOpen => 'Ukončiť s otvorenými sériami?';

  @override
  String get completeThePlannedWorkout => 'Dokončiť plánovaný tréning?';

  @override
  String get marksThePlannedSessionAs =>
      'Označí plánovaný tréning ako dokončený týmto tréningom.';

  @override
  String get discardThisWorkout => 'Zahodiť tento tréning?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Odstráni tréning a každú v ňom zaznamenanú sériu.';

  @override
  String assistanceName(Object name) {
    return 'Asistencia ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Zadajte sekundy alebo m:ss.';

  @override
  String get enterTheLoadAsA => 'Zadajte záťaž ako číslo.';

  @override
  String get loadCannotBeNegative => 'Záťaž nemôže byť záporná.';

  @override
  String get enterTheEffortValue => 'Zadajte hodnotu námahy.';

  @override
  String get nameTheExercise => 'Pomenujte cvik.';

  @override
  String get atLeastOneImplement => 'Aspoň jedno náradie.';

  @override
  String get anIncrementMustBePositive => 'Prírastok musí byť kladný.';

  @override
  String get enterAPositiveStep => 'Zadajte kladný krok.';

  @override
  String get repsInReserve => 'Opakovania v rezerve';

  @override
  String get loadPerImplement => 'Záťaž na náradie';

  @override
  String get restAfterThisSet => 'Pauza po tejto sérii';

  @override
  String get enterHowLongTheSet => 'Zadajte, ako dlho séria trvala.';

  @override
  String get repsDonePerSide => 'Vykonané opakovania na stranu';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Plánované $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext => 'Odpočinok pred ďalšou sériou';

  @override
  String get equipment => 'Vybavenie';

  @override
  String get implementsUsedTogether => 'Náradie používané spolu';

  @override
  String get smallestLoadStepOptional => 'Najmenší krok záťaže (voliteľné)';

  @override
  String get theSmallestChangeYourPlates =>
      'Najmenšia zmena, ktorú umožňujú vaše kotúče, jednoručky alebo stroj; zapamätá sa pre toto vybavenie.';

  @override
  String get loadStep => 'Krok záťaže';

  @override
  String get finishWithIncompleteData => 'Ukončiť s neúplnými údajmi?';

  @override
  String get leaveWithoutSaving => 'Odísť bez uloženia?';

  @override
  String get theLastChangeCouldNot => 'Poslednú zmenu sa nepodarilo uložiť.';

  @override
  String get comparedWithAPlanChosen =>
      'Porovnané s plánom zvoleným po tréningu. Plánované hodnoty sú orientačné, nie výsledky.';

  @override
  String get lastSet => 'Posledná séria';

  @override
  String get templateName => 'Názov šablóny';

  @override
  String get betweenExercises => 'Medzi cvikmi';

  @override
  String get betweenRounds => 'Medzi kolami';

  @override
  String get discardChanges => 'Zahodiť zmeny?';

  @override
  String get yourEditsToThisWorkout =>
      'Vaše úpravy tohto tréningu nie sú uložené.';

  @override
  String get estimatedDuration => 'Odhadované trvanie';

  @override
  String get workingSets => 'Pracovné série';

  @override
  String get estimatedExternalVolume => 'Odhadovaný vonkajší objem';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Záťaž zvýšená z $unit na $unit2 po vašej kontrole (pravidlo v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'Plánovaný tréning nemá žiadne cviky na zaznamenanie.';

  @override
  String get completedSets => 'Dokončené série';

  @override
  String get knownExternalVolume => 'Známy vonkajší objem';

  @override
  String get updateStrengthSessions2 => 'Aktualizovať silové tréningy?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Nadchádzajúce tréningy sa naplánujú odznova od dnes: sila sleduje vaše ciele pretekov v každý silový deň s rôznorodými tréningmi. Dokončené a preskočené tréningy zostanú; cviky, ktoré ste zmenili v nadchádzajúcom silovom tréningu, sa nahradia.';

  @override
  String get thisSessionUsesAnEarlier =>
      'Tento tréning používa staršiu silovú šablónu. Aktualizované plány menia silu podľa fázy a cieľa pretekov a využívajú každý silový deň.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'Odhadované 1RM používa Epleyho a Brzyckého vzorec na dokončené pracovné série s 1–10 opakovaniami a známou záťažou a zobrazuje sa ako rozsah medzi nimi. Je to odhad, nie testované maximum.';

  @override
  String get localWeather => 'Miestne počasie';

  @override
  String get today => 'Dnes';

  @override
  String get low => 'Nízky';

  @override
  String get moderate => 'Mierny';

  @override
  String get overcast => 'Zamračené';

  @override
  String get partlyCloudy => 'Polooblačno';

  @override
  String collapseName(Object name) {
    return 'Zbaliť $name';
  }

  @override
  String get variableLoads => 'Premenlivé záťaže';

  @override
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  ) {
    return 'Pravidlo v$strengthProgressionRuleVersion: posledné $strengthProgressionMinSessions porovnateľné tréningy, každá séria na hornej hranici cieľa opakovaní, so zaznamenanou námahou a nie ťažšie, než bolo zamýšľané. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Pred hľadaním sa postavte na váhu';

  @override
  String get scanning => 'Vyhľadávam…';

  @override
  String get pair => 'Spárovať';

  @override
  String get selectYourAktiiaPWristband =>
      'Vyberte svoj náramok AKTIIA P…. Ak nie je viditeľný, položte ho na nabíjačku, aby sa prebudil.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Meranie bolo prerušené, keď bola aplikácia na pozadí. Zopakujte ho.';

  @override
  String get noRecentRrDataWith =>
      'Žiadne nedávne údaje RR s dobrým kontaktom. Skontrolujte pás a zopakujte meranie.';

  @override
  String get settlingStayStill => 'Ustaľovanie · zostaňte v pokoji';

  @override
  String get deleteSpotHrvMeasurement => 'Odstrániť bodové meranie HRV?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'Tým sa odstráni záznam a jeho surové intervaly RR.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Zdravie prestalo odpovedať, preto ho Fjelia odpojila a už nečíta ani nezapisuje zdravotné údaje.\n\nZnova povoľte Fjelia v Nastavenia → Zdravie → Prístup k údajom a zariadenia → Fjelia a potom znova pripojte Apple Zdravie.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'Tým sa odstráni vybrané meranie sily stisku.';

  @override
  String get hideReminderDiagnostics => 'Skryť diagnostiku pripomienok';

  @override
  String get loading => 'Načítava sa…';

  @override
  String get touchTheChartForDetails =>
      'Ťuknutím na graf zobrazíte podrobnosti';

  @override
  String get indoor => 'Interiér';

  @override
  String get road => 'Cesta';

  @override
  String get technical => 'Technický';

  @override
  String get snow => 'Sneh';

  @override
  String get pool => 'Bazén';

  @override
  String get openWater => 'Otvorená voda';

  @override
  String get ambientTemperatureC => 'Okolitá teplota °C';

  @override
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  ) {
    return 'Vezmite približne $gels gélov ($gelCarbs g sacharidov každý) + $bottles × fľaše po $bottleMl ml. $drinkCarbs g sacharidov pochádza z nápojového prášku.';
  }

  @override
  String get intakeNotRecorded => 'Príjem nezaznamenaný';

  @override
  String get loggingDeclinedIntakeUnknown =>
      'Zaznamenávanie odmietnuté – príjem neznámy';

  @override
  String get confirmedNoIntake => 'Potvrdené: žiadny príjem';

  @override
  String get draft => 'Koncept · ';

  @override
  String get actualIntakePerServing => 'Skutočný príjem · na porciu';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minúta tréningu (iba počas, voliteľné)';

  @override
  String get sodiumMgServingNotSalt => 'Sodík mg / porcia (nie soľ)';

  @override
  String get comfortable => 'Komfortné';

  @override
  String get mildSymptoms => 'Mierne príznaky';

  @override
  String get moderateSymptoms => 'Stredné príznaky';

  @override
  String get severeSymptoms => 'Závažné príznaky';

  @override
  String get personalNutritionSettings => 'Osobné nastavenia výživy';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Natrénovaná tolerancia sacharidov g/h (do 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Exportujte mesačnú správu ako PDF v aplikácii Hilo a vyberte ju tu. Importujú sa iba merania; meno, e-mail a telesné údaje v správe sa ignorujú.';

  @override
  String get nothingNewAllReadingsWere =>
      'Nič nové: všetky merania už boli uložené.';

  @override
  String get historyImportIncomplete => 'Import histórie je neúplný';

  @override
  String get youCanKeepUsingFjelia =>
      'Fjeliu môžete ďalej používať, ale nechajte ju otvorenú: iOS pozastaví import, keď je aplikácia na pozadí, a pokračuje pri ďalšom otvorení. Váš plán sa kalibruje po dokončení importu.';

  @override
  String get addYourBirthYearIn =>
      'Pridajte rok narodenia v Nastavenia → Profil, aby ste videli svoj odhad.';

  @override
  String get fitnessAge => 'Vek kondície';

  @override
  String get estLifespan => 'Odh. dĺžka života';

  @override
  String get delta => 'Rozdiel';

  @override
  String couldNotOpenKey(Object key) {
    return 'Nepodarilo sa otvoriť $key';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence nie je na tomto zariadení dostupná. Použite Free AI alebo vyberte iného poskytovateľa.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Personalizovaný prehľad na ráno/obed/popoludnie/večer';

  @override
  String get enterASubject => 'Zadajte predmet.';

  @override
  String get message => 'Správa';

  @override
  String get enterAMessageOfAt => 'Zadajte správu s aspoň 10 znakmi.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (krvný tlak)';

  @override
  String get renphoBodyScale => 'Renpho (osobná váha)';

  @override
  String get hiloPodCuff => 'Hilo Pod / manžeta';

  @override
  String disconnectLabel(Object label) {
    return 'Odpojiť $label?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'Vaše uložené merania zostanú v tomto zariadení.';

  @override
  String get notEnoughRecentHeartRate =>
      'Nedostatok nedávnych údajov o tepovej frekvencii na úpravu zón.';

  @override
  String get aerobicBase => 'Aeróbna základňa';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Laktátový prah';

  @override
  String get birthYearHeightWaist => 'Rok narodenia, výška, pás';

  @override
  String get enterAValidValue => 'Zadajte platnú hodnotu';

  @override
  String get birthYear => 'Rok narodenia';

  @override
  String get height => 'Výška';

  @override
  String get waist => 'Pás';

  @override
  String get yearsSinceQuit => 'Roky od skončenia';

  @override
  String get cigarettesPerDay => 'Cigarety za deň';

  @override
  String get standardDrinksPerMonth => 'Štandardné nápoje za mesiac';

  @override
  String get enterAValidNumber => 'Zadajte platné číslo';

  @override
  String get enterARaceName => 'Zadajte názov pretekov';

  @override
  String get useHMmOrH =>
      'Použite h:mm alebo h:mm:ss, čas, ktorý by ste naozaj vedeli zabehnúť';

  @override
  String get flexibleThePlanMayDrop =>
      'Flexibilné: plán môže toto podujatie vynechať, ak koliduje s dôležitejším.';

  @override
  String get selectARaceDate => 'Vyberte dátum pretekov';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'Je to desaťnásobok (alebo desatina) obvyklých $likely km. Použiť namiesto toho $likely km?';
  }

  @override
  String get addGoal => 'Pridať cieľ';

  @override
  String get restoreFailed => 'Obnova zlyhala';

  @override
  String get replaceLocalData => 'Nahradiť lokálne údaje?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Obnovením tejto zálohy sa nahradia všetky lokálne zdravotné a tréningové záznamy. Existujúce prihlasovacie údaje zostanú zachované.';

  @override
  String get openingBackupZip => 'Otvára sa ZIP so zálohou';

  @override
  String get addAFutureRaceGoal => 'Najprv pridajte budúci cieľ pretekov.';

  @override
  String get deleteAllWorkouts2 => 'Odstrániť všetky tréningy?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'Tým sa odstránia plánované tréningy v tomto telefóne a na pripojenej platforme hodiniek. Dokončené aktivity zostanú.';

  @override
  String get regenerateWorkouts2 => 'Znovu vytvoriť tréningy?';

  @override
  String get noRaceGoalsYetAdd =>
      'Zatiaľ žiadne ciele pretekov. Pridajte jeden alebo synchronizujte z Garminu.';

  @override
  String get deleteRaceGoal => 'Odstrániť cieľ pretekov?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Odstránenie zlyhalo: $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'Všetky plánované tréningy boli odstránené. Odstránené z vašich platforiem: $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Používa sa aktuálna poloha: $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Spánok';

  @override
  String get typeBloodPressure => 'Krvný tlak';

  @override
  String get addHiloBpReportPdf => 'Pridať správu o tlaku Hilo (PDF)';

  @override
  String get hiloCuffBle => 'Manžeta Hilo (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / pulzný oxymeter';

  @override
  String get typeWeightScale => 'Osobná váha';

  @override
  String get polarH10HrvMeasurement => 'Meranie HRV Polar H10';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'Meranie by sa začalo približne $minutes min po skončení tréningu.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'Meranie sa začalo $minutes min po skončení tréningu.';
  }

  @override
  String get unknown => 'Neznáme';

  @override
  String get before => 'Pred';

  @override
  String get during => 'Počas';

  @override
  String get after => 'Po';

  @override
  String get enumWarmUp => 'Rozcvičenie';

  @override
  String get enumWorking => 'Pracovná';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Technika';

  @override
  String get enumExternalLoad => 'Vonkajšia záťaž';

  @override
  String get enumBandResistance => 'Guma / odpor';

  @override
  String get enumTotalLoad => 'Celková záťaž';

  @override
  String get enumPerImplement => 'Na náradie';

  @override
  String get enumOneImplement => 'Jedno náradie';

  @override
  String get enumBothSides => 'Obe strany';

  @override
  String get enumAlternatingTotalReps => 'Striedavo, celkový počet opakovaní';

  @override
  String get enumPartial => 'Čiastočne';

  @override
  String get enumFailed => 'Nepodarilo sa';

  @override
  String get enumStraightSets => 'Klasické série';

  @override
  String get enumSuperset => 'Superséria';

  @override
  String get enumCircuit => 'Okruh';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Pred tréningom';

  @override
  String get enumAfterTraining => 'Po tréningu';

  @override
  String get enumResting => 'V pokoji';

  @override
  String get enumSeated => 'Sediačky';

  @override
  String get enumLyingDown => 'Ležiačky';

  @override
  String get duringRoutineGelsAreNot =>
      'Počas: pravidelné géle nie sú pri tomto krátkom/ľahkom tréningu potrebné. Pite podľa smädu.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'Počas: rozložte sacharidy a nápoje do malých, pravidelných dávok. Sacharidy z nápoja počítajte do rovnakého súčtu ako géle a jedlo.';

  @override
  String get fluidIsAnEditableStarting =>
      'Tekutiny sú upraviteľný východiskový odhad, nie kvóta. Riaďte sa smädom, zvyknutým príjmom a nameranými stratami potu; nenúťte sa piť viac vody.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'Po: dajte si sacharidy a jedlo s bielkovinami. Uprednostnite doplnenie energie a tekutín, ak sa blíži ďalší tréning.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Plávanie: položte označenú fľašu na okraj bazéna a využite prestávky medzi sériami na dúšky alebo občerstvenie. Podmienky v bazéne sa môžu líšiť od vonkajšieho počasia.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Beh: noste so sebou ľahko dostupné géle/fľaše alebo plánujte občerstvenie na stanovištiach; pred pretekmi si vyskúšajte rovnaké produkty a načasovanie.';

  @override
  String get servingSizesAndToleranceMust =>
      'Veľkosti porcií a tolerancia musia byť kladné.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Zadajte konečné, nezáporné merania.';

  @override
  String get targetsMustBeFiniteAnd => 'Ciele musia byť konečné a nezáporné.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Podmienky musia byť konečné alebo neznáme.';

  @override
  String get humidityMustBeBetween0 => 'Vlhkosť musí byť medzi 0 a 100 %.';

  @override
  String get noIntakeCannotIncludeFood =>
      '„Žiadny príjem“ nemôže zahŕňať jedlo ani nápoje.';

  @override
  String get addAnItemOrConfirm =>
      'Pridajte položku alebo potvrďte, že ste nič neskonzumovali.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Každý príjem vyžaduje produkt a platné načasovanie.';

  @override
  String get quantityMustBePositive => 'Množstvo musí byť kladné.';

  @override
  String get thisActivityNoLongerExists => 'Táto aktivita už neexistuje.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'Natrénovaná tolerancia sacharidov nesmie presiahnuť 120 g/h.';

  @override
  String get measuredSweatRateMustBe =>
      'Nameraná rýchlosť potenia musí byť kladná alebo ponechaná neznáma.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Pred výberom vyššieho cieľa zvýšte natrénovanú toleranciu v nastaveniach výživy.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'Cieľ tekutín presahuje vašu nameranú rýchlosť potenia. Skontrolujte meranie alebo cieľ.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'Uplynutý čas tréningu musí byť kladný alebo prázdny.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Množstvá príjmu musia byť konečné a nezáporné.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'Vybraná stratégia nie je k dispozícii. Vyberte inú stratégiu alebo žiadne porovnanie.';

  @override
  String get recordYourWorkoutNutrition => 'Zaznamenajte výživu z tréningu';

  @override
  String get addTheFoodAndFluids =>
      'Pridajte jedlo a tekutiny, ktoré ste skutočne skonzumovali, do histórie aktivity.';

  @override
  String get logIntake => 'Zaznamenať príjem';

  @override
  String nutritionReminderTitle(String name) {
    return 'Nová aktivita: $name';
  }

  @override
  String get nutritionReminderBody => 'Zapíšte, čo ste jedli a pili.';

  @override
  String get nutritionReminderHrvHint => 'HRV po tréningu ešte nie je zmerané.';

  @override
  String get in30Minutes => 'Za 30 minút';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Návrhy záťaže pokrývajú iba klasické série s opakovaniami.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Vyžaduje $strengthProgressionMinSessions zaznamenané tréningy tohto cviku.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'Nedávna história je príliš stará na návrh.';

  @override
  String get theLastSessionDidNot =>
      'Posledný tréning nepoužil jednu známu záťaž.';

  @override
  String get theLoadChangedBetweenThe =>
      'Záťaž sa medzi nedávnymi tréningmi zmenila.';

  @override
  String get notEverySetReachedThe =>
      'Nie každá séria dosiahla horný limit cieľa opakovaní.';

  @override
  String get recordEffortRirOrRpe =>
      'Zaznamenajte námahu (RIR alebo RPE) v poslednej sérii, aby ste dostali návrhy.';

  @override
  String get recentSetsWereHarderThan =>
      'Nedávne série boli ťažšie, než sa zamýšľalo.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'Tento tréning už má vlastnú záťaž; zostáva podľa nastavenia.';

  @override
  String get yourRecentSetsMetThe =>
      'Vaše nedávne série splnili pravidlo progresie. Nastavte najmenší krok záťaže pre toto vybavenie a skontrolujte záťaž.';

  @override
  String get thisWorkoutNoLongerExists => 'Tento tréning už neexistuje.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'Tento silový plán sa nedá prečítať ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 => 'Tento silový plán sa nedá prečítať.';

  @override
  String get addAtLeastOneExercise => 'Pridajte aspoň jeden cvik.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'Tento tréning bol zmenený inde. Vaše úpravy sú zachované; načítajte znova, aby ste videli novšiu verziu.';

  @override
  String get thePlanThisWorkoutIs =>
      'Plán, s ktorým sa tento tréning porovnáva, sa nedá prečítať.';

  @override
  String get thisLogWasChangedElsewhere =>
      'Tento záznam bol zmenený inde. Vaše záznamy sú zachované; načítajte znova, aby ste videli novšiu verziu.';

  @override
  String get thisZipIsNotA => 'Tento ZIP nie je podporovaná záloha Fjelia.';

  @override
  String get theBackupDatabaseIsDamaged => 'Databáza zálohy je poškodená.';

  @override
  String get invalidBackupData => 'Neplatné údaje zálohy.';

  @override
  String get backupTablesDoNotMatch => 'Tabuľky zálohy sa nezhodujú.';

  @override
  String get invalidBackupColumns => 'Neplatné stĺpce zálohy.';

  @override
  String get migratingOriginalAppBackup =>
      'Migruje sa záloha pôvodnej aplikácie';

  @override
  String get theOriginalBackupIsMissing =>
      'V pôvodnej zálohe chýbajú požadované tabuľky.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'Formát zálohy alebo verzia databázy sa nezhoduje.';

  @override
  String get restoringRecords => 'Obnovujú sa záznamy';

  @override
  String get restoringSettings => 'Obnovujú sa nastavenia';

  @override
  String get restoreComplete => 'Obnova dokončená';

  @override
  String get effortMustBeANumber => 'Námaha musí byť číslo.';

  @override
  String get theDurationEstimateMustBe => 'Odhad trvania musí byť kladný.';

  @override
  String get restCannotBeNegative => 'Odpočinok nemôže byť záporný.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Zadajte vykonané opakovania; plán má rozsah.';

  @override
  String get enterTheLoadThePlan => 'Zadajte záťaž; plán žiadnu nemá.';

  @override
  String get enterTheResistanceThePlan => 'Zadajte odpor; plán žiadny nemá.';

  @override
  String get poorSensorContact => 'Slabý kontakt senzora';

  @override
  String get moreThan25FromLocal => 'Viac ako 25 % od lokálneho mediánu';

  @override
  String get workoutNutrition => 'Výživa pri tréningu';

  @override
  String get postWorkoutFoodAndFluid =>
      'Pripomienka záznamu jedla a tekutín po tréningu';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Pripomienka merania HRV po tréningu';

  @override
  String get rirRunsFrom0To => 'RIR sa pohybuje od 0 do 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE sa pohybuje od 1 do 10.';

  @override
  String get repetitionsCannotBeNegative => 'Opakovania nemôžu byť záporné.';

  @override
  String get timedWorkMustBeLonger =>
      'Časovaná práca musí trvať dlhšie ako nula sekúnd.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Vyberte opakovania alebo časovanú prácu, nie oboje.';

  @override
  String get loadMustBeAFinite => 'Záťaž musí byť konečné, nezáporné číslo.';

  @override
  String get durationCannotBeNegative => 'Trvanie nemôže byť záporné.';

  @override
  String get hrTimeline => 'Priebeh TF';

  @override
  String get dayTrainingLoad => 'Denná tréningová záťaž';

  @override
  String get weekdayComparison => 'Porovnanie dní v týždni';

  @override
  String get weeklyTrainingLoad => 'Týždenná tréningová záťaž';

  @override
  String get zonePolarization => 'Polarizácia zón';

  @override
  String get elevationOverview => 'Prehľad prevýšenia';

  @override
  String get trainingMonitor => 'Tréningový monitor';

  @override
  String get formAtlCtlTsb => 'Forma ATL / CTL / TSB';

  @override
  String get trainingPlanProgress => 'Postup tréningového plánu';

  @override
  String get rhrSleep => 'Pokojová TF v spánku';

  @override
  String get hrvSleep => 'HRV v spánku';

  @override
  String get spo2Sleep => 'SpO₂ v spánku';

  @override
  String get respRate => 'Dychová frekvencia';

  @override
  String get stress => 'Stres';

  @override
  String get skinTemp => 'Teplota pokožky';

  @override
  String get steps => 'Kroky';

  @override
  String get tonightsSleep => 'Potreba spánku';

  @override
  String get activityLog => 'Záznam aktivít';

  @override
  String get activityLog2 => 'Záznam aktivít';

  @override
  String get history2 => 'HISTÓRIA';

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
  String get heatAcclimation2 => 'AKLIMATIZÁCIA NA TEPLO';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'PREVÝŠENIE';

  @override
  String get t12WeekHistory => '12-TÝŽDŇOVÁ HISTÓRIA';

  @override
  String get zonePolarization2 => 'POLARIZÁCIA ZÓN';

  @override
  String get t5WeekHistory => '5-TÝŽDŇOVÁ HISTÓRIA';

  @override
  String get easy => 'ĽAHKÉ %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones z $recorded aktivít s údajmi o zónach TF';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples zrekonštruovaných zo zaznamenaných vzoriek TF';
  }

  @override
  String get easyZ12ModerateZ3 => 'Ľahké: Z1–2 · Mierne: Z3 · Ťažké: Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Aktivity bez údajov o zónach TF sú z percent vylúčené.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'PRIEM $average $unit';
  }

  @override
  String get weekdayComparison2 => 'POROVNANIE DNÍ V TÝŽDNI';

  @override
  String get trainingPlanProgress2 => 'POSTUP TRÉNINGOVÉHO PLÁNU';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Týždeň $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => '30-MINÚTOVÝ ČASOVKA – LT2';

  @override
  String get run30MinutesAtThe =>
      'Bežte 30 minút na najvyššej udržateľnej námahe – kontrolovane, nie šprintom. Do námahy sa nabiehajte; nezačínajte príliš rýchlo. Priemerné tempo a TF posledných 20 minút sú vaše LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Zaznamenajte ako bežný beh vonku. Spustite hodinky, poznačte si čas a bežte 30 min v pretekárskom úsilí.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 min celkom · rovinatá trať · nie po ťažkom tréningu';

  @override
  String get doNotStartTooFast =>
      'Nezačínajte príliš rýchlo. Snažte sa o rovnomerné medzičasy.';

  @override
  String get theAppAveragesHrAnd =>
      'Aplikácia spriemeruje TF a tempo za posledných 20 minút testu, po rozcvičke a prvých 10 minútach. Zaznamenanú aktivitu vyberte v časti Vypočítať.';

  @override
  String get lt2Pace => 'TEMPO LT2';

  @override
  String get activityRunningEnoughTimeFor =>
      'Aktivita (beh, dosť času na rozcvičku + 30 min, s TF)';

  @override
  String get selectTheTtActivity => 'Vyberte aktivitu testu';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Rozcvička pred testom';

  @override
  String roundMin(Object round) {
    return '$round min';
  }

  @override
  String get clearResults => 'Vymazať výsledky';

  @override
  String get heartRate2 => 'TEPOVÁ FREKVENCIA';

  @override
  String get paceSecKmLowerIs => 'Tempo (s/km – nižšie je rýchlejšie)';

  @override
  String get thresholdsFitnessTests => 'Prahy a testy kondície';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'Tempo VO₂';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'Nastaviť FTP ručne';

  @override
  String get calculateFromAnActivity => 'Vypočítať z aktivity';

  @override
  String get setFtp => 'Nastaviť FTP';

  @override
  String get ftpWatts => 'FTP (watty)';

  @override
  String get ftpCyclingThresholdPower => 'FTP – PRAHOVÝ VÝKON V CYKLISTIKE';

  @override
  String get ftpHistory => 'HISTÓRIA FTP';

  @override
  String get updateFromActivity => 'AKTUALIZOVAŤ Z AKTIVITY';

  @override
  String get tapAnActivityFtpBest =>
      'Ťuknite na aktivitu – FTP = najlepší 20-min výkon × 0,95';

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
      'Žiadne jazdy s 20 minútami nepretržitých údajov o výkone.';

  @override
  String get enterFtpManually => 'Zadať FTP ručne';

  @override
  String get selectTheTestActivity => 'Vyberte aktivitu testu';

  @override
  String get formAtlCtlTsb2 => 'FORMA · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen =>
      'Zavrieť formu tréningu na celú obrazovku';

  @override
  String get expandTrainingForm => 'Rozbaliť formu tréningu';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Vypočítané od prvého dostupného záznamu záťaže. Dni bez zaznamenanej záťaže sa počítajú ako nula; skorší tréning nie je známy.';

  @override
  String get trainingMonitor2 => 'TRÉNINGOVÝ MONITOR';

  @override
  String get cyclingPowerZones => 'VÝKONNOSTNÉ ZÓNY V CYKLISTIKE';

  @override
  String get weeklyTrainingLoad2 => 'TÝŽDENNÁ TRÉNINGOVÁ ZÁŤAŽ';

  @override
  String get prevWeek => 'MIN. TÝŽDEŇ';

  @override
  String get bySport => 'PODĽA ŠPORTU';

  @override
  String get noActivitiesThisWeek => 'Tento týždeň žiadne aktivity';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Tréning Garmin · $scheduledDate';
  }

  @override
  String get yourNote => 'Vaša poznámka';

  @override
  String get askAiCoach => 'Opýtať sa FjeliaAI';

  @override
  String get aiSettings => 'Nastavenia AI';

  @override
  String get askYourCoach => 'Opýtaj sa FjeliaAI…';

  @override
  String get sendMessage => 'Odoslať správu';

  @override
  String get sendFeedbackOrReportA =>
      'Odoslať spätnú väzbu alebo nahlásiť chybu';

  @override
  String get addMeasurement2 => 'Pridať meranie';

  @override
  String get syncLabel2 => 'Synchronizovať';

  @override
  String get syncToday => 'Synchronizovať dnes';

  @override
  String get fullSync1Year => 'Úplná synchronizácia · 1 rok';

  @override
  String get fullSyncComplete => 'Úplná synchronizácia · Dokončená';

  @override
  String get syncingYourData => 'Synchronizujú sa vaše údaje…';

  @override
  String lLeftkgRRightkgKg2(Object leftKg, Object rightKg) {
    return 'Ľ $leftKg  P $rightKg kg';
  }

  @override
  String weightKgFatBodyfatMuscle(
    Object weight,
    Object bodyFat,
    Object muscleMass,
  ) {
    return '$weight kg · Tuk $bodyFat % · Svaly $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Počasie nedostupné · Ťuknutím skúsite znova';

  @override
  String get weatherSetYourLocation => 'Počasie · Nastavte svoju polohu';

  @override
  String get t7DayForecast => '7-DŇOVÁ PREDPOVEĎ';

  @override
  String get minMax => 'min/max';

  @override
  String get rainMm2 => 'dážď mm';

  @override
  String get uvMax => 'UV max';

  @override
  String get kmH => 'km/h';

  @override
  String alt(Object alt) {
    return '→ $alt';
  }

  @override
  String raceGoalsLength(Object length) {
    return 'Ciele pretekov · $length';
  }

  @override
  String gWk(Object g) {
    return '$g týž.';
  }

  @override
  String weeks(Object weeks) {
    return '$weeks';
  }

  @override
  String get weeks2 => 'týždne';

  @override
  String get upcoming => 'NADCHÁDZAJÚCE';

  @override
  String lengthMoreDays(Object length) {
    return '+ ďalších $length dní';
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
      '○ Plánované   ● Dokončené   ✕ Preskočené';

  @override
  String get heartRate3 => 'Tepová frekvencia';

  @override
  String get watts => 'Watty';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'Kroky dávajú dokopy $total; plán počíta $plannedDurationMin min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Typické rozdelenie pre tento druh tréningu; nie sú kroky, z ktorých by sa dalo vypočítať.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label dostane každý cvik so sériami, opakovaniami a záťažou. Rozsahy opakovaní, námaha a tempo zostávajú vo Fjelii.';
  }

  @override
  String get markAsRest => 'Označiť ako odpočinok';

  @override
  String get changeSport => 'Zmeniť šport';

  @override
  String get replacementSport => 'Náhradný šport';

  @override
  String get replacementLoadNote =>
      'Trvanie, plánované zóny srdcovej frekvencie a cieľ záťaže zostávajú zachované. Ciele tempa a výkonu sa prispôsobia novému športu.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'Pôvodný tréning sa odstráni z týchto tréningových kalendárov: $platforms.';
  }

  @override
  String get applySportChange => 'Naplánovať náhradný tréning';

  @override
  String get restoreWorkout => 'Obnoviť tréning';

  @override
  String get skipThisWorkout => 'Preskočiť tento tréning?';

  @override
  String get previousWeek => 'Predchádzajúci týždeň';

  @override
  String get backToThisWeek => 'Späť na tento týždeň';

  @override
  String get thisWeek => 'Tento týždeň';

  @override
  String get nextWeek => 'Nasledujúci týždeň';

  @override
  String get today2 => 'DNES';

  @override
  String get route => 'TRASA';

  @override
  String get feedback => 'Spätná väzba';

  @override
  String get plannedWorkout => 'Plánovaný tréning';

  @override
  String get delete => 'Odstrániť';

  @override
  String get chatAi => 'AI chat';

  @override
  String get trainingLoad => 'Tréningová záťaž';

  @override
  String get dayTrainingLoad2 => 'DENNÁ TRÉNINGOVÁ ZÁŤAŽ';

  @override
  String get trimp => ' TRIMP';

  @override
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter) {
    return '$scoreBefore → $scoreAfter';
  }

  @override
  String get temperatureOverTime => 'TEPLOTA V ČASE';

  @override
  String roundh(Object round) {
    return '${round}h';
  }

  @override
  String get timeInHrZones => 'Čas v zónach TF';

  @override
  String get route2 => 'Trasa';

  @override
  String get start => 'Štart';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return 'Prehľad: $toUpperCase$substring';
  }

  @override
  String get chatWithAiAboutThis => 'Chatovať s AI o tomto prehľade';

  @override
  String get whyThisRecommendation => 'Prečo toto odporúčanie?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Predchádzajúci deň';

  @override
  String get nextDay => 'Nasledujúci deň';

  @override
  String get updating => 'Aktualizuje sa';

  @override
  String get resting => 'V POKOJI';

  @override
  String get noTimedReadings => 'Žiadne časované merania';

  @override
  String get avg => 'PRIEM';

  @override
  String get peak => 'VRCHOL';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return '$avgHeartRate bpm priem.';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Časovo vážený priemer za zaznamenané obdobia. Medzery bez meraní sú vylúčené.';

  @override
  String get previousHeartRatePeriod =>
      'Predchádzajúce obdobie tepovej frekvencie';

  @override
  String get nextHeartRatePeriod => 'Nasledujúce obdobie tepovej frekvencie';

  @override
  String get avgHr => 'Priem. TF';

  @override
  String get restingHr => 'Pokojová TF';

  @override
  String get both => 'Obe';

  @override
  String averagelabelFixedMs(Object averageLabel, Object fixed) {
    return '$averageLabel $fixed ms';
  }

  @override
  String get measureWithPolarH10 => 'Merať s Polar H10';

  @override
  String get ms => 'ms';

  @override
  String get noWorkoutInThisPeriod =>
      'Žiadny tréning v tomto období nemá porovnateľný pár pred/po.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Každý tréning sa počíta raz; opisuje to vaše páry, nehodnotí ich.';
  }

  @override
  String get workoutFinished => 'Tréning skončil?';

  @override
  String get yourWorkoutIsNotIn =>
      'Váš tréning ešte nie je vo Fjelii. Ak skončil, uveďte kedy a pripomienka sa môže riadiť skutočným koncom. Inak sa zobrazí po synchronizácii hodiniek.';

  @override
  String get workoutFinished2 => 'Tréning skončil';

  @override
  String get theWorkoutMustStartAfter =>
      'Tréning musí začať po meraní a skončiť po svojom začiatku, nie v budúcnosti.';

  @override
  String daysDAvg(Object days) {
    return '$days D priem.';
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
  String get previousPeriod => 'Predchádzajúce obdobie';

  @override
  String get nextPeriod => 'Nasledujúce obdobie';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'Nočné HRV odráža regeneráciu. Porovnávajte svoje hodnoty s vlastnou základnou v čase.';

  @override
  String get moveThisWorkout => 'PRESUNÚŤ TENTO TRÉNING';

  @override
  String get pickDate => 'Vybrať dátum';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Presunuté z $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'HRV okolo tohto tréningu';

  @override
  String get measureAfterTraining => 'Merať po tréningu';

  @override
  String get measureAgain => 'Merať znova';

  @override
  String get explainWithAi => 'Vysvetliť pomocou AI';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Pred skončilo $preGap pred začiatkom.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length ďalších meraní po tomto tréningu sa ponecháva ako dodatočné pozorovania.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'Okolo tohto tréningu nebolo zaznamenané žiadne meranie HRV.';

  @override
  String get measureHrv => 'Merať HRV';

  @override
  String deltamsMs(Object deltaMs) {
    return '$deltaMs ms';
  }

  @override
  String deltapercent(Object deltaPercent) {
    return '$deltaPercent %';
  }

  @override
  String get aDescriptionOfThisPair => 'Opis tohto páru, nie skóre tréningu.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Zatiaľ nedostatok porovnateľných tréningov, $eligible z $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Zatiaľ nedostatok porovnateľných tréningov ($eligible z $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Vaše $eligible podobné tréningy · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Stredná polovica $q1Ms až $q3Ms ms · medián $medianMs ms · tento tréning $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'ľahké';

  @override
  String get allOut => 'Naplno';

  @override
  String workoutProfileDescription(Object description) {
    return 'Profil tréningu: $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'V tomto období žiadne aktivity';

  @override
  String get enableHeatAcclimationInTraining =>
      'Zapnite aklimatizáciu na teplo v nastaveniach tréningu.';

  @override
  String get noElevationThisWeek => 'Tento týždeň žiadne prevýšenie';

  @override
  String get noActivitiesSynced => 'Žiadne synchronizované aktivity';

  @override
  String get noHrZoneData => 'Žiadne údaje o zónach TF';

  @override
  String get easyJogGetHrElevated => 'Ľahký klus – zvýšte TF, uvoľnené nohy';

  @override
  String get fastestSustainablePaceLikeA =>
      'Najrýchlejšie udržateľné tempo – ako 30-minútové preteky';

  @override
  String get walkCardiacRecovery => 'Chôdza – srdcová regenerácia';

  @override
  String get selectTheTtActivityFirst => 'Najprv vyberte aktivitu testu.';

  @override
  String get calculating => 'Počíta sa…';

  @override
  String get calculateLt2 => 'Vypočítať LT2';

  @override
  String get enterFtpBetween30And => 'Zadajte FTP medzi 30 a 1000 W.';

  @override
  String get aerobicThreshold => 'Aeróbny prah';

  @override
  String get functionalThresholdPower => 'Funkčný prahový výkon';

  @override
  String get estimated => 'Odhadované';

  @override
  String get afterWarmingUpRunFive =>
      'Po rozcvičke bežte päť minút na najrýchlejšej udržateľnej námahe. Zaznamenajte beh s údajmi o rýchlosti alebo vzdialenosti.';

  @override
  String get recordAtLeast40Minutes =>
      'Zaznamenajte aspoň 40 minút rovnomerného behu pri stálej námahe. Test porovnáva tepovú frekvenciu v každej polovici na odhad aeróbneho driftu.';

  @override
  String get theFastestFiveMinuteWindow =>
      'Najrýchlejšie päťminútové okno poskytuje vaše tempo VO2max.';

  @override
  String get noResultYet => 'Zatiaľ žiadny výsledok';

  @override
  String get calculateVo2maxPace => 'Vypočítať tempo VO2max';

  @override
  String get calculateLt1 => 'Vypočítať LT1';

  @override
  String get loading2 => 'Načítava sa';

  @override
  String get unavailable => 'Nedostupné';

  @override
  String get noTrainingHistory => 'Žiadna tréningová história';

  @override
  String get fitnessCtl => 'Kondícia (CTL)';

  @override
  String get fatigueAtl => 'Únava (ATL)';

  @override
  String get formTsb => 'Forma (TSB)';

  @override
  String get noHistory => 'Žiadna história';

  @override
  String get fresh => 'Svieži';

  @override
  String get optimal => 'Optimálne';

  @override
  String get neutral => 'Neutrálne';

  @override
  String get tired => 'Unavený';

  @override
  String get veryFatigued => 'Veľmi unavený';

  @override
  String get garminRunningVo2max => 'Garmin VO2max beh';

  @override
  String get garminCyclingVo2max => 'Garmin VO2max cyklistika';

  @override
  String get aerobicThreshold2 => 'Aeróbny prah';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Drift $drift % · $at';
  }

  @override
  String get activityHours => 'Hodiny aktivity';

  @override
  String get activityKm => 'Km aktivity';

  @override
  String get tap5MinuteMaxTest => 'Ťuknite · 5-min maximálny test';

  @override
  String get setFtpToCalculatePower =>
      'Nastavte FTP na výpočet výkonnostných zón';

  @override
  String get cyclingPowerZones2 => 'Výkonnostné zóny v cyklistike';

  @override
  String get setFtpToCalculatePower2 =>
      'Nastavte FTP na výpočet výkonnostných zón.';

  @override
  String get endurance => 'Vytrvalosť';

  @override
  String get threshold => 'Prah';

  @override
  String get anaerobic => 'Anaeróbne';

  @override
  String get whatExplainsThisRise => 'Čo vysvetľuje tento nárast?';

  @override
  String get whatExplainsThisDrop => 'Čo vysvetľuje tento pokles';

  @override
  String get whatExplainsThisRise2 => 'Čo vysvetľuje tento nárast';

  @override
  String get editsAreKeptInFjelia =>
      'Úpravy sa uchovávajú vo Fjelii ako lokálna kópia pre tento dátum. Tréning v Garmine sa nemení.';

  @override
  String get howDoIExecuteThis => 'Ako tento tréning vykonám?';

  @override
  String shareHealthContextWithName(Object name) {
    return 'Zdieľať zdravotný kontext s $name?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Vaša správa a súhrn zdravia/tréningu sa odošlú tomuto cloudovému poskytovateľovi AI. Mená a GPS sú z vytvoreného súhrnu vylúčené.';

  @override
  String get couldNotGetAReply =>
      'Nepodarilo sa získať odpoveď. Skontrolujte nastavenia AI a skúste to znova.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Opýtajte sa na regeneráciu, tréning alebo dnešný plán.';

  @override
  String get noSyncYet => 'Zatiaľ nesynchronizované';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Posledná synchronizácia: $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Sezóna: s kompromismi';

  @override
  String get seasonNeedsYourDecision => 'Sezóna: potrebuje vaše rozhodnutie';

  @override
  String get seasonCannotBeCombined => 'Sezóna: nedá sa skombinovať';

  @override
  String get seasonProvisional => 'Sezóna: predbežná';

  @override
  String get season => 'Sezóna';

  @override
  String get allGoalsFit => 'Všetky ciele sa zmestia.';

  @override
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal) {
    return 'Cieľ $targetFinishSeconds$goal';
  }

  @override
  String estEstimateestimate2(Object estimate, Object estimate2) {
    return 'Odh. $estimate$estimate2';
  }

  @override
  String doneDoneby(Object doneBy) {
    return 'Hotovo · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Tréning Garmin · $workout';
  }

  @override
  String get moveAnyway => 'Presunúť aj tak?';

  @override
  String get wattsNeedYourFtpSet =>
      'Watty vyžadujú vaše FTP: nastavte ho v Záťaž, Prahy.';

  @override
  String get mainTargetInWattsFrom =>
      'Hlavný cieľ vo wattoch z vašej FTP, tepová frekvencia ako vodidlo.';

  @override
  String get mainTargetHeartRateWatts =>
      'Hlavný cieľ: tepová frekvencia; watty nie sú na hodinkách nastavené.';

  @override
  String get taperPhase => 'Fáza znižovania záťaže';

  @override
  String get recoverySession => 'Regeneračný tréning';

  @override
  String get closeToYourEvent => 'Blízko vášho podujatia';

  @override
  String get noWorkoutStructureAvailable =>
      'Štruktúra tréningu nie je k dispozícii.';

  @override
  String get aerobic => 'Aeróbne';

  @override
  String get pushAgainToUpdateYour =>
      'Odošlite znova, aby sa aktualizoval kalendár hodiniek.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Tréning odoslaný do $label';
  }

  @override
  String get updating2 => 'Aktualizuje sa…';

  @override
  String pushToLabel(Object label) {
    return 'Odoslať do $label';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Zdieľať zoznam cvikov pre $label';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Zdieľať tréning pre $label';
  }

  @override
  String get whyNothingIsAddedTo =>
      'Prečo? Nič sa nepridáva, aby sa to doplnilo.';

  @override
  String get workout => 'Tréning';

  @override
  String get recordedActivityLinkedToThis =>
      'Zaznamenaná aktivita prepojená s týmto tréningom';

  @override
  String get matchedToTheRecordedWorkout =>
      'Priradené k začiatku zaznamenaného tréningu';

  @override
  String get matchedByWorkoutNameSport =>
      'Priradené podľa názvu tréningu, športu a dátumu';

  @override
  String get matchedBySportDateAnd =>
      'Priradené podľa športu, dátumu a trvania';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plán $plannedMinutes min';
  }

  @override
  String get maxHr => 'Max. TF';

  @override
  String get trainingLoad2 => 'Tréningová záťaž';

  @override
  String get active => 'Aktívne';

  @override
  String get avgPace => 'Priem. tempo';

  @override
  String get avgSpeed => 'Priem. rýchlosť';

  @override
  String get avgPower => 'Priem. výkon';

  @override
  String get elevation2 => 'Prevýšenie';

  @override
  String get altitude => 'Nadmorská výška';

  @override
  String get explainMyHrvBeforeAnd =>
      'Vysvetli moje HRV pred týmto tréningom a po ňom. Čo je porovnateľné, čo nie a čo je stále neznáme?';

  @override
  String get deleteActivity => 'Odstrániť aktivitu?';

  @override
  String get removeThisActivityFromThe =>
      'Odstrániť túto aktivitu? Zostane odstránená aj po ďalšej synchronizácii zariadení. Obnoviť ju môžete v Nastaveniach v časti Nedávno odstránené.';

  @override
  String get howDidThisSessionGo =>
      'Ako tento tréning dopadol a čo znamená pre moje najbližšie dni?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Aktuálne $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings => 'Nastavte v nastaveniach tréningu';

  @override
  String get couldNotLoadHeatData =>
      'Údaje o teple sa nepodarilo načítať – ťuknutím zobrazíte podrobnosti';

  @override
  String get loadingHeatHistory => 'Načítava sa história tepla…';

  @override
  String get noHeatDataYet => 'Zatiaľ žiadne údaje o teple';

  @override
  String optimalLowHigh(Object low, Object high) {
    return 'Optimum $low–$high';
  }

  @override
  String optimalLowHighTrimp(Object low, Object high) {
    return 'Optimum: $low–$high TRIMP';
  }

  @override
  String get targetUnavailableSyncTrainingHistory =>
      'Cieľ nie je k dispozícii – synchronizujte tréningovú históriu';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'Tréning sa započítal do akumulácie tepla.';

  @override
  String get workoutDidNotAddHeat => 'Tréning nepridal akumuláciu tepla.';

  @override
  String get performanceTime => 'Výkon / Čas';

  @override
  String get performanceDistance => 'Výkon / Vzdialenosť';

  @override
  String get noRecordedRoute => 'Žiadna zaznamenaná trasa';

  @override
  String get zoomIn => 'Priblížiť';

  @override
  String get zoomOut => 'Oddialiť';

  @override
  String get fitRoute => 'Prispôsobiť trasu';

  @override
  String get fullscreenMap => 'Mapa na celú obrazovku';

  @override
  String get openstreetmapContributors2 => 'prispievatelia OpenStreetMap';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence nie je k dispozícii. Zobrazuje sa súhrn bez AI.';

  @override
  String get generateAiBriefing => 'Vytvoriť AI prehľad?';

  @override
  String get retryAiBriefing => 'Skúsiť AI prehľad znova';

  @override
  String get generateBriefing => 'Vytvoriť prehľad';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Prediskutuj so mnou tento prehľad a navrhni ďalší najlepší krok.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return 'Prečo toto odporúčanie? Ktoré moje čísla a ktoré medzery v údajoch k nemu viedli a čo by ho zmenilo?\n\n$text';
  }

  @override
  String get avg2 => 'Priem.';

  @override
  String get peak2 => 'Vrchol';

  @override
  String get notEnoughContinuousReadingsFor =>
      'Nedostatok nepretržitých meraní na priemer.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Zaznamenané pokrytie: $inHours h $inMinutes min · časovo vážený priemer';
  }

  @override
  String get lying => 'Ležiačky';

  @override
  String get noHrvReadingsInThis => 'V tomto období žiadne merania HRV';

  @override
  String get overnightHrvComesFromYour =>
      'Nočné HRV pochádza z vašich hodiniek, bodové merania z Polar H10 (RMSSD). Metódy sa líšia: porovnávajte trendy, nie jednotlivé hodnoty.';

  @override
  String get noReadings => 'Žiadne merania';

  @override
  String get whenDidTheWorkoutStart => 'Kedy tréning začal?';

  @override
  String get whenDidItEnd => 'Kedy skončil?';

  @override
  String get last3Months => 'Posledné 3 mesiace';

  @override
  String get lastYear => 'Posledný rok';

  @override
  String lastDaysDays(Object days) {
    return 'Posledných $days dní';
  }

  @override
  String get monthView => 'Mesačné zobrazenie';

  @override
  String get syncing => 'Synchronizuje sa';

  @override
  String get trendUnavailable => 'Trend nie je k dispozícii';

  @override
  String get stable => 'Stabilný';

  @override
  String get increasing => 'Rastúci';

  @override
  String get decreasing => 'Klesajúci';

  @override
  String get unclear => 'Nejasný';

  @override
  String get notComparable => 'Neporovnateľné';

  @override
  String get waitingForAfter => 'Čaká sa na meranie po';

  @override
  String get afterOnly => 'Iba po';

  @override
  String get waitingForTheActualWorkout =>
      'Čaká sa na skutočný koniec tréningu.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Pripomienka okolo $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'Pripomienka je aktuálna. Merajte, keď budete pripravení.';

  @override
  String get thisReminderIsNoLonger =>
      'Táto pripomienka už nie je aktuálna. Otvorte tréning a zobrazte svoje merania.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Pred $fixed milisekúnd. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'Po $fixed milisekúnd';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Zmena $deltaMs milisekúnd, $deltaPercent percent.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'Nezaznamenané žiadne meranie pred tréningom.';

  @override
  String get notMeasuredYet => 'Zatiaľ nezmerané';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Vylúčené z porovnania: $excludedTotal tréningov ($c).';
  }

  @override
  String get notFromThisWorkout => 'Nie z tohto tréningu';

  @override
  String get useAsBefore => 'Použiť ako pred';

  @override
  String get useAsAfter => 'Použiť ako po';

  @override
  String get beforeNotMeasured => 'Pred · nezmerané';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Pred · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Tréning · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'Po · zatiaľ nezmerané';

  @override
  String afterTolocal(Object toLocal) {
    return 'Po · $toLocal';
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
    return 'Vaše podobné tréningy ($eligible, $toLocal–$toLocal2): medián $medianMs ms, stredná polovica $q1Ms až $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => 'Aké ťažké to bolo? (RPE)';

  @override
  String get loadMetric => 'Záťaž';

  @override
  String get clearAction => 'Vymazať';

  @override
  String get routeFinish => 'Cieľ';

  @override
  String get month2 => 'MESIAC';

  @override
  String get week2 => 'TÝŽDEŇ';

  @override
  String get quarter => 'ŠTVRŤROK';

  @override
  String get year => 'ROK';

  @override
  String get easy3 => 'ĽAHKÉ';

  @override
  String get mod => 'MIERNE';

  @override
  String get hard => 'ŤAŽKÉ';

  @override
  String get protocol => 'PROTOKOL';

  @override
  String get calculate => 'VYPOČÍTAŤ';

  @override
  String get warmUp => 'ROZCVIČKA';

  @override
  String get coolDown => 'SCHLADENIE';

  @override
  String get ftpCycling => 'FTP cyklistika';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'TENTO TÝŽDEŇ · DOTERAZ';

  @override
  String get duration2 => 'TRVANIE';

  @override
  String get distance2 => 'VZDIALENOSŤ';

  @override
  String get sport2 => 'ŠPORT';

  @override
  String get repeatSets => 'OPAKOVANÉ SÉRIE';

  @override
  String get aboutThisWorkout => 'O TOMTO TRÉNINGU';

  @override
  String get workoutStructure => 'ŠTRUKTÚRA TRÉNINGU';

  @override
  String get health2 => 'ZDRAVIE';

  @override
  String get high2 => 'VYSOKÝ';

  @override
  String get elevated => 'ZVÝŠENÝ';

  @override
  String get normal => 'NORMÁLNY';

  @override
  String get tomorrow => 'ZAJTRA';

  @override
  String get skipped2 => 'PRESKOČENÉ';

  @override
  String get weeklyPlan => 'TÝŽDENNÝ PLÁN';

  @override
  String get activityLog3 => 'ZÁZNAM AKTIVÍT';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'PRESKOČENÉ · $toUpperCase';
  }

  @override
  String get primaryZone => 'HLAVNÁ ZÓNA';

  @override
  String get coachingCues => 'TRÉNERSKÉ POKYNY';

  @override
  String get targets => 'CIELE';

  @override
  String get adaptation => 'ADAPTÁCIA';

  @override
  String get done2 => 'HOTOVO';

  @override
  String get notRecorded2 => 'NEZAZNAMENANÉ';

  @override
  String get planned => 'PLÁNOVANÉ';

  @override
  String get extra => 'NAVYŠE';

  @override
  String get optimal2 => 'OPTIMÁLNE';

  @override
  String get qualified => 'KVALIFIKOVANÉ';

  @override
  String get temp => 'TEPLOTA';

  @override
  String get humidity2 => 'VLHKOSŤ';

  @override
  String get pressure => 'TLAK';

  @override
  String get wetBulb => 'MOKRÝ TEPLOMER';

  @override
  String get paceMinKm => 'Tempo (min/km)';

  @override
  String get speedKmH => 'Rýchlosť (km/h)';

  @override
  String get elevationM => 'Prevýšenie (m)';

  @override
  String get powerW => 'VÝKON (W)';

  @override
  String get performanceTime2 => 'VÝKON / ČAS';

  @override
  String get performanceDistance2 => 'VÝKON / VZDIALENOSŤ';

  @override
  String get load2 => 'ZÁŤAŽ';

  @override
  String get day2 => 'DEŇ';

  @override
  String get allTime => 'CELKOVO';

  @override
  String get hrvAroundThisWorkout2 => 'HRV okolo tohto tréningu. ';

  @override
  String get lowReserve => 'NÍZKA REZERVA';

  @override
  String get goodReserve => 'DOBRÁ REZERVA';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Posledné meranie o $toLocal';
  }

  @override
  String get weeklyAvg => 'TÝŽDENNÝ PRIEMER';

  @override
  String get monthlyAvg => 'MESAČNÝ PRIEMER';

  @override
  String get systolic2 => 'SYSTOLICKÝ';

  @override
  String get diastolic2 => 'DIASTOLICKÝ';

  @override
  String get hourlyVariation => 'HODINOVÉ KOLÍSANIE';

  @override
  String get dailyVariation => 'DENNÉ KOLÍSANIE';

  @override
  String get sys2 => 'SYS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'ZARIADENIA BLUETOOTH';

  @override
  String get accountsServices => 'ÚČTY A SLUŽBY';

  @override
  String get flowLoginOptional => 'PRIHLÁSENIE DO FLOW (VOLITEĽNÉ)';

  @override
  String get polarFlowLogin => 'PRIHLÁSENIE DO POLAR FLOW';

  @override
  String get raceGoal => 'CIEĽ PRETEKOV';

  @override
  String get experienceLevel => 'ÚROVEŇ SKÚSENOSTÍ';

  @override
  String get weeklySchedule2 => 'TÝŽDENNÝ ROZVRH';

  @override
  String get sessionsPerDay2 => 'TRÉNINGY ZA DEŇ';

  @override
  String get aboutYou => 'O VÁS';

  @override
  String get yourActivities2 => 'VAŠE AKTIVITY';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Posledné meranie o $timestamp';
  }

  @override
  String get poorSleep => 'SLABÝ SPÁNOK';

  @override
  String get fairSleep => 'PRIEMERNÝ SPÁNOK';

  @override
  String get goodSleep => 'DOBRÝ SPÁNOK';

  @override
  String get hoursOfSleep => 'HODINY SPÁNKU';

  @override
  String get sleepNeeded => 'POTREBNÝ SPÁNOK';

  @override
  String get deepSleep => 'HLBOKÝ SPÁNOK';

  @override
  String get sleepRem => 'REM SPÁNOK';

  @override
  String get sleepEfficiency => 'EFEKTIVITA';

  @override
  String get sleepFellAsleep => 'ZASPATIE';

  @override
  String get sleepWokeUp => 'PREBUDENIE';

  @override
  String get exercises2 => 'CVIKY';

  @override
  String get strengthSummary => 'SÚHRN SILY';

  @override
  String get strengthDraft => 'SILA · KONCEPT';

  @override
  String get strengthFinishedWithGaps => 'SILA · DOKONČENÉ S MEDZERAMI';

  @override
  String get strength2 => 'SILA';

  @override
  String get wind => 'VIETOR';

  @override
  String get sun2 => 'SLNKO';

  @override
  String get cloud => 'OBLAKY';

  @override
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt) {
    return 'Údaje: $source · Aktualizované $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'TERAZ';

  @override
  String get awake => 'BDELÝ';

  @override
  String get light => 'ĽAHKÝ';

  @override
  String get deep2 => 'HLBOKÝ';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'Klienti HTTP';

  @override
  String get gpsLocation => 'Poloha GPS';

  @override
  String get hdlCholesterol => 'HDL cholesterol';

  @override
  String get ldlCholesterol => 'LDL cholesterol';

  @override
  String get raceName => 'NÁZOV PRETEKOV';

  @override
  String get mtb => 'MTB';

  @override
  String get distanceKm => 'Vzdialenosť (km)';

  @override
  String get priority => 'PRIORITA';

  @override
  String get elevationGainM => 'Prevýšenie (m)';

  @override
  String get targetTime => 'CIEĽOVÝ ČAS';

  @override
  String get raceDate => 'DÁTUM PRETEKOV';

  @override
  String get participation => 'ÚČASŤ';

  @override
  String get whatIWantFromIt => 'ČO OD TOHO CHCEM';

  @override
  String periodTimeline(Object period) {
    return '$period · PRIEBEH';
  }

  @override
  String get tabPlan => 'PLÁN';

  @override
  String get tabLoad => 'ZÁŤAŽ';

  @override
  String get tabCoach => 'TRÉNER';

  @override
  String get hrDriftTestLt1 => 'TEST DRIFTU TF – LT1';

  @override
  String get asSentByGarmin => 'TAK, AKO HO POSLAL GARMIN';

  @override
  String get noData2 => 'ŽIADNE ÚDAJE';

  @override
  String get noTarget => 'ŽIADNY CIEĽ';

  @override
  String get noHeatLoad => 'ŽIADNA TEPELNÁ ZÁŤAŽ';

  @override
  String get hrBpm => 'TF (bpm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'AI prehľad nie je k dispozícii. Zobrazuje sa súhrn bez AI.';

  @override
  String get uvIndex2 => 'UV INDEX';

  @override
  String get aiBriefing => 'AI prehľad';

  @override
  String get uiFrameworkByGoogle => 'UI framework od Googlu';

  @override
  String get unableToLoadData => 'Údaje sa nepodarilo načítať';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Regenerácia $recovery / 100. Spánok $sleep / 100. Dnešná tréningová záťaž je $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Ranný prehľad';

  @override
  String get lunchBriefing => 'Obedný prehľad';

  @override
  String get afternoonBriefing => 'Popoludňajší prehľad';

  @override
  String get eveningBriefing => 'Večerný prehľad';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence nedokázala vytvoriť použiteľnú odpoveď: opakovala sa alebo opakovala vaše údaje. Preformulujte otázku alebo vyberte v nastaveniach iného poskytovateľa AI.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence nemohla odpovedať. Skúste to znova.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence nie je v tomto zariadení k dispozícii.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence odmietla jazyk požiadavky. Skúste krátku otázku v angličtine. Skontrolujte aj jazykové nastavenia iPhonu a Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence nedokázala spracovať túto požiadavku. Skúste kratšiu otázku.';

  @override
  String get messageTooLongForApple =>
      'Táto správa je pre Apple Intelligence príliš dlhá. Skráťte ju a odošlite znova.';

  @override
  String get vo2maxRunning => 'VO₂max beh';

  @override
  String get vo2maxCycling => 'VO₂max cyklistika';

  @override
  String get vo2maxPaceLabel => 'Tempo VO₂max';

  @override
  String get lt1Threshold => 'Prah LT1';

  @override
  String get lt2Threshold => 'Prah LT2';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value h minulý týždeň';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km minulý týždeň';
  }

  @override
  String get thirtyMinuteTimeTrial => '30-minútová časovka';

  @override
  String thirtyMinTtDate(Object date) {
    return '30-min TT · $date';
  }

  @override
  String get yesterday2 => 'VČERA';

  @override
  String get briefHeadGreen => 'Ste dobre zregenerovaní.';

  @override
  String get briefHeadYellow => 'Máte určitú záťaž.';

  @override
  String get briefHeadRed => 'Ste výrazne zaťažení.';

  @override
  String briefMain(Object reasons) {
    return 'Hlavné dôvody: $reasons.';
  }

  @override
  String get briefAllClear =>
      'Žiadna z vašich hodnôt nevykazuje varovný signál.';

  @override
  String get briefAdviceGreen => 'Trénujte podľa plánu.';

  @override
  String get briefAdviceYellow => 'Držte sa plánu, ale nepridávajte intenzitu.';

  @override
  String get briefAdviceRed => 'Najprv regenerácia: ľahký deň alebo odpočinok.';

  @override
  String get briefProposalShorter =>
      'Fjelia navrhuje skrátiť a odľahčiť dnešné tréningy; pozri si návrh.';

  @override
  String get briefProposalRest =>
      'Fjelia navrhuje dnes jeden tréning vynechať; pozri si návrh.';

  @override
  String get briefProposalReplan =>
      'Fjelia navrhuje znovu zostaviť tvoj tréningový plán; pozri si návrh.';

  @override
  String get briefReasonHrvLow => 'nízke HRV v spánku';

  @override
  String get briefReasonHrvHigh => 'vysoké HRV v spánku';

  @override
  String get briefReasonRhrUp => 'zvýšená pokojová TF';

  @override
  String get briefReasonRhrDown => 'nízka pokojová TF';

  @override
  String get briefReasonSleepShort => 'málo spánku';

  @override
  String get briefReasonSleepGood => 'potreba spánku splnená';

  @override
  String get briefReasonEnergyLow => 'málo energie';

  @override
  String get briefReasonEnergyHigh => 'dobrá energia';

  @override
  String get briefReasonStressHigh => 'vysoký stres';

  @override
  String get briefReasonRespHigh => 'zvýšená dychová frekvencia';

  @override
  String get briefReasonSpo2Low => 'nízky kyslík v krvi';

  @override
  String get briefReasonSkinTempOff => 'nezvyčajná teplota pokožky';

  @override
  String get briefReasonFormTired => 'nahromadená tréningová únava';

  @override
  String get briefReasonFormVeryTired => 'veľmi vysoká tréningová únava';

  @override
  String get briefReasonFormFresh => 'svieži a oddýchnutí';

  @override
  String get briefTrainingHrvUp =>
      'Vaše HRV po tréningu vzrástlo, čo je dobré znamenie.';

  @override
  String get briefTrainingHrvDown =>
      'Vaše HRV po tréningu kleslo, čo je menej dobré znamenie.';

  @override
  String get reminderNeedsNotifications =>
      'Pripomienka potrebuje upozornenia. Povoľte ich pre Fjelia v nastaveniach systému a znova ju zapnite.';

  @override
  String get whatDidYouHave => 'Čo ste skonzumovali?';

  @override
  String get intakeSomething => 'Niečo som skonzumoval';

  @override
  String get intakeNothing => 'Nič';

  @override
  String get totalIntake => 'Celkový príjem';

  @override
  String get carbsLabel => 'Sacharidy';

  @override
  String get fluidLabel => 'Tekutiny';

  @override
  String get sodiumLabel => 'Sodík';

  @override
  String get caffeineLabel => 'Kofeín';

  @override
  String get detailsOptional => 'Podrobnosti (voliteľné)';

  @override
  String atMinute(Object minute) {
    return 'minúta $minute';
  }

  @override
  String get nothingAddedYet =>
      'Zatiaľ nič nepridané. Pridajte, čo ste jedli alebo pili, alebo vyberte „Nič“.';

  @override
  String get followFocusWeek => 'Na čo sa mám tento týždeň zamerať?';

  @override
  String get followRecoveryTrend => 'Ako sa vyvíja moja regenerácia?';

  @override
  String get followLoadTooHigh => 'Je moja tréningová záťaž príliš vysoká?';

  @override
  String get followImproveSleep => 'Čo by zlepšilo môj spánok?';

  @override
  String get followIntervalsFeel => 'Aké by sa mali cítiť intervaly?';

  @override
  String get followTiredToday => 'Čo ak sa dnes cítim unavený?';

  @override
  String get followEatBefore => 'Čo by som mal pred tým jesť?';

  @override
  String get followAdjustToday => 'Mám to dnes upraviť?';

  @override
  String get followNextDays => 'Čo to znamená pre moje najbližšie dni?';

  @override
  String get followCompareSimilar =>
      'Ako to vychádza v porovnaní s podobnými tréningmi?';

  @override
  String get followRecover => 'Čo mám robiť, aby som sa zregeneroval?';

  @override
  String get followIntensityRight => 'Bola intenzita správna?';

  @override
  String get statusPlanned => 'Plánované';

  @override
  String get statusAdapted => 'Upravené';

  @override
  String get statusCompleted => 'Dokončené';

  @override
  String get statusRest => 'Odpočinok';

  @override
  String loadValue(Object value) {
    return 'Záťaž $value';
  }

  @override
  String get actIntensityEasy => 'Bol to ľahký aeróbny tréning.';

  @override
  String get actIntensityModerate => 'Bol to stredne náročný tréning.';

  @override
  String get actIntensityHard => 'Bol to náročný tréning.';

  @override
  String get actIntensityUnknown => 'Tréning je zaznamenaný.';

  @override
  String get actLenLonger => 'Bola dlhšia než vaše podobné tréningy.';

  @override
  String get actLenShorter => 'Bola kratšia než vaše podobné tréningy.';

  @override
  String get actLoadHigher => 'Záťaž bola vyššia než zvyčajne.';

  @override
  String get actLoadLower => 'Záťaž bola nižšia než zvyčajne.';

  @override
  String get actLoadSame => 'Záťaž bola približne obvyklá.';

  @override
  String get actHrLower => 'Vaša TF bola nižšia než zvyčajne, bolo to ľahšie.';

  @override
  String get actHrHigher => 'Vaša TF bola vyššia než zvyčajne, bolo to ťažšie.';

  @override
  String get actAdviceUnknown =>
      'Nasledujúce dni plánujte podľa toho, ako sa cítite.';

  @override
  String briefOutlookRest(Object days) {
    return 'Približne po $days ľahkých dňoch bude vaša forma späť v optimálnom rozsahu.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'Najprv $first ($firstWhen), potom $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'Najprv $first, potom $second, ideálne s odstupom niekoľkých hodín.';
  }

  @override
  String get briefOutlookLongRest =>
      'Vaša forma potrebuje na zotavenie viac než pár ľahkých dní.';

  @override
  String get briefOutlookPlanTired =>
      'Ak budete dodržiavať plán, vaša forma zostane nízka aj v najbližších dňoch.';

  @override
  String get localQwen => 'Qwen3.5 · lokálne';

  @override
  String get localModelDescription =>
      'Voliteľný Qwen3.5, 4-bitový MLX. Stiahnite ho raz a používajte chat a súhrny v tomto zariadení bez kľúča API. Vaše zdravotné údaje zostávajú v tomto zariadení.';

  @override
  String localModelSizeMb(Object megabytes) {
    return 'Stiahnutie $megabytes MB · počas používania je potrebná ďalšia pamäť.';
  }

  @override
  String get localModelDownload => 'Stiahnuť model';

  @override
  String get localModelResumeDownload => 'Pokračovať v sťahovaní';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total MB';
  }

  @override
  String get localModelInstalled => 'Stiahnuté · dostupné offline';

  @override
  String get localModelRemove => 'Odstrániť model';

  @override
  String get localModelUnsupported =>
      'Tento model MLX vyžaduje iPhone s iOS 17 alebo novším a čipom A14 alebo novším. Staršie zariadenia nie sú podporované.';

  @override
  String get localModelMemoryUnsupported =>
      'Toto zariadenie nemá dostatok pamäte na spustenie lokálneho modelu.';

  @override
  String get localModelDownloadFailed =>
      'Sťahovanie zlyhalo. Skúste to znova; úplné súbory sa zachovajú.';

  @override
  String get localModelDownloadFirst =>
      'Najprv stiahnite Qwen v Nastavenia → AI a ďalšie.';

  @override
  String get localModelContextTooLong =>
      'Táto konverzácia je pre lokálny model príliš dlhá. Začnite nový chat alebo skráťte otázku.';

  @override
  String get localModelBusy =>
      'Lokálny model odpovedá na inú požiadavku. Skúste to znova o chvíľu.';

  @override
  String get localModelInterrupted =>
      'Lokálne generovanie bolo prerušené. Nechajte Fjelia otvorenú a skúste to znova.';

  @override
  String get localModelCouldNotAnswer =>
      'Lokálny model nedokázal odpovedať. Skontrolujte model v Nastavenia → AI a ďalšie a skúste to znova.';

  @override
  String get localModelBriefingUnavailable =>
      'Lokálny súhrn AI nie je dostupný. Zobrazuje sa súhrn aplikácie.';

  @override
  String get localModelInfo => 'Podrobnosti modelu a licencia';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Vyžaduje aspoň $gigabytes GB operačnej pamäte.';
  }

  @override
  String get localModelIPhone18 =>
      'Model 4B je dostupný na iPhone 18 a novšom.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na dnes je naplánovaných $count tréningov.',
      few: 'Na dnes sú naplánované $count tréningy.',
      one: 'Na dnes je naplánovaný 1 tréning.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'Odpoveď modelu je v rozpore s údajmi. Tu je súhrn od Fjelie:';

  @override
  String get coachSevenDayAverage => '7-dňový priemer';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Potreba spánku: $need h; deficit: $shortfall h.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Aktuálna forma (TSB): $value bodov.';
  }

  @override
  String get aiOnboardingStep => 'Krok 2 z 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nTvoja cesta.';

  @override
  String get aiOnboardingSubtitle =>
      'Premeň svoje zdravotné údaje na tipy pre lepší tréning a regeneráciu.';

  @override
  String get aiOnboardingChoose => 'NASTAV SI FJELIAAI';

  @override
  String get aiOnboardingFreeDetail => 'Zadarmo · Bez účtu AI';

  @override
  String get aiOnboardingFreeBody => 'Cloudová AI pre tréning a regeneráciu.';

  @override
  String get aiOnboardingRecommended => 'Odporúčané';

  @override
  String get aiOnboardingOnDevice => 'Na tvojom zariadení';

  @override
  String get aiOnboardingLocalBody =>
      'Tvoje AI požiadavky zostávajú v tomto zariadení.';

  @override
  String get aiOnboardingUnavailable => 'Momentálne nedostupné';

  @override
  String get aiOnboardingMore => 'Ďalšie AI modely';

  @override
  String get aiOnboardingMoreBody =>
      'Lokálny Qwen alebo vlastný cloudový poskytovateľ';

  @override
  String get aiOnboardingConsent =>
      'Cloudové požiadavky až po tvojom potvrdení.';

  @override
  String get aiOnboardingError =>
      'Výber AI sa nepodarilo uložiť alebo načítať. Skús to znova.';

  @override
  String get aiOnboardingWithout => 'Pokračovať bez AI';

  @override
  String get aiOnboardingConfigure => 'Nastaviť model';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Pokračovať s $provider';
  }

  @override
  String get aiOnboardingChangeLater =>
      'Voľbu môžeš kedykoľvek zmeniť v nastaveniach.';

  @override
  String get creditsAndLicenses => 'Licencie a poďakovania';

  @override
  String get bioAgeActivity => 'Pohyb';

  @override
  String get bioAgeActivityBasis => 'Údaje o pohybe · posledných 7 dní';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes min vytrvalosti (hodinky a aktivity)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes minút chôdze odhadnutých z krokov';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Údaje za $days zo 7 dní';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Predpoklad: 100 krokov ≈ 1 minúta chôdze. Denný počet krokov neukazuje tempo ani intenzitu. Zaznamenané minúty majú každý deň prednosť; kroky z toho istého dňa sa už nepripočítavajú.';

  @override
  String get bioAgeActivityIncomplete =>
      'Chýbajú údaje o pohybe. Príspevok pohybu v rokoch sa vypočíta až vtedy, keď sú dostupné údaje za všetkých 7 dní.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'Pohyb zahŕňa odhadovaný čas chôdze.';

  @override
  String get bioAgeActivityUnknownLabel => 'Údaje o pohybe sú neúplné';

  @override
  String get mixTitle => 'Namiešať nápoj';

  @override
  String get mixMyBottle => 'Namiešať moju fľašu';

  @override
  String get mixRecipes => 'Recepty';

  @override
  String get mixIngredients => 'Prísady';

  @override
  String get mixAddIngredient => 'Pridať prísadu';

  @override
  String get mixBottle => 'Fľaša';

  @override
  String get mixFilledWithWater => 'doplnená vodou';

  @override
  String mixPerBottle(String ml) {
    return 'na $ml ml fľašu';
  }

  @override
  String get mixStrength => 'Koncentrácia';

  @override
  String get mixRatio => 'Glukóza : fruktóza';

  @override
  String get mixGlucose => 'Glukóza';

  @override
  String get mixFructose => 'Fruktóza';

  @override
  String get mixGlucoseOnly => 'Iba glukóza';

  @override
  String get mixGentle => 'Šetrné k žalúdku – do 8 %.';

  @override
  String get mixStrong => 'Koncentrované – iba s trénovaným žalúdkom.';

  @override
  String get mixTooStrong => 'Veľmi koncentrované – pridajte vodu.';

  @override
  String get mixNoFructoseHint =>
      'Iba glukóza: nad približne 60 g sacharidov za hodinu pridajte fruktózu (cukor) – pomer okolo 2:1 sa vstrebáva lepšie.';

  @override
  String get mixFructoseHeavyHint =>
      'Viac fruktózy ako glukózy môže zaťažiť žalúdok – pridajte maltodextrín alebo hroznový cukor.';

  @override
  String get mixSpoonNote =>
      'Lyžice sa líšia. Raz si lyžicu odvážte alebo použite gramy pre presné hodnoty.';

  @override
  String get mixTooMuchLiquid =>
      'Džús a kola samotné sú už viac, ako sa zmestí do fľaše – zväčšite fľašu.';

  @override
  String get mixAddToIntake => 'Pridať k príjmu';

  @override
  String get mixUseAsBottle => 'Použiť ako moju fľašu';

  @override
  String get mixDefaultName => 'Nápojová zmes';

  @override
  String get mixEmpty => 'Vyberte recept alebo pridajte prísadu.';

  @override
  String get mixRemove => 'Odstrániť';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Uložené ako vaša fľaša: $carbs g sacharidov na $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodextrín';

  @override
  String get mixSugar => 'Cukor';

  @override
  String get mixDextrose => 'Hroznový cukor';

  @override
  String get mixHoney => 'Med';

  @override
  String get mixSalt => 'Soľ';

  @override
  String get mixOrangeJuice => 'Pomarančový džús';

  @override
  String get mixAppleJuice => 'Jablkový džús';

  @override
  String get mixCola => 'Kola';

  @override
  String get unitTspLevel => 'zarovnaná ČL';

  @override
  String get unitTspHeaped => 'vrchovatá ČL';

  @override
  String get unitTbspLevel => 'zarovnaná PL';

  @override
  String get unitTbspHeaped => 'vrchovatá PL';

  @override
  String get unitPinch => 'štipka';

  @override
  String get unitTsp => 'ČL';

  @override
  String get unitTbsp => 'PL';

  @override
  String get mixRecipeMaltoSugar => 'Malto + cukor 2:1';

  @override
  String get mixRecipeJuice => 'Riedený džús';

  @override
  String get mixRecipeJuicePlus => 'Riedený džús + malto';

  @override
  String get mixRecipeCola => 'Riedená kola';

  @override
  String get missedWorkoutTitle => 'Dnes ešte v pláne';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. Ešte dnes, presunúť alebo vynechať?';
  }

  @override
  String get stillToday => 'Ešte dnes';

  @override
  String get moveWorkoutAction => 'Presunúť…';

  @override
  String get missedWorkoutChannel => 'Zmeškané tréningy';

  @override
  String get missedWorkoutChannelDescription =>
      'Večerná pripomienka plánovaných tréningov, ktoré sú ešte otvorené';

  @override
  String get missedWorkoutReminder => 'Pripomienka zmeškaného tréningu';

  @override
  String get missedWorkoutReminderSubtitle =>
      'Večer, ak je plánovaný tréning ešte otvorený';

  @override
  String get moveWithinDays => 'Presunúť do';

  @override
  String daysN(int count) {
    return '$count dní';
  }

  @override
  String get notificationsAreOff =>
      'Upozornenia sú pre Fjelia vypnuté. Povoľ ich, aby si dostal túto pripomienku.';

  @override
  String get openNotificationSettings => 'Otvoriť nastavenia upozornení';

  @override
  String get allowNotifications => 'Povoliť upozornenia';

  @override
  String get openWorkoutToday => 'Dnes ešte otvorené';

  @override
  String get checkingForWorkout => 'Hľadám tvoj tréning…';

  @override
  String get alreadyDone => 'Už hotové ✓';

  @override
  String get alreadyDoneBody =>
      'Tvoj tréning bol zaznamenaný. Dnes už nič neostáva.';

  @override
  String get dropIt => 'Vynechať';

  @override
  String askCoachSends(String provider) {
    return 'Odošle prehľad tvojho tréningu do $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI premýšľa…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI nemohla odpovedať. Návrh vyššie stále platí.';

  @override
  String get whySkip => 'Prečo vynechať?';

  @override
  String get skipReasonIllness => 'Choroba';

  @override
  String get skipReasonInjury => 'Zranenie alebo bolesť';

  @override
  String get skipReasonFatigue => 'Únava';

  @override
  String get skipReasonNoTime => 'Nemám čas';

  @override
  String get skipReasonTravel => 'Cestovanie';

  @override
  String get skipReasonConditions => 'Podmienky';

  @override
  String get skipReasonMyChoice => 'Moje rozhodnutie';

  @override
  String get onbReminderTitle => 'Drž sa plánu';

  @override
  String get onbReminderSubtitle =>
      'Ak je večer plánovaný tréning ešte otvorený, Fjelia ti to raz pripomenie, aby si ho ešte stihol, presunul alebo vynechal.';

  @override
  String get onbExampleWorkout => 'Ľahký beh (45 min)';

  @override
  String get onbReminderToggle => 'Večerná pripomienka';

  @override
  String get onbReminderTime => 'Pripomenúť o';

  @override
  String get onbReminderFootnote =>
      'Môžeš to kedykoľvek zmeniť v Nastavenia → Tréning.';

  @override
  String get nowLabel => 'teraz';

  @override
  String get coachSuggests => 'FjeliaAI navrhuje';

  @override
  String get suggestionLabel => 'Návrh';

  @override
  String get askCoachShort => 'Opýtať sa FjeliaAI';

  @override
  String get otherDay => 'Iný deň';

  @override
  String get skipEllipsis => 'Vynechať…';

  @override
  String get pickADay => 'Ťukni na deň vyššie';

  @override
  String get dayDoesNotFit => 'Ten deň sa do plánu nehodí.';

  @override
  String get planUpdated => 'Plán aktualizovaný';

  @override
  String get missedTodayTag => 'dnes zmeškané';

  @override
  String summaryMove(String day) {
    return 'Presuň ho na $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Presuň ho na $day, dnu – predpovedajú dážď.';
  }

  @override
  String get summaryDropEasy =>
      'Vynechaj ho – ľahký tréning nemá zmysel nahrádzať.';

  @override
  String summaryDropNoDay(int days) {
    return 'Vynechaj ho – v najbližších $days dňoch sa nehodí žiadny deň.';
  }

  @override
  String get tagIndoor => 'dnu';

  @override
  String get tagEasier => 'ľahšie';

  @override
  String get tagRecovery => 'regenerácia';

  @override
  String summaryMoveEasier(String day) {
    return 'Presuň ho na $day, o niečo ľahšie – je vedľa náročného dňa.';
  }

  @override
  String get briefRestDayToday => 'Dnes je plánovaný deň voľna.';

  @override
  String briefAwayToday(String kind) {
    return 'Zadané na dnes: $kind, bez tréningu.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Zadané na zajtra: $kind, bez tréningu.';
  }

  @override
  String get briefRestDayTomorrow => 'Zajtra je plánovaný deň voľna.';

  @override
  String briefBackFrom(String kind) {
    return 'Prvý týždeň po: $kind. Ľahko a krátko.';
  }

  @override
  String get restDayPlannedNote => 'Regenerácia je súčasťou tvojho plánu.';

  @override
  String get restDayTitle => 'Deň voľna';

  @override
  String get importActivityFile => 'Importovať súbor aktivity';

  @override
  String get activityFileImportHint =>
      'Súbory FIT, GPX alebo TCX (aj v ZIP, ako ich exportuje Garmin Connect) z cyklopočítača, Zwiftu, Stravy alebo inej aplikácie. Súbor môžeš do Fjelie poslať aj z aplikácie Súbory alebo cez ponuku Zdieľať.';

  @override
  String get chooseActivityFiles => 'Vybrať súbory';

  @override
  String get chooseOtherFiles => 'Vybrať iné súbory';

  @override
  String get activityFileUnreadable => 'Nečitateľný súbor aktivity';

  @override
  String get activityFileAlreadyImported => 'Už importované';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Už je vo Fjelii zo zdroja $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importovať $count aktivít',
      few: 'Importovať $count aktivity',
      one: 'Importovať $count aktivitu',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importovaných $count aktivít.',
      few: 'Importované $count aktivity.',
      one: 'Importovaná $count aktivita.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'Súbor';

  @override
  String get dfaAlpha1Title => 'Aeróbny prah (DFA α1)';

  @override
  String get dfaHrvt1 => 'Aeróbny prah (HRVT1)';

  @override
  String get dfaHrvt2 => 'Anaeróbny prah (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % tréningu pod tvojím aeróbnym prahom (α1 ≥ 0,75).';
  }

  @override
  String get dfaNoThreshold =>
      'Tréning neprekročil jasne žiadny prah. Stupňovaný test alebo tréning, ktorý sa stupňuje od ľahkého po ťažký, poskytne odhad.';

  @override
  String get dfaNoProgression =>
      'Bez odhadu prahu: nejde o stupňovaný beh. Prahy sa určujú len z tréningov, ktoré stupňujú od ľahkého po ťažké, napr. 10 min rozklus, potom každé 3 min trochu rýchlejšie.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats úderov · $artifacts % artefaktov';
  }

  @override
  String get dfaArtifactsHigh =>
      'Veľa artefaktov: skontroluj, či hrudný pás pevne sedí a elektródy sú vlhké.';

  @override
  String get dfaExplainer =>
      'Z údajov úder po údere z hrudného pásu. α1 okolo 1 je ľahké, 0,75 označuje aeróbny prah, 0,5 anaeróbny. Odhad, nie laboratórny test.';

  @override
  String get thresholdOrderNote =>
      'Fjelia sama určí LT1 a LT2 z vášho tréningu a porovná všetky zdroje: najprv váš tréning a vlastné testy aplikácie, potom vaše hodinky, potom DFA α1 z viacerých tréningov a nakoniec profil Polar a vzorce. Nič sa nezmení, kým to nepoužijete.';

  @override
  String thresholdInUse(String value) {
    return 'Používa sa: $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Návrh: $value zo zdroja $source';
  }

  @override
  String get keepCurrent => 'Ponechať';

  @override
  String get lt2Cycling => 'LT2 · Cyklistika';

  @override
  String get thresholdSourceTt => '30-minútová časovka';

  @override
  String get thresholdSourceDrift => 'Test driftu TF';

  @override
  String get thresholdSourceDfaRamp => 'Stupňovaný test DFA α1';

  @override
  String get rampTestsSetting => 'Stupňovaný test v pláne';

  @override
  String get rampTestsSettingHint =>
      'Približne každé 4 týždne na konci regeneračného týždňa: prahy z DFA α1. Len s hrudným pásom.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count tréningov',
      few: 'DFA α1, $count tréningy',
      one: 'DFA α1, $count tréning',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP z jázd na bicykli';

  @override
  String get thresholdSourcePolarProfile => 'Profil Polar';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 bpm';

  @override
  String get thresholdFormulaMaxHr => '77 % max. TF';

  @override
  String get thresholdStale => 'staršie ako 6 mesiacov';

  @override
  String get thresholdsCoachLocked =>
      'Tvoje prahy spravuje tvoj tréner, preto ich tu nemôžeš zmeniť.';

  @override
  String get mediaTitle => 'Fotky a videá';

  @override
  String get mediaAdd => 'Pridať';

  @override
  String get mediaFromLibrary => 'Vybrať z knižnice';

  @override
  String get mediaTakePhoto => 'Odfotiť';

  @override
  String get mediaRecordVideo => 'Nahrať video';

  @override
  String mediaAdding(int done, int total) {
    return 'Pridáva sa $done z $total…';
  }

  @override
  String get mediaMoveEarlier => 'Posunúť dopredu';

  @override
  String get mediaMoveLater => 'Posunúť dozadu';

  @override
  String get mediaDeleteTitle => 'Odstrániť z Fjelie?';

  @override
  String get mediaDeleteMessage =>
      'Fotka alebo video sa odstráni z Fjelie. Originál v tvojej knižnici zostane.';

  @override
  String get mediaAddFailed => 'Niektoré súbory sa nepodarilo pridať.';

  @override
  String get mediaHint =>
      'Ťukni na zobrazenie, podrž na presun alebo odstránenie.';

  @override
  String get mediaShareCard => 'Zdieľať ako kartu';

  @override
  String get mediaShareCardHint =>
      'Potiahni panel alebo trasu a presuň ich. Fotku priblíž dvoma prstami a posuň; dvojité ťuknutie ju vráti.';

  @override
  String get shareGymPhoto => 'Fotka z posilňovne';

  @override
  String get shareWithoutPhoto => 'Bez fotky';

  @override
  String get shareStyleGlass => 'Sklo';

  @override
  String get shareStylePoster => 'Plagát';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Neón';

  @override
  String get shareStyleSticker => 'Nálepka';

  @override
  String get shareStyleReceipt => 'Bloček';

  @override
  String get shareStyleKpop => 'K-pop';

  @override
  String get shareStylePixel => 'Pixel';

  @override
  String get shareStyleRobot => 'Robot';

  @override
  String get shareStyleScifi => 'Sci-fi';

  @override
  String get shareStyleCard => 'Zberateľská karta';

  @override
  String get shareStyleComic => 'Komiks';

  @override
  String get shareStyleOutdoor => 'Outdoor';

  @override
  String get shareStyleHolo => 'Holo karta';

  @override
  String get shareStyleHoloFull => 'Celoplošná karta';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Dážď asi o $minutes min';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Prší · sucho asi o $minutes min';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Prší, ešte aspoň $minutes min';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Sucho najbližších $minutes min';
  }

  @override
  String get sunAndMoon => 'Slnko a mesiac';

  @override
  String get moonNew => 'Nov';

  @override
  String get moonWaxingCrescent => 'Dorastajúci kosák';

  @override
  String get moonFirstQuarter => 'Prvá štvrť';

  @override
  String get moonWaxingGibbous => 'Dorastajúci mesiac';

  @override
  String get moonFull => 'Spln';

  @override
  String get moonWaningGibbous => 'Cúvajúci mesiac';

  @override
  String get moonLastQuarter => 'Posledná štvrť';

  @override
  String get moonWaningCrescent => 'Cúvajúci kosák';

  @override
  String moonLit(int percent) {
    return '$percent % osvetlené';
  }

  @override
  String daylightLength(int hours, int minutes) {
    return '$hours h $minutes min denného svetla';
  }

  @override
  String h10Battery(int level) {
    return 'Batéria $level %';
  }

  @override
  String get h10BatteryUnknown => 'Batéria ešte nebola načítaná';

  @override
  String h10BatteryChecked(String date) {
    return 'Skontrolované $date';
  }

  @override
  String get h10BatteryLowHint =>
      'Slabá: čoskoro vymeň gombíkovú batériu CR2025.';

  @override
  String get h10BatteryCheck => 'Skontrolovať batériu';

  @override
  String get h10BatteryUnreachable =>
      'H10 neodpovedal. Nasaď si ho (alebo navlhči kontakty) a skús znova.';

  @override
  String get shareRaceCalendar => 'Zdieľať kalendár pretekov';

  @override
  String get raceSeasonTitle => 'Moja pretekárska sezóna';

  @override
  String get raceShareStylePoster => 'Plagát';

  @override
  String get raceShareStyleTickets => 'Vstupenky';

  @override
  String get raceShareStyleTimeline => 'Neónová časová os';

  @override
  String get raceShareStyleMagazine => 'Magazín';

  @override
  String get raceShareShowTarget => 'Zobraziť cieľové časy';

  @override
  String get bpOptimal => 'OPTIMÁLNY';

  @override
  String get bpHighNormal => 'VYSOKÝ NORMÁLNY';

  @override
  String get bpLow => 'NÍZKY';

  @override
  String get bpLowHint => 'Nízky tlak: dôležitý len pri závratoch.';

  @override
  String get waistCircumference => 'Obvod pása';

  @override
  String get hipOptional => 'Boky (voliteľné)';

  @override
  String get waistToHeightRatio => 'Pomer pás – výška';

  @override
  String get waistToHipRatio => 'Pomer pás – boky';

  @override
  String get waistRiskLow => 'Veľmi štíhly';

  @override
  String get waistRiskHealthy => 'Zdravý';

  @override
  String get waistRiskIncreased => 'Zvýšené riziko';

  @override
  String get waistRiskHigh => 'Vysoké riziko';

  @override
  String get waistHowToMeasure =>
      'Merajte ráno v stoji po výdychu: pás v polovici medzi posledným rebrom a vrcholom panvovej kosti, boky v najširšom mieste.';

  @override
  String get waistNeedsHeight => 'Zadajte svoju výšku v Nastavenia → Profil.';

  @override
  String get waistNeedsHip => 'Raz si zmerajte boky pre WHR.';

  @override
  String get waistSyncsProfile =>
      'Najnovšie meranie je zároveň váš obvod pása v nastaveniach.';

  @override
  String get waistChange30d => '30 dní';

  @override
  String get waistChange90d => '90 dní';

  @override
  String get waistChange1y => '1 rok';

  @override
  String get waistDeleteText => 'Týmto sa odstráni vybrané meranie pása.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · boky $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Boky $hip cm';
  }

  @override
  String get whtrTargetHint => 'Udržujte pás pod polovicou svojej výšky.';

  @override
  String get noWaistYet => 'Obvod pása zatiaľ nebol zmeraný.';

  @override
  String get enterValidWaist => 'Zadajte pás a boky medzi 20 a 300 cm.';

  @override
  String get waistFromProfile => 'Z vášho profilu, bez dátumu';

  @override
  String get phaseBase => 'ZÁKLAD';

  @override
  String get phaseBuild => 'ROZVOJ';

  @override
  String get phasePeak => 'VRCHOL';

  @override
  String get phaseTaper => 'LADENIE';

  @override
  String get phaseRecovery => 'REGENERÁCIA';

  @override
  String get phaseRace => 'PRETEKY';

  @override
  String get sessionTypeKey => 'KĽÚČOVÝ';

  @override
  String get sessionTypeLong => 'DLHÝ';

  @override
  String get sessionTypeRecovery => 'REGENERÁCIA';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'VYTRVALOSŤ';

  @override
  String get sessionTypeStrength => 'SILA';

  @override
  String get sessionTypeYoga => 'JOGA';

  @override
  String get sessionStatusCompleted => 'DOKONČENÉ';

  @override
  String get sessionStatusAdapted => 'UPRAVENÉ';

  @override
  String get stepWarmUp => 'Rozcvička';

  @override
  String get stepCoolDown => 'Vyklusanie';

  @override
  String get stepRecovery => 'Oddych';

  @override
  String get stepRest => 'Odpočinok';

  @override
  String get stepInterval => 'Interval';

  @override
  String get stepWorkout => 'Tréning';

  @override
  String stepRepeat(int n) {
    return '$n× opakovať';
  }

  @override
  String get stepOpenEnded => 'Bez konca';

  @override
  String stepSeconds(int n) {
    return '$n s';
  }

  @override
  String get objectiveOptionalVariety =>
      'Voliteľná pestrosť zvolená v nastaveniach';

  @override
  String get objectiveStrengthSupport => 'Sila na podporu vášho tréningu';

  @override
  String get objectiveRecoveryCore =>
      'Stred tela a stabilita v regeneračnom týždni';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervaly pre $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return '$sport: rovnomerný kvalitný tréning pre $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return 'Ľahký tréning ($sport): regenerácia okolo $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return '$sport: ľahká vytrvalosť pre $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return '$sport: dlhý tréning pre $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'Týždeň má $minutes min, príliš málo na dlhý tréning ($sport) pre $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'Týždeň má $hours h, príliš málo na: $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'Nedostatok tréningových dní na: $what.';
  }

  @override
  String get altMoveOneEvent => 'Presunúť jedno z podujatí';

  @override
  String get altMarkOneCancelled => 'Označiť jedno ako zrušené';

  @override
  String altMakePriorityB(String goal) {
    return 'Nastaviť $goal na prioritu B';
  }

  @override
  String altSkipGoal(String goal) {
    return 'Vynechať $goal';
  }

  @override
  String altTreatAsTraining(String goal) {
    return 'Brať $goal ako tréningové preteky';
  }

  @override
  String altControlledEffort(String goal) {
    return 'Absolvovať $goal kontrolovane';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a a $b sú v ten istý deň. Absolvovať sa dá len jedno.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a a $b majú obe prioritu A a delí ich $gap dní. Regenerácia po prvom a ladenie na druhé potrebujú o $more dní viac.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a a $b delí $gap dní a prekrývajú sa o $overlap dní. $skip je označené ako flexibilné: jeho vynechanie by uvoľnilo týždne pred druhým podujatím.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a a $b delí $gap dní: regenerácia po prvom sa prekrýva s ladením na druhé o $overlap dní. Príprava s nižšou prioritou sa obmedzí, aby chránila tú druhú.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a a $b delí $gap dní. Regenerácia a ladenie sa zmestia s rezervou $spare dní, takže akýkoľvek výpadok nenechá priestor.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'V $n z $of týždňov týždenný čas nestačí na všetky dlhé tréningy každého cieľa, preto sa skracujú spoločne.';
  }

  @override
  String seasonAlternating(int n) {
    return 'V $n týždňoch sa nezmestia všetky dlhé tréningy; športy sa striedajú.';
  }

  @override
  String seasonLongAway(int n) {
    return 'V $n týždňoch je dlhý tréning nad dve a pol hodiny mimo svojho obvyklého dňa kvôli vašim dňom voľna a ostatným tréningom.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n tréningov, ktoré ste presunuli, je v deň podujatia alebo v deň voľna pred ním. Plán ich nechá tam, kam ste ich dali.',
      few:
          '$n tréningy, ktoré ste presunuli, sú v deň podujatia alebo v deň voľna pred ním. Plán ich nechá tam, kam ste ich dali.',
      one: '1 tréning, ktorý ste presunuli, je v deň podujatia alebo v deň voľna pred ním. Plán ho nechá tam, kam ste ho dali.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n tréningov bolo vynechaných, pretože zvolené tréningy boli dlhšie ako zostávajúci čas v týždni.',
      few:
          '$n tréningy boli vynechané, pretože zvolené tréningy boli dlhšie ako zostávajúci čas v týždni.',
      one: '1 tréning bol vynechaný, pretože zvolený tréning bol dlhší ako zostávajúci čas v týždni.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n náročných tréningov, ktoré ste presunuli, je v ľahkých dňoch po podujatí. Plán ich nechá tam, kam ste ich dali.',
      few:
          '$n náročné tréningy, ktoré ste presunuli, sú v ľahkých dňoch po podujatí. Plán ich nechá tam, kam ste ich dali.',
      one: '1 náročný tréning, ktorý ste presunuli, je v ľahkých dňoch po podujatí. Plán ho nechá tam, kam ste ho dali.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'V týždňoch podujatí sa podujatie počíta ako tréning, takže zvyšok týždňa je ľahší.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'V $n týždňoch sa do tréningových dní nezmestia všetky chránené tréningy: $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'Vo vašej histórii nie je žiadny nedávny tréning ($sport), preto je plán pre cieľ $priority predbežný.';
  }

  @override
  String get zoneRecovery => 'Regenerácia';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'Odoslané do $provider. Len vo Fjelii: $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Orientačné tempo $low až $high';
  }

  @override
  String get paceGuideFromGoal => ', odhadnuté z vášho cieľa';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · cieľové tempo na rovine $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'Rozhoduje tepová frekvencia.';

  @override
  String get moveKeyRestDay => 'deň voľna';

  @override
  String get moveKeyEvent => 'podujatie';

  @override
  String get moveKeyEasyOnly => 'len ľahko';

  @override
  String get moveKeyHasSession => 'má tréning';

  @override
  String get calendarCompleted => 'Dokončené';

  @override
  String get calendarPlanned => 'Naplánované';

  @override
  String get recentlyDeleted => 'Nedávno odstránené';

  @override
  String get recentlyDeletedExplain =>
      'Odstránené aktivity zostanú odstránené aj pri ďalšej synchronizácii zariadení. Obnovte aktivitu, ak ju chcete späť; jej zdroj potom znova pošle trasu a krivky, ak ich ešte má.';

  @override
  String get noDeletedActivities => 'Žiadne odstránené aktivity.';

  @override
  String activityDeleted(String name) {
    return '$name odstránená';
  }

  @override
  String activityRestored(String name) {
    return '$name obnovená';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name obnovená so súhrnnými hodnotami; jej zdroj už neposiela trasu ani krivky.';
  }

  @override
  String deletedOn(String date) {
    return 'odstránená $date';
  }

  @override
  String get restore => 'Obnoviť';

  @override
  String get coachWhyThisToday => 'Prečo tento tréning dnes?';

  @override
  String get coachHowDidItGo => 'Ako prebehol tento tréning?';

  @override
  String get coachWhyRestDay => 'Prečo je to deň voľna?';

  @override
  String get coachWhatInstead => 'Čo mám robiť namiesto toho?';

  @override
  String get newChat => 'Nový chat';

  @override
  String weekOfPlanned(String duration) {
    return 'z $duration plánovaných';
  }

  @override
  String get weekDoneNothingPlanned => 'hotovo · žiadne plánované tréningy';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration vynechaných';
  }

  @override
  String get importTitle => 'Import';

  @override
  String get stravaArchive => 'Archív Strava';

  @override
  String get stravaArchiveZip => 'Archív Strava (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Celá vaša história zo Stravy s trasami a fotkami';

  @override
  String get stravaIntro =>
      'Prineste si celú históriu zo Stravy do Fjelie: aktivity s trasou, tepom a výkonom aj s fotkami.';

  @override
  String get stravaHowTo =>
      'Na strava.com: Nastavenia → Môj účet → Stiahnuť alebo odstrániť účet → Požiadať o archív. Strava vám pošle e-mailom ZIP; vyberte ho tu tak, ako je, bez rozbaľovania.';

  @override
  String get stravaChooseZip => 'Vybrať ZIP';

  @override
  String get stravaReading => 'Číta sa archív…';

  @override
  String get stravaNotArchive =>
      'Tento ZIP nie je archív účtu Strava: chýba activities.csv.';

  @override
  String stravaFound(int count) {
    return 'Nájdených aktivít: $count';
  }

  @override
  String stravaWithFiles(int count) {
    return 'S záznamom (trasa a krivky): $count';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return 'Fotky: $photos, videá: $videos';
  }

  @override
  String stravaAlready(int count) {
    return 'Duplikáty: $count, už vo Fjelii alebo dvakrát v Strave: pridajú sa len chýbajúce fotky';
  }

  @override
  String stravaDeletedSkip(int count) {
    return 'Skôr odstránené, preskočené: $count';
  }

  @override
  String stravaNew(int count) {
    return 'Nové: $count';
  }

  @override
  String stravaStorage(int mb) {
    return 'približne $mb MB na fotky a videá';
  }

  @override
  String get stravaPrivacy =>
      'Všetko sa číta v tomto zariadení. Nič sa nenahráva a prihlásenie do Stravy netreba.';

  @override
  String stravaImportButton(int count) {
    return 'Importovať aktivity: $count';
  }

  @override
  String get stravaImporting => 'Importuje sa archív Strava';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Aktivity: $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    return 'Importované aktivity: $count';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Fotky: $count importovaných';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Duplikáty: $count preskočených';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Skôr odstránené: $count preskočených';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Chyby: $count';
  }

  @override
  String get stravaKeepOpen =>
      'Medzitým môžete aplikáciu používať. Nechajte Fjeliu otvorenú, kým sa import neskončí.';

  @override
  String get stravaComplete => 'Import zo Stravy dokončený';

  @override
  String get stravaPartial => 'Import zo Stravy neúplný';

  @override
  String get stravaCancelled => 'Import zo Stravy zrušený';

  @override
  String get stravaShowErrors => 'Zobraziť chyby';

  @override
  String get stravaAgainHint =>
      'Opätovný import toho istého archívu doplní len to, čo ešte chýba.';

  @override
  String get renameActivity => 'Premenovať aktivitu';

  @override
  String get activityTitleLabel => 'Názov';

  @override
  String get activityTitleKept =>
      'Váš názov zostane aj pri ďalšej synchronizácii. Zmení sa len vo Fjelii, nie na platforme, odkiaľ aktivita pochádza.';

  @override
  String originalTitle(String name) {
    return 'Pôvodný: $name';
  }

  @override
  String get useOriginalTitle => 'Použiť pôvodný názov';

  @override
  String get loadOlderActivities => 'Načítať staršie aktivity';

  @override
  String get noOlderActivities => 'Žiadne staršie aktivity';

  @override
  String get maxSpeed => 'Max. rýchlosť';

  @override
  String get caloriesLabel => 'Kalórie';

  @override
  String get activityDescription => 'Popis';

  @override
  String get nightCurves => 'Nočný priebeh';

  @override
  String get noPhaseTimeline =>
      'Tieto hodinky neuvádzajú, kedy bola ktorá fáza spánku, len súčty vyššie. Toto sú HRV a stres namerané počas noci.';

  @override
  String get stagesEstimated =>
      'Odhadnuté aplikáciou Fjelia z HRV a stresu, ktoré vaše hodinky COROS namerali cez noc. Súčty fáz sú od COROS; kedy ktorá fáza bola, je približné.';

  @override
  String get nightCurvesBasis =>
      'HRV a stres namerané cez noc. Odhad fáz vyššie vychádza z nich.';

  @override
  String get swimShort =>
      'Zvyčajne stačí voda. Gély nie sú potrebné: bežné jedlo pred a po pokryje tento tréning.';

  @override
  String get swimPoolLong =>
      'V dlhších prestávkach medzi sériami si daj nápoj so sacharidmi, najmä pri intenzívnom tréningu. Gély v bazéne nie sú potrebné.';

  @override
  String get swimOpenFeeds =>
      'Sacharidy a tekutiny si naplánuj podľa možností občerstvenia (čln, kajak, breh). Nespoliehaj sa na výživu, ku ktorej sa počas plávania bezpečne nedostaneš.';

  @override
  String get swimOpenUnsupported =>
      'Bez sprievodu nie je počas plávania občerstvenie: dobre sa najedz vopred, prispôsob trasu a hneď potom doplň.';

  @override
  String get swimOpenFeedsUnknown =>
      'Otvorená voda: v „Upraviť stratégiu“ nastav, či je občerstvenie možné (so sprievodom alebo bez).';

  @override
  String get swimFluidPool =>
      'Pitie je dôležité aj v bazéne: vo vode sa potíš menej ako na suchu, ale nie vôbec. Polož si označenú fľašu na okraj a pi v prestávkach.';

  @override
  String get swimFluidOpen =>
      'Predpoveď neuvádza teplotu vody a studená voda tlmí smäd: pi pred štartom, pri každom občerstvení a hneď potom.';

  @override
  String get swimBeforeAfter =>
      'Pred: známe jedlo bohaté na sacharidy 1–4 h vopred. Po: asi 1 g sacharidov na kg s 20–25 g bielkovín; ak si sa odvážil, vypi asi 1,5 l na každý stratený kg, s trochou sodíka.';

  @override
  String get swimNoDuration =>
      'Bez plánovanej dĺžky: voda na okraji stačí na väčšinu tréningov; sacharidový nápoj až nad 90 minút.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'Žiadne gély. Fľaša na okraji: $bottles × $bottleMl ml; $drinkCarbs g sacharidov je z nápoja.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'Počas plávania žiadne gély. Pri občerstvení: $bottles × $bottleMl ml; $drinkCarbs g sacharidov je z nápoja.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Na každých 20 minút, v prestávke alebo pri občerstvení: asi $carbs g sacharidov a $fluid ml.';
  }

  @override
  String get feedsLabel => 'Občerstvenie (otvorená voda)';

  @override
  String get feedsSupported => 'So sprievodom (čln, kajak, breh)';

  @override
  String get feedsUnsupported => 'Bez sprievodu';

  @override
  String get feedsUnknown => 'Neznáme';

  @override
  String get ecgTitle => 'EKG';

  @override
  String get ecgChooseDevice => 'Vybrať Polar H10';

  @override
  String get ecgStart => 'Zaznamenať EKG';

  @override
  String get ecgStopSave => 'Zastaviť a uložiť';

  @override
  String get ecgImport => 'Importovať súbor EKG';

  @override
  String get ecgHistory => 'História EKG';

  @override
  String get ecgWaveform => 'Krivka';

  @override
  String get ecgReport => 'Správa';

  @override
  String get ecgExportCsv => 'Exportovať krivku (CSV)';

  @override
  String get ecgExportMetadata => 'Exportovať metadáta EKG';

  @override
  String get ecgExportOriginal => 'Zdieľať pôvodný súbor';

  @override
  String get ecgRecording => 'Zaznamenáva sa EKG';

  @override
  String get ecgRecordingDate => 'Dátum a čas záznamu';

  @override
  String get ecgLinkedWorkout => 'Priradený tréning';

  @override
  String get ecgIndependent => 'Bez priradeného tréningu';

  @override
  String get ecgNoRecordings => 'Zatiaľ žiadne záznamy EKG.';

  @override
  String ecgSamples(int count) {
    return '$count vzoriek';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count výpadkov signálu';
  }

  @override
  String get ecgDeleteConfirm =>
      'Natrvalo odstrániť tento záznam aj pôvodný súbor?';

  @override
  String get ecgDescription =>
      'Zaznamenávajte pomocou Polar H10, importujte krivky CSV alebo ukladajte správy PDF.';

  @override
  String get ecgPrivacy =>
      'Uložené v tomto zariadení a zahrnuté do záloh. Surové signály sa neposielajú do FjeliaAI.';

  @override
  String get ecgLimitations =>
      'Na osobné zaznamenávanie a prezeranie. HRV z EKG a kvalita signálu tu nie sú overené; nevytvára sa diagnóza ani skóre zotavenia.';

  @override
  String get ecgImportLimitations =>
      'Exporty PDF z Garmin a Apple Watch sú správy. Krivky vyžadujú stĺpce CSV time_seconds (alebo time_ms) a ecg_uv (alebo ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Iba správa. Surové vzorky krivky nie sú k dispozícii. Zdieľajte pôvodný súbor na zobrazenie správy.';

  @override
  String get indoorTitle => 'Tréning v interiéri';

  @override
  String get indoorEquipment => 'Tréningové zariadenie';

  @override
  String get indoorChooseEquipment => 'Vybrať zariadenie';

  @override
  String get indoorChooseHeartRate => 'Vybrať snímač tepu';

  @override
  String get indoorStart => 'Spustiť záznam';

  @override
  String get indoorPause => 'Pozastaviť záznam';

  @override
  String get indoorFinish => 'Ukončiť a uložiť';

  @override
  String get indoorSaved => 'Uložené do histórie aktivít';

  @override
  String get indoorExportFit => 'Zdieľať aktivitu FIT';

  @override
  String get indoorUnfinished => 'Nedokončené záznamy';

  @override
  String get indoorReviewResume => 'Prezrieť alebo pokračovať';

  @override
  String get indoorDiscard => 'Zahodiť záznam';

  @override
  String get indoorDiscardConfirm =>
      'Natrvalo zahodiť tento nedokončený záznam?';

  @override
  String get indoorExternalHeartRate => 'Použiť externý snímač tepu';

  @override
  String get indoorEquipmentHeartRate => 'Vypnuté: použiť tep zo zariadenia';

  @override
  String get indoorCurrentInterval => 'Aktuálny interval';

  @override
  String get indoorNextInterval => 'Ďalší interval';

  @override
  String get indoorPlanComplete => 'Plánované intervaly dokončené';

  @override
  String get indoorAuthorizeControl => 'Povoliť ovládanie zariadenia';

  @override
  String get indoorManualOverride => 'Použiť ručné ovládanie';

  @override
  String get indoorAutoPower => 'Automaticky sledovať výkon intervalov';

  @override
  String get indoorApplyTarget => 'Použiť cieľ';

  @override
  String get indoorDescription =>
      'Pripojte zariadenie Bluetooth FTMS a zaznamenajte tréning v interiéri.';

  @override
  String get indoorKeepOpen =>
      'Záznam pokračuje v inej aplikácii alebo pri zamknutej obrazovke. Pozastavenie zastaví merania; stroj pozastavte jeho ovládacími prvkami.';

  @override
  String get indoorFitHint =>
      'Uložte súbor FIT alebo ho otvorte v kompatibilnej tréningovej aplikácii cez ponuku zdieľania.';

  @override
  String get indoorNoEquipment =>
      'Nenašlo sa zariadenie FTMS. Zapnite zariadenie a povoľte jeho pripojenie Bluetooth.';

  @override
  String get indoorControlPrompt =>
      'Povoliť Fjelia meniť ciele tejto jednotky? Zostaňte pri ovládačoch zariadenia. Kedykoľvek môžete prepnúť na ručné ovládanie.';

  @override
  String get indoorTreadmillSafety =>
      'Pripnite bezpečnostný kľúč a zostaňte pri ovládačoch. Potvrďte iba malé zmeny do 0,5 km/h alebo 1% sklonu. Väčšie zmeny vykonajte na zariadení.';

  @override
  String get recordingTime => 'Čas záznamu';

  @override
  String get recordingSpeed => 'Rýchlosť';

  @override
  String get recordingPower => 'Výkon';

  @override
  String get recordingCadence => 'Kadencia / frekvencia záberov';

  @override
  String get recordingIncline => 'Sklon';

  @override
  String get recordingResistance => 'Odpor';

  @override
  String get recordingSource => 'Zdroj';

  @override
  String get recordingNext => 'Ďalší krok';

  @override
  String get recordingConnecting => 'Pripájanie';

  @override
  String get recordingReconnecting => 'Opätovné pripájanie';

  @override
  String get recordingInterrupted => 'Prerušené';

  @override
  String get recordingPaused => 'Pozastavené';

  @override
  String get indoorMatrixReadOnly =>
      'Na páse Matrix iba záznam. Rýchlosť a sklon nastavte na konzole; diaľkové ovládanie pre tento model nie je overené.';

  @override
  String ecgCoverage(String value) {
    return '$value% zachytených vzoriek';
  }

  @override
  String get recordingBeforeRestore =>
      'Pred obnovením zálohy ukončite záznam zariadenia.';

  @override
  String get gymTitle => 'Bežecké pásy v posilňovni';

  @override
  String get gymDescription =>
      'Nahrávaj telefónom, importuj tréningy xID alebo naskenuj súhrn konzoly.';

  @override
  String get gymDirectConnection => 'Priame pripojenie';

  @override
  String get gymConsoleSupport =>
      'Pripojenie závisí od konzoly. Staršie konzoly Matrix môžu podporovať xID namiesto živých údajov cez Bluetooth.';

  @override
  String get gymFindEquipment => 'Nájsť zariadenia';

  @override
  String get gymLiveAvailable =>
      'Táto konzola môže posielať tréningové údaje priamo do Fjelia.';

  @override
  String get gymLiveUnavailable =>
      'Nenašli sa podporované živé údaje. Importuj tréningy xID alebo ulož súhrn konzoly.';

  @override
  String get gymSpeedOnly =>
      'Rýchlosť a kadencia sú dostupné. Toto pripojenie neposkytuje sklon ani diaľkové ovládanie.';

  @override
  String get gymUseMachine => 'Použiť toto zariadenie';

  @override
  String get gymConnectionReport => 'Správa o pripojení';

  @override
  String get gymShareReport => 'Zdieľať správu o pripojení';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Importuj tréningy na páse uložené v sieti xID tvojej posilňovne.';

  @override
  String get gymPortal => 'Portál Netpulse posilňovne';

  @override
  String get gymPortalHelp =>
      'Zadaj adresu portálu Netpulse, ktorú ti poskytla posilňovňa.';

  @override
  String get gymPasscode => 'Kód xID';

  @override
  String get gymSessionHelp =>
      'Relácia je bezpečne uložená. Tvoj kód sa neukladá.';

  @override
  String get gymAutoSync => 'Automaticky synchronizovať tréningy xID';

  @override
  String gymLastDays(int days) {
    return 'Posledných $days dní';
  }

  @override
  String get gymLoadWorkouts => 'Načítať tréningy';

  @override
  String get gymNoWorkouts => 'V tomto období sa nenašli tréningy na páse.';

  @override
  String gymSkipped(int count) {
    return '$count nečitateľných tréningov preskočených.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count tréningov importovaných; $duplicates duplikátov preskočených.';
  }

  @override
  String get gymSummary => 'Súhrn bežeckého pásu';

  @override
  String get gymSummaryDescription =>
      'Odfotografuj záverečnú obrazovku konzoly a pred uložením skontroluj hodnoty.';

  @override
  String get gymTakePhoto => 'Odfotografovať';

  @override
  String get gymChoosePhoto => 'Vybrať fotografiu';

  @override
  String get gymReview =>
      'Skontroluj jednotky, čas začiatku a hodnoty. Fotografie sa čítajú v telefóne. Ukladá sa iba súhrn tréningu.';

  @override
  String get gymStartTime => 'Začiatok tréningu';

  @override
  String get gymDurationHelp => 'Zadaj mm:ss alebo hh:mm:ss, napríklad 30:00.';

  @override
  String get gymDistanceUnit => 'Jednotka vzdialenosti';

  @override
  String get gymCalories => 'Kalórie';

  @override
  String get manualRecordTitle => 'Zaznamenať aktivitu';

  @override
  String get manualRecordDescription =>
      'Zaznamenajte aktivitu s voliteľným GPS, EKG a tepom. Záznam pokračuje pri prepnutí aplikácie aj zamknutí obrazovky, kým nestlačíte Pozastaviť alebo Zastaviť.';

  @override
  String get manualTreadmill => 'Beh na páse';

  @override
  String get manualChooseH10 => 'Vybrať Polar H10';

  @override
  String get manualRecordEcg => 'Zaznamenať EKG s Polar H10';

  @override
  String get manualChooseHelp => 'Vyberte Polar H10 na záznam EKG a tepu.';

  @override
  String manualEcgSegments(int count) {
    return 'Prepojené úseky EKG: $count';
  }

  @override
  String get manualEcgInterrupted =>
      'EKG sa zastavilo. Časovač aktivity pokračuje.';

  @override
  String get manualRestartEcg => 'Znova spustiť záznam EKG';

  @override
  String get manualFinalDistance => 'Konečná vzdialenosť (voliteľné)';

  @override
  String get manualDiscardNote =>
      'Zahodiť túto aktivitu? Záznamy EKG zostanú v histórii EKG.';

  @override
  String get manualRecordHeartRate => 'Zaznamenávať tep';

  @override
  String get manualChooseHr => 'Vybrať snímač tepu';

  @override
  String get manualHrWithEcg => 'Používa rovnaké pripojenie H10 ako EKG.';

  @override
  String get manualRecordGps => 'Zaznamenávať GPS trasu a vzdialenosť';

  @override
  String get manualGpsHelp =>
      'Pre aktivity vonku. Povoľte presnú polohu pre záznam pri vypnutej obrazovke.';

  @override
  String get manualGpsWaiting => 'Čaká sa na presnú GPS polohu';

  @override
  String manualGpsAccuracy(int meters) {
    return 'Presnosť GPS: $meters m';
  }

  @override
  String get manualRecordBp => 'Zahrnúť merania krvného tlaku';

  @override
  String get manualBpHelp =>
      'Zobrazuje merania Hilo, Aktiia a Health počas záznamu, aj po neskoršej synchronizácii.';

  @override
  String get manualBpUnavailable =>
      'Merania krvného tlaku sa nepodarilo načítať.';

  @override
  String get manualBpEmpty =>
      'Počas tohto záznamu nie sú merania krvného tlaku.';

  @override
  String get manualHrDisconnected => 'Snímač tepu je odpojený.';

  @override
  String get manualReconnectHr => 'Znova pripojiť snímač tepu';

  @override
  String get manualBackgroundNotification =>
      'Záznam pokračuje pri vypnutej obrazovke';

  @override
  String get ecgAskCoach => 'Prebrať s FjeliaAI';

  @override
  String get ecgCoachWarningTitle => 'Nie je to lekárska rada';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI nie je lekár a nemôže stanoviť diagnózu. EKG z hrudného pásu má iba jeden zvod: nedokáže vylúčiť infarkt ani iné ochorenie srdca a analýza môže byť nesprávna.\n\nBolesť alebo tlak na hrudi, dýchavičnosť, bolesť v ruke, čeľusti alebo chrbte, studený pot alebo mdloba: zavolaj hneď 112. Nečakaj na odpoveď AI.\n\nAnalyzované hodnoty a 10 sekúnd surového signálu idú do AI modelu zvoleného v nastaveniach AI.';

  @override
  String get ecgCoachUnderstood => 'Rozumiem';

  @override
  String get ecgCoachBanner =>
      'Nie je to lekárska rada. AI nie je lekár a nemôže vylúčiť infarkt. Núdza: volaj 112.';

  @override
  String get ecgCoachCardTitle => 'Predbežná analýza EKG';

  @override
  String get statusMeasured => 'Namerané';

  @override
  String get ecgQuestionOverview => 'Čo ukazuje moje EKG?';

  @override
  String get ecgQuestionRhythm => 'Je môj srdcový rytmus pravidelný?';

  @override
  String get ecgQuestionDoctor => 'Mal by sa na to pozrieť lekár?';

  @override
  String get ecgFollowSymptoms => 'Pri akých príznakoch mám ísť k lekárovi?';

  @override
  String get ecgFollowRiskFactors => 'Čo menia moje rizikové faktory?';

  @override
  String get ecgFollowTraining => 'Môžem normálne trénovať?';

  @override
  String get ecgFollowBetterRecording => 'Ako nahrám lepšie EKG?';

  @override
  String get manualTreadmillConnect =>
      'Pripojiť bežecký pás (Bluetooth, voliteľné)';

  @override
  String get manualTreadmillHelp =>
      'Rýchlosť, vzdialenosť a sklon potom prichádzajú z pásu. Bez pripojenia zadáš vzdialenosť na konci.';

  @override
  String get sportIndoorCycling => 'Indoor cyklistika';

  @override
  String get sportElliptical => 'Eliptický trenažér';

  @override
  String get sportStairClimber => 'Stepper';

  @override
  String get manualWrongMachine =>
      'Toto zariadenie nezodpovedá zvolenému športu.';

  @override
  String get manualEquipmentHelp =>
      'Pripoj zariadenie Bluetooth (FTMS). Rýchlosť, výkon, kadencia a vzdialenosť prichádzajú zo zariadenia.';

  @override
  String get plusTitle => 'Zaznamenať';

  @override
  String get plusStartWorkout => 'Spustiť tréning';

  @override
  String get plusStartWorkoutHint =>
      'Naživo s GPS, pásom alebo indoor bicyklom · EKG a pulz';

  @override
  String get plusGroupTraining => 'Tréning';

  @override
  String get plusGroupHeart => 'Srdce a obeh';

  @override
  String get plusGroupBody => 'Telo';

  @override
  String get plusGroupRecovery => 'Regenerácia';

  @override
  String get plusLogWorkout => 'Doplniť tréning';

  @override
  String get plusLogWorkoutHint => 'Minulý tréning ručne';

  @override
  String get plusImport => 'Importovať';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, pás v posilňovni';

  @override
  String get plusEcg => 'Nahrať EKG';

  @override
  String get plusEcgHint => 'Polar H10 alebo súbor EKG';

  @override
  String get plusHrv => 'Kontrola HRV';

  @override
  String get plusHrvHint => 'Krátke meranie s Polar H10';

  @override
  String get plusBpMeasure => 'Merať manžetou Hilo';

  @override
  String get plusBpMeasureHint => 'Spárujte manžetu Hilo cez Bluetooth';

  @override
  String get plusBpLog => 'Zapísať tlak';

  @override
  String get plusBpLogHint => 'Zadaj hodnotu';

  @override
  String get plusBpReport => 'Správa Hilo';

  @override
  String get plusBpReportHint => 'Importovať PDF';

  @override
  String get plusSpo2 => 'SpO₂ a pulz';

  @override
  String get plusSpo2Hint => 'Z pulzného oxymetra';

  @override
  String get plusWeigh => 'Odvážiť sa';

  @override
  String get plusWeighHint => 'Váha RENPHO cez Bluetooth';

  @override
  String get plusWeightLog => 'Zapísať hmotnosť';

  @override
  String get plusWeightLogHint => 'Hmotnosť, tuk, BMI';

  @override
  String get plusWaist => 'Pás';

  @override
  String get plusWaistHint => 'Obvod a pomery';

  @override
  String get plusGrip => 'Sila stisku';

  @override
  String get plusGripHint => 'Hodnota z dynamometra';

  @override
  String get plusSleep => 'Zapísať spánok';

  @override
  String get plusSleepHint => 'Trvanie, hlboký a REM';

  @override
  String get recPace => 'Tempo (min/km)';

  @override
  String get recAvgPace => 'Ø tempo';

  @override
  String get recPace500 => 'Tempo (min/500 m)';

  @override
  String get recSpeedKmh => 'Rýchlosť (km/h)';

  @override
  String get recPowerW => 'Výkon (W)';

  @override
  String get recDistanceKm => 'Vzdialenosť (km)';

  @override
  String get recHeartRate => 'Pulz';

  @override
  String get recMap => 'Mapa';

  @override
  String get recStart => 'Štart';

  @override
  String get recResume => 'Pokračovať';

  @override
  String get recFinish => 'Hotovo';

  @override
  String get recDiscard => 'Zahodiť';

  @override
  String get recLive => 'Nahráva sa';

  @override
  String get recNew => 'Nová aktivita';

  @override
  String get recCadence => 'Kadencia';

  @override
  String get recMachine => 'Zariadenie';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'EKG';

  @override
  String get recBloodPressure => 'Tlak';

  @override
  String get recBannerOpen => 'Ťukni na otvorenie';

  @override
  String get bpActivityHint =>
      'Manžety v pohybe často nemerajú. Merania pred aktivitou alebo po nej sa tu nezobrazujú.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return '$sport: kľúčový dlhý tréning pre $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'V $n týždňoch sa kľúčový dlhý tréning postupne blíži k polovici podujatia, raz za blok a nikdy vedľa iného podujatia.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'V $n týždňoch je iné podujatie dlhým tréningom pre väčší cieľ.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return '$sport na prahu pre $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return '$sport do kopca pre $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Krátka aktivácia pre $goal';
  }

  @override
  String get planAdjustedTitle => 'Plán sa automaticky upravil';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session: hotové v $day namiesto $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity sa počíta ako $session z $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity pokrýva silu nôh z $session.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session sa presúva na $day, ktorý sa uvoľnil.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session sa presúva na $day, ľahšie: nohy sa zotavujú po $activity.';
  }

  @override
  String get planAdjUndone => 'Zmena bola vrátená.';

  @override
  String get shortSessionTitle => 'Kratšie, než bolo v pláne – prečo?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session: $done z $planned min';
  }

  @override
  String get shortReasonTime => 'Bez času';

  @override
  String get shortReasonWeather => 'Počasie';

  @override
  String get shortReasonFatigue => 'Únava';

  @override
  String get shortReasonPain => 'Bolesť';

  @override
  String get shortReasonOther => 'Iné';

  @override
  String get styleTitle => 'Štýl';

  @override
  String get styleAuto => 'Automaticky';

  @override
  String get styleAutoHint =>
      'Riadi sa telefónom: cez deň LightFjelia, v noci DarkFjelia.';

  @override
  String get connectMyWhoosh => 'Pripojiť MyWhoosh';

  @override
  String get myWhooshSubtitle =>
      'Prihlás sa účtom MyWhoosh a prenes si indoor jazdy s výkonom, kadenciou a tepovou frekvenciou.';

  @override
  String get myWhooshCredentialsInfo =>
      'Prihlasovacie údaje MyWhoosh sú uložené šifrovane v tvojom zariadení. Fjelia číta jazdy priamo z MyWhoosh cez rozhranie aplikácie MyWhoosh. Fjelia nie je prepojená so spoločnosťou MyWhoosh.';

  @override
  String get myWhooshTile => 'Indoor jazdy';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh povoľuje len jednu reláciu na účet a si prihlásený na inom zariadení. Zatvor tam MyWhoosh (v prípade potreby sa odhlás) a skús to znova.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform: prihláste sa znova v časti Nastavenia → Pripojenia.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform: nepodarilo sa nič načítať. Fjelia to skúsi znova pri ďalšej synchronizácii.';
  }

  @override
  String get recAutoPause => 'Automatická pauza';

  @override
  String get recAutoPauseHelp =>
      'Zastaví čas, kým stojíte, napríklad na semafore.';

  @override
  String get recAutoPaused => 'Automaticky pozastavené';

  @override
  String get recLap => 'Kolo';

  @override
  String get recLastKm => 'Posledný km';

  @override
  String get splitsTitle => 'Medzičasy';

  @override
  String get lapsTitle => 'Kolá';

  @override
  String get errOffline =>
      'Žiadne pripojenie. Skontrolujte internet a skúste to znova.';

  @override
  String get errSignInAgain =>
      'Vaše prihlásenie už neplatí. Prihláste sa znova v časti Nastavenia → Pripojenia.';

  @override
  String get errWrongLogin =>
      'Prihlasovacie meno alebo heslo nie je správne. Skontrolujte oboje.';

  @override
  String get errLoginBlocked =>
      'Príliš veľa pokusov o prihlásenie. Skúste to znova o 30 minút.';

  @override
  String get errWrongCode => 'Kód nefungoval. Zadajte znova ten najnovší.';

  @override
  String get errService =>
      'Služba to teraz nedokázala vykonať. Skúste to neskôr.';

  @override
  String get errBluetoothOff =>
      'Bluetooth je vypnutý alebo nie je povolený. Zapnite ho a povoľte ho pre Fjelia.';

  @override
  String get errScanBusy =>
      'Prebieha iné vyhľadávanie cez Bluetooth. Skúste to o chvíľu.';

  @override
  String get errOtherRecording =>
      'Najprv dokončite druhý záznam alebo meranie.';

  @override
  String get errKeepOpen => 'Nechajte Fjelia otvorenú, kým sa záznam nespustí.';

  @override
  String get errSensorLost =>
      'Senzor stratil spojenie. Pripojte ho znova a zopakujte to.';

  @override
  String get errSensorUnsupported =>
      'Toto zariadenie neposkytuje potrebné údaje.';

  @override
  String get errMachineReconnecting =>
      'Spojenie sa prerušilo. Fjelia sa znova pripája, čas beží ďalej.';

  @override
  String get errMachineLost =>
      'Pripojte stroj znova alebo dokončite a uložte, čo je k dispozícii.';

  @override
  String get errMachineRefused =>
      'Stroj to neprijal. Použite jeho vlastné ovládanie.';

  @override
  String get errLocationOff =>
      'Poloha je vypnutá alebo nie je povolená. Povoľte ju v nastaveniach alebo zaznamenávajte bez GPS.';

  @override
  String get errGpsGone => 'Momentálne bez GPS. Čas a senzory bežia ďalej.';

  @override
  String get errCheckValues => 'Skontrolujte zadané hodnoty.';

  @override
  String get errGone => 'Tento záznam už neexistuje.';

  @override
  String get errNotInBuild => 'Toto nie je v tejto verzii Fjelia dostupné.';

  @override
  String get errFile => 'Tento súbor sa nepodarilo prečítať.';

  @override
  String get errMatchEquipment =>
      'Pripojte zariadenie vhodné pre plánovaný šport.';

  @override
  String get errNotSaved =>
      'Uloženie sa nepodarilo. Pozastavte a skúste to znova.';

  @override
  String get errAi => 'Fjelia AI nedokázala odpovedať. Skúste to neskôr.';

  @override
  String get errMonitor =>
      'Tlakomer nič neodoslal. Spustite prenos alebo párovanie znova a majte ho nablízku.';

  @override
  String get errUnknown => 'Niečo sa pokazilo. Skúste to znova.';

  @override
  String get histConnecting => 'Pripájanie k vašim účtom…';

  @override
  String histLoading(String name) {
    return '$name: načítavajú sa aktivity a zdravotné údaje…';
  }

  @override
  String histDone(String name) {
    return '$name: aktivity a zdravotné údaje načítané';
  }

  @override
  String histOlder(String name) {
    return '$name: načítavajú sa staršie tréningy…';
  }

  @override
  String get histZones => 'Používajú sa zóny srdcového tepu…';

  @override
  String get histPlan => 'Upravuje sa váš tréningový plán…';

  @override
  String get histStopped =>
      'Import histórie sa zastavil. Znova ho spustíte tlačidlom synchronizácie.';

  @override
  String get openActivity => 'Otvoriť aktivitu';

  @override
  String get shareWorkout => 'Zdieľať tréning';

  @override
  String get shareFitFile => 'Zdieľať ako súbor FIT';

  @override
  String get shareFitFileHint =>
      'Pre Strava, COROS, TrainingPeaks a ďalšie aplikácie';

  @override
  String get sendToGarmin => 'Odoslať do Garmin Connect';

  @override
  String get sendToGarminHint => 'Nahrá tréning do tvojho účtu Garmin';

  @override
  String get sentToGarmin => 'Odoslané do Garmin Connect';

  @override
  String get alreadyOnGarmin => 'Tento tréning už je v Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Zmeškaný tréning';

  @override
  String get leaveIt => 'Nechať tak';

  @override
  String get reviewChange => 'Pozrieť';

  @override
  String get keepPlan => 'Ponechať plán';

  @override
  String get missedYesterdayTitle => 'Včera zmeškané';

  @override
  String get proposalReplanTitle => 'Prepočítať plán?';

  @override
  String get proposalRestTitle => 'Dnes radšej oddych?';

  @override
  String get proposalRecoveryTitle => 'Dnes len ľahko?';

  @override
  String get proposalEasierTitle => 'Dnes trochu ľahšie?';

  @override
  String get proposalReplanBody =>
      'Záťaž alebo HRV hovoria za prepočítaný plán.';

  @override
  String get proposalCardTitle => 'Návrh na dnes';

  @override
  String get replanMissed => 'Preplánovať';

  @override
  String get askBeforePlanChanges => 'Pýtať sa pred zmenou plánu';

  @override
  String get askBeforePlanChangesHint =>
      'Pripravenosť a trendy navrhujú zmeny, rozhoduješ ty. Vypnuté: Fjelia upraví plán sama.';

  @override
  String missedOnDayTitle(String day) {
    return 'Zmeškané v $day';
  }

  @override
  String missedPastBody(String names) {
    return '$names. Presunúť alebo vynechať?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title odpadá';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered => 'Už zodpovedané, nie je čo rozhodnúť.';

  @override
  String get ecgTrainingWarningTitle => 'Len na tréning';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia nevyhodnocuje EKG z medicínskeho hľadiska. FjeliaAI vysvetľuje iba tepovú frekvenciu, HRV a kvalitu signálu pre tvoj tréning. O srdcových ochoreniach ani poruchách rytmu nehovorí nič: na to záznam exportuj a ukáž ho lekárovi.\n\nBolesť alebo tlak na hrudi, dýchavičnosť, bolesť v ramene, čeľusti alebo chrbte, studený pot alebo mdloba: zavolaj hneď 112.\n\nTepová frekvencia, HRV a kvalita signálu idú do modelu AI zvoleného v nastaveniach AI.';

  @override
  String get ecgQuestionTraining => 'Čo hovorí moje EKG o tréningu?';

  @override
  String get ecgFollowHrv => 'Čo hovorí HRV o mojej regenerácii?';

  @override
  String get ecgFollowHeartRate => 'Ako sa vyvíjala moja tepová frekvencia?';

  @override
  String get bioLeanMuchYounger => 'Výrazne mladší';

  @override
  String get bioLeanYounger => 'Mladší';

  @override
  String get bioLeanEven => 'Presne v priemere';

  @override
  String get bioLeanOlder => 'Trochu priestoru navyše';

  @override
  String get bioLeanMuchOlder => 'Veľa priestoru navyše';

  @override
  String get fitnessSameAsAge => 'Fit ako tvoj vek';

  @override
  String get lifespanBandTitle => 'Tvoje životné rozpätie';

  @override
  String get lifespanBandNote =>
      'Rozpätie zo štatistiky pre ľudí s podobnými hodnotami, nie predpoveď pre teba.';

  @override
  String get factorHelps => 'Pomáha ti';

  @override
  String get factorSlows => 'Brzdí ťa';

  @override
  String get bioFactorBloodPressure => 'Krvný tlak';

  @override
  String get bioFactorVisceralFat => 'Viscerálny tuk';

  @override
  String get bioFactorLipids => 'Krvné tuky';

  @override
  String get bioFactorInflammation => 'Zápal (CRP)';

  @override
  String get bioFactorKidney => 'Funkcia obličiek';

  @override
  String get bioAgeModelNote =>
      'Fitness vek porovnáva tvoje VO₂max s vekovými normami. Životné rozpätie pochádza z modelu zo štúdií: žiadne lekárske tvrdenie ani osobná predpoveď.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'o $years rokov mladší než tvoj vek',
      few: 'o $years roky mladší než tvoj vek',
      one: 'o 1 rok mladší než tvoj vek',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'o $years rokov nad tvojím vekom',
      few: 'o $years roky nad tvojím vekom',
      one: 'o 1 rok nad tvojím vekom',
    );
    return '$_temp0';
  }

  @override
  String lifespanBandYears(int low, int high) {
    return '$low–$high';
  }

  @override
  String todayAge(int age) {
    return 'Dnes $age';
  }

  @override
  String get vo2ClassBelowAvg => 'pod priemerom';

  @override
  String get vo2ClassAverage => 'priemer';

  @override
  String get vo2ClassAboveAvg => 'nad priemerom';

  @override
  String get vo2ClassGood => 'dobré';

  @override
  String get vo2ClassExcellent => 'vynikajúce';

  @override
  String get vo2ClassElite => 'elitné';

  @override
  String get fjeliaProHint =>
      'FjeliaPro ti poskytne podrobnejšie informácie a analýzy.';

  @override
  String get rowingStrokeRate => 'Zábery / min';

  @override
  String rowingStrokeAverage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ø $count záberov',
      few: 'Ø $count zábery',
      one: 'Ø 1 záber',
    );
    return '$_temp0';
  }

  @override
  String get rowingTapToSwitch => 'Ťuknutím prepnúť';

  @override
  String get copyAnswer => 'Kopírovať odpoveď';

  @override
  String get answerCopied => 'Skopírované ✨';

  @override
  String get coachMemories => 'Pamäťové karty';

  @override
  String get coachMemoriesIntro =>
      'Povedz FjeliaAI, čo má vždy vedieť. Tvoje karty idú s každým chatom.';

  @override
  String get coachMemoryNew => 'Nová karta';

  @override
  String get coachMemoryTitle => 'Názov';

  @override
  String get coachMemoryTitleHint => 'napr. Ľavé koleno';

  @override
  String get coachMemoryBody => 'Čo má FjeliaAI vedieť?';

  @override
  String get coachMemoryBodyHint =>
      'napr. Beh z kopca bolí od jari. Do kopca je to v poriadku.';

  @override
  String get coachMemoryEmpty => 'Zatiaľ žiadne karty. Vytvor prvú 🔥';

  @override
  String get coachMemoryDeleteQuestion => 'Odstrániť túto kartu?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kariet v pamäti FjeliaAI',
      few: '$count karty v pamäti FjeliaAI',
      one: '1 karta v pamäti FjeliaAI',
      zero: 'Žiadne karty',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (bežky indoor)';

  @override
  String get weatherRain => 'DÁŽĎ';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Min $low° · Max $high°';
  }

  @override
  String get weatherDayPeak => 'Maximum dňa';

  @override
  String get weatherDayTotal => 'Spolu za deň';

  @override
  String get proTagline => 'FjeliaAI. Na úrovni pro.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI s modelom Pro: rýchlejší, dôkladnejší, vlastná kvóta';

  @override
  String get proBenefitMemory => 'Pamäťové karty: čo má FjeliaAI vždy vedieť';

  @override
  String get proBenefitEcg => 'Podrobné vyhodnotenie EKG';

  @override
  String get proBenefitCopy => 'Kopíruj odpovede jedným ťuknutím';

  @override
  String get proMonthly => 'Mesačne';

  @override
  String get proYearly => 'Ročne';

  @override
  String proPerMonth(String price) {
    return '$price / mesiac';
  }

  @override
  String proPerYear(String price) {
    return '$price / rok';
  }

  @override
  String get proBestValue => 'NAJLEPŠIA PONUKA';

  @override
  String get proSubscribe => 'Získať FjeliaPro';

  @override
  String get proRestore => 'Obnoviť nákupy';

  @override
  String get proManage => 'Spravovať predplatné';

  @override
  String proActiveUntil(String date) {
    return 'Pro je aktívne do $date';
  }

  @override
  String get proAutoRenew =>
      'Predplatné sa automaticky obnoví, ak ho nezrušíš aspoň 24 hodín pred koncom obdobia v nastaveniach svojho účtu Apple. Platba sa účtuje na tvoj účet Apple.';

  @override
  String get proTerms => 'Podmienky používania';

  @override
  String get proPrivacy => 'Ochrana súkromia';

  @override
  String get proProblemStore => 'App Store nedokončil nákup.';

  @override
  String get proProblemService =>
      'Nákup je zaznamenaný, ale ešte sa nepodarilo overiť. Fjelia to skúsi znova pri ďalšom spustení.';

  @override
  String get proProblemNothing =>
      'Nenašlo sa žiadne predplatné FjeliaPro na obnovenie.';

  @override
  String get proProblemNotActive => 'Toto predplatné vypršalo.';

  @override
  String get proUnavailable =>
      'Predplatné sa teraz nedá načítať. Skús to neskôr.';

  @override
  String get proWelcome => 'Vitaj vo FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'Model Pro odpovedá, keď je v nastaveniach AI zvolené „Fjelia AI“.';

  @override
  String get proToolsTitle => 'Pro analýzy';

  @override
  String get proPlanCheck => 'Dnešná kontrola plánu';

  @override
  String get proPlanCheckHint => 'Sedí dnešný plán s tvojou regeneráciou?';

  @override
  String get proWeekReview => 'Týždenný prehľad';

  @override
  String get weeklyReviewPushTitle => 'Tvoj týždeň v skratke';

  @override
  String get weeklyReviewPushBody =>
      'Týždeň skončil. Ťukni a pozri sa, ako prebehol.';

  @override
  String get weeklyReviewReadyTitle => 'Tvoj týždenný prehľad je hotový';

  @override
  String get weeklyReviewReadyBody =>
      'Ťukni a prečítaj si, ako prebehol tvoj týždeň.';

  @override
  String get weeklyReviewChannel => 'Týždenný prehľad';

  @override
  String get weeklyReviewAuto => 'Týždenný prehľad automaticky';

  @override
  String get weeklyReviewAutoHint =>
      'Na začiatku každého týždňa (00:00) upozornenie a Fjelia AI Pro napíše prehľad minulého týždňa, hneď ako aplikácia beží. Na to sa tvoj tréningový kontext posiela do Fjelia AI Pro.';

  @override
  String get weekDiaryTitle => 'Týždenné prehľady';

  @override
  String get weekDiaryOpen => 'Staršie prehľady';

  @override
  String get weekDiaryEmpty =>
      'Zatiaľ žiadne prehľady. Prvý napíše Fjelia na začiatku budúceho týždňa, alebo ho vytvoríš teraz.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týždňov',
      few: '$count týždne',
      one: '1 týždeň',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'Týždeň $week';
  }

  @override
  String get weekDiaryHours => 'Hodiny';

  @override
  String get proWeekReviewHint => 'Čo fungovalo a čo zmeniť budúci týždeň';

  @override
  String get proRacePlan => 'Pretekový plán';

  @override
  String proRacePlanHint(String race) {
    return '$race: vyladenie, tempo, výživa';
  }

  @override
  String get proSeason => 'Analýza sezóny';

  @override
  String get proSeasonHint => 'Ciele, fázy a riziká tvojej sezóny';

  @override
  String get proAnalysisCreate => 'Vytvoriť analýzu';

  @override
  String get proAnalysisRedo => 'Vytvoriť znova';

  @override
  String proAnalysisFrom(String time) {
    return 'Vytvorené $time';
  }

  @override
  String get proAnalysisWorking => 'Veľký model analyzuje…';

  @override
  String get proAnalysisFailed => 'Analýza sa nepodarila. Skús to znova.';

  @override
  String get proBenefitPlanCheck =>
      'Ranný návrh a kontrola plánu: FjeliaAI upraví dnešný tréning';

  @override
  String get proBenefitReview => 'Týždenný prehľad a analýza sezóny';

  @override
  String get proBenefitRacePlan => 'Pretekový plán: vyladenie, tempo, výživa';

  @override
  String get statsTitle => 'Štatistiky';

  @override
  String get statsLast4Weeks => 'Posledné 4 týždne · za týždeň';

  @override
  String get statsElevation => 'Prevýšenie';

  @override
  String get statsAllTimeTotals => 'Celkovo';

  @override
  String get statsBestEfforts => 'Najlepšie výkony';

  @override
  String get statsLongest => 'Najdlhšia';

  @override
  String get statsMostElevation => 'Najväčšie prevýšenie';

  @override
  String get statsNone => 'Zatiaľ žiadne aktivity.';

  @override
  String get proBenefitStats =>
      'Štatistiky: najlepšie výkony, tento rok a posledné 4 týždne';

  @override
  String get statsFourWeeks => '4 týždne';

  @override
  String get statsTickerWeek => 'za týždeň, posledné 4 týždne';

  @override
  String statsTickerYear(String year) {
    return 'v roku $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Najlepší $distance';
  }

  @override
  String get statsPerWeekShort => '/ týždeň';

  @override
  String get gripLeft => 'Ľavá';

  @override
  String get gripRight => 'Pravá';

  @override
  String get muscleShort => 'Svaly';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. včera';
  }

  @override
  String get proposalProCoach => 'FjeliaAI napíše rannú notifikáciu';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro: dnešná pripravenosť, plán a zdravotný kontext idú do Fjelia AI Pro, ktoré sformuluje návrh krátko po rannej synchronizácii.';

  @override
  String get proCoachAskTitle => 'Má FjeliaAI písať rannú notifikáciu?';

  @override
  String get proCoachAskBody =>
      'Keď kontrola pripravenosti navrhne zmeniť dnešný tréning, FjeliaPro môže sformulovať rannú notifikáciu. Fjelia na to posiela tréningy na daný a nasledujúci deň, zvyšok týždňa, tvoje nastavenia tréningu, predpoveď počasia, pretekové ciele bez názvu a zdravotný prehľad do Fjelia AI Pro (Mistral v EÚ, OpenAI ako záloha), bez pýtania sa zakaždým.\n\nBez toho sa návrhy vytvárajú v tvojom zariadení podľa pevných pravidiel. Kedykoľvek to môžeš zmeniť v Nastavenia → Tréning.';

  @override
  String get proCoachAskAllow => 'Povoliť';

  @override
  String get proCoachAskDeny => 'Ponechať v zariadení';

  @override
  String get heatShort => 'Teplo';

  @override
  String get coachRevisionLabel => 'Návrh FjeliaAI';

  @override
  String get revisionBefore => 'Predtým';

  @override
  String get revisionAfter => 'Potom';

  @override
  String get revisionSwapped => 'Vymenené';

  @override
  String get revisionRestDay => 'Namiesto toho deň voľna';

  @override
  String get revisionDropped => 'vynechané';

  @override
  String get revisionAccept => 'Prevziať';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Otestovať ranný návrh';

  @override
  String get testMorningProposalHint =>
      'Spustí ranný check teraz so žltou pripravenosťou; notifikácia príde o 5 sekúnd.';

  @override
  String get proposalRulesEasier =>
      'Regenerácia ešte nie je úplná: dnešné tréningy budú kratšie a ľahšie, ich cieľ zostáva.';

  @override
  String get proposalRulesRecovery =>
      'Jasné známky únavy: dnes len ľahko alebo oddych.';

  @override
  String get proposalCoachUnavailable =>
      'FjeliaAI nebola práve dostupná; toto je návrh podľa pravidiel.';

  @override
  String get revisionKeep => 'Zostáva podľa plánu';

  @override
  String get revisionAlternative => 'Alternatíva';

  @override
  String get revisionTakeAlternative => 'Prevziať radšej toto';

  @override
  String proposalForDay(String day) {
    return 'Návrh na $day';
  }

  @override
  String get proposalDayTomorrow => 'zajtra';

  @override
  String get feelingQuestion => 'Ako sa dnes cítiš?';

  @override
  String get feelingGood => 'Dobre';

  @override
  String get feelingTired => 'Unavený';

  @override
  String get feelingSore => 'Svalovica';

  @override
  String get feelingIll => 'Chorý';

  @override
  String get feelingShort => 'Málo času';

  @override
  String get feelingAsking => 'FjeliaAI premýšľa znova…';

  @override
  String get proSwitchTitle => 'Prepnúť na ProAI?';

  @override
  String proSwitchBody(String provider) {
    return 'Tvoje predplatné FjeliaPro je aktívne. Má FjeliaAI odteraz používať ProAI namiesto $provider?';
  }

  @override
  String get proAiRouting =>
      'FjeliaAI a denné návrhy používajú ProAI; plán pretekov a analýza sezóny používajú samy väčší ProAI-deep.';

  @override
  String proActiveUntilShort(String date) {
    return 'Aktívne do $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Kratšie, než bolo plánované ($done z $planned min)';
  }

  @override
  String get noteForCoach => 'Poznámka pre kouča (nepovinné)';

  @override
  String get activityNote => 'Poznámka';

  @override
  String get activityNoteAdd => 'Pridaj poznámku pre kouča';

  @override
  String get plusOmronBle => 'Hľadať BLE tlakové merače';

  @override
  String get plusOmronBleHint =>
      'Vyhľadajte štandardné Bluetooth tlakové merače a podporované profily Omron.';

  @override
  String get bpMonitorsTitle => 'Bluetooth tlakomery';

  @override
  String get bpMonitorsNone =>
      'Zatiaľ nie je uložené žiadne zariadenie. Pridaj manžetu Hilo, Omron alebo štandardný Bluetooth tlakomer.';

  @override
  String get bpMonitorAdd => 'Pridať zariadenie';

  @override
  String get bpMonitorKindMemory => 'Omron alebo štandard';

  @override
  String get bpMonitorKindHiloCuff => 'Manžeta Hilo';

  @override
  String get bpMonitorKindOmron => 'Omron alebo Bluetooth tlakomer';

  @override
  String get bpMonitorLive => 'Meria na požiadanie';

  @override
  String get bpMonitorMemory => 'Číta uložené merania';

  @override
  String get bpMonitorModel => 'Model zariadenia';

  @override
  String get bpMonitorStandard => 'Štandardný Bluetooth tlakomer';

  @override
  String get bpMonitorFound => 'Nájdené zariadenie';

  @override
  String get bpMonitorSearch => 'Hľadať zariadenia';

  @override
  String get bpMonitorNoneFound =>
      'Nenašlo sa žiadne zariadenie. Zapni Bluetooth a zobuď tlakomer.';

  @override
  String get bpMonitorChoose => 'Ktorým zariadením meriaš?';

  @override
  String get plusBpBle => 'Krvný tlak cez Bluetooth';

  @override
  String get plusBpBleHint =>
      'Meraj uloženým zariadením alebo načítaj jeho merania';

  @override
  String get sleepEcgTitle => 'Record sleep';

  @override
  String get sleepEcgHint => 'ECG and movement with Polar H10';

  @override
  String get sleepEcgDescription =>
      'Súčasne zaznamenáva EKG pri 130 Hz a pohyb v troch osiach pri 25 Hz. Noste Polar H10 a držte iPhone v dosahu Bluetooth. Odhad fáz spánku je voliteľný a spúšťa sa samostatne; frekvencia dýchania ani zdravotné nálezy sa nevypočítavajú.';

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
      'Surové údaje z nočného záznamu EKG a pohybu. Experimentálny odhad fáz spánku môžete spustiť samostatne. Frekvencia dýchania ani zdravotné nálezy sa nevypočítavajú.';

  @override
  String get sleepEcgExportRaw => 'Export raw ECG + movement CSVs';

  @override
  String get sleepEcgStagesTitle => 'Odhadované fázy spánku';

  @override
  String get sleepEcgStagesButton => 'Odhadnúť fázy spánku';

  @override
  String get sleepEcgStagesAgain => 'Odhadnúť znova';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Experimentálny odhad z EKG Polar H10 pomocou výskumného modelu využívajúceho iba EKG. N1 a N2 sa spájajú do ľahkého spánku. Nejde o PSG ani o zdravotnícke meranie.';

  @override
  String get sleepEcgStagesWorking => 'Odhadujú sa fázy spánku…';

  @override
  String get sleepEcgStagesFailed =>
      'Fázy spánku sa nepodarilo odhadnúť. Skontrolujte, či je záznam úplný, a skúste to znova.';

  @override
  String get replacementPreviewTitle => 'Skontrolovať náhradný tréning';

  @override
  String replacementGoalLoad(String objective, int load) {
    return 'Cieľ: $objective · plánovaná záťaž $load';
  }

  @override
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  ) {
    return 'Odhadnuté z posledných tréningov v tomto športe ($count): s nespracovanými dátami srdcovej frekvencie v tvojich zónach $sampleCount, len s priemerným tepom $averageCount.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Použiteľné posledné tréningy v tomto športe: $count. To je na tvoju osobnú históriu príliš málo, preto Fjelia používa opatrný odhad pre daný šport.';
  }

  @override
  String get replacementFallbackEstimate =>
      'Pre tento šport nie je dosť nedávnych tréningových údajov. Trvanie je opatrný odhad.';

  @override
  String get replacementEstimateDisclaimer =>
      'Trvanie odhaduje podobné zaťaženie srdca a obehu. Technika, zaťaženie svalov a mechanická záťaž sa aj tak môžu líšiť.';

  @override
  String get replacementRestSuggestion =>
      'Odpočinok môže byť pre tvoj aktuálny tréningový plán lepšou voľbou.';

  @override
  String get replacementObjectiveRecovery => 'Regenerácia';

  @override
  String get replacementObjectiveBase => 'Základná vytrvalosť';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Prah';

  @override
  String get replacementObjectiveVo2 => 'VO₂max';

  @override
  String get replacementObjectiveLong => 'Dlhá vytrvalosť';

  @override
  String get replacementWarningNoHistory =>
      'Pre tento šport nie je dosť nedávnej histórie záťaže.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Použiteľné posledné tréningy v tomto športe: $count z 5 potrebných. Trvanie je opatrný odhad.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Záťažové a oddychové intervaly zostávajú podľa plánu, preto je náhrada dlhšia než odhadované trvanie.';

  @override
  String get replacementWarningRunningStructure =>
      'Intervaly by prekročili limit pre beh. Fjelia namiesto toho navrhuje ľahký beh v rámci limitu.';

  @override
  String get replacementWarningRunningCap =>
      'Bežecký objem bol opatrne obmedzený, aby sa znížila mechanická záťaž.';

  @override
  String get replacementWarningLong =>
      'Dlhé tréningy sa nedajú úplne nahradiť iným športom. Skontroluj trvanie alebo zvoľ odpočinok.';

  @override
  String get replacementWarningRace =>
      'Tento tréning má pretekovú prioritu; jeho prínos špecifický pre šport sa nemusí zachovať.';

  @override
  String get replacementWarningSwim =>
      'Časť aeróbneho podnetu sa zachová, ale nie plavecká technika ani špecifické svalové nároky.';

  @override
  String get replacementWarningStrength =>
      'Silový a vytrvalostný tréning nie sú rovnocenné a nemôžu zachovať rovnaký tréningový účinok.';

  @override
  String get replacementWarningNearby =>
      'Do 72 hodín je ďalší náročný tréning. Skontroluj regeneráciu a odstup medzi tréningmi.';

  @override
  String get replacementWarningWeekly =>
      'Tento tréning tvorí veľkú časť ostatnej plánovanej tréningovej záťaže tento týždeň.';

  @override
  String get replacementWarningLowRecovery =>
      'Tvoje naposledy uložené skóre regenerácie je nízke. Zváž zníženie intenzity alebo odpočinok.';

  @override
  String get replacementWarningRecentVolume =>
      'Tvoja tréningová záťaž za posledných sedem dní je výrazne vyššia ako v predchádzajúcich siedmich dňoch.';

  @override
  String replacementPartial(int minutes) {
    return 'Na podobnú záťaž by bolo treba asi $minutes min. Táto náhrada pokrýva len časť pôvodného tréningu.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Tvoj najdlhší tréning v tomto športe za posledných 60 dní trval $minutes min, preto je náhrada najviac asi o 10 % dlhšia: tvoje svaly ešte nie sú v tomto športe zvyknuté na viac.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'Za posledných 60 dní nebol v tomto športe žiadny tréning, preto náhrada trvá najviac 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'Intervaly sa do tohto limitu nezmestia. Fjelia namiesto toho navrhuje ľahký tréning v rámci limitu.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Len $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'TRÉNINGOVÝ CIEĽ';

  @override
  String get replacementPreviewWarnings => 'POZNÁMKY K PLÁNU';

  @override
  String get skipReasonReplaced => 'Nahradené iným športom';

  @override
  String get skipReasonRestInstead => 'Odpočinok namiesto náhrady';

  @override
  String replacesWorkout(String title) {
    return 'Nahrádza: $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Nahradené: $title';
  }

  @override
  String get adaptationReadiness => 'Prispôsobené tvojej dennej forme.';

  @override
  String get adaptationMorningCheck => 'Prispôsobené rannou kontrolou plánu.';

  @override
  String get corosPushNote =>
      'Po odoslaní zosynchronizuj COROS s hodinkami. Zmenený alebo presunutý tréning nahradí predchádzajúci v Training Hube.';

  @override
  String get polarPushNote =>
      'Používa zóny srdcovej frekvencie z tvojho športového profilu Polar; skontroluj, či zodpovedajú Fjelii. Jeden tréning: 16:00. Dva tréningy: 09:00 a 18:00. Po odoslaní zosynchronizuj Polar Flow s hodinkami.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'Odstráni sa aj z tvojho kalendára v $platforms. Nič sa nepridá ako náhrada.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider nepreberá silové cviky z Fjelie. Zdieľaj zoznam a zadaj ho v aplikácii $provider.';
  }

  @override
  String get sharedAsText => 'Zdieľané ako text.';

  @override
  String get bpPeriodDay => 'Deň';

  @override
  String get bpTodaysReading => 'DNEŠNÉ MERANIE';

  @override
  String get metricHrvSleep => 'HRV spánok';

  @override
  String get metricRhrSleep => 'Pokojový tep spánok';

  @override
  String get metricSpo2Sleep => 'SpO2 spánok';

  @override
  String get metricRespRate => 'Dychová frekvencia';

  @override
  String get metricSkinTemp => 'Teplota pokožky';

  @override
  String get metricTonightSleep => 'Potreba spánku';

  @override
  String get metricMuscleMass => 'Svalová hmota';

  @override
  String get metricBmi => 'BMI';

  @override
  String get metricBodyWater => 'Voda v tele';

  @override
  String get metricProtein => 'Bielkoviny';

  @override
  String get metricVisceralFat => 'Viscerálny tuk';

  @override
  String get metricBmr => 'Bazálny metabolizmus';

  @override
  String get metricBoneMass => 'Kostná hmota';

  @override
  String get metricHintLower => 'Nižšie je lepšie';

  @override
  String get metricHintHigher => 'Vyššie je lepšie';

  @override
  String get metricHintUsual => 'V tvojom obvyklom rozsahu je lepšie';

  @override
  String get metricHintSteps => 'Smeruj k dennému cieľu krokov';

  @override
  String get metricHintSleep => 'Snaž sa o odporúčanú dĺžku spánku';

  @override
  String metricPeriodDays(int days) {
    return 'Dni: $days';
  }

  @override
  String metricAvgShort(int days) {
    return 'Priemer $days d';
  }

  @override
  String metricAvgLegend(int days) {
    return 'Priemer za $days dní';
  }

  @override
  String get metricAverage => 'Priemer';

  @override
  String get metricRecommended => 'na dnešnú noc';

  @override
  String get metricStepGoal => '/ 10 000 krokov';

  @override
  String get unitSteps => 'krokov';

  @override
  String get briefingReadMore => 'čítať ďalej';

  @override
  String get briefingShowLess => 'zobraziť menej';

  @override
  String get hrvSeriesSleep => 'Spánok';

  @override
  String get hrvSeriesBefore => 'Pred tréningom';

  @override
  String get hrvSeriesAfter => 'Po tréningu';

  @override
  String get hrvSeriesResting => 'V pokoji';

  @override
  String hrvReadingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meraní',
      many: '$count merania',
      few: '$count merania',
      one: '1 meranie',
    );
    return '$_temp0';
  }

  @override
  String hrvReadingsMixed(int count) {
    return 'Merania: $count · rôzne polohy';
  }

  @override
  String hrvPairSummary(int pairs, String ms, String pct) {
    return 'Porovnateľné páry tréningov: $pairs · mediánová zmena $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'staršie meranie, kvalita nezaznamenaná';

  @override
  String hrvEndedBefore(String time) {
    return 'skončilo $time pred tréningom';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time po tréningu';
  }

  @override
  String get hrvExtraAfter => 'ďalšie meranie po tréningu';

  @override
  String get hrvNotAssigned => 'nepriradené k tréningu';

  @override
  String get metricBaseline7 => 'ZÁKLAD 7 D';

  @override
  String get sportVirtualRide => 'Virtuálna jazda';

  @override
  String get sportVirtualRun => 'Virtuálny beh';

  @override
  String get sportMountainBike => 'Horský bicykel';

  @override
  String get activitySportKept =>
      'Mení sa len vo Fjelii a zostane aj po ďalšej synchronizácii. Záťaž, zóny a štatistiky počítajú s novým športom.';

  @override
  String get useOriginalSport => 'Použiť pôvodný šport';

  @override
  String get markNotDone => 'Nesplnené';

  @override
  String get markDoneTitle => 'Označiť ako splnené';

  @override
  String get markDoneWhich => 'S ktorou aktivitou?';

  @override
  String get markDoneWithoutActivity => 'Bez aktivity';

  @override
  String get plusAbsence => 'Neprítomnosť';

  @override
  String get plusAbsenceHint => 'Choroba, dovolenka, mimo sezóny';

  @override
  String get absenceIllness => 'Chorý';

  @override
  String get absenceInjury => 'Zranený';

  @override
  String get absenceVacation => 'Dovolenka';

  @override
  String get absenceOffseason => 'Mimo sezóny';

  @override
  String get absencePeriod => 'Vybrať obdobie';

  @override
  String get absenceNote => 'Poznámka (voliteľné)';

  @override
  String get absenceExplain =>
      'Plánované tréningy v tomto období sa zrušia a plán sa okolo neho zostaví znova. Po chorobe alebo zranení je prvý týždeň návratu ľahký a krátky.';

  @override
  String get absenceSave => 'Zapísať neprítomnosť';

  @override
  String get absenceEntered => 'Zapísané';

  @override
  String get absenceRemove => 'Odstrániť neprítomnosť';

  @override
  String get trainingWindowsTitle => 'Tréningové časy';

  @override
  String get trainingWindowsHint =>
      'Označ, kedy môžeš trénovať. Dni bez okna sa stanú dňami voľna, žiadny tréning nebude dlhší ako najdlhšie okno dňa a pripomienka príde hodinu pred koncom posledného okna.';

  @override
  String get trainingWindowsPaint => 'Môžem trénovať';

  @override
  String get trainingWindowsErase => 'Nemám čas';

  @override
  String get trainingWindowsNotSet =>
      'Nenastavené: plán používa tvoje dni voľna';

  @override
  String get trainingWindowsClear => 'Vymazať všetko';

  @override
  String get windowPresetMorning => 'Pred prácou';

  @override
  String get windowPresetLunch => 'Obedňajšia prestávka';

  @override
  String get windowPresetEvening => 'Večer';

  @override
  String get windowPresetWeekend => 'Víkend';

  @override
  String get missedWorkoutWindowsNote =>
      'S nastavenými časmi príde pripomienka hodinu pred koncom posledného okna; tento čas platí pre dni bez okna.';

  @override
  String moveIntoAbsence(String kind) {
    return 'Tento deň je počas tvojej neprítomnosti ($kind). Vyber iný deň.';
  }

  @override
  String get absenceOpenEnd => 'Koniec zatiaľ neznámy';

  @override
  String get absenceOpenEndHint =>
      'Fjelia uvoľňuje dni jeden po druhom, kým nepovieš, že si zase fit.';

  @override
  String absenceSince(String date) {
    return 'Od $date';
  }

  @override
  String get absenceFitAgain => 'Zase fit';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Od $date (deň $days). Tréningy zostávajú zrušené deň po dni; keď budeš zase fit, prvý týždeň je ľahký.';
  }

  @override
  String get ownKeys => 'Vlastné kľúče';

  @override
  String get ownKeysIntro =>
      'Fjelia CE používa pre tieto služby tvoje vlastné kľúče. Zostávajú v tomto telefóne a posielajú sa len príslušnej službe.';

  @override
  String get ownKeysGet => 'Získať kľúč';

  @override
  String get ownKeysSaved => 'Uložené. Uložením prázdneho poľa ho odstrániš.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Vytvor klienta AccessLink a ako URL presmerovania zadaj $url. Potom sem zadaj jeho ID klienta a tajný kľúč; prihlásenie kontom Polar je v časti Pripojenia.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Voliteľné: ďalší zdroj počasia popri Open-Meteo a Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'Kľúče AI zadáš v časti $section.';
  }

  @override
  String get aiOnboardingMoreBodyCloud =>
      'Vlastný cloudový poskytovateľ s kľúčom API';

  @override
  String get raceLibraryWhichDistance => 'Ktorá trať?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Vyplnené z knižnice pretekov ($source). Pred registráciou si over web organizátora.';
  }

  @override
  String get hrZoneTrendsTitle => 'Vývoj zón srdcovej frekvencie';

  @override
  String get hrZoneTrendsHint =>
      'Čas v Z1–Z5 po týždňoch a mesiacoch v porovnaní s plánom';

  @override
  String hrZoneWindowDays(int count) {
    return 'Dni: $count';
  }

  @override
  String hrZoneWindowMonths(int count) {
    return 'Mesiace: $count';
  }

  @override
  String get hrZoneUnitTime => 'Čas';

  @override
  String get hrZoneUnitShare => 'Podiel';

  @override
  String get hrZoneAllSports => 'Všetky športy';

  @override
  String get hrZoneOtherSports => 'Iné športy';

  @override
  String get hrZoneNoHr => 'Bez srdcovej frekvencie';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr so srdcovou frekvenciou z $total času tréningu ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Tréningy: $count';
  }

  @override
  String get hrZonePartial => 'Obdobie nie je úplné';

  @override
  String get hrZoneMixedSports =>
      'Všetky športy spolu: hranice zón sa líšia podľa športu.';

  @override
  String get hrZoneHistoricalNote =>
      'Každý tréning si ponecháva zóny platné v čase jeho záznamu.';

  @override
  String get hrZoneEmpty =>
      'V tomto období nie sú tréningy so srdcovou frekvenciou.';

  @override
  String get hrZoneTapHint => 'Ťukni na stĺpec pre presné časy.';

  @override
  String get hrZoneCompareTitle => 'Posledných 28 dní oproti 28 predtým';

  @override
  String get hrZoneTrainingTime => 'Čas tréningu';

  @override
  String get hrZoneCoverageLabel => 'Pokrytie srdcovou frekvenciou';

  @override
  String get hrZonePerZone => 'Podľa zón';

  @override
  String get hrZoneObservationsNote =>
      'Pozorovania, nie hodnotenia: ich význam závisí od cieľa, fázy a regenerácie.';

  @override
  String get hrZoneObsInsufficient =>
      'Príliš málo času so srdcovou frekvenciou v jednom z období na porovnanie.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'Čas tréningu vzrástol o $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'Čas tréningu klesol o $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady => 'Čas tréningu zostal približne rovnaký.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'Čas v Z4+Z5 vzrástol a celkový čas tréningu tiež vzrástol.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'Čas v Z4+Z5 vzrástol, zatiaľ čo celkový čas tréningu klesol.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'Čas v Z4+Z5 vzrástol pri približne rovnakom čase tréningu.';

  @override
  String get hrZoneObsHardDown => 'Čas v Z4+Z5 klesol.';

  @override
  String get hrZoneObsEasyShareUp =>
      'Pokojný čas (Z1+Z2) tvorí väčšiu časť času so srdcovou frekvenciou.';

  @override
  String get hrZoneObsEasyShareDown =>
      'Pokojný čas (Z1+Z2) tvorí menšiu časť času so srdcovou frekvenciou.';

  @override
  String get hrZoneObsMiddleUp => 'Čas v Z3 vzrástol.';

  @override
  String get hrZoneObsMiddleDown => 'Čas v Z3 klesol.';

  @override
  String get hrZoneObsCoverage =>
      'Pokrytie srdcovou frekvenciou sa medzi obdobiami líši: časť zmeny môže pochádzať z chýbajúcich údajov.';

  @override
  String get hrZonePlanTitle => 'Plánované a zaznamenané';

  @override
  String get hrZoneThisWeek => 'Tento týždeň';

  @override
  String get hrZoneLastWeek => 'Minulý týždeň';

  @override
  String get hrZonePlanned => 'Plánované';

  @override
  String get hrZoneRecorded => 'Zaznamenané';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Porovnateľné: $comparable z $total plánovaných tréningov';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Vynechané: $count (mimo plánovaného času)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Plánované podľa výkonu: $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Plánované podľa tempa: $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Bez cieľov srdcovej frekvencie: $count';
  }

  @override
  String get hrZonePlanNone =>
      'Tento týždeň nie sú porovnateľné plánované tréningy.';

  @override
  String get hrZoneDeviation => 'Výrazný rozdiel';

  @override
  String get hrZonePlanNote =>
      'Porovnávajú sa len tréningy plánované v zónach srdcovej frekvencie; zaznamenaný čas pochádza z rovnakých športov.';

  @override
  String get hrZoneBoundsTitle => 'Použité zóny';

  @override
  String get hrZoneHistoryTitle => 'Hranice zón v čase';

  @override
  String hrZoneSince(String date) {
    return 'od $date';
  }

  @override
  String get hrZoneFromStart => 'od začiatku';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % ľahko';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time so srdcovou frekvenciou';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m tento týždeň';
  }

  @override
  String get myZones => 'Moje zóny';

  @override
  String get myZonesHeartRate => 'Srdcová frekvencia';

  @override
  String get myZonesPower => 'Výkon';

  @override
  String get exerciseAbout => 'Info';

  @override
  String get exerciseMuscles => 'Svaly';

  @override
  String get exerciseNoMuscleData =>
      'Pre vlastné cviky nie sú údaje o svaloch.';

  @override
  String get musclePrimary => 'Hlavné';

  @override
  String get muscleSecondary => 'Pomocné';

  @override
  String get muscleQuads => 'Štvorhlavý sval';

  @override
  String get muscleHamstrings => 'Zadná strana stehna';

  @override
  String get muscleGlutes => 'Sedacie svaly';

  @override
  String get muscleCalves => 'Lýtka';

  @override
  String get muscleAdductors => 'Adduktory';

  @override
  String get muscleCore => 'Stred tela';

  @override
  String get muscleObliques => 'Šikmé brušné svaly';

  @override
  String get muscleLowerBack => 'Spodný chrbát';

  @override
  String get muscleLats => 'Široký chrbtový sval';

  @override
  String get muscleUpperBack => 'Horný chrbát';

  @override
  String get muscleChest => 'Hrudník';

  @override
  String get muscleShoulders => 'Ramená';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleForearms => 'Predlaktia';

  @override
  String get pinnedNote => 'Pripnutá poznámka';

  @override
  String get pinnedNoteHint =>
      'Zobrazí sa pri každom vykonaní tohto cviku, v každom tréningu.';

  @override
  String get searchYoutube => 'Hľadať na YouTube';

  @override
  String get searchYoutubeHint =>
      'Otvorí YouTube s názvom cviku. Nič iné neopustí aplikáciu.';

  @override
  String get exerciseVideos => 'Videá';

  @override
  String get exerciseVideosHint =>
      'Nájdené na YouTube iba podľa názvu cviku. Ťuknutím si video pozriete.';

  @override
  String get workoutNote => 'Poznámka k tréningu';

  @override
  String get exerciseNoteToday => 'Poznámka na dnes';

  @override
  String get routineNote => 'Poznámka k rutine';

  @override
  String get routineNoteHint =>
      'Zobrazí sa v režime posilňovne pri každom spustení tohto tréningu.';

  @override
  String get quickStartEmpty =>
      'Zatiaľ žiadne cviky. Pridaj každý, keď ho začneš.';

  @override
  String get plusQuickStrength => 'Voľná sila';

  @override
  String get plusQuickStrengthHint => 'Režim posilňovne bez plánu';

  @override
  String get reflectionTitle => 'Reflexia';

  @override
  String get reflectionPrompt => 'Ako to šlo? Pár slov pomôže trénerovi.';

  @override
  String get reflectionFeltStrong => 'Cítil som sa silný';

  @override
  String get reflectionLegsHeavy => 'Ťažké nohy';

  @override
  String get reflectionTired => 'Unavený';

  @override
  String get reflectionSleptBadly => 'Zle som spal';

  @override
  String get reflectionPain => 'Niečo bolelo';

  @override
  String get reflectionHeat => 'Príliš teplo';

  @override
  String get metricNoReading => 'Bez merania';

  @override
  String metricGapTitle(String date) {
    return 'Bez merania pre $date';
  }

  @override
  String get metricGapNight =>
      'Za túto noc neprišlo nič. Nos hodinky alebo prsteň cez noc a synchronizuj – noc sa zobrazí, keď ju niektorý zdroj pošle.';

  @override
  String get metricGapDay =>
      'Za tento deň zatiaľ nič neprišlo. Synchronizuj, aby sa načítalo; tieto hodnoty merajú hodinky počas dňa.';

  @override
  String metricGapLast(String value, String date) {
    return 'Posledné meranie: $value dňa $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'Žiadny spánok zaznamenaný pre $date';
  }

  @override
  String get coachMessage => 'Správa od FjeliaAI';

  @override
  String coachDayTitle(String date) {
    return '$date · Prehľad';
  }

  @override
  String get coachDayEmpty =>
      'FjeliaAI pre tento deň nenechala žiadny briefing.';

  @override
  String get coachDayKept => 'Briefingy zostávajú v tomto zariadení 400 dní.';

  @override
  String coachDayOverview(int count) {
    return 'Prehľad dňa ($count)';
  }

  @override
  String get coachDayMessages => 'Správy od FjeliaAI počas dňa';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro: keď tvoj stres výrazne stúpne alebo ti dochádza energia, dnešné hodnoty a súhrn zdravia idú do Fjelia AI Pro, ktoré nechá krátku správu na Domov. Najviac 3 denne, žiadne notifikácie.';

  @override
  String get proBriefing => 'FjeliaAI píše prehľad';

  @override
  String get proBriefingHint =>
      'FjeliaPro: Tvoje prehľady píše Fjelia AI Pro (malý model) namiesto Apple Intelligence. Pripravenosť, plán a súhrn zdravia idú do Fjelia AI Pro (Mistral v EÚ, OpenAI ako záloha). Ak neodpovie, Apple Intelligence ho napíše ako doteraz.';

  @override
  String get homeSky => 'Obloha s počasím na Domov';

  @override
  String get homeSkyHint =>
      'Jemná obloha v hornej časti Domov, ktorá sleduje dnešné počasie a dennú dobu.';

  @override
  String get syncComputers => 'Počítače';

  @override
  String get syncComputersSubtitle =>
      'Synchronizovať s Fjeliou na Macu alebo PC';

  @override
  String get syncComputersFooter =>
      'Počítač dostane kópiu tvojich aktivít, plánov a zdravotných údajov cez lokálnu sieť a cez internet, ak to povolíš nižšie.';

  @override
  String get syncOverInternet => 'Synchronizovať cez internet';

  @override
  String get syncOverInternetHint =>
      'Keď počítač nie je v tej istej sieti, tvoj tréning k nemu ide cez relé Fjelie, šifrovaný end-to-end. Fotky a videá čakajú na lokálnu sieť.';

  @override
  String get syncViaInternet =>
      'Nie je v tej istej sieti: tvoj tréning k nemu ide cez internet.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Odosiela sa cez internet… odoslané zmeny: $countString';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Naposledy odoslané cez internet $when · zmeny: $countString';
  }

  @override
  String get syncPairComputer => 'Spárovať s počítačom';

  @override
  String get syncScanHint =>
      'V počítači otvor Fjeliu a vyber Spárovať telefón. Potom naskenuj zobrazený kód.';

  @override
  String get syncNotAPairingCode => 'Toto nie je párovací kód Fjelie.';

  @override
  String get syncNow => 'Synchronizovať teraz';

  @override
  String get syncUnpair => 'Zrušiť spárovanie';

  @override
  String syncUnpairTitle(String name) {
    return 'Zrušiť spárovanie s $name?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name si ponechá údaje, ktoré už má, ale nebude dostávať ďalšie zmeny z tohto telefónu.';
  }

  @override
  String syncInProgress(int count) {
    return 'Synchronizuje sa… odoslané zmeny: $count';
  }

  @override
  String syncDone(int count) {
    return 'Aktuálne · odoslané zmeny: $count';
  }

  @override
  String get syncUnreachable =>
      'Počítač nie je dostupný. Skontroluj, či je na ňom otvorená Fjelia a či sú obe zariadenia v rovnakej sieti.';

  @override
  String get syncCodeExpired =>
      'Tento kód už nie je platný. Zobraz v počítači nový kód.';

  @override
  String get syncUpdateBoth =>
      'Aktualizuj Fjeliu na oboch zariadeniach a synchronizuj znova.';

  @override
  String get syncPairAgain =>
      'Počítač už tento telefón nepozná. Spáruj ho znova.';

  @override
  String get syncNoComputers => 'Zatiaľ nie je spárovaný žiadny počítač.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'Aktuálne · odoslané: $sent, prijaté: $received';
  }

  @override
  String get thresholdSourceLab => 'Laboratórny test';

  @override
  String get gearTitle => 'Výstroj';

  @override
  String get gearEmpty =>
      'Pridaj topánky a bicykle a uvidíš, koľko najazdili a kedy ich vymeniť.';

  @override
  String get gearAdd => 'Pridať výstroj';

  @override
  String get gearEdit => 'Upraviť výstroj';

  @override
  String get gearKindShoes => 'Topánky';

  @override
  String get gearKindBike => 'Bicykel';

  @override
  String get gearKindOther => 'Iné';

  @override
  String get gearName => 'Názov';

  @override
  String get gearBrand => 'Značka';

  @override
  String get gearStartKm => 'Vzdialenosť pred Fjeliou (km)';

  @override
  String get gearRetireAt => 'Vymeniť pri (km)';

  @override
  String get gearDefault =>
      'Počítať každý beh alebo jazdu preň, ak nie je vybraté iné';

  @override
  String get gearRetire => 'Vyradiť';

  @override
  String get gearUseAgain => 'Znova používať';

  @override
  String get gearRetired => 'Vyradené';

  @override
  String gearLeft(int km, int limit) {
    return 'Zostáva $km km z $limit';
  }

  @override
  String gearDue(int limit) {
    return 'Čas na výmenu: viac ako $limit km';
  }

  @override
  String gearActivities(int count) {
    return 'Aktivity: $count';
  }

  @override
  String get gearNone => 'Žiadna';

  @override
  String get diaryTitle => 'Denník';

  @override
  String get diaryEmpty =>
      'Poznámky k aktivitám, tréningom a pocitom z tréningu sú tu na jednom mieste.';

  @override
  String get diarySearch => 'Hľadať v poznámkach';

  @override
  String get diaryKindActivity => 'Poznámka k aktivite';

  @override
  String get diaryKindSession => 'Poznámka k tréningu';

  @override
  String get diaryKindFeeling => 'Ako sa to cítilo';

  @override
  String get diaryKindCoach => 'Poznámka pre trénera';

  @override
  String get diaryKindAbsence => 'Neprítomnosť';

  @override
  String get diaryKindEcg => 'Poznámka k EKG';

  @override
  String diaryEffort(int n) {
    return 'Námaha $n z 10';
  }

  @override
  String get diaryNoResults => 'Žiadna poznámka to neobsahuje.';

  @override
  String get labTitle => 'Laboratórne testy';

  @override
  String get labEmpty =>
      'Zadaj stupňovitý laktátový test a zisti svoj aeróbny a anaeróbny prah.';

  @override
  String get labEnter => 'Zadať test';

  @override
  String get labBike => 'Bicykel';

  @override
  String get labRun => 'Beh';

  @override
  String get labPower => 'Výkon (W)';

  @override
  String get labPace => 'Tempo (min:s na km)';

  @override
  String get labHr => 'Tep';

  @override
  String get labLactate => 'Laktát (mmol/l)';

  @override
  String get labAddStep => 'Pridať stupeň';

  @override
  String get labSave => 'Uložiť test';

  @override
  String get labLt1 => 'Aeróbny prah (LT1)';

  @override
  String get labLt2 => 'Anaeróbny prah (LT2)';

  @override
  String get labUse => 'Použiť ako prahy';

  @override
  String get labUsed => 'Uložené k tvojim prahom.';

  @override
  String get labDelete => 'Vymazať test';

  @override
  String get labTooFew => 'Treba aspoň tri stupne.';

  @override
  String get labExplain =>
      'LT1 je tam, kde laktát prvýkrát stúpne o 0,5 mmol/l nad pokoj; LT2 tam, kde začne prudko stúpať. Ľahký tréning zostáva pod LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Synchronizuje sa… $sent z $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Naposledy synchronizované $when';
  }

  @override
  String get courseTitle => 'Trasa';

  @override
  String get courseAdd => 'Pridať trasu';

  @override
  String get courseAddHint =>
      'Mnohé preteky majú trasu v knižnici pretekov aj s občerstvovačkami a časovými limitmi. Inak pridaj súbor GPX od organizátora.';

  @override
  String get courseFromLibrary => 'Hľadať v knižnici pretekov';

  @override
  String get courseFromFile => 'Otvoriť súbor GPX';

  @override
  String get courseNoLibraryCourse => 'V knižnici nie je trasa';

  @override
  String get courseNotFetched =>
      'Trasu organizátora sa nepodarilo načítať. Skús to znova alebo pridaj súbor GPX sám.';

  @override
  String get courseUnreadable => 'V tomto súbore nie je žiadna trasa.';

  @override
  String get courseNoElevation =>
      'Táto trasa nemá výšky, takže stúpania sa nedajú zobraziť. Skús súbor organizátora.';

  @override
  String get courseDistance => 'Vzdialenosť';

  @override
  String get courseClimb => 'Stúpanie';

  @override
  String get courseDescent => 'Klesanie';

  @override
  String get courseEffort => 'Náročnosť';

  @override
  String get courseEffortNote => 'km + stúpanie / 100 (ITRA)';

  @override
  String get courseSteep => 'Strmé úseky';

  @override
  String get courseSteepNote => 'najstrmších 5 % zo 100 m';

  @override
  String get courseHighest => 'Najvyšší bod';

  @override
  String get courseClimbs => 'Stúpania';

  @override
  String courseClimbsCount(int count) {
    return '$count od 50 m';
  }

  @override
  String get courseNoClimbs => 'Žiadne stúpanie od 50 m';

  @override
  String get courseGradients => 'Sklony';

  @override
  String get courseBandSteepDown => 'Strmo dole';

  @override
  String get courseBandDown => 'Dole';

  @override
  String get courseBandGentlyDown => 'Mierne dole';

  @override
  String get courseBandFlat => 'Rovina';

  @override
  String get courseBandGentlyUp => 'Mierne hore';

  @override
  String get courseBandUp => 'Hore';

  @override
  String get courseBandSteepUp => 'Strmo hore';

  @override
  String get coursePlan => 'Tvoje preteky';

  @override
  String get coursePlanFrom =>
      'Z tvojich behov do kopca za posledných šesť mesiacov';

  @override
  String get coursePlanNeedsRuns =>
      'Zaznamenaj zopár behov s výškou do kopca: tvoj čas na tejto trase sa z nich vypočíta.';

  @override
  String get courseFinish => 'Cieľ';

  @override
  String get courseArrival => 'Príchod';

  @override
  String get courseSetStart => 'Nastaviť štart';

  @override
  String courseStartAt(String time) {
    return 'Štart $time';
  }

  @override
  String get courseLegTo => 'Do';

  @override
  String get courseLeg => 'Úsek';

  @override
  String get courseTotal => 'Spolu';

  @override
  String get courseCutoff => 'Časový limit';

  @override
  String courseAhead(String time) {
    return '$time náskok';
  }

  @override
  String courseLate(String time) {
    return '$time neskoro';
  }

  @override
  String get coursePlanNote =>
      'Čas v pohybe tvojím tempom na každom sklone, spomalený podľa dĺžky pretekov, tmy a horúčavy, ktoré zadáš, s tvojimi zastávkami na občerstvovačkách.';

  @override
  String get coursePace => 'Tvoje tempo do kopca';

  @override
  String coursePaceNote(String pace) {
    return 'Tempo upravené o sklon $pace · sklony prebehnuté menej ako 2 km používajú Minettiho vzorec';
  }

  @override
  String get courseProTeaser =>
      'Tvoj čas v cieli, čas na každom kontrolnom bode a rezerva voči každému limitu z tvojich vlastných behov do kopca.';

  @override
  String get courseCheckpoints => 'Kontrolné body';

  @override
  String get courseCheckpointAdd => 'Pridať kontrolný bod';

  @override
  String get courseCheckpointName => 'Názov';

  @override
  String get courseCutoffAfterStart => 'Limit (h:mm od štartu)';

  @override
  String get courseSetStartFirst =>
      'Nastav čas štartu, aby si mohol zadať limity.';

  @override
  String get courseReplace => 'Nahradiť trasu';

  @override
  String get courseRemove => 'Odstrániť trasu';

  @override
  String get courseSearchLibrary => 'Názov pretekov alebo obec';

  @override
  String get courseNoRaceFound =>
      'Žiadne preteky sa nenašli. Skús obec alebo pridaj súbor GPX sám.';

  @override
  String courseAidStations(int count) {
    return 'Občerstvovačky: $count';
  }

  @override
  String courseRun(String km) {
    return 'Odbehnuté $km km';
  }

  @override
  String get courseRaceDay => 'Deň pretekov';

  @override
  String get courseHigh => 'Očakávaná najvyššia teplota (°C)';

  @override
  String get courseHighNote =>
      'Nad 15 °C každý stupeň spomalí denné svetlo asi o 0,55 % (0,34–0,77 %, Wegelin a Hoffman 2011).';

  @override
  String get courseNight => 'Pomalšie v tme';

  @override
  String get courseNightNote =>
      'Tvoj vlastný odhad: o koľko pomalšie bežíš s čelovkou.';

  @override
  String get courseStop => 'Minúty na každej občerstvovačke';

  @override
  String courseInDark(String time) {
    return '$time v tme';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g sacharidov, $fluid ml, $sodium mg sodíka za hodinu';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => 'Pripravený na túto trasu?';

  @override
  String get courseReadinessNote =>
      'Tvoje behy za posledných osem týždňov vedľa toho, čo trasa vyžaduje.';

  @override
  String get courseLongestRun => 'Najdlhší beh';

  @override
  String get courseWeekClimb => 'Najviac stúpania za týždeň';

  @override
  String get courseBiggestClimb => 'Najväčšie stúpanie naraz';

  @override
  String get courseBiggestDescent => 'Najväčšie klesanie naraz';

  @override
  String courseVersus(String you, String course) {
    return '$you · trasa $course';
  }

  @override
  String get courseResult => 'Plánované a odbehnuté';

  @override
  String get courseResultNote =>
      'Každý kontrolný bod v rovnakej časti vzdialenosti hodiniek ako trasy.';

  @override
  String courseFaster(String time) {
    return '$time rýchlejšie';
  }

  @override
  String courseSlower(String time) {
    return '$time pomalšie';
  }

  @override
  String get crewCard => 'Karta pre podporu';

  @override
  String get crewCheckpoint => 'Kontrolný bod';

  @override
  String get crewUpDown => 'Hore / dole';

  @override
  String get crewDue => 'Očakávaný';

  @override
  String get crewHandOver => 'Podať na ďalší úsek';

  @override
  String crewStart(String time) {
    return 'Štart $time';
  }

  @override
  String crewFinishRange(String time, String from, String to) {
    return 'Cieľ $time ($from–$to)';
  }

  @override
  String crewFuel(int carbs, String litres, int sodium) {
    return '$carbs g sacharidov · $litres l · $sodium mg sodíka';
  }

  @override
  String get crewFooter => 'Naplánované vo Fjelii z mojich behov do kopca.';

  @override
  String get messagesTitle => 'Správy';

  @override
  String get messagesEmpty =>
      'Ty a tvoj tréner sa spoznáte, keď sa tento telefón synchronizuje v blízkosti trénerovho počítača. Potom si môžete písať odkiaľkoľvek.';

  @override
  String get messagesNoThreads => 'Zatiaľ žiadne správy.';

  @override
  String messagesWriteTo(String name) {
    return 'Napísať: $name';
  }

  @override
  String get messagesYourName => 'Tvoje meno';

  @override
  String get messagesYourNameHelp =>
      'Meno, ktoré vidí tvoj tréner a tvoja skupina.';

  @override
  String get messagesHint => 'Správa';

  @override
  String get messagesSend => 'Odoslať';

  @override
  String get messagesWaiting => 'čaká na odoslanie';

  @override
  String get messagesLeaveGroup => 'Opustiť skupinu';

  @override
  String get messagesGone => 'Už nie si v tejto skupine.';

  @override
  String get messagesYou => 'Ty';

  @override
  String messagesStarted(String who, String title) {
    return '$who založil(a) „$title“';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who pridal(a): $names';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who odstránil(a): $names';
  }

  @override
  String messagesLeft(String who) {
    return '$who opustil(a) skupinu';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who premenoval(a) skupinu na „$title“';
  }

  @override
  String get messagesPrivacy =>
      'Šifrované v tomto telefóne pre každé zariadenie v konverzácii. Server Fjelie správy iba odovzdáva a nemôže ich čítať.';

  @override
  String get messagesRecovery => 'Kód na obnovenie';

  @override
  String get messagesRecoveryMake => 'Vytvoriť nový kód na obnovenie';

  @override
  String get messagesRecoveryHelp =>
      'Ak tento telefón stratíš, nový s týmto kódom pokračuje ako ty: tvoj tréner, tvoje skupiny, tvoje ďalšie správy. Nový kód zruší starý.';

  @override
  String get messagesRecoveryShown =>
      'Zapíš si tento kód alebo ho ulož v správcovi hesiel. Zobrazí sa iba teraz.';

  @override
  String get messagesRecoveryUnreachable =>
      'Žiadne pripojenie k serveru Fjelie. Skús to neskôr.';

  @override
  String get messagesRestore => 'Mám kód na obnovenie';

  @override
  String get messagesRestoreHint => 'Kód na obnovenie';

  @override
  String get messagesRestoreWrong => 'Tento kód sa nenašiel alebo nesedí.';

  @override
  String get messagesCopy => 'Kopírovať';

  @override
  String get messagesDone => 'Hotovo';

  @override
  String get coachingTitle => 'Koučing';

  @override
  String get coachingSubtitle => 'Tvoj tréner a čo vidí';

  @override
  String get coachingNone =>
      'Zatiaľ žiadny tréner. Keď ťa tréner pozve, otvor jeho odkaz tu.';

  @override
  String get coachingJoin => 'Pripojiť sa k trénerovi';

  @override
  String get coachingJoinHelp =>
      'Vlož odkaz s pozvánkou, ktorý ti poslal tréner.';

  @override
  String get coachingNotInvite => 'Toto nie je pozvánka na koučing Fjelia.';

  @override
  String get coachingOwnInvite => 'Táto pozvánka je tvoja vlastná.';

  @override
  String get coachingCoachUnknown =>
      'Zariadenia tohto trénera zatiaľ nie sú známe. Popros ho, nech otvorí Fjeliu, a skús to znova.';

  @override
  String get coachingUnreachable =>
      'Server Fjelie je nedostupný. Skús to znova, keď budeš online.';

  @override
  String coachingConsentTitle(String name) {
    return 'Trénovať s $name?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name ťa pozýva. Vyber, čo môže $name vidieť. Môžeš to kedykoľvek zmeniť alebo koučing ukončiť.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Zdravie, EKG a výživa sú zdravotné údaje: k $name sa dostanú, iba ak ich zapneš.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Zašifrované v tomto telefóne pre zariadenia $name. Server Fjelie to iba odovzdá a nemôže to prečítať.';
  }

  @override
  String coachingConsentCode(String name) {
    return 'Obrazovka $name ukazuje tento kód. Prečítaj mu ho, osobne alebo telefonicky:';
  }

  @override
  String get coachingConsentShare => 'Zdieľať a odoslať';

  @override
  String get coachingCancel => 'Zrušiť';

  @override
  String get coachingContinue => 'Pokračovať';

  @override
  String coachingReadCode(String name, String code) {
    return 'Prečítaj $name tento kód: $code. Keď $name prijme, uvidí, čo si vybral.';
  }

  @override
  String coachingWaiting(String name) {
    return 'Čaká sa, kým $name prijme';
  }

  @override
  String coachingSince(String date) {
    return 'Trénuje od $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Ukončené $date';
  }

  @override
  String coachingShares(String name) {
    return 'Čo vidí $name';
  }

  @override
  String get coachingEnd => 'Ukončiť koučing';

  @override
  String coachingEndConfirm(String name) {
    return 'Ukončiť koučing s $name?';
  }

  @override
  String coachingEndBody(String name) {
    return 'K $name už nepríde nič nové. Čo už dostal, zostáva mu.';
  }

  @override
  String get coachingEndAction => 'Ukončiť';

  @override
  String get coachingScopePlan => 'Plán';

  @override
  String get coachingScopeActivities => 'Aktivity';

  @override
  String get coachingScopeHealth => 'Zdravie';

  @override
  String get coachingScopeEcg => 'EKG';

  @override
  String get coachingScopeNutrition => 'Výživa';

  @override
  String get coachingScopeAiCoach => 'Poznámky FjeliaAI';

  @override
  String get coachingScopeMedia => 'Fotky a súbory';

  @override
  String get messagesChoosePhoto => 'Vybrať fotku';

  @override
  String get messagesRemovePhoto => 'Odstrániť fotku';

  @override
  String get messagesRelayProblem =>
      'Server Fjelie teraz nemôže odovzdávať správy. Čakajú v tomto telefóne a odídu samé, len čo to pôjde.';

  @override
  String get sessionComments => 'Komentáre s trénerom';

  @override
  String get sessionCommentHint => 'Napíš trénerovi o tomto tréningu';

  @override
  String coachingConsentAssistant(String name) {
    return '$name je asistent trénera: vidí, čo zdieľaš, a môže komentovať, ale tvoj plán nemení.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Zdieľať';

  @override
  String get messagesSavePhoto => 'Uložiť do Fotiek';

  @override
  String get messagesPhotoSaved => 'Uložené do Fotiek.';

  @override
  String get messagesPhotoNotSaved =>
      'Neuložené. Fjelia možno potrebuje povolenie pridávať fotky (Nastavenia › Fjelia › Fotky).';

  @override
  String coachingAi(String name) {
    return 'Nechať FjeliaAI analyzovať to pre: $name';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Zdieľané údaje potom idú cez Fjeliu k poskytovateľovi AI, len keď sa $name spýta FjeliaAI na teba. Vypnuté, kým to nezapneš.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name zmenil(a) tvoj plán';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Pridané: $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Presunuté: $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Zmenené: $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Zrušené: $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Rozumiem';

  @override
  String get coachPlanReply => 'Odpovedať';

  @override
  String get notificationChannelMessages => 'Správy';

  @override
  String get relayNotificationPhoto => 'Fotka';

  @override
  String get coachingRecoveryNudgeTitle => 'Uchovaj si kód na obnovenie';

  @override
  String get coachingRecoveryNudge =>
      'Ak stratíš tento telefón, kód prenesie tvoje trénerské prepojenia a konverzácie do nového. Nikto iný ti ich neobnoví.';

  @override
  String get coachingNothingSent => 'Zatiaľ nič neodoslané';

  @override
  String coachingLastSent(String when) {
    return 'Naposledy odoslané $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Zdieľanie zmenené $day';
  }

  @override
  String get findCoachAsk => 'Požiadať o trénovanie';

  @override
  String get findCoachReport => 'Nahlásiť';

  @override
  String get findCoachReported => 'Ďakujeme, niekto z Fjelie sa na to pozrie.';

  @override
  String get messagesTakePhoto => 'Odfotiť';

  @override
  String get findCoachQualifications => 'Licencie a kvalifikácie';

  @override
  String get findCoachQualificationsNote =>
      'Ako ich uvádza tréner; Fjelia ich nekontroluje.';

  @override
  String get directoryOrder =>
      'Poradie: najprv tréneri, ktorí berú športovcov, potom každý deň nanovo zamiešaní. Nikto neplatí za miesto.';

  @override
  String get coachingMyCoaches => 'Moji tréneri';

  @override
  String get askSend => 'Poslať žiadosť';

  @override
  String askNoteHint(String name) {
    return 'Pár slov pre $name: tvoj cieľ, tvoje skúsenosti (nepovinné)';
  }

  @override
  String get askSentTitle => 'Žiadosť odoslaná';

  @override
  String askSentBody(String name) {
    return '$name už má tvoju žiadosť. Správu dostaneš, hneď ako $name súhlasí; dovtedy je v Moji tréneri.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Karta';

  @override
  String get payTransfer => 'Prevod';

  @override
  String get payInvoice => 'Faktúra';

  @override
  String get payOther => 'Iné';

  @override
  String coachPayment(String methods) {
    return 'Platba: $methods';
  }

  @override
  String get safePayTitle => 'Plaťte bezpečne';

  @override
  String get safePayBody =>
      'Fjelia nespravuje peniaze: trénerovi platíš priamo. Plať mesiac po mesiaci, nikdy veľké sumy vopred, a uprednostni platbu s ochranou kupujúceho (PayPal tovar a služby, karta).';

  @override
  String get verifiedBadge => 'Overené Fjeliou';

  @override
  String coachingMayChange(String name) {
    return 'Čo môže meniť $name';
  }

  @override
  String get coachingWritePlan => 'Tréningy, preteky, neprítomnosti';

  @override
  String get coachingWriteActivities => 'Názov, šport, silové záznamy';

  @override
  String get coachingWriteHealth => 'Tepové zóny a prahy';

  @override
  String get addCoach => 'Pridať trénera';

  @override
  String get addCoachTile => 'Kódom od trénera';

  @override
  String get addCoachHelp =>
      'Tvoj tréner ti dá svoj kód trénera. Zadaj ho, aby si videl, kto to je, a požiadaj ho o trénovanie.';

  @override
  String get addCoachCode => 'Kód trénera';

  @override
  String get addCoachFind => 'Nájsť trénera';

  @override
  String get addCoachNotFound =>
      'Žiadny tréner nemá tento kód. Over si ho u trénera.';

  @override
  String get addCoachUnreachable =>
      'Fjelia teraz nie je dostupná. Skús to neskôr.';

  @override
  String get addCoachForCoaches =>
      'Si tréner? Fjelia pre Mac ti dá tvoj kód trénera.';

  @override
  String get inviteCoachTitle => 'Tvoj tréner ešte nie je vo Fjelii?';

  @override
  String get inviteCoach => 'Pozvi trénera';

  @override
  String inviteCoachText(String link) {
    return 'Trénujem s Fjeliou a chcem, aby si ma v nej viedol. Pre mňa je zadarmo, Fjelia si z tvojho honorára nič neberie a moje tréningové dáta vidíš priamo. Takto to funguje: $link';
  }

  @override
  String coachingEndForget(String name) {
    return 'Požiadať aj $name o vymazanie mojich údajov';
  }

  @override
  String get bestPowerRide => 'Najlepší výkon, bicykel';

  @override
  String bestPowerYears(String year, String last) {
    return '$year oproti $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Kritický výkon $cp W · W′ $wPrime kJ tento rok';
  }

  @override
  String get addCoachOwnCode =>
      'To je tvoj vlastný kód trénera. Daj ho svojim športovcom.';

  @override
  String get btwopBleConnection => 'Priame pripojenie Bluetooth';

  @override
  String get btwopConnectionTitle =>
      'Bluetooth import pre náramky WHOOP (neoficiálny)';

  @override
  String get btwopBleIntro =>
      'Synchronizuj históriu senzorov priamo z náramku WHOOP. Nepotrebuješ účet WHOOP ani internet.';

  @override
  String get btwopPairingHint =>
      'Najprv odpoj aplikáciu WHOOP a ostatné zariadenia. Zapni režim párovania náramku a drž ho nablízku. Ak párovanie zlyhá, skontroluj povolenie Bluetooth a staré párovania v nastaveniach telefónu.';

  @override
  String btwopLastSync(String date) {
    return 'Posledná dokončená synchronizácia: $date';
  }

  @override
  String get btwopDeepData => 'Zapnúť ďalšie údaje WHOOP 5';

  @override
  String get btwopDeepDataHint =>
      'Pri ďalšej synchronizácii zapíše trvalé nastavenia senzorov do náramku. Vypnutie tejto možnosti nevráti predchádzajúce zmeny.';

  @override
  String get btwopSyncNow => 'Synchronizovať teraz';

  @override
  String get btwopScanning => 'Hľadá sa WHOOP…';

  @override
  String get btwopConnecting => 'Pripájanie a párovanie…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Ukladá sa história. Pakety: $frames; vzorky tepu: $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Prenos dokončený. Uložené pakety: $frames; vzorky tepu: $samples.';
  }

  @override
  String get btwopSyncError =>
      'Synchronizácia sa nedokončila. Skontroluj Bluetooth, nasaď si náramok, zatvor WHOOP a skús to znova. Uložené bloky zostanú; nepotvrdená história sa vyžiada znovu.';

  @override
  String btwopBattery(int percent) {
    return 'Batéria: $percent%';
  }

  @override
  String get btwopScan => 'Nájsť WHOOP';

  @override
  String get btwopDataLimits =>
      'Tep sa zobrazuje naživo a rozpoznaná história sa pridáva do grafu tepu. Všetky pakety vrátane intervalov RR a surových senzorov sa uchovávajú lokálne na neskoršie dekódovanie. Fázy spánku, SpO₂ a regenerácia sa ešte nepočítajú. Surová história zostáva v tomto zariadení.';

  @override
  String get btwopNoDevices =>
      'WHOOP sa nenašiel. Zapni režim párovania a skús to znova.';

  @override
  String get sleepReference => 'REFERENČNÝ SPÁNOK';

  @override
  String get sleepDeviceEstimate => 'ODHAD ZARIADENIA';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Automatické porovnanie z $nights predchádzajúcich nocí; nejde o nameranú osobnú potrebu spánku.';
  }

  @override
  String get sleepReferenceDefault =>
      'Referencia 8 h, kým je zaznamenaných menej ako 14 nocí.';

  @override
  String get sleepReferenceCaution =>
      'Dlhšia noc nedokazuje úplné zotavenie po opakovane krátkom spánku.';

  @override
  String get sleepOwnModel => 'Spánková orientácia Fjelia';

  @override
  String get sleepModelMissingTime =>
      'Chýba začiatok spánku; používa sa historická referencia.';

  @override
  String get sleepModelSparse =>
      'Príliš málo porovnateľnej histórie; používa sa referencia.';

  @override
  String get sleepModelIncomplete =>
      'História spánku a bdenia má medzery; používa sa historická referencia.';

  @override
  String get sleepModelAdjusted =>
      'Experimentálna úprava podľa histórie spánku a bdenia.';

  @override
  String sleepModelTime(String time) {
    return 'Porovnanie pre spánok začínajúci $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Rozsah modelu: $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Pokrytie spánku a bdenia za predchádzajúcich 24 h: $percent %.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Vhodné kalibračné noci: $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'Osobná kalibrácia je neúplná; model používa referenčný stav.';

  @override
  String get sleepModelSourceChanged =>
      'Zmena zdroja prerušila osobnú kalibráciu.';

  @override
  String get sleepModelLimited => 'Odhad dosiahol hranicu modelu.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short z $count zaznamenaných nocí za posledných 7 dní bolo pod referenciou.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Odhad zariadenia: $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Výskumný archív rámcov BLE Hilo a výsledkov krvného tlaku a pulzu od výrobcu. Jeden záznam môže zahŕňať mnoho rámcov. Výsledky zostávajú nepriradené až do výslovného prepojenia. Lokálny výpočet krvného tlaku zatiaľ nie je dostupný.';

  @override
  String get hiloArchiveExportJson => 'Exportovať celý archív (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'Exportovať tabuľku HEX / tlak / pulz (Markdown)';

  @override
  String get hiloArchiveImportJson =>
      'Importovať archív alebo poznámky k záznamom (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'Táto samostatná výskumná databáza nie je súčasťou bežnej zálohy ani synchronizácie zariadení. Úplný export JSON si ponechajte ako zálohu. Chyby ukladania sa zobrazia tu; synchronizácia Hilo pokračuje bez zmien.';

  @override
  String get chestStrapReminderTitle => 'Nasaď si hrudný pás';

  @override
  String get chestStrapReminderBody =>
      'Dnešný plán obsahuje tréning DFA α1. Použi hrudný pás na záznam RR intervalov; optické snímače na zápästí neposkytujú potrebné údaje.';

  @override
  String get hiloCalibrationTitle => 'Meranie tlaku (offline)';

  @override
  String get hiloMeasureNowTitle => 'Zmerať tlak';

  @override
  String get hiloMeasureNowSubtitle =>
      'Vyberte manžetu a nositeľné zariadenia; tri kolá s minútovým odstupom, zostáva v tomto telefóne';

  @override
  String get hiloMeasureReady => 'Pripravené na meranie.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Meranie $round z $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Ďalšie meranie o $seconds s. Seďte pokojne, ruka uvoľnená.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Priemer $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo je zaneprázdnené, asi synchronizuje. Nový pokus o $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Zariadenia';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Manžeta';

  @override
  String get hiloDeviceNotPaired => 'Nespárované';

  @override
  String get hiloDevicesRole =>
      'Pod zaznamenáva pulzovú vlnu, manžeta meria tlak. Spolu určujú úroveň offline odhadu.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod a manžeta spolu, uložené v tomto telefóne';

  @override
  String get hiloCalibrationRequired =>
      'Najprv spárujte pod a manžetu v Pripojeniach.';

  @override
  String get hiloCalibrationReady => 'Pripravené na kalibráciu';

  @override
  String get hiloCalibrationPreparing => 'Pripájanie podu a manžety…';

  @override
  String get hiloCalibrationQuality => 'Kontrola signálu podu…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Ďalšie meranie o $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Meranie $round z 3';
  }

  @override
  String get hiloCalibrationUploading =>
      'Odosielanie spárovaných meraní do Hilo…';

  @override
  String get hiloCalibrationSuccess => 'Hilo prijalo kalibráciu.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo vyžaduje ďalší krok. Otvor aplikáciu Hilo a pozri si pokyny.';

  @override
  String get hiloCalibrationStopped => 'Meranie zastavené.';

  @override
  String get hiloCalibrationUnavailable =>
      'Kalibrácia nie je v tejto verzii dostupná.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'Manžeta vrátila nepodporovaný formát merania. Kalibrujte pomocou aplikácie Hilo.';

  @override
  String get hiloCalibrationBusy =>
      'Už prebieha operácia Hilo. Počkajte na jej dokončenie.';

  @override
  String get hiloCalibrationSignal =>
      'Zistený pohyb alebo slabý signál. Skontrolujte nasadenie, nehýbte sa a skúste to znova.';

  @override
  String get hiloCalibrationError =>
      'Meranie sa nepodarilo. Skontrolujte Bluetooth a zariadenia a skúste to znova.';

  @override
  String get hiloResearchTitle => '24-hodinové meranie tlaku (offline)';

  @override
  String hiloResearchCount(int count) {
    return 'Uložené v tomto telefóne: $count';
  }

  @override
  String get hiloResearchMeasure => 'Merať teraz';

  @override
  String get hiloResearchSaved => 'Uložené v tomto telefóne.';

  @override
  String get hiloResearchSeries =>
      'Automaticky: meranie každú hodinu počas 24 hodín. Pokračuje aj pri zamknutej obrazovke alebo v inej aplikácii: počas behu Fjelia drží otvorenú približnú reláciu polohy (modrý indikátor; žiadna poloha sa nepoužíva). Maj telefón blízko podu a manžety, najlepšie na nabíjačke.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Meria každú hodinu do $time';
  }

  @override
  String get hiloResearchSeriesStart => 'Spustiť 24 h kalibráciu';

  @override
  String get hiloResearchSeriesStop => 'Zastaviť meranie';

  @override
  String hiloResearchNext(String time) {
    return 'Ďalšie meranie: $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done dobrých párov, pokrytých $blocks z 8 trojhodinových blokov';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod a manžeta každú hodinu počas 24 hodín, uložené v tomto telefóne';

  @override
  String hiloAutoNextIn(String time) {
    return 'Ďalšie meranie o $time';
  }

  @override
  String get hiloAutoOff => 'Nebeží. Spusti ho nižšie.';

  @override
  String hiloStepRecording(int seconds) {
    return 'Pod zaznamenáva váš pulz: zostáva $seconds s. Nehýbte sa.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'Meranie $round z 3 začne o $seconds s. Seďte pokojne, ruka uvoľnená.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'Meranie začne o $seconds s. Seďte pokojne, ruka uvoľnená.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'Manžeta sa nafukuje, kým pod meria: zostáva asi $seconds s. Nehýbte sa a nehovorte.';
  }

  @override
  String get hiloStepFinishing => 'Takmer hotovo: manžeta vypúšťa vzduch…';

  @override
  String get bluetoothDevicesTitle => 'Zariadenia Bluetooth';

  @override
  String get bpCuffLegend => 'Meranie manžetou';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meraní',
      many: '$count merania',
      few: '$count merania',
      one: '$count meranie',
    );
    return 'Manžeta $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'V zariadení';

  @override
  String get briefingSourceRules => 'Pravidlá Fjelie';

  @override
  String get sleepStagesNotMeasured =>
      'Toto zariadenie zaznamenáva, kedy spíš, nie fázy spánku.';

  @override
  String get hrvByDeviceTitle => 'HRV spánku podľa zariadenia';

  @override
  String get hrvByDeviceNote =>
      'Každé zariadenie meria HRV po svojom, preto sa každá čiara porovnáva len sama so sebou. Hodnota náramku je odhadnutá z pulzu na zápästí.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nocí',
      many: '$count noci',
      few: '$count noci',
      one: '1 noc',
    );
    return '$_temp0';
  }

  @override
  String get bpOfflineLegend => 'Offline odhad';

  @override
  String bpOfflineAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záznamov',
      few: '$count záznamy',
      one: '$count záznam',
    );
    return 'Offline $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get bpHiloReferenceLegend => 'Hilo (referencia)';

  @override
  String bpHiloReferenceAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meraní',
      many: '$count merania',
      few: '$count merania',
      one: '$count meranie',
    );
    return 'Hilo $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get recCameraSpeed => 'Rýchlosť z kamery iPhonu';

  @override
  String get recCameraSpeedHelp =>
      'Experimentálne: telefón na konzole, kamera na pás. Ťuknutím vyberte, kde sa meria.';

  @override
  String get recCameraMeasuring => 'Kamera meria';

  @override
  String get recCameraFinding => 'Kamera: hľadá pás';

  @override
  String get recCameraLost => 'Kamera: pás nie je v zábere';

  @override
  String get offlineBpCalibrationTitle => 'Offline kalibrácia';

  @override
  String get offlineBpCalibrate => 'Kalibrovať';

  @override
  String get offlineBpCheckPushTitle => 'Kontrola tlaku';

  @override
  String get offlineBpCheckPushBody =>
      'Zmeraj raz manžetou a podom na kontrolu offline kalibrácie.';

  @override
  String get offlineBpCalibratePushTitle => 'Offline kalibrácia vypršala';

  @override
  String get offlineBpCalibratePushBody =>
      'Tri merania manžetou a podom alebo 24 h meranie kalibrujú znova.';

  @override
  String get bpNotWornLegend => 'Nenosené';

  @override
  String get bpNoPulseLegend => 'Nosené, bez pulzu';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % nižší v noci';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'Minule ($date): $result';
  }

  @override
  String get strengthRestOverTitle => 'Prestávka skončila';

  @override
  String strengthRestOverBody(String next) {
    return 'Ďalej: $next';
  }

  @override
  String get strengthRestNotify => 'Upozorni ma na koniec prestávky';

  @override
  String strengthRestTarget(String time) {
    return 'Cieľ $time';
  }

  @override
  String get strengthRestLess => 'O 15 s menej';

  @override
  String get strengthRestMore => 'O 15 s viac';

  @override
  String strengthRecordNew(String records) {
    return 'Nový osobný rekord: $records';
  }

  @override
  String get strengthRecordHeaviest => 'najťažšia váha';

  @override
  String get strengthRecordOneRm => 'najlepšie odhadované 1RM';

  @override
  String get strengthRecordVolume => 'najväčší objem série';

  @override
  String strengthRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osobných rekordov',
      few: '$count osobné rekordy',
      one: '1 osobný rekord',
    );
    return '$_temp0';
  }

  @override
  String get zwiftExport => 'Exportovať pre Zwift, Incyclist, MyWhoosh (.zwo)';

  @override
  String get zwiftExportNote =>
      'Súbor pre aplikáciu trenažéra; výkon ako podiel tvojho FTP.';

  @override
  String get ecgZoomIn => 'Priblížiť';

  @override
  String get ecgZoomOut => 'Oddialiť';

  @override
  String get courseWeatherTitle => 'Počasie na trati';

  @override
  String get courseWeatherNone =>
      'Predpoveď na deň pretekov ešte nie je: príde asi dva týždne vopred.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'protivietor $kmh km/h';
  }

  @override
  String courseWeatherTailwind(int kmh) {
    return 'zadný vietor $kmh km/h';
  }

  @override
  String courseWeatherCrosswind(int kmh) {
    return 'bočný vietor $kmh km/h';
  }

  @override
  String get courseWeatherDark => 'tma';

  @override
  String get bpNow => 'teraz';

  @override
  String get bpTileRange => 'Rozsah';

  @override
  String get bpTileNight => 'Noc';

  @override
  String get bpSourceOffline => 'offline';

  @override
  String bpPulse(int bpm) {
    return 'pulz $bpm';
  }

  @override
  String get garminPushActive => 'Upozornenia na aktivity zapnuté';

  @override
  String garminPushLastActivity(String when) {
    return 'posledná aktivita prijatá $when';
  }

  @override
  String get garminPushSettingUp => 'Upozornenia na aktivity: nastavujú sa…';

  @override
  String get garminPushWaiting =>
      'Upozornenia na aktivity: čaká sa na ďalšiu synchronizáciu s Garminom';

  @override
  String get garminPushNeedsPro => 'Upozornenia na aktivity vyžadujú FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Upozornenia na aktivity: server odmietol ($code), skúsi sa znova';
  }

  @override
  String get garminPushNoLogin =>
      'Upozornenia na aktivity: chýba prihlásenie do Garminu, prihlás sa znova';

  @override
  String get garminPushOtherAccount =>
      'Upozornenia na aktivity: iný účet Garmin, nastavuje sa znova';

  @override
  String get garminPushUnsupported =>
      'Upozornenia na aktivity: v tejto verzii nie sú dostupné';

  @override
  String get livePublish => 'Zverejniť aktivitu naživo';

  @override
  String get livePublishHelp =>
      'Vypnuté: nič sa neodosiela. Zapnuté: ostatní vás sledujú na mape na races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Vaša poloha a trasa sa odosielajú každých 300 m, najmenej každých 5 minút, a hneď pri štarte, prestávke a v cieli. Bez pripojenia čakajú v telefóne. Tep a iné zdravotné údaje sa nikdy neodosielajú.';

  @override
  String get liveTitle => 'Aktivita naživo';

  @override
  String get liveRaceToday => 'Dnešné preteky';

  @override
  String get liveWithRoute => 's trasou';

  @override
  String get liveOwnActivity => 'Vlastná aktivita';

  @override
  String get liveName => 'Názov aktivity';

  @override
  String get liveDescription => 'Popis (voliteľné)';

  @override
  String get livePlannedKm => 'Plánovaná vzdialenosť v km (voliteľné)';

  @override
  String get liveExpectedFinish => 'Očakávaný cieľ (voliteľné)';

  @override
  String get liveAddGpx => 'Pridať trasu GPX (voliteľné)';

  @override
  String liveGpxAdded(String km) {
    return 'Trasa: $km km';
  }

  @override
  String get liveGpxUnreadable => 'Tento súbor neobsahuje trasu.';

  @override
  String get liveVisibility => 'Kto ju vidí';

  @override
  String get liveVisibilityPublic => 'Verejná';

  @override
  String get liveVisibilityUnlisted => 'Len s odkazom';

  @override
  String get liveVisibilityPrivate => 'Súkromná';

  @override
  String get liveVisibilityPublicHelp =>
      'Cez odkaz, na stránkach pretekov a v zozname pretekov naživo';

  @override
  String get liveVisibilityUnlistedHelp => 'Len tí, ktorí majú odkaz';

  @override
  String get liveVisibilityPrivateHelp => 'Len vy; odkaz nič neukáže';

  @override
  String get liveStart => 'Zverejniť';

  @override
  String get liveConsentTitle => 'Zverejniť vašu polohu?';

  @override
  String get liveConsentBody =>
      'Počas záznamu Fjelia odosiela vašu polohu a trasu na races.fjelia.com spolu so zobrazovaným menom a fotkou. Tep a iné zdravotné údaje sa nikdy neodosielajú. Vy rozhodujete, kto ju vidí, a kedykoľvek ju môžete zastaviť, skryť alebo vymazať. Účet nie je potrebný.';

  @override
  String get liveConsentAgree => 'Súhlasím';

  @override
  String get liveDisplayName => 'Zobrazované meno';

  @override
  String get liveStatusWaiting => 'Začne so záznamom';

  @override
  String get liveStatusSending => 'Odosiela sa…';

  @override
  String liveStatusSynced(String time) {
    return 'Odoslané $time';
  }

  @override
  String liveNextSync(String time) {
    return 'ďalšie okolo $time';
  }

  @override
  String get liveStatusOffline =>
      'Bez pripojenia. Uložené v telefóne a odošle sa neskôr.';

  @override
  String liveStatusFailed(String error) {
    return 'Neodoslané: $error';
  }

  @override
  String get liveShare => 'Zdieľať odkaz';

  @override
  String get liveStop => 'Ukončiť zverejňovanie';

  @override
  String get liveStopConfirm =>
      'Stránka okamžite zmizne pre všetkých. Váš záznam pokračuje.';

  @override
  String get liveProfileTitle => 'Profil sledovania naživo';

  @override
  String get liveAvatarChoose => 'Vybrať fotku';

  @override
  String get liveAvatarRemove => 'Odstrániť fotku';

  @override
  String get liveAvatarHelp =>
      'Bez fotky sa zobrazia vaše iniciály. Fotky sa zmenšia a stratia údaje o polohe a fotoaparáte.';

  @override
  String get liveTrackColor => 'Farba trasy';

  @override
  String get liveColorAuto => 'Automaticky';

  @override
  String get liveDefaults => 'Predvolené';

  @override
  String get liveDefaultOn => 'Predvolene zverejňovať';

  @override
  String get liveDefaultOnHelp =>
      'Prepínač je zapnutý, keď začnete záznam vonku.';

  @override
  String get liveDefaultVisibility => 'Viditeľnosť';

  @override
  String get livePrivacy => 'Súkromie';

  @override
  String get liveHideEnds => 'Skryť štart a cieľ';

  @override
  String get liveHideEndsOff => 'Zobrazené';

  @override
  String liveMetres(int m) {
    return '$m m';
  }

  @override
  String get liveRetention => 'Uchovávať aktivity';

  @override
  String liveRetainDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní',
      few: '$days dni',
      one: '1 deň',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Kým ich nevymažem';

  @override
  String get liveZones => 'Zóny súkromia';

  @override
  String get liveZonesHelp => 'Nič vo vnútri zóny sa nikdy neodošle.';

  @override
  String get liveZoneAddHere => 'Pridať zónu okolo mojej polohy';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m okolo $place';
  }

  @override
  String get liveNoLocation => 'Vaša poloha nie je k dispozícii.';

  @override
  String get liveOpenList => 'Otvoriť preteky naživo';

  @override
  String get liveDeleteAll => 'Vymazať všetky údaje naživo';

  @override
  String get liveDeleteAllConfirm =>
      'Vymazať z races.fjelia.com váš profil naživo, fotku a všetky zverejnené aktivity a trasy?';

  @override
  String get liveDeleted => 'Vymazané';

  @override
  String get liveProfileNote =>
      'Účet Fjelia nie je potrebný. Profil na races.fjelia.com vznikne pri prvom zverejnení; zmeniť alebo vymazať ho môže len tento telefón.';

  @override
  String get proBenefitLive =>
      'Sledovanie naživo: ostatní sledujú vaše preteky na mape';

  @override
  String get liveProTeaser =>
      'S FjeliaPro ostatní sledujú vaše preteky alebo jazdu naživo na mape na races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Vymazať históriu na náramku';

  @override
  String get btwopClearStrapHint =>
      'Pre použitý náramok: Fjelia raz načíta uloženú históriu a potvrdí ju bez uloženia, takže ju náramok vymaže. Majte náramok nablízku, kým to neskončí.';

  @override
  String get btwopClearStrapConfirm =>
      'Vymazať históriu na náramku? Nedá sa obnoviť.';

  @override
  String get btwopClearOnPair =>
      'Pri párovaní zahodiť predchádzajúcu históriu náramku';

  @override
  String btwopClearComplete(int frames) {
    return 'História na náramku vymazaná; zahodených $frames dátových paketov.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'História na náramku sa maže; nič sa neukladá. Zahodené dátové pakety: $frames.';
  }

  @override
  String get btwopDeleteOlder =>
      'Vymazať staršie údaje náramku v tomto telefóne…';

  @override
  String get btwopDeleteOlderHint =>
      'Pre údaje, ktoré priniesol použitý náramok: odstráni jeho tep pred týmto časom z vašich grafov a jeho surovú históriu v tomto telefóne. Údaje iných zariadení zostanú.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return 'Vymazať údaje náramku pred $time?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Vymazané: $count hodnôt tepu.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (výskum)';

  @override
  String get bpBtwopUncheckedShow => 'Zobraziť neoverený odhad';

  @override
  String get bpBtwopUncheckedNote =>
      'Len výskum: neukladá sa, nie je v súhrne ani stave, neposiela sa do Macu.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (neoverené)';

  @override
  String get rhrByDeviceTitle =>
      'Pokojová tepová frekvencia spánku podľa zariadenia';

  @override
  String get rhrByDeviceNote =>
      'Každé zariadenie meria pokojovú tepovú frekvenciu po svojom, takže každá čiara sa porovnáva len sama so sebou.';

  @override
  String get noRhrReadingsInThis =>
      'Žiadna pokojová tepová frekvencia v tomto období';

  @override
  String get btwopWhoopWarnTitle =>
      'Používatelia WHOOP: nepripájajte sa znova k aplikácii WHOOP';

  @override
  String get btwopWhoopWarnBody =>
      'Ak používate OpenStrap alebo inú open-source aplikáciu, alebo by ste na ňu mohli neskôr prejsť, nepripájajte náramok znova k oficiálnej aplikácii WHOOP. Môže automaticky inštalovať aktualizácie firmvéru. Odinštalujte alebo vypnite aplikáciu WHOOP, aby váš náramok neaktualizovala.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Správy o firmvéri WHOOP 5.0 / MG 50.43.1.0 a 50.43.2.0 opisujú zablokovaný prístup k údajom. Bluetooth sa stále dokáže pripojiť. OpenStrap nedokáže vydať token členstva podpísaný WHOOP, ktorý odomyká dotknuté náramky. Na riešení sa pracuje, ale zatiaľ žiadne nie je.';

  @override
  String get otherCuffMeasureNow => 'Teraz merajte svojou manžetou';

  @override
  String get otherCuffEnter => 'Zadajte hodnotu manžety';

  @override
  String get otherCuffSave => 'Uložiť hodnotu';

  @override
  String get otherCuffOptical => 'Optické dáta (spotrebúva batériu)';

  @override
  String get bpMeasureCuff => 'Manžeta';

  @override
  String get bpMeasureCuffHilo => 'Manžeta Hilo';

  @override
  String get bpMeasureCuffOther => 'Iná (zadaj hodnotu)';

  @override
  String get bpMeasureAlong => 'Merajú súčasne';

  @override
  String get bpMeasureCuffNone => 'Žiadna';

  @override
  String bpMeasureWith(String device) {
    return 'Teraz merajte zariadením $device';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Získať hodnotu z $device';
  }

  @override
  String get bpMeasureFetchNone =>
      'Na zariadení ešte nie je nová hodnota. Zmerajte a skúste znova.';

  @override
  String get bpBtwopTitle => 'Kalibrácia WHOOP';

  @override
  String get bpBtwopWaiting => 'Čaká sa na dáta z náramku…';

  @override
  String get bpBtwopDone =>
      'Skalibrované a overené: zobrazuje sa tlak z náramku.';

  @override
  String get bpBtwopFlat =>
      'Skalibrované, ale odhad sa zatiaľ nemení. Pomôžu merania v iné dni.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ešte $count meraní s manžetou a pásom, každé v iný deň',
      many: 'Ešte $count merania s manžetou a pásom, každé v iný deň',
      few: 'Ešte $count merania s manžetou a pásom, každé v iný deň',
      one: 'Ešte 1 meranie s manžetou a pásom, v deň, ktorý ešte nebol meraný',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Páry Hilo: $have z $need. Vznikajú samy, keď pod a náramok merajú súčasne.';
  }

  @override
  String get bpBtwop247 => 'WHOOP nepretržite';

  @override
  String get bpBtwop247Hint =>
      'Cez deň každých 30 min, v noci každých 60 min, vždy 2 min; spárovaný pod Hilo meria súčasne.';

  @override
  String bpBtwop247Next(String time) {
    return 'Zapnuté: ďalšie okno o $time';
  }

  @override
  String get bpBtwopPreparing => 'Zapínajú sa optické dáta náramku…';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'V priemere $estimate mmHg vedľa v $count kontrolách; samotný priemer manžety: $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Overené, ale zatiaľ nie bližšie k manžete než jej samotný priemer, preto sa nezobrazuje. Pomôžu ďalšie merania.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get hrPickerNoSignal => 'Žiadny pulz';

  @override
  String get hrPickerEcgNote => 'EKG potrebuje H10: iné zariadenie EKG vypne.';

  @override
  String get backupMediaTitle => 'Zahrnúť fotky a videá?';

  @override
  String backupMediaMessage(String size) {
    return 'Tvoje fotky a videá zaberajú $size. Bez nich je záloha oveľa menšia. Obnovené na tomto telefóne zostanú; na novom telefóne chýbajú.';
  }

  @override
  String get backupWithMedia => 'S fotkami a videami';

  @override
  String get backupWithoutMedia => 'Bez fotiek a videí';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years rokov mladší ako tvoj vek';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years rokov nad tvojím vekom';
  }

  @override
  String get bioAgeSameAsAge => 'Ako tvoj vek';

  @override
  String bioAgeRange(String low, String high) {
    return 'Rozpätie $low–$high rokov';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change rokov za 4 týždne';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Kondičný vek z VO₂max: $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return 'o $years roka menej';
  }

  @override
  String bioAgeOlderShort(String years) {
    return 'o $years roka viac';
  }

  @override
  String get calendarAge => 'Kalendárny vek';

  @override
  String get ageYearsUnit => 'rokov';

  @override
  String proposalMoveLine(String title, String day) {
    return '$title → $day';
  }

  @override
  String proposalSwapInLine(String title) {
    return 'Dnes namiesto toho: $title';
  }

  @override
  String get revisionMoved => 'Presunuté';

  @override
  String get bpCuffShort => 'Manžeta';

  @override
  String loadWeekN(String week) {
    return 'Týždeň $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Týždeň $week, deň $day zo 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where: zatiaľ žiadna zaznamenaná aktivita.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where: $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount zatiaľ';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where: $amount, približne ako v tie isté dni minulého týždňa.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where: $amount, približne ako v predchádzajúcom týždni.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where: $amount, o $percent viac ako v tie isté dni minulého týždňa.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, o $percent viac ako v predchádzajúcom týždni.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where: $amount, o $percent menej ako v tie isté dni minulého týždňa.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, o $percent menej ako v predchádzajúcom týždni.';
  }

  @override
  String get loadPoints => 'b.';

  @override
  String loadRemainingToMax(String amount) {
    return 'ešte $amount do odporúčaného maxima';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount nad odporúčaným maximom';
  }

  @override
  String get loadLimitLegend => '10 % limit';

  @override
  String get loadThisWeekSoFar => 'tento týždeň (zatiaľ)';

  @override
  String get loadSelectedWeek => 'vybraný týždeň';

  @override
  String get loadSoFarParen => '(zatiaľ)';

  @override
  String get a11yRising => 'stúpa';

  @override
  String get a11yFalling => 'klesá';

  @override
  String get a11ySteady => 'stabilné';

  @override
  String get a11yOpenDetails => 'Otvorí podrobnosti';

  @override
  String get briefingLocal => 'Lokálne';

  @override
  String get briefingLocalHint =>
      'Na tomto zariadení: nič neopustí telefón, žiadne tokeny.';

  @override
  String get briefingCloud => 'Cloud';

  @override
  String get briefingCloudHint =>
      'Píše ho Fjelia AI (model Pro s FjeliaPro). Posiela sa pripravenosť, plán a prehľad zdravia; ak neodpovie, píše zariadenie.';

  @override
  String get workoutsToWatch => 'Tréningy do hodiniek';

  @override
  String get workoutAutoSend => 'Posielať plán automaticky';

  @override
  String workoutAutoSendHint(String names) {
    return 'Nové a synchronizované tréningy idú samy do $names. Vypnuté: tréning pošleš, keď chceš; ten, ktorý už je v hodinkách, sa pri zmenách stále aktualizuje.';
  }

  @override
  String get workoutSendWeek => 'Poslať teraz najbližších 7 dní';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poslaných $count tréningov',
      few: 'Poslané $count tréningy',
      one: 'Poslaný 1 tréning',
      zero: 'Nič nové na poslanie',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'Teplota pokožky, pokojová tepová frekvencia a dychová frekvencia stúpli súčasne.';

  @override
  String get blOne => 'Jedna hodnota je mimo tvojho normálneho rozsahu.';

  @override
  String get blOneClearly =>
      'Jedna hodnota je výrazne mimo tvojho normálneho rozsahu.';

  @override
  String get blTwo => 'Dve hodnoty sú mimo tvojho normálneho rozsahu.';

  @override
  String get blTwoClearly =>
      'Dve hodnoty sú výrazne mimo tvojho normálneho rozsahu.';

  @override
  String get blCombination => 'Dve hodnoty sa súčasne mierne odchyľujú.';

  @override
  String get blTrend =>
      'Jedna hodnota sa už týždeň vzďaľuje od tvojho normálneho rozsahu.';

  @override
  String get blTrendTwo =>
      'Dve hodnoty sa už týždeň vzďaľujú od tvojho normálneho rozsahu.';

  @override
  String get blMissed => 'Dnešný plánovaný tréning sa neuskutočnil.';

  @override
  String get blHarder => 'Dnes to bolo výrazne náročnejšie, než bolo v pláne.';

  @override
  String blMarkerRange(
    String marker,
    String value,
    String unit,
    String low,
    String high,
  ) {
    return '$marker $value $unit (normál $low–$high)';
  }

  @override
  String blMarkerUsual(String marker, String value, String unit, String usual) {
    return '$marker $value $unit (zvyčajne $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker 7-dňový priemer $value $unit (zvyčajne $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Plánované: $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Hotové: $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'Dnes: $sessions';
  }

  @override
  String get blTodayRest => 'Dnes: deň voľna podľa plánu';

  @override
  String get blTodayNothing => 'Dnes: už nič naplánované';

  @override
  String blTodayAway(String kind) {
    return 'Dnes: $kind, bez tréningu';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'Dnes: $done namiesto $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'Dnes: $sessions hotové';
  }

  @override
  String blTomorrow(String sessions) {
    return 'Zajtra: $sessions';
  }

  @override
  String get blTomorrowRest => 'Zajtra: deň voľna';

  @override
  String get blTomorrowNothing => 'Zajtra: nič naplánované';

  @override
  String blTomorrowAway(String kind) {
    return 'Zajtra: $kind, bez tréningu';
  }

  @override
  String get blHrv => 'HRV';

  @override
  String get blRhr => 'Pokojová tepová frekvencia';

  @override
  String get blSleep => 'Spánok';

  @override
  String get blResp => 'Dychová frekvencia';

  @override
  String get blSkinTemp => 'Teplota pokožky';

  @override
  String get blSpo2 => 'Kyslík v krvi';

  @override
  String get blStress => 'Včerajší stres';

  @override
  String get blSystolic => 'Krvný tlak';

  @override
  String get blTipIllness =>
      'Dobre si oddýchni, dostatočne pi a sleduj bolesť hrdla alebo horúčku.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Dnes večer choď spať asi o $minutes min skôr.';
  }

  @override
  String get blTipRefuel =>
      'V najbližších hodinách jedz sacharidy a bielkoviny.';

  @override
  String get blTipNoCatchUp => 'Tréning netreba nahrádzať.';

  @override
  String get blTipSleepRoutine => 'Choď spať v obvyklom čase.';

  @override
  String get blTipListenToBody => 'Dnes si všímaj, ako sa cítiš.';

  @override
  String get blTipCalmDay =>
      'Naplánuj si dnes prestávky a dostatočne jedz a pi.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/h v priemere';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace v priemere';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace v priemere, $flat po rovine';
  }

  @override
  String txExample(String value) {
    return 'napr. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'napr. $value (nepovinné)';
  }

  @override
  String get txGoalATime => 'Čas';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return 'Aktivity: $activities · plánované jednotky: $sessions · naplánované tréningy: $workouts';
  }

  @override
  String get txSingleSession => '1 — Jedna jednotka';

  @override
  String get txDoubleDay => '2 — Dvojitý deň možný';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Vašich posledných 12 týždňov: v priemere $average h, najnabitejší týždeň $peak h.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours h je výrazne viac; plán vychádza z toho, čo robíte, a zostane pod touto hodnotou.';
  }

  @override
  String get txGenerating => 'Vytvárajú sa tréningy…';

  @override
  String get txRebuildSchedule =>
      'Nahradiť budúce tréningy a zostaviť ich nanovo podľa vášho aktuálneho rozvrhu?';

  @override
  String txRebuildGoal(String goal) {
    return 'Nahradiť budúce tréningy a zostaviť ich nanovo s cieľom $goal podľa vášho aktuálneho rozvrhu?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return 'Nahradiť budúce tréningy a zostaviť ich nanovo s cieľom $goal a vašimi ďalšími cieľmi ($count) podľa vášho aktuálneho rozvrhu?';
  }

  @override
  String get txRecoveryEasy => 'Regenerácia / Voľne';

  @override
  String get txDeleteChatQ => 'Odstrániť čet?';

  @override
  String get txDeleteChatBody =>
      'Tento čet a jeho správy sa odstránia iba v tomto zariadení.';

  @override
  String get txDeleteChat => 'Odstrániť čet';

  @override
  String get txArchiveChat => 'Archivovať čet';

  @override
  String get txRestoreChat => 'Obnoviť čet';

  @override
  String get txArchive => 'Archív';

  @override
  String txGoalFaster(String percent) {
    return 'cieľ o $percent % rýchlejší';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day patrí podujatiu $event. Vyberte iný deň.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day je vo vašom pláne deň voľna.';
  }

  @override
  String txDayHas(String day, int count) {
    return '$day: už naplánované jednotky: $count.';
  }

  @override
  String get txStepOnScale =>
      'Postavte sa na váhu RENPHO a zostaňte stáť, kým sa nezobrazí hodnota.';

  @override
  String get txBpRange => 'Krvný tlak: minimum, maximum a priemer';

  @override
  String get txDailyLoad => 'Denná záťaž';

  @override
  String get txWeekHours => 'Hodiny tento týždeň';

  @override
  String get txPrevWeekHours => 'Hodiny minulý týždeň';

  @override
  String get txWeekKm => 'Vzdialenosť tento týždeň (km)';

  @override
  String get txPrevWeekKm => 'Vzdialenosť minulý týždeň (km)';

  @override
  String get txActiveRecovery => 'Aktívna regenerácia';

  @override
  String txHistorySince(String date) {
    return 'História od $date';
  }

  @override
  String get txBuildingBaseline => 'základ sa ešte tvorí';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'Moja tréningová záťaž je tento týždeň $current bodov$change, minulý týždeň bola $previous. $question a ktoré jednotky to spôsobili?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent % oproti rovnakému bodu minulého týždňa';
  }

  @override
  String get tx5MinMax => '5 minút naplno';

  @override
  String get tx5MinTitle => '5-MIN MAXIMÁLNY TEST — TEMPO VO2MAX';

  @override
  String get txLowDrift =>
      'Nízky drift znamená, že toto rovnomerné úsilie je na vašom aeróbnom prahu alebo pod ním.';

  @override
  String get txLt2Pace => 'Tempo LT2';

  @override
  String txDaysAvg(String days) {
    return '$days-dňový priemer';
  }

  @override
  String txWholeNumber(String what) {
    return '$what: zadajte celé číslo.';
  }

  @override
  String get txRecent => 'Nedávne';

  @override
  String get txTrendAfterTwo =>
      'Trend sa zobrazí po dvoch zaznamenaných jednotkách s týmto cvikom, náradím a typom záťaže.';

  @override
  String txSetsCompleted(int count) {
    return 'dokončené série: $count';
  }

  @override
  String txTopLoad(String load) {
    return 'najviac $load';
  }

  @override
  String txWarmups(String count) {
    return '$count na rozcvičenie';
  }

  @override
  String get txDetailsUnaffected => 'Údajov o tréningu vyššie sa to netýka.';

  @override
  String get txActivityUnaffected => 'Samotnej aktivity sa to netýka.';

  @override
  String txReps(String reps) {
    return '$reps opak.';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps opak. známych (neznáme série: $count)';
  }

  @override
  String txTimedWork(String time) {
    return '$time cvičenia na čas';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Priemerný odpočinok $time (zaznamenané: $count)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Porovnané s „$plan“, vybrané po tréningu.';
  }

  @override
  String get txASavedWorkout => 'uloženým tréningom';

  @override
  String get txAdded => 'Pridané';

  @override
  String txPlanSummary(String exercises, String sets) {
    return 'Cviky: $exercises · pracovné série: $sets';
  }

  @override
  String txSetsOpen(int count) {
    return 'Nezaznamenané série: $count. Zostanú tak; ukončením sa neoznačia ako dokončené.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return 'Zaznamenané série: $done z $total';
  }

  @override
  String txTarget(String value) {
    return 'cieľ $value';
  }

  @override
  String txPerSide(String reps) {
    return '$reps/strana';
  }

  @override
  String txEach(String load) {
    return 'po $load';
  }

  @override
  String txBetweenExercises(String time) {
    return '$time medzi cvikmi';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time medzi kolami';
  }

  @override
  String txRounds(int count) {
    return 'kolá: $count';
  }

  @override
  String txLastTime(String result) {
    return 'Naposledy: $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'staršie ako $weeks týždňov';
  }

  @override
  String get txSignInCoros =>
      'Prihláste sa účtom Coros a synchronizujte nočnú HRV, pokojový pulz, VO₂max a fázy spánku.';

  @override
  String get txPairHiloIntro =>
      'Pripojte náramok Hilo / Aktiia cez Bluetooth a synchronizujte surové údaje o tlaku priamo z podu.';

  @override
  String get txPairH10Intro =>
      'Hrudným pásom Polar H10 zmeriate HRV pred tréningom a po ňom, popri nočnej HRV.';

  @override
  String get txPairRenphoIntro =>
      'Pripojte váhu RENPHO cez Bluetooth a získajte hmotnosť a zloženie tela priamo z váhy.';

  @override
  String get txSignInGarmin =>
      'Prihláste sa účtom Garmin Connect a importujte HRV, spánok a aktivity.';

  @override
  String get txGarminMfa =>
      'Garmin vyžaduje dvojfaktorové overenie. Kód nájdete v aplikácii Garmin Connect alebo v e-maile.';

  @override
  String get txSignInSuunto =>
      'Prihláste sa účtom Suunto a synchronizujte spánok, regeneráciu, HRV a aktivity.';

  @override
  String get txSignInHealth =>
      'Pripojte Apple Zdravie a automaticky synchronizujte spánok, pulz, HRV, kroky a SpO₂.';

  @override
  String get txSignInPolar =>
      'Prihláste sa účtom Polar Flow a synchronizujte fázy spánku, nočnú HRV, pokojový pulz a tréningy.';

  @override
  String get txSignInRenpho =>
      'Prihláste sa účtom Renpho a importujte hmotnosť a zloženie tela.';

  @override
  String get txSignInHilo =>
      'Prihláste sa účtom Hilo a importujte priebežné údaje o krvnom tlaku.';

  @override
  String get txSleepStages => 'Fázy spánku';

  @override
  String get txSleepStagesList => 'Hlboký, REM, ľahký, bdenie';

  @override
  String get txDailySteps => 'Počet krokov za deň';

  @override
  String get txSpo2Breathing => 'SpO₂ a dýchanie';

  @override
  String get txSpo2BreathingSub => 'Kyslík v krvi a frekvencia dýchania';

  @override
  String get txBodyTemp => 'Telesná teplota';

  @override
  String get txSkinTempDelta => 'Nočná odchýlka teploty kože';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · vlhkosť $humidity % · vietor $wind km/h. $surface · stúpanie $ascent m · nadmorská výška $altitude m.';
  }

  @override
  String get txGCarbs => 'g sacharidov';

  @override
  String get txMgSodium => 'mg sodíka';

  @override
  String get txMgCaffeine => 'mg kofeínu';

  @override
  String get txGProtein => 'g bielkovín';

  @override
  String get txAllPhases => 'Všetky fázy';

  @override
  String txSavedPlan(String rate) {
    return 'uložený plán $rate g/h';
  }

  @override
  String get txEditLabelValues => 'zadajte hodnoty z etikety';

  @override
  String get txGelCarbs => 'Sacharidy vo vašom géli, g / porcia';

  @override
  String get txBottleSize => 'Objem fľaše, ml';

  @override
  String get txDrinkCarbs => 'Sacharidy v nápoji, g / plná fľaša (0 pre vodu)';

  @override
  String get txSweatRate => 'Nameraný pot, ml/h za porovnateľných podmienok';

  @override
  String get txSweatSodium => 'Nameraný sodík v pote, mg/l';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes minút po skončení tréningu';
  }

  @override
  String get txHideDetails => 'Skryť podrobnosti';

  @override
  String get txDetails => 'Podrobnosti';

  @override
  String txAssociation(String how) {
    return 'Priradenie: $how';
  }

  @override
  String get txAssocAuto => 'nájdené automaticky';

  @override
  String get txAssocByYou => 'nastavené vami';

  @override
  String get txAssocOneSide => 'iba jedno meranie';

  @override
  String get txAssocUnclear => 'nejasné (prekrývajúce sa tréningy)';

  @override
  String get txAssocNone => 'žiadne';

  @override
  String get txNotAssigned => 'nepriradené';

  @override
  String txTimeAfter(String time) {
    return '+$time po';
  }

  @override
  String get txFromPlanSession => 'z vašej plánovanej jednotky';

  @override
  String get tx14Days => '14 DNÍ';

  @override
  String txReadingsAdded(int count) {
    return 'Pridané merania: $count';
  }

  @override
  String txWrittenToHealth(String count) {
    return 'zapísané do Apple Zdravie: $count';
  }

  @override
  String txReadingsRange(int count, String from, String to) {
    return 'Merania: $count, $from až $to';
  }

  @override
  String txNewStored(String added, String stored) {
    return 'nové: $added, už uložené: $stored';
  }

  @override
  String txSkippedImplausible(String count) {
    return 'vynechané: $count (nepravdepodobné)';
  }

  @override
  String get txWeekView => 'Týždenné zobrazenie';

  @override
  String get txListView => 'Zobrazenie zoznamu';

  @override
  String txSamples(String count) {
    return '$count vzoriek';
  }

  @override
  String get recAutoLap => 'Automatické kolá';

  @override
  String recAutoLapHelp(String km) {
    return 'Nové kolo každých $km km. Zmeníte ťuknutím.';
  }

  @override
  String get recAutoLapOff => 'Nové kolo po pevnej vzdialenosti.';

  @override
  String get recSpoken => 'Hlasové hlásenia';

  @override
  String get recSpokenRun =>
      'Čas, tempo a pulz po každom kilometri, aj so zamknutým telefónom.';

  @override
  String get recSpokenRide =>
      'Čas, rýchlosť a pulz každých 5 km, aj so zamknutým telefónom.';

  @override
  String sayKilometres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kilometrov',
      few: '$count kilometre',
      one: '1 kilometer',
    );
    return '$_temp0';
  }

  @override
  String sayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hodín',
      few: '$count hodiny',
      one: '1 hodina',
    );
    return '$_temp0';
  }

  @override
  String sayMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minút',
      few: '$count minúty',
      one: '1 minúta',
    );
    return '$_temp0';
  }

  @override
  String saySeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekúnd',
      few: '$count sekundy',
      one: '1 sekunda',
    );
    return '$_temp0';
  }

  @override
  String sayTime(String time) {
    return 'Čas: $time';
  }

  @override
  String sayLastKilometre(String time) {
    return 'Posledný kilometer: $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return 'Posledných $km kilometrov: $speed kilometra za hodinu';
  }

  @override
  String sayHeartRate(String bpm) {
    return 'Pulz: $bpm';
  }

  @override
  String sayMetres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metrov',
      few: '$count metre',
      one: '1 meter',
    );
    return '$_temp0';
  }

  @override
  String sayHeartRateRange(String low, String high) {
    return 'Tep $low až $high';
  }

  @override
  String sayWattRange(String low, String high) {
    return '$low až $high wattov';
  }

  @override
  String sayPaceRange(String low, String high) {
    return 'Tempo od $low do $high';
  }

  @override
  String sayZone(String zone) {
    return 'Zóna $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'O $seconds sekúnd: $step';
  }

  @override
  String get recSpokenPlan => 'Každý krok s cieľom a každý kilometer.';

  @override
  String get recPlanWithout => 'Zaznamenať bez plánu';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Cvik $exercise z $total';
  }

  @override
  String gymGoal(String target) {
    return 'Cieľ: $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Začať sériu $set';
  }

  @override
  String gymSetDone(String set) {
    return 'Séria $set hotová';
  }

  @override
  String gymWhatDone(String set) {
    return 'Séria $set: Čo ste zvládli?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Vynechať sériu $set';
  }

  @override
  String get gymClockWaits => 'Čas začne bežať prvou sériou';

  @override
  String get gymCorrectDuration => 'Opraviť trvanie';

  @override
  String gymCorrectDurationHint(String time) {
    return 'Tréning sa skončil o $time. To zostáva; posunie sa začiatok.';
  }

  @override
  String get gymMinutes => 'Minúty';

  @override
  String get gymMinutesRange => 'Zadajte 1 až 600 minút.';

  @override
  String vo2maxWatch(String value) {
    return 'Hodinky $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia túto hodnotu počíta sama z tepu a rýchlosti pri $count rovnomerných behoch za posledné štyri mesiace. Pravdepodobné rozpätie: $low–$high. Použitý maximálny tep: $hr bpm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia túto hodnotu počíta sama z tepu a nameraného výkonu pri $count rovnomerných jazdách za posledné štyri mesiace. Pravdepodobné rozpätie: $low–$high. Použitý maximálny tep: $hr bpm.';
  }

  @override
  String get vo2maxFromWatch =>
      'Táto hodnota pochádza z vašich hodiniek. Fjelia vypočíta vlastnú, keď bude mať päť rovnomerných tréningov s tepom, pri cyklistike aj s meračom výkonu.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Z vášho tréningu, $count tréningov',
      few: 'Z vášho tréningu, $count tréningy',
      one: 'Z vášho tréningu, $count tréning',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Pravdepodobne $low–$high bpm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'Tep sa pri tomto behu posunul o $drift %: bol nad LT1. Test potrebuje beh s menej ako 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'Tento beh bol príliš ľahký, aby ukázal LT1. Podľa vášho tréningu je na $low–$high bpm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'Najprv $devices v pokoji, potom manžeta: stláča rameno a rušila by signál.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP zaznamenáva váš pulz: zostáva $seconds s. Nehýbte sa.';
  }

  @override
  String get bpMeasureCuffAfter =>
      'Manžeta nasleduje potom, ešte ju nespúšťajte.';

  @override
  String get bpMeasureCuffRunning => 'Manžeta meria. Nehýbte sa a nehovorte.';

  @override
  String get bpMeasureCuffFailed =>
      'Manžeta neposlala žiadnu hodnotu. Zapnite ju, majte ju nablízku a skúste to znova.';

  @override
  String get bpMeasurePodConnecting => 'Pripája sa pod…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms: žiadna odpoveď včas, pripojenie bolo príliš slabé. Fjelia to skúsi znova pri ďalšej synchronizácii.';
  }
}
