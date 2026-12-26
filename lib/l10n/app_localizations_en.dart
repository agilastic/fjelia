// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'To keep Free AI reliably available for everyone, we send a random installation ID. It helps us identify unusual usage and block abusive requests. The ID contains neither your name nor account details.';

  @override
  String freeAiDescription(String host) {
    return 'Free AI provides free cloud chat and briefings through $host. No separate account or API key is needed. Messages and a health/training summary are sent to this service after your confirmation.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI is not available in this build. Choose another provider.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'A summary of your health and training data will be sent to $name. This one-time approval also covers future cloud AI providers you select for briefings.';
  }

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get training => 'Training';

  @override
  String get weatherLocation => 'Weather & Location';

  @override
  String get display => 'Display';

  @override
  String get connections => 'Connections';

  @override
  String get aiAndMore => 'AI & More';

  @override
  String get system => 'System';

  @override
  String get runSetupAgain => 'Run setup again';

  @override
  String get runSetupAgainSubtitle => 'Accounts, race goal and training plan';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get dataExport => 'Data Export';

  @override
  String get dataExportSubtitle => 'CSV export, backup & restore';

  @override
  String get developer => 'Developer';

  @override
  String get developerSubtitle => 'Debug mode, diagnostics';

  @override
  String get debug => 'Debug';

  @override
  String get debugMode => 'Debug mode';

  @override
  String get debugModeSubtitle => 'Shows the DEBUG tab';

  @override
  String get support => 'Support';

  @override
  String get reportBug => 'Report a bug';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'Enable FjeliaAI';

  @override
  String get onDeviceAiOrCloud => 'On-device AI or cloud provider';

  @override
  String get provider => 'Provider';

  @override
  String get model => 'Model';

  @override
  String get chatAndAiBriefingsUse =>
      'Chat and AI briefings use Apple Intelligence on this device. No API key required. If the model is unavailable, briefings show a non-AI summary.';

  @override
  String get briefing => 'Briefing';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Use Apple Intelligence for briefings';

  @override
  String get useOnDeviceAiFor =>
      'Use on-device AI for briefings while keeping the selected provider for chat.';

  @override
  String get healthDataSharing => 'Health data sharing';

  @override
  String get askOncePerChatSession => 'Ask once per chat session';

  @override
  String get otherwiseAskBeforeEveryCloud =>
      'Otherwise ask before every cloud message';

  @override
  String get reportABug => 'Report a Bug';

  @override
  String get weatherData => 'Weather data';

  @override
  String get openSourceLibraries => 'Open source libraries';

  @override
  String get license => 'License';

  @override
  String get licenses => 'Licenses';

  @override
  String get apiKey => 'API key';

  @override
  String get saveApiKey => 'Save API key';

  @override
  String get feedbackBugReport => 'Feedback & bug report';

  @override
  String get reportSentThankYou => 'Report sent. Thank you!';

  @override
  String get weReadEveryMessageIf =>
      'We read every message. If you left your email, you may get a reply.';

  @override
  String get done => 'Done';

  @override
  String get shareAnIdeaSuggestAn =>
      'Share an idea, suggest an improvement, or tell us what happened and what you expected.';

  @override
  String get whatHappenedAndWhatDid =>
      'What happened, and what did you expect?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Please leave out passwords, API keys and personal health readings.';

  @override
  String get includeDiagnostics => 'Include diagnostics';

  @override
  String get optionalLogsMayContainAccount =>
      'Optional. Logs may contain account or health details. Review them below before sending.';

  @override
  String get diagnosticsPreview => 'DIAGNOSTICS PREVIEW';

  @override
  String get sendingSharesYourEmailSubject =>
      'Sending shares your email, subject, message and any selected diagnostics with Fjelia support at www.fjelia.com.';

  @override
  String get copyReport => 'Copy report';

  @override
  String get shareReport => 'Share report';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get connectedServices => 'Connected Services';

  @override
  String get hiloBloodPressureBle => 'Hilo Blood Pressure BLE';

  @override
  String get writeHeartDataToApple => 'Write Heart data to Apple Health';

  @override
  String get writeWeightDataToApple => 'Write Weight data to Apple Health';

  @override
  String get renphoScaleBle => 'Renpho Scale (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (HRV strap, BLE)';

  @override
  String get dataSourcePriority => 'Data Source Priority';

  @override
  String get whenMultipleSourcesProvideThe =>
      'When multiple sources provide the same metric, the higher source wins. Drag to reorder.';

  @override
  String get resetToDefault => 'Reset to default';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get healthPage => 'Health Page';

  @override
  String get loadPage => 'Load Page';

  @override
  String get healthMonitor => 'Health Monitor';

  @override
  String get hrZones => 'HR Zones';

  @override
  String get t30MinTtAvailableSync => '30-min TT available — sync HR zones';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SYNC';

  @override
  String get autoadjust => 'AUTOADJUST';

  @override
  String zoneI(Object i) {
    return 'Zone $i';
  }

  @override
  String get hrZones2 => 'HR ZONES';

  @override
  String ageRound(Object round) {
    return 'age $round';
  }

  @override
  String get basics => 'Basics';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Update waist monthly — used for visceral fat estimate.';

  @override
  String get alcohol => 'Alcohol';

  @override
  String get t1Drink033L => '1 drink ≈ 0.33 L beer / 0.2 L wine / 4 cl spirits';

  @override
  String get clinicalLabsOptional => 'Clinical labs (optional)';

  @override
  String get glycemic => 'Glycemic';

  @override
  String get optimalForLongevity48 =>
      'Optimal for longevity: 4.8–5.4% · Prediabetes: 5.7–6.4%';

  @override
  String get lipids => 'Lipids';

  @override
  String get apobReplacesLdlWhenBoth =>
      'ApoB replaces LDL when both are entered.';

  @override
  String get inflammationKidney => 'Inflammation & Kidney';

  @override
  String get changesAreSavedAutomatically => 'Changes are saved automatically';

  @override
  String get optionalTotalClimbingForThis =>
      'Optional total climbing for this race.';

  @override
  String get moreAboutThisEvent => 'More about this event';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return 'Distance of $distanceKm km?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return 'Keep $distanceKm km';
  }

  @override
  String useLikelyKm(Object likely) {
    return 'Use $likely km';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'This backup contains no calendar activities.';

  @override
  String get activities => 'Activities';

  @override
  String get exportActivitiesCsv => 'Export activities CSV';

  @override
  String get backupRestore => 'Backup & restore';

  @override
  String get backup => 'Backup';

  @override
  String get restoreFromBackup => 'Restore from backup';

  @override
  String get backupRestoredRestartTheApp =>
      'Backup restored. Restart the app to reload all settings.';

  @override
  String get raceGoals => 'Race Goals';

  @override
  String get casualGoalTitle => 'Without a race';

  @override
  String get casualGoalHint =>
      'No race planned? Fjelia plans anyway, from your current level. With no training yet, it starts with an easy 25-minute session.';

  @override
  String get casualFun => 'Fun';

  @override
  String get casualFunHint =>
      'Easy sessions in your sports, for the joy of moving.';

  @override
  String get casualFitness => 'Fitness';

  @override
  String get casualFitnessHint =>
      'Build up gently, with one harder session a week.';

  @override
  String get casualNone => 'None';

  @override
  String get casualGoalAfterRace => 'Applies once no race goal is set.';

  @override
  String get yourActivities => 'Your Activities';

  @override
  String get usedByAiCoachAnd =>
      'Used by FjeliaAI and training plan. Plan sports marked with ✦.';

  @override
  String get calendarWeekStart => 'Calendar week start';

  @override
  String get trainingSecGoals => 'Goals & sports';

  @override
  String get trainingSecGoalsHint => 'Race goals and the sports you do';

  @override
  String get trainingSecSchedule => 'Week & time';

  @override
  String get trainingSecScheduleHint =>
      'Week start, rest and strength days, training times, hours';

  @override
  String get trainingSecDetails => 'Strength & nutrition';

  @override
  String get trainingSecDetailsHint => 'Load unit and fuelling';

  @override
  String get trainingSecReminders => 'Reminders & heat';

  @override
  String get trainingSecRemindersHint => 'Missed workouts and heat acclimation';

  @override
  String get trainingSecPlanHint => 'Regenerate or delete planned workouts';

  @override
  String get planDefaultView => 'Plan Default View';

  @override
  String get weeklySchedule => 'Weekly Schedule';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek training days',
      one: '$trainingDaysPerWeek training day',
    );
    return '$_temp0 · tap to cycle Training / Rest / Strength';
  }

  @override
  String get updatePlanToThisSchedule => 'Update plan to this schedule';

  @override
  String get updateStrengthSessions => 'Update strength sessions';

  @override
  String get sessionsPerDay => 'Sessions per day';

  @override
  String get canYouFitTwoWorkouts => 'Can you fit two workouts in one day?';

  @override
  String get strengthLoadUnit => 'Strength load unit';

  @override
  String get weightsThemselvesAreSetIn =>
      'Weights themselves are set in each workout and remembered from your history.';

  @override
  String get hoursAvailableWeek => 'Hours available / week';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek h / week';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek h';
  }

  @override
  String get heatAcclimation => 'Heat Acclimation';

  @override
  String get showHeatAcclimation => 'Show Heat Acclimation';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'Weather evaluated against a configurable location.';

  @override
  String get trainingPlan => 'Training Plan';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Regenerate replaces future sessions and rebuilds from today using current settings.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$value upcoming workouts generated',
      one: '$value upcoming workout generated',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Generation failed. Check your race goal and try again.';

  @override
  String get deleteAllWorkouts => 'Delete All Workouts';

  @override
  String get changesAreSavedAutomatically2 =>
      '✓ Changes are saved automatically';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upcoming workouts generated',
      one: '$count upcoming workout generated',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin => 'Import race goals from Garmin';

  @override
  String get addRaceGoal => 'Add race goal';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Priority $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Goals are shared with FjeliaAI. Priority A, B and C decide how the plan weighs your races against each other.';

  @override
  String get deletingWorkouts => 'Deleting workouts';

  @override
  String get cityOrTown => 'City or town';

  @override
  String get eGHannoverOrPalma => 'e.g. Hannover or Palma';

  @override
  String get noCitiesFoundTryA => 'No cities found. Try a nearby town.';

  @override
  String get chooseTheLocationForThe =>
      'Choose the location for the Plan forecast, radar and heat acclimation. Weather works even when heat acclimation is off.';

  @override
  String get none => 'None';

  @override
  String get disableLocalWeatherAndLocation =>
      'Disable local weather and location requests';

  @override
  String get currentLocation => 'Current location';

  @override
  String get followYourDeviceLocation => 'Follow your device location';

  @override
  String get fixedLocation => 'Fixed location';

  @override
  String get chooseACityOrEnter => 'Choose a city or enter coordinates';

  @override
  String get chooseCity => 'Choose city';

  @override
  String get coordinates => 'Coordinates';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get saveLocation => 'Save location';

  @override
  String get refreshCurrentLocation => 'Refresh current location';

  @override
  String get citySearchOpenMeteoGeonames =>
      'City search: Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'City names: © OpenStreetMap';

  @override
  String get energy => 'ENERGY';

  @override
  String get currentEnergy => 'CURRENT ENERGY';

  @override
  String get dailyTimeline => 'DAILY TIMELINE';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Energy';

  @override
  String get noData => 'No data';

  @override
  String get bloodPressureInsights => 'BLOOD PRESSURE INSIGHTS';

  @override
  String get sys => ' Sys';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod => 'Previous blood-pressure period';

  @override
  String get nextBloodPressurePeriod => 'Next blood-pressure period';

  @override
  String get nightDipping => 'Night Dipping';

  @override
  String get noMeasurementsInThisPeriod => 'No measurements in this period';

  @override
  String get fullscreenBloodPressureChart => 'Fullscreen blood-pressure chart';

  @override
  String get barsMinMaxLineDots =>
      'Bars: min–max · dots: average · tap for details';

  @override
  String get noMeasurements => 'No measurements';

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
      other: '$length readings',
      one: '$length reading',
    );
    return '$_temp0 · average / min–max';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'BLOOD PRESSURE · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Close fullscreen blood-pressure chart';

  @override
  String get chooseScale => 'Choose scale';

  @override
  String get noScalesFoundStepOn =>
      'No scales found. Step on your scale and try again.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO saved:';

  @override
  String get renphoScaleBle2 => 'RENPHO Scale (BLE)';

  @override
  String get changeMeasurementType => 'Change measurement type';

  @override
  String get addMeasurement => 'Add Measurement';

  @override
  String get whatAreYouMeasuring => 'What are you measuring?';

  @override
  String get chooseAnotherMeasurement => 'Choose another measurement';

  @override
  String get saveMeasurement => 'Save measurement';

  @override
  String get skip => 'Skip';

  @override
  String get connectHiloService => 'Connect Hilo Service';

  @override
  String get connectHilo => 'Connect Hilo';

  @override
  String get connectCoros => 'Connect Coros';

  @override
  String get europe => 'Europe';

  @override
  String get unitedStates => 'United States';

  @override
  String get asia => 'Asia';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · blood pressure';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, standard, Hilo cuff';

  @override
  String get onbIndoorTile => 'Bluetooth · Concept2, rowers, bikes';

  @override
  String get cloudCuffData => 'Cloud · cuff data';

  @override
  String get apiSync => 'API sync';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · HRV strap';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'System health data';

  @override
  String get cloudScaleHistory => 'Cloud · scale history';

  @override
  String get bluetoothWeightBody => 'Bluetooth · weight & body';

  @override
  String get connectYourDevices => 'Connect your devices';

  @override
  String get continueLabel => 'Continue';

  @override
  String get connectGarmin => 'Connect Garmin';

  @override
  String get connectAppleHealth => 'Connect Apple Health';

  @override
  String get dataSynced => 'DATA SYNCED';

  @override
  String get pairHiloPod => 'Pair Hilo Pod';

  @override
  String get chooseStrap => 'Choose strap';

  @override
  String namePaired(Object name) {
    return '$name paired.';
  }

  @override
  String get pairPolarH10 => 'Pair Polar H10';

  @override
  String get forget => 'Forget';

  @override
  String get sendWorkoutToPolar => 'Send workout to Polar';

  @override
  String get connectPolar => 'Connect Polar';

  @override
  String get signInWithPolarFlow => 'Sign in with Polar Flow';

  @override
  String get syncsSleepStagesHrvResting =>
      'Syncs sleep stages · HRV · resting HR · workouts · steps';

  @override
  String savedForV(Object v) {
    return 'Saved for $v';
  }

  @override
  String get remove => 'Remove';

  @override
  String get polarEMail => 'Polar e-mail';

  @override
  String get polarPassword => 'Polar password';

  @override
  String get pairRenphoScale => 'Pair RENPHO Scale';

  @override
  String get connectRenpho => 'Connect Renpho';

  @override
  String get connectSuunto => 'Connect Suunto';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS sent to $trim';
  }

  @override
  String get resendSms => 'Resend SMS';

  @override
  String get retryLoadingPreferences => 'Retry loading preferences';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'WEEKLY TRAINING TIME · $toStringAsFixed h';
  }

  @override
  String get tapADayToCycle => 'Tap a day to cycle Training / Rest / Strength.';

  @override
  String get wipeAllData => 'Delete all data';

  @override
  String get wipeAllDataSubtitle =>
      'Everything on this device, as after a new install';

  @override
  String get wipeTitle => 'Delete all data?';

  @override
  String get wipeMessage =>
      'This deletes everything Fjelia keeps on this device: activities, plans, health values, photos and videos, settings and sign-ins. It cannot be undone. Make a backup first if you want to keep your data.';

  @override
  String get wipeMakeBackup => 'Make a backup';

  @override
  String get wipeContinue => 'Continue';

  @override
  String get wipeSureTitle => 'Really delete everything?';

  @override
  String get wipeSureMessage =>
      'Fjelia then starts again as after a new install. Apple Health and the connected services keep their own data; downloaded AI models stay.';

  @override
  String get wipeConfirm => 'Delete everything';

  @override
  String get wipeRunning => 'Deleting all data…';

  @override
  String get wipeRecordingActive => 'Stop the recording first.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport: two different zone sets';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia kept your zones in two places, and they differ. Which ones are right? Your choice applies from the start of the zones in use.';

  @override
  String get hrZoneConflictHistory => 'Zone history';

  @override
  String get hrZoneConflictSettings => 'Earlier settings';

  @override
  String get hrZoneConflictEstimate => 'Estimate (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Please check your zones';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Measured with the zones from $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Measured with your first zones';

  @override
  String get zoneSourceManual => 'set by you';

  @override
  String get zoneSourceDevice => 'from your watch';

  @override
  String get zoneSourceLt1 => 'LT1 test';

  @override
  String get zoneSourceLt2 => 'LT2 test';

  @override
  String get zoneSourceLt2Bike => 'cycling threshold';

  @override
  String get zoneSourceDerived => 'from your running zones';

  @override
  String get zoneSourceEstimate => 'estimate (Karvonen)';

  @override
  String get zoneSourceResolved => 'your choice';

  @override
  String get zoneSourceInitial => 'first zones';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport: your zones are more than 10 bpm away from the estimate ($zones). Check them?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Your cycling zones are above your running zones. They are usually about 5 bpm lower. Check them?';

  @override
  String get hrZoneUseEstimate => 'Use the estimate';

  @override
  String get zoneChangeStart => 'Change start date';

  @override
  String get hrZoneNoticeTitle => 'Your heart-rate zones changed';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source): $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone from $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'Heart-rate zones';

  @override
  String get hrZoneNoticeSetting => 'Tell me when my zones change';

  @override
  String get hrZoneNoticeSettingHint =>
      'When your watch changes your heart-rate zones. At most once a day.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport: new heart-rate zones since $date';
  }

  @override
  String get doubleDayOk => 'Double day ok';

  @override
  String get doubleDayNeedsHours => 'Double days need at least 5 h a week.';

  @override
  String get birthYearOptional => 'Birth year (optional)';

  @override
  String get addAnother => 'Add another';

  @override
  String get knowYourBodyTrainSmarter => 'Know your body.\nTrain smarter.';

  @override
  String get allYourHealthDevicesOne =>
      'All your health devices. One intelligent view.';

  @override
  String get areYouReadyToTrain => 'Are you ready to train today?';

  @override
  String get hrvRecoveryScoreRestingHr => 'HRV · Recovery Score · Resting HR';

  @override
  String get didYouActuallyRecoverLast =>
      'Did you actually recover last night?';

  @override
  String get sleepStagesDeepSleepSpo => 'Sleep Stages · Deep Sleep · SpO₂';

  @override
  String get isYourBloodPressureUnder =>
      'Is your blood pressure under control?';

  @override
  String get continuousBpNightDippingTrends =>
      'Continuous BP · Night Dipping · Trends';

  @override
  String get howHardDidYouPush => 'How hard did you push this week?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Training Load · TRIMP · Strain Score';

  @override
  String get isYourBodyCompositionImproving =>
      'Is your body composition improving?';

  @override
  String get weightBodyFatMuscleMass => 'Weight · Body Fat · Muscle Mass';

  @override
  String get getStarted => 'Get Started';

  @override
  String get yourDataStaysOnYour => 'Your data. You choose what to share.';

  @override
  String get bodyScale => 'Body Scale';

  @override
  String get bodyComposition => 'Body Composition';

  @override
  String get sleep => 'SLEEP';

  @override
  String get sleepPerformance => 'SLEEP PERFORMANCE';

  @override
  String get sleepHistory => 'Sleep history';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String lessLabel(Object label) {
    return 'Less $label';
  }

  @override
  String moreLabel(Object label) {
    return 'More $label';
  }

  @override
  String get gymMode => 'Gym mode';

  @override
  String get finishWorkout => 'Finish workout';

  @override
  String get workoutActions => 'Workout actions';

  @override
  String get discardWorkout => 'Discard workout';

  @override
  String get allSetsRecorded => 'All sets recorded';

  @override
  String get reviewSets => 'Review sets';

  @override
  String get rest => 'REST';

  @override
  String plannedResttarget(Object restTarget) {
    return 'Planned $restTarget';
  }

  @override
  String get seconds => 'Seconds';

  @override
  String get everySetIsSavedAs =>
      'Every set is saved as you go. Close this screen any time and resume from the planned workout.';

  @override
  String get cancel => 'Cancel';

  @override
  String get unofficialTitle => 'Unofficial connection';

  @override
  String unofficialAccountBody(String service) {
    return '$service is not provided or supported by its maker: Fjelia signs in the way the maker\'s own app does. It can stop working at any time, and using it may conflict with $service\'s terms of use. Use it only with your own account. Your sign-in details stay on this device.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia reads $service directly over Bluetooth, without the maker\'s app, account or servers. This is not provided or supported by the maker. It can stop working at any time, and using it may conflict with the maker\'s terms. Use it only with your own device.';
  }

  @override
  String get unofficialAccept => 'I understand';

  @override
  String get apply => 'Apply';

  @override
  String get effortScale => 'Effort scale';

  @override
  String get setType => 'Set type';

  @override
  String get reps => 'Reps';

  @override
  String get range => 'Range';

  @override
  String get time => 'Time';

  @override
  String get t45Or100 => '45 or 1:00';

  @override
  String get blankWhenNotSet => 'Blank when not set';

  @override
  String get redBand => 'Red band';

  @override
  String get t90Or130 => '90 or 1:30';

  @override
  String get blankWhenUnknown => 'Blank when unknown';

  @override
  String get usePlannedLoad => 'Use planned load';

  @override
  String get blankWhenNotMeasured => 'Blank when not measured';

  @override
  String get exercise => 'Exercise';

  @override
  String get changingTheLoadConventionStarts =>
      'Changing the load convention starts a separate history for this exercise.';

  @override
  String get barbellMachine => 'Barbell, machine…';

  @override
  String get load => 'Load';

  @override
  String get loadRefersTo => 'Load refers to';

  @override
  String get t2ForAPair => '2 for a pair';

  @override
  String get repetitions => 'Repetitions';

  @override
  String get availablePlatesOrDumbbells => 'Available plates or dumbbells';

  @override
  String get rememberForThisEquipment => 'Remember for this equipment';

  @override
  String get findOrNameAnExercise => 'Find or name an exercise';

  @override
  String createTrim(Object trim) {
    return 'Create “$trim”';
  }

  @override
  String get customExercise => 'Custom exercise';

  @override
  String get smallestLoadStep => 'Smallest load step';

  @override
  String whatRemoved(Object what) {
    return '$what removed';
  }

  @override
  String get undo => 'Undo';

  @override
  String get retry => 'Retry';

  @override
  String get performance => 'Performance';

  @override
  String get addExercise => 'Add exercise';

  @override
  String get finishLog => 'Finish log';

  @override
  String get keepAsDraft => 'Keep as draft';

  @override
  String actionsForName(Object name) {
    return 'Actions for $name';
  }

  @override
  String get editExercise => 'Edit exercise';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get addSet => 'Add set';

  @override
  String get removeLastSet => 'Remove last set';

  @override
  String get saveAsTemplate => 'Save as template';

  @override
  String savedTitleAsATemplate(Object title) {
    return 'Saved “$title” as a template. This workout is unchanged until you save it.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Set $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · All working sets';
  }

  @override
  String labelRest(Object label) {
    return '$label rest';
  }

  @override
  String get secondsOrMSs => 'Seconds or m:ss';

  @override
  String get applyToAllSets => 'Apply to all sets';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get supersetWithNext => 'Superset with next';

  @override
  String get circuitWithNext => 'Circuit with next';

  @override
  String actionsForSetN(Object n) {
    return 'Actions for set $n';
  }

  @override
  String get editSet => 'Edit set';

  @override
  String get duplicateSet => 'Duplicate set';

  @override
  String get removeSet => 'Remove set';

  @override
  String labelActions(Object label) {
    return '$label actions';
  }

  @override
  String get editRests => 'Edit rests';

  @override
  String get ungroup => 'Ungroup';

  @override
  String get editExercises => 'Edit exercises';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String couldNotSaveError(Object error) {
    return 'Could not save: $error';
  }

  @override
  String get history => 'History';

  @override
  String get exercises => 'Exercises';

  @override
  String get noExercisesArePlannedFor =>
      'No exercises are planned for this workout yet. The notes above describe it.';

  @override
  String get addExercises => 'Add exercises';

  @override
  String get fromTheBuiltInTemplate =>
      'From the built-in template. Loads are yours to set; history appears once you log a workout.';

  @override
  String get shareExerciseList => 'Share exercise list';

  @override
  String get noSavedStrengthTemplatesYet =>
      'No saved strength templates yet. Save one from a planned workout first.';

  @override
  String get compareWith => 'Compare with';

  @override
  String estimated1rmUnit(Object unit) {
    return 'Estimated 1RM $unit';
  }

  @override
  String get plannedNotRecorded => 'Planned, not recorded';

  @override
  String get notes => 'Notes';

  @override
  String get editPerformance => 'Edit performance';

  @override
  String get compareWithASavedWorkout => 'Compare with a saved workout';

  @override
  String get sessions => 'Sessions';

  @override
  String get radarUnavailableRetry => 'Radar unavailable · Retry';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Weather data by RainViewer';

  @override
  String get openstreetmapContributors => '© OpenStreetMap contributors';

  @override
  String get weather => 'Weather';

  @override
  String get weatherUnavailableRetry => 'Weather unavailable · Retry';

  @override
  String get chooseAFixedLocationIn =>
      'Choose a fixed location in Weather & Location settings, or allow location access for local weather.';

  @override
  String get locationSettings => 'Location settings';

  @override
  String get retryLocation => 'Retry location';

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
    return 'Wet-bulb $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Previous forecast day';

  @override
  String get nextForecastDay => 'Next forecast day';

  @override
  String daysDayForecast(Object days) {
    return '$days-Day Forecast';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'This provider currently supplies $days of $days2 forecast days.';
  }

  @override
  String get now => 'Now';

  @override
  String get sunriseSunset => 'Sunrise / Sunset';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Use';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Exercise details were not provided by this activity source.';

  @override
  String get logFromPlan => 'Log from plan';

  @override
  String get addExerciseDetails => 'Add exercise details';

  @override
  String get loadSuggestion => 'Load suggestion';

  @override
  String get applyToThisWorkout => 'Apply to this workout';

  @override
  String get keepCurrentLoad => 'Keep current load';

  @override
  String get setLoadStep => 'Set load step';

  @override
  String get viewSupportingSets => 'View supporting sets';

  @override
  String get supportingSets => 'Supporting sets';

  @override
  String get noRecordedSessionsYet => 'No recorded sessions yet.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return '$name demonstration. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'No scales found. Step on the scale and try again.';

  @override
  String get scalePaired => 'Scale paired';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Paired — ready to measure';

  @override
  String get chooseHiloCuff => 'Choose Hilo cuff';

  @override
  String get noCuffFoundWakeYour =>
      'No cuff found. Wake your cuff and try scanning again.';

  @override
  String get hiloCuffAktiiaC => 'Hilo cuff (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia => 'On-demand blood pressure via BLE';

  @override
  String get selectHiloPodWristband => 'Select Hilo Pod (Wristband)';

  @override
  String get rescan => 'Rescan';

  @override
  String get noDevicesFoundTapTo => 'No devices found. Tap ↻ to scan again.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · Spot HRV';

  @override
  String get aSeparateHrvReadingBefore =>
      'A separate HRV reading before or after training. These measurements do not replace Garmin overnight HRV or change your readiness score.';

  @override
  String get wearTheStrapWithMoist =>
      'Wear the strap with moist electrodes. Keep still and breathe normally. Use the same posture and recording length for comparisons. After training, note how long you rested first.';

  @override
  String get measurement => 'Measurement';

  @override
  String get posture => 'Posture';

  @override
  String get recordingLengthPlus1Min =>
      'Recording length · plus 1 min settling';

  @override
  String get t2Minutes => '2 minutes';

  @override
  String get t5Minutes => '5 minutes';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minutes since training ended (optional)';

  @override
  String get sessionOrNotesOptional => 'Session or notes (optional)';

  @override
  String connectName(Object name) {
    return 'Connect $name';
  }

  @override
  String get findPolarH10 => 'Find Polar H10';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Connected: $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'Waiting for heart rate and RR intervals. Check the strap contact.';

  @override
  String get startMeasurement => 'Start measurement';

  @override
  String get cancelMeasurement => 'Cancel measurement';

  @override
  String get spotHrvRmssd => 'Spot HRV · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length usable intervals · $toStringAsFixed% coverage';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD: $lnRmssd · Raw RMSSD: $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'Signal quality is too low to save. Repeat the measurement with good strap contact. At least 95% usable intervals and 90% coverage are required.';

  @override
  String get savedToSpotHrvHistory => 'Saved to spot HRV history.';

  @override
  String get newMeasurement => 'New measurement';

  @override
  String get signalScreeningExcludesPoorContact =>
      'Signal screening excludes poor contact, RR outside 250–2500 ms and intervals more than 25% from the local median. Gaps are not bridged. This is not a medical test or a standalone readiness score.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'History · $label · $label2 · $duration min';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Only readings with the same context, posture and duration are shown together.';

  @override
  String get noMatchingMeasurementsYet => 'No matching measurements yet.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'Export RR intervals (CSV)';

  @override
  String get deleteMeasurement => 'Delete measurement';

  @override
  String get remindMeToMeasureHrv => 'Remind me to measure HRV after training';

  @override
  String get appleHealthIsNoLonger => 'Apple Health is no longer available';

  @override
  String get later => 'Later';

  @override
  String get reconnect => 'Reconnect';

  @override
  String get gripStrength => 'Grip Strength';

  @override
  String get leftKg => 'Left (kg)';

  @override
  String get rightKg => 'Right (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'L $leftKg · R $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Notifications are off. You can still measure from your workout.';

  @override
  String get noRemindersFrom2200 => 'No reminders from 22:00 to 07:00';

  @override
  String get aReminderThatWouldFall =>
      'A reminder that would fall in this time is skipped, not moved to the morning.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Reminders arrive quietly in the notification list.';

  @override
  String get noForecastForThisDay => 'No forecast for this day';

  @override
  String get fullscreen => 'Fullscreen';

  @override
  String source(Object source) {
    return '● $source';
  }

  @override
  String get temperatureC => '● Temperature °C';

  @override
  String get rainMm => '▥ Rain mm';

  @override
  String get uvIndex => '— UV index';

  @override
  String get closeFullscreenWeatherChart => 'Close fullscreen weather chart';

  @override
  String get sleepStages => 'SLEEP STAGES';

  @override
  String get noStageTimelineForThis => 'No stage timeline for this night.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Examples only: check and enter your product label values per serving. Leave unknown nutrients blank; enter 0 only when known.';

  @override
  String get nutritionStrategy => 'Nutrition strategy';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'No pre-workout nutrition strategy was saved.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g carbs/h · $fluid ml/h · $sodium mg sodium/h';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Forecast updated — review or recalculate the saved strategy.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Strategy saved $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'During total: $totalCarbs g carbs · $totalFluid ml · $totalSodium mg sodium';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Every 20 min: about $carbs g carbs and $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Pack quantities include full containers; they are not a requirement to consume everything.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Workout changed — review or recalculate this saved strategy.';

  @override
  String get conditionsAndFeedingPlan => 'Conditions and feeding plan';

  @override
  String get editStrategy => 'Edit strategy';

  @override
  String get recalculate => 'Recalculate';

  @override
  String get actualNutrition => 'Actual nutrition';

  @override
  String get someProductValuesAreUnknown =>
      'Some product values are unknown; totals are incomplete.';

  @override
  String get logFoodAndFluids => 'Log food and fluids';

  @override
  String get recordWhatYouActuallyHad =>
      'Record what you actually had. Planned intake is not copied into this log.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Elapsed minutes including stops (optional)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Recorded duration: $activity min';
  }

  @override
  String get compareWithSavedStrategy => 'Compare with saved strategy';

  @override
  String get useMatchedSessionIfAvailable => 'Use matched session if available';

  @override
  String get noPlanComparison => 'No plan comparison';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable => 'Linked strategy unavailable';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Remove intake';

  @override
  String get addFoodOrDrink => 'Add food or drink';

  @override
  String get iHadNoIntake => 'I had no intake';

  @override
  String get giGutComfort => 'GI / gut comfort';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'What worked / symptoms / access problems';

  @override
  String get saveDraft => 'Save draft';

  @override
  String get skipLoggingThisActivity => 'Skip logging this activity';

  @override
  String get nutritionAndFluids => 'Nutrition and fluids';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Products, tolerance and measured sweat losses';

  @override
  String get postWorkoutIntakeReminder => 'Post-workout intake reminder';

  @override
  String get onceAfterARecentEndurance =>
      'Once after a recent endurance workout; quiet hours 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Add Hilo BP report';

  @override
  String get readingPdfReportsIsOnly =>
      'Reading PDF reports is only available on iOS and macOS.';

  @override
  String get chooseAnotherReport => 'Choose another report';

  @override
  String get biologicalAge => 'Biological Age';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂max $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Factor contributions';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Estimated range $round–$round2 years. A model estimate, not a medical diagnosis.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'No energy measurements for this day';

  @override
  String get scanningStepOnTheScale =>
      'Scanning… step on the scale when ready.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Waist: $waist cm — update monthly in Profile';
  }

  @override
  String get measuring => 'Measuring…';

  @override
  String get tryAgain => 'Try again';

  @override
  String get systolic => 'Systolic';

  @override
  String get diastolic => 'Diastolic';

  @override
  String get heartRate => 'Heart Rate';

  @override
  String get weight => 'Weight';

  @override
  String get bodyFat => 'Body Fat';

  @override
  String get duration => 'Duration';

  @override
  String get deep => 'Deep';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Activity name';

  @override
  String get sport => 'Sport';

  @override
  String get distance => 'Distance';

  @override
  String get saved => 'Saved';

  @override
  String get connectionFailedCheckYourInternet =>
      'Connection failed. Check your internet connection.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordTooShort => 'Password too short';

  @override
  String get loginFailedCheckYourEmail =>
      'Login failed. Check your email and password.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Connection failed. Check your credentials and internet connection.';

  @override
  String get region => 'Region';

  @override
  String get hiloPod => 'Hilo pod';

  @override
  String get hiloAccount => 'Hilo account';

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
  String get renphoAccount => 'Renpho account';

  @override
  String get garminConnectEmail => 'Garmin Connect Email';

  @override
  String get verifyMfaCode => 'Verify MFA Code';

  @override
  String get verificationCode => 'Verification Code';

  @override
  String errorE(Object e) {
    return 'Error: $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'No Hilo pod found. Make sure it is charged and nearby.';

  @override
  String scanFailedE(Object e) {
    return 'Scan failed: $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Scan for pod';

  @override
  String get scanForPolarH10 => 'Scan for Polar H10';

  @override
  String get couldNotReachPolarCheck =>
      'Could not reach Polar. Check your connection.';

  @override
  String get signInAndSendWorkout => 'Sign in and send workout';

  @override
  String get scanForScale => 'Scan for scale';

  @override
  String get passwordRequired => 'Password required';

  @override
  String get enterYourPhoneNumberWith =>
      'Enter your phone number (with country code, e.g. +49…) and Suunto email.';

  @override
  String get enterThePinFromThe => 'Enter the PIN from the SMS.';

  @override
  String get incorrectPinPleaseTryAgain => 'Incorrect PIN. Please try again.';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get suuntoAccountEmail => 'Suunto Account Email';

  @override
  String get enterPinFromSms => 'Enter PIN from SMS';

  @override
  String get verifyConnect => 'Verify & Connect';

  @override
  String get sendSmsCode => 'Send SMS Code';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'Could not save preferences: $e';
  }

  @override
  String get mon => 'Mon';

  @override
  String get tue => 'Tue';

  @override
  String get wed => 'Wed';

  @override
  String get thu => 'Thu';

  @override
  String get fri => 'Fri';

  @override
  String get sat => 'Sat';

  @override
  String get sun => 'Sun';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get other => 'Other';

  @override
  String get running => 'Running';

  @override
  String get trailRunning => 'Trail running';

  @override
  String get cycling => 'Cycling';

  @override
  String get swimming => 'Swimming';

  @override
  String get triathlon => 'Triathlon';

  @override
  String get hiking => 'Hiking';

  @override
  String get rowing => 'Rowing';

  @override
  String get buildMyPlan => 'Build My Plan';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Keep a consistent bedtime and wake time to support your sleep routine.';

  @override
  String get thisWorkoutHasNoSets => 'This workout has no sets.';

  @override
  String loadName(Object name) {
    return 'Load ($name)';
  }

  @override
  String get setLabel => 'Set';

  @override
  String get lowestReps => 'Lowest reps';

  @override
  String get highestReps => 'Highest reps';

  @override
  String get repsPerSide => 'Reps per side';

  @override
  String get fromReps => 'From reps';

  @override
  String get toReps => 'To reps';

  @override
  String get addedLoad => 'Added load';

  @override
  String get assistance => 'Assistance';

  @override
  String get tempoOptional => 'Tempo (optional)';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get enterTheRepetitionsDone => 'Enter the repetitions done.';

  @override
  String plannedUnit(Object unit) {
    return 'Planned $unit';
  }

  @override
  String get repsDone => 'Reps done';

  @override
  String get resistance => 'Resistance';

  @override
  String get implementsLabel => 'Implements';

  @override
  String get name => 'Name';

  @override
  String get instructionsOptional => 'Instructions (optional)';

  @override
  String get remember => 'Remember';

  @override
  String get notSavedYet => 'Not saved yet';

  @override
  String get saving => 'Saving…';

  @override
  String get couldNotSave => 'Could not save';

  @override
  String get plannedValuesAreHintsNot =>
      'Planned values are hints, not results. Tap a set to record it.';

  @override
  String get completedAsPlanned => 'Completed as planned';

  @override
  String get save => 'Save';

  @override
  String get nameTheTemplate => 'Name the template.';

  @override
  String setN(Object n) {
    return 'Set $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Changes apply to this workout only. Completed workouts and other sessions stay as they are.';

  @override
  String get saveForThisWorkout => 'Save for this workout';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Known for $known of $of loaded sets';
  }

  @override
  String get sessionEstimate => 'Session estimate';

  @override
  String get calculatedRange => 'Calculated range';

  @override
  String get timedWork => 'Timed work';

  @override
  String get strengthTraining => 'Strength training';

  @override
  String get theExercisesCouldNotBe => 'The exercises could not be loaded.';

  @override
  String get resumeWorkout => 'Resume workout';

  @override
  String get strengthWorkout => 'Strength workout';

  @override
  String get untitledTemplate => 'Untitled template';

  @override
  String get theRecordedExercisesCouldNot =>
      'The recorded exercises could not be loaded.';

  @override
  String get exercisesPerformed => 'Exercises performed';

  @override
  String get comparedWithThePlanAs =>
      'Compared with the plan as it was when logging started.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Top working load ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => 'Estimated 1RM, middle of range';

  @override
  String get noLoggedSessionsYet => 'No logged sessions yet.';

  @override
  String get noRadarFramesAvailable => 'No radar frames available';

  @override
  String get playRadar => 'Play radar';

  @override
  String get pauseRadar => 'Pause radar';

  @override
  String get high => 'High';

  @override
  String get clear => 'Clear';

  @override
  String get bodyweight => 'Bodyweight';

  @override
  String get resistance2 => 'Resistance —';

  @override
  String assistUnit(Object unit) {
    return 'Assist $unit';
  }

  @override
  String get reps2 => 'Reps —';

  @override
  String get notRecorded => 'Not recorded';

  @override
  String get skipped => 'Skipped';

  @override
  String get health => 'Health';

  @override
  String get manual => 'Manual';

  @override
  String expandName(Object name) {
    return 'Expand $name';
  }

  @override
  String get open => 'Open';

  @override
  String get noScalePaired => 'No scale paired';

  @override
  String get paired => 'Paired';

  @override
  String get change => 'Change';

  @override
  String get noCuffPaired => 'No cuff paired';

  @override
  String get noPolarH10FoundWear =>
      'No Polar H10 found. Wear the strap, wet its electrodes and check that another app is not using both Bluetooth connections.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Enter minutes since training ended, from 0 to 1440.';

  @override
  String get timingFollowsYourWorkout => 'Timing follows your workout.';

  @override
  String get recordingStayStill => 'Recording · stay still';

  @override
  String get meanHrBpm => 'Mean HR · bpm';

  @override
  String get pairAPolarH10First => 'Pair a Polar H10 first.';

  @override
  String get around30MinutesAfterTraining =>
      'Around 30 minutes after training, when the workout is available in time.';

  @override
  String get reminderDiagnostics => 'Reminder diagnostics';

  @override
  String get forecast => 'Forecast';

  @override
  String forecastRange(int count) {
    return 'Shaded: range of $count forecasts';
  }

  @override
  String get enterAName => 'Enter a name';

  @override
  String get enterAValidAmount => 'Enter a valid amount';

  @override
  String get enterAPositiveAmount => 'Enter a positive amount';

  @override
  String get maximum120GH => 'Maximum 120 g/h';

  @override
  String get carbohydrateTargetGH => 'Carbohydrate target g/h';

  @override
  String get fluidTargetMlH => 'Fluid target ml/h';

  @override
  String get sodiumTargetMgHNot => 'Sodium target mg/h (not salt)';

  @override
  String get surfaceFeedingAccess => 'Surface / feeding access';

  @override
  String get expectedAscentM => 'Expected ascent m';

  @override
  String get expectedAltitudeM => 'Expected altitude m';

  @override
  String get humidity => 'Humidity %';

  @override
  String get windKmH => 'Wind km/h';

  @override
  String get dayForecast => 'Day forecast';

  @override
  String get enteredConditions => 'Entered conditions';

  @override
  String get productFoodName => 'Product / food name';

  @override
  String get servingsQuantity => 'Servings / quantity';

  @override
  String get when => 'When';

  @override
  String get carbohydrateGServing => 'Carbohydrate g / serving';

  @override
  String get fluidMlServing => 'Fluid ml / serving';

  @override
  String get caffeineMgServing => 'Caffeine mg / serving';

  @override
  String get proteinGServing => 'Protein g / serving';

  @override
  String get gel => 'Gel';

  @override
  String get water => 'Water';

  @override
  String get sportsDrink => 'Sports drink';

  @override
  String get bar => 'Bar';

  @override
  String get finishIntakeLog => 'Finish intake log';

  @override
  String get importing => 'Importing…';

  @override
  String importNewreadings(Object newReadings) {
    return 'Import $newReadings';
  }

  @override
  String get reading => 'Reading…';

  @override
  String get chooseReportPdf => 'Choose report (PDF)';

  @override
  String get yourTrainingHistoryIsReady => 'Your training history is ready';

  @override
  String get importingYourTrainingHistory => 'Importing your training history';

  @override
  String get stopImport => 'Stop import';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Non-AI Briefing';

  @override
  String get noBriefing => 'No Briefing';

  @override
  String get ruleBasedSummaryFromYour =>
      'Rule-based summary from your health data — no API calls';

  @override
  String get hideTheBriefingCard => 'Hide the briefing card';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'State management';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Interactive maps';

  @override
  String get chartsGraphs => 'Charts & graphs';

  @override
  String get secureCredentialStorage => 'Secure credential storage';

  @override
  String get markdownRendering => 'Markdown rendering';

  @override
  String get appleOnDeviceAi => 'Apple on-device AI';

  @override
  String get cryptography => 'Cryptography';

  @override
  String get appleHealthHealthConnect => 'Apple Health & Health Connect';

  @override
  String get runtimePermissions => 'Runtime permissions';

  @override
  String get shareExport => 'Share & export';

  @override
  String get openUrls => 'Open URLs';

  @override
  String get internationalisation => 'Internationalisation';

  @override
  String get utilities => 'Utilities';

  @override
  String get icons => 'Icons';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Fjelia feedback';

  @override
  String get couldNotSendTheReport =>
      'Could not send the report. Your text is still here. Please try again.';

  @override
  String get yourEmail => 'Your email';

  @override
  String get enterAValidEmailAddress => 'Enter a valid email address.';

  @override
  String get subject => 'Subject';

  @override
  String get sending => 'Sending…';

  @override
  String get sendReport => 'Send report';

  @override
  String get sleepRecovery => 'Sleep & Recovery';

  @override
  String get activitiesTraining => 'Activities & Training';

  @override
  String get bodyWellness => 'Body & Wellness';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Renpho Scale';

  @override
  String get connected => 'Connected';

  @override
  String get notConnected => 'Not connected';

  @override
  String get manage => 'Manage';

  @override
  String get connect => 'Connect';

  @override
  String get habits => 'Habits';

  @override
  String get smokingAlcohol => 'Smoking, alcohol';

  @override
  String get clinicalLab => 'Clinical Lab';

  @override
  String get hba1cLipidsKidney => 'HbA1c, lipids, kidney';

  @override
  String get sex => 'Sex';

  @override
  String get smoking => 'Smoking';

  @override
  String get never => 'Never';

  @override
  String get former => 'Former';

  @override
  String get current => 'Current';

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
      'Optional. Plans and pace guides use it; the climbing above shapes the training too.';

  @override
  String get addRaceGoal2 => 'Add Race Goal';

  @override
  String get editRaceGoal => 'Edit Race Goal';

  @override
  String get trailRunning2 => 'Trail Running';

  @override
  String get roadCycling => 'Road Cycling';

  @override
  String get gravel => 'Gravel';

  @override
  String get indoorRowing => 'Indoor Rowing';

  @override
  String get selectDate => 'Select date';

  @override
  String get committed => 'Committed';

  @override
  String get flexible => 'Flexible';

  @override
  String get notGoing => 'Not going';

  @override
  String get notSaid => 'Not said';

  @override
  String get finish => 'Finish';

  @override
  String get saveGoal => 'Save Goal';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Export all recorded workouts as a spreadsheet.';

  @override
  String get backupsIncludeYourHealthData =>
      'Backups include your health data, training plans and profile settings. Login credentials are excluded. Restoring replaces local data.';

  @override
  String get trail => 'Trail';

  @override
  String get inlineSkating => 'Inline Skating';

  @override
  String get nordicClassic => 'Nordic Classic';

  @override
  String get skateSkiing => 'Skate Skiing';

  @override
  String get strength => 'Strength';

  @override
  String get walking => 'Walking';

  @override
  String get yoga => 'Yoga';

  @override
  String get skiing => 'Skiing';

  @override
  String get climbing => 'Climbing';

  @override
  String get monday => 'Monday';

  @override
  String get sunday => 'Sunday';

  @override
  String get month => 'Month';

  @override
  String get week => 'Week';

  @override
  String get list => 'List';

  @override
  String get train => 'Train';

  @override
  String get restDay => 'Rest';

  @override
  String get kilogramsKg => 'Kilograms (kg)';

  @override
  String get poundsLb => 'Pounds (lb)';

  @override
  String get regenerateWorkouts => 'Regenerate Workouts';

  @override
  String get starting => 'Starting';

  @override
  String get allPlannedWorkoutsDeleted => 'All planned workouts deleted.';

  @override
  String get searching => 'Searching…';

  @override
  String get searchCity => 'Search city';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Fixed location saved. Weather will refresh.';

  @override
  String get locationDisabledThePlanWeather =>
      'Location disabled. The Plan weather card is hidden.';

  @override
  String locationSetToName(Object name) {
    return 'Location set to $name';
  }

  @override
  String get notEnoughDaytimeAndNighttime =>
      'Not enough daytime and nighttime readings';

  @override
  String get onlyTheWeightWasReceived =>
      'Only the weight was received. For body fat, muscle and the other values stand barefoot on the metal electrodes and stay on until the scale finishes.';

  @override
  String get addYourWaistInProfile =>
      'Add your waist in Profile for visceral fat.';

  @override
  String get manualActivity => 'Manual Activity';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'These credentials are stored encrypted on your device (iOS Keychain / Android Keystore). They are never sent to any server other than Hilo.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Coros credentials are stored encrypted on your device. Fjelia reads data directly from the Coros cloud API. This uses the same API as the Coros Training Hub web app.';

  @override
  String get connectAnyCombinationYouCan =>
      'Connect any combination — you can always add more later in Settings.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Garmin credentials are stored encrypted on your device. Fjelia uses the unofficial Garmin Connect API – the same approach used by many community apps.';

  @override
  String get enterTheVerificationCode => 'Enter the verification code';

  @override
  String get appleHealthDataAccess =>
      'Fjelia reads your health data from Apple Health. With your permission, it can also write synced data to Apple Health. Manage access in your device settings.';

  @override
  String get scanAgain => 'Scan again';

  @override
  String get wearTheHiloBandDuring =>
      'Wear the Hilo band during sleep for continuous blood pressure recording. Data syncs automatically each morning when the app opens.';

  @override
  String get noPolarH10FoundWear2 =>
      'No Polar H10 found. Wear the strap with moist electrodes and make sure no other app (or watch) is connected to it, then scan again.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Wear the strap with moist electrodes before scanning. Measure later with + → Polar H10 HRV measurement; results appear next to your overnight HRV.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Signed in. Planned workouts can now be sent to Polar. Older sessions are imported with the next full history sync.';

  @override
  String get saveYourPolarFlowLogin =>
      'Save your Polar Flow login to send planned workouts and import sessions older than 30 days. It stays in this device\'s keychain and is sent only to Polar. Send a workout from its planner sheet, then sync Polar Flow to your watch. Check that your Polar heart-rate zones match Fjelia.';

  @override
  String get signInToSendThis =>
      'Sign in to send this workout to your Polar Flow calendar. Your login stays in this device\'s keychain and is sent only to Polar. After sending, sync Polar Flow to your watch.';

  @override
  String get checkAndSave => 'Check and save';

  @override
  String get noScaleFoundStepOn =>
      'No scale found. Step on the scale so it wakes up, then scan again.';

  @override
  String get stepOnTheScaleBefore =>
      'Step on the scale before scanning so it wakes up. Later, use + → RENPHO Scale to take a measurement.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Renpho credentials are stored encrypted on your device. Fjelia talks directly to the Renpho cloud API.';

  @override
  String get couldNotSendSmsCheck =>
      'Could not send SMS. Check your phone number and internet connection.';

  @override
  String get theEmailIsUsedFor =>
      'The email is used for secure request signing and is not sent to Suunto servers.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto uses SMS verification (same as the Suunto app). A one-time PIN will be sent to your phone. Your credentials are stored encrypted on-device only.';

  @override
  String get tellUsAboutYourRace =>
      'Tell us about your race and schedule. Fjelia builds your plan now and works out your level from your past activities (Garmin, Suunto, Polar, COROS, Apple Health) once they are downloaded.';

  @override
  String get noAccountConnectedSoFjelia =>
      'No account connected, so Fjelia has no history to learn from. Connect Garmin, Suunto, Polar, COROS or Apple Health and your real training decides instead.';

  @override
  String get yourPastActivitiesAreStill =>
      'Your past activities are still being imported. You can build your plan now — it is refined automatically when the import finishes.';

  @override
  String get buildingYourPlan => 'Building your plan…';

  @override
  String get saveContinue => 'Save & Continue';

  @override
  String get addYourMainPriorityA =>
      'Add your main (priority A) race. The plan is periodised towards it: base, build, peak and taper.';

  @override
  String get noMeasurementsYet => 'No measurements yet';

  @override
  String get date => 'Date';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'Deep sleep is below optimal ($round%). Avoid alcohol and heavy meals 3h before bed.';
  }

  @override
  String get finishWithSetsOpen => 'Finish with sets open?';

  @override
  String get completeThePlannedWorkout => 'Complete the planned workout?';

  @override
  String get marksThePlannedSessionAs =>
      'Marks the planned session as done with this workout.';

  @override
  String get discardThisWorkout => 'Discard this workout?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Removes the workout and every set recorded in it.';

  @override
  String assistanceName(Object name) {
    return 'Assistance ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Enter seconds or m:ss.';

  @override
  String get enterTheLoadAsA => 'Enter the load as a number.';

  @override
  String get loadCannotBeNegative => 'Load cannot be negative.';

  @override
  String get enterTheEffortValue => 'Enter the effort value.';

  @override
  String get nameTheExercise => 'Name the exercise.';

  @override
  String get atLeastOneImplement => 'At least one implement.';

  @override
  String get anIncrementMustBePositive => 'An increment must be positive.';

  @override
  String get enterAPositiveStep => 'Enter a positive step.';

  @override
  String get repsInReserve => 'Reps in reserve';

  @override
  String get loadPerImplement => 'Load per implement';

  @override
  String get restAfterThisSet => 'Rest after this set';

  @override
  String get enterHowLongTheSet => 'Enter how long the set lasted.';

  @override
  String get repsDonePerSide => 'Reps done per side';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Planned $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext => 'Rest taken before the next set';

  @override
  String get equipment => 'Equipment';

  @override
  String get implementsUsedTogether => 'Implements used together';

  @override
  String get smallestLoadStepOptional => 'Smallest load step (optional)';

  @override
  String get theSmallestChangeYourPlates =>
      'The smallest change your plates, dumbbells or machine allow, remembered for this equipment.';

  @override
  String get loadStep => 'Load step';

  @override
  String get finishWithIncompleteData => 'Finish with incomplete data?';

  @override
  String get leaveWithoutSaving => 'Leave without saving?';

  @override
  String get theLastChangeCouldNot => 'The last change could not be saved.';

  @override
  String get comparedWithAPlanChosen =>
      'Compared with a plan chosen after the workout. Planned values are hints, not results.';

  @override
  String get lastSet => 'Last set';

  @override
  String get templateName => 'Template name';

  @override
  String get betweenExercises => 'Between exercises';

  @override
  String get betweenRounds => 'Between rounds';

  @override
  String get discardChanges => 'Discard changes?';

  @override
  String get yourEditsToThisWorkout =>
      'Your edits to this workout are not saved.';

  @override
  String get estimatedDuration => 'Estimated duration';

  @override
  String get workingSets => 'Working sets';

  @override
  String get estimatedExternalVolume => 'Estimated external volume';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Load raised from $unit to $unit2 after your review (rule v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'The planned workout has no exercises to log from.';

  @override
  String get completedSets => 'Completed sets';

  @override
  String get knownExternalVolume => 'Known external volume';

  @override
  String get updateStrengthSessions2 => 'Update strength sessions?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Upcoming sessions are planned again from today: strength follows your race goals on every strength day, with sessions that vary. Completed and skipped workouts stay; exercises you changed in an upcoming strength session are replaced.';

  @override
  String get thisSessionUsesAnEarlier =>
      'This session uses an earlier strength template. Updated plans vary strength by phase and race goal and use every strength day.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'Estimated 1RM uses Epley and Brzycki on completed working sets of 1–10 reps with a known load, shown as the range between them. It is an estimate, not a tested maximum.';

  @override
  String get localWeather => 'Local weather';

  @override
  String get today => 'Today';

  @override
  String get low => 'Low';

  @override
  String get moderate => 'Moderate';

  @override
  String get overcast => 'Overcast';

  @override
  String get partlyCloudy => 'Partly cloudy';

  @override
  String collapseName(Object name) {
    return 'Collapse $name';
  }

  @override
  String get variableLoads => 'Variable loads';

  @override
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  ) {
    return 'Rule v$strengthProgressionRuleVersion: the last $strengthProgressionMinSessions comparable sessions, every set done at the top of its repetition target with effort recorded and not harder than intended. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Step on your scale before scanning';

  @override
  String get scanning => 'Scanning…';

  @override
  String get pair => 'Pair';

  @override
  String get selectYourAktiiaPWristband =>
      'Select your AKTIIA P… wristband. Place it on the charger to wake it up if not visible.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Measurement interrupted while the app was in the background. Please repeat it.';

  @override
  String get noRecentRrDataWith =>
      'No recent RR data with good contact. Check the strap and repeat the measurement.';

  @override
  String get settlingStayStill => 'Settling · stay still';

  @override
  String get deleteSpotHrvMeasurement => 'Delete spot HRV measurement?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'This removes the recording and its raw RR intervals.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Health stopped answering, so Fjelia disconnected it and no longer reads or writes Health data.\n\nAllow Fjelia again under Settings → Health → Data Access & Devices → Fjelia, then reconnect Apple Health.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'This removes the selected grip reading.';

  @override
  String get hideReminderDiagnostics => 'Hide reminder diagnostics';

  @override
  String get loading => 'Loading…';

  @override
  String get touchTheChartForDetails => 'Touch the chart for details';

  @override
  String get indoor => 'Indoor';

  @override
  String get road => 'Road';

  @override
  String get technical => 'Technical';

  @override
  String get snow => 'Snow';

  @override
  String get pool => 'Pool';

  @override
  String get openWater => 'Open water';

  @override
  String get ambientTemperatureC => 'Ambient temperature °C';

  @override
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  ) {
    return 'Carry about $gels gels ($gelCarbs g carbs each) + $bottles × $bottleMl ml bottles. $drinkCarbs g carbohydrate comes from the drink mix.';
  }

  @override
  String get intakeNotRecorded => 'Intake not recorded';

  @override
  String get loggingDeclinedIntakeUnknown =>
      'Logging declined — intake unknown';

  @override
  String get confirmedNoIntake => 'Confirmed: no intake';

  @override
  String get draft => 'Draft · ';

  @override
  String get actualIntakePerServing => 'Actual intake · per serving';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minute into workout (during only, optional)';

  @override
  String get sodiumMgServingNotSalt => 'Sodium mg / serving (not salt)';

  @override
  String get comfortable => 'Comfortable';

  @override
  String get mildSymptoms => 'Mild symptoms';

  @override
  String get moderateSymptoms => 'Moderate symptoms';

  @override
  String get severeSymptoms => 'Severe symptoms';

  @override
  String get personalNutritionSettings => 'Personal nutrition settings';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Practised carbohydrate tolerance g/h (up to 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Export the monthly report as PDF in the Hilo app, then choose it here. Only the readings are imported; name, e-mail and body data in the report are ignored.';

  @override
  String get nothingNewAllReadingsWere =>
      'Nothing new: all readings were already stored.';

  @override
  String get historyImportIncomplete => 'History import incomplete';

  @override
  String get youCanKeepUsingFjelia =>
      'You can keep using Fjelia, but keep it open: iOS pauses the import when the app is in the background and it continues the next time you open Fjelia. Your plan is calibrated when the import finishes.';

  @override
  String get addYourBirthYearIn =>
      'Add your birth year in Settings → Profile to see your estimate.';

  @override
  String get fitnessAge => 'Fitness Age';

  @override
  String get estLifespan => 'Est. Lifespan';

  @override
  String get delta => 'Delta';

  @override
  String couldNotOpenKey(Object key) {
    return 'Could not open $key';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence is not available on this device. Use Free AI or choose another provider.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Personalised morning/lunch/afternoon/evening summary';

  @override
  String get enterASubject => 'Enter a subject.';

  @override
  String get message => 'Message';

  @override
  String get enterAMessageOfAt => 'Enter a message of at least 10 characters.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (Blood Pressure)';

  @override
  String get renphoBodyScale => 'Renpho (Body Scale)';

  @override
  String get hiloPodCuff => 'Hilo pod / cuff';

  @override
  String disconnectLabel(Object label) {
    return 'Disconnect $label?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'Your saved measurements will remain on this device.';

  @override
  String get notEnoughRecentHeartRate =>
      'Not enough recent heart-rate data to adjust zones.';

  @override
  String get aerobicBase => 'Aerobic Base';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Lactate Threshold';

  @override
  String get birthYearHeightWaist => 'Birth year, height, waist';

  @override
  String get enterAValidValue => 'Enter a valid value';

  @override
  String get birthYear => 'Birth year';

  @override
  String get height => 'Height';

  @override
  String get waist => 'Waist';

  @override
  String get yearsSinceQuit => 'Years since quit';

  @override
  String get cigarettesPerDay => 'Cigarettes per day';

  @override
  String get standardDrinksPerMonth => 'Standard drinks per month';

  @override
  String get enterAValidNumber => 'Enter a valid number';

  @override
  String get enterARaceName => 'Enter a race name';

  @override
  String get useHMmOrH => 'Use h:mm or h:mm:ss, a time you could really run';

  @override
  String get flexibleThePlanMayDrop =>
      'Flexible: the plan may drop this event if it clashes with a more important one.';

  @override
  String get selectARaceDate => 'Select a race date';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'That is ten times (or a tenth of) the usual $likely km. Use $likely km instead?';
  }

  @override
  String get addGoal => 'Add Goal';

  @override
  String get restoreFailed => 'Restore failed';

  @override
  String get replaceLocalData => 'Replace local data?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Restoring this backup replaces all local health and training records. Existing login credentials are kept.';

  @override
  String get openingBackupZip => 'Opening backup ZIP';

  @override
  String get addAFutureRaceGoal => 'Add a future race goal first.';

  @override
  String get deleteAllWorkouts2 => 'Delete all workouts?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'This deletes planned workouts on this phone and on your connected watch platform. Completed activities are kept.';

  @override
  String get regenerateWorkouts2 => 'Regenerate workouts?';

  @override
  String get noRaceGoalsYetAdd =>
      'No race goals yet. Add one or sync from Garmin.';

  @override
  String get deleteRaceGoal => 'Delete race goal?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Deleting failed: $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'All planned workouts deleted. Removed from your platforms: $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Using current location: $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Sleep';

  @override
  String get typeBloodPressure => 'Blood Pressure';

  @override
  String get addHiloBpReportPdf => 'Add Hilo BP report (PDF)';

  @override
  String get hiloCuffBle => 'Hilo Cuff (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / Pulse Oximeter';

  @override
  String get typeWeightScale => 'Weight Scale';

  @override
  String get polarH10HrvMeasurement => 'Polar H10 HRV measurement';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'Sampling would start about $minutes min after your workout ended.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'Sampling started $minutes min after your workout ended.';
  }

  @override
  String get unknown => 'Unknown';

  @override
  String get before => 'Before';

  @override
  String get during => 'During';

  @override
  String get after => 'After';

  @override
  String get enumWarmUp => 'Warm-up';

  @override
  String get enumWorking => 'Working';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Technique';

  @override
  String get enumExternalLoad => 'External load';

  @override
  String get enumBandResistance => 'Band / resistance';

  @override
  String get enumTotalLoad => 'Total load';

  @override
  String get enumPerImplement => 'Per implement';

  @override
  String get enumOneImplement => 'One implement';

  @override
  String get enumBothSides => 'Both sides';

  @override
  String get enumAlternatingTotalReps => 'Alternating, total reps';

  @override
  String get enumPartial => 'Partial';

  @override
  String get enumFailed => 'Failed';

  @override
  String get enumStraightSets => 'Straight sets';

  @override
  String get enumSuperset => 'Superset';

  @override
  String get enumCircuit => 'Circuit';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Before training';

  @override
  String get enumAfterTraining => 'After training';

  @override
  String get enumResting => 'Resting';

  @override
  String get enumSeated => 'Seated';

  @override
  String get enumLyingDown => 'Lying down';

  @override
  String get duringRoutineGelsAreNot =>
      'During: routine gels are not needed for this short/easy session. Drink to thirst.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'During: spread carbohydrate and drinks over small, regular feeds. Count drink carbohydrate in the same total as gels and food.';

  @override
  String get fluidIsAnEditableStarting =>
      'Fluid is an editable starting estimate, not a quota. Use thirst, practised intake and measured sweat losses; do not force extra water.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'After: have carbohydrate and a protein-containing meal. Prioritise refuelling and rehydration when another session is soon.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Swimming: place a labelled bottle on the pool deck and use set breaks for sips or feeds. Pool conditions may differ from outdoor weather.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Running: carry accessible gels/flasks or plan aid-station feeds; practise the same products and timing before racing.';

  @override
  String get servingSizesAndToleranceMust =>
      'Serving sizes and tolerance must be positive.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Enter finite, non-negative measurements.';

  @override
  String get targetsMustBeFiniteAnd =>
      'Targets must be finite and non-negative.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Conditions must be finite or unknown.';

  @override
  String get humidityMustBeBetween0 => 'Humidity must be between 0 and 100%.';

  @override
  String get noIntakeCannotIncludeFood =>
      '“No intake” cannot include food or drinks.';

  @override
  String get addAnItemOrConfirm =>
      'Add an item or confirm that you had no intake.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Each intake needs a product and a valid timing.';

  @override
  String get quantityMustBePositive => 'Quantity must be positive.';

  @override
  String get thisActivityNoLongerExists => 'This activity no longer exists.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'Practised carbohydrate tolerance must not exceed 120 g/h.';

  @override
  String get measuredSweatRateMustBe =>
      'Measured sweat rate must be positive or left unknown.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Increase practised tolerance in Nutrition settings before choosing a higher target.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'Fluid target exceeds your measured sweat rate. Review the measurement or target.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'Elapsed workout time must be positive or left blank.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Intake amounts must be finite and non-negative.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'Selected strategy unavailable. Choose another strategy or no comparison.';

  @override
  String get recordYourWorkoutNutrition => 'Record your workout nutrition';

  @override
  String get addTheFoodAndFluids =>
      'Add the food and fluids you actually consumed in your activity history.';

  @override
  String get logIntake => 'Log intake';

  @override
  String nutritionReminderTitle(String name) {
    return 'New activity: $name';
  }

  @override
  String get nutritionReminderBody => 'Add what you ate and drank.';

  @override
  String get nutritionReminderHrvHint =>
      'Your post-workout HRV hasn\'t been measured yet.';

  @override
  String get in30Minutes => 'In 30 minutes';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Load suggestions cover straight sets with repetitions only.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Needs $strengthProgressionMinSessions recorded sessions of this exercise.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'Recent history is too old for a suggestion.';

  @override
  String get theLastSessionDidNot =>
      'The last session did not use one known load.';

  @override
  String get theLoadChangedBetweenThe =>
      'The load changed between the recent sessions.';

  @override
  String get notEverySetReachedThe =>
      'Not every set reached the top of its repetition target.';

  @override
  String get recordEffortRirOrRpe =>
      'Record effort (RIR or RPE) on the last set to get suggestions.';

  @override
  String get recentSetsWereHarderThan =>
      'Recent sets were harder than intended.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'This workout already has its own load; it stays as set.';

  @override
  String get yourRecentSetsMetThe =>
      'Your recent sets met the progression rule. Set the smallest load step for this equipment to review a load.';

  @override
  String get thisWorkoutNoLongerExists => 'This workout no longer exists.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'This strength plan cannot be read ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 => 'This strength plan cannot be read.';

  @override
  String get addAtLeastOneExercise => 'Add at least one exercise.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'This workout was changed elsewhere. Your edits are kept; reload to see the newer version.';

  @override
  String get thePlanThisWorkoutIs =>
      'The plan this workout is compared with cannot be read.';

  @override
  String get thisLogWasChangedElsewhere =>
      'This log was changed elsewhere. Your entries are kept; reload to see the newer version.';

  @override
  String get thisZipIsNotA => 'This ZIP is not a supported Fjelia backup.';

  @override
  String get theBackupDatabaseIsDamaged => 'The backup database is damaged.';

  @override
  String get invalidBackupData => 'Invalid backup data.';

  @override
  String get backupTablesDoNotMatch => 'Backup tables do not match.';

  @override
  String get invalidBackupColumns => 'Invalid backup columns.';

  @override
  String get migratingOriginalAppBackup => 'Migrating original app backup';

  @override
  String get theOriginalBackupIsMissing =>
      'The original backup is missing required tables.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'Backup format or database version does not match.';

  @override
  String get restoringRecords => 'Restoring records';

  @override
  String get restoringSettings => 'Restoring settings';

  @override
  String get restoreComplete => 'Restore complete';

  @override
  String get effortMustBeANumber => 'Effort must be a number.';

  @override
  String get theDurationEstimateMustBe =>
      'The duration estimate must be positive.';

  @override
  String get restCannotBeNegative => 'Rest cannot be negative.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Enter the repetitions done; the plan has a range.';

  @override
  String get enterTheLoadThePlan => 'Enter the load; the plan has none.';

  @override
  String get enterTheResistanceThePlan =>
      'Enter the resistance; the plan has none.';

  @override
  String get poorSensorContact => 'Poor sensor contact';

  @override
  String get moreThan25FromLocal => 'More than 25% from local median';

  @override
  String get workoutNutrition => 'Workout nutrition';

  @override
  String get postWorkoutFoodAndFluid =>
      'Post-workout food and fluid log reminder';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Post-training HRV measurement reminder';

  @override
  String get rirRunsFrom0To => 'RIR runs from 0 to 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE runs from 1 to 10.';

  @override
  String get repetitionsCannotBeNegative => 'Repetitions cannot be negative.';

  @override
  String get timedWorkMustBeLonger =>
      'Timed work must be longer than zero seconds.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Choose repetitions or timed work, not both.';

  @override
  String get loadMustBeAFinite => 'Load must be a finite, non-negative number.';

  @override
  String get durationCannotBeNegative => 'Duration cannot be negative.';

  @override
  String get hrTimeline => 'HR Timeline';

  @override
  String get dayTrainingLoad => 'Day Training Load';

  @override
  String get weekdayComparison => 'Weekday Comparison';

  @override
  String get weeklyTrainingLoad => 'Weekly Training Load';

  @override
  String get zonePolarization => 'Zone Polarization';

  @override
  String get elevationOverview => 'Elevation Overview';

  @override
  String get trainingMonitor => 'Training Monitor';

  @override
  String get formAtlCtlTsb => 'ATL / CTL / TSB Form';

  @override
  String get trainingPlanProgress => 'Training Plan Progress';

  @override
  String get rhrSleep => 'RHR Sleep';

  @override
  String get hrvSleep => 'HRV Sleep';

  @override
  String get spo2Sleep => 'SpO₂ Sleep';

  @override
  String get respRate => 'Resp Rate';

  @override
  String get stress => 'Stress';

  @override
  String get skinTemp => 'Skin Temp';

  @override
  String get steps => 'Steps';

  @override
  String get tonightsSleep => 'Sleep need';

  @override
  String get activityLog => 'Activity Log';

  @override
  String get activityLog2 => 'Activity log';

  @override
  String get history2 => 'HISTORY';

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
  String get heatAcclimation2 => 'HEAT ACCLIMATION';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'ELEVATION';

  @override
  String get t12WeekHistory => '12-WEEK HISTORY';

  @override
  String get zonePolarization2 => 'ZONE POLARIZATION';

  @override
  String get t5WeekHistory => '5-WEEK HISTORY';

  @override
  String get easy => 'EASY %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones of $recorded activities with HR-zone data';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples reconstructed from recorded HR samples';
  }

  @override
  String get easyZ12ModerateZ3 => 'Easy: Z1–2 · Moderate: Z3 · Hard: Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Activities without HR-zone data are excluded from percentages.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'AVG  $average $unit';
  }

  @override
  String get weekdayComparison2 => 'WEEKDAY COMPARISON';

  @override
  String get trainingPlanProgress2 => 'TRAINING PLAN PROGRESS';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Week $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => '30-MIN TIME TRIAL — LT2';

  @override
  String get run30MinutesAtThe =>
      'Run 30 minutes at the hardest effort you can sustain — controlled, not sprinting. Build into the effort; do not start too fast. The average pace and HR of the final 20 minutes are your LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Record as a normal outdoor run. Start your watch, note the time, run 30 min at race effort.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 min total · flat course · not after hard training';

  @override
  String get doNotStartTooFast => 'Do not start too fast. Aim for even splits.';

  @override
  String get theAppAveragesHrAnd =>
      'The app averages HR and pace over the final 20 minutes of the TT, after the warm-up and first 10 minutes. Select the recorded activity in Calculate.';

  @override
  String get lt2Pace => 'LT2 PACE';

  @override
  String get activityRunningEnoughTimeFor =>
      'Activity (running, enough time for warm-up + 30 min, with HR)';

  @override
  String get selectTheTtActivity => 'Select the TT activity';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Warm-up before TT';

  @override
  String roundMin(Object round) {
    return '$round min';
  }

  @override
  String get clearResults => 'Clear results';

  @override
  String get heartRate2 => 'HEART RATE';

  @override
  String get paceSecKmLowerIs => 'PACE (sec/km — lower is faster)';

  @override
  String get thresholdsFitnessTests => 'Thresholds & Fitness Tests';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'VO₂ Pace';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'Set FTP manually';

  @override
  String get calculateFromAnActivity => 'Calculate from an activity';

  @override
  String get setFtp => 'Set FTP';

  @override
  String get ftpWatts => 'FTP (watts)';

  @override
  String get ftpCyclingThresholdPower => 'FTP — CYCLING THRESHOLD POWER';

  @override
  String get ftpHistory => 'FTP HISTORY';

  @override
  String get updateFromActivity => 'UPDATE FROM ACTIVITY';

  @override
  String get tapAnActivityFtpBest =>
      'Tap an activity — FTP = best 20-min power × 0.95';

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
      'No rides with 20 minutes of continuous power samples.';

  @override
  String get enterFtpManually => 'Enter FTP manually';

  @override
  String get selectTheTestActivity => 'Select the test activity';

  @override
  String get formAtlCtlTsb2 => 'FORM · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen => 'Close training form fullscreen';

  @override
  String get expandTrainingForm => 'Expand training form';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Calculated from the first available load record. Days without recorded load count as zero; earlier training is unknown.';

  @override
  String get trainingMonitor2 => 'TRAINING MONITOR';

  @override
  String get cyclingPowerZones => 'CYCLING POWER ZONES';

  @override
  String get weeklyTrainingLoad2 => 'WEEKLY TRAINING LOAD';

  @override
  String get prevWeek => 'PREV WEEK';

  @override
  String get bySport => 'BY SPORT';

  @override
  String get noActivitiesThisWeek => 'No activities this week';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Garmin Workout · $scheduledDate';
  }

  @override
  String get yourNote => 'Your note';

  @override
  String get askAiCoach => 'Ask FjeliaAI';

  @override
  String get aiSettings => 'AI settings';

  @override
  String get askYourCoach => 'Ask FjeliaAI…';

  @override
  String get sendMessage => 'Send message';

  @override
  String get sendFeedbackOrReportA => 'Send feedback or report a bug';

  @override
  String get addMeasurement2 => 'Add measurement';

  @override
  String get syncLabel2 => 'Sync';

  @override
  String get syncToday => 'Sync Today';

  @override
  String get fullSync1Year => 'Full Sync · 1 year';

  @override
  String get fullSyncComplete => 'Full Sync · Complete';

  @override
  String get syncingYourData => 'Syncing your data…';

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
    return '$weight kg · Fat $bodyFat% · Muscle $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Weather unavailable · Tap to retry';

  @override
  String get weatherSetYourLocation => 'Weather · Set your location';

  @override
  String get t7DayForecast => '7-DAY FORECAST';

  @override
  String get minMax => 'min/max';

  @override
  String get rainMm2 => 'rain mm';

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
    return 'Race goals · $length';
  }

  @override
  String gWk(Object g) {
    return '$g wk';
  }

  @override
  String weeks(Object weeks) {
    return '$weeks';
  }

  @override
  String get weeks2 => 'weeks';

  @override
  String get upcoming => 'UPCOMING';

  @override
  String lengthMoreDays(Object length) {
    return '+ $length more days';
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
  String get plannedCompletedSkipped => '○ Planned   ● Completed   ✕ Skipped';

  @override
  String get heartRate3 => 'Heart rate';

  @override
  String get watts => 'Watts';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'The steps add up to $total; the plan counts $plannedDurationMin min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Typical split for this kind of session; no steps to calculate it from.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label gets each exercise with its sets, reps and loads. Rep ranges, effort and tempo stay in Fjelia.';
  }

  @override
  String get markAsRest => 'Mark as Rest';

  @override
  String get changeSport => 'Change sport';

  @override
  String get replacementSport => 'Replacement sport';

  @override
  String get replacementLoadNote =>
      'Duration, planned heart-rate zones and load target are preserved. Pace and power targets are adapted to the new sport.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'The original workout will be removed from these training calendars: $platforms.';
  }

  @override
  String get applySportChange => 'Plan replacement workout';

  @override
  String get restoreWorkout => 'Restore workout';

  @override
  String get skipThisWorkout => 'Skip this workout?';

  @override
  String get previousWeek => 'Previous week';

  @override
  String get backToThisWeek => 'Back to this week';

  @override
  String get thisWeek => 'This week';

  @override
  String get nextWeek => 'Next week';

  @override
  String get today2 => 'TODAY';

  @override
  String get route => 'ROUTE';

  @override
  String get feedback => 'Feedback';

  @override
  String get plannedWorkout => 'Planned Workout';

  @override
  String get delete => 'Delete';

  @override
  String get chatAi => 'Chat AI';

  @override
  String get trainingLoad => 'Training Load';

  @override
  String get dayTrainingLoad2 => 'DAY TRAINING LOAD';

  @override
  String get trimp => ' TRIMP';

  @override
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter) {
    return '$scoreBefore → $scoreAfter';
  }

  @override
  String get temperatureOverTime => 'TEMPERATURE OVER TIME';

  @override
  String roundh(Object round) {
    return '${round}h';
  }

  @override
  String get timeInHrZones => 'Time in HR zones';

  @override
  String get route2 => 'Route';

  @override
  String get start => 'Start';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return '$toUpperCase$substring Briefing';
  }

  @override
  String get chatWithAiAboutThis => 'Chat with AI about this briefing';

  @override
  String get whyThisRecommendation => 'Why this recommendation?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get updating => 'Updating';

  @override
  String get resting => 'RESTING';

  @override
  String get noTimedReadings => 'No timed readings';

  @override
  String get avg => 'AVG';

  @override
  String get peak => 'PEAK';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return '$avgHeartRate bpm avg';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Time-weighted average over recorded periods. Gaps without readings are excluded.';

  @override
  String get previousHeartRatePeriod => 'Previous heart-rate period';

  @override
  String get nextHeartRatePeriod => 'Next heart-rate period';

  @override
  String get avgHr => 'Avg HR';

  @override
  String get restingHr => 'Resting HR';

  @override
  String get both => 'Both';

  @override
  String averagelabelFixedMs(Object averageLabel, Object fixed) {
    return '$averageLabel $fixed ms';
  }

  @override
  String get measureWithPolarH10 => 'Measure with Polar H10';

  @override
  String get ms => 'ms';

  @override
  String get noWorkoutInThisPeriod =>
      'No workout in this period has a comparable before and after pair.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Each workout counts once; this describes your pairs, it does not score them.';
  }

  @override
  String get workoutFinished => 'Workout finished?';

  @override
  String get yourWorkoutIsNotIn =>
      'Your workout is not in Fjelia yet. If it ended, say when, and the reminder can follow its real end. Otherwise it appears once your watch syncs.';

  @override
  String get workoutFinished2 => 'Workout finished';

  @override
  String get theWorkoutMustStartAfter =>
      'The workout must start after the measurement and end after it started, not in the future.';

  @override
  String daysDAvg(Object days) {
    return '$days D AVG';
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
  String get previousPeriod => 'Previous period';

  @override
  String get nextPeriod => 'Next period';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'Overnight HRV reflects recovery. Compare your readings with your own baseline over time.';

  @override
  String get moveThisWorkout => 'MOVE THIS WORKOUT';

  @override
  String get pickDate => 'Pick date';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Moved from $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'HRV around this workout';

  @override
  String get measureAfterTraining => 'Measure after training';

  @override
  String get measureAgain => 'Measure again';

  @override
  String get explainWithAi => 'Explain with AI';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Before ended $preGap ahead of the start.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length further measurement(s) after this workout are kept as extra observations.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'No HRV measurement recorded around this workout.';

  @override
  String get measureHrv => 'Measure HRV';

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
      'A description of this pair, not a score for the workout.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Not enough comparable workouts yet, $eligible of $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Not enough comparable workouts yet ($eligible of $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Your $eligible similar workouts · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Middle half $q1Ms to $q3Ms ms · median $medianMs ms · this workout $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'easy';

  @override
  String get allOut => 'all out';

  @override
  String workoutProfileDescription(Object description) {
    return 'Workout profile: $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'No activities in this period';

  @override
  String get enableHeatAcclimationInTraining =>
      'Enable heat acclimation in Training settings.';

  @override
  String get noElevationThisWeek => 'No elevation this week';

  @override
  String get noActivitiesSynced => 'No activities synced';

  @override
  String get noHrZoneData => 'No HR-zone data';

  @override
  String get easyJogGetHrElevated => 'Easy jog — get HR elevated, legs loose';

  @override
  String get fastestSustainablePaceLikeA =>
      'Fastest sustainable pace — like a 30-min race';

  @override
  String get walkCardiacRecovery => 'Walk — cardiac recovery';

  @override
  String get selectTheTtActivityFirst => 'Select the TT activity first.';

  @override
  String get calculating => 'Calculating…';

  @override
  String get calculateLt2 => 'Calculate LT2';

  @override
  String get enterFtpBetween30And => 'Enter FTP between 30 and 1000 W.';

  @override
  String get aerobicThreshold => 'Aerobic Threshold';

  @override
  String get functionalThresholdPower => 'Functional Threshold Power';

  @override
  String get estimated => 'Estimated';

  @override
  String get afterWarmingUpRunFive =>
      'After warming up, run five minutes at your fastest sustainable effort. Record the run with speed or distance data.';

  @override
  String get recordAtLeast40Minutes =>
      'Record at least 40 minutes of steady running at a constant effort. The test compares heart rate in each half to estimate aerobic drift.';

  @override
  String get theFastestFiveMinuteWindow =>
      'The fastest five-minute window provides your VO2max pace.';

  @override
  String get noResultYet => 'No result yet';

  @override
  String get calculateVo2maxPace => 'Calculate VO2max pace';

  @override
  String get calculateLt1 => 'Calculate LT1';

  @override
  String get loading2 => 'Loading';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get noTrainingHistory => 'No training history';

  @override
  String get fitnessCtl => 'Fitness (CTL)';

  @override
  String get fatigueAtl => 'Fatigue (ATL)';

  @override
  String get formTsb => 'Form (TSB)';

  @override
  String get noHistory => 'No history';

  @override
  String get fresh => 'Fresh';

  @override
  String get optimal => 'Optimal';

  @override
  String get neutral => 'Neutral';

  @override
  String get tired => 'Tired';

  @override
  String get veryFatigued => 'Very Fatigued';

  @override
  String get garminRunningVo2max => 'Garmin running VO2max';

  @override
  String get garminCyclingVo2max => 'Garmin cycling VO2max';

  @override
  String get aerobicThreshold2 => 'Aerobic threshold';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Drift $drift% · $at';
  }

  @override
  String get activityHours => 'Activity hours';

  @override
  String get activityKm => 'Activity km';

  @override
  String get tap5MinuteMaxTest => 'Tap · 5-minute max test';

  @override
  String get setFtpToCalculatePower => 'Set FTP to calculate power zones';

  @override
  String get cyclingPowerZones2 => 'Cycling power zones';

  @override
  String get setFtpToCalculatePower2 => 'Set FTP to calculate power zones.';

  @override
  String get endurance => 'Endurance';

  @override
  String get threshold => 'Threshold';

  @override
  String get anaerobic => 'Anaerobic';

  @override
  String get whatExplainsThisRise => 'What explains this rise?';

  @override
  String get whatExplainsThisDrop => 'What explains this drop';

  @override
  String get whatExplainsThisRise2 => 'What explains this rise';

  @override
  String get editsAreKeptInFjelia =>
      'Edits are kept in Fjelia as a local copy for this date. The workout on Garmin is not changed.';

  @override
  String get howDoIExecuteThis => 'How do I execute this workout?';

  @override
  String shareHealthContextWithName(Object name) {
    return 'Share health context with $name?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Your message and a health/training summary will be sent to this cloud AI provider. Names and GPS are excluded from the generated summary.';

  @override
  String get couldNotGetAReply =>
      'Could not get a reply. Check your AI settings and try again.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Ask about your recovery, training, or today’s plan.';

  @override
  String get noSyncYet => 'No sync yet';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Last sync: $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Season: with trade-offs';

  @override
  String get seasonNeedsYourDecision => 'Season: needs your decision';

  @override
  String get seasonCannotBeCombined => 'Season: cannot be combined';

  @override
  String get seasonProvisional => 'Season: provisional';

  @override
  String get season => 'Season';

  @override
  String get allGoalsFit => 'All goals fit.';

  @override
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal) {
    return 'Goal $targetFinishSeconds$goal';
  }

  @override
  String estEstimateestimate2(Object estimate, Object estimate2) {
    return 'Est. $estimate$estimate2';
  }

  @override
  String doneDoneby(Object doneBy) {
    return 'Done · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Garmin Workout · $workout';
  }

  @override
  String get moveAnyway => 'Move anyway?';

  @override
  String get wattsNeedYourFtpSet =>
      'Watts need your FTP: set it under Load, Thresholds.';

  @override
  String get mainTargetInWattsFrom =>
      'Main target in watts from your FTP, heart rate as the guide.';

  @override
  String get mainTargetHeartRateWatts =>
      'Main target heart rate, watts are not set on the watch.';

  @override
  String get taperPhase => 'Taper phase';

  @override
  String get recoverySession => 'Recovery session';

  @override
  String get closeToYourEvent => 'Close to your event';

  @override
  String get noWorkoutStructureAvailable => 'No workout structure available.';

  @override
  String get aerobic => 'Aerobic';

  @override
  String get pushAgainToUpdateYour =>
      'Push again to update your watch calendar.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Workout sent to $label';
  }

  @override
  String get updating2 => 'Updating…';

  @override
  String pushToLabel(Object label) {
    return 'Push to $label';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Share exercise list for $label';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Share workout for $label';
  }

  @override
  String get whyNothingIsAddedTo => 'Why? Nothing is added to make it up.';

  @override
  String get workout => 'Workout';

  @override
  String get recordedActivityLinkedToThis =>
      'Recorded activity linked to this workout';

  @override
  String get matchedToTheRecordedWorkout =>
      'Matched to the recorded workout start';

  @override
  String get matchedByWorkoutNameSport =>
      'Matched by workout name, sport and date';

  @override
  String get matchedBySportDateAnd => 'Matched by sport, date and duration';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plan $plannedMinutes min';
  }

  @override
  String get maxHr => 'Max HR';

  @override
  String get trainingLoad2 => 'Training load';

  @override
  String get active => 'Active';

  @override
  String get avgPace => 'Avg pace';

  @override
  String get avgSpeed => 'Avg speed';

  @override
  String get avgPower => 'Avg power';

  @override
  String get elevation2 => 'Elevation';

  @override
  String get altitude => 'Altitude';

  @override
  String get explainMyHrvBeforeAnd =>
      'Explain my HRV before and after this workout. What is comparable, what is not, and what is still unknown?';

  @override
  String get deleteActivity => 'Delete activity?';

  @override
  String get removeThisActivityFromThe =>
      'Delete this activity? It stays deleted, also after your devices sync again. You can restore it in Settings under Recently deleted.';

  @override
  String get howDidThisSessionGo =>
      'How did this session go, and what does it mean for my next days?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Current $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings => 'Set up in Training settings';

  @override
  String get couldNotLoadHeatData =>
      'Could not load heat data — tap for details';

  @override
  String get loadingHeatHistory => 'Loading heat history…';

  @override
  String get noHeatDataYet => 'No heat data yet';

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
      'Target unavailable — sync training history';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'Workout qualified for heat accumulation.';

  @override
  String get workoutDidNotAddHeat => 'Workout did not add heat accumulation.';

  @override
  String get performanceTime => 'Performance / Time';

  @override
  String get performanceDistance => 'Performance / Distance';

  @override
  String get noRecordedRoute => 'No recorded route';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get fitRoute => 'Fit route';

  @override
  String get fullscreenMap => 'Fullscreen map';

  @override
  String get openstreetmapContributors2 => 'OpenStreetMap contributors';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence is unavailable. Showing a non-AI summary.';

  @override
  String get generateAiBriefing => 'Generate AI briefing?';

  @override
  String get retryAiBriefing => 'Retry AI briefing';

  @override
  String get generateBriefing => 'Generate briefing';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Discuss this briefing with me and suggest the next best action.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return 'Why this recommendation? Which of my figures and which gaps in the data led to it, and what would change it?\n\n$text';
  }

  @override
  String get avg2 => 'Avg';

  @override
  String get peak2 => 'Peak';

  @override
  String get notEnoughContinuousReadingsFor =>
      'Not enough continuous readings for an average.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Recorded coverage: ${inHours}h ${inMinutes}min · Time-weighted average';
  }

  @override
  String get lying => 'Lying';

  @override
  String get noHrvReadingsInThis => 'No HRV readings in this period';

  @override
  String get overnightHrvComesFromYour =>
      'Overnight HRV comes from your watch, spot readings from the Polar H10 (RMSSD). The methods differ: compare trends, not single values.';

  @override
  String get noReadings => 'No readings';

  @override
  String get whenDidTheWorkoutStart => 'When did the workout start?';

  @override
  String get whenDidItEnd => 'When did it end?';

  @override
  String get last3Months => 'Last 3 months';

  @override
  String get lastYear => 'Last year';

  @override
  String lastDaysDays(Object days) {
    return 'Last $days days';
  }

  @override
  String get monthView => 'Month view';

  @override
  String get syncing => 'Syncing';

  @override
  String get trendUnavailable => 'Trend unavailable';

  @override
  String get stable => 'Stable';

  @override
  String get increasing => 'Increasing';

  @override
  String get decreasing => 'Decreasing';

  @override
  String get unclear => 'Unclear';

  @override
  String get notComparable => 'Not comparable';

  @override
  String get waitingForAfter => 'Waiting for after';

  @override
  String get afterOnly => 'After only';

  @override
  String get waitingForTheActualWorkout =>
      'Waiting for the actual workout end.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Reminder around $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'Reminder is due. Measure when you are ready.';

  @override
  String get thisReminderIsNoLonger =>
      'This reminder is no longer current. Open the workout to view your measurements.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Before $fixed milliseconds. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'After $fixed milliseconds';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Change $deltaMs milliseconds, $deltaPercent percent.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'No pre-training measurement recorded.';

  @override
  String get notMeasuredYet => 'Not measured yet';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Left out of the comparison: $excludedTotal workouts ($c).';
  }

  @override
  String get notFromThisWorkout => 'Not from this workout';

  @override
  String get useAsBefore => 'Use as before';

  @override
  String get useAsAfter => 'Use as after';

  @override
  String get beforeNotMeasured => 'Before · not measured';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Before · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Workout · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'After · not measured yet';

  @override
  String afterTolocal(Object toLocal) {
    return 'After · $toLocal';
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
    return 'Your similar workouts ($eligible, $toLocal–$toLocal2): median $medianMs ms, middle half $q1Ms to $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => 'How hard did it feel? (RPE)';

  @override
  String get loadMetric => 'Load';

  @override
  String get clearAction => 'Clear';

  @override
  String get routeFinish => 'Finish';

  @override
  String get month2 => 'MONTH';

  @override
  String get week2 => 'WEEK';

  @override
  String get quarter => 'QUARTER';

  @override
  String get year => 'YEAR';

  @override
  String get easy3 => 'EASY';

  @override
  String get mod => 'MOD';

  @override
  String get hard => 'HARD';

  @override
  String get protocol => 'PROTOCOL';

  @override
  String get calculate => 'CALCULATE';

  @override
  String get warmUp => 'WARM-UP';

  @override
  String get coolDown => 'COOL-DOWN';

  @override
  String get ftpCycling => 'FTP cycling';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'THIS WEEK · SO FAR';

  @override
  String get duration2 => 'DURATION';

  @override
  String get distance2 => 'DISTANCE';

  @override
  String get sport2 => 'SPORT';

  @override
  String get repeatSets => 'REPEAT SETS';

  @override
  String get aboutThisWorkout => 'ABOUT THIS WORKOUT';

  @override
  String get workoutStructure => 'WORKOUT STRUCTURE';

  @override
  String get health2 => 'HEALTH';

  @override
  String get high2 => 'HIGH';

  @override
  String get elevated => 'ELEVATED';

  @override
  String get normal => 'NORMAL';

  @override
  String get tomorrow => 'TOMORROW';

  @override
  String get skipped2 => 'SKIPPED';

  @override
  String get weeklyPlan => 'WEEKLY PLAN';

  @override
  String get activityLog3 => 'ACTIVITY LOG';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'SKIPPED · $toUpperCase';
  }

  @override
  String get primaryZone => 'PRIMARY ZONE';

  @override
  String get coachingCues => 'COACHING CUES';

  @override
  String get targets => 'TARGETS';

  @override
  String get adaptation => 'ADAPTATION';

  @override
  String get done2 => 'DONE';

  @override
  String get notRecorded2 => 'NOT RECORDED';

  @override
  String get planned => 'PLANNED';

  @override
  String get extra => 'EXTRA';

  @override
  String get optimal2 => 'OPTIMAL';

  @override
  String get qualified => 'QUALIFIED';

  @override
  String get temp => 'TEMP';

  @override
  String get humidity2 => 'HUMIDITY';

  @override
  String get pressure => 'PRESSURE';

  @override
  String get wetBulb => 'WET BULB';

  @override
  String get paceMinKm => 'PACE (min/km)';

  @override
  String get speedKmH => 'SPEED (km/h)';

  @override
  String get elevationM => 'ELEVATION (m)';

  @override
  String get powerW => 'POWER (W)';

  @override
  String get performanceTime2 => 'PERFORMANCE / TIME';

  @override
  String get performanceDistance2 => 'PERFORMANCE / DISTANCE';

  @override
  String get load2 => 'LOAD';

  @override
  String get day2 => 'DAY';

  @override
  String get allTime => 'ALL-TIME';

  @override
  String get hrvAroundThisWorkout2 => 'HRV around this workout. ';

  @override
  String get lowReserve => 'LOW RESERVE';

  @override
  String get goodReserve => 'GOOD RESERVE';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Latest reading at $toLocal';
  }

  @override
  String get weeklyAvg => 'WEEKLY AVG';

  @override
  String get monthlyAvg => 'MONTHLY AVG';

  @override
  String get systolic2 => 'SYSTOLIC';

  @override
  String get diastolic2 => 'DIASTOLIC';

  @override
  String get hourlyVariation => 'HOURLY VARIATION';

  @override
  String get dailyVariation => 'DAILY VARIATION';

  @override
  String get sys2 => 'SYS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'BLUETOOTH DEVICES';

  @override
  String get accountsServices => 'ACCOUNTS & SERVICES';

  @override
  String get flowLoginOptional => 'FLOW LOGIN (OPTIONAL)';

  @override
  String get polarFlowLogin => 'POLAR FLOW LOGIN';

  @override
  String get raceGoal => 'RACE GOAL';

  @override
  String get experienceLevel => 'EXPERIENCE LEVEL';

  @override
  String get weeklySchedule2 => 'WEEKLY SCHEDULE';

  @override
  String get sessionsPerDay2 => 'SESSIONS PER DAY';

  @override
  String get aboutYou => 'ABOUT YOU';

  @override
  String get yourActivities2 => 'YOUR ACTIVITIES';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Latest reading at $timestamp';
  }

  @override
  String get poorSleep => 'POOR SLEEP';

  @override
  String get fairSleep => 'FAIR SLEEP';

  @override
  String get goodSleep => 'GOOD SLEEP';

  @override
  String get hoursOfSleep => 'HOURS OF SLEEP';

  @override
  String get sleepNeeded => 'SLEEP NEEDED';

  @override
  String get deepSleep => 'DEEP SLEEP';

  @override
  String get sleepRem => 'REM SLEEP';

  @override
  String get sleepEfficiency => 'EFFICIENCY';

  @override
  String get sleepFellAsleep => 'FELL ASLEEP';

  @override
  String get sleepWokeUp => 'WOKE UP';

  @override
  String get exercises2 => 'EXERCISES';

  @override
  String get strengthSummary => 'STRENGTH SUMMARY';

  @override
  String get strengthDraft => 'STRENGTH · DRAFT';

  @override
  String get strengthFinishedWithGaps => 'STRENGTH · FINISHED WITH GAPS';

  @override
  String get strength2 => 'STRENGTH';

  @override
  String get wind => 'WIND';

  @override
  String get sun2 => 'SUN';

  @override
  String get cloud => 'CLOUD';

  @override
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt) {
    return 'Data: $source · Updated $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'NOW';

  @override
  String get awake => 'AWAKE';

  @override
  String get light => 'LIGHT';

  @override
  String get deep2 => 'DEEP';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'HTTP clients';

  @override
  String get gpsLocation => 'GPS location';

  @override
  String get hdlCholesterol => 'HDL Cholesterol';

  @override
  String get ldlCholesterol => 'LDL Cholesterol';

  @override
  String get raceName => 'RACE NAME';

  @override
  String get mtb => 'MTB';

  @override
  String get distanceKm => 'DISTANCE (km)';

  @override
  String get priority => 'PRIORITY';

  @override
  String get elevationGainM => 'ELEVATION GAIN (m)';

  @override
  String get targetTime => 'TARGET TIME';

  @override
  String get raceDate => 'RACE DATE';

  @override
  String get participation => 'PARTICIPATION';

  @override
  String get whatIWantFromIt => 'WHAT I WANT FROM IT';

  @override
  String periodTimeline(Object period) {
    return '$period TIMELINE';
  }

  @override
  String get tabPlan => 'PLAN';

  @override
  String get tabLoad => 'LOAD';

  @override
  String get tabCoach => 'COACH';

  @override
  String get hrDriftTestLt1 => 'HR DRIFT TEST — LT1';

  @override
  String get asSentByGarmin => 'AS SENT BY GARMIN';

  @override
  String get noData2 => 'NO DATA';

  @override
  String get noTarget => 'NO TARGET';

  @override
  String get noHeatLoad => 'NO HEAT LOAD';

  @override
  String get hrBpm => 'HR (bpm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'AI briefing unavailable. Showing a non-AI summary.';

  @override
  String get uvIndex2 => 'UV INDEX';

  @override
  String get aiBriefing => 'AI Briefing';

  @override
  String get uiFrameworkByGoogle => 'UI framework by Google';

  @override
  String get unableToLoadData => 'Unable to load data';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Recovery $recovery / 100. Sleep $sleep / 100. Today’s training load is $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Morning briefing';

  @override
  String get lunchBriefing => 'Lunch briefing';

  @override
  String get afternoonBriefing => 'Afternoon briefing';

  @override
  String get eveningBriefing => 'Evening briefing';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence could not produce a usable answer: it repeated itself or your data. Try rephrasing the question, or choose another AI provider in the settings.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence could not answer. Please try again.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence is not available on this device.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence rejected the request’s language. Try a short question in English. Also check the language settings for iPhone and Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence could not fit this request. Try a shorter question.';

  @override
  String get messageTooLongForApple =>
      'This message is too long for Apple Intelligence. Shorten it and send again.';

  @override
  String get vo2maxRunning => 'VO₂max running';

  @override
  String get vo2maxCycling => 'VO₂max cycling';

  @override
  String get vo2maxPaceLabel => 'VO₂max pace';

  @override
  String get lt1Threshold => 'LT1 threshold';

  @override
  String get lt2Threshold => 'LT2 threshold';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value h previous week';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km previous week';
  }

  @override
  String get thirtyMinuteTimeTrial => '30-minute time trial';

  @override
  String thirtyMinTtDate(Object date) {
    return '30-min TT · $date';
  }

  @override
  String get yesterday2 => 'YESTERDAY';

  @override
  String get briefHeadGreen => 'You are well recovered.';

  @override
  String get briefHeadYellow => 'You are carrying some strain.';

  @override
  String get briefHeadRed => 'You are clearly under strain.';

  @override
  String briefMain(Object reasons) {
    return 'Main reasons: $reasons.';
  }

  @override
  String get briefAllClear => 'None of your values shows a warning sign.';

  @override
  String get briefAdviceGreen => 'Train as planned.';

  @override
  String get briefAdviceYellow => 'Keep your plan but add no extra intensity.';

  @override
  String get briefAdviceRed =>
      'Recovery comes first: take an easy day or rest.';

  @override
  String get briefProposalShorter =>
      'Fjelia suggests making today\'s sessions shorter and easier; take a look at the proposal.';

  @override
  String get briefProposalRest =>
      'Fjelia suggests dropping a session today; take a look at the proposal.';

  @override
  String get briefProposalReplan =>
      'Fjelia suggests rebuilding your training plan; take a look at the proposal.';

  @override
  String get briefReasonHrvLow => 'low sleep HRV';

  @override
  String get briefReasonHrvHigh => 'high sleep HRV';

  @override
  String get briefReasonRhrUp => 'raised resting heart rate';

  @override
  String get briefReasonRhrDown => 'low resting heart rate';

  @override
  String get briefReasonSleepShort => 'too little sleep';

  @override
  String get briefReasonSleepGood => 'sleep need met';

  @override
  String get briefReasonEnergyLow => 'low energy';

  @override
  String get briefReasonEnergyHigh => 'good energy';

  @override
  String get briefReasonStressHigh => 'high stress';

  @override
  String get briefReasonRespHigh => 'raised breathing rate';

  @override
  String get briefReasonSpo2Low => 'low blood oxygen';

  @override
  String get briefReasonSkinTempOff => 'unusual skin temperature';

  @override
  String get briefReasonFormTired => 'accumulated training fatigue';

  @override
  String get briefReasonFormVeryTired => 'very high training fatigue';

  @override
  String get briefReasonFormFresh => 'fresh and rested';

  @override
  String get briefTrainingHrvUp => 'Your HRV rose after training, a good sign.';

  @override
  String get briefTrainingHrvDown =>
      'Your HRV fell after training, a less good sign.';

  @override
  String get reminderNeedsNotifications =>
      'The reminder needs notifications. Allow them for Fjelia in the system settings, then switch it on again.';

  @override
  String get whatDidYouHave => 'What did you have?';

  @override
  String get intakeSomething => 'I had something';

  @override
  String get intakeNothing => 'Nothing';

  @override
  String get totalIntake => 'Total intake';

  @override
  String get carbsLabel => 'Carbs';

  @override
  String get fluidLabel => 'Fluid';

  @override
  String get sodiumLabel => 'Sodium';

  @override
  String get caffeineLabel => 'Caffeine';

  @override
  String get detailsOptional => 'Details (optional)';

  @override
  String atMinute(Object minute) {
    return 'minute $minute';
  }

  @override
  String get nothingAddedYet =>
      'Nothing added yet. Add what you ate or drank, or choose “Nothing”.';

  @override
  String get followFocusWeek => 'What should I focus on this week?';

  @override
  String get followRecoveryTrend => 'How is my recovery trending?';

  @override
  String get followLoadTooHigh => 'Is my training load too high?';

  @override
  String get followImproveSleep => 'What would improve my sleep?';

  @override
  String get followIntervalsFeel => 'How should the intervals feel?';

  @override
  String get followTiredToday => 'What if I feel tired today?';

  @override
  String get followEatBefore => 'What should I eat before it?';

  @override
  String get followAdjustToday => 'Should I adjust it today?';

  @override
  String get followNextDays => 'What does it mean for my next days?';

  @override
  String get followCompareSimilar =>
      'How does it compare with similar sessions?';

  @override
  String get followRecover => 'What should I do to recover?';

  @override
  String get followIntensityRight => 'Was the intensity right?';

  @override
  String get statusPlanned => 'Planned';

  @override
  String get statusAdapted => 'Adapted';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusRest => 'Rest';

  @override
  String loadValue(Object value) {
    return '$value load';
  }

  @override
  String get actIntensityEasy => 'That was an easy aerobic session.';

  @override
  String get actIntensityModerate => 'That was a moderate session.';

  @override
  String get actIntensityHard => 'That was a hard session.';

  @override
  String get actIntensityUnknown => 'That session is logged.';

  @override
  String get actLenLonger => 'It was longer than your similar sessions.';

  @override
  String get actLenShorter => 'It was shorter than your similar sessions.';

  @override
  String get actLoadHigher => 'The load was higher than usual.';

  @override
  String get actLoadLower => 'The load was lower than usual.';

  @override
  String get actLoadSame => 'The load was about the same as usual.';

  @override
  String get actHrLower =>
      'Your heart rate was lower than usual, so it felt easier.';

  @override
  String get actHrHigher =>
      'Your heart rate was higher than usual, so it felt harder.';

  @override
  String get actAdviceUnknown => 'Plan your next days by how you feel.';

  @override
  String briefOutlookRest(Object days) {
    return 'With about $days easy days your form is back in the optimal range.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'First $first ($firstWhen), then $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'First $first, then $second, ideally a few hours apart.';
  }

  @override
  String get briefOutlookLongRest =>
      'Your form needs more than a few easy days to recover.';

  @override
  String get briefOutlookPlanTired =>
      'Following the plan keeps your form low for the next days.';

  @override
  String get localQwen => 'Qwen3.5 · local';

  @override
  String get localModelDescription =>
      'Optional Qwen3.5, 4-bit MLX. Download once, then use chat and briefings on this device without an API key. Your health data stays on this device.';

  @override
  String localModelSizeMb(Object megabytes) {
    return '$megabytes MB download · additional memory is needed while running.';
  }

  @override
  String get localModelDownload => 'Download model';

  @override
  String get localModelResumeDownload => 'Resume download';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total MB';
  }

  @override
  String get localModelInstalled => 'Downloaded · available offline';

  @override
  String get localModelRemove => 'Delete model';

  @override
  String get localModelUnsupported =>
      'This MLX model needs an iPhone with iOS 17 or later and an A14 or newer chip. Older devices are not supported.';

  @override
  String get localModelMemoryUnsupported =>
      'This device does not have enough memory to run the local model.';

  @override
  String get localModelDownloadFailed =>
      'Download failed. Try again; completed files are kept.';

  @override
  String get localModelDownloadFirst =>
      'Download Qwen in Settings → AI & More first.';

  @override
  String get localModelContextTooLong =>
      'This conversation is too long for the local model. Start a new chat or shorten your question.';

  @override
  String get localModelBusy =>
      'The local model is answering another request. Try again shortly.';

  @override
  String get localModelInterrupted =>
      'Local generation was interrupted. Keep Fjelia open and try again.';

  @override
  String get localModelCouldNotAnswer =>
      'The local model could not answer. Check the model in Settings → AI & More and try again.';

  @override
  String get localModelBriefingUnavailable =>
      'Local AI briefing unavailable. Showing the app\'s summary.';

  @override
  String get localModelInfo => 'Model details & licence';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Requires at least $gigabytes GB of device memory.';
  }

  @override
  String get localModelIPhone18 => '4B is available on iPhone 18 and later.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'There are $count training sessions planned for today.',
      one: 'There is 1 training session planned for today.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'The model\'s answer conflicts with the data. Here is Fjelia\'s summary:';

  @override
  String get coachSevenDayAverage => '7-day average';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Sleep need: $need h; shortfall: $shortfall h.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Current form (TSB): $value points.';
  }

  @override
  String get aiOnboardingStep => 'Step 2 of 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nYour way.';

  @override
  String get aiOnboardingSubtitle =>
      'Turn your health data into insights for better training and recovery.';

  @override
  String get aiOnboardingChoose => 'SET UP FJELIAAI';

  @override
  String get aiOnboardingFreeDetail => 'Free · No AI account needed';

  @override
  String get aiOnboardingFreeBody => 'Cloud AI for training and recovery.';

  @override
  String get aiOnboardingRecommended => 'Recommended';

  @override
  String get aiOnboardingOnDevice => 'On your device';

  @override
  String get aiOnboardingLocalBody => 'Your AI requests stay on this device.';

  @override
  String get aiOnboardingUnavailable => 'Currently unavailable';

  @override
  String get aiOnboardingMore => 'More AI models';

  @override
  String get aiOnboardingMoreBody => 'Local Qwen or your own cloud provider';

  @override
  String get aiOnboardingConsent =>
      'Cloud requests only after your confirmation.';

  @override
  String get aiOnboardingError =>
      'Your AI choice could not be saved or loaded. Please try again.';

  @override
  String get aiOnboardingWithout => 'Continue without AI';

  @override
  String get aiOnboardingConfigure => 'Set up model';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Continue with $provider';
  }

  @override
  String get aiOnboardingChangeLater =>
      'You can change this anytime in Settings.';

  @override
  String get creditsAndLicenses => 'Credits & licenses';

  @override
  String get bioAgeActivity => 'Activity';

  @override
  String get bioAgeActivityBasis => 'Activity data · last 7 days';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes minutes of endurance activity (watch and workouts)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes walking minutes estimated from steps';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Data for $days of 7 days';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Assumption: 100 steps ≈ 1 walking minute. Daily step totals do not reveal pace or intensity. Reported minutes take priority each day; that day’s steps are not counted again.';

  @override
  String get bioAgeActivityIncomplete =>
      'Activity data is missing. An activity contribution in years is calculated only when all 7 days have data.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'Activity includes estimated walking time.';

  @override
  String get bioAgeActivityUnknownLabel => 'Activity data is incomplete';

  @override
  String get mixTitle => 'Mix a drink';

  @override
  String get mixMyBottle => 'Mix my bottle';

  @override
  String get mixRecipes => 'Recipes';

  @override
  String get mixIngredients => 'Ingredients';

  @override
  String get mixAddIngredient => 'Add ingredient';

  @override
  String get mixBottle => 'Bottle';

  @override
  String get mixFilledWithWater => 'topped up with water';

  @override
  String mixPerBottle(String ml) {
    return 'per $ml ml bottle';
  }

  @override
  String get mixStrength => 'Strength';

  @override
  String get mixRatio => 'Glucose : fructose';

  @override
  String get mixGlucose => 'Glucose';

  @override
  String get mixFructose => 'Fructose';

  @override
  String get mixGlucoseOnly => 'Glucose only';

  @override
  String get mixGentle => 'Easy on the stomach – up to 8 %.';

  @override
  String get mixStrong => 'Concentrated – only with a trained gut.';

  @override
  String get mixTooStrong => 'Very concentrated – add water.';

  @override
  String get mixNoFructoseHint =>
      'Glucose only: above about 60 g carbohydrate per hour, add fructose (sugar) – around 2:1 is absorbed better.';

  @override
  String get mixFructoseHeavyHint =>
      'More fructose than glucose can upset the stomach – add maltodextrin or dextrose.';

  @override
  String get mixSpoonNote =>
      'Spoon sizes vary. Weigh your spoon once, or use grams for exact values.';

  @override
  String get mixTooMuchLiquid =>
      'Juice and cola alone are more than the bottle holds – make the bottle bigger.';

  @override
  String get mixAddToIntake => 'Add to intake';

  @override
  String get mixUseAsBottle => 'Use as my bottle';

  @override
  String get mixDefaultName => 'Drink mix';

  @override
  String get mixEmpty => 'Pick a recipe or add an ingredient.';

  @override
  String get mixRemove => 'Remove';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Saved as your bottle: $carbs g carbohydrate per $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodextrin';

  @override
  String get mixSugar => 'Sugar';

  @override
  String get mixDextrose => 'Dextrose';

  @override
  String get mixHoney => 'Honey';

  @override
  String get mixSalt => 'Salt';

  @override
  String get mixOrangeJuice => 'Orange juice';

  @override
  String get mixAppleJuice => 'Apple juice';

  @override
  String get mixCola => 'Cola';

  @override
  String get unitTspLevel => 'level tsp';

  @override
  String get unitTspHeaped => 'heaped tsp';

  @override
  String get unitTbspLevel => 'level tbsp';

  @override
  String get unitTbspHeaped => 'heaped tbsp';

  @override
  String get unitPinch => 'pinch';

  @override
  String get unitTsp => 'tsp';

  @override
  String get unitTbsp => 'tbsp';

  @override
  String get mixRecipeMaltoSugar => 'Malto + sugar 2:1';

  @override
  String get mixRecipeJuice => 'Juice spritzer';

  @override
  String get mixRecipeJuicePlus => 'Juice spritzer + malto';

  @override
  String get mixRecipeCola => 'Cola spritzer';

  @override
  String get missedWorkoutTitle => 'Still on your plan today';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. Still today, move it or skip it?';
  }

  @override
  String get stillToday => 'Still today';

  @override
  String get moveWorkoutAction => 'Move…';

  @override
  String get missedWorkoutChannel => 'Missed workouts';

  @override
  String get missedWorkoutChannelDescription =>
      'Evening reminder of planned workouts still open that day';

  @override
  String get missedWorkoutReminder => 'Missed workout reminder';

  @override
  String get missedWorkoutReminderSubtitle =>
      'In the evening, if a planned workout is still open';

  @override
  String get moveWithinDays => 'Move within';

  @override
  String daysN(int count) {
    return '$count days';
  }

  @override
  String get notificationsAreOff =>
      'Notifications are off for Fjelia. Allow them to get this reminder.';

  @override
  String get openNotificationSettings => 'Open notification settings';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get openWorkoutToday => 'Still open today';

  @override
  String get checkingForWorkout => 'Looking for your workout…';

  @override
  String get alreadyDone => 'Already done ✓';

  @override
  String get alreadyDoneBody =>
      'Your workout was recorded. Nothing left to do today.';

  @override
  String get dropIt => 'Drop it';

  @override
  String askCoachSends(String provider) {
    return 'Sends your training summary to $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI is thinking…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI could not answer. The suggestion above still holds.';

  @override
  String get whySkip => 'Why skip it?';

  @override
  String get skipReasonIllness => 'Illness';

  @override
  String get skipReasonInjury => 'Injury or pain';

  @override
  String get skipReasonFatigue => 'Fatigue';

  @override
  String get skipReasonNoTime => 'No time';

  @override
  String get skipReasonTravel => 'Travel';

  @override
  String get skipReasonConditions => 'Conditions';

  @override
  String get skipReasonMyChoice => 'My choice';

  @override
  String get onbReminderTitle => 'Stay on track';

  @override
  String get onbReminderSubtitle =>
      'If a planned workout is still open in the evening, Fjelia reminds you once, so you can still do it, move it or skip it.';

  @override
  String get onbExampleWorkout => 'Easy run (45 min)';

  @override
  String get onbReminderToggle => 'Evening reminder';

  @override
  String get onbReminderTime => 'Remind me at';

  @override
  String get onbReminderFootnote =>
      'You can change this any time in Settings → Training.';

  @override
  String get nowLabel => 'now';

  @override
  String get coachSuggests => 'FjeliaAI suggests';

  @override
  String get suggestionLabel => 'Suggestion';

  @override
  String get askCoachShort => 'Ask FjeliaAI';

  @override
  String get otherDay => 'Other day';

  @override
  String get skipEllipsis => 'Skip…';

  @override
  String get pickADay => 'Tap a day above';

  @override
  String get dayDoesNotFit => 'That day doesn’t fit the plan.';

  @override
  String get planUpdated => 'Plan updated';

  @override
  String get missedTodayTag => 'missed today';

  @override
  String summaryMove(String day) {
    return 'Move it to $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Move it to $day, indoors – rain is forecast.';
  }

  @override
  String get summaryDropEasy =>
      'Drop it – an easy session isn’t worth making up.';

  @override
  String summaryDropNoDay(int days) {
    return 'Drop it – no day fits in the next $days days.';
  }

  @override
  String get tagIndoor => 'indoor';

  @override
  String get tagEasier => 'easier';

  @override
  String get tagRecovery => 'recovery';

  @override
  String summaryMoveEasier(String day) {
    return 'Move it to $day, a bit easier – it sits next to a hard day.';
  }

  @override
  String get briefRestDayToday => 'Today is a planned rest day.';

  @override
  String briefAwayToday(String kind) {
    return 'Entered for today: $kind, no training.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Entered for tomorrow: $kind, no training.';
  }

  @override
  String get briefRestDayTomorrow => 'Tomorrow is a planned rest day.';

  @override
  String briefBackFrom(String kind) {
    return 'First week after $kind: keep it easy and short.';
  }

  @override
  String get restDayPlannedNote => 'Recovery is part of your plan.';

  @override
  String get restDayTitle => 'Rest day';

  @override
  String get importActivityFile => 'Import activity file';

  @override
  String get activityFileImportHint =>
      'FIT, GPX or TCX files (also zipped, as Garmin Connect exports them) from a bike computer, Zwift, Strava or another app. You can also share a file to Fjelia from the Files app or the share sheet.';

  @override
  String get chooseActivityFiles => 'Choose files';

  @override
  String get chooseOtherFiles => 'Choose other files';

  @override
  String get activityFileUnreadable => 'Not a readable activity file';

  @override
  String get activityFileAlreadyImported => 'Already imported';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Already in Fjelia from $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count activities',
      one: 'Import $count activity',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities imported.',
      one: '$count activity imported.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'File';

  @override
  String get dfaAlpha1Title => 'Aerobic threshold (DFA α1)';

  @override
  String get dfaHrvt1 => 'Aerobic threshold (HRVT1)';

  @override
  String get dfaHrvt2 => 'Anaerobic threshold (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % of the session below your aerobic threshold (α1 ≥ 0.75).';
  }

  @override
  String get dfaNoThreshold =>
      'The session didn\'t cross a threshold clearly. A ramp, or a session that builds from easy to hard, gives an estimate.';

  @override
  String get dfaNoProgression =>
      'No threshold estimate: not a progression. Thresholds come only from sessions that build from easy to hard, e.g. 10 min warm-up, then a little faster every 3 min.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats beats · $artifacts % artifacts';
  }

  @override
  String get dfaArtifactsHigh =>
      'Many artifacts: check that the chest strap sits firmly and the electrodes are moist.';

  @override
  String get dfaExplainer =>
      'From the beat-to-beat data of a chest strap. α1 near 1 is easy, 0.75 marks the aerobic threshold, 0.5 the anaerobic one. An estimate, not a lab test.';

  @override
  String get thresholdOrderNote =>
      'Fjelia works out LT1 and LT2 from your training by itself and compares every source: first your training and the app\'s own tests, then your watch, then DFA α1 over several sessions, then the Polar profile and formulas. Nothing changes until you apply it.';

  @override
  String thresholdInUse(String value) {
    return 'In use: $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Suggested: $value from $source';
  }

  @override
  String get keepCurrent => 'Keep current';

  @override
  String get lt2Cycling => 'LT2 · Cycling';

  @override
  String get thresholdSourceTt => '30-minute time trial';

  @override
  String get thresholdSourceDrift => 'HR drift test';

  @override
  String get thresholdSourceDfaRamp => 'DFA α1 ramp test';

  @override
  String get rampTestsSetting => 'Ramp test in the plan';

  @override
  String get rampTestsSettingHint =>
      'About every 4 weeks, at the end of a recovery week: thresholds from DFA α1. Only with a chest strap.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count sessions',
      one: 'DFA α1, $count session',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP from rides';

  @override
  String get thresholdSourcePolarProfile => 'Polar profile';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 bpm';

  @override
  String get thresholdFormulaMaxHr => '77 % of max HR';

  @override
  String get thresholdStale => 'older than 6 months';

  @override
  String get thresholdsCoachLocked =>
      'Your coach manages your thresholds, so they can\'t be changed here.';

  @override
  String get mediaTitle => 'Photos & videos';

  @override
  String get mediaAdd => 'Add';

  @override
  String get mediaFromLibrary => 'Choose from library';

  @override
  String get mediaTakePhoto => 'Take photo';

  @override
  String get mediaRecordVideo => 'Record video';

  @override
  String mediaAdding(int done, int total) {
    return 'Adding $done of $total…';
  }

  @override
  String get mediaMoveEarlier => 'Move earlier';

  @override
  String get mediaMoveLater => 'Move later';

  @override
  String get mediaDeleteTitle => 'Delete from Fjelia?';

  @override
  String get mediaDeleteMessage =>
      'This removes the photo or video from Fjelia. The original in your photo library stays.';

  @override
  String get mediaAddFailed => 'Some files couldn\'t be added.';

  @override
  String get mediaHint => 'Tap to view, hold to move or delete.';

  @override
  String get mediaShareCard => 'Share as card';

  @override
  String get mediaShareCardHint =>
      'Drag the panel or the route to move them. Pinch and drag the photo to frame it; double-tap resets it.';

  @override
  String get shareGymPhoto => 'Gym photo';

  @override
  String get shareWithoutPhoto => 'Without photo';

  @override
  String get shareStyleGlass => 'Glass';

  @override
  String get shareStylePoster => 'Poster';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Neon';

  @override
  String get shareStyleSticker => 'Sticker';

  @override
  String get shareStyleReceipt => 'Receipt';

  @override
  String get shareStyleKpop => 'K-Pop';

  @override
  String get shareStylePixel => 'Pixel';

  @override
  String get shareStyleRobot => 'Robot';

  @override
  String get shareStyleScifi => 'Sci-Fi';

  @override
  String get shareStyleCard => 'Trading card';

  @override
  String get shareStyleComic => 'Comic';

  @override
  String get shareStyleOutdoor => 'Outdoor';

  @override
  String get shareStyleHolo => 'Holo card';

  @override
  String get shareStyleHoloFull => 'Full-art card';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Rain in about $minutes min';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Raining now · dry in about $minutes min';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Raining now, for at least $minutes min';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Dry for the next $minutes min';
  }

  @override
  String get sunAndMoon => 'Sun & moon';

  @override
  String get moonNew => 'New moon';

  @override
  String get moonWaxingCrescent => 'Waxing crescent';

  @override
  String get moonFirstQuarter => 'First quarter';

  @override
  String get moonWaxingGibbous => 'Waxing gibbous';

  @override
  String get moonFull => 'Full moon';

  @override
  String get moonWaningGibbous => 'Waning gibbous';

  @override
  String get moonLastQuarter => 'Last quarter';

  @override
  String get moonWaningCrescent => 'Waning crescent';

  @override
  String moonLit(int percent) {
    return '$percent % lit';
  }

  @override
  String daylightLength(int hours, int minutes) {
    return '$hours h $minutes min daylight';
  }

  @override
  String h10Battery(int level) {
    return 'Battery $level %';
  }

  @override
  String get h10BatteryUnknown => 'Battery not read yet';

  @override
  String h10BatteryChecked(String date) {
    return 'Checked $date';
  }

  @override
  String get h10BatteryLowHint => 'Low: replace the CR2025 coin cell soon.';

  @override
  String get h10BatteryCheck => 'Check battery';

  @override
  String get h10BatteryUnreachable =>
      'The H10 didn\'t answer. Put it on (or wet the contacts) and try again.';

  @override
  String get shareRaceCalendar => 'Share race calendar';

  @override
  String get raceSeasonTitle => 'My race season';

  @override
  String get raceShareStylePoster => 'Poster';

  @override
  String get raceShareStyleTickets => 'Tickets';

  @override
  String get raceShareStyleTimeline => 'Neon timeline';

  @override
  String get raceShareStyleMagazine => 'Magazine';

  @override
  String get raceShareShowTarget => 'Show target times';

  @override
  String get bpOptimal => 'OPTIMAL';

  @override
  String get bpHighNormal => 'HIGH NORMAL';

  @override
  String get bpLow => 'LOW';

  @override
  String get bpLowHint =>
      'Low blood pressure: only a concern if you feel dizzy or light-headed.';

  @override
  String get waistCircumference => 'Waist circumference';

  @override
  String get hipOptional => 'Hip (optional)';

  @override
  String get waistToHeightRatio => 'Waist-to-height ratio';

  @override
  String get waistToHipRatio => 'Waist-to-hip ratio';

  @override
  String get waistRiskLow => 'Very slim';

  @override
  String get waistRiskHealthy => 'Healthy';

  @override
  String get waistRiskIncreased => 'Increased risk';

  @override
  String get waistRiskHigh => 'High risk';

  @override
  String get waistHowToMeasure =>
      'Measure in the morning, standing, after breathing out: waist midway between the lowest rib and the top of the hip bone, hip at the widest point.';

  @override
  String get waistNeedsHeight => 'Add your height in Settings → Profile.';

  @override
  String get waistNeedsHip => 'Measure your hip once for the WHR.';

  @override
  String get waistSyncsProfile =>
      'The newest measurement is also your waist in Settings.';

  @override
  String get waistChange30d => '30 days';

  @override
  String get waistChange90d => '90 days';

  @override
  String get waistChange1y => '1 year';

  @override
  String get waistDeleteText => 'This removes the selected waist measurement.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · hip $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Hip $hip cm';
  }

  @override
  String get whtrTargetHint => 'Keep your waist under half your height.';

  @override
  String get noWaistYet => 'No waist measured yet.';

  @override
  String get enterValidWaist => 'Enter a waist and hip between 20 and 300 cm.';

  @override
  String get waistFromProfile => 'From your profile, not dated';

  @override
  String get phaseBase => 'BASE';

  @override
  String get phaseBuild => 'BUILD';

  @override
  String get phasePeak => 'PEAK';

  @override
  String get phaseTaper => 'TAPER';

  @override
  String get phaseRecovery => 'RECOVERY';

  @override
  String get phaseRace => 'RACE';

  @override
  String get sessionTypeKey => 'KEY';

  @override
  String get sessionTypeLong => 'LONG';

  @override
  String get sessionTypeRecovery => 'RECOVERY';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'ENDURANCE';

  @override
  String get sessionTypeStrength => 'STRENGTH';

  @override
  String get sessionTypeYoga => 'YOGA';

  @override
  String get sessionStatusCompleted => 'COMPLETED';

  @override
  String get sessionStatusAdapted => 'ADAPTED';

  @override
  String get stepWarmUp => 'Warm-up';

  @override
  String get stepCoolDown => 'Cool-down';

  @override
  String get stepRecovery => 'Recovery';

  @override
  String get stepRest => 'Rest';

  @override
  String get stepInterval => 'Interval';

  @override
  String get stepWorkout => 'Workout';

  @override
  String stepRepeat(int n) {
    return '$n× repeat';
  }

  @override
  String get stepOpenEnded => 'Open-ended';

  @override
  String stepSeconds(int n) {
    return '$n sec';
  }

  @override
  String get objectiveOptionalVariety =>
      'Optional variety you chose in the settings';

  @override
  String get objectiveStrengthSupport => 'Strength to support your training';

  @override
  String get objectiveRecoveryCore => 'Core and stability in the recovery week';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervals for $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return 'Steady quality $sport for $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return 'Easy $sport: recovery around $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return 'Easy endurance $sport for $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return 'Long $sport for $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'The week holds $minutes min, too little for a long $sport for $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'The week holds $hours h, too little for $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'Not enough training days for $what.';
  }

  @override
  String get altMoveOneEvent => 'Move one of the events';

  @override
  String get altMarkOneCancelled => 'Mark one as cancelled';

  @override
  String altMakePriorityB(String goal) {
    return 'Make $goal priority B';
  }

  @override
  String altSkipGoal(String goal) {
    return 'Skip $goal';
  }

  @override
  String altTreatAsTraining(String goal) {
    return 'Treat $goal as a training event';
  }

  @override
  String altControlledEffort(String goal) {
    return 'Ride $goal as a controlled effort';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a and $b are on the same day. Only one can be raced.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a and $b are both priority A, $gap days apart. Recovery after the first and sharpening for the second need $more more days than that.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a and $b are $gap days apart and overlap by $overlap days. $skip is marked flexible: dropping it would free the weeks before the other event.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a and $b are $gap days apart: recovery after the first overlaps sharpening for the second by $overlap days. The lower priority preparation is limited to protect the other.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a and $b are $gap days apart. Recovery and sharpening fit with $spare days to spare, so any setback leaves no room.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'In $n of $of weeks the weekly time cannot hold the full long sessions of every goal, so they are shortened together.';
  }

  @override
  String seasonAlternating(int n) {
    return 'In $n weeks the week cannot hold every long session; the sports take turns.';
  }

  @override
  String seasonLongAway(int n) {
    return 'In $n weeks a long session of over two and a half hours sits away from its usual day, because of your rest days and the other sessions.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n sessions you moved sit on an event day or the rest day before it. The plan keeps them where you put them.',
      one: '1 session you moved sits on an event day or the rest day before it. The plan keeps it where you put it.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n sessions were left out because the workouts chosen for them ran longer than the time left in the week.',
      one: '1 session was left out because the workouts chosen for it ran longer than the time left in the week.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n hard sessions you moved sit in the easy days after an event. The plan keeps them where you put them.',
      one: '1 hard session you moved sits in the easy days after an event. The plan keeps it where you put it.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'Event weeks count the event as training, so the rest of the week is lighter.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'In $n weeks the training days do not hold every protected session: $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'There is no recent $sport in your history, so the plan for the $priority goal is provisional.';
  }

  @override
  String get zoneRecovery => 'Recovery';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'Sent to $provider. Kept in Fjelia only: $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Pace guide $low to $high';
  }

  @override
  String get paceGuideFromGoal => ', estimated from your goal';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · goal pace on the flat $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'Heart rate decides.';

  @override
  String get moveKeyRestDay => 'rest day';

  @override
  String get moveKeyEvent => 'event';

  @override
  String get moveKeyEasyOnly => 'easy only';

  @override
  String get moveKeyHasSession => 'has a session';

  @override
  String get calendarCompleted => 'Completed';

  @override
  String get calendarPlanned => 'Planned';

  @override
  String get recentlyDeleted => 'Recently deleted';

  @override
  String get recentlyDeletedExplain =>
      'Deleted activities stay deleted, also when your devices sync again. Restore one to bring it back; its source then sends route and curves again where it still has them.';

  @override
  String get noDeletedActivities => 'No deleted activities.';

  @override
  String activityDeleted(String name) {
    return '$name deleted';
  }

  @override
  String activityRestored(String name) {
    return '$name restored';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name restored with its totals; its source no longer sends route and curves.';
  }

  @override
  String deletedOn(String date) {
    return 'deleted $date';
  }

  @override
  String get restore => 'Restore';

  @override
  String get coachWhyThisToday => 'Why this workout today?';

  @override
  String get coachHowDidItGo => 'How did this session go?';

  @override
  String get coachWhyRestDay => 'Why is this a rest day?';

  @override
  String get coachWhatInstead => 'What should I do instead?';

  @override
  String get newChat => 'New chat';

  @override
  String weekOfPlanned(String duration) {
    return 'of $duration planned';
  }

  @override
  String get weekDoneNothingPlanned => 'completed · no workouts planned';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration dropped';
  }

  @override
  String get importTitle => 'Import';

  @override
  String get stravaArchive => 'Strava archive';

  @override
  String get stravaArchiveZip => 'Strava archive (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Your whole Strava history with routes and photos';

  @override
  String get stravaIntro =>
      'Bring your whole Strava history to Fjelia: activities with route, heart rate and power, and their photos.';

  @override
  String get stravaHowTo =>
      'On strava.com: Settings → My Account → Download or delete your account → Request your archive. Strava emails you a ZIP; choose it here as it is, without unpacking it.';

  @override
  String get stravaChooseZip => 'Choose ZIP';

  @override
  String get stravaReading => 'Reading the archive…';

  @override
  String get stravaNotArchive =>
      'This ZIP is not a Strava account archive: activities.csv is missing.';

  @override
  String stravaFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities found',
      one: '1 activity found',
    );
    return '$_temp0';
  }

  @override
  String stravaWithFiles(int count) {
    return '$count with a recording (route and curves)';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return '$photos photos, $videos videos';
  }

  @override
  String stravaAlready(int count) {
    return '$count duplicates, already in Fjelia or twice in Strava: only their missing photos are added';
  }

  @override
  String stravaDeletedSkip(int count) {
    return '$count deleted earlier, skipped';
  }

  @override
  String stravaNew(int count) {
    return '$count new';
  }

  @override
  String stravaStorage(int mb) {
    return 'about $mb MB for photos and videos';
  }

  @override
  String get stravaPrivacy =>
      'Everything is read on this device. Nothing is uploaded, and no Strava login is needed.';

  @override
  String stravaImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count activities',
      one: 'Import 1 activity',
    );
    return '$_temp0';
  }

  @override
  String get stravaImporting => 'Importing Strava archive';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Activities: $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities imported',
      one: '1 activity imported',
    );
    return '$_temp0';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Photos: $count imported';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Duplicates: $count skipped';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Deleted earlier: $count skipped';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Errors: $count';
  }

  @override
  String get stravaKeepOpen =>
      'You can use the app meanwhile. Keep Fjelia open until the import is finished.';

  @override
  String get stravaComplete => 'Strava import complete';

  @override
  String get stravaPartial => 'Strava import incomplete';

  @override
  String get stravaCancelled => 'Strava import cancelled';

  @override
  String get stravaShowErrors => 'Show errors';

  @override
  String get stravaAgainHint =>
      'Importing the same archive again adds only what is still missing.';

  @override
  String get renameActivity => 'Rename activity';

  @override
  String get activityTitleLabel => 'Title';

  @override
  String get activityTitleKept =>
      'Your title stays when the activity syncs again. It only changes in Fjelia, not on the platform it came from.';

  @override
  String originalTitle(String name) {
    return 'Original: $name';
  }

  @override
  String get useOriginalTitle => 'Use original title';

  @override
  String get loadOlderActivities => 'Load older activities';

  @override
  String get noOlderActivities => 'No older activities';

  @override
  String get maxSpeed => 'Max speed';

  @override
  String get caloriesLabel => 'Calories';

  @override
  String get activityDescription => 'Description';

  @override
  String get nightCurves => 'Night curves';

  @override
  String get noPhaseTimeline =>
      'This watch does not provide when each sleep stage happened, only the totals above. These are the HRV and stress it measured through the night.';

  @override
  String get stagesEstimated =>
      'Estimated by Fjelia from the HRV and stress your COROS watch measured overnight. The stage totals are COROS\'s own; when each stage happened is an approximation.';

  @override
  String get nightCurvesBasis =>
      'The HRV and stress measured overnight. The stage estimate above is built from them.';

  @override
  String get swimShort =>
      'Water is generally sufficient. No energy gels needed: a normal meal before and after covers this swim.';

  @override
  String get swimPoolLong =>
      'Consider a carbohydrate-containing drink during longer breaks between sets, particularly if the session is intensive. Gels are not needed in the pool.';

  @override
  String get swimOpenFeeds =>
      'Plan carbohydrate and fluid intake around the available feeding opportunities (boat, kayak, shore). Avoid relying on nutrition you cannot reach safely during the swim.';

  @override
  String get swimOpenUnsupported =>
      'No feeds during an unsupported swim: fuel well beforehand, keep the swim within what that covers, and refuel right after.';

  @override
  String get swimOpenFeedsUnknown =>
      'Open water: set whether feeds are possible (supported or unsupported) under Edit strategy.';

  @override
  String get swimFluidPool =>
      'Hydration matters in the pool too: you sweat less in water than on land, but not nothing. Keep a labelled bottle on the deck and drink in set breaks.';

  @override
  String get swimFluidOpen =>
      'Air forecasts do not give the water temperature, and cold water dulls thirst: drink before the start, at every feed and right after.';

  @override
  String get swimBeforeAfter =>
      'Before: a familiar carbohydrate meal 1–4 h ahead. After: about 1 g carbohydrate per kg with 20–25 g protein; if you weighed yourself, drink about 1.5 l per kg lost, with some sodium.';

  @override
  String get swimNoDuration =>
      'No planned duration: water at the pool edge is enough for most swims; add a carbohydrate drink only for swims over 90 minutes.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'No gels. Bottle at the pool edge: $bottles × $bottleMl ml; $drinkCarbs g carbohydrate comes from the drink mix.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'No gels while swimming. At feeds: $bottles × $bottleMl ml; $drinkCarbs g carbohydrate comes from the drink mix.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Per 20 minutes, at a break or feed: about $carbs g carbs and $fluid ml.';
  }

  @override
  String get feedsLabel => 'Feeds (open water)';

  @override
  String get feedsSupported => 'Supported (boat, kayak, shore)';

  @override
  String get feedsUnsupported => 'Unsupported';

  @override
  String get feedsUnknown => 'Not known';

  @override
  String get ecgTitle => 'ECG';

  @override
  String get ecgChooseDevice => 'Choose Polar H10';

  @override
  String get ecgStart => 'Record ECG';

  @override
  String get ecgStopSave => 'Stop and save';

  @override
  String get ecgImport => 'Import ECG file';

  @override
  String get ecgHistory => 'ECG history';

  @override
  String get ecgWaveform => 'Waveform';

  @override
  String get ecgReport => 'Report';

  @override
  String get ecgExportCsv => 'Export waveform (CSV)';

  @override
  String get ecgExportMetadata => 'Export ECG metadata';

  @override
  String get ecgExportOriginal => 'Share original file';

  @override
  String get ecgRecording => 'Recording ECG';

  @override
  String get ecgRecordingDate => 'Recording date and time';

  @override
  String get ecgLinkedWorkout => 'Linked workout';

  @override
  String get ecgIndependent => 'No linked workout';

  @override
  String get ecgNoRecordings => 'No ECG recordings yet.';

  @override
  String ecgSamples(int count) {
    return '$count samples';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count signal gaps';
  }

  @override
  String get ecgDeleteConfirm =>
      'Permanently delete this recording and its original file?';

  @override
  String get ecgDescription =>
      'Record with Polar H10, import CSV waveforms or keep PDF reports.';

  @override
  String get ecgPrivacy =>
      'Stored on this device and included in your backups. Raw signals are not sent to FjeliaAI.';

  @override
  String get ecgLimitations =>
      'For personal recording and review. ECG-derived HRV and signal quality are not validated here; no diagnosis or recovery score is calculated.';

  @override
  String get ecgImportLimitations =>
      'Garmin and Apple Watch PDF exports are reports. Waveforms require CSV columns time_seconds (or time_ms) and ecg_uv (or ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Report only. No raw waveform samples are available. Share the original file to view the report.';

  @override
  String get indoorTitle => 'Indoor Training';

  @override
  String get indoorEquipment => 'Fitness equipment';

  @override
  String get indoorChooseEquipment => 'Choose equipment';

  @override
  String get indoorChooseHeartRate => 'Choose heart-rate sensor';

  @override
  String get indoorStart => 'Start recording';

  @override
  String get indoorPause => 'Pause recording';

  @override
  String get indoorFinish => 'Finish and save';

  @override
  String get indoorSaved => 'Saved to activity history';

  @override
  String get indoorExportFit => 'Share FIT activity';

  @override
  String get indoorUnfinished => 'Unfinished recordings';

  @override
  String get indoorReviewResume => 'Review or resume';

  @override
  String get indoorDiscard => 'Discard recording';

  @override
  String get indoorDiscardConfirm =>
      'Permanently discard this unfinished recording?';

  @override
  String get indoorExternalHeartRate => 'Use external heart-rate sensor';

  @override
  String get indoorEquipmentHeartRate =>
      'Off: use heart rate from the equipment';

  @override
  String get indoorCurrentInterval => 'Current interval';

  @override
  String get indoorNextInterval => 'Next interval';

  @override
  String get indoorPlanComplete => 'Planned intervals complete';

  @override
  String get indoorAuthorizeControl => 'Allow equipment control';

  @override
  String get indoorManualOverride => 'Use manual control';

  @override
  String get indoorAutoPower => 'Follow interval power automatically';

  @override
  String get indoorApplyTarget => 'Apply target';

  @override
  String get indoorDescription =>
      'Connect Bluetooth FTMS equipment and record an indoor workout.';

  @override
  String get indoorKeepOpen =>
      'Recording continues when you switch apps or lock the screen. Pause stops recording metrics; use the equipment controls to pause the machine.';

  @override
  String get indoorFitHint =>
      'Save the FIT file or open it in a compatible training app using the share sheet.';

  @override
  String get indoorNoEquipment =>
      'No FTMS equipment found. Wake the machine and enable its Bluetooth connection.';

  @override
  String get indoorControlPrompt =>
      'Allow Fjelia to change targets for this session? Stay near the machine controls. You can switch to manual control at any time.';

  @override
  String get indoorTreadmillSafety =>
      'Attach the safety key and stay near the controls. Confirm only small changes, up to 0.5 km/h or 1% incline. Use the machine controls for larger changes.';

  @override
  String get recordingTime => 'Recording time';

  @override
  String get recordingSpeed => 'Speed';

  @override
  String get recordingPower => 'Power';

  @override
  String get recordingCadence => 'Cadence / stroke rate';

  @override
  String get recordingIncline => 'Incline';

  @override
  String get recordingResistance => 'Resistance';

  @override
  String get recordingSource => 'Source';

  @override
  String get recordingNext => 'Next step';

  @override
  String get recordingConnecting => 'Connecting';

  @override
  String get recordingReconnecting => 'Reconnecting';

  @override
  String get recordingInterrupted => 'Interrupted';

  @override
  String get recordingPaused => 'Paused';

  @override
  String get indoorMatrixReadOnly =>
      'Matrix treadmill recording only. Use the console for speed and incline; remote control has not been verified for this model.';

  @override
  String ecgCoverage(String value) {
    return '$value% sample coverage';
  }

  @override
  String get recordingBeforeRestore =>
      'Finish the device recording before restoring a backup.';

  @override
  String get gymTitle => 'Gym treadmills';

  @override
  String get gymDescription =>
      'Record with your phone, import xID workouts, or scan the console summary.';

  @override
  String get gymDirectConnection => 'Direct connection';

  @override
  String get gymConsoleSupport =>
      'Connection options depend on the console. An older Matrix console may support xID instead of live Bluetooth data.';

  @override
  String get gymFindEquipment => 'Find gym equipment';

  @override
  String get gymLiveAvailable =>
      'This console can send workout data directly to Fjelia.';

  @override
  String get gymLiveUnavailable =>
      'No supported live workout data found. Import xID workouts or save a console summary.';

  @override
  String get gymSpeedOnly =>
      'Speed and cadence are available. This connection does not provide incline or remote control.';

  @override
  String get gymUseMachine => 'Use this machine';

  @override
  String get gymConnectionReport => 'Connection report';

  @override
  String get gymShareReport => 'Share connection report';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Import treadmill workouts saved by your gym’s xID network.';

  @override
  String get gymPortal => 'Gym Netpulse portal';

  @override
  String get gymPortalHelp =>
      'Enter the Netpulse portal address provided by your gym.';

  @override
  String get gymPasscode => 'xID passcode';

  @override
  String get gymSessionHelp =>
      'Your session is stored securely. Your passcode is not saved.';

  @override
  String get gymAutoSync => 'Sync xID workouts automatically';

  @override
  String gymLastDays(int days) {
    return 'Last $days days';
  }

  @override
  String get gymLoadWorkouts => 'Load workouts';

  @override
  String get gymNoWorkouts => 'No treadmill workouts found for this period.';

  @override
  String gymSkipped(int count) {
    return '$count unreadable workouts skipped.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count workouts imported; $duplicates duplicates skipped.';
  }

  @override
  String get gymSummary => 'Treadmill summary';

  @override
  String get gymSummaryDescription =>
      'Photograph the final console screen, then review the values before saving.';

  @override
  String get gymTakePhoto => 'Take photo';

  @override
  String get gymChoosePhoto => 'Choose photo';

  @override
  String get gymReview =>
      'Check the units, start time and values. Photos are read on your phone. Only the workout summary is saved.';

  @override
  String get gymStartTime => 'Workout start';

  @override
  String get gymDurationHelp => 'Enter mm:ss or hh:mm:ss, for example 30:00.';

  @override
  String get gymDistanceUnit => 'Distance unit';

  @override
  String get gymCalories => 'Calories';

  @override
  String get manualRecordTitle => 'Record activity';

  @override
  String get manualRecordDescription =>
      'Record an activity with optional GPS, ECG and heart rate. Recording continues when you switch apps or lock the screen, until you press Pause or Stop.';

  @override
  String get manualTreadmill => 'Treadmill run';

  @override
  String get manualChooseH10 => 'Choose Polar H10';

  @override
  String get manualRecordEcg => 'Record ECG with Polar H10';

  @override
  String get manualChooseHelp =>
      'Choose a Polar H10 to record ECG and heart rate.';

  @override
  String manualEcgSegments(int count) {
    return 'Linked ECG segments: $count';
  }

  @override
  String get manualEcgInterrupted =>
      'ECG stopped. The activity timer is still running.';

  @override
  String get manualRestartEcg => 'Restart ECG recording';

  @override
  String get manualFinalDistance => 'Final distance (optional)';

  @override
  String get manualDiscardNote =>
      'Discard this activity? ECG recordings stay in ECG history.';

  @override
  String get manualRecordHeartRate => 'Record heart rate';

  @override
  String get manualChooseHr => 'Choose a heart-rate sensor';

  @override
  String get manualHrWithEcg => 'Uses the same H10 connection as ECG.';

  @override
  String get manualRecordGps => 'Record GPS route and distance';

  @override
  String get manualGpsHelp =>
      'For outdoor activities. Allow precise location to record your route with the screen off.';

  @override
  String get manualGpsWaiting => 'Waiting for an accurate GPS fix';

  @override
  String manualGpsAccuracy(int meters) {
    return 'GPS accuracy: $meters m';
  }

  @override
  String get manualRecordBp => 'Include blood pressure readings';

  @override
  String get manualBpHelp =>
      'Shows Hilo, Aktiia and Health readings taken during this recording, including after later syncs.';

  @override
  String get manualBpUnavailable =>
      'Blood pressure readings could not be loaded.';

  @override
  String get manualBpEmpty =>
      'No blood pressure readings during this recording.';

  @override
  String get manualHrDisconnected => 'Heart-rate sensor disconnected.';

  @override
  String get manualReconnectHr => 'Reconnect heart-rate sensor';

  @override
  String get manualBackgroundNotification =>
      'Recording continues with the screen off';

  @override
  String get ecgAskCoach => 'Discuss with FjeliaAI';

  @override
  String get ecgCoachWarningTitle => 'Not medical advice';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI is not a doctor and cannot make a diagnosis. A chest-strap ECG has only one lead: it cannot rule out a heart attack or other heart disease, and the analysis can be wrong.\n\nChest pain or pressure, shortness of breath, pain in the arm, jaw or back, cold sweat or fainting: call 999 or 112 now. Do not wait for an answer from the AI.\n\nThe analysed figures and 10 seconds of the raw signal go to the AI model chosen in AI settings.';

  @override
  String get ecgCoachUnderstood => 'I understand';

  @override
  String get ecgCoachBanner =>
      'Not medical advice. The AI is not a doctor and cannot rule out a heart attack. Emergency: call 999 or 112.';

  @override
  String get ecgCoachCardTitle => 'ECG pre-analysis';

  @override
  String get statusMeasured => 'Measured';

  @override
  String get ecgQuestionOverview => 'What does my ECG show?';

  @override
  String get ecgQuestionRhythm => 'Is my heart rhythm regular?';

  @override
  String get ecgQuestionDoctor => 'Should a doctor look at this?';

  @override
  String get ecgFollowSymptoms => 'Which symptoms mean I should see a doctor?';

  @override
  String get ecgFollowRiskFactors => 'How do my risk factors change this?';

  @override
  String get ecgFollowTraining => 'Can I train normally?';

  @override
  String get ecgFollowBetterRecording => 'How do I record a better ECG?';

  @override
  String get manualTreadmillConnect =>
      'Connect treadmill (Bluetooth, optional)';

  @override
  String get manualTreadmillHelp =>
      'Speed, distance and incline then come from the treadmill. Without a connection, enter the distance at the end.';

  @override
  String get sportIndoorCycling => 'Indoor cycling';

  @override
  String get sportElliptical => 'Elliptical';

  @override
  String get sportStairClimber => 'Stair climber';

  @override
  String get manualWrongMachine =>
      'This equipment does not match the chosen sport.';

  @override
  String get manualEquipmentHelp =>
      'Connect Bluetooth (FTMS) equipment. Speed, power, cadence and distance come from the machine.';

  @override
  String get plusTitle => 'Track';

  @override
  String get plusStartWorkout => 'Start workout';

  @override
  String get plusStartWorkoutHint =>
      'Live with GPS, treadmill or indoor bike · ECG & heart rate';

  @override
  String get plusGroupTraining => 'Training';

  @override
  String get plusGroupHeart => 'Heart & circulation';

  @override
  String get plusGroupBody => 'Body';

  @override
  String get plusGroupRecovery => 'Recovery';

  @override
  String get plusLogWorkout => 'Log a workout';

  @override
  String get plusLogWorkoutHint => 'Add a past session by hand';

  @override
  String get plusImport => 'Import';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, gym treadmill';

  @override
  String get plusEcg => 'Record ECG';

  @override
  String get plusEcgHint => 'Polar H10 or ECG file';

  @override
  String get plusHrv => 'HRV check';

  @override
  String get plusHrvHint => 'Short reading with Polar H10';

  @override
  String get plusBpMeasure => 'Measure with Hilo cuff';

  @override
  String get plusBpMeasureHint =>
      'Pair the Hilo blood-pressure cuff over Bluetooth';

  @override
  String get plusBpLog => 'Log BP';

  @override
  String get plusBpLogHint => 'Type in a reading';

  @override
  String get plusBpReport => 'Hilo report';

  @override
  String get plusBpReportHint => 'Import the PDF';

  @override
  String get plusSpo2 => 'SpO₂ & pulse';

  @override
  String get plusSpo2Hint => 'From a pulse oximeter';

  @override
  String get plusWeigh => 'Weigh in';

  @override
  String get plusWeighHint => 'RENPHO scale via Bluetooth';

  @override
  String get plusWeightLog => 'Log weight';

  @override
  String get plusWeightLogHint => 'Weight, body fat, BMI';

  @override
  String get plusWaist => 'Waist';

  @override
  String get plusWaistHint => 'Circumference & ratios';

  @override
  String get plusGrip => 'Grip strength';

  @override
  String get plusGripHint => 'Dynamometer reading';

  @override
  String get plusSleep => 'Log sleep';

  @override
  String get plusSleepHint => 'Duration, deep and REM';

  @override
  String get recPace => 'Pace (min/km)';

  @override
  String get recAvgPace => 'Avg pace';

  @override
  String get recPace500 => 'Pace (min/500 m)';

  @override
  String get recSpeedKmh => 'Speed (km/h)';

  @override
  String get recPowerW => 'Power (W)';

  @override
  String get recDistanceKm => 'Distance (km)';

  @override
  String get recHeartRate => 'Heart rate';

  @override
  String get recMap => 'Map';

  @override
  String get recStart => 'Start';

  @override
  String get recResume => 'Resume';

  @override
  String get recFinish => 'Finish';

  @override
  String get recDiscard => 'Discard';

  @override
  String get recLive => 'Recording';

  @override
  String get recNew => 'New activity';

  @override
  String get recCadence => 'Cadence';

  @override
  String get recMachine => 'Equipment';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'ECG';

  @override
  String get recBloodPressure => 'Blood pressure';

  @override
  String get recBannerOpen => 'Tap to open';

  @override
  String get bpActivityHint =>
      'Cuffs often cannot measure while you move. Readings from before or after the activity are not shown here.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return 'Key long $sport for $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'In $n weeks a key long session steps up towards half the event, once per block and never next to another event.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'In $n weeks another event is the long session for a bigger goal.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return 'Threshold $sport for $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return 'Hill $sport for $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Openers for $goal';
  }

  @override
  String get planAdjustedTitle => 'Plan adjusted automatically';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session: done on $day instead of $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity counts as $session from $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity covers the leg strength of $session.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session moves to $day, which became free.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session moves to $day, easier: your legs recover from $activity.';
  }

  @override
  String get planAdjUndone => 'Change undone.';

  @override
  String get shortSessionTitle => 'Shorter than planned – why?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session: $done of $planned min';
  }

  @override
  String get shortReasonTime => 'No time';

  @override
  String get shortReasonWeather => 'Weather';

  @override
  String get shortReasonFatigue => 'Tired';

  @override
  String get shortReasonPain => 'Pain';

  @override
  String get shortReasonOther => 'Other';

  @override
  String get styleTitle => 'Style';

  @override
  String get styleAuto => 'Auto';

  @override
  String get styleAutoHint =>
      'Follows your phone: LightFjelia by day, DarkFjelia at night.';

  @override
  String get connectMyWhoosh => 'Connect MyWhoosh';

  @override
  String get myWhooshSubtitle =>
      'Sign in with your MyWhoosh account to bring in your indoor rides with power, cadence and heart rate.';

  @override
  String get myWhooshCredentialsInfo =>
      'MyWhoosh credentials are stored encrypted on your device. Fjelia reads your rides directly from MyWhoosh, through the interface of the MyWhoosh app. Fjelia is not affiliated with MyWhoosh.';

  @override
  String get myWhooshTile => 'Indoor rides';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh allows one session per account and you are signed in on another device. Close MyWhoosh there (sign out if needed), then try again.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform: please sign in again under Settings → Connections.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform: nothing could be loaded. Fjelia tries again with the next sync.';
  }

  @override
  String get recAutoPause => 'Auto-pause';

  @override
  String get recAutoPauseHelp =>
      'Stops the time while you stand still, for example at a traffic light.';

  @override
  String get recAutoPaused => 'Auto-paused';

  @override
  String get recLap => 'Lap';

  @override
  String get recLastKm => 'Last km';

  @override
  String get splitsTitle => 'Splits';

  @override
  String get lapsTitle => 'Laps';

  @override
  String get errOffline => 'No connection. Check your internet and try again.';

  @override
  String get errSignInAgain =>
      'Your login is no longer valid. Please sign in again under Settings → Connections.';

  @override
  String get errWrongLogin =>
      'The login or password is not right. Please check both.';

  @override
  String get errLoginBlocked =>
      'Too many sign-in attempts. Please try again in 30 minutes.';

  @override
  String get errWrongCode =>
      'The code did not work. Enter the newest one again.';

  @override
  String get errService =>
      'The service could not do this right now. Please try again later.';

  @override
  String get errBluetoothOff =>
      'Bluetooth is off or not allowed. Switch it on and allow it for Fjelia.';

  @override
  String get errScanBusy =>
      'Another Bluetooth search is running. Try again in a moment.';

  @override
  String get errOtherRecording =>
      'Finish the other recording or measurement first.';

  @override
  String get errKeepOpen => 'Keep Fjelia open until the recording runs.';

  @override
  String get errSensorLost =>
      'The sensor lost its connection. Connect it again and repeat.';

  @override
  String get errSensorUnsupported =>
      'This device does not provide the data needed for this.';

  @override
  String get errMachineReconnecting =>
      'Connection lost. Fjelia is reconnecting; the time keeps running.';

  @override
  String get errMachineLost =>
      'Connect the machine again, or finish and save what is there.';

  @override
  String get errMachineRefused =>
      'The machine did not accept this. Please use its own controls.';

  @override
  String get errLocationOff =>
      'Location is off or not allowed. Allow it in the settings, or record without GPS.';

  @override
  String get errGpsGone => 'No GPS right now. Time and sensors go on.';

  @override
  String get errCheckValues => 'Please check the values you entered.';

  @override
  String get errGone => 'This entry no longer exists.';

  @override
  String get errNotInBuild =>
      'This is not available in this version of Fjelia.';

  @override
  String get errFile => 'This file could not be read.';

  @override
  String get errMatchEquipment =>
      'Connect equipment that fits the planned sport.';

  @override
  String get errNotSaved => 'Saving did not work. Pause and try again.';

  @override
  String get errAi => 'Fjelia AI could not answer. Please try again later.';

  @override
  String get errMonitor =>
      'The blood pressure monitor sent nothing. Start its transfer or pairing again and keep it close.';

  @override
  String get errUnknown => 'Something went wrong. Please try again.';

  @override
  String get histConnecting => 'Connecting to your accounts…';

  @override
  String histLoading(String name) {
    return '$name: loading activities and health data…';
  }

  @override
  String histDone(String name) {
    return '$name: activities and health data loaded';
  }

  @override
  String histOlder(String name) {
    return '$name: loading older sessions…';
  }

  @override
  String get histZones => 'Applying heart rate zones…';

  @override
  String get histPlan => 'Fitting your training plan…';

  @override
  String get histStopped =>
      'The history import stopped. You can start it again with the sync button.';

  @override
  String get openActivity => 'Open activity';

  @override
  String get shareWorkout => 'Share workout';

  @override
  String get shareFitFile => 'Share as FIT file';

  @override
  String get shareFitFileHint =>
      'For Strava, COROS, TrainingPeaks and other apps';

  @override
  String get sendToGarmin => 'Send to Garmin Connect';

  @override
  String get sendToGarminHint => 'Uploads the workout to your Garmin account';

  @override
  String get sentToGarmin => 'Sent to Garmin Connect';

  @override
  String get alreadyOnGarmin => 'This workout is already in Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Missed workout';

  @override
  String get leaveIt => 'Leave it';

  @override
  String get reviewChange => 'Review';

  @override
  String get keepPlan => 'Keep plan';

  @override
  String get missedYesterdayTitle => 'Missed yesterday';

  @override
  String get proposalReplanTitle => 'Rebuild your plan?';

  @override
  String get proposalRestTitle => 'Rest day today?';

  @override
  String get proposalRecoveryTitle => 'Only easy today?';

  @override
  String get proposalEasierTitle => 'A bit easier today?';

  @override
  String get proposalReplanBody => 'Load or HRV point to a rebuilt plan.';

  @override
  String get proposalCardTitle => 'Suggestion for today';

  @override
  String get replanMissed => 'Reschedule';

  @override
  String get askBeforePlanChanges => 'Ask before plan changes';

  @override
  String get askBeforePlanChangesHint =>
      'Readiness and trends suggest changes, you decide. Off: Fjelia adjusts the plan by itself.';

  @override
  String missedOnDayTitle(String day) {
    return 'Missed on $day';
  }

  @override
  String missedPastBody(String names) {
    return '$names. Move or skip?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title is dropped';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered => 'Already answered, nothing left to decide.';

  @override
  String get ecgTrainingWarningTitle => 'For training only';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia does not read ECGs medically. FjeliaAI explains heart rate, HRV and signal quality for your training only. It says nothing about heart conditions or rhythm disorders: for that, export the recording and show it to a doctor.\n\nChest pain or pressure, shortness of breath, pain in the arm, jaw or back, cold sweat or fainting: call 999 or 112 now.\n\nHeart rate, HRV and signal quality go to the AI model chosen in AI settings.';

  @override
  String get ecgQuestionTraining => 'What does my ECG say for training?';

  @override
  String get ecgFollowHrv => 'What does the HRV say about my recovery?';

  @override
  String get ecgFollowHeartRate => 'How did my heart rate develop?';

  @override
  String get bioLeanMuchYounger => 'Way younger on the road';

  @override
  String get bioLeanYounger => 'Younger on the road';

  @override
  String get bioLeanEven => 'Right on track';

  @override
  String get bioLeanOlder => 'Some room to grow';

  @override
  String get bioLeanMuchOlder => 'Lots of room to grow';

  @override
  String get fitnessSameAsAge => 'Fit like your age';

  @override
  String get lifespanBandTitle => 'Your life span';

  @override
  String get lifespanBandNote =>
      'A band from statistics for people with similar values, not a forecast for you.';

  @override
  String get factorHelps => 'Helps you';

  @override
  String get factorSlows => 'Holds you back';

  @override
  String get bioFactorBloodPressure => 'Blood pressure';

  @override
  String get bioFactorVisceralFat => 'Visceral fat';

  @override
  String get bioFactorLipids => 'Blood lipids';

  @override
  String get bioFactorInflammation => 'Inflammation (CRP)';

  @override
  String get bioFactorKidney => 'Kidney function';

  @override
  String get bioAgeModelNote =>
      'Fitness age compares your VO₂max with age norms. The life span comes from a model built on study values: no medical statement and no personal prediction.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years younger than your age',
      one: '1 year younger than your age',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years above your age',
      one: '1 year above your age',
    );
    return '$_temp0';
  }

  @override
  String lifespanBandYears(int low, int high) {
    return '$low–$high';
  }

  @override
  String todayAge(int age) {
    return 'Today $age';
  }

  @override
  String get vo2ClassBelowAvg => 'below average';

  @override
  String get vo2ClassAverage => 'average';

  @override
  String get vo2ClassAboveAvg => 'above average';

  @override
  String get vo2ClassGood => 'good';

  @override
  String get vo2ClassExcellent => 'excellent';

  @override
  String get vo2ClassElite => 'elite';

  @override
  String get fjeliaProHint =>
      'FjeliaPro gives you more detailed information and analyses.';

  @override
  String get rowingStrokeRate => 'Strokes / min';

  @override
  String rowingStrokeAverage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ø $count strokes',
      one: 'Ø 1 stroke',
    );
    return '$_temp0';
  }

  @override
  String get rowingTapToSwitch => 'Tap to switch';

  @override
  String get copyAnswer => 'Copy answer';

  @override
  String get answerCopied => 'Copied ✨';

  @override
  String get coachMemories => 'Memory Cards';

  @override
  String get coachMemoriesIntro =>
      'Tell FjeliaAI what it should always know. Your cards go along with every chat.';

  @override
  String get coachMemoryNew => 'New card';

  @override
  String get coachMemoryTitle => 'Title';

  @override
  String get coachMemoryTitleHint => 'e.g. Left knee';

  @override
  String get coachMemoryBody => 'What should FjeliaAI know?';

  @override
  String get coachMemoryBodyHint =>
      'e.g. Runs downhill hurt since the spring. Climbs are fine.';

  @override
  String get coachMemoryEmpty => 'No cards yet. Drop your first one 🔥';

  @override
  String get coachMemoryDeleteQuestion => 'Delete this card?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards in FjeliaAI\'s memory',
      one: '1 card in FjeliaAI\'s memory',
      zero: 'No cards',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (Nordic indoor)';

  @override
  String get weatherRain => 'RAIN';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Low $low° · High $high°';
  }

  @override
  String get weatherDayPeak => 'Peak of the day';

  @override
  String get weatherDayTotal => 'Total for the day';

  @override
  String get proTagline => 'FjeliaAI. On pro level.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI with the Pro model: faster, more thorough, its own budget';

  @override
  String get proBenefitMemory =>
      'Memory Cards: what FjeliaAI should always know';

  @override
  String get proBenefitEcg => 'Detailed ECG analysis';

  @override
  String get proBenefitCopy => 'Copy answers with one tap';

  @override
  String get proMonthly => 'Monthly';

  @override
  String get proYearly => 'Yearly';

  @override
  String proPerMonth(String price) {
    return '$price / month';
  }

  @override
  String proPerYear(String price) {
    return '$price / year';
  }

  @override
  String get proBestValue => 'BEST VALUE';

  @override
  String get proSubscribe => 'Get FjeliaPro';

  @override
  String get proRestore => 'Restore purchases';

  @override
  String get proManage => 'Manage subscription';

  @override
  String proActiveUntil(String date) {
    return 'Pro is on until $date';
  }

  @override
  String get proAutoRenew =>
      'The subscription renews automatically unless you cancel it at least 24 hours before the end of the period in your Apple account settings. Payment is charged to your Apple account.';

  @override
  String get proTerms => 'Terms of Use';

  @override
  String get proPrivacy => 'Privacy';

  @override
  String get proProblemStore => 'The App Store did not complete the purchase.';

  @override
  String get proProblemService =>
      'Your purchase is there, but it could not be checked yet. Fjelia tries again on the next start.';

  @override
  String get proProblemNothing => 'No FjeliaPro subscription to restore.';

  @override
  String get proProblemNotActive => 'This subscription has ended.';

  @override
  String get proUnavailable =>
      'The subscriptions cannot be loaded right now. Please try again later.';

  @override
  String get proWelcome => 'Welcome to FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'The Pro model answers when \"Fjelia AI\" is chosen in the AI settings.';

  @override
  String get proToolsTitle => 'Pro analyses';

  @override
  String get proPlanCheck => 'Today\'s plan check';

  @override
  String get proPlanCheckHint => 'Does today\'s plan fit your recovery?';

  @override
  String get proWeekReview => 'Weekly review';

  @override
  String get weeklyReviewPushTitle => 'Your week in review';

  @override
  String get weeklyReviewPushBody =>
      'The week is over. Tap to see how it went.';

  @override
  String get weeklyReviewReadyTitle => 'Your week in review is ready';

  @override
  String get weeklyReviewReadyBody => 'Tap to read how your week went.';

  @override
  String get weeklyReviewChannel => 'Weekly review';

  @override
  String get weeklyReviewAuto => 'Weekly review by itself';

  @override
  String get weeklyReviewAutoHint =>
      'At the start of each week (00:00) a push, and Fjelia AI Pro writes last week\'s review as soon as the app runs. Your training context is sent to Fjelia AI Pro for this.';

  @override
  String get weekDiaryTitle => 'Weekly reviews';

  @override
  String get weekDiaryOpen => 'Earlier reviews';

  @override
  String get weekDiaryEmpty =>
      'No reviews yet. Fjelia writes the first one at the start of the next week, or you write one now.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'Week $week';
  }

  @override
  String get weekDiaryHours => 'Hours';

  @override
  String get proWeekReviewHint => 'What worked, what to change next week';

  @override
  String get proRacePlan => 'Race plan';

  @override
  String proRacePlanHint(String race) {
    return '$race: taper, pacing, fuelling';
  }

  @override
  String get proSeason => 'Season analysis';

  @override
  String get proSeasonHint => 'Goals, phases and risks of your season';

  @override
  String get proAnalysisCreate => 'Create analysis';

  @override
  String get proAnalysisRedo => 'Create again';

  @override
  String proAnalysisFrom(String time) {
    return 'Created $time';
  }

  @override
  String get proAnalysisWorking => 'The large model is analysing…';

  @override
  String get proAnalysisFailed =>
      'The analysis did not work. Please try again.';

  @override
  String get proBenefitPlanCheck =>
      'Morning proposal and plan check: FjeliaAI reworks the day\'s training';

  @override
  String get proBenefitReview => 'Weekly review and season analysis';

  @override
  String get proBenefitRacePlan => 'Race plan: taper, pacing, fuelling';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsLast4Weeks => 'Last 4 weeks · per week';

  @override
  String get statsElevation => 'Elevation';

  @override
  String get statsAllTimeTotals => 'All time';

  @override
  String get statsBestEfforts => 'Best efforts';

  @override
  String get statsLongest => 'Longest';

  @override
  String get statsMostElevation => 'Most elevation';

  @override
  String get statsNone => 'No activities yet.';

  @override
  String get proBenefitStats =>
      'Statistics: best efforts, this year and the last 4 weeks';

  @override
  String get statsFourWeeks => '4 weeks';

  @override
  String get statsTickerWeek => 'per week, last 4 weeks';

  @override
  String statsTickerYear(String year) {
    return 'in $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Best $distance';
  }

  @override
  String get statsPerWeekShort => '/ week';

  @override
  String get gripLeft => 'Left';

  @override
  String get gripRight => 'Right';

  @override
  String get muscleShort => 'Muscle';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. yesterday';
  }

  @override
  String get proposalProCoach => 'FjeliaAI writes the morning push';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro: today\'s readiness, plan and health context go to Fjelia AI Pro, which words the proposal shortly after the morning sync.';

  @override
  String get proCoachAskTitle => 'FjeliaAI writes the morning push?';

  @override
  String get proCoachAskBody =>
      'When the readiness check suggests changing the day\'s training, FjeliaPro can word the morning push. For this, Fjelia sends that day\'s and the next day\'s sessions, the rest of the week, your training settings, the weather forecast, race goals without names and the health summary to Fjelia AI Pro (Mistral in the EU, OpenAI as fallback), without asking each time.\n\nWithout it, proposals are made on your device by fixed rules. You can change this any time in Settings → Training.';

  @override
  String get proCoachAskAllow => 'Allow';

  @override
  String get proCoachAskDeny => 'Keep on device';

  @override
  String get heatShort => 'Heat';

  @override
  String get coachRevisionLabel => 'FjeliaAI proposal';

  @override
  String get revisionBefore => 'Before';

  @override
  String get revisionAfter => 'After';

  @override
  String get revisionSwapped => 'Swapped';

  @override
  String get revisionRestDay => 'Rest day instead';

  @override
  String get revisionDropped => 'left out';

  @override
  String get revisionAccept => 'Take it';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Test morning proposal';

  @override
  String get testMorningProposalHint =>
      'Runs the morning check now with readiness as yellow; the push comes in 5 seconds.';

  @override
  String get proposalRulesEasier =>
      'Recovery is not quite there: today\'s sessions get shorter and easier, their purpose stays.';

  @override
  String get proposalRulesRecovery =>
      'Clear signs of fatigue: today only easy, or rest.';

  @override
  String get proposalCoachUnavailable =>
      'FjeliaAI could not be reached just now; this is the proposal by the rules.';

  @override
  String get revisionKeep => 'Stays as planned';

  @override
  String get revisionAlternative => 'Alternative';

  @override
  String get revisionTakeAlternative => 'Take this instead';

  @override
  String proposalForDay(String day) {
    return 'Proposal for $day';
  }

  @override
  String get proposalDayTomorrow => 'tomorrow';

  @override
  String get feelingQuestion => 'How do you feel today?';

  @override
  String get feelingGood => 'Good';

  @override
  String get feelingTired => 'Tired';

  @override
  String get feelingSore => 'Sore';

  @override
  String get feelingIll => 'Ill';

  @override
  String get feelingShort => 'Short on time';

  @override
  String get feelingAsking => 'FjeliaAI is thinking again…';

  @override
  String get proSwitchTitle => 'Use ProAI?';

  @override
  String proSwitchBody(String provider) {
    return 'Your FjeliaPro subscription is active. Should FjeliaAI use ProAI from now on instead of $provider?';
  }

  @override
  String get proAiRouting =>
      'FjeliaPro uses a more powerful AI for race and season plans. FjeliaAI and the daily training suggestions use the regular Pro model.';

  @override
  String proActiveUntilShort(String date) {
    return 'Active until $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Shorter than planned ($done of $planned min)';
  }

  @override
  String get noteForCoach => 'Note for the coach (optional)';

  @override
  String get activityNote => 'Note';

  @override
  String get activityNoteAdd => 'Add a note for the coach';

  @override
  String get plusOmronBle => 'Find BLE blood-pressure monitors';

  @override
  String get plusOmronBleHint =>
      'Search for standard Bluetooth blood-pressure devices and supported Omron profiles.';

  @override
  String get bpMonitorsTitle => 'Bluetooth blood-pressure monitors';

  @override
  String get bpMonitorsNone =>
      'No monitor saved yet. Add your Hilo cuff, Omron or standard Bluetooth monitor.';

  @override
  String get bpMonitorAdd => 'Add monitor';

  @override
  String get bpMonitorKindMemory => 'Omron or standard';

  @override
  String get bpMonitorKindHiloCuff => 'Hilo cuff';

  @override
  String get bpMonitorKindOmron => 'Omron or Bluetooth BP monitor';

  @override
  String get bpMonitorLive => 'Measures on request';

  @override
  String get bpMonitorMemory => 'Reads its stored readings';

  @override
  String get bpMonitorModel => 'Monitor model';

  @override
  String get bpMonitorStandard => 'Standard Bluetooth blood-pressure monitor';

  @override
  String get bpMonitorFound => 'Monitor found';

  @override
  String get bpMonitorSearch => 'Search for monitors';

  @override
  String get bpMonitorNoneFound =>
      'No monitor found. Turn on Bluetooth and wake the monitor.';

  @override
  String get bpMonitorChoose => 'Which monitor do you measure with?';

  @override
  String get plusBpBle => 'Blood pressure via Bluetooth';

  @override
  String get plusBpBleHint =>
      'Measure with your saved monitor or fetch its readings';

  @override
  String get sleepEcgTitle => 'Record sleep';

  @override
  String get sleepEcgHint => 'ECG and movement with Polar H10';

  @override
  String get sleepEcgDescription =>
      'Records ECG at 130 Hz and three-axis movement at 25 Hz at the same time. Wear the Polar H10 and keep your iPhone within Bluetooth range. Sleep-stage estimation is optional and runs separately; breathing rate and medical findings are not calculated.';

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
      'Raw overnight ECG and movement data. You can run an experimental sleep-stage estimate separately. Breathing rate and medical findings are not calculated.';

  @override
  String get sleepEcgExportRaw => 'Export raw ECG + movement CSVs';

  @override
  String get sleepEcgStagesTitle => 'Estimated sleep stages';

  @override
  String get sleepEcgStagesButton => 'Estimate sleep stages';

  @override
  String get sleepEcgStagesAgain => 'Estimate again';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Experimental estimate from Polar H10 ECG. The model\'s 30-second outputs are grouped into five-minute blocks for the overview. N1 and N2 are grouped as light sleep. This is not a PSG or medical measurement.';

  @override
  String get sleepEcgStagesWorking => 'Estimating sleep stages…';

  @override
  String get sleepEcgStagesFailed =>
      'Sleep stages could not be estimated. Check that the recording is complete and try again.';

  @override
  String get replacementPreviewTitle => 'Review replacement workout';

  @override
  String replacementGoalLoad(String objective, int load) {
    return 'Goal: $objective · $load planned load';
  }

  @override
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  ) {
    return 'Estimated from $count recent workouts in this sport: $sampleCount with heart-rate samples sorted into your zones, $averageCount with average heart rate only.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Usable recent workouts in this sport: $count. That is too few for your personal history, so Fjelia uses a conservative estimate for the sport.';
  }

  @override
  String get replacementFallbackEstimate =>
      'There is not enough recent training data for this sport. Duration is a conservative estimate.';

  @override
  String get replacementEstimateDisclaimer =>
      'The duration estimates a similar cardiovascular load. Technique, muscle demands and mechanical stress can still differ.';

  @override
  String get replacementRestSuggestion =>
      'Rest may be the better choice for your current training schedule.';

  @override
  String get replacementObjectiveRecovery => 'Recovery';

  @override
  String get replacementObjectiveBase => 'Base';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Threshold';

  @override
  String get replacementObjectiveVo2 => 'VO₂max';

  @override
  String get replacementObjectiveLong => 'Long endurance';

  @override
  String get replacementWarningNoHistory =>
      'There is not enough recent load history for this sport.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Usable recent workouts in this sport: $count of 5 needed. The duration is a conservative estimate.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Work and recovery intervals were kept as planned, so the replacement is longer than the estimated duration.';

  @override
  String get replacementWarningRunningStructure =>
      'The intervals would exceed the running limit. Fjelia suggests an easy run within the limit instead.';

  @override
  String get replacementWarningRunningCap =>
      'Running volume was capped conservatively to limit mechanical stress.';

  @override
  String get replacementWarningLong =>
      'Long sessions cannot be fully replaced by another sport. Check the duration, or choose rest.';

  @override
  String get replacementWarningRace =>
      'This workout has race priority; its sport-specific benefit may not be preserved.';

  @override
  String get replacementWarningSwim =>
      'Some aerobic stimulus carries over, but not swim technique or sport-specific muscular demands.';

  @override
  String get replacementWarningStrength =>
      'Strength and endurance workouts are not equivalent and cannot preserve the same training effect.';

  @override
  String get replacementWarningNearby =>
      'Another hard workout falls within 72 hours. Check recovery and spacing.';

  @override
  String get replacementWarningWeekly =>
      'This workout is a large share of the other planned training load this week.';

  @override
  String get replacementWarningLowRecovery =>
      'Your most recently stored recovery score is low. Consider reducing intensity or resting.';

  @override
  String get replacementWarningRecentVolume =>
      'Your training load in the last seven days is notably higher than in the previous seven-day period.';

  @override
  String replacementPartial(int minutes) {
    return 'For a similar load about $minutes min would be needed. This replacement covers only part of the original workout.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Your longest session in this sport in the last 60 days lasted $minutes min, so the replacement is at most about 10 % longer: your muscles are not used to more in this sport yet.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'You have not trained this sport in the last 60 days, so the replacement is at most 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'The intervals would not fit within that limit. Fjelia suggests an easy session within it instead.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Only $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'TRAINING GOAL';

  @override
  String get replacementPreviewWarnings => 'PLAN NOTES';

  @override
  String get skipReasonReplaced => 'Replaced with another sport';

  @override
  String get skipReasonRestInstead => 'Rest instead of a replacement';

  @override
  String replacesWorkout(String title) {
    return 'Replaces: $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Replaced by: $title';
  }

  @override
  String get adaptationReadiness => 'Adjusted to your readiness.';

  @override
  String get adaptationMorningCheck => 'Adjusted by the morning plan check.';

  @override
  String get corosPushNote =>
      'Sync COROS to your watch after sending. A changed or moved workout replaces the earlier one in the Training Hub.';

  @override
  String get polarPushNote =>
      'Uses your Polar sport profile’s heart-rate zones; check they match Fjelia. One workout: 16:00. Two workouts: 09:00 and 18:00. Sync Polar Flow to your watch after sending.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'It is also taken off your calendar on $platforms. Nothing is added to make it up.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider does not take strength exercises from Fjelia. Share the list and enter it in the $provider app.';
  }

  @override
  String get sharedAsText => 'Shared as text.';

  @override
  String get bpPeriodDay => 'Day';

  @override
  String get bpTodaysReading => 'TODAY’S READING';

  @override
  String get metricHrvSleep => 'HRV Sleep';

  @override
  String get metricRhrSleep => 'RHR Sleep';

  @override
  String get metricSpo2Sleep => 'SpO2 Sleep';

  @override
  String get metricRespRate => 'Resp Rate';

  @override
  String get metricSkinTemp => 'Skin Temp';

  @override
  String get metricTonightSleep => 'Sleep need';

  @override
  String get metricMuscleMass => 'Muscle Mass';

  @override
  String get metricBmi => 'BMI';

  @override
  String get metricBodyWater => 'Body Water';

  @override
  String get metricProtein => 'Protein';

  @override
  String get metricVisceralFat => 'Visceral Fat';

  @override
  String get metricBmr => 'BMR';

  @override
  String get metricBoneMass => 'Bone Mass';

  @override
  String get metricHintLower => 'Lower is better';

  @override
  String get metricHintHigher => 'Higher is better';

  @override
  String get metricHintUsual => 'Within your usual range is better';

  @override
  String get metricHintSteps => 'Work toward your daily step goal';

  @override
  String get metricHintSleep => 'Aim for your recommended sleep duration';

  @override
  String metricPeriodDays(int days) {
    return '$days Days';
  }

  @override
  String metricAvgShort(int days) {
    return '${days}D avg';
  }

  @override
  String metricAvgLegend(int days) {
    return '${days}D average';
  }

  @override
  String get metricAverage => 'Average';

  @override
  String get metricRecommended => 'for tonight';

  @override
  String get metricStepGoal => '/ 10k steps';

  @override
  String get unitSteps => 'steps';

  @override
  String get briefingReadMore => 'read more';

  @override
  String get briefingShowLess => 'show less';

  @override
  String get hrvSeriesSleep => 'Sleep';

  @override
  String get hrvSeriesBefore => 'Before training';

  @override
  String get hrvSeriesAfter => 'After training';

  @override
  String get hrvSeriesResting => 'Resting';

  @override
  String hrvReadingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count readings',
      one: '1 reading',
    );
    return '$_temp0';
  }

  @override
  String hrvReadingsMixed(int count) {
    return 'Readings: $count · mixed positions';
  }

  @override
  String hrvPairSummary(int pairs, String ms, String pct) {
    return 'Comparable workout pairs: $pairs · median change $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'older reading, quality not recorded';

  @override
  String hrvEndedBefore(String time) {
    return 'ended $time before the workout';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time after the workout';
  }

  @override
  String get hrvExtraAfter => 'extra reading after the workout';

  @override
  String get hrvNotAssigned => 'not assigned to a workout';

  @override
  String get metricBaseline7 => '7D BASELINE';

  @override
  String get sportVirtualRide => 'Virtual ride';

  @override
  String get sportVirtualRun => 'Virtual run';

  @override
  String get sportMountainBike => 'Mountain bike';

  @override
  String get activitySportKept =>
      'Only changes in Fjelia and stays when the activity syncs again. Load, zones and statistics use the new sport.';

  @override
  String get useOriginalSport => 'Use original sport';

  @override
  String get markNotDone => 'Not done';

  @override
  String get markDoneTitle => 'Mark as done';

  @override
  String get markDoneWhich => 'Which activity was it?';

  @override
  String get markDoneWithoutActivity => 'Without an activity';

  @override
  String get plusAbsence => 'Absence';

  @override
  String get plusAbsenceHint => 'Ill, holiday, off-season';

  @override
  String get absenceIllness => 'Illness';

  @override
  String get absenceInjury => 'Injury';

  @override
  String get absenceVacation => 'Holiday';

  @override
  String get absenceOffseason => 'Off-season';

  @override
  String get absencePeriod => 'Choose dates';

  @override
  String get absenceNote => 'Note (optional)';

  @override
  String get absenceExplain =>
      'Planned sessions in this period are cancelled and the plan is built again around it. After an illness or injury the first week back is easy and short.';

  @override
  String get absenceSave => 'Enter absence';

  @override
  String get absenceEntered => 'Entered';

  @override
  String get absenceRemove => 'Remove absence';

  @override
  String get trainingWindowsTitle => 'Training times';

  @override
  String get trainingWindowsHint =>
      'Mark when you can train. Days without a window become rest days, no session is planned longer than the day\'s longest window, and the reminder comes an hour before the day\'s last window ends.';

  @override
  String get trainingWindowsPaint => 'Can train';

  @override
  String get trainingWindowsErase => 'No time';

  @override
  String get trainingWindowsNotSet => 'Not set: the plan uses your rest days';

  @override
  String get trainingWindowsClear => 'Clear all';

  @override
  String get windowPresetMorning => 'Before work';

  @override
  String get windowPresetLunch => 'Lunch break';

  @override
  String get windowPresetEvening => 'Evening';

  @override
  String get windowPresetWeekend => 'Weekend';

  @override
  String get missedWorkoutWindowsNote =>
      'With training times set, the reminder comes an hour before the day\'s last window ends; this time is for days without one.';

  @override
  String moveIntoAbsence(String kind) {
    return 'That day is during your absence ($kind). Pick another day.';
  }

  @override
  String get absenceOpenEnd => 'End not known yet';

  @override
  String get absenceOpenEndHint =>
      'Fjelia keeps the days free one by one until you say you\'re fit again.';

  @override
  String absenceSince(String date) {
    return 'Since $date';
  }

  @override
  String get absenceFitAgain => 'Fit again';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Since $date (day $days). Sessions stay cancelled day by day; once you are fit again, the first week back is easy.';
  }

  @override
  String get ownKeys => 'Own keys';

  @override
  String get ownKeysIntro =>
      'Fjelia CE talks to these services with your own keys. They stay on this phone and are only sent to the service they belong to.';

  @override
  String get ownKeysGet => 'Get key';

  @override
  String get ownKeysSaved => 'Saved. Save an empty field to remove it.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Create an AccessLink client and enter $url as its redirect URL. Then enter its client ID and secret here; you sign in with your Polar account under Connections.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Optional: one more weather source besides Open-Meteo and Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'AI keys are entered under $section.';
  }

  @override
  String get aiOnboardingMoreBodyCloud => 'Your own cloud provider and API key';

  @override
  String get raceLibraryWhichDistance => 'Which distance?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Filled in from the race library ($source). Check the organiser\'s website before you register.';
  }

  @override
  String get hrZoneTrendsTitle => 'Heart rate zone trends';

  @override
  String get hrZoneTrendsHint =>
      'Time in Z1–Z5 over weeks and months, against your plan';

  @override
  String hrZoneWindowDays(int count) {
    return '$count days';
  }

  @override
  String hrZoneWindowMonths(int count) {
    return '$count months';
  }

  @override
  String get hrZoneUnitTime => 'Time';

  @override
  String get hrZoneUnitShare => 'Share';

  @override
  String get hrZoneAllSports => 'All sports';

  @override
  String get hrZoneOtherSports => 'Other sports';

  @override
  String get hrZoneNoHr => 'No heart rate';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr with heart rate of $total workout time ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Workouts: $count';
  }

  @override
  String get hrZonePartial => 'Period not complete';

  @override
  String get hrZoneMixedSports =>
      'All sports together: the zone boundaries differ by sport.';

  @override
  String get hrZoneHistoricalNote =>
      'Each workout keeps the zones that were in force when it was recorded.';

  @override
  String get hrZoneEmpty => 'No workouts with heart rate in this period.';

  @override
  String get hrZoneTapHint => 'Tap a bar for the exact times.';

  @override
  String get hrZoneCompareTitle => 'Last 28 days vs the 28 before';

  @override
  String get hrZoneTrainingTime => 'Training time';

  @override
  String get hrZoneCoverageLabel => 'Heart rate coverage';

  @override
  String get hrZonePerZone => 'Per zone';

  @override
  String get hrZoneObservationsNote =>
      'Observations, not verdicts: what they mean depends on your goal, phase and recovery.';

  @override
  String get hrZoneObsInsufficient =>
      'Too little heart rate time in one of the two periods to compare.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'Training time rose by $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'Training time fell by $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady => 'Training time stayed about the same.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'Time in Z4+Z5 rose while total training time rose as well.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'Time in Z4+Z5 rose while total training time fell.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'Time in Z4+Z5 rose at about the same training time.';

  @override
  String get hrZoneObsHardDown => 'Time in Z4+Z5 fell.';

  @override
  String get hrZoneObsEasyShareUp =>
      'Easy time (Z1+Z2) is a larger share of the heart rate time.';

  @override
  String get hrZoneObsEasyShareDown =>
      'Easy time (Z1+Z2) is a smaller share of the heart rate time.';

  @override
  String get hrZoneObsMiddleUp => 'Time in Z3 rose.';

  @override
  String get hrZoneObsMiddleDown => 'Time in Z3 fell.';

  @override
  String get hrZoneObsCoverage =>
      'Heart rate coverage differs between the periods: part of a change can be missing data.';

  @override
  String get hrZonePlanTitle => 'Planned vs recorded';

  @override
  String get hrZoneThisWeek => 'This week';

  @override
  String get hrZoneLastWeek => 'Last week';

  @override
  String get hrZonePlanned => 'Planned';

  @override
  String get hrZoneRecorded => 'Recorded';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Comparable: $comparable of $total planned sessions';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Missed: $count (left out of the planned time)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Planned by power: $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Planned by pace: $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Without heart rate targets: $count';
  }

  @override
  String get hrZonePlanNone => 'No comparable planned sessions in this week.';

  @override
  String get hrZoneDeviation => 'Notable difference';

  @override
  String get hrZonePlanNote =>
      'Only sessions planned in heart rate zones are compared; recorded time comes from the same sports.';

  @override
  String get hrZoneBoundsTitle => 'Zones used';

  @override
  String get hrZoneHistoryTitle => 'Zone limits over time';

  @override
  String hrZoneSince(String date) {
    return 'from $date';
  }

  @override
  String get hrZoneFromStart => 'from the start';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % easy';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time with heart rate';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m this week';
  }

  @override
  String get myZones => 'My zones';

  @override
  String get myZonesHeartRate => 'Heart rate';

  @override
  String get myZonesPower => 'Power';

  @override
  String get exerciseAbout => 'About';

  @override
  String get exerciseMuscles => 'Muscles';

  @override
  String get exerciseNoMuscleData => 'No muscle data for your own exercises.';

  @override
  String get musclePrimary => 'Primary';

  @override
  String get muscleSecondary => 'Secondary';

  @override
  String get muscleQuads => 'Quads';

  @override
  String get muscleHamstrings => 'Hamstrings';

  @override
  String get muscleGlutes => 'Glutes';

  @override
  String get muscleCalves => 'Calves';

  @override
  String get muscleAdductors => 'Adductors';

  @override
  String get muscleCore => 'Core';

  @override
  String get muscleObliques => 'Obliques';

  @override
  String get muscleLowerBack => 'Lower back';

  @override
  String get muscleLats => 'Lats';

  @override
  String get muscleUpperBack => 'Upper back';

  @override
  String get muscleChest => 'Chest';

  @override
  String get muscleShoulders => 'Shoulders';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleForearms => 'Forearms';

  @override
  String get pinnedNote => 'Pinned note';

  @override
  String get pinnedNoteHint =>
      'Shows every time you do this exercise, in every workout.';

  @override
  String get searchYoutube => 'Search on YouTube';

  @override
  String get searchYoutubeHint =>
      'Opens YouTube with the exercise name. Nothing else leaves the app.';

  @override
  String get exerciseVideos => 'Videos';

  @override
  String get exerciseVideosHint =>
      'Found on YouTube by the exercise name alone. Tap one to watch it.';

  @override
  String get workoutNote => 'Workout note';

  @override
  String get exerciseNoteToday => 'Note for today';

  @override
  String get routineNote => 'Routine note';

  @override
  String get routineNoteHint =>
      'Shows in gym mode every time you start this workout.';

  @override
  String get quickStartEmpty =>
      'No exercises yet. Add each one as you start it.';

  @override
  String get plusQuickStrength => 'Quick strength';

  @override
  String get plusQuickStrengthHint => 'Gym mode without a plan';

  @override
  String get reflectionTitle => 'Reflection';

  @override
  String get reflectionPrompt => 'How did it go? A few words help the coach.';

  @override
  String get reflectionFeltStrong => 'Felt strong';

  @override
  String get reflectionLegsHeavy => 'Heavy legs';

  @override
  String get reflectionTired => 'Tired';

  @override
  String get reflectionSleptBadly => 'Slept badly';

  @override
  String get reflectionPain => 'Something hurt';

  @override
  String get reflectionHeat => 'Too hot';

  @override
  String get metricNoReading => 'No reading';

  @override
  String metricGapTitle(String date) {
    return 'No reading for $date';
  }

  @override
  String get metricGapNight =>
      'Nothing arrived for this night. Wear the watch or ring overnight and sync – the night appears once a source sends it.';

  @override
  String get metricGapDay =>
      'Nothing arrived for this day yet. Sync to fetch it; these values come from the watch during the day.';

  @override
  String metricGapLast(String value, String date) {
    return 'Last reading: $value on $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'No sleep recorded for $date';
  }

  @override
  String get coachMessage => 'FjeliaAI message';

  @override
  String coachDayTitle(String date) {
    return '$date · Overview';
  }

  @override
  String get coachDayEmpty => 'FjeliaAI left no briefing for this day.';

  @override
  String get coachDayKept => 'Briefings are kept on this device for 400 days.';

  @override
  String coachDayOverview(int count) {
    return 'Day overview ($count)';
  }

  @override
  String get coachDayMessages => 'FjeliaAI messages during the day';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro: when your stress rises clearly or your energy runs low, today\'s values and the health summary go to Fjelia AI Pro, which leaves a short message on Home. At most 3 a day, no pushes.';

  @override
  String get proBriefing => 'FjeliaAI writes the briefing';

  @override
  String get proBriefingHint =>
      'FjeliaPro: Fjelia AI Pro (the small model) writes your briefings instead of Apple Intelligence. Readiness, plan and the health summary go to Fjelia AI Pro (Mistral in the EU, OpenAI as fallback). If it does not answer, Apple Intelligence writes it as before.';

  @override
  String get homeSky => 'Weather sky on Home';

  @override
  String get homeSkyHint =>
      'A soft sky at the top of Home that follows today\'s weather and the time of day.';

  @override
  String get syncComputers => 'Computers';

  @override
  String get syncComputersSubtitle => 'Sync with Fjelia on a Mac or PC';

  @override
  String get syncComputersFooter =>
      'Your computer gets a copy of your activities, plans and health data over the local network, and through the internet if you allow it below.';

  @override
  String get syncOverInternet => 'Sync over the internet';

  @override
  String get syncOverInternetHint =>
      'When your computer is not on the same network, your training goes to it through Fjelia\'s relay, end-to-end encrypted. Photos and videos wait for the local network.';

  @override
  String get syncViaInternet =>
      'Not on this network: your training goes to it through the internet.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sending through the internet… $countString changes sent';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Last sent through the internet $when · $countString changes';
  }

  @override
  String get syncPairComputer => 'Pair with a computer';

  @override
  String get syncScanHint =>
      'On your computer, open Fjelia and choose Pair Phone. Then scan the code it shows.';

  @override
  String get syncNotAPairingCode => 'This isn\'t a Fjelia pairing code.';

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncUnpair => 'Unpair';

  @override
  String syncUnpairTitle(String name) {
    return 'Unpair $name?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name keeps the data it already has but gets no more changes from this phone.';
  }

  @override
  String syncInProgress(int count) {
    return 'Syncing… $count changes sent';
  }

  @override
  String syncDone(int count) {
    return 'Up to date · $count changes sent';
  }

  @override
  String get syncUnreachable =>
      'Can\'t reach the computer. Make sure Fjelia is open on it and both devices are on the same network.';

  @override
  String get syncCodeExpired =>
      'This code is no longer valid. Show a new code on the computer.';

  @override
  String get syncUpdateBoth =>
      'Update Fjelia on both devices, then sync again.';

  @override
  String get syncPairAgain =>
      'The computer no longer knows this phone. Pair it again.';

  @override
  String get syncNoComputers => 'No computer paired yet.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'Up to date · $sent sent, $received received';
  }

  @override
  String get thresholdSourceLab => 'Lab test';

  @override
  String get gearTitle => 'Gear';

  @override
  String get gearEmpty =>
      'Add your shoes and bikes to see how far each has gone and when to replace it.';

  @override
  String get gearAdd => 'Add gear';

  @override
  String get gearEdit => 'Edit gear';

  @override
  String get gearKindShoes => 'Shoes';

  @override
  String get gearKindBike => 'Bike';

  @override
  String get gearKindOther => 'Other';

  @override
  String get gearName => 'Name';

  @override
  String get gearBrand => 'Brand';

  @override
  String get gearStartKm => 'Distance before Fjelia (km)';

  @override
  String get gearRetireAt => 'Replace at (km)';

  @override
  String get gearDefault =>
      'Count every run or ride for it unless another is chosen';

  @override
  String get gearRetire => 'Retire';

  @override
  String get gearUseAgain => 'Use again';

  @override
  String get gearRetired => 'Retired';

  @override
  String gearLeft(int km, int limit) {
    return '$km km left of $limit';
  }

  @override
  String gearDue(int limit) {
    return 'Time to replace: past $limit km';
  }

  @override
  String gearActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities',
      one: '1 activity',
    );
    return '$_temp0';
  }

  @override
  String get gearNone => 'None';

  @override
  String get diaryTitle => 'Diary';

  @override
  String get diaryEmpty =>
      'Notes you write on activities, sessions and how a workout felt appear here, all in one place.';

  @override
  String get diarySearch => 'Search notes';

  @override
  String get diaryKindActivity => 'Activity note';

  @override
  String get diaryKindSession => 'Session note';

  @override
  String get diaryKindFeeling => 'How it felt';

  @override
  String get diaryKindCoach => 'Note for the coach';

  @override
  String get diaryKindAbsence => 'Time away';

  @override
  String get diaryKindEcg => 'ECG note';

  @override
  String diaryEffort(int n) {
    return 'Effort $n of 10';
  }

  @override
  String get diaryNoResults => 'No note contains that.';

  @override
  String get labTitle => 'Lab tests';

  @override
  String get labEmpty =>
      'Enter a lactate step test to find your aerobic and anaerobic thresholds.';

  @override
  String get labEnter => 'Enter a test';

  @override
  String get labBike => 'Bike';

  @override
  String get labRun => 'Run';

  @override
  String get labPower => 'Power (W)';

  @override
  String get labPace => 'Pace (min:s per km)';

  @override
  String get labHr => 'Heart rate';

  @override
  String get labLactate => 'Lactate (mmol/l)';

  @override
  String get labAddStep => 'Add step';

  @override
  String get labSave => 'Save test';

  @override
  String get labLt1 => 'Aerobic threshold (LT1)';

  @override
  String get labLt2 => 'Anaerobic threshold (LT2)';

  @override
  String get labUse => 'Use as thresholds';

  @override
  String get labUsed => 'Saved to your thresholds.';

  @override
  String get labDelete => 'Delete test';

  @override
  String get labTooFew => 'At least three steps are needed.';

  @override
  String get labExplain =>
      'LT1 is where lactate first rises 0.5 mmol/l above resting; LT2 is where it starts to climb steeply. Easy training stays below LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Syncing… $sent of $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Last synced $when';
  }

  @override
  String get courseTitle => 'Course';

  @override
  String get courseAdd => 'Add the course';

  @override
  String get courseAddHint =>
      'Many races have their course in the race library, with aid stations and cut-offs. Otherwise add the organiser\'s GPX file.';

  @override
  String get courseFromLibrary => 'Find in race library';

  @override
  String get courseFromFile => 'Open GPX file';

  @override
  String get courseNoLibraryCourse => 'No course in the library';

  @override
  String get courseNotFetched =>
      'The organiser\'s course could not be fetched. Try again, or add the GPX file yourself.';

  @override
  String get courseUnreadable => 'This file has no course in it.';

  @override
  String get courseNoElevation =>
      'This course has no heights, so its climbs can\'t be shown. Try the organiser\'s file.';

  @override
  String get courseDistance => 'Distance';

  @override
  String get courseClimb => 'Climb';

  @override
  String get courseDescent => 'Descent';

  @override
  String get courseEffort => 'Effort';

  @override
  String get courseEffortNote => 'km + climb / 100 (ITRA)';

  @override
  String get courseSteep => 'Steep parts';

  @override
  String get courseSteepNote => 'steepest 5 % of 100 m';

  @override
  String get courseHighest => 'Highest point';

  @override
  String get courseClimbs => 'Climbs';

  @override
  String courseClimbsCount(int count) {
    return '$count of 50 m or more';
  }

  @override
  String get courseNoClimbs => 'No climb of 50 m or more';

  @override
  String get courseGradients => 'Gradients';

  @override
  String get courseBandSteepDown => 'Steep down';

  @override
  String get courseBandDown => 'Down';

  @override
  String get courseBandGentlyDown => 'Gently down';

  @override
  String get courseBandFlat => 'Flat';

  @override
  String get courseBandGentlyUp => 'Gently up';

  @override
  String get courseBandUp => 'Up';

  @override
  String get courseBandSteepUp => 'Steep up';

  @override
  String get coursePlan => 'Your race';

  @override
  String get coursePlanFrom =>
      'From your running on hills in the last six months';

  @override
  String get coursePlanNeedsRuns =>
      'Record a few runs with altitude on hills: your time on this course is worked out from them.';

  @override
  String get courseFinish => 'Finish';

  @override
  String get courseArrival => 'Arrival';

  @override
  String get courseSetStart => 'Set start';

  @override
  String courseStartAt(String time) {
    return 'Start $time';
  }

  @override
  String get courseLegTo => 'To';

  @override
  String get courseLeg => 'Leg';

  @override
  String get courseTotal => 'Total';

  @override
  String get courseCutoff => 'Cut-off';

  @override
  String courseAhead(String time) {
    return '$time ahead';
  }

  @override
  String courseLate(String time) {
    return '$time late';
  }

  @override
  String get coursePlanNote =>
      'Moving time at your pace on each grade, slowed for the length of the race, the dark and the heat you set, with your aid station stops.';

  @override
  String get coursePace => 'Your pace on hills';

  @override
  String coursePaceNote(String pace) {
    return 'Grade-adjusted pace $pace · grades you ran less than 2 km on use the Minetti formula';
  }

  @override
  String get courseProTeaser =>
      'Your finish time, the time at each checkpoint and the margin to each cut-off, from your own running on hills.';

  @override
  String get courseCheckpoints => 'Checkpoints';

  @override
  String get courseCheckpointAdd => 'Add checkpoint';

  @override
  String get courseCheckpointName => 'Name';

  @override
  String get courseCutoffAfterStart => 'Cut-off (h:mm after start)';

  @override
  String get courseSetStartFirst => 'Set the race start to enter cut-offs.';

  @override
  String get courseReplace => 'Replace course';

  @override
  String get courseRemove => 'Remove course';

  @override
  String get courseSearchLibrary => 'Race name or town';

  @override
  String get courseNoRaceFound =>
      'No race found. Try the town, or add the GPX file yourself.';

  @override
  String courseAidStations(int count) {
    return '$count aid stations';
  }

  @override
  String courseRun(String km) {
    return '$km km run';
  }

  @override
  String get courseRaceDay => 'Race day';

  @override
  String get courseHigh => 'Expected high (°C)';

  @override
  String get courseHighNote =>
      'Above 15 °C each degree slows the daylight by about 0.55 % (0.34–0.77 %, Wegelin & Hoffman 2011).';

  @override
  String get courseNight => 'Slower in the dark';

  @override
  String get courseNightNote =>
      'Your own estimate: how much slower you run with a headlamp.';

  @override
  String get courseStop => 'Minutes at each aid station';

  @override
  String courseInDark(String time) {
    return '$time in the dark';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g carbohydrate, $fluid ml, $sodium mg sodium per hour';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => 'Ready for this course?';

  @override
  String get courseReadinessNote =>
      'Your last eight weeks of running next to what the course asks for.';

  @override
  String get courseLongestRun => 'Longest run';

  @override
  String get courseWeekClimb => 'Most climbing in a week';

  @override
  String get courseBiggestClimb => 'Biggest climb in one go';

  @override
  String get courseBiggestDescent => 'Biggest descent in one go';

  @override
  String courseVersus(String you, String course) {
    return '$you · course $course';
  }

  @override
  String get courseResult => 'As planned and as run';

  @override
  String get courseResultNote =>
      'Each checkpoint at the same share of your watch\'s distance as of the course\'s.';

  @override
  String courseFaster(String time) {
    return '$time faster';
  }

  @override
  String courseSlower(String time) {
    return '$time slower';
  }

  @override
  String get crewCard => 'Crew card';

  @override
  String get crewCheckpoint => 'Checkpoint';

  @override
  String get crewUpDown => 'Up / down';

  @override
  String get crewDue => 'Due';

  @override
  String get crewHandOver => 'Hand over for the next leg';

  @override
  String crewStart(String time) {
    return 'Start $time';
  }

  @override
  String crewFinishRange(String time, String from, String to) {
    return 'Finish $time ($from–$to)';
  }

  @override
  String crewFuel(int carbs, String litres, int sodium) {
    return '$carbs g carbohydrate · $litres l · $sodium mg sodium';
  }

  @override
  String get crewFooter => 'Planned with Fjelia from my own running on hills.';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesEmpty =>
      'You and your coach meet when this phone syncs with the coach\'s computer nearby. Then you can write to each other from anywhere.';

  @override
  String get messagesNoThreads => 'No messages yet.';

  @override
  String messagesWriteTo(String name) {
    return 'Write to $name';
  }

  @override
  String get messagesYourName => 'Your name';

  @override
  String get messagesYourNameHelp => 'The name your coach and group see.';

  @override
  String get messagesHint => 'Message';

  @override
  String get messagesSend => 'Send';

  @override
  String get messagesWaiting => 'waiting to send';

  @override
  String get messagesLeaveGroup => 'Leave group';

  @override
  String get messagesGone => 'You are no longer in this group.';

  @override
  String get messagesYou => 'You';

  @override
  String messagesStarted(String who, String title) {
    return '$who started \"$title\"';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who added $names';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who removed $names';
  }

  @override
  String messagesLeft(String who) {
    return '$who left';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who renamed the group \"$title\"';
  }

  @override
  String get messagesPrivacy =>
      'Encrypted on this phone for each device in the conversation. Fjelia\'s server only passes messages on and cannot read them.';

  @override
  String get messagesRecovery => 'Recovery code';

  @override
  String get messagesRecoveryMake => 'Make a new recovery code';

  @override
  String get messagesRecoveryHelp =>
      'If this phone is lost, a new one continues as you with this code: your coach, your groups, your messages to come. A new code stops the old one.';

  @override
  String get messagesRecoveryShown =>
      'Write this code down or keep it in your password manager. It is shown only now.';

  @override
  String get messagesRecoveryUnreachable =>
      'No connection to Fjelia\'s server. Try again later.';

  @override
  String get messagesRestore => 'I have a recovery code';

  @override
  String get messagesRestoreHint => 'Recovery code';

  @override
  String get messagesRestoreWrong => 'This code was not found or does not fit.';

  @override
  String get messagesCopy => 'Copy';

  @override
  String get messagesDone => 'Done';

  @override
  String get coachingTitle => 'Coaching';

  @override
  String get coachingSubtitle => 'Your coach and what they see';

  @override
  String get coachingNone =>
      'No coach yet. When a coach invites you, open their link here.';

  @override
  String get coachingJoin => 'Join a coach';

  @override
  String get coachingJoinHelp =>
      'Paste the invitation link your coach sent you.';

  @override
  String get coachingNotInvite => 'This is not a Fjelia coaching invitation.';

  @override
  String get coachingOwnInvite => 'This invitation is your own.';

  @override
  String get coachingCoachUnknown =>
      'This coach\'s devices are not known yet. Ask them to open Fjelia, then try again.';

  @override
  String get coachingUnreachable =>
      'Fjelia\'s server cannot be reached. Try again when you are online.';

  @override
  String coachingConsentTitle(String name) {
    return 'Be coached by $name?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name invited you. Choose what $name may see. You can change it or end coaching at any time.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Health, ECG and nutrition are health data: they reach $name only if you turn them on.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Encrypted on this phone for $name\'s devices. Fjelia\'s server passes it on and cannot read it.';
  }

  @override
  String coachingConsentCode(String name) {
    return '$name\'s screen shows this code. Read it to them, in person or by phone:';
  }

  @override
  String get coachingConsentShare => 'Share and send';

  @override
  String get coachingCancel => 'Cancel';

  @override
  String get coachingContinue => 'Continue';

  @override
  String coachingReadCode(String name, String code) {
    return 'Read this code to $name: $code. Once $name accepts, they see what you chose.';
  }

  @override
  String coachingWaiting(String name) {
    return 'Waiting for $name to accept';
  }

  @override
  String coachingSince(String date) {
    return 'Coached since $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Ended $date';
  }

  @override
  String coachingShares(String name) {
    return 'What $name sees';
  }

  @override
  String get coachingEnd => 'End coaching';

  @override
  String coachingEndConfirm(String name) {
    return 'End coaching with $name?';
  }

  @override
  String coachingEndBody(String name) {
    return 'Nothing new reaches $name. What they already received stays with them.';
  }

  @override
  String get coachingEndAction => 'End';

  @override
  String get coachingScopePlan => 'Plan';

  @override
  String get coachingScopeActivities => 'Activities';

  @override
  String get coachingScopeHealth => 'Health';

  @override
  String get coachingScopeEcg => 'ECG';

  @override
  String get coachingScopeNutrition => 'Nutrition';

  @override
  String get coachingScopeAiCoach => 'FjeliaAI notes';

  @override
  String get coachingScopeMedia => 'Photos and files';

  @override
  String get messagesChoosePhoto => 'Choose photo';

  @override
  String get messagesRemovePhoto => 'Remove photo';

  @override
  String get messagesRelayProblem =>
      'Fjelia\'s server cannot pass messages right now. They wait on this phone and go out by themselves once it can.';

  @override
  String get sessionComments => 'Comments with your coach';

  @override
  String get sessionCommentHint => 'Write to your coach about this session';

  @override
  String coachingConsentAssistant(String name) {
    return '$name is an assistant coach: sees what you share and can comment, but does not change your plan.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Share';

  @override
  String get messagesSavePhoto => 'Save to Photos';

  @override
  String get messagesPhotoSaved => 'Saved to Photos.';

  @override
  String get messagesPhotoNotSaved =>
      'Not saved. Fjelia may need permission to add photos (Settings › Fjelia › Photos).';

  @override
  String coachingAi(String name) {
    return 'Let FjeliaAI analyse it for $name';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Your shared data then goes to an AI provider through Fjelia, only when $name asks FjeliaAI about you. Off unless you turn it on.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name changed your plan';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Added: $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Moved: $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Changed: $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Removed: $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Got it';

  @override
  String get coachPlanReply => 'Reply';

  @override
  String get notificationChannelMessages => 'Messages';

  @override
  String get relayNotificationPhoto => 'Photo';

  @override
  String get coachingRecoveryNudgeTitle => 'Keep a recovery code';

  @override
  String get coachingRecoveryNudge =>
      'If you lose this phone, the code brings your coaching links and conversations to a new one. Nobody else can restore them for you.';

  @override
  String get coachingNothingSent => 'Nothing sent yet';

  @override
  String coachingLastSent(String when) {
    return 'Last sent $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Sharing changed $day';
  }

  @override
  String get findCoachAsk => 'Ask to be coached';

  @override
  String get findCoachReport => 'Report';

  @override
  String get findCoachReported => 'Thanks, someone at Fjelia will look at it.';

  @override
  String get messagesTakePhoto => 'Take a photo';

  @override
  String get findCoachQualifications => 'Licenses & qualifications';

  @override
  String get findCoachQualificationsNote =>
      'As the coach states them; not checked by Fjelia.';

  @override
  String get directoryOrder =>
      'Order: coaches taking athletes first, then shuffled anew every day. Nobody pays for a place.';

  @override
  String get coachingMyCoaches => 'My coaches';

  @override
  String get askSend => 'Send request';

  @override
  String askNoteHint(String name) {
    return 'A few words for $name: your goal, your experience (optional)';
  }

  @override
  String get askSentTitle => 'Request sent';

  @override
  String askSentBody(String name) {
    return '$name has your request now. You will get a message as soon as $name says yes; until then $name waits under My coaches.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Card';

  @override
  String get payTransfer => 'Bank transfer';

  @override
  String get payInvoice => 'Invoice';

  @override
  String get payOther => 'Other';

  @override
  String coachPayment(String methods) {
    return 'Payment: $methods';
  }

  @override
  String get safePayTitle => 'Pay safely';

  @override
  String get safePayBody =>
      'Fjelia handles no money: you pay your coach directly. Pay month by month, never large sums in advance, and prefer payment with buyer protection (PayPal goods and services, card).';

  @override
  String get verifiedBadge => 'Verified by Fjelia';

  @override
  String coachingMayChange(String name) {
    return 'What $name may change';
  }

  @override
  String get coachingWritePlan => 'Sessions, races, absences';

  @override
  String get coachingWriteActivities => 'Title, sport, strength logs';

  @override
  String get coachingWriteHealth => 'Heart-rate zones and thresholds';

  @override
  String get addCoach => 'Add your coach';

  @override
  String get addCoachTile => 'With the code from your coach';

  @override
  String get addCoachHelp =>
      'Your coach gives you their coach code. Enter it to see who it is and ask them to coach you.';

  @override
  String get addCoachCode => 'Coach code';

  @override
  String get addCoachFind => 'Find coach';

  @override
  String get addCoachNotFound =>
      'No coach has this code. Check it with your coach.';

  @override
  String get addCoachUnreachable =>
      'Fjelia cannot be reached right now. Try again later.';

  @override
  String get addCoachForCoaches =>
      'Are you a coach? Fjelia for Mac gives you your coach code.';

  @override
  String get inviteCoachTitle => 'Your coach isn\'t on Fjelia yet?';

  @override
  String get inviteCoach => 'Invite your coach';

  @override
  String inviteCoachText(String link) {
    return 'I train with Fjelia and would like you to coach me with it. It\'s free for me, Fjelia takes nothing of your fees, and you see my training data directly. Here\'s how it works: $link';
  }

  @override
  String coachingEndForget(String name) {
    return 'Also ask $name to delete my data';
  }

  @override
  String get bestPowerRide => 'Best power, ride';

  @override
  String bestPowerYears(String year, String last) {
    return '$year against $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Critical power $cp W · W′ $wPrime kJ this year';
  }

  @override
  String get addCoachOwnCode =>
      'That is your own coach code. Give it to your athletes.';

  @override
  String get btwopBleConnection => 'Direct Bluetooth connection';

  @override
  String get btwopConnectionTitle =>
      'Bluetooth import for WHOOP bands (unofficial)';

  @override
  String get btwopBleIntro =>
      'Sync stored sensor history directly from your WHOOP strap. No WHOOP account or internet connection is needed.';

  @override
  String get btwopPairingHint =>
      'Disconnect the WHOOP app and other devices first. Put your strap in pairing mode and keep it nearby. If pairing fails, check Bluetooth permission and any old pairing in your phone’s Bluetooth settings.';

  @override
  String btwopLastSync(String date) {
    return 'Last completed sync: $date';
  }

  @override
  String get btwopDeepData => 'Enable additional WHOOP 5 data';

  @override
  String get btwopDeepDataHint =>
      'On the next sync, writes persistent sensor settings to the strap. Turning this switch off does not undo earlier changes.';

  @override
  String get btwopSyncNow => 'Sync now';

  @override
  String get btwopScanning => 'Searching for WHOOP…';

  @override
  String get btwopConnecting => 'Connecting and pairing…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Saving history. Frames: $frames; heart-rate samples: $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Transfer finished. Saved frames: $frames; heart-rate samples: $samples.';
  }

  @override
  String get btwopSyncError =>
      'Sync did not finish. Check Bluetooth, wear the strap, close the WHOOP app and retry. Stored chunks are kept; unconfirmed history is requested again.';

  @override
  String btwopBattery(int percent) {
    return 'Battery: $percent%';
  }

  @override
  String get btwopScan => 'Find WHOOP';

  @override
  String get btwopDataLimits =>
      'Heart rate is shown live and recognized history is added to your heart-rate chart. All history frames, including R-R and raw sensors, are kept locally for later decoding. Sleep stages, SpO₂ and recovery are not calculated yet. Raw history stays on this device.';

  @override
  String get btwopNoDevices =>
      'No WHOOP found. Put it in pairing mode and try again.';

  @override
  String get sleepReference => 'SLEEP REFERENCE';

  @override
  String get sleepDeviceEstimate => 'DEVICE ESTIMATE';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Automatic comparison from $nights previous nights; not a measured personal sleep need.';
  }

  @override
  String get sleepReferenceDefault =>
      '8 h reference while fewer than 14 nights are recorded.';

  @override
  String get sleepReferenceCaution =>
      'A longer night does not establish full recovery after repeated short sleep.';

  @override
  String get sleepOwnModel => 'Fjelia sleep orientation';

  @override
  String get sleepModelMissingTime =>
      'Sleep onset is missing; using the historical reference.';

  @override
  String get sleepModelSparse =>
      'Too little comparable history; using the reference.';

  @override
  String get sleepModelIncomplete =>
      'Sleep/wake history has gaps; using the historical reference.';

  @override
  String get sleepModelAdjusted =>
      'Experimental adjustment from your sleep/wake history.';

  @override
  String sleepModelTime(String time) {
    return 'Comparison for sleep starting $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Model range: $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Sleep/wake coverage in the preceding 24 h: $percent%.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Suitable calibration nights: $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'Personal calibration is incomplete; the model uses its reference state.';

  @override
  String get sleepModelSourceChanged =>
      'A source change interrupted personal calibration.';

  @override
  String get sleepModelLimited => 'The estimate reached the model limit.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short of $count recorded nights in the past 7 days were below reference.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Device estimate: $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Research archive of Hilo BLE frames and manufacturer BP/HR results. Recordings can span many frames. Results stay unassigned until explicitly linked. Local blood pressure calculation is not available yet.';

  @override
  String get hiloArchiveExportJson => 'Export full archive (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'Export HEX / BP / HR table (Markdown)';

  @override
  String get hiloArchiveImportJson =>
      'Import archive or recording annotations (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'This separate research database is not included in the normal app backup or device sync. Keep the full JSON export as its backup. Storage failures are reported here; the production Hilo sync continues unchanged.';

  @override
  String get chestStrapReminderTitle => 'Wear your chest strap';

  @override
  String get chestStrapReminderBody =>
      'Today’s plan includes a DFA α1 workout. Wear your chest strap to record beat-to-beat RR intervals; optical wrist sensors cannot provide the data needed.';

  @override
  String get hiloCalibrationTitle => 'BP measurement (offline)';

  @override
  String get hiloMeasureNowTitle => 'Measure blood pressure';

  @override
  String get hiloMeasureNowSubtitle =>
      'Choose the cuff and the wearables; three rounds a minute apart, kept on this phone';

  @override
  String get hiloMeasureReady => 'Ready to measure.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Measurement $round of $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Next measurement in $seconds s. Sit still, arm relaxed.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Average $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo is busy, probably syncing. Trying again in $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Devices';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Cuff';

  @override
  String get hiloDeviceNotPaired => 'Not paired';

  @override
  String get hiloDevicesRole =>
      'The pod records the pulse wave, the cuff measures the pressure. Together they set the level of the offline estimate.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod and cuff together, kept on this phone';

  @override
  String get hiloCalibrationRequired =>
      'Pair the pod and the cuff in Connections first.';

  @override
  String get hiloCalibrationReady => 'Ready to calibrate';

  @override
  String get hiloCalibrationPreparing => 'Connecting the pod and cuff…';

  @override
  String get hiloCalibrationQuality => 'Checking the pod signal…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Next measurement in $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Measurement $round of 3';
  }

  @override
  String get hiloCalibrationUploading =>
      'Sending the paired measurements to Hilo…';

  @override
  String get hiloCalibrationSuccess => 'Hilo accepted the calibration.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo requests another step. Open the Hilo app for instructions.';

  @override
  String get hiloCalibrationStopped => 'Measurement stopped.';

  @override
  String get hiloCalibrationUnavailable =>
      'Calibration is not available in this build.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'The cuff returned an unsupported measurement format. Use the Hilo app to calibrate.';

  @override
  String get hiloCalibrationBusy =>
      'A Hilo operation is already running. Wait for it to finish.';

  @override
  String get hiloCalibrationSignal =>
      'Movement or poor signal detected. Check the fit, sit still and try again.';

  @override
  String get hiloCalibrationError =>
      'The measurement failed. Check Bluetooth and the devices, then try again.';

  @override
  String get hiloResearchTitle => '24 h BP measurement (offline)';

  @override
  String hiloResearchCount(int count) {
    return 'Stored on this phone: $count';
  }

  @override
  String get hiloResearchMeasure => 'Measure now';

  @override
  String get hiloResearchSaved => 'Saved on this phone.';

  @override
  String get hiloResearchSeries =>
      'Automatic: a measurement every hour for 24 hours. It goes on with the screen locked or in another app: while it runs, Fjelia keeps a coarse location session open (blue indicator; no position is used). Keep the phone near the pod and cuff, ideally on the charger.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Measuring every hour until $time';
  }

  @override
  String get hiloResearchSeriesStart => 'Start 24 h calibration';

  @override
  String get hiloResearchSeriesStop => 'Stop measuring';

  @override
  String hiloResearchNext(String time) {
    return 'Next measurement: $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done good pairs, $blocks of 8 three-hour blocks covered';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod and cuff every hour for 24 hours, kept on this phone';

  @override
  String hiloAutoNextIn(String time) {
    return 'Next measurement in $time';
  }

  @override
  String get hiloAutoOff => 'Not running. Start it below.';

  @override
  String hiloStepRecording(int seconds) {
    return 'The pod records your pulse: $seconds s left. Keep still.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'Measurement $round of 3 starts in $seconds s. Sit still, arm relaxed.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'The measurement starts in $seconds s. Sit still, arm relaxed.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'The cuff inflates while the pod measures: about $seconds s left. Don\'t move or talk.';
  }

  @override
  String get hiloStepFinishing => 'Almost done: the cuff is releasing…';

  @override
  String get bluetoothDevicesTitle => 'Bluetooth devices';

  @override
  String get bpCuffLegend => 'Cuff reading';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count readings',
      one: '$count reading',
    );
    return 'Cuff $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'On device';

  @override
  String get briefingSourceRules => 'Fjelia rules';

  @override
  String get sleepStagesNotMeasured =>
      'This device records when you sleep, not your sleep stages.';

  @override
  String get hrvByDeviceTitle => 'Sleep HRV by device';

  @override
  String get hrvByDeviceNote =>
      'Each device measures HRV its own way, so each line is compared only with itself. The bracelet\'s value is estimated from the pulse at the wrist.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String get bpOfflineLegend => 'Offline estimate';

  @override
  String bpOfflineAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recordings',
      one: '$count recording',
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
      other: '$count readings',
      one: '$count reading',
    );
    return 'Hilo $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get recCameraSpeed => 'Speed from the iPhone camera';

  @override
  String get recCameraSpeedHelp =>
      'Experimental: the phone on the console, its camera on the belt. Tap to place where it measures.';

  @override
  String get recCameraMeasuring => 'Camera measuring';

  @override
  String get recCameraFinding => 'Camera: finding the belt';

  @override
  String get recCameraLost => 'Camera: belt not in view';

  @override
  String get offlineBpCalibrationTitle => 'Offline calibration';

  @override
  String get offlineBpCalibrate => 'Calibrate';

  @override
  String get offlineBpCheckPushTitle => 'Blood pressure check';

  @override
  String get offlineBpCheckPushBody =>
      'Measure once with cuff and pod to check the offline calibration.';

  @override
  String get offlineBpCalibratePushTitle => 'Offline calibration expired';

  @override
  String get offlineBpCalibratePushBody =>
      'Three measurements with cuff and pod, or a 24 h measurement, calibrate it again.';

  @override
  String get bpNotWornLegend => 'Not worn';

  @override
  String get bpNoPulseLegend => 'Worn, no pulse read';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % lower at night';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'Last time ($date): $result';
  }

  @override
  String get strengthRestOverTitle => 'Rest is over';

  @override
  String strengthRestOverBody(String next) {
    return 'Next: $next';
  }

  @override
  String get strengthRestNotify => 'Notify me when rest is over';

  @override
  String strengthRestTarget(String time) {
    return 'Target $time';
  }

  @override
  String get strengthRestLess => '15 s less';

  @override
  String get strengthRestMore => '15 s more';

  @override
  String strengthRecordNew(String records) {
    return 'New personal record: $records';
  }

  @override
  String get strengthRecordHeaviest => 'heaviest weight';

  @override
  String get strengthRecordOneRm => 'best estimated 1RM';

  @override
  String get strengthRecordVolume => 'best set volume';

  @override
  String strengthRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personal records',
      one: '1 personal record',
    );
    return '$_temp0';
  }

  @override
  String get zwiftExport => 'Export for Zwift, Incyclist, MyWhoosh (.zwo)';

  @override
  String get zwiftExportNote =>
      'A file the trainer app imports; power as a share of your FTP.';

  @override
  String get ecgZoomIn => 'Zoom in';

  @override
  String get ecgZoomOut => 'Zoom out';

  @override
  String get courseWeatherTitle => 'Weather along the course';

  @override
  String get courseWeatherNone =>
      'No forecast yet for race day: it comes about two weeks before.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'headwind $kmh km/h';
  }

  @override
  String courseWeatherTailwind(int kmh) {
    return 'tailwind $kmh km/h';
  }

  @override
  String courseWeatherCrosswind(int kmh) {
    return 'crosswind $kmh km/h';
  }

  @override
  String get courseWeatherDark => 'dark';

  @override
  String get bpNow => 'now';

  @override
  String get bpTileRange => 'Range';

  @override
  String get bpTileNight => 'Night';

  @override
  String get bpSourceOffline => 'offline';

  @override
  String bpPulse(int bpm) {
    return 'pulse $bpm';
  }

  @override
  String get garminPushActive => 'Activity notifications active';

  @override
  String garminPushLastActivity(String when) {
    return 'last activity received $when';
  }

  @override
  String get garminPushSettingUp => 'Activity notifications: setting up…';

  @override
  String get garminPushWaiting =>
      'Activity notifications: waiting for the next Garmin sync';

  @override
  String get garminPushNeedsPro => 'Activity notifications need FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Activity notifications: the server refused ($code), trying again';
  }

  @override
  String get garminPushNoLogin =>
      'Activity notifications: Garmin login missing, sign in to Garmin again';

  @override
  String get garminPushOtherAccount =>
      'Activity notifications: another Garmin account, setting up again';

  @override
  String get garminPushUnsupported =>
      'Activity notifications: not available in this build';

  @override
  String get livePublish => 'Publish live activity';

  @override
  String get livePublishHelp =>
      'Off: nothing is sent. On: people follow you on a map at races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Your position and track go out every 300 m, at least every 5 minutes, at once on start, pause and finish. Without a connection they wait on the phone. Heart rate and other health data are never sent.';

  @override
  String get liveTitle => 'Live activity';

  @override
  String get liveRaceToday => 'Race today';

  @override
  String get liveWithRoute => 'with course';

  @override
  String get liveOwnActivity => 'Own activity';

  @override
  String get liveName => 'Activity name';

  @override
  String get liveDescription => 'Description (optional)';

  @override
  String get livePlannedKm => 'Planned distance in km (optional)';

  @override
  String get liveExpectedFinish => 'Expected finish (optional)';

  @override
  String get liveAddGpx => 'Add a GPX route (optional)';

  @override
  String liveGpxAdded(String km) {
    return 'Route: $km km';
  }

  @override
  String get liveGpxUnreadable => 'This file has no route.';

  @override
  String get liveVisibility => 'Who can see it';

  @override
  String get liveVisibilityPublic => 'Public';

  @override
  String get liveVisibilityUnlisted => 'Link only';

  @override
  String get liveVisibilityPrivate => 'Private';

  @override
  String get liveVisibilityPublicHelp =>
      'On its link, on race pages and in the list of live races';

  @override
  String get liveVisibilityUnlistedHelp => 'Only people who have the link';

  @override
  String get liveVisibilityPrivateHelp => 'Only you; the link shows nothing';

  @override
  String get liveStart => 'Publish';

  @override
  String get liveConsentTitle => 'Publish your location?';

  @override
  String get liveConsentBody =>
      'While you record, Fjelia sends your position and track to races.fjelia.com, with your display name and picture. Heart rate and other health data are never sent. You decide who can see it, and you can stop, hide or delete it at any time. No account is needed.';

  @override
  String get liveConsentAgree => 'Agree';

  @override
  String get liveDisplayName => 'Display name';

  @override
  String get liveStatusWaiting => 'Starts with the recording';

  @override
  String get liveStatusSending => 'Sending…';

  @override
  String liveStatusSynced(String time) {
    return 'Sent $time';
  }

  @override
  String liveNextSync(String time) {
    return 'next about $time';
  }

  @override
  String get liveStatusOffline =>
      'No connection. Kept on the phone and sent later.';

  @override
  String liveStatusFailed(String error) {
    return 'Not sent: $error';
  }

  @override
  String get liveShare => 'Share link';

  @override
  String get liveStop => 'Stop publishing';

  @override
  String get liveStopConfirm =>
      'The page disappears for everyone at once. Your recording goes on.';

  @override
  String get liveProfileTitle => 'Live Tracking Profile';

  @override
  String get liveAvatarChoose => 'Choose picture';

  @override
  String get liveAvatarRemove => 'Remove picture';

  @override
  String get liveAvatarHelp =>
      'Without a picture your initials are shown. Pictures are made small and lose their location and camera data.';

  @override
  String get liveTrackColor => 'Track colour';

  @override
  String get liveColorAuto => 'Automatic';

  @override
  String get liveDefaults => 'Defaults';

  @override
  String get liveDefaultOn => 'Publish by default';

  @override
  String get liveDefaultOnHelp =>
      'The switch is on when you start an outdoor recording.';

  @override
  String get liveDefaultVisibility => 'Visibility';

  @override
  String get livePrivacy => 'Privacy';

  @override
  String get liveHideEnds => 'Hide start and finish';

  @override
  String get liveHideEndsOff => 'Shown';

  @override
  String liveMetres(int m) {
    return '$m m';
  }

  @override
  String get liveRetention => 'Keep activities';

  @override
  String liveRetainDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Until I delete them';

  @override
  String get liveZones => 'Privacy zones';

  @override
  String get liveZonesHelp => 'Nothing inside a zone is ever sent.';

  @override
  String get liveZoneAddHere => 'Add a zone around my location';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m around $place';
  }

  @override
  String get liveNoLocation => 'Your location is not available.';

  @override
  String get liveOpenList => 'Open live races';

  @override
  String get liveDeleteAll => 'Delete all live data';

  @override
  String get liveDeleteAllConfirm =>
      'Delete your live profile, picture and every published activity and track from races.fjelia.com?';

  @override
  String get liveDeleted => 'Deleted';

  @override
  String get liveProfileNote =>
      'No Fjelia account is needed. The profile on races.fjelia.com is made with your first publication; only this phone can change or delete it.';

  @override
  String get proBenefitLive =>
      'Live tracking: others follow your race on a map';

  @override
  String get liveProTeaser =>
      'With FjeliaPro, others follow your race or ride live on a map at races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Clear history on the strap';

  @override
  String get btwopClearStrapHint =>
      'For a used strap: Fjelia reads the history stored on the strap once and confirms it without keeping anything, so the strap deletes it. Keep the strap close until it is done.';

  @override
  String get btwopClearStrapConfirm =>
      'Clear the history on the strap? It cannot be restored.';

  @override
  String get btwopClearOnPair =>
      'Discard the strap\'s earlier history when pairing';

  @override
  String btwopClearComplete(int frames) {
    return 'History on the strap cleared; $frames data packets discarded.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'Clearing the strap\'s history; nothing is saved. Data packets discarded: $frames.';
  }

  @override
  String get btwopDeleteOlder => 'Delete earlier strap data on this phone…';

  @override
  String get btwopDeleteOlderHint =>
      'For data a used strap brought along: removes its heart rate before this time from your charts, and its raw history on this phone. Data from other devices stays.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return 'Delete the strap\'s data from before $time?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Deleted: $count heart-rate values.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (research)';

  @override
  String get bpBtwopUncheckedShow => 'Show unchecked estimate';

  @override
  String get bpBtwopUncheckedNote =>
      'Research only: not stored, not in the summary or Status, not sent to the Mac.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (unchecked)';

  @override
  String get rhrByDeviceTitle => 'Sleep resting heart rate by device';

  @override
  String get rhrByDeviceNote =>
      'Each device measures resting heart rate its own way, so each line is compared only with itself.';

  @override
  String get noRhrReadingsInThis => 'No resting heart rate in this period';

  @override
  String get btwopWhoopWarnTitle =>
      'WHOOP users: don\'t reconnect to the WHOOP app';

  @override
  String get btwopWhoopWarnBody =>
      'If you use OpenStrap or another open-source app, or may switch to one later, do not reconnect your strap to the official WHOOP app. It can install firmware updates automatically. Uninstall or disable the WHOOP app so it cannot update your strap.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Reports on WHOOP 5.0 / MG firmware 50.43.1.0 and 50.43.2.0 describe blocked data access. Bluetooth can still connect. OpenStrap cannot issue the WHOOP-signed membership token that unlocks affected straps. A fix is being worked on, but there is none yet.';

  @override
  String get otherCuffMeasureNow => 'Measure with your cuff now';

  @override
  String get otherCuffEnter => 'Enter the cuff\'s reading';

  @override
  String get otherCuffSave => 'Save reading';

  @override
  String get otherCuffOptical => 'Optical data (uses battery)';

  @override
  String get bpMeasureCuff => 'Cuff';

  @override
  String get bpMeasureCuffHilo => 'Hilo cuff';

  @override
  String get bpMeasureCuffOther => 'Other cuff (type in)';

  @override
  String get bpMeasureAlong => 'Also measuring';

  @override
  String get bpMeasureCuffNone => 'None';

  @override
  String bpMeasureWith(String device) {
    return 'Measure with $device now';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Get the reading from $device';
  }

  @override
  String get bpMeasureFetchNone =>
      'No new reading on the monitor yet. Measure, then try again.';

  @override
  String get bpBtwopTitle => 'WHOOP calibration';

  @override
  String get bpBtwopWaiting => 'Waiting for the strap\'s data…';

  @override
  String get bpBtwopDone =>
      'Calibrated and checked: the strap\'s blood pressure is shown.';

  @override
  String get bpBtwopFlat =>
      'Calibrated, but the estimate does not vary yet. Measurements on other days help.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count more measurements with cuff and strap, each on its own day',
      one: '1 more measurement with cuff and strap, on a day not measured yet',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Hilo pairs: $have of $need. They come by themselves while the pod and the strap measure at the same time.';
  }

  @override
  String get bpBtwop247 => 'WHOOP around the clock';

  @override
  String get bpBtwop247Hint =>
      'Every 30 min by day, every 60 min at night, 2 min each; a paired Hilo pod measures along.';

  @override
  String bpBtwop247Next(String time) {
    return 'On: next window at $time';
  }

  @override
  String get bpBtwopPreparing => 'Switching on the strap\'s optical data…';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'Off by $estimate mmHg on average in $count checks; your cuff\'s mean alone: $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Checked, but not yet closer to the cuff than its mean alone, so it is not shown. More measurements help.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get hrPickerNoSignal => 'No pulse';

  @override
  String get hrPickerEcgNote =>
      'The ECG needs the H10: another device switches the ECG off.';

  @override
  String get backupMediaTitle => 'Include photos and videos?';

  @override
  String backupMediaMessage(String size) {
    return 'Your photos and videos take $size. Without them the backup is much smaller. Restored on this phone, they stay; on a new phone they are missing.';
  }

  @override
  String get backupWithMedia => 'With photos and videos';

  @override
  String get backupWithoutMedia => 'Without photos and videos';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years years younger than your age';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years years above your age';
  }

  @override
  String get bioAgeSameAsAge => 'Like your age';

  @override
  String bioAgeRange(String low, String high) {
    return 'Range $low–$high years';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change years in 4 weeks';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Fitness age from VO₂max: $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return '$years years younger';
  }

  @override
  String bioAgeOlderShort(String years) {
    return '$years years older';
  }

  @override
  String get calendarAge => 'Calendar age';

  @override
  String get ageYearsUnit => 'years';

  @override
  String proposalMoveLine(String title, String day) {
    return '$title → $day';
  }

  @override
  String proposalSwapInLine(String title) {
    return 'Today instead: $title';
  }

  @override
  String get revisionMoved => 'Moved';

  @override
  String get bpCuffShort => 'Cuff';

  @override
  String loadWeekN(String week) {
    return 'Week $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Week $week, day $day of 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where: no activity on record yet.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where: $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount so far';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where: $amount, about the same as the same days last week.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where: $amount, about the same as the week before.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent above the same days last week.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent above the week before.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where: $amount, $percent below the same days last week.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, $percent below the week before.';
  }

  @override
  String get loadPoints => 'pts';

  @override
  String loadRemainingToMax(String amount) {
    return '$amount remaining until the recommended maximum';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount above the recommended maximum';
  }

  @override
  String get loadLimitLegend => '10% limit';

  @override
  String get loadThisWeekSoFar => 'this week (so far)';

  @override
  String get loadSelectedWeek => 'selected week';

  @override
  String get loadSoFarParen => '(so far)';

  @override
  String get a11yRising => 'rising';

  @override
  String get a11yFalling => 'falling';

  @override
  String get a11ySteady => 'steady';

  @override
  String get a11yOpenDetails => 'Opens details';

  @override
  String get briefingLocal => 'Local';

  @override
  String get briefingLocalHint =>
      'On this device: nothing leaves the phone, no tokens.';

  @override
  String get briefingCloud => 'Cloud';

  @override
  String get briefingCloudHint =>
      'Fjelia AI writes it (the Pro model with FjeliaPro). Readiness, plan and health summary are sent to it; if it does not answer, the device writes.';

  @override
  String get workoutsToWatch => 'Workouts to the watch';

  @override
  String get workoutAutoSend => 'Send the plan automatically';

  @override
  String workoutAutoSendHint(String names) {
    return 'New and synced sessions go to $names by themselves. Off: you send a workout when you want it; one already on the watch is still updated when it changes.';
  }

  @override
  String get workoutSendWeek => 'Send the next 7 days now';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workouts sent',
      one: '1 workout sent',
      zero: 'Nothing new to send',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'Skin temperature, resting heart rate and breathing rate have risen together.';

  @override
  String get blOne => 'One value is outside your normal range.';

  @override
  String get blOneClearly => 'One value is clearly outside your normal range.';

  @override
  String get blTwo => 'Two values are outside your normal range.';

  @override
  String get blTwoClearly =>
      'Two values are clearly outside your normal range.';

  @override
  String get blCombination => 'Two values are slightly off at the same time.';

  @override
  String get blTrend =>
      'One value has been drifting from your normal range for a week.';

  @override
  String get blTrendTwo =>
      'Two values have been drifting from your normal range for a week.';

  @override
  String get blMissed => 'Today\'s planned session did not happen.';

  @override
  String get blHarder => 'Today was clearly harder than planned.';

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
    return '$marker $value $unit (usually $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker 7-day mean $value $unit (usually $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Planned: $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Done: $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'Today: $sessions';
  }

  @override
  String get blTodayRest => 'Today: rest day in the plan';

  @override
  String get blTodayNothing => 'Today: nothing more planned';

  @override
  String blTodayAway(String kind) {
    return 'Today: $kind, no training';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'Today: $done instead of $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'Today: $sessions done';
  }

  @override
  String blTomorrow(String sessions) {
    return 'Tomorrow: $sessions';
  }

  @override
  String get blTomorrowRest => 'Tomorrow: rest day';

  @override
  String get blTomorrowNothing => 'Tomorrow: nothing planned';

  @override
  String blTomorrowAway(String kind) {
    return 'Tomorrow: $kind, no training';
  }

  @override
  String get blHrv => 'HRV';

  @override
  String get blRhr => 'Resting heart rate';

  @override
  String get blSleep => 'Sleep';

  @override
  String get blResp => 'Breathing rate';

  @override
  String get blSkinTemp => 'Skin temperature';

  @override
  String get blSpo2 => 'Blood oxygen';

  @override
  String get blStress => 'Yesterday\'s stress';

  @override
  String get blSystolic => 'Blood pressure';

  @override
  String get blTipIllness =>
      'Rest well, drink enough and watch for a sore throat or fever.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Go to bed about $minutes min earlier tonight.';
  }

  @override
  String get blTipRefuel =>
      'Eat carbohydrates and protein in the next few hours.';

  @override
  String get blTipNoCatchUp => 'No need to make up the session.';

  @override
  String get blTipSleepRoutine => 'Go to bed at your usual time.';

  @override
  String get blTipListenToBody => 'Pay attention to how you feel today.';

  @override
  String get blTipCalmDay => 'Plan breaks today and eat and drink enough.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/h on average';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace on average';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace on average, $flat on the flat';
  }

  @override
  String txExample(String value) {
    return 'e.g. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'e.g. $value (optional)';
  }

  @override
  String get txGoalATime => 'A time';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return '$activities activities · $sessions planned sessions · $workouts scheduled workouts';
  }

  @override
  String get txSingleSession => '1 — Single session';

  @override
  String get txDoubleDay => '2 — Double day possible';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Your last 12 weeks: $average h on average, busiest week $peak h.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours h is far above that; the plan builds up from what you do and will stay below it.';
  }

  @override
  String get txGenerating => 'Generating workouts…';

  @override
  String get txRebuildSchedule =>
      'Replace future workouts and rebuild them using your current schedule?';

  @override
  String txRebuildGoal(String goal) {
    return 'Replace future workouts and rebuild toward $goal using your current schedule?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return 'Replace future workouts and rebuild toward $goal and your other goals ($count) using your current schedule?';
  }

  @override
  String get txRecoveryEasy => 'Recovery / Easy';

  @override
  String get txDeleteChatQ => 'Delete chat?';

  @override
  String get txDeleteChatBody => 'Delete this chat and its messages locally.';

  @override
  String get txDeleteChat => 'Delete chat';

  @override
  String get txArchiveChat => 'Archive chat';

  @override
  String get txRestoreChat => 'Restore chat';

  @override
  String get txArchive => 'Archive';

  @override
  String txGoalFaster(String percent) {
    return 'goal $percent% faster';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day belongs to $event. Pick another day.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day is a rest day in your plan.';
  }

  @override
  String txDayHas(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$day already has $_temp0.';
  }

  @override
  String get txStepOnScale =>
      'Step on your RENPHO scale and stay on until the reading appears.';

  @override
  String get txBpRange => 'Blood pressure: minimum, maximum and average';

  @override
  String get txDailyLoad => 'Daily load';

  @override
  String get txWeekHours => 'Week hours';

  @override
  String get txPrevWeekHours => 'Previous week hours';

  @override
  String get txWeekKm => 'Week distance (km)';

  @override
  String get txPrevWeekKm => 'Previous week distance (km)';

  @override
  String get txActiveRecovery => 'Active recovery';

  @override
  String txHistorySince(String date) {
    return 'History since $date';
  }

  @override
  String get txBuildingBaseline => 'building baseline';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'My training load this week is $current points$change, last week it was $previous. $question, and which sessions drove it?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent% against the same point of last week';
  }

  @override
  String get tx5MinMax => '5-minute max';

  @override
  String get tx5MinTitle => '5-MIN MAX TEST — VO2MAX PACE';

  @override
  String get txLowDrift =>
      'A low drift indicates that this steady effort is at or below your aerobic threshold.';

  @override
  String get txLt2Pace => 'LT2 pace';

  @override
  String txDaysAvg(String days) {
    return '$days-day avg';
  }

  @override
  String txWholeNumber(String what) {
    return '$what must be a whole number.';
  }

  @override
  String get txRecent => 'Recent';

  @override
  String get txTrendAfterTwo =>
      'A trend appears after two logged sessions with this exercise, equipment and load setup.';

  @override
  String txSetsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completed sets',
      one: '1 completed set',
    );
    return '$_temp0';
  }

  @override
  String txTopLoad(String load) {
    return 'top $load';
  }

  @override
  String txWarmups(String count) {
    return '$count warm-up';
  }

  @override
  String get txDetailsUnaffected => 'The workout details above are unaffected.';

  @override
  String get txActivityUnaffected => 'The activity itself is unaffected.';

  @override
  String txReps(String reps) {
    return '$reps reps';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps reps known ($count sets unknown)';
  }

  @override
  String txTimedWork(String time) {
    return '$time timed work';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Average rest $time ($count recorded)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Compared with “$plan”, chosen after the workout.';
  }

  @override
  String get txASavedWorkout => 'a saved workout';

  @override
  String get txAdded => 'Added';

  @override
  String txPlanSummary(String exercises, String sets) {
    return '$exercises exercises · $sets working sets';
  }

  @override
  String txSetsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets are',
      one: '1 set is',
    );
    return '$_temp0 not recorded. They stay unrecorded; finishing does not mark them as done.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return '$done of $total sets recorded';
  }

  @override
  String txTarget(String value) {
    return 'target $value';
  }

  @override
  String txPerSide(String reps) {
    return '$reps/side';
  }

  @override
  String txEach(String load) {
    return '$load each';
  }

  @override
  String txBetweenExercises(String time) {
    return '$time between exercises';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time between rounds';
  }

  @override
  String txRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rounds',
      one: '1 round',
    );
    return '$_temp0';
  }

  @override
  String txLastTime(String result) {
    return 'Last time: $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'older than $weeks weeks';
  }

  @override
  String get txSignInCoros =>
      'Sign in with your Coros account to sync nightly HRV, resting HR, VO₂max and sleep stages.';

  @override
  String get txPairHiloIntro =>
      'Connect your Hilo / Aktiia wristband via Bluetooth to sync raw blood pressure data directly from the pod.';

  @override
  String get txPairH10Intro =>
      'Use your Polar H10 chest strap for spot HRV readings before and after training, next to your overnight HRV.';

  @override
  String get txPairRenphoIntro =>
      'Connect your RENPHO smart scale over Bluetooth to measure weight and body composition straight from the scale.';

  @override
  String get txSignInGarmin =>
      'Sign in with your Garmin Connect account to import HRV, sleep, and activity data.';

  @override
  String get txGarminMfa =>
      'Garmin requires two-factor authentication. Check your Garmin Connect app or email for the verification code.';

  @override
  String get txSignInSuunto =>
      'Sign in with your Suunto account to sync sleep, recovery, HRV and activity data.';

  @override
  String get txSignInHealth =>
      'Connect Apple Health to automatically sync sleep, heart rate, HRV, steps, and SpO2.';

  @override
  String get txSignInPolar =>
      'Sign in with your Polar Flow account to sync sleep stages, nightly HRV, resting HR and workout data.';

  @override
  String get txSignInRenpho =>
      'Sign in with your Renpho account to import body weight and composition data.';

  @override
  String get txSignInHilo =>
      'Sign in with your Hilo account to import continuous blood pressure data.';

  @override
  String get txSleepStages => 'Sleep stages';

  @override
  String get txSleepStagesList => 'Deep, REM, light, awake';

  @override
  String get txDailySteps => 'Daily step count';

  @override
  String get txSpo2Breathing => 'SpO₂ & respiration';

  @override
  String get txSpo2BreathingSub => 'Blood oxygen & breathing rate';

  @override
  String get txBodyTemp => 'Body temperature';

  @override
  String get txSkinTempDelta => 'Overnight skin temp delta';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · $humidity% humidity · $wind km/h wind. $surface · ascent $ascent m · altitude $altitude m.';
  }

  @override
  String get txGCarbs => 'g carbs';

  @override
  String get txMgSodium => 'mg sodium';

  @override
  String get txMgCaffeine => 'mg caffeine';

  @override
  String get txGProtein => 'g protein';

  @override
  String get txAllPhases => 'All phases';

  @override
  String txSavedPlan(String rate) {
    return 'saved plan $rate g/h';
  }

  @override
  String get txEditLabelValues => 'edit label values';

  @override
  String get txGelCarbs => 'Your gel carbohydrate g / serving';

  @override
  String get txBottleSize => 'Bottle / flask size ml';

  @override
  String get txDrinkCarbs => 'Drink carbohydrate g / full bottle (0 for water)';

  @override
  String get txSweatRate => 'Measured sweat ml/h in comparable conditions';

  @override
  String get txSweatSodium => 'Measured sweat sodium mg/L';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes minutes after the workout ended';
  }

  @override
  String get txHideDetails => 'Hide details';

  @override
  String get txDetails => 'Details';

  @override
  String txAssociation(String how) {
    return 'Association: $how';
  }

  @override
  String get txAssocAuto => 'found automatically';

  @override
  String get txAssocByYou => 'set by you';

  @override
  String get txAssocOneSide => 'one side only';

  @override
  String get txAssocUnclear => 'unclear (overlapping workouts)';

  @override
  String get txAssocNone => 'none';

  @override
  String get txNotAssigned => 'not assigned';

  @override
  String txTimeAfter(String time) {
    return '+$time after';
  }

  @override
  String get txFromPlanSession => 'from your plan session';

  @override
  String get tx14Days => '14 DAYS';

  @override
  String txReadingsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count readings added',
      one: '1 reading added',
    );
    return '$_temp0';
  }

  @override
  String txWrittenToHealth(String count) {
    return '$count written to Apple Health';
  }

  @override
  String txReadingsRange(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count readings',
      one: '1 reading',
    );
    return '$_temp0, $from to $to';
  }

  @override
  String txNewStored(String added, String stored) {
    return '$added new, $stored already stored';
  }

  @override
  String txSkippedImplausible(String count) {
    return '$count skipped (implausible)';
  }

  @override
  String get txWeekView => 'Week view';

  @override
  String get txListView => 'List view';

  @override
  String txSamples(String count) {
    return '$count samples';
  }

  @override
  String get recAutoLap => 'Automatic laps';

  @override
  String recAutoLapHelp(String km) {
    return 'A new lap every $km km. Tap to change.';
  }

  @override
  String get recAutoLapOff => 'A new lap after a set distance.';

  @override
  String get recSpoken => 'Spoken times';

  @override
  String get recSpokenRun =>
      'Time, pace and heart rate after every kilometre, also with the phone locked.';

  @override
  String get recSpokenRide =>
      'Time, speed and heart rate every 5 km, also with the phone locked.';

  @override
  String sayKilometres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kilometres',
      one: '1 kilometre',
    );
    return '$_temp0';
  }

  @override
  String sayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String sayMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String saySeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String sayTime(String time) {
    return 'Time: $time';
  }

  @override
  String sayLastKilometre(String time) {
    return 'Last kilometre: $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return 'Last $km kilometres: $speed kilometres per hour';
  }

  @override
  String sayHeartRate(String bpm) {
    return 'Heart rate: $bpm';
  }

  @override
  String sayMetres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metres',
      one: '1 metre',
    );
    return '$_temp0';
  }

  @override
  String sayHeartRateRange(String low, String high) {
    return 'Heart rate $low to $high';
  }

  @override
  String sayWattRange(String low, String high) {
    return '$low to $high watts';
  }

  @override
  String sayPaceRange(String low, String high) {
    return 'Pace from $low to $high';
  }

  @override
  String sayZone(String zone) {
    return 'Zone $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'In $seconds seconds: $step';
  }

  @override
  String get recSpokenPlan => 'Each step with its target, and every kilometre.';

  @override
  String get recPlanWithout => 'Record without the plan';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Exercise $exercise of $total';
  }

  @override
  String gymGoal(String target) {
    return 'Goal: $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Start set $set';
  }

  @override
  String gymSetDone(String set) {
    return 'Set $set done';
  }

  @override
  String gymWhatDone(String set) {
    return 'Set $set: what did you do?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Skip set $set';
  }

  @override
  String get gymClockWaits => 'The time starts with your first set';

  @override
  String get gymCorrectDuration => 'Correct duration';

  @override
  String gymCorrectDurationHint(String time) {
    return 'The workout ended at $time. That stays; the start moves.';
  }

  @override
  String get gymMinutes => 'Minutes';

  @override
  String get gymMinutesRange => 'Enter 1 to 600 minutes.';

  @override
  String vo2maxWatch(String value) {
    return 'Watch $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia works this out itself from heart rate and speed on $count steady runs of the last four months. Likely range: $low–$high. Maximum heart rate used: $hr bpm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia works this out itself from heart rate and measured power on $count steady rides of the last four months. Likely range: $low–$high. Maximum heart rate used: $hr bpm.';
  }

  @override
  String get vo2maxFromWatch =>
      'This value comes from your watch. Fjelia works out its own once it has five steady sessions with heart rate, for cycling also with a power meter.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'From your training, $count sessions',
      one: 'From your training, $count session',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Likely $low–$high bpm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'The heart rate drifted $drift % in this run: it was above LT1. The test needs a run with less than 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'This run was too easy to show LT1. Your training places it at $low–$high bpm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'First $devices at rest, then the cuff: it squeezes the arm and would disturb the signal.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP records your pulse: $seconds s left. Keep still.';
  }

  @override
  String get bpMeasureCuffAfter => 'The cuff comes next. Don\'t start it yet.';

  @override
  String get bpMeasureCuffRunning =>
      'The cuff is measuring. Don\'t move or talk.';

  @override
  String get bpMeasureCuffFailed =>
      'The cuff gave no reading. Switch it on, keep it close and try again.';

  @override
  String get bpMeasurePodConnecting => 'Connecting the pod…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms: no answer in time because the connection was too weak. Fjelia tries again with the next sync.';
  }
}
