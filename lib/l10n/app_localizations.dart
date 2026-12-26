import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_sk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('it'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('sk'),
  ];

  /// No description provided for @freeAi.
  ///
  /// In en, this message translates to:
  /// **'Free AI'**
  String get freeAi;

  /// No description provided for @freeAiUsageTracking.
  ///
  /// In en, this message translates to:
  /// **'To keep Free AI reliably available for everyone, we send a random installation ID. It helps us identify unusual usage and block abusive requests. The ID contains neither your name nor account details.'**
  String get freeAiUsageTracking;

  /// No description provided for @freeAiDescription.
  ///
  /// In en, this message translates to:
  /// **'Free AI provides free cloud chat and briefings through {host}. No separate account or API key is needed. Messages and a health/training summary are sent to this service after your confirmation.'**
  String freeAiDescription(String host);

  /// No description provided for @freeAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Free AI is not available in this build. Choose another provider.'**
  String get freeAiUnavailable;

  /// No description provided for @shareBriefingContextWithName.
  ///
  /// In en, this message translates to:
  /// **'A summary of your health and training data will be sent to {name}. This one-time approval also covers future cloud AI providers you select for briefings.'**
  String shareBriefingContextWithName(String name);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @training.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get training;

  /// No description provided for @weatherLocation.
  ///
  /// In en, this message translates to:
  /// **'Weather & Location'**
  String get weatherLocation;

  /// No description provided for @display.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get display;

  /// No description provided for @connections.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get connections;

  /// No description provided for @aiAndMore.
  ///
  /// In en, this message translates to:
  /// **'AI & More'**
  String get aiAndMore;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @runSetupAgain.
  ///
  /// In en, this message translates to:
  /// **'Run setup again'**
  String get runSetupAgain;

  /// No description provided for @runSetupAgainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accounts, race goal and training plan'**
  String get runSetupAgainSubtitle;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @dataExport.
  ///
  /// In en, this message translates to:
  /// **'Data Export'**
  String get dataExport;

  /// No description provided for @dataExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'CSV export, backup & restore'**
  String get dataExportSubtitle;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @developerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Debug mode, diagnostics'**
  String get developerSubtitle;

  /// No description provided for @debug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get debug;

  /// No description provided for @debugMode.
  ///
  /// In en, this message translates to:
  /// **'Debug mode'**
  String get debugMode;

  /// No description provided for @debugModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows the DEBUG tab'**
  String get debugModeSubtitle;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get reportBug;

  /// No description provided for @aiCoach.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI'**
  String get aiCoach;

  /// No description provided for @enableAiCoach.
  ///
  /// In en, this message translates to:
  /// **'Enable FjeliaAI'**
  String get enableAiCoach;

  /// No description provided for @onDeviceAiOrCloud.
  ///
  /// In en, this message translates to:
  /// **'On-device AI or cloud provider'**
  String get onDeviceAiOrCloud;

  /// No description provided for @provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get provider;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @chatAndAiBriefingsUse.
  ///
  /// In en, this message translates to:
  /// **'Chat and AI briefings use Apple Intelligence on this device. No API key required. If the model is unavailable, briefings show a non-AI summary.'**
  String get chatAndAiBriefingsUse;

  /// No description provided for @briefing.
  ///
  /// In en, this message translates to:
  /// **'Briefing'**
  String get briefing;

  /// No description provided for @useAppleIntelligenceForBriefings.
  ///
  /// In en, this message translates to:
  /// **'Use Apple Intelligence for briefings'**
  String get useAppleIntelligenceForBriefings;

  /// No description provided for @useOnDeviceAiFor.
  ///
  /// In en, this message translates to:
  /// **'Use on-device AI for briefings while keeping the selected provider for chat.'**
  String get useOnDeviceAiFor;

  /// No description provided for @healthDataSharing.
  ///
  /// In en, this message translates to:
  /// **'Health data sharing'**
  String get healthDataSharing;

  /// No description provided for @askOncePerChatSession.
  ///
  /// In en, this message translates to:
  /// **'Ask once per chat session'**
  String get askOncePerChatSession;

  /// No description provided for @otherwiseAskBeforeEveryCloud.
  ///
  /// In en, this message translates to:
  /// **'Otherwise ask before every cloud message'**
  String get otherwiseAskBeforeEveryCloud;

  /// No description provided for @reportABug.
  ///
  /// In en, this message translates to:
  /// **'Report a Bug'**
  String get reportABug;

  /// No description provided for @weatherData.
  ///
  /// In en, this message translates to:
  /// **'Weather data'**
  String get weatherData;

  /// No description provided for @openSourceLibraries.
  ///
  /// In en, this message translates to:
  /// **'Open source libraries'**
  String get openSourceLibraries;

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get license;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get apiKey;

  /// No description provided for @saveApiKey.
  ///
  /// In en, this message translates to:
  /// **'Save API key'**
  String get saveApiKey;

  /// No description provided for @feedbackBugReport.
  ///
  /// In en, this message translates to:
  /// **'Feedback & bug report'**
  String get feedbackBugReport;

  /// No description provided for @reportSentThankYou.
  ///
  /// In en, this message translates to:
  /// **'Report sent. Thank you!'**
  String get reportSentThankYou;

  /// No description provided for @weReadEveryMessageIf.
  ///
  /// In en, this message translates to:
  /// **'We read every message. If you left your email, you may get a reply.'**
  String get weReadEveryMessageIf;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @shareAnIdeaSuggestAn.
  ///
  /// In en, this message translates to:
  /// **'Share an idea, suggest an improvement, or tell us what happened and what you expected.'**
  String get shareAnIdeaSuggestAn;

  /// No description provided for @whatHappenedAndWhatDid.
  ///
  /// In en, this message translates to:
  /// **'What happened, and what did you expect?'**
  String get whatHappenedAndWhatDid;

  /// No description provided for @pleaseLeaveOutPasswordsApi.
  ///
  /// In en, this message translates to:
  /// **'Please leave out passwords, API keys and personal health readings.'**
  String get pleaseLeaveOutPasswordsApi;

  /// No description provided for @includeDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Include diagnostics'**
  String get includeDiagnostics;

  /// No description provided for @optionalLogsMayContainAccount.
  ///
  /// In en, this message translates to:
  /// **'Optional. Logs may contain account or health details. Review them below before sending.'**
  String get optionalLogsMayContainAccount;

  /// No description provided for @diagnosticsPreview.
  ///
  /// In en, this message translates to:
  /// **'DIAGNOSTICS PREVIEW'**
  String get diagnosticsPreview;

  /// No description provided for @sendingSharesYourEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Sending shares your email, subject, message and any selected diagnostics with Fjelia support at www.fjelia.com.'**
  String get sendingSharesYourEmailSubject;

  /// No description provided for @copyReport.
  ///
  /// In en, this message translates to:
  /// **'Copy report'**
  String get copyReport;

  /// No description provided for @shareReport.
  ///
  /// In en, this message translates to:
  /// **'Share report'**
  String get shareReport;

  /// No description provided for @appleHealth.
  ///
  /// In en, this message translates to:
  /// **'Apple Health'**
  String get appleHealth;

  /// No description provided for @connectedServices.
  ///
  /// In en, this message translates to:
  /// **'Connected Services'**
  String get connectedServices;

  /// No description provided for @hiloBloodPressureBle.
  ///
  /// In en, this message translates to:
  /// **'Hilo Blood Pressure BLE'**
  String get hiloBloodPressureBle;

  /// No description provided for @writeHeartDataToApple.
  ///
  /// In en, this message translates to:
  /// **'Write Heart data to Apple Health'**
  String get writeHeartDataToApple;

  /// No description provided for @writeWeightDataToApple.
  ///
  /// In en, this message translates to:
  /// **'Write Weight data to Apple Health'**
  String get writeWeightDataToApple;

  /// No description provided for @renphoScaleBle.
  ///
  /// In en, this message translates to:
  /// **'Renpho Scale (BLE)'**
  String get renphoScaleBle;

  /// No description provided for @polarH10HrvStrapBle.
  ///
  /// In en, this message translates to:
  /// **'Polar H10 (HRV strap, BLE)'**
  String get polarH10HrvStrapBle;

  /// No description provided for @dataSourcePriority.
  ///
  /// In en, this message translates to:
  /// **'Data Source Priority'**
  String get dataSourcePriority;

  /// No description provided for @whenMultipleSourcesProvideThe.
  ///
  /// In en, this message translates to:
  /// **'When multiple sources provide the same metric, the higher source wins. Drag to reorder.'**
  String get whenMultipleSourcesProvideThe;

  /// No description provided for @resetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get resetToDefault;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @healthPage.
  ///
  /// In en, this message translates to:
  /// **'Health Page'**
  String get healthPage;

  /// No description provided for @loadPage.
  ///
  /// In en, this message translates to:
  /// **'Load Page'**
  String get loadPage;

  /// No description provided for @healthMonitor.
  ///
  /// In en, this message translates to:
  /// **'Health Monitor'**
  String get healthMonitor;

  /// No description provided for @hrZones.
  ///
  /// In en, this message translates to:
  /// **'HR Zones'**
  String get hrZones;

  /// No description provided for @t30MinTtAvailableSync.
  ///
  /// In en, this message translates to:
  /// **'30-min TT available — sync HR zones'**
  String get t30MinTtAvailableSync;

  /// No description provided for @lt2Lt2BpmAt.
  ///
  /// In en, this message translates to:
  /// **'LT2 {lt2} bpm · {at}'**
  String lt2Lt2BpmAt(Object lt2, Object at);

  /// No description provided for @syncLabel.
  ///
  /// In en, this message translates to:
  /// **'SYNC'**
  String get syncLabel;

  /// No description provided for @autoadjust.
  ///
  /// In en, this message translates to:
  /// **'AUTOADJUST'**
  String get autoadjust;

  /// No description provided for @zoneI.
  ///
  /// In en, this message translates to:
  /// **'Zone {i}'**
  String zoneI(Object i);

  /// No description provided for @hrZones2.
  ///
  /// In en, this message translates to:
  /// **'HR ZONES'**
  String get hrZones2;

  /// No description provided for @ageRound.
  ///
  /// In en, this message translates to:
  /// **'age {round}'**
  String ageRound(Object round);

  /// No description provided for @basics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get basics;

  /// No description provided for @updateWaistMonthlyUsedFor.
  ///
  /// In en, this message translates to:
  /// **'ⓘ Update waist monthly — used for visceral fat estimate.'**
  String get updateWaistMonthlyUsedFor;

  /// No description provided for @alcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get alcohol;

  /// No description provided for @t1Drink033L.
  ///
  /// In en, this message translates to:
  /// **'1 drink ≈ 0.33 L beer / 0.2 L wine / 4 cl spirits'**
  String get t1Drink033L;

  /// No description provided for @clinicalLabsOptional.
  ///
  /// In en, this message translates to:
  /// **'Clinical labs (optional)'**
  String get clinicalLabsOptional;

  /// No description provided for @glycemic.
  ///
  /// In en, this message translates to:
  /// **'Glycemic'**
  String get glycemic;

  /// No description provided for @optimalForLongevity48.
  ///
  /// In en, this message translates to:
  /// **'Optimal for longevity: 4.8–5.4% · Prediabetes: 5.7–6.4%'**
  String get optimalForLongevity48;

  /// No description provided for @lipids.
  ///
  /// In en, this message translates to:
  /// **'Lipids'**
  String get lipids;

  /// No description provided for @apobReplacesLdlWhenBoth.
  ///
  /// In en, this message translates to:
  /// **'ApoB replaces LDL when both are entered.'**
  String get apobReplacesLdlWhenBoth;

  /// No description provided for @inflammationKidney.
  ///
  /// In en, this message translates to:
  /// **'Inflammation & Kidney'**
  String get inflammationKidney;

  /// No description provided for @changesAreSavedAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Changes are saved automatically'**
  String get changesAreSavedAutomatically;

  /// No description provided for @optionalTotalClimbingForThis.
  ///
  /// In en, this message translates to:
  /// **'Optional total climbing for this race.'**
  String get optionalTotalClimbingForThis;

  /// No description provided for @moreAboutThisEvent.
  ///
  /// In en, this message translates to:
  /// **'More about this event'**
  String get moreAboutThisEvent;

  /// No description provided for @distanceOfDistancekmKm.
  ///
  /// In en, this message translates to:
  /// **'Distance of {distanceKm} km?'**
  String distanceOfDistancekmKm(Object distanceKm);

  /// No description provided for @keepDistancekmKm.
  ///
  /// In en, this message translates to:
  /// **'Keep {distanceKm} km'**
  String keepDistancekmKm(Object distanceKm);

  /// No description provided for @useLikelyKm.
  ///
  /// In en, this message translates to:
  /// **'Use {likely} km'**
  String useLikelyKm(Object likely);

  /// No description provided for @thisBackupContainsNoCalendar.
  ///
  /// In en, this message translates to:
  /// **'This backup contains no calendar activities.'**
  String get thisBackupContainsNoCalendar;

  /// No description provided for @activities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get activities;

  /// No description provided for @exportActivitiesCsv.
  ///
  /// In en, this message translates to:
  /// **'Export activities CSV'**
  String get exportActivitiesCsv;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & restore'**
  String get backupRestore;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @restoreFromBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get restoreFromBackup;

  /// No description provided for @backupRestoredRestartTheApp.
  ///
  /// In en, this message translates to:
  /// **'Backup restored. Restart the app to reload all settings.'**
  String get backupRestoredRestartTheApp;

  /// No description provided for @raceGoals.
  ///
  /// In en, this message translates to:
  /// **'Race Goals'**
  String get raceGoals;

  /// No description provided for @casualGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Without a race'**
  String get casualGoalTitle;

  /// No description provided for @casualGoalHint.
  ///
  /// In en, this message translates to:
  /// **'No race planned? Fjelia plans anyway, from your current level. With no training yet, it starts with an easy 25-minute session.'**
  String get casualGoalHint;

  /// No description provided for @casualFun.
  ///
  /// In en, this message translates to:
  /// **'Fun'**
  String get casualFun;

  /// No description provided for @casualFunHint.
  ///
  /// In en, this message translates to:
  /// **'Easy sessions in your sports, for the joy of moving.'**
  String get casualFunHint;

  /// No description provided for @casualFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get casualFitness;

  /// No description provided for @casualFitnessHint.
  ///
  /// In en, this message translates to:
  /// **'Build up gently, with one harder session a week.'**
  String get casualFitnessHint;

  /// No description provided for @casualNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get casualNone;

  /// No description provided for @casualGoalAfterRace.
  ///
  /// In en, this message translates to:
  /// **'Applies once no race goal is set.'**
  String get casualGoalAfterRace;

  /// No description provided for @yourActivities.
  ///
  /// In en, this message translates to:
  /// **'Your Activities'**
  String get yourActivities;

  /// No description provided for @usedByAiCoachAnd.
  ///
  /// In en, this message translates to:
  /// **'Used by FjeliaAI and training plan. Plan sports marked with ✦.'**
  String get usedByAiCoachAnd;

  /// No description provided for @calendarWeekStart.
  ///
  /// In en, this message translates to:
  /// **'Calendar week start'**
  String get calendarWeekStart;

  /// No description provided for @trainingSecGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals & sports'**
  String get trainingSecGoals;

  /// No description provided for @trainingSecGoalsHint.
  ///
  /// In en, this message translates to:
  /// **'Race goals and the sports you do'**
  String get trainingSecGoalsHint;

  /// No description provided for @trainingSecSchedule.
  ///
  /// In en, this message translates to:
  /// **'Week & time'**
  String get trainingSecSchedule;

  /// No description provided for @trainingSecScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'Week start, rest and strength days, training times, hours'**
  String get trainingSecScheduleHint;

  /// No description provided for @trainingSecDetails.
  ///
  /// In en, this message translates to:
  /// **'Strength & nutrition'**
  String get trainingSecDetails;

  /// No description provided for @trainingSecDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Load unit and fuelling'**
  String get trainingSecDetailsHint;

  /// No description provided for @trainingSecReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders & heat'**
  String get trainingSecReminders;

  /// No description provided for @trainingSecRemindersHint.
  ///
  /// In en, this message translates to:
  /// **'Missed workouts and heat acclimation'**
  String get trainingSecRemindersHint;

  /// No description provided for @trainingSecPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Regenerate or delete planned workouts'**
  String get trainingSecPlanHint;

  /// No description provided for @planDefaultView.
  ///
  /// In en, this message translates to:
  /// **'Plan Default View'**
  String get planDefaultView;

  /// No description provided for @weeklySchedule.
  ///
  /// In en, this message translates to:
  /// **'Weekly Schedule'**
  String get weeklySchedule;

  /// No description provided for @trainingdaysperweekTrainingDaysTapTo.
  ///
  /// In en, this message translates to:
  /// **'{trainingDaysPerWeek, plural, one{{trainingDaysPerWeek} training day} other{{trainingDaysPerWeek} training days}} · tap to cycle Training / Rest / Strength'**
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek);

  /// No description provided for @updatePlanToThisSchedule.
  ///
  /// In en, this message translates to:
  /// **'Update plan to this schedule'**
  String get updatePlanToThisSchedule;

  /// No description provided for @updateStrengthSessions.
  ///
  /// In en, this message translates to:
  /// **'Update strength sessions'**
  String get updateStrengthSessions;

  /// No description provided for @sessionsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Sessions per day'**
  String get sessionsPerDay;

  /// No description provided for @canYouFitTwoWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Can you fit two workouts in one day?'**
  String get canYouFitTwoWorkouts;

  /// No description provided for @strengthLoadUnit.
  ///
  /// In en, this message translates to:
  /// **'Strength load unit'**
  String get strengthLoadUnit;

  /// No description provided for @weightsThemselvesAreSetIn.
  ///
  /// In en, this message translates to:
  /// **'Weights themselves are set in each workout and remembered from your history.'**
  String get weightsThemselvesAreSetIn;

  /// No description provided for @hoursAvailableWeek.
  ///
  /// In en, this message translates to:
  /// **'Hours available / week'**
  String get hoursAvailableWeek;

  /// No description provided for @hoursperweekHWeek.
  ///
  /// In en, this message translates to:
  /// **'{hoursPerWeek} h / week'**
  String hoursperweekHWeek(Object hoursPerWeek);

  /// No description provided for @hoursperweekH.
  ///
  /// In en, this message translates to:
  /// **'{hoursPerWeek} h'**
  String hoursperweekH(Object hoursPerWeek);

  /// No description provided for @heatAcclimation.
  ///
  /// In en, this message translates to:
  /// **'Heat Acclimation'**
  String get heatAcclimation;

  /// No description provided for @showHeatAcclimation.
  ///
  /// In en, this message translates to:
  /// **'Show Heat Acclimation'**
  String get showHeatAcclimation;

  /// No description provided for @weatherEvaluatedAgainstAConfigurable.
  ///
  /// In en, this message translates to:
  /// **'Weather evaluated against a configurable location.'**
  String get weatherEvaluatedAgainstAConfigurable;

  /// No description provided for @trainingPlan.
  ///
  /// In en, this message translates to:
  /// **'Training Plan'**
  String get trainingPlan;

  /// No description provided for @regenerateReplacesFutureSessionsAnd.
  ///
  /// In en, this message translates to:
  /// **'Regenerate replaces future sessions and rebuilds from today using current settings.'**
  String get regenerateReplacesFutureSessionsAnd;

  /// No description provided for @valueUpcomingWorkoutsGenerated.
  ///
  /// In en, this message translates to:
  /// **'{value, plural, one{{value} upcoming workout generated} other{{value} upcoming workouts generated}}'**
  String valueUpcomingWorkoutsGenerated(int value);

  /// No description provided for @generationFailedCheckYourRace.
  ///
  /// In en, this message translates to:
  /// **'Generation failed. Check your race goal and try again.'**
  String get generationFailedCheckYourRace;

  /// No description provided for @deleteAllWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Delete All Workouts'**
  String get deleteAllWorkouts;

  /// No description provided for @changesAreSavedAutomatically2.
  ///
  /// In en, this message translates to:
  /// **'✓ Changes are saved automatically'**
  String get changesAreSavedAutomatically2;

  /// No description provided for @countUpcomingWorkoutsGenerated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} upcoming workout generated} other{{count} upcoming workouts generated}}'**
  String countUpcomingWorkoutsGenerated(int count);

  /// No description provided for @importRaceGoalsFromGarmin.
  ///
  /// In en, this message translates to:
  /// **'Import race goals from Garmin'**
  String get importRaceGoalsFromGarmin;

  /// No description provided for @addRaceGoal.
  ///
  /// In en, this message translates to:
  /// **'Add race goal'**
  String get addRaceGoal;

  /// No description provided for @priorityTouppercase.
  ///
  /// In en, this message translates to:
  /// **'Priority {toUpperCase}'**
  String priorityTouppercase(Object toUpperCase);

  /// No description provided for @goalsAreSharedWithAi.
  ///
  /// In en, this message translates to:
  /// **'Goals are shared with FjeliaAI. Priority A, B and C decide how the plan weighs your races against each other.'**
  String get goalsAreSharedWithAi;

  /// No description provided for @deletingWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Deleting workouts'**
  String get deletingWorkouts;

  /// No description provided for @cityOrTown.
  ///
  /// In en, this message translates to:
  /// **'City or town'**
  String get cityOrTown;

  /// No description provided for @eGHannoverOrPalma.
  ///
  /// In en, this message translates to:
  /// **'e.g. Hannover or Palma'**
  String get eGHannoverOrPalma;

  /// No description provided for @noCitiesFoundTryA.
  ///
  /// In en, this message translates to:
  /// **'No cities found. Try a nearby town.'**
  String get noCitiesFoundTryA;

  /// No description provided for @chooseTheLocationForThe.
  ///
  /// In en, this message translates to:
  /// **'Choose the location for the Plan forecast, radar and heat acclimation. Weather works even when heat acclimation is off.'**
  String get chooseTheLocationForThe;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @disableLocalWeatherAndLocation.
  ///
  /// In en, this message translates to:
  /// **'Disable local weather and location requests'**
  String get disableLocalWeatherAndLocation;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get currentLocation;

  /// No description provided for @followYourDeviceLocation.
  ///
  /// In en, this message translates to:
  /// **'Follow your device location'**
  String get followYourDeviceLocation;

  /// No description provided for @fixedLocation.
  ///
  /// In en, this message translates to:
  /// **'Fixed location'**
  String get fixedLocation;

  /// No description provided for @chooseACityOrEnter.
  ///
  /// In en, this message translates to:
  /// **'Choose a city or enter coordinates'**
  String get chooseACityOrEnter;

  /// No description provided for @chooseCity.
  ///
  /// In en, this message translates to:
  /// **'Choose city'**
  String get chooseCity;

  /// No description provided for @coordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get coordinates;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @saveLocation.
  ///
  /// In en, this message translates to:
  /// **'Save location'**
  String get saveLocation;

  /// No description provided for @refreshCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Refresh current location'**
  String get refreshCurrentLocation;

  /// No description provided for @citySearchOpenMeteoGeonames.
  ///
  /// In en, this message translates to:
  /// **'City search: Open-Meteo / GeoNames'**
  String get citySearchOpenMeteoGeonames;

  /// No description provided for @cityNamesOpenstreetmap.
  ///
  /// In en, this message translates to:
  /// **'City names: © OpenStreetMap'**
  String get cityNamesOpenstreetmap;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'ENERGY'**
  String get energy;

  /// No description provided for @currentEnergy.
  ///
  /// In en, this message translates to:
  /// **'CURRENT ENERGY'**
  String get currentEnergy;

  /// No description provided for @dailyTimeline.
  ///
  /// In en, this message translates to:
  /// **'DAILY TIMELINE'**
  String get dailyTimeline;

  /// No description provided for @valueValue2.
  ///
  /// In en, this message translates to:
  /// **'{value} → {value2}'**
  String valueValue2(Object value, Object value2);

  /// No description provided for @energy2.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy2;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @bloodPressureInsights.
  ///
  /// In en, this message translates to:
  /// **'BLOOD PRESSURE INSIGHTS'**
  String get bloodPressureInsights;

  /// No description provided for @sys.
  ///
  /// In en, this message translates to:
  /// **' Sys'**
  String get sys;

  /// No description provided for @diaMmhg.
  ///
  /// In en, this message translates to:
  /// **' Dia · mmHg'**
  String get diaMmhg;

  /// No description provided for @previousBloodPressurePeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous blood-pressure period'**
  String get previousBloodPressurePeriod;

  /// No description provided for @nextBloodPressurePeriod.
  ///
  /// In en, this message translates to:
  /// **'Next blood-pressure period'**
  String get nextBloodPressurePeriod;

  /// No description provided for @nightDipping.
  ///
  /// In en, this message translates to:
  /// **'Night Dipping'**
  String get nightDipping;

  /// No description provided for @noMeasurementsInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'No measurements in this period'**
  String get noMeasurementsInThisPeriod;

  /// No description provided for @fullscreenBloodPressureChart.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen blood-pressure chart'**
  String get fullscreenBloodPressureChart;

  /// No description provided for @barsMinMaxLineDots.
  ///
  /// In en, this message translates to:
  /// **'Bars: min–max · dots: average · tap for details'**
  String get barsMinMaxLineDots;

  /// No description provided for @noMeasurements.
  ///
  /// In en, this message translates to:
  /// **'No measurements'**
  String get noMeasurements;

  /// No description provided for @round.
  ///
  /// In en, this message translates to:
  /// **'{round}'**
  String round(Object round);

  /// No description provided for @sysSys2Mmhg.
  ///
  /// In en, this message translates to:
  /// **'{sys}–{sys2} mmHg'**
  String sysSys2Mmhg(Object sys, Object sys2);

  /// No description provided for @lengthReadingsAverageMinMax.
  ///
  /// In en, this message translates to:
  /// **'{length, plural, one{{length} reading} other{{length} readings}} · average / min–max'**
  String lengthReadingsAverageMinMax(int length);

  /// No description provided for @bloodPressureTouppercaseMmhg.
  ///
  /// In en, this message translates to:
  /// **'BLOOD PRESSURE · {toUpperCase} · mmHg'**
  String bloodPressureTouppercaseMmhg(Object toUpperCase);

  /// No description provided for @closeFullscreenBloodPressureChart.
  ///
  /// In en, this message translates to:
  /// **'Close fullscreen blood-pressure chart'**
  String get closeFullscreenBloodPressureChart;

  /// No description provided for @chooseScale.
  ///
  /// In en, this message translates to:
  /// **'Choose scale'**
  String get chooseScale;

  /// No description provided for @noScalesFoundStepOn.
  ///
  /// In en, this message translates to:
  /// **'No scales found. Step on your scale and try again.'**
  String get noScalesFoundStepOn;

  /// No description provided for @nameRssiDbm.
  ///
  /// In en, this message translates to:
  /// **'{name} · {rssi} dBm'**
  String nameRssiDbm(Object name, Object rssi);

  /// No description provided for @renphoSaved.
  ///
  /// In en, this message translates to:
  /// **'RENPHO saved:'**
  String get renphoSaved;

  /// No description provided for @renphoScaleBle2.
  ///
  /// In en, this message translates to:
  /// **'RENPHO Scale (BLE)'**
  String get renphoScaleBle2;

  /// No description provided for @changeMeasurementType.
  ///
  /// In en, this message translates to:
  /// **'Change measurement type'**
  String get changeMeasurementType;

  /// No description provided for @addMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Add Measurement'**
  String get addMeasurement;

  /// No description provided for @whatAreYouMeasuring.
  ///
  /// In en, this message translates to:
  /// **'What are you measuring?'**
  String get whatAreYouMeasuring;

  /// No description provided for @chooseAnotherMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Choose another measurement'**
  String get chooseAnotherMeasurement;

  /// No description provided for @saveMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Save measurement'**
  String get saveMeasurement;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @connectHiloService.
  ///
  /// In en, this message translates to:
  /// **'Connect Hilo Service'**
  String get connectHiloService;

  /// No description provided for @connectHilo.
  ///
  /// In en, this message translates to:
  /// **'Connect Hilo'**
  String get connectHilo;

  /// No description provided for @connectCoros.
  ///
  /// In en, this message translates to:
  /// **'Connect Coros'**
  String get connectCoros;

  /// No description provided for @europe.
  ///
  /// In en, this message translates to:
  /// **'Europe'**
  String get europe;

  /// No description provided for @unitedStates.
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get unitedStates;

  /// No description provided for @asia.
  ///
  /// In en, this message translates to:
  /// **'Asia'**
  String get asia;

  /// No description provided for @bluetoothBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth · blood pressure'**
  String get bluetoothBloodPressure;

  /// No description provided for @onbBpMonitorTile.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth · Omron, standard, Hilo cuff'**
  String get onbBpMonitorTile;

  /// No description provided for @onbIndoorTile.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth · Concept2, rowers, bikes'**
  String get onbIndoorTile;

  /// No description provided for @cloudCuffData.
  ///
  /// In en, this message translates to:
  /// **'Cloud · cuff data'**
  String get cloudCuffData;

  /// No description provided for @apiSync.
  ///
  /// In en, this message translates to:
  /// **'API sync'**
  String get apiSync;

  /// No description provided for @bluetoothHrvStrap.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth · HRV strap'**
  String get bluetoothHrvStrap;

  /// No description provided for @accesslinkApi.
  ///
  /// In en, this message translates to:
  /// **'AccessLink API'**
  String get accesslinkApi;

  /// No description provided for @systemHealthData.
  ///
  /// In en, this message translates to:
  /// **'System health data'**
  String get systemHealthData;

  /// No description provided for @cloudScaleHistory.
  ///
  /// In en, this message translates to:
  /// **'Cloud · scale history'**
  String get cloudScaleHistory;

  /// No description provided for @bluetoothWeightBody.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth · weight & body'**
  String get bluetoothWeightBody;

  /// No description provided for @connectYourDevices.
  ///
  /// In en, this message translates to:
  /// **'Connect your devices'**
  String get connectYourDevices;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @connectGarmin.
  ///
  /// In en, this message translates to:
  /// **'Connect Garmin'**
  String get connectGarmin;

  /// No description provided for @connectAppleHealth.
  ///
  /// In en, this message translates to:
  /// **'Connect Apple Health'**
  String get connectAppleHealth;

  /// No description provided for @dataSynced.
  ///
  /// In en, this message translates to:
  /// **'DATA SYNCED'**
  String get dataSynced;

  /// No description provided for @pairHiloPod.
  ///
  /// In en, this message translates to:
  /// **'Pair Hilo Pod'**
  String get pairHiloPod;

  /// No description provided for @chooseStrap.
  ///
  /// In en, this message translates to:
  /// **'Choose strap'**
  String get chooseStrap;

  /// No description provided for @namePaired.
  ///
  /// In en, this message translates to:
  /// **'{name} paired.'**
  String namePaired(Object name);

  /// No description provided for @pairPolarH10.
  ///
  /// In en, this message translates to:
  /// **'Pair Polar H10'**
  String get pairPolarH10;

  /// No description provided for @forget.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get forget;

  /// No description provided for @sendWorkoutToPolar.
  ///
  /// In en, this message translates to:
  /// **'Send workout to Polar'**
  String get sendWorkoutToPolar;

  /// No description provided for @connectPolar.
  ///
  /// In en, this message translates to:
  /// **'Connect Polar'**
  String get connectPolar;

  /// No description provided for @signInWithPolarFlow.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Polar Flow'**
  String get signInWithPolarFlow;

  /// No description provided for @syncsSleepStagesHrvResting.
  ///
  /// In en, this message translates to:
  /// **'Syncs sleep stages · HRV · resting HR · workouts · steps'**
  String get syncsSleepStagesHrvResting;

  /// No description provided for @savedForV.
  ///
  /// In en, this message translates to:
  /// **'Saved for {v}'**
  String savedForV(Object v);

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @polarEMail.
  ///
  /// In en, this message translates to:
  /// **'Polar e-mail'**
  String get polarEMail;

  /// No description provided for @polarPassword.
  ///
  /// In en, this message translates to:
  /// **'Polar password'**
  String get polarPassword;

  /// No description provided for @pairRenphoScale.
  ///
  /// In en, this message translates to:
  /// **'Pair RENPHO Scale'**
  String get pairRenphoScale;

  /// No description provided for @connectRenpho.
  ///
  /// In en, this message translates to:
  /// **'Connect Renpho'**
  String get connectRenpho;

  /// No description provided for @connectSuunto.
  ///
  /// In en, this message translates to:
  /// **'Connect Suunto'**
  String get connectSuunto;

  /// No description provided for @smsSentToTrim.
  ///
  /// In en, this message translates to:
  /// **'SMS sent to {trim}'**
  String smsSentToTrim(Object trim);

  /// No description provided for @resendSms.
  ///
  /// In en, this message translates to:
  /// **'Resend SMS'**
  String get resendSms;

  /// No description provided for @retryLoadingPreferences.
  ///
  /// In en, this message translates to:
  /// **'Retry loading preferences'**
  String get retryLoadingPreferences;

  /// No description provided for @weeklyTrainingTimeTostringasfixedH.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY TRAINING TIME · {toStringAsFixed} h'**
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed);

  /// No description provided for @tapADayToCycle.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to cycle Training / Rest / Strength.'**
  String get tapADayToCycle;

  /// No description provided for @wipeAllData.
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get wipeAllData;

  /// No description provided for @wipeAllDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything on this device, as after a new install'**
  String get wipeAllDataSubtitle;

  /// No description provided for @wipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all data?'**
  String get wipeTitle;

  /// No description provided for @wipeMessage.
  ///
  /// In en, this message translates to:
  /// **'This deletes everything Fjelia keeps on this device: activities, plans, health values, photos and videos, settings and sign-ins. It cannot be undone. Make a backup first if you want to keep your data.'**
  String get wipeMessage;

  /// No description provided for @wipeMakeBackup.
  ///
  /// In en, this message translates to:
  /// **'Make a backup'**
  String get wipeMakeBackup;

  /// No description provided for @wipeContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get wipeContinue;

  /// No description provided for @wipeSureTitle.
  ///
  /// In en, this message translates to:
  /// **'Really delete everything?'**
  String get wipeSureTitle;

  /// No description provided for @wipeSureMessage.
  ///
  /// In en, this message translates to:
  /// **'Fjelia then starts again as after a new install. Apple Health and the connected services keep their own data; downloaded AI models stay.'**
  String get wipeSureMessage;

  /// No description provided for @wipeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get wipeConfirm;

  /// No description provided for @wipeRunning.
  ///
  /// In en, this message translates to:
  /// **'Deleting all data…'**
  String get wipeRunning;

  /// No description provided for @wipeRecordingActive.
  ///
  /// In en, this message translates to:
  /// **'Stop the recording first.'**
  String get wipeRecordingActive;

  /// No description provided for @hrZoneConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'{sport}: two different zone sets'**
  String hrZoneConflictTitle(String sport);

  /// No description provided for @hrZoneConflictBody.
  ///
  /// In en, this message translates to:
  /// **'Fjelia kept your zones in two places, and they differ. Which ones are right? Your choice applies from the start of the zones in use.'**
  String get hrZoneConflictBody;

  /// No description provided for @hrZoneConflictHistory.
  ///
  /// In en, this message translates to:
  /// **'Zone history'**
  String get hrZoneConflictHistory;

  /// No description provided for @hrZoneConflictSettings.
  ///
  /// In en, this message translates to:
  /// **'Earlier settings'**
  String get hrZoneConflictSettings;

  /// No description provided for @hrZoneConflictEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate (Karvonen)'**
  String get hrZoneConflictEstimate;

  /// No description provided for @hrZoneConflictCheck.
  ///
  /// In en, this message translates to:
  /// **'Please check your zones'**
  String get hrZoneConflictCheck;

  /// No description provided for @hrZonesMeasuredWith.
  ///
  /// In en, this message translates to:
  /// **'Measured with the zones from {date}'**
  String hrZonesMeasuredWith(String date);

  /// No description provided for @hrZonesMeasuredWithFirst.
  ///
  /// In en, this message translates to:
  /// **'Measured with your first zones'**
  String get hrZonesMeasuredWithFirst;

  /// No description provided for @zoneSourceManual.
  ///
  /// In en, this message translates to:
  /// **'set by you'**
  String get zoneSourceManual;

  /// No description provided for @zoneSourceDevice.
  ///
  /// In en, this message translates to:
  /// **'from your watch'**
  String get zoneSourceDevice;

  /// No description provided for @zoneSourceLt1.
  ///
  /// In en, this message translates to:
  /// **'LT1 test'**
  String get zoneSourceLt1;

  /// No description provided for @zoneSourceLt2.
  ///
  /// In en, this message translates to:
  /// **'LT2 test'**
  String get zoneSourceLt2;

  /// No description provided for @zoneSourceLt2Bike.
  ///
  /// In en, this message translates to:
  /// **'cycling threshold'**
  String get zoneSourceLt2Bike;

  /// No description provided for @zoneSourceDerived.
  ///
  /// In en, this message translates to:
  /// **'from your running zones'**
  String get zoneSourceDerived;

  /// No description provided for @zoneSourceEstimate.
  ///
  /// In en, this message translates to:
  /// **'estimate (Karvonen)'**
  String get zoneSourceEstimate;

  /// No description provided for @zoneSourceResolved.
  ///
  /// In en, this message translates to:
  /// **'your choice'**
  String get zoneSourceResolved;

  /// No description provided for @zoneSourceInitial.
  ///
  /// In en, this message translates to:
  /// **'first zones'**
  String get zoneSourceInitial;

  /// No description provided for @hrZoneFarFromEstimate.
  ///
  /// In en, this message translates to:
  /// **'{sport}: your zones are more than 10 bpm away from the estimate ({zones}). Check them?'**
  String hrZoneFarFromEstimate(String sport, String zones);

  /// No description provided for @hrZoneCyclingAboveRunning.
  ///
  /// In en, this message translates to:
  /// **'Your cycling zones are above your running zones. They are usually about 5 bpm lower. Check them?'**
  String get hrZoneCyclingAboveRunning;

  /// No description provided for @hrZoneUseEstimate.
  ///
  /// In en, this message translates to:
  /// **'Use the estimate'**
  String get hrZoneUseEstimate;

  /// No description provided for @zoneChangeStart.
  ///
  /// In en, this message translates to:
  /// **'Change start date'**
  String get zoneChangeStart;

  /// No description provided for @hrZoneNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your heart-rate zones changed'**
  String get hrZoneNoticeTitle;

  /// No description provided for @hrZoneNoticeLine.
  ///
  /// In en, this message translates to:
  /// **'{sport} ({source}): {changes}'**
  String hrZoneNoticeLine(String sport, String source, String changes);

  /// No description provided for @hrZoneNoticeFrom.
  ///
  /// In en, this message translates to:
  /// **'{zone} from {bpm}'**
  String hrZoneNoticeFrom(String zone, String bpm);

  /// No description provided for @hrZoneNoticeChannel.
  ///
  /// In en, this message translates to:
  /// **'Heart-rate zones'**
  String get hrZoneNoticeChannel;

  /// No description provided for @hrZoneNoticeSetting.
  ///
  /// In en, this message translates to:
  /// **'Tell me when my zones change'**
  String get hrZoneNoticeSetting;

  /// No description provided for @hrZoneNoticeSettingHint.
  ///
  /// In en, this message translates to:
  /// **'When your watch changes your heart-rate zones. At most once a day.'**
  String get hrZoneNoticeSettingHint;

  /// No description provided for @hrZonesNewSince.
  ///
  /// In en, this message translates to:
  /// **'{sport}: new heart-rate zones since {date}'**
  String hrZonesNewSince(String sport, String date);

  /// No description provided for @doubleDayOk.
  ///
  /// In en, this message translates to:
  /// **'Double day ok'**
  String get doubleDayOk;

  /// No description provided for @doubleDayNeedsHours.
  ///
  /// In en, this message translates to:
  /// **'Double days need at least 5 h a week.'**
  String get doubleDayNeedsHours;

  /// No description provided for @birthYearOptional.
  ///
  /// In en, this message translates to:
  /// **'Birth year (optional)'**
  String get birthYearOptional;

  /// No description provided for @addAnother.
  ///
  /// In en, this message translates to:
  /// **'Add another'**
  String get addAnother;

  /// No description provided for @knowYourBodyTrainSmarter.
  ///
  /// In en, this message translates to:
  /// **'Know your body.\nTrain smarter.'**
  String get knowYourBodyTrainSmarter;

  /// No description provided for @allYourHealthDevicesOne.
  ///
  /// In en, this message translates to:
  /// **'All your health devices. One intelligent view.'**
  String get allYourHealthDevicesOne;

  /// No description provided for @areYouReadyToTrain.
  ///
  /// In en, this message translates to:
  /// **'Are you ready to train today?'**
  String get areYouReadyToTrain;

  /// No description provided for @hrvRecoveryScoreRestingHr.
  ///
  /// In en, this message translates to:
  /// **'HRV · Recovery Score · Resting HR'**
  String get hrvRecoveryScoreRestingHr;

  /// No description provided for @didYouActuallyRecoverLast.
  ///
  /// In en, this message translates to:
  /// **'Did you actually recover last night?'**
  String get didYouActuallyRecoverLast;

  /// No description provided for @sleepStagesDeepSleepSpo.
  ///
  /// In en, this message translates to:
  /// **'Sleep Stages · Deep Sleep · SpO₂'**
  String get sleepStagesDeepSleepSpo;

  /// No description provided for @isYourBloodPressureUnder.
  ///
  /// In en, this message translates to:
  /// **'Is your blood pressure under control?'**
  String get isYourBloodPressureUnder;

  /// No description provided for @continuousBpNightDippingTrends.
  ///
  /// In en, this message translates to:
  /// **'Continuous BP · Night Dipping · Trends'**
  String get continuousBpNightDippingTrends;

  /// No description provided for @howHardDidYouPush.
  ///
  /// In en, this message translates to:
  /// **'How hard did you push this week?'**
  String get howHardDidYouPush;

  /// No description provided for @trainingLoadTrimpStrainScore.
  ///
  /// In en, this message translates to:
  /// **'Training Load · TRIMP · Strain Score'**
  String get trainingLoadTrimpStrainScore;

  /// No description provided for @isYourBodyCompositionImproving.
  ///
  /// In en, this message translates to:
  /// **'Is your body composition improving?'**
  String get isYourBodyCompositionImproving;

  /// No description provided for @weightBodyFatMuscleMass.
  ///
  /// In en, this message translates to:
  /// **'Weight · Body Fat · Muscle Mass'**
  String get weightBodyFatMuscleMass;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @yourDataStaysOnYour.
  ///
  /// In en, this message translates to:
  /// **'Your data. You choose what to share.'**
  String get yourDataStaysOnYour;

  /// No description provided for @bodyScale.
  ///
  /// In en, this message translates to:
  /// **'Body Scale'**
  String get bodyScale;

  /// No description provided for @bodyComposition.
  ///
  /// In en, this message translates to:
  /// **'Body Composition'**
  String get bodyComposition;

  /// No description provided for @sleep.
  ///
  /// In en, this message translates to:
  /// **'SLEEP'**
  String get sleep;

  /// No description provided for @sleepPerformance.
  ///
  /// In en, this message translates to:
  /// **'SLEEP PERFORMANCE'**
  String get sleepPerformance;

  /// No description provided for @sleepHistory.
  ///
  /// In en, this message translates to:
  /// **'Sleep history'**
  String get sleepHistory;

  /// No description provided for @labelValue.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String labelValue(Object label, Object value);

  /// No description provided for @lessLabel.
  ///
  /// In en, this message translates to:
  /// **'Less {label}'**
  String lessLabel(Object label);

  /// No description provided for @moreLabel.
  ///
  /// In en, this message translates to:
  /// **'More {label}'**
  String moreLabel(Object label);

  /// No description provided for @gymMode.
  ///
  /// In en, this message translates to:
  /// **'Gym mode'**
  String get gymMode;

  /// No description provided for @finishWorkout.
  ///
  /// In en, this message translates to:
  /// **'Finish workout'**
  String get finishWorkout;

  /// No description provided for @workoutActions.
  ///
  /// In en, this message translates to:
  /// **'Workout actions'**
  String get workoutActions;

  /// No description provided for @discardWorkout.
  ///
  /// In en, this message translates to:
  /// **'Discard workout'**
  String get discardWorkout;

  /// No description provided for @allSetsRecorded.
  ///
  /// In en, this message translates to:
  /// **'All sets recorded'**
  String get allSetsRecorded;

  /// No description provided for @reviewSets.
  ///
  /// In en, this message translates to:
  /// **'Review sets'**
  String get reviewSets;

  /// No description provided for @rest.
  ///
  /// In en, this message translates to:
  /// **'REST'**
  String get rest;

  /// No description provided for @plannedResttarget.
  ///
  /// In en, this message translates to:
  /// **'Planned {restTarget}'**
  String plannedResttarget(Object restTarget);

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get seconds;

  /// No description provided for @everySetIsSavedAs.
  ///
  /// In en, this message translates to:
  /// **'Every set is saved as you go. Close this screen any time and resume from the planned workout.'**
  String get everySetIsSavedAs;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @unofficialTitle.
  ///
  /// In en, this message translates to:
  /// **'Unofficial connection'**
  String get unofficialTitle;

  /// No description provided for @unofficialAccountBody.
  ///
  /// In en, this message translates to:
  /// **'{service} is not provided or supported by its maker: Fjelia signs in the way the maker\'s own app does. It can stop working at any time, and using it may conflict with {service}\'s terms of use. Use it only with your own account. Your sign-in details stay on this device.'**
  String unofficialAccountBody(String service);

  /// No description provided for @unofficialBluetoothBody.
  ///
  /// In en, this message translates to:
  /// **'Fjelia reads {service} directly over Bluetooth, without the maker\'s app, account or servers. This is not provided or supported by the maker. It can stop working at any time, and using it may conflict with the maker\'s terms. Use it only with your own device.'**
  String unofficialBluetoothBody(String service);

  /// No description provided for @unofficialAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get unofficialAccept;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @effortScale.
  ///
  /// In en, this message translates to:
  /// **'Effort scale'**
  String get effortScale;

  /// No description provided for @setType.
  ///
  /// In en, this message translates to:
  /// **'Set type'**
  String get setType;

  /// No description provided for @reps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get reps;

  /// No description provided for @range.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get range;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @t45Or100.
  ///
  /// In en, this message translates to:
  /// **'45 or 1:00'**
  String get t45Or100;

  /// No description provided for @blankWhenNotSet.
  ///
  /// In en, this message translates to:
  /// **'Blank when not set'**
  String get blankWhenNotSet;

  /// No description provided for @redBand.
  ///
  /// In en, this message translates to:
  /// **'Red band'**
  String get redBand;

  /// No description provided for @t90Or130.
  ///
  /// In en, this message translates to:
  /// **'90 or 1:30'**
  String get t90Or130;

  /// No description provided for @blankWhenUnknown.
  ///
  /// In en, this message translates to:
  /// **'Blank when unknown'**
  String get blankWhenUnknown;

  /// No description provided for @usePlannedLoad.
  ///
  /// In en, this message translates to:
  /// **'Use planned load'**
  String get usePlannedLoad;

  /// No description provided for @blankWhenNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'Blank when not measured'**
  String get blankWhenNotMeasured;

  /// No description provided for @exercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get exercise;

  /// No description provided for @changingTheLoadConventionStarts.
  ///
  /// In en, this message translates to:
  /// **'Changing the load convention starts a separate history for this exercise.'**
  String get changingTheLoadConventionStarts;

  /// No description provided for @barbellMachine.
  ///
  /// In en, this message translates to:
  /// **'Barbell, machine…'**
  String get barbellMachine;

  /// No description provided for @load.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get load;

  /// No description provided for @loadRefersTo.
  ///
  /// In en, this message translates to:
  /// **'Load refers to'**
  String get loadRefersTo;

  /// No description provided for @t2ForAPair.
  ///
  /// In en, this message translates to:
  /// **'2 for a pair'**
  String get t2ForAPair;

  /// No description provided for @repetitions.
  ///
  /// In en, this message translates to:
  /// **'Repetitions'**
  String get repetitions;

  /// No description provided for @availablePlatesOrDumbbells.
  ///
  /// In en, this message translates to:
  /// **'Available plates or dumbbells'**
  String get availablePlatesOrDumbbells;

  /// No description provided for @rememberForThisEquipment.
  ///
  /// In en, this message translates to:
  /// **'Remember for this equipment'**
  String get rememberForThisEquipment;

  /// No description provided for @findOrNameAnExercise.
  ///
  /// In en, this message translates to:
  /// **'Find or name an exercise'**
  String get findOrNameAnExercise;

  /// No description provided for @createTrim.
  ///
  /// In en, this message translates to:
  /// **'Create “{trim}”'**
  String createTrim(Object trim);

  /// No description provided for @customExercise.
  ///
  /// In en, this message translates to:
  /// **'Custom exercise'**
  String get customExercise;

  /// No description provided for @smallestLoadStep.
  ///
  /// In en, this message translates to:
  /// **'Smallest load step'**
  String get smallestLoadStep;

  /// No description provided for @whatRemoved.
  ///
  /// In en, this message translates to:
  /// **'{what} removed'**
  String whatRemoved(Object what);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @performance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performance;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get addExercise;

  /// No description provided for @finishLog.
  ///
  /// In en, this message translates to:
  /// **'Finish log'**
  String get finishLog;

  /// No description provided for @keepAsDraft.
  ///
  /// In en, this message translates to:
  /// **'Keep as draft'**
  String get keepAsDraft;

  /// No description provided for @actionsForName.
  ///
  /// In en, this message translates to:
  /// **'Actions for {name}'**
  String actionsForName(Object name);

  /// No description provided for @editExercise.
  ///
  /// In en, this message translates to:
  /// **'Edit exercise'**
  String get editExercise;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @addSet.
  ///
  /// In en, this message translates to:
  /// **'Add set'**
  String get addSet;

  /// No description provided for @removeLastSet.
  ///
  /// In en, this message translates to:
  /// **'Remove last set'**
  String get removeLastSet;

  /// No description provided for @saveAsTemplate.
  ///
  /// In en, this message translates to:
  /// **'Save as template'**
  String get saveAsTemplate;

  /// No description provided for @savedTitleAsATemplate.
  ///
  /// In en, this message translates to:
  /// **'Saved “{title}” as a template. This workout is unchanged until you save it.'**
  String savedTitleAsATemplate(Object title);

  /// No description provided for @nameSetN.
  ///
  /// In en, this message translates to:
  /// **'{name} · Set {n}'**
  String nameSetN(Object name, Object n);

  /// No description provided for @nameAllWorkingSets.
  ///
  /// In en, this message translates to:
  /// **'{name} · All working sets'**
  String nameAllWorkingSets(Object name);

  /// No description provided for @labelRest.
  ///
  /// In en, this message translates to:
  /// **'{label} rest'**
  String labelRest(Object label);

  /// No description provided for @secondsOrMSs.
  ///
  /// In en, this message translates to:
  /// **'Seconds or m:ss'**
  String get secondsOrMSs;

  /// No description provided for @applyToAllSets.
  ///
  /// In en, this message translates to:
  /// **'Apply to all sets'**
  String get applyToAllSets;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @supersetWithNext.
  ///
  /// In en, this message translates to:
  /// **'Superset with next'**
  String get supersetWithNext;

  /// No description provided for @circuitWithNext.
  ///
  /// In en, this message translates to:
  /// **'Circuit with next'**
  String get circuitWithNext;

  /// No description provided for @actionsForSetN.
  ///
  /// In en, this message translates to:
  /// **'Actions for set {n}'**
  String actionsForSetN(Object n);

  /// No description provided for @editSet.
  ///
  /// In en, this message translates to:
  /// **'Edit set'**
  String get editSet;

  /// No description provided for @duplicateSet.
  ///
  /// In en, this message translates to:
  /// **'Duplicate set'**
  String get duplicateSet;

  /// No description provided for @removeSet.
  ///
  /// In en, this message translates to:
  /// **'Remove set'**
  String get removeSet;

  /// No description provided for @labelActions.
  ///
  /// In en, this message translates to:
  /// **'{label} actions'**
  String labelActions(Object label);

  /// No description provided for @editRests.
  ///
  /// In en, this message translates to:
  /// **'Edit rests'**
  String get editRests;

  /// No description provided for @ungroup.
  ///
  /// In en, this message translates to:
  /// **'Ungroup'**
  String get ungroup;

  /// No description provided for @editExercises.
  ///
  /// In en, this message translates to:
  /// **'Edit exercises'**
  String get editExercises;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChanges;

  /// No description provided for @couldNotSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save: {error}'**
  String couldNotSaveError(Object error);

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exercises;

  /// No description provided for @noExercisesArePlannedFor.
  ///
  /// In en, this message translates to:
  /// **'No exercises are planned for this workout yet. The notes above describe it.'**
  String get noExercisesArePlannedFor;

  /// No description provided for @addExercises.
  ///
  /// In en, this message translates to:
  /// **'Add exercises'**
  String get addExercises;

  /// No description provided for @fromTheBuiltInTemplate.
  ///
  /// In en, this message translates to:
  /// **'From the built-in template. Loads are yours to set; history appears once you log a workout.'**
  String get fromTheBuiltInTemplate;

  /// No description provided for @shareExerciseList.
  ///
  /// In en, this message translates to:
  /// **'Share exercise list'**
  String get shareExerciseList;

  /// No description provided for @noSavedStrengthTemplatesYet.
  ///
  /// In en, this message translates to:
  /// **'No saved strength templates yet. Save one from a planned workout first.'**
  String get noSavedStrengthTemplatesYet;

  /// No description provided for @compareWith.
  ///
  /// In en, this message translates to:
  /// **'Compare with'**
  String get compareWith;

  /// No description provided for @estimated1rmUnit.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1RM {unit}'**
  String estimated1rmUnit(Object unit);

  /// No description provided for @plannedNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Planned, not recorded'**
  String get plannedNotRecorded;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @editPerformance.
  ///
  /// In en, this message translates to:
  /// **'Edit performance'**
  String get editPerformance;

  /// No description provided for @compareWithASavedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Compare with a saved workout'**
  String get compareWithASavedWorkout;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @radarUnavailableRetry.
  ///
  /// In en, this message translates to:
  /// **'Radar unavailable · Retry'**
  String get radarUnavailableRetry;

  /// No description provided for @radar.
  ///
  /// In en, this message translates to:
  /// **'Radar'**
  String get radar;

  /// No description provided for @weatherDataByRainviewer.
  ///
  /// In en, this message translates to:
  /// **'Weather data by RainViewer'**
  String get weatherDataByRainviewer;

  /// No description provided for @openstreetmapContributors.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get openstreetmapContributors;

  /// No description provided for @weather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weather;

  /// No description provided for @weatherUnavailableRetry.
  ///
  /// In en, this message translates to:
  /// **'Weather unavailable · Retry'**
  String get weatherUnavailableRetry;

  /// No description provided for @chooseAFixedLocationIn.
  ///
  /// In en, this message translates to:
  /// **'Choose a fixed location in Weather & Location settings, or allow location access for local weather.'**
  String get chooseAFixedLocationIn;

  /// No description provided for @locationSettings.
  ///
  /// In en, this message translates to:
  /// **'Location settings'**
  String get locationSettings;

  /// No description provided for @retryLocation.
  ///
  /// In en, this message translates to:
  /// **'Retry location'**
  String get retryLocation;

  /// No description provided for @round2.
  ///
  /// In en, this message translates to:
  /// **'{round}°'**
  String round2(Object round);

  /// No description provided for @roundRhRound2Hpa.
  ///
  /// In en, this message translates to:
  /// **'{round}% RH · {round2} hPa'**
  String roundRhRound2Hpa(Object round, Object round2);

  /// No description provided for @wetBulbTostringasfixedC.
  ///
  /// In en, this message translates to:
  /// **'Wet-bulb {toStringAsFixed}°C'**
  String wetBulbTostringasfixedC(Object toStringAsFixed);

  /// No description provided for @previousForecastDay.
  ///
  /// In en, this message translates to:
  /// **'Previous forecast day'**
  String get previousForecastDay;

  /// No description provided for @nextForecastDay.
  ///
  /// In en, this message translates to:
  /// **'Next forecast day'**
  String get nextForecastDay;

  /// No description provided for @daysDayForecast.
  ///
  /// In en, this message translates to:
  /// **'{days}-Day Forecast'**
  String daysDayForecast(Object days);

  /// No description provided for @thisProviderCurrentlySuppliesDays.
  ///
  /// In en, this message translates to:
  /// **'This provider currently supplies {days} of {days2} forecast days.'**
  String thisProviderCurrentlySuppliesDays(Object days, Object days2);

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @sunriseSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunrise / Sunset'**
  String get sunriseSunset;

  /// No description provided for @keyKey2.
  ///
  /// In en, this message translates to:
  /// **'☀ {key}   ☾ {key2}'**
  String keyKey2(Object key, Object key2);

  /// No description provided for @use.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get use;

  /// No description provided for @exerciseDetailsWereNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Exercise details were not provided by this activity source.'**
  String get exerciseDetailsWereNotProvided;

  /// No description provided for @logFromPlan.
  ///
  /// In en, this message translates to:
  /// **'Log from plan'**
  String get logFromPlan;

  /// No description provided for @addExerciseDetails.
  ///
  /// In en, this message translates to:
  /// **'Add exercise details'**
  String get addExerciseDetails;

  /// No description provided for @loadSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Load suggestion'**
  String get loadSuggestion;

  /// No description provided for @applyToThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Apply to this workout'**
  String get applyToThisWorkout;

  /// No description provided for @keepCurrentLoad.
  ///
  /// In en, this message translates to:
  /// **'Keep current load'**
  String get keepCurrentLoad;

  /// No description provided for @setLoadStep.
  ///
  /// In en, this message translates to:
  /// **'Set load step'**
  String get setLoadStep;

  /// No description provided for @viewSupportingSets.
  ///
  /// In en, this message translates to:
  /// **'View supporting sets'**
  String get viewSupportingSets;

  /// No description provided for @supportingSets.
  ///
  /// In en, this message translates to:
  /// **'Supporting sets'**
  String get supportingSets;

  /// No description provided for @noRecordedSessionsYet.
  ///
  /// In en, this message translates to:
  /// **'No recorded sessions yet.'**
  String get noRecordedSessionsYet;

  /// No description provided for @nameDemonstrationCue.
  ///
  /// In en, this message translates to:
  /// **'{name} demonstration. {cue}'**
  String nameDemonstrationCue(Object name, Object cue);

  /// No description provided for @noScalesFoundStepOn2.
  ///
  /// In en, this message translates to:
  /// **'No scales found. Step on the scale and try again.'**
  String get noScalesFoundStepOn2;

  /// No description provided for @scalePaired.
  ///
  /// In en, this message translates to:
  /// **'Scale paired'**
  String get scalePaired;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @pairedReadyToMeasure.
  ///
  /// In en, this message translates to:
  /// **'✓ Paired — ready to measure'**
  String get pairedReadyToMeasure;

  /// No description provided for @chooseHiloCuff.
  ///
  /// In en, this message translates to:
  /// **'Choose Hilo cuff'**
  String get chooseHiloCuff;

  /// No description provided for @noCuffFoundWakeYour.
  ///
  /// In en, this message translates to:
  /// **'No cuff found. Wake your cuff and try scanning again.'**
  String get noCuffFoundWakeYour;

  /// No description provided for @hiloCuffAktiiaC.
  ///
  /// In en, this message translates to:
  /// **'Hilo cuff (AKTIIA C…)'**
  String get hiloCuffAktiiaC;

  /// No description provided for @onDemandBloodPressureVia.
  ///
  /// In en, this message translates to:
  /// **'On-demand blood pressure via BLE'**
  String get onDemandBloodPressureVia;

  /// No description provided for @selectHiloPodWristband.
  ///
  /// In en, this message translates to:
  /// **'Select Hilo Pod (Wristband)'**
  String get selectHiloPodWristband;

  /// No description provided for @rescan.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get rescan;

  /// No description provided for @noDevicesFoundTapTo.
  ///
  /// In en, this message translates to:
  /// **'No devices found. Tap ↻ to scan again.'**
  String get noDevicesFoundTapTo;

  /// No description provided for @polarH10SpotHrv.
  ///
  /// In en, this message translates to:
  /// **'Polar H10 · Spot HRV'**
  String get polarH10SpotHrv;

  /// No description provided for @aSeparateHrvReadingBefore.
  ///
  /// In en, this message translates to:
  /// **'A separate HRV reading before or after training. These measurements do not replace Garmin overnight HRV or change your readiness score.'**
  String get aSeparateHrvReadingBefore;

  /// No description provided for @wearTheStrapWithMoist.
  ///
  /// In en, this message translates to:
  /// **'Wear the strap with moist electrodes. Keep still and breathe normally. Use the same posture and recording length for comparisons. After training, note how long you rested first.'**
  String get wearTheStrapWithMoist;

  /// No description provided for @measurement.
  ///
  /// In en, this message translates to:
  /// **'Measurement'**
  String get measurement;

  /// No description provided for @posture.
  ///
  /// In en, this message translates to:
  /// **'Posture'**
  String get posture;

  /// No description provided for @recordingLengthPlus1Min.
  ///
  /// In en, this message translates to:
  /// **'Recording length · plus 1 min settling'**
  String get recordingLengthPlus1Min;

  /// No description provided for @t2Minutes.
  ///
  /// In en, this message translates to:
  /// **'2 minutes'**
  String get t2Minutes;

  /// No description provided for @t5Minutes.
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get t5Minutes;

  /// No description provided for @minutesSinceTrainingEndedOptional.
  ///
  /// In en, this message translates to:
  /// **'Minutes since training ended (optional)'**
  String get minutesSinceTrainingEndedOptional;

  /// No description provided for @sessionOrNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Session or notes (optional)'**
  String get sessionOrNotesOptional;

  /// No description provided for @connectName.
  ///
  /// In en, this message translates to:
  /// **'Connect {name}'**
  String connectName(Object name);

  /// No description provided for @findPolarH10.
  ///
  /// In en, this message translates to:
  /// **'Find Polar H10'**
  String get findPolarH10;

  /// No description provided for @signalRssiDbm.
  ///
  /// In en, this message translates to:
  /// **'Signal {rssi} dBm'**
  String signalRssiDbm(Object rssi);

  /// No description provided for @connectedName.
  ///
  /// In en, this message translates to:
  /// **'Connected: {name}'**
  String connectedName(Object name);

  /// No description provided for @waitingForHeartRateAnd.
  ///
  /// In en, this message translates to:
  /// **'Waiting for heart rate and RR intervals. Check the strap contact.'**
  String get waitingForHeartRateAnd;

  /// No description provided for @startMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Start measurement'**
  String get startMeasurement;

  /// No description provided for @cancelMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Cancel measurement'**
  String get cancelMeasurement;

  /// No description provided for @spotHrvRmssd.
  ///
  /// In en, this message translates to:
  /// **'Spot HRV · RMSSD'**
  String get spotHrvRmssd;

  /// No description provided for @acceptedLengthUsableIntervalsTostringasfixed.
  ///
  /// In en, this message translates to:
  /// **'{accepted}/{length} usable intervals · {toStringAsFixed}% coverage'**
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  );

  /// No description provided for @lnrmssdLnrmssdRawRmssdRawrmssdms.
  ///
  /// In en, this message translates to:
  /// **'lnRMSSD: {lnRmssd} · Raw RMSSD: {rawRmssdMs} ms'**
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs);

  /// No description provided for @signalQualityIsTooLow.
  ///
  /// In en, this message translates to:
  /// **'Signal quality is too low to save. Repeat the measurement with good strap contact. At least 95% usable intervals and 90% coverage are required.'**
  String get signalQualityIsTooLow;

  /// No description provided for @savedToSpotHrvHistory.
  ///
  /// In en, this message translates to:
  /// **'Saved to spot HRV history.'**
  String get savedToSpotHrvHistory;

  /// No description provided for @newMeasurement.
  ///
  /// In en, this message translates to:
  /// **'New measurement'**
  String get newMeasurement;

  /// No description provided for @signalScreeningExcludesPoorContact.
  ///
  /// In en, this message translates to:
  /// **'Signal screening excludes poor contact, RR outside 250–2500 ms and intervals more than 25% from the local median. Gaps are not bridged. This is not a medical test or a standalone readiness score.'**
  String get signalScreeningExcludesPoorContact;

  /// No description provided for @historyLabelLabel2DurationMin.
  ///
  /// In en, this message translates to:
  /// **'History · {label} · {label2} · {duration} min'**
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  );

  /// No description provided for @onlyReadingsWithTheSame.
  ///
  /// In en, this message translates to:
  /// **'Only readings with the same context, posture and duration are shown together.'**
  String get onlyReadingsWithTheSame;

  /// No description provided for @noMatchingMeasurementsYet.
  ///
  /// In en, this message translates to:
  /// **'No matching measurements yet.'**
  String get noMatchingMeasurementsYet;

  /// No description provided for @tostringasfixedMsRmssdTostringasfixed2Bpm.
  ///
  /// In en, this message translates to:
  /// **'{toStringAsFixed} ms RMSSD · {toStringAsFixed2} bpm'**
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  );

  /// No description provided for @exportRrIntervalsCsv.
  ///
  /// In en, this message translates to:
  /// **'Export RR intervals (CSV)'**
  String get exportRrIntervalsCsv;

  /// No description provided for @deleteMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Delete measurement'**
  String get deleteMeasurement;

  /// No description provided for @remindMeToMeasureHrv.
  ///
  /// In en, this message translates to:
  /// **'Remind me to measure HRV after training'**
  String get remindMeToMeasureHrv;

  /// No description provided for @appleHealthIsNoLonger.
  ///
  /// In en, this message translates to:
  /// **'Apple Health is no longer available'**
  String get appleHealthIsNoLonger;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @reconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get reconnect;

  /// No description provided for @gripStrength.
  ///
  /// In en, this message translates to:
  /// **'Grip Strength'**
  String get gripStrength;

  /// No description provided for @leftKg.
  ///
  /// In en, this message translates to:
  /// **'Left (kg)'**
  String get leftKg;

  /// No description provided for @rightKg.
  ///
  /// In en, this message translates to:
  /// **'Right (kg)'**
  String get rightKg;

  /// No description provided for @lLeftkgRRightkgKg.
  ///
  /// In en, this message translates to:
  /// **'L {leftKg} · R {rightKg} kg'**
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg);

  /// No description provided for @notificationsAreOffYouCan.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off. You can still measure from your workout.'**
  String get notificationsAreOffYouCan;

  /// No description provided for @noRemindersFrom2200.
  ///
  /// In en, this message translates to:
  /// **'No reminders from 22:00 to 07:00'**
  String get noRemindersFrom2200;

  /// No description provided for @aReminderThatWouldFall.
  ///
  /// In en, this message translates to:
  /// **'A reminder that would fall in this time is skipped, not moved to the morning.'**
  String get aReminderThatWouldFall;

  /// No description provided for @remindersArriveQuietlyInThe.
  ///
  /// In en, this message translates to:
  /// **'Reminders arrive quietly in the notification list.'**
  String get remindersArriveQuietlyInThe;

  /// No description provided for @noForecastForThisDay.
  ///
  /// In en, this message translates to:
  /// **'No forecast for this day'**
  String get noForecastForThisDay;

  /// No description provided for @fullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get fullscreen;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'● {source}'**
  String source(Object source);

  /// No description provided for @temperatureC.
  ///
  /// In en, this message translates to:
  /// **'● Temperature °C'**
  String get temperatureC;

  /// No description provided for @rainMm.
  ///
  /// In en, this message translates to:
  /// **'▥ Rain mm'**
  String get rainMm;

  /// No description provided for @uvIndex.
  ///
  /// In en, this message translates to:
  /// **'— UV index'**
  String get uvIndex;

  /// No description provided for @closeFullscreenWeatherChart.
  ///
  /// In en, this message translates to:
  /// **'Close fullscreen weather chart'**
  String get closeFullscreenWeatherChart;

  /// No description provided for @sleepStages.
  ///
  /// In en, this message translates to:
  /// **'SLEEP STAGES'**
  String get sleepStages;

  /// No description provided for @noStageTimelineForThis.
  ///
  /// In en, this message translates to:
  /// **'No stage timeline for this night.'**
  String get noStageTimelineForThis;

  /// No description provided for @round3.
  ///
  /// In en, this message translates to:
  /// **'{round}%'**
  String round3(Object round);

  /// No description provided for @examplesOnlyCheckAndEnter.
  ///
  /// In en, this message translates to:
  /// **'Examples only: check and enter your product label values per serving. Leave unknown nutrients blank; enter 0 only when known.'**
  String get examplesOnlyCheckAndEnter;

  /// No description provided for @nutritionStrategy.
  ///
  /// In en, this message translates to:
  /// **'Nutrition strategy'**
  String get nutritionStrategy;

  /// No description provided for @noPreWorkoutNutritionStrategy.
  ///
  /// In en, this message translates to:
  /// **'No pre-workout nutrition strategy was saved.'**
  String get noPreWorkoutNutritionStrategy;

  /// No description provided for @carbsGCarbsHFluid.
  ///
  /// In en, this message translates to:
  /// **'{carbs} g carbs/h · {fluid} ml/h · {sodium} mg sodium/h'**
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium);

  /// No description provided for @forecastUpdatedReviewOrRecalculate.
  ///
  /// In en, this message translates to:
  /// **'Forecast updated — review or recalculate the saved strategy.'**
  String get forecastUpdatedReviewOrRecalculate;

  /// No description provided for @strategySavedSavedat.
  ///
  /// In en, this message translates to:
  /// **'Strategy saved {savedAt}'**
  String strategySavedSavedat(Object savedAt);

  /// No description provided for @duringTotalTotalcarbsGCarbs.
  ///
  /// In en, this message translates to:
  /// **'During total: {totalCarbs} g carbs · {totalFluid} ml · {totalSodium} mg sodium'**
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  );

  /// No description provided for @every20MinAboutCarbs.
  ///
  /// In en, this message translates to:
  /// **'Every 20 min: about {carbs} g carbs and {fluid} ml.'**
  String every20MinAboutCarbs(Object carbs, Object fluid);

  /// No description provided for @packQuantitiesIncludeFullContainers.
  ///
  /// In en, this message translates to:
  /// **'Pack quantities include full containers; they are not a requirement to consume everything.'**
  String get packQuantitiesIncludeFullContainers;

  /// No description provided for @workoutChangedReviewOrRecalculate.
  ///
  /// In en, this message translates to:
  /// **'Workout changed — review or recalculate this saved strategy.'**
  String get workoutChangedReviewOrRecalculate;

  /// No description provided for @conditionsAndFeedingPlan.
  ///
  /// In en, this message translates to:
  /// **'Conditions and feeding plan'**
  String get conditionsAndFeedingPlan;

  /// No description provided for @editStrategy.
  ///
  /// In en, this message translates to:
  /// **'Edit strategy'**
  String get editStrategy;

  /// No description provided for @recalculate.
  ///
  /// In en, this message translates to:
  /// **'Recalculate'**
  String get recalculate;

  /// No description provided for @actualNutrition.
  ///
  /// In en, this message translates to:
  /// **'Actual nutrition'**
  String get actualNutrition;

  /// No description provided for @someProductValuesAreUnknown.
  ///
  /// In en, this message translates to:
  /// **'Some product values are unknown; totals are incomplete.'**
  String get someProductValuesAreUnknown;

  /// No description provided for @logFoodAndFluids.
  ///
  /// In en, this message translates to:
  /// **'Log food and fluids'**
  String get logFoodAndFluids;

  /// No description provided for @recordWhatYouActuallyHad.
  ///
  /// In en, this message translates to:
  /// **'Record what you actually had. Planned intake is not copied into this log.'**
  String get recordWhatYouActuallyHad;

  /// No description provided for @elapsedMinutesIncludingStopsOptional.
  ///
  /// In en, this message translates to:
  /// **'Elapsed minutes including stops (optional)'**
  String get elapsedMinutesIncludingStopsOptional;

  /// No description provided for @recordedDurationActivityMin.
  ///
  /// In en, this message translates to:
  /// **'Recorded duration: {activity} min'**
  String recordedDurationActivityMin(Object activity);

  /// No description provided for @compareWithSavedStrategy.
  ///
  /// In en, this message translates to:
  /// **'Compare with saved strategy'**
  String get compareWithSavedStrategy;

  /// No description provided for @useMatchedSessionIfAvailable.
  ///
  /// In en, this message translates to:
  /// **'Use matched session if available'**
  String get useMatchedSessionIfAvailable;

  /// No description provided for @noPlanComparison.
  ///
  /// In en, this message translates to:
  /// **'No plan comparison'**
  String get noPlanComparison;

  /// No description provided for @titleDate.
  ///
  /// In en, this message translates to:
  /// **'{title} · {date}'**
  String titleDate(Object title, Object date);

  /// No description provided for @linkedStrategyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Linked strategy unavailable'**
  String get linkedStrategyUnavailable;

  /// No description provided for @quantityName.
  ///
  /// In en, this message translates to:
  /// **'{quantity} × {name}'**
  String quantityName(Object quantity, Object name);

  /// No description provided for @removeIntake.
  ///
  /// In en, this message translates to:
  /// **'Remove intake'**
  String get removeIntake;

  /// No description provided for @addFoodOrDrink.
  ///
  /// In en, this message translates to:
  /// **'Add food or drink'**
  String get addFoodOrDrink;

  /// No description provided for @iHadNoIntake.
  ///
  /// In en, this message translates to:
  /// **'I had no intake'**
  String get iHadNoIntake;

  /// No description provided for @giGutComfort.
  ///
  /// In en, this message translates to:
  /// **'GI / gut comfort'**
  String get giGutComfort;

  /// No description provided for @whatWorkedSymptomsAccessProblems.
  ///
  /// In en, this message translates to:
  /// **'What worked / symptoms / access problems'**
  String get whatWorkedSymptomsAccessProblems;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraft;

  /// No description provided for @skipLoggingThisActivity.
  ///
  /// In en, this message translates to:
  /// **'Skip logging this activity'**
  String get skipLoggingThisActivity;

  /// No description provided for @nutritionAndFluids.
  ///
  /// In en, this message translates to:
  /// **'Nutrition and fluids'**
  String get nutritionAndFluids;

  /// No description provided for @productsToleranceAndMeasuredSweat.
  ///
  /// In en, this message translates to:
  /// **'Products, tolerance and measured sweat losses'**
  String get productsToleranceAndMeasuredSweat;

  /// No description provided for @postWorkoutIntakeReminder.
  ///
  /// In en, this message translates to:
  /// **'Post-workout intake reminder'**
  String get postWorkoutIntakeReminder;

  /// No description provided for @onceAfterARecentEndurance.
  ///
  /// In en, this message translates to:
  /// **'Once after a recent endurance workout; quiet hours 22:00–08:00.'**
  String get onceAfterARecentEndurance;

  /// No description provided for @addHiloBpReport.
  ///
  /// In en, this message translates to:
  /// **'Add Hilo BP report'**
  String get addHiloBpReport;

  /// No description provided for @readingPdfReportsIsOnly.
  ///
  /// In en, this message translates to:
  /// **'Reading PDF reports is only available on iOS and macOS.'**
  String get readingPdfReportsIsOnly;

  /// No description provided for @chooseAnotherReport.
  ///
  /// In en, this message translates to:
  /// **'Choose another report'**
  String get chooseAnotherReport;

  /// No description provided for @biologicalAge.
  ///
  /// In en, this message translates to:
  /// **'Biological Age'**
  String get biologicalAge;

  /// No description provided for @voMaxVo2maxMlKg.
  ///
  /// In en, this message translates to:
  /// **'VO₂max {vo2max} ml/kg/min · {vo2Class}'**
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class);

  /// No description provided for @factorContributions.
  ///
  /// In en, this message translates to:
  /// **'Factor contributions'**
  String get factorContributions;

  /// No description provided for @estimatedRangeRoundRound2Years.
  ///
  /// In en, this message translates to:
  /// **'Estimated range {round}–{round2} years. A model estimate, not a medical diagnosis.'**
  String estimatedRangeRoundRound2Years(Object round, Object round2);

  /// No description provided for @noEnergyMeasurementsForThis.
  ///
  /// In en, this message translates to:
  /// **'No energy measurements for this day'**
  String get noEnergyMeasurementsForThis;

  /// No description provided for @scanningStepOnTheScale.
  ///
  /// In en, this message translates to:
  /// **'Scanning… step on the scale when ready.'**
  String get scanningStepOnTheScale;

  /// No description provided for @waistWaistCmUpdateMonthly.
  ///
  /// In en, this message translates to:
  /// **'Waist: {waist} cm — update monthly in Profile'**
  String waistWaistCmUpdateMonthly(Object waist);

  /// No description provided for @measuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring…'**
  String get measuring;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @systolic.
  ///
  /// In en, this message translates to:
  /// **'Systolic'**
  String get systolic;

  /// No description provided for @diastolic.
  ///
  /// In en, this message translates to:
  /// **'Diastolic'**
  String get diastolic;

  /// No description provided for @heartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get heartRate;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @bodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body Fat'**
  String get bodyFat;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @deep.
  ///
  /// In en, this message translates to:
  /// **'Deep'**
  String get deep;

  /// No description provided for @spo.
  ///
  /// In en, this message translates to:
  /// **'SpO₂'**
  String get spo;

  /// No description provided for @activityName.
  ///
  /// In en, this message translates to:
  /// **'Activity name'**
  String get activityName;

  /// No description provided for @sport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get sport;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @connectionFailedCheckYourInternet.
  ///
  /// In en, this message translates to:
  /// **'Connection failed. Check your internet connection.'**
  String get connectionFailedCheckYourInternet;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password too short'**
  String get passwordTooShort;

  /// No description provided for @loginFailedCheckYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Login failed. Check your email and password.'**
  String get loginFailedCheckYourEmail;

  /// No description provided for @connectionFailedCheckYourCredentials.
  ///
  /// In en, this message translates to:
  /// **'Connection failed. Check your credentials and internet connection.'**
  String get connectionFailedCheckYourCredentials;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @hiloPod.
  ///
  /// In en, this message translates to:
  /// **'Hilo pod'**
  String get hiloPod;

  /// No description provided for @hiloAccount.
  ///
  /// In en, this message translates to:
  /// **'Hilo account'**
  String get hiloAccount;

  /// No description provided for @garmin.
  ///
  /// In en, this message translates to:
  /// **'Garmin'**
  String get garmin;

  /// No description provided for @coros.
  ///
  /// In en, this message translates to:
  /// **'Coros'**
  String get coros;

  /// No description provided for @suunto.
  ///
  /// In en, this message translates to:
  /// **'Suunto'**
  String get suunto;

  /// No description provided for @polarH10.
  ///
  /// In en, this message translates to:
  /// **'Polar H10'**
  String get polarH10;

  /// No description provided for @polar.
  ///
  /// In en, this message translates to:
  /// **'Polar'**
  String get polar;

  /// No description provided for @renphoAccount.
  ///
  /// In en, this message translates to:
  /// **'Renpho account'**
  String get renphoAccount;

  /// No description provided for @garminConnectEmail.
  ///
  /// In en, this message translates to:
  /// **'Garmin Connect Email'**
  String get garminConnectEmail;

  /// No description provided for @verifyMfaCode.
  ///
  /// In en, this message translates to:
  /// **'Verify MFA Code'**
  String get verifyMfaCode;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verificationCode;

  /// No description provided for @errorE.
  ///
  /// In en, this message translates to:
  /// **'Error: {e}'**
  String errorE(Object e);

  /// No description provided for @noHiloPodFoundMake.
  ///
  /// In en, this message translates to:
  /// **'No Hilo pod found. Make sure it is charged and nearby.'**
  String get noHiloPodFoundMake;

  /// No description provided for @scanFailedE.
  ///
  /// In en, this message translates to:
  /// **'Scan failed: {e}'**
  String scanFailedE(Object e);

  /// No description provided for @hiloPod2.
  ///
  /// In en, this message translates to:
  /// **'Hilo Pod'**
  String get hiloPod2;

  /// No description provided for @scanForPod.
  ///
  /// In en, this message translates to:
  /// **'Scan for pod'**
  String get scanForPod;

  /// No description provided for @scanForPolarH10.
  ///
  /// In en, this message translates to:
  /// **'Scan for Polar H10'**
  String get scanForPolarH10;

  /// No description provided for @couldNotReachPolarCheck.
  ///
  /// In en, this message translates to:
  /// **'Could not reach Polar. Check your connection.'**
  String get couldNotReachPolarCheck;

  /// No description provided for @signInAndSendWorkout.
  ///
  /// In en, this message translates to:
  /// **'Sign in and send workout'**
  String get signInAndSendWorkout;

  /// No description provided for @scanForScale.
  ///
  /// In en, this message translates to:
  /// **'Scan for scale'**
  String get scanForScale;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password required'**
  String get passwordRequired;

  /// No description provided for @enterYourPhoneNumberWith.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number (with country code, e.g. +49…) and Suunto email.'**
  String get enterYourPhoneNumberWith;

  /// No description provided for @enterThePinFromThe.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN from the SMS.'**
  String get enterThePinFromThe;

  /// No description provided for @incorrectPinPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN. Please try again.'**
  String get incorrectPinPleaseTryAgain;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @suuntoAccountEmail.
  ///
  /// In en, this message translates to:
  /// **'Suunto Account Email'**
  String get suuntoAccountEmail;

  /// No description provided for @enterPinFromSms.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN from SMS'**
  String get enterPinFromSms;

  /// No description provided for @verifyConnect.
  ///
  /// In en, this message translates to:
  /// **'Verify & Connect'**
  String get verifyConnect;

  /// No description provided for @sendSmsCode.
  ///
  /// In en, this message translates to:
  /// **'Send SMS Code'**
  String get sendSmsCode;

  /// No description provided for @couldNotSavePreferencesE.
  ///
  /// In en, this message translates to:
  /// **'Could not save preferences: {e}'**
  String couldNotSavePreferencesE(Object e);

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @running.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get running;

  /// No description provided for @trailRunning.
  ///
  /// In en, this message translates to:
  /// **'Trail running'**
  String get trailRunning;

  /// No description provided for @cycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get cycling;

  /// No description provided for @swimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get swimming;

  /// No description provided for @triathlon.
  ///
  /// In en, this message translates to:
  /// **'Triathlon'**
  String get triathlon;

  /// No description provided for @hiking.
  ///
  /// In en, this message translates to:
  /// **'Hiking'**
  String get hiking;

  /// No description provided for @rowing.
  ///
  /// In en, this message translates to:
  /// **'Rowing'**
  String get rowing;

  /// No description provided for @buildMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Build My Plan'**
  String get buildMyPlan;

  /// No description provided for @keepAConsistentBedtimeAnd.
  ///
  /// In en, this message translates to:
  /// **'Keep a consistent bedtime and wake time to support your sleep routine.'**
  String get keepAConsistentBedtimeAnd;

  /// No description provided for @thisWorkoutHasNoSets.
  ///
  /// In en, this message translates to:
  /// **'This workout has no sets.'**
  String get thisWorkoutHasNoSets;

  /// No description provided for @loadName.
  ///
  /// In en, this message translates to:
  /// **'Load ({name})'**
  String loadName(Object name);

  /// No description provided for @setLabel.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get setLabel;

  /// No description provided for @lowestReps.
  ///
  /// In en, this message translates to:
  /// **'Lowest reps'**
  String get lowestReps;

  /// No description provided for @highestReps.
  ///
  /// In en, this message translates to:
  /// **'Highest reps'**
  String get highestReps;

  /// No description provided for @repsPerSide.
  ///
  /// In en, this message translates to:
  /// **'Reps per side'**
  String get repsPerSide;

  /// No description provided for @fromReps.
  ///
  /// In en, this message translates to:
  /// **'From reps'**
  String get fromReps;

  /// No description provided for @toReps.
  ///
  /// In en, this message translates to:
  /// **'To reps'**
  String get toReps;

  /// No description provided for @addedLoad.
  ///
  /// In en, this message translates to:
  /// **'Added load'**
  String get addedLoad;

  /// No description provided for @assistance.
  ///
  /// In en, this message translates to:
  /// **'Assistance'**
  String get assistance;

  /// No description provided for @tempoOptional.
  ///
  /// In en, this message translates to:
  /// **'Tempo (optional)'**
  String get tempoOptional;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @enterTheRepetitionsDone.
  ///
  /// In en, this message translates to:
  /// **'Enter the repetitions done.'**
  String get enterTheRepetitionsDone;

  /// No description provided for @plannedUnit.
  ///
  /// In en, this message translates to:
  /// **'Planned {unit}'**
  String plannedUnit(Object unit);

  /// No description provided for @repsDone.
  ///
  /// In en, this message translates to:
  /// **'Reps done'**
  String get repsDone;

  /// No description provided for @resistance.
  ///
  /// In en, this message translates to:
  /// **'Resistance'**
  String get resistance;

  /// No description provided for @implementsLabel.
  ///
  /// In en, this message translates to:
  /// **'Implements'**
  String get implementsLabel;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @instructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Instructions (optional)'**
  String get instructionsOptional;

  /// No description provided for @remember.
  ///
  /// In en, this message translates to:
  /// **'Remember'**
  String get remember;

  /// No description provided for @notSavedYet.
  ///
  /// In en, this message translates to:
  /// **'Not saved yet'**
  String get notSavedYet;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @couldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save'**
  String get couldNotSave;

  /// No description provided for @plannedValuesAreHintsNot.
  ///
  /// In en, this message translates to:
  /// **'Planned values are hints, not results. Tap a set to record it.'**
  String get plannedValuesAreHintsNot;

  /// No description provided for @completedAsPlanned.
  ///
  /// In en, this message translates to:
  /// **'Completed as planned'**
  String get completedAsPlanned;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @nameTheTemplate.
  ///
  /// In en, this message translates to:
  /// **'Name the template.'**
  String get nameTheTemplate;

  /// No description provided for @setN.
  ///
  /// In en, this message translates to:
  /// **'Set {n}'**
  String setN(Object n);

  /// No description provided for @changesApplyToThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to this workout only. Completed workouts and other sessions stay as they are.'**
  String get changesApplyToThisWorkout;

  /// No description provided for @saveForThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Save for this workout'**
  String get saveForThisWorkout;

  /// No description provided for @knownForKnownOfOf.
  ///
  /// In en, this message translates to:
  /// **'Known for {known} of {of} loaded sets'**
  String knownForKnownOfOf(Object known, Object of);

  /// No description provided for @sessionEstimate.
  ///
  /// In en, this message translates to:
  /// **'Session estimate'**
  String get sessionEstimate;

  /// No description provided for @calculatedRange.
  ///
  /// In en, this message translates to:
  /// **'Calculated range'**
  String get calculatedRange;

  /// No description provided for @timedWork.
  ///
  /// In en, this message translates to:
  /// **'Timed work'**
  String get timedWork;

  /// No description provided for @strengthTraining.
  ///
  /// In en, this message translates to:
  /// **'Strength training'**
  String get strengthTraining;

  /// No description provided for @theExercisesCouldNotBe.
  ///
  /// In en, this message translates to:
  /// **'The exercises could not be loaded.'**
  String get theExercisesCouldNotBe;

  /// No description provided for @resumeWorkout.
  ///
  /// In en, this message translates to:
  /// **'Resume workout'**
  String get resumeWorkout;

  /// No description provided for @strengthWorkout.
  ///
  /// In en, this message translates to:
  /// **'Strength workout'**
  String get strengthWorkout;

  /// No description provided for @untitledTemplate.
  ///
  /// In en, this message translates to:
  /// **'Untitled template'**
  String get untitledTemplate;

  /// No description provided for @theRecordedExercisesCouldNot.
  ///
  /// In en, this message translates to:
  /// **'The recorded exercises could not be loaded.'**
  String get theRecordedExercisesCouldNot;

  /// No description provided for @exercisesPerformed.
  ///
  /// In en, this message translates to:
  /// **'Exercises performed'**
  String get exercisesPerformed;

  /// No description provided for @comparedWithThePlanAs.
  ///
  /// In en, this message translates to:
  /// **'Compared with the plan as it was when logging started.'**
  String get comparedWithThePlanAs;

  /// No description provided for @topWorkingLoadName.
  ///
  /// In en, this message translates to:
  /// **'Top working load ({name})'**
  String topWorkingLoadName(Object name);

  /// No description provided for @estimated1rmMiddleOfRange.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1RM, middle of range'**
  String get estimated1rmMiddleOfRange;

  /// No description provided for @noLoggedSessionsYet.
  ///
  /// In en, this message translates to:
  /// **'No logged sessions yet.'**
  String get noLoggedSessionsYet;

  /// No description provided for @noRadarFramesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No radar frames available'**
  String get noRadarFramesAvailable;

  /// No description provided for @playRadar.
  ///
  /// In en, this message translates to:
  /// **'Play radar'**
  String get playRadar;

  /// No description provided for @pauseRadar.
  ///
  /// In en, this message translates to:
  /// **'Pause radar'**
  String get pauseRadar;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @bodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get bodyweight;

  /// No description provided for @resistance2.
  ///
  /// In en, this message translates to:
  /// **'Resistance —'**
  String get resistance2;

  /// No description provided for @assistUnit.
  ///
  /// In en, this message translates to:
  /// **'Assist {unit}'**
  String assistUnit(Object unit);

  /// No description provided for @reps2.
  ///
  /// In en, this message translates to:
  /// **'Reps —'**
  String get reps2;

  /// No description provided for @notRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get notRecorded;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @expandName.
  ///
  /// In en, this message translates to:
  /// **'Expand {name}'**
  String expandName(Object name);

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @noScalePaired.
  ///
  /// In en, this message translates to:
  /// **'No scale paired'**
  String get noScalePaired;

  /// No description provided for @paired.
  ///
  /// In en, this message translates to:
  /// **'Paired'**
  String get paired;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @noCuffPaired.
  ///
  /// In en, this message translates to:
  /// **'No cuff paired'**
  String get noCuffPaired;

  /// No description provided for @noPolarH10FoundWear.
  ///
  /// In en, this message translates to:
  /// **'No Polar H10 found. Wear the strap, wet its electrodes and check that another app is not using both Bluetooth connections.'**
  String get noPolarH10FoundWear;

  /// No description provided for @enterMinutesSinceTrainingEnded.
  ///
  /// In en, this message translates to:
  /// **'Enter minutes since training ended, from 0 to 1440.'**
  String get enterMinutesSinceTrainingEnded;

  /// No description provided for @timingFollowsYourWorkout.
  ///
  /// In en, this message translates to:
  /// **'Timing follows your workout.'**
  String get timingFollowsYourWorkout;

  /// No description provided for @recordingStayStill.
  ///
  /// In en, this message translates to:
  /// **'Recording · stay still'**
  String get recordingStayStill;

  /// No description provided for @meanHrBpm.
  ///
  /// In en, this message translates to:
  /// **'Mean HR · bpm'**
  String get meanHrBpm;

  /// No description provided for @pairAPolarH10First.
  ///
  /// In en, this message translates to:
  /// **'Pair a Polar H10 first.'**
  String get pairAPolarH10First;

  /// No description provided for @around30MinutesAfterTraining.
  ///
  /// In en, this message translates to:
  /// **'Around 30 minutes after training, when the workout is available in time.'**
  String get around30MinutesAfterTraining;

  /// No description provided for @reminderDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Reminder diagnostics'**
  String get reminderDiagnostics;

  /// No description provided for @forecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get forecast;

  /// Weather chart legend: the shaded band spans the lowest to highest of all forecasts.
  ///
  /// In en, this message translates to:
  /// **'Shaded: range of {count} forecasts'**
  String forecastRange(int count);

  /// No description provided for @enterAName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get enterAName;

  /// No description provided for @enterAValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount'**
  String get enterAValidAmount;

  /// No description provided for @enterAPositiveAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive amount'**
  String get enterAPositiveAmount;

  /// No description provided for @maximum120GH.
  ///
  /// In en, this message translates to:
  /// **'Maximum 120 g/h'**
  String get maximum120GH;

  /// No description provided for @carbohydrateTargetGH.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrate target g/h'**
  String get carbohydrateTargetGH;

  /// No description provided for @fluidTargetMlH.
  ///
  /// In en, this message translates to:
  /// **'Fluid target ml/h'**
  String get fluidTargetMlH;

  /// No description provided for @sodiumTargetMgHNot.
  ///
  /// In en, this message translates to:
  /// **'Sodium target mg/h (not salt)'**
  String get sodiumTargetMgHNot;

  /// No description provided for @surfaceFeedingAccess.
  ///
  /// In en, this message translates to:
  /// **'Surface / feeding access'**
  String get surfaceFeedingAccess;

  /// No description provided for @expectedAscentM.
  ///
  /// In en, this message translates to:
  /// **'Expected ascent m'**
  String get expectedAscentM;

  /// No description provided for @expectedAltitudeM.
  ///
  /// In en, this message translates to:
  /// **'Expected altitude m'**
  String get expectedAltitudeM;

  /// No description provided for @humidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity %'**
  String get humidity;

  /// No description provided for @windKmH.
  ///
  /// In en, this message translates to:
  /// **'Wind km/h'**
  String get windKmH;

  /// No description provided for @dayForecast.
  ///
  /// In en, this message translates to:
  /// **'Day forecast'**
  String get dayForecast;

  /// No description provided for @enteredConditions.
  ///
  /// In en, this message translates to:
  /// **'Entered conditions'**
  String get enteredConditions;

  /// No description provided for @productFoodName.
  ///
  /// In en, this message translates to:
  /// **'Product / food name'**
  String get productFoodName;

  /// No description provided for @servingsQuantity.
  ///
  /// In en, this message translates to:
  /// **'Servings / quantity'**
  String get servingsQuantity;

  /// No description provided for @when.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get when;

  /// No description provided for @carbohydrateGServing.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrate g / serving'**
  String get carbohydrateGServing;

  /// No description provided for @fluidMlServing.
  ///
  /// In en, this message translates to:
  /// **'Fluid ml / serving'**
  String get fluidMlServing;

  /// No description provided for @caffeineMgServing.
  ///
  /// In en, this message translates to:
  /// **'Caffeine mg / serving'**
  String get caffeineMgServing;

  /// No description provided for @proteinGServing.
  ///
  /// In en, this message translates to:
  /// **'Protein g / serving'**
  String get proteinGServing;

  /// No description provided for @gel.
  ///
  /// In en, this message translates to:
  /// **'Gel'**
  String get gel;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @sportsDrink.
  ///
  /// In en, this message translates to:
  /// **'Sports drink'**
  String get sportsDrink;

  /// No description provided for @bar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get bar;

  /// No description provided for @finishIntakeLog.
  ///
  /// In en, this message translates to:
  /// **'Finish intake log'**
  String get finishIntakeLog;

  /// No description provided for @importing.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get importing;

  /// No description provided for @importNewreadings.
  ///
  /// In en, this message translates to:
  /// **'Import {newReadings}'**
  String importNewreadings(Object newReadings);

  /// No description provided for @reading.
  ///
  /// In en, this message translates to:
  /// **'Reading…'**
  String get reading;

  /// No description provided for @chooseReportPdf.
  ///
  /// In en, this message translates to:
  /// **'Choose report (PDF)'**
  String get chooseReportPdf;

  /// No description provided for @yourTrainingHistoryIsReady.
  ///
  /// In en, this message translates to:
  /// **'Your training history is ready'**
  String get yourTrainingHistoryIsReady;

  /// No description provided for @importingYourTrainingHistory.
  ///
  /// In en, this message translates to:
  /// **'Importing your training history'**
  String get importingYourTrainingHistory;

  /// No description provided for @stopImport.
  ///
  /// In en, this message translates to:
  /// **'Stop import'**
  String get stopImport;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @openai.
  ///
  /// In en, this message translates to:
  /// **'OpenAI'**
  String get openai;

  /// No description provided for @appleIntelligence.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence'**
  String get appleIntelligence;

  /// No description provided for @nonAiBriefing.
  ///
  /// In en, this message translates to:
  /// **'Non-AI Briefing'**
  String get nonAiBriefing;

  /// No description provided for @noBriefing.
  ///
  /// In en, this message translates to:
  /// **'No Briefing'**
  String get noBriefing;

  /// No description provided for @ruleBasedSummaryFromYour.
  ///
  /// In en, this message translates to:
  /// **'Rule-based summary from your health data — no API calls'**
  String get ruleBasedSummaryFromYour;

  /// No description provided for @hideTheBriefingCard.
  ///
  /// In en, this message translates to:
  /// **'Hide the briefing card'**
  String get hideTheBriefingCard;

  /// No description provided for @flutter.
  ///
  /// In en, this message translates to:
  /// **'Flutter'**
  String get flutter;

  /// No description provided for @stateManagement.
  ///
  /// In en, this message translates to:
  /// **'State management'**
  String get stateManagement;

  /// No description provided for @bluetoothLe.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth LE'**
  String get bluetoothLe;

  /// No description provided for @interactiveMaps.
  ///
  /// In en, this message translates to:
  /// **'Interactive maps'**
  String get interactiveMaps;

  /// No description provided for @chartsGraphs.
  ///
  /// In en, this message translates to:
  /// **'Charts & graphs'**
  String get chartsGraphs;

  /// No description provided for @secureCredentialStorage.
  ///
  /// In en, this message translates to:
  /// **'Secure credential storage'**
  String get secureCredentialStorage;

  /// No description provided for @markdownRendering.
  ///
  /// In en, this message translates to:
  /// **'Markdown rendering'**
  String get markdownRendering;

  /// No description provided for @appleOnDeviceAi.
  ///
  /// In en, this message translates to:
  /// **'Apple on-device AI'**
  String get appleOnDeviceAi;

  /// No description provided for @cryptography.
  ///
  /// In en, this message translates to:
  /// **'Cryptography'**
  String get cryptography;

  /// No description provided for @appleHealthHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Apple Health & Health Connect'**
  String get appleHealthHealthConnect;

  /// No description provided for @runtimePermissions.
  ///
  /// In en, this message translates to:
  /// **'Runtime permissions'**
  String get runtimePermissions;

  /// No description provided for @shareExport.
  ///
  /// In en, this message translates to:
  /// **'Share & export'**
  String get shareExport;

  /// No description provided for @openUrls.
  ///
  /// In en, this message translates to:
  /// **'Open URLs'**
  String get openUrls;

  /// No description provided for @internationalisation.
  ///
  /// In en, this message translates to:
  /// **'Internationalisation'**
  String get internationalisation;

  /// No description provided for @utilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilities;

  /// No description provided for @icons.
  ///
  /// In en, this message translates to:
  /// **'Icons'**
  String get icons;

  /// No description provided for @fjelia.
  ///
  /// In en, this message translates to:
  /// **'Fjelia'**
  String get fjelia;

  /// No description provided for @fjeliaFeedback.
  ///
  /// In en, this message translates to:
  /// **'Fjelia feedback'**
  String get fjeliaFeedback;

  /// No description provided for @couldNotSendTheReport.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report. Your text is still here. Please try again.'**
  String get couldNotSendTheReport;

  /// No description provided for @yourEmail.
  ///
  /// In en, this message translates to:
  /// **'Your email'**
  String get yourEmail;

  /// No description provided for @enterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get enterAValidEmailAddress;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// No description provided for @sendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get sendReport;

  /// No description provided for @sleepRecovery.
  ///
  /// In en, this message translates to:
  /// **'Sleep & Recovery'**
  String get sleepRecovery;

  /// No description provided for @activitiesTraining.
  ///
  /// In en, this message translates to:
  /// **'Activities & Training'**
  String get activitiesTraining;

  /// No description provided for @bodyWellness.
  ///
  /// In en, this message translates to:
  /// **'Body & Wellness'**
  String get bodyWellness;

  /// No description provided for @hilo.
  ///
  /// In en, this message translates to:
  /// **'Hilo'**
  String get hilo;

  /// No description provided for @hiloBle.
  ///
  /// In en, this message translates to:
  /// **'Hilo BLE'**
  String get hiloBle;

  /// No description provided for @garminApi.
  ///
  /// In en, this message translates to:
  /// **'Garmin (API)'**
  String get garminApi;

  /// No description provided for @renphoScale.
  ///
  /// In en, this message translates to:
  /// **'Renpho Scale'**
  String get renphoScale;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get notConnected;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @habits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habits;

  /// No description provided for @smokingAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Smoking, alcohol'**
  String get smokingAlcohol;

  /// No description provided for @clinicalLab.
  ///
  /// In en, this message translates to:
  /// **'Clinical Lab'**
  String get clinicalLab;

  /// No description provided for @hba1cLipidsKidney.
  ///
  /// In en, this message translates to:
  /// **'HbA1c, lipids, kidney'**
  String get hba1cLipidsKidney;

  /// No description provided for @sex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sex;

  /// No description provided for @smoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking'**
  String get smoking;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @former.
  ///
  /// In en, this message translates to:
  /// **'Former'**
  String get former;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @hba1c.
  ///
  /// In en, this message translates to:
  /// **'HbA1c'**
  String get hba1c;

  /// No description provided for @diabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get diabetes;

  /// No description provided for @prediabetes.
  ///
  /// In en, this message translates to:
  /// **'Prediabetes'**
  String get prediabetes;

  /// No description provided for @type1.
  ///
  /// In en, this message translates to:
  /// **'Type 1'**
  String get type1;

  /// No description provided for @type2.
  ///
  /// In en, this message translates to:
  /// **'Type 2'**
  String get type2;

  /// No description provided for @apob.
  ///
  /// In en, this message translates to:
  /// **'ApoB'**
  String get apob;

  /// No description provided for @optionalPlansAndPaceGuides.
  ///
  /// In en, this message translates to:
  /// **'Optional. Plans and pace guides use it; the climbing above shapes the training too.'**
  String get optionalPlansAndPaceGuides;

  /// No description provided for @addRaceGoal2.
  ///
  /// In en, this message translates to:
  /// **'Add Race Goal'**
  String get addRaceGoal2;

  /// No description provided for @editRaceGoal.
  ///
  /// In en, this message translates to:
  /// **'Edit Race Goal'**
  String get editRaceGoal;

  /// No description provided for @trailRunning2.
  ///
  /// In en, this message translates to:
  /// **'Trail Running'**
  String get trailRunning2;

  /// No description provided for @roadCycling.
  ///
  /// In en, this message translates to:
  /// **'Road Cycling'**
  String get roadCycling;

  /// No description provided for @gravel.
  ///
  /// In en, this message translates to:
  /// **'Gravel'**
  String get gravel;

  /// No description provided for @indoorRowing.
  ///
  /// In en, this message translates to:
  /// **'Indoor Rowing'**
  String get indoorRowing;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @committed.
  ///
  /// In en, this message translates to:
  /// **'Committed'**
  String get committed;

  /// No description provided for @flexible.
  ///
  /// In en, this message translates to:
  /// **'Flexible'**
  String get flexible;

  /// No description provided for @notGoing.
  ///
  /// In en, this message translates to:
  /// **'Not going'**
  String get notGoing;

  /// No description provided for @notSaid.
  ///
  /// In en, this message translates to:
  /// **'Not said'**
  String get notSaid;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @saveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save Goal'**
  String get saveGoal;

  /// No description provided for @exportAllRecordedWorkoutsAs.
  ///
  /// In en, this message translates to:
  /// **'Export all recorded workouts as a spreadsheet.'**
  String get exportAllRecordedWorkoutsAs;

  /// No description provided for @backupsIncludeYourHealthData.
  ///
  /// In en, this message translates to:
  /// **'Backups include your health data, training plans and profile settings. Login credentials are excluded. Restoring replaces local data.'**
  String get backupsIncludeYourHealthData;

  /// No description provided for @trail.
  ///
  /// In en, this message translates to:
  /// **'Trail'**
  String get trail;

  /// No description provided for @inlineSkating.
  ///
  /// In en, this message translates to:
  /// **'Inline Skating'**
  String get inlineSkating;

  /// No description provided for @nordicClassic.
  ///
  /// In en, this message translates to:
  /// **'Nordic Classic'**
  String get nordicClassic;

  /// No description provided for @skateSkiing.
  ///
  /// In en, this message translates to:
  /// **'Skate Skiing'**
  String get skateSkiing;

  /// No description provided for @strength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get strength;

  /// No description provided for @walking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get walking;

  /// No description provided for @yoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get yoga;

  /// No description provided for @skiing.
  ///
  /// In en, this message translates to:
  /// **'Skiing'**
  String get skiing;

  /// No description provided for @climbing.
  ///
  /// In en, this message translates to:
  /// **'Climbing'**
  String get climbing;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get list;

  /// No description provided for @train.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get train;

  /// No description provided for @restDay.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restDay;

  /// No description provided for @kilogramsKg.
  ///
  /// In en, this message translates to:
  /// **'Kilograms (kg)'**
  String get kilogramsKg;

  /// No description provided for @poundsLb.
  ///
  /// In en, this message translates to:
  /// **'Pounds (lb)'**
  String get poundsLb;

  /// No description provided for @regenerateWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Regenerate Workouts'**
  String get regenerateWorkouts;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get starting;

  /// No description provided for @allPlannedWorkoutsDeleted.
  ///
  /// In en, this message translates to:
  /// **'All planned workouts deleted.'**
  String get allPlannedWorkoutsDeleted;

  /// No description provided for @searching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get searching;

  /// No description provided for @searchCity.
  ///
  /// In en, this message translates to:
  /// **'Search city'**
  String get searchCity;

  /// No description provided for @fixedLocationSavedWeatherWill.
  ///
  /// In en, this message translates to:
  /// **'Fixed location saved. Weather will refresh.'**
  String get fixedLocationSavedWeatherWill;

  /// No description provided for @locationDisabledThePlanWeather.
  ///
  /// In en, this message translates to:
  /// **'Location disabled. The Plan weather card is hidden.'**
  String get locationDisabledThePlanWeather;

  /// No description provided for @locationSetToName.
  ///
  /// In en, this message translates to:
  /// **'Location set to {name}'**
  String locationSetToName(Object name);

  /// No description provided for @notEnoughDaytimeAndNighttime.
  ///
  /// In en, this message translates to:
  /// **'Not enough daytime and nighttime readings'**
  String get notEnoughDaytimeAndNighttime;

  /// No description provided for @onlyTheWeightWasReceived.
  ///
  /// In en, this message translates to:
  /// **'Only the weight was received. For body fat, muscle and the other values stand barefoot on the metal electrodes and stay on until the scale finishes.'**
  String get onlyTheWeightWasReceived;

  /// No description provided for @addYourWaistInProfile.
  ///
  /// In en, this message translates to:
  /// **'Add your waist in Profile for visceral fat.'**
  String get addYourWaistInProfile;

  /// No description provided for @manualActivity.
  ///
  /// In en, this message translates to:
  /// **'Manual Activity'**
  String get manualActivity;

  /// No description provided for @theseCredentialsAreStoredEncrypted.
  ///
  /// In en, this message translates to:
  /// **'These credentials are stored encrypted on your device (iOS Keychain / Android Keystore). They are never sent to any server other than Hilo.'**
  String get theseCredentialsAreStoredEncrypted;

  /// No description provided for @corosCredentialsAreStoredEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Coros credentials are stored encrypted on your device. Fjelia reads data directly from the Coros cloud API. This uses the same API as the Coros Training Hub web app.'**
  String get corosCredentialsAreStoredEncrypted;

  /// No description provided for @connectAnyCombinationYouCan.
  ///
  /// In en, this message translates to:
  /// **'Connect any combination — you can always add more later in Settings.'**
  String get connectAnyCombinationYouCan;

  /// No description provided for @garminCredentialsAreStoredEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Garmin credentials are stored encrypted on your device. Fjelia uses the unofficial Garmin Connect API – the same approach used by many community apps.'**
  String get garminCredentialsAreStoredEncrypted;

  /// No description provided for @enterTheVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code'**
  String get enterTheVerificationCode;

  /// No description provided for @appleHealthDataAccess.
  ///
  /// In en, this message translates to:
  /// **'Fjelia reads your health data from Apple Health. With your permission, it can also write synced data to Apple Health. Manage access in your device settings.'**
  String get appleHealthDataAccess;

  /// No description provided for @scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get scanAgain;

  /// No description provided for @wearTheHiloBandDuring.
  ///
  /// In en, this message translates to:
  /// **'Wear the Hilo band during sleep for continuous blood pressure recording. Data syncs automatically each morning when the app opens.'**
  String get wearTheHiloBandDuring;

  /// No description provided for @noPolarH10FoundWear2.
  ///
  /// In en, this message translates to:
  /// **'No Polar H10 found. Wear the strap with moist electrodes and make sure no other app (or watch) is connected to it, then scan again.'**
  String get noPolarH10FoundWear2;

  /// No description provided for @wearTheStrapWithMoist2.
  ///
  /// In en, this message translates to:
  /// **'Wear the strap with moist electrodes before scanning. Measure later with + → Polar H10 HRV measurement; results appear next to your overnight HRV.'**
  String get wearTheStrapWithMoist2;

  /// No description provided for @signedInPlannedWorkoutsCan.
  ///
  /// In en, this message translates to:
  /// **'Signed in. Planned workouts can now be sent to Polar. Older sessions are imported with the next full history sync.'**
  String get signedInPlannedWorkoutsCan;

  /// No description provided for @saveYourPolarFlowLogin.
  ///
  /// In en, this message translates to:
  /// **'Save your Polar Flow login to send planned workouts and import sessions older than 30 days. It stays in this device\'s keychain and is sent only to Polar. Send a workout from its planner sheet, then sync Polar Flow to your watch. Check that your Polar heart-rate zones match Fjelia.'**
  String get saveYourPolarFlowLogin;

  /// No description provided for @signInToSendThis.
  ///
  /// In en, this message translates to:
  /// **'Sign in to send this workout to your Polar Flow calendar. Your login stays in this device\'s keychain and is sent only to Polar. After sending, sync Polar Flow to your watch.'**
  String get signInToSendThis;

  /// No description provided for @checkAndSave.
  ///
  /// In en, this message translates to:
  /// **'Check and save'**
  String get checkAndSave;

  /// No description provided for @noScaleFoundStepOn.
  ///
  /// In en, this message translates to:
  /// **'No scale found. Step on the scale so it wakes up, then scan again.'**
  String get noScaleFoundStepOn;

  /// No description provided for @stepOnTheScaleBefore.
  ///
  /// In en, this message translates to:
  /// **'Step on the scale before scanning so it wakes up. Later, use + → RENPHO Scale to take a measurement.'**
  String get stepOnTheScaleBefore;

  /// No description provided for @renphoCredentialsAreStoredEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Renpho credentials are stored encrypted on your device. Fjelia talks directly to the Renpho cloud API.'**
  String get renphoCredentialsAreStoredEncrypted;

  /// No description provided for @couldNotSendSmsCheck.
  ///
  /// In en, this message translates to:
  /// **'Could not send SMS. Check your phone number and internet connection.'**
  String get couldNotSendSmsCheck;

  /// No description provided for @theEmailIsUsedFor.
  ///
  /// In en, this message translates to:
  /// **'The email is used for secure request signing and is not sent to Suunto servers.'**
  String get theEmailIsUsedFor;

  /// No description provided for @suuntoUsesSmsVerificationSame.
  ///
  /// In en, this message translates to:
  /// **'Suunto uses SMS verification (same as the Suunto app). A one-time PIN will be sent to your phone. Your credentials are stored encrypted on-device only.'**
  String get suuntoUsesSmsVerificationSame;

  /// No description provided for @tellUsAboutYourRace.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your race and schedule. Fjelia builds your plan now and works out your level from your past activities (Garmin, Suunto, Polar, COROS, Apple Health) once they are downloaded.'**
  String get tellUsAboutYourRace;

  /// No description provided for @noAccountConnectedSoFjelia.
  ///
  /// In en, this message translates to:
  /// **'No account connected, so Fjelia has no history to learn from. Connect Garmin, Suunto, Polar, COROS or Apple Health and your real training decides instead.'**
  String get noAccountConnectedSoFjelia;

  /// No description provided for @yourPastActivitiesAreStill.
  ///
  /// In en, this message translates to:
  /// **'Your past activities are still being imported. You can build your plan now — it is refined automatically when the import finishes.'**
  String get yourPastActivitiesAreStill;

  /// No description provided for @buildingYourPlan.
  ///
  /// In en, this message translates to:
  /// **'Building your plan…'**
  String get buildingYourPlan;

  /// No description provided for @saveContinue.
  ///
  /// In en, this message translates to:
  /// **'Save & Continue'**
  String get saveContinue;

  /// No description provided for @addYourMainPriorityA.
  ///
  /// In en, this message translates to:
  /// **'Add your main (priority A) race. The plan is periodised towards it: base, build, peak and taper.'**
  String get addYourMainPriorityA;

  /// No description provided for @noMeasurementsYet.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet'**
  String get noMeasurementsYet;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @deepSleepIsBelowOptimal.
  ///
  /// In en, this message translates to:
  /// **'Deep sleep is below optimal ({round}%). Avoid alcohol and heavy meals 3h before bed.'**
  String deepSleepIsBelowOptimal(Object round);

  /// No description provided for @finishWithSetsOpen.
  ///
  /// In en, this message translates to:
  /// **'Finish with sets open?'**
  String get finishWithSetsOpen;

  /// No description provided for @completeThePlannedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Complete the planned workout?'**
  String get completeThePlannedWorkout;

  /// No description provided for @marksThePlannedSessionAs.
  ///
  /// In en, this message translates to:
  /// **'Marks the planned session as done with this workout.'**
  String get marksThePlannedSessionAs;

  /// No description provided for @discardThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Discard this workout?'**
  String get discardThisWorkout;

  /// No description provided for @removesTheWorkoutAndEvery.
  ///
  /// In en, this message translates to:
  /// **'Removes the workout and every set recorded in it.'**
  String get removesTheWorkoutAndEvery;

  /// No description provided for @assistanceName.
  ///
  /// In en, this message translates to:
  /// **'Assistance ({name})'**
  String assistanceName(Object name);

  /// No description provided for @enterSecondsOrMSs.
  ///
  /// In en, this message translates to:
  /// **'Enter seconds or m:ss.'**
  String get enterSecondsOrMSs;

  /// No description provided for @enterTheLoadAsA.
  ///
  /// In en, this message translates to:
  /// **'Enter the load as a number.'**
  String get enterTheLoadAsA;

  /// No description provided for @loadCannotBeNegative.
  ///
  /// In en, this message translates to:
  /// **'Load cannot be negative.'**
  String get loadCannotBeNegative;

  /// No description provided for @enterTheEffortValue.
  ///
  /// In en, this message translates to:
  /// **'Enter the effort value.'**
  String get enterTheEffortValue;

  /// No description provided for @nameTheExercise.
  ///
  /// In en, this message translates to:
  /// **'Name the exercise.'**
  String get nameTheExercise;

  /// No description provided for @atLeastOneImplement.
  ///
  /// In en, this message translates to:
  /// **'At least one implement.'**
  String get atLeastOneImplement;

  /// No description provided for @anIncrementMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'An increment must be positive.'**
  String get anIncrementMustBePositive;

  /// No description provided for @enterAPositiveStep.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive step.'**
  String get enterAPositiveStep;

  /// No description provided for @repsInReserve.
  ///
  /// In en, this message translates to:
  /// **'Reps in reserve'**
  String get repsInReserve;

  /// No description provided for @loadPerImplement.
  ///
  /// In en, this message translates to:
  /// **'Load per implement'**
  String get loadPerImplement;

  /// No description provided for @restAfterThisSet.
  ///
  /// In en, this message translates to:
  /// **'Rest after this set'**
  String get restAfterThisSet;

  /// No description provided for @enterHowLongTheSet.
  ///
  /// In en, this message translates to:
  /// **'Enter how long the set lasted.'**
  String get enterHowLongTheSet;

  /// No description provided for @repsDonePerSide.
  ///
  /// In en, this message translates to:
  /// **'Reps done per side'**
  String get repsDonePerSide;

  /// No description provided for @plannedRepminRepmax.
  ///
  /// In en, this message translates to:
  /// **'Planned {repMin}–{repMax}'**
  String plannedRepminRepmax(Object repMin, Object repMax);

  /// No description provided for @restTakenBeforeTheNext.
  ///
  /// In en, this message translates to:
  /// **'Rest taken before the next set'**
  String get restTakenBeforeTheNext;

  /// No description provided for @equipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipment;

  /// No description provided for @implementsUsedTogether.
  ///
  /// In en, this message translates to:
  /// **'Implements used together'**
  String get implementsUsedTogether;

  /// No description provided for @smallestLoadStepOptional.
  ///
  /// In en, this message translates to:
  /// **'Smallest load step (optional)'**
  String get smallestLoadStepOptional;

  /// No description provided for @theSmallestChangeYourPlates.
  ///
  /// In en, this message translates to:
  /// **'The smallest change your plates, dumbbells or machine allow, remembered for this equipment.'**
  String get theSmallestChangeYourPlates;

  /// No description provided for @loadStep.
  ///
  /// In en, this message translates to:
  /// **'Load step'**
  String get loadStep;

  /// No description provided for @finishWithIncompleteData.
  ///
  /// In en, this message translates to:
  /// **'Finish with incomplete data?'**
  String get finishWithIncompleteData;

  /// No description provided for @leaveWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get leaveWithoutSaving;

  /// No description provided for @theLastChangeCouldNot.
  ///
  /// In en, this message translates to:
  /// **'The last change could not be saved.'**
  String get theLastChangeCouldNot;

  /// No description provided for @comparedWithAPlanChosen.
  ///
  /// In en, this message translates to:
  /// **'Compared with a plan chosen after the workout. Planned values are hints, not results.'**
  String get comparedWithAPlanChosen;

  /// No description provided for @lastSet.
  ///
  /// In en, this message translates to:
  /// **'Last set'**
  String get lastSet;

  /// No description provided for @templateName.
  ///
  /// In en, this message translates to:
  /// **'Template name'**
  String get templateName;

  /// No description provided for @betweenExercises.
  ///
  /// In en, this message translates to:
  /// **'Between exercises'**
  String get betweenExercises;

  /// No description provided for @betweenRounds.
  ///
  /// In en, this message translates to:
  /// **'Between rounds'**
  String get betweenRounds;

  /// No description provided for @discardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChanges;

  /// No description provided for @yourEditsToThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Your edits to this workout are not saved.'**
  String get yourEditsToThisWorkout;

  /// No description provided for @estimatedDuration.
  ///
  /// In en, this message translates to:
  /// **'Estimated duration'**
  String get estimatedDuration;

  /// No description provided for @workingSets.
  ///
  /// In en, this message translates to:
  /// **'Working sets'**
  String get workingSets;

  /// No description provided for @estimatedExternalVolume.
  ///
  /// In en, this message translates to:
  /// **'Estimated external volume'**
  String get estimatedExternalVolume;

  /// No description provided for @loadRaisedFromUnitTo.
  ///
  /// In en, this message translates to:
  /// **'Load raised from {unit} to {unit2} after your review (rule v{ruleVersion}).'**
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion);

  /// No description provided for @thePlannedWorkoutHasNo.
  ///
  /// In en, this message translates to:
  /// **'The planned workout has no exercises to log from.'**
  String get thePlannedWorkoutHasNo;

  /// No description provided for @completedSets.
  ///
  /// In en, this message translates to:
  /// **'Completed sets'**
  String get completedSets;

  /// No description provided for @knownExternalVolume.
  ///
  /// In en, this message translates to:
  /// **'Known external volume'**
  String get knownExternalVolume;

  /// No description provided for @updateStrengthSessions2.
  ///
  /// In en, this message translates to:
  /// **'Update strength sessions?'**
  String get updateStrengthSessions2;

  /// No description provided for @upcomingSessionsArePlannedAgain.
  ///
  /// In en, this message translates to:
  /// **'Upcoming sessions are planned again from today: strength follows your race goals on every strength day, with sessions that vary. Completed and skipped workouts stay; exercises you changed in an upcoming strength session are replaced.'**
  String get upcomingSessionsArePlannedAgain;

  /// No description provided for @thisSessionUsesAnEarlier.
  ///
  /// In en, this message translates to:
  /// **'This session uses an earlier strength template. Updated plans vary strength by phase and race goal and use every strength day.'**
  String get thisSessionUsesAnEarlier;

  /// No description provided for @estimated1rmUsesEpleyAnd.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1RM uses Epley and Brzycki on completed working sets of 1–10 reps with a known load, shown as the range between them. It is an estimate, not a tested maximum.'**
  String get estimated1rmUsesEpleyAnd;

  /// No description provided for @localWeather.
  ///
  /// In en, this message translates to:
  /// **'Local weather'**
  String get localWeather;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @moderate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get moderate;

  /// No description provided for @overcast.
  ///
  /// In en, this message translates to:
  /// **'Overcast'**
  String get overcast;

  /// No description provided for @partlyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get partlyCloudy;

  /// No description provided for @collapseName.
  ///
  /// In en, this message translates to:
  /// **'Collapse {name}'**
  String collapseName(Object name);

  /// No description provided for @variableLoads.
  ///
  /// In en, this message translates to:
  /// **'Variable loads'**
  String get variableLoads;

  /// No description provided for @ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions.
  ///
  /// In en, this message translates to:
  /// **'Rule v{strengthProgressionRuleVersion}: the last {strengthProgressionMinSessions} comparable sessions, every set done at the top of its repetition target with effort recorded and not harder than intended. {reason}'**
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  );

  /// No description provided for @stepOnYourScaleBefore.
  ///
  /// In en, this message translates to:
  /// **'Step on your scale before scanning'**
  String get stepOnYourScaleBefore;

  /// No description provided for @scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get scanning;

  /// No description provided for @pair.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get pair;

  /// No description provided for @selectYourAktiiaPWristband.
  ///
  /// In en, this message translates to:
  /// **'Select your AKTIIA P… wristband. Place it on the charger to wake it up if not visible.'**
  String get selectYourAktiiaPWristband;

  /// No description provided for @measurementInterruptedWhileTheApp.
  ///
  /// In en, this message translates to:
  /// **'Measurement interrupted while the app was in the background. Please repeat it.'**
  String get measurementInterruptedWhileTheApp;

  /// No description provided for @noRecentRrDataWith.
  ///
  /// In en, this message translates to:
  /// **'No recent RR data with good contact. Check the strap and repeat the measurement.'**
  String get noRecentRrDataWith;

  /// No description provided for @settlingStayStill.
  ///
  /// In en, this message translates to:
  /// **'Settling · stay still'**
  String get settlingStayStill;

  /// No description provided for @deleteSpotHrvMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Delete spot HRV measurement?'**
  String get deleteSpotHrvMeasurement;

  /// No description provided for @thisRemovesTheRecordingAnd.
  ///
  /// In en, this message translates to:
  /// **'This removes the recording and its raw RR intervals.'**
  String get thisRemovesTheRecordingAnd;

  /// No description provided for @appleHealthStoppedAnsweringSo.
  ///
  /// In en, this message translates to:
  /// **'Apple Health stopped answering, so Fjelia disconnected it and no longer reads or writes Health data.\n\nAllow Fjelia again under Settings → Health → Data Access & Devices → Fjelia, then reconnect Apple Health.'**
  String get appleHealthStoppedAnsweringSo;

  /// No description provided for @thisRemovesTheSelectedGrip.
  ///
  /// In en, this message translates to:
  /// **'This removes the selected grip reading.'**
  String get thisRemovesTheSelectedGrip;

  /// No description provided for @hideReminderDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Hide reminder diagnostics'**
  String get hideReminderDiagnostics;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @touchTheChartForDetails.
  ///
  /// In en, this message translates to:
  /// **'Touch the chart for details'**
  String get touchTheChartForDetails;

  /// No description provided for @indoor.
  ///
  /// In en, this message translates to:
  /// **'Indoor'**
  String get indoor;

  /// No description provided for @road.
  ///
  /// In en, this message translates to:
  /// **'Road'**
  String get road;

  /// No description provided for @technical.
  ///
  /// In en, this message translates to:
  /// **'Technical'**
  String get technical;

  /// No description provided for @snow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get snow;

  /// No description provided for @pool.
  ///
  /// In en, this message translates to:
  /// **'Pool'**
  String get pool;

  /// No description provided for @openWater.
  ///
  /// In en, this message translates to:
  /// **'Open water'**
  String get openWater;

  /// No description provided for @ambientTemperatureC.
  ///
  /// In en, this message translates to:
  /// **'Ambient temperature °C'**
  String get ambientTemperatureC;

  /// No description provided for @carryAboutGelsGelsGelcarbs.
  ///
  /// In en, this message translates to:
  /// **'Carry about {gels} gels ({gelCarbs} g carbs each) + {bottles} × {bottleMl} ml bottles. {drinkCarbs} g carbohydrate comes from the drink mix.'**
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  );

  /// No description provided for @intakeNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Intake not recorded'**
  String get intakeNotRecorded;

  /// No description provided for @loggingDeclinedIntakeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Logging declined — intake unknown'**
  String get loggingDeclinedIntakeUnknown;

  /// No description provided for @confirmedNoIntake.
  ///
  /// In en, this message translates to:
  /// **'Confirmed: no intake'**
  String get confirmedNoIntake;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft · '**
  String get draft;

  /// No description provided for @actualIntakePerServing.
  ///
  /// In en, this message translates to:
  /// **'Actual intake · per serving'**
  String get actualIntakePerServing;

  /// No description provided for @minuteIntoWorkoutDuringOnly.
  ///
  /// In en, this message translates to:
  /// **'Minute into workout (during only, optional)'**
  String get minuteIntoWorkoutDuringOnly;

  /// No description provided for @sodiumMgServingNotSalt.
  ///
  /// In en, this message translates to:
  /// **'Sodium mg / serving (not salt)'**
  String get sodiumMgServingNotSalt;

  /// No description provided for @comfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get comfortable;

  /// No description provided for @mildSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Mild symptoms'**
  String get mildSymptoms;

  /// No description provided for @moderateSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Moderate symptoms'**
  String get moderateSymptoms;

  /// No description provided for @severeSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Severe symptoms'**
  String get severeSymptoms;

  /// No description provided for @personalNutritionSettings.
  ///
  /// In en, this message translates to:
  /// **'Personal nutrition settings'**
  String get personalNutritionSettings;

  /// No description provided for @practisedCarbohydrateToleranceGH.
  ///
  /// In en, this message translates to:
  /// **'Practised carbohydrate tolerance g/h (up to 120)'**
  String get practisedCarbohydrateToleranceGH;

  /// No description provided for @exportTheMonthlyReportAs.
  ///
  /// In en, this message translates to:
  /// **'Export the monthly report as PDF in the Hilo app, then choose it here. Only the readings are imported; name, e-mail and body data in the report are ignored.'**
  String get exportTheMonthlyReportAs;

  /// No description provided for @nothingNewAllReadingsWere.
  ///
  /// In en, this message translates to:
  /// **'Nothing new: all readings were already stored.'**
  String get nothingNewAllReadingsWere;

  /// No description provided for @historyImportIncomplete.
  ///
  /// In en, this message translates to:
  /// **'History import incomplete'**
  String get historyImportIncomplete;

  /// No description provided for @youCanKeepUsingFjelia.
  ///
  /// In en, this message translates to:
  /// **'You can keep using Fjelia, but keep it open: iOS pauses the import when the app is in the background and it continues the next time you open Fjelia. Your plan is calibrated when the import finishes.'**
  String get youCanKeepUsingFjelia;

  /// No description provided for @addYourBirthYearIn.
  ///
  /// In en, this message translates to:
  /// **'Add your birth year in Settings → Profile to see your estimate.'**
  String get addYourBirthYearIn;

  /// No description provided for @fitnessAge.
  ///
  /// In en, this message translates to:
  /// **'Fitness Age'**
  String get fitnessAge;

  /// No description provided for @estLifespan.
  ///
  /// In en, this message translates to:
  /// **'Est. Lifespan'**
  String get estLifespan;

  /// No description provided for @delta.
  ///
  /// In en, this message translates to:
  /// **'Delta'**
  String get delta;

  /// No description provided for @couldNotOpenKey.
  ///
  /// In en, this message translates to:
  /// **'Could not open {key}'**
  String couldNotOpenKey(Object key);

  /// No description provided for @appleIntelligenceIsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence is not available on this device. Use Free AI or choose another provider.'**
  String get appleIntelligenceIsNotAvailable;

  /// No description provided for @personalisedMorningLunchAfternoonEvening.
  ///
  /// In en, this message translates to:
  /// **'Personalised morning/lunch/afternoon/evening summary'**
  String get personalisedMorningLunchAfternoonEvening;

  /// No description provided for @enterASubject.
  ///
  /// In en, this message translates to:
  /// **'Enter a subject.'**
  String get enterASubject;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @enterAMessageOfAt.
  ///
  /// In en, this message translates to:
  /// **'Enter a message of at least 10 characters.'**
  String get enterAMessageOfAt;

  /// No description provided for @garminConnect.
  ///
  /// In en, this message translates to:
  /// **'Garmin Connect'**
  String get garminConnect;

  /// No description provided for @hiloBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Hilo (Blood Pressure)'**
  String get hiloBloodPressure;

  /// No description provided for @renphoBodyScale.
  ///
  /// In en, this message translates to:
  /// **'Renpho (Body Scale)'**
  String get renphoBodyScale;

  /// No description provided for @hiloPodCuff.
  ///
  /// In en, this message translates to:
  /// **'Hilo pod / cuff'**
  String get hiloPodCuff;

  /// No description provided for @disconnectLabel.
  ///
  /// In en, this message translates to:
  /// **'Disconnect {label}?'**
  String disconnectLabel(Object label);

  /// No description provided for @yourSavedMeasurementsWillRemain.
  ///
  /// In en, this message translates to:
  /// **'Your saved measurements will remain on this device.'**
  String get yourSavedMeasurementsWillRemain;

  /// No description provided for @notEnoughRecentHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Not enough recent heart-rate data to adjust zones.'**
  String get notEnoughRecentHeartRate;

  /// No description provided for @aerobicBase.
  ///
  /// In en, this message translates to:
  /// **'Aerobic Base'**
  String get aerobicBase;

  /// No description provided for @tempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get tempo;

  /// No description provided for @lactateThreshold.
  ///
  /// In en, this message translates to:
  /// **'Lactate Threshold'**
  String get lactateThreshold;

  /// No description provided for @birthYearHeightWaist.
  ///
  /// In en, this message translates to:
  /// **'Birth year, height, waist'**
  String get birthYearHeightWaist;

  /// No description provided for @enterAValidValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid value'**
  String get enterAValidValue;

  /// No description provided for @birthYear.
  ///
  /// In en, this message translates to:
  /// **'Birth year'**
  String get birthYear;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get waist;

  /// No description provided for @yearsSinceQuit.
  ///
  /// In en, this message translates to:
  /// **'Years since quit'**
  String get yearsSinceQuit;

  /// No description provided for @cigarettesPerDay.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes per day'**
  String get cigarettesPerDay;

  /// No description provided for @standardDrinksPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Standard drinks per month'**
  String get standardDrinksPerMonth;

  /// No description provided for @enterAValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get enterAValidNumber;

  /// No description provided for @enterARaceName.
  ///
  /// In en, this message translates to:
  /// **'Enter a race name'**
  String get enterARaceName;

  /// No description provided for @useHMmOrH.
  ///
  /// In en, this message translates to:
  /// **'Use h:mm or h:mm:ss, a time you could really run'**
  String get useHMmOrH;

  /// No description provided for @flexibleThePlanMayDrop.
  ///
  /// In en, this message translates to:
  /// **'Flexible: the plan may drop this event if it clashes with a more important one.'**
  String get flexibleThePlanMayDrop;

  /// No description provided for @selectARaceDate.
  ///
  /// In en, this message translates to:
  /// **'Select a race date'**
  String get selectARaceDate;

  /// No description provided for @thatIsTenTimesOr.
  ///
  /// In en, this message translates to:
  /// **'That is ten times (or a tenth of) the usual {likely} km. Use {likely} km instead?'**
  String thatIsTenTimesOr(Object likely);

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get addGoal;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed'**
  String get restoreFailed;

  /// No description provided for @replaceLocalData.
  ///
  /// In en, this message translates to:
  /// **'Replace local data?'**
  String get replaceLocalData;

  /// No description provided for @restoringThisBackupReplacesAll.
  ///
  /// In en, this message translates to:
  /// **'Restoring this backup replaces all local health and training records. Existing login credentials are kept.'**
  String get restoringThisBackupReplacesAll;

  /// No description provided for @openingBackupZip.
  ///
  /// In en, this message translates to:
  /// **'Opening backup ZIP'**
  String get openingBackupZip;

  /// No description provided for @addAFutureRaceGoal.
  ///
  /// In en, this message translates to:
  /// **'Add a future race goal first.'**
  String get addAFutureRaceGoal;

  /// No description provided for @deleteAllWorkouts2.
  ///
  /// In en, this message translates to:
  /// **'Delete all workouts?'**
  String get deleteAllWorkouts2;

  /// No description provided for @thisDeletesPlannedWorkoutsOn.
  ///
  /// In en, this message translates to:
  /// **'This deletes planned workouts on this phone and on your connected watch platform. Completed activities are kept.'**
  String get thisDeletesPlannedWorkoutsOn;

  /// No description provided for @regenerateWorkouts2.
  ///
  /// In en, this message translates to:
  /// **'Regenerate workouts?'**
  String get regenerateWorkouts2;

  /// No description provided for @noRaceGoalsYetAdd.
  ///
  /// In en, this message translates to:
  /// **'No race goals yet. Add one or sync from Garmin.'**
  String get noRaceGoalsYetAdd;

  /// No description provided for @deleteRaceGoal.
  ///
  /// In en, this message translates to:
  /// **'Delete race goal?'**
  String get deleteRaceGoal;

  /// No description provided for @deletingFailedFailure.
  ///
  /// In en, this message translates to:
  /// **'Deleting failed: {failure}'**
  String deletingFailedFailure(Object failure);

  /// No description provided for @allPlannedWorkoutsDeletedRemoved.
  ///
  /// In en, this message translates to:
  /// **'All planned workouts deleted. Removed from your platforms: {removed}.'**
  String allPlannedWorkoutsDeletedRemoved(Object removed);

  /// No description provided for @usingCurrentLocationTostringasfixedTostringasfixed2.
  ///
  /// In en, this message translates to:
  /// **'Using current location: {toStringAsFixed}, {toStringAsFixed2}'**
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  );

  /// No description provided for @typeSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get typeSleep;

  /// No description provided for @typeBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure'**
  String get typeBloodPressure;

  /// No description provided for @addHiloBpReportPdf.
  ///
  /// In en, this message translates to:
  /// **'Add Hilo BP report (PDF)'**
  String get addHiloBpReportPdf;

  /// No description provided for @hiloCuffBle.
  ///
  /// In en, this message translates to:
  /// **'Hilo Cuff (BLE)'**
  String get hiloCuffBle;

  /// No description provided for @typeSpo2.
  ///
  /// In en, this message translates to:
  /// **'SpO₂ / Pulse Oximeter'**
  String get typeSpo2;

  /// No description provided for @typeWeightScale.
  ///
  /// In en, this message translates to:
  /// **'Weight Scale'**
  String get typeWeightScale;

  /// No description provided for @polarH10HrvMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Polar H10 HRV measurement'**
  String get polarH10HrvMeasurement;

  /// No description provided for @samplingWouldStartMinutes.
  ///
  /// In en, this message translates to:
  /// **'Sampling would start about {minutes} min after your workout ended.'**
  String samplingWouldStartMinutes(Object minutes);

  /// No description provided for @samplingStartedMinutes.
  ///
  /// In en, this message translates to:
  /// **'Sampling started {minutes} min after your workout ended.'**
  String samplingStartedMinutes(Object minutes);

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @before.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get before;

  /// No description provided for @during.
  ///
  /// In en, this message translates to:
  /// **'During'**
  String get during;

  /// No description provided for @after.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get after;

  /// No description provided for @enumWarmUp.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get enumWarmUp;

  /// No description provided for @enumWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get enumWorking;

  /// No description provided for @enumBackOff.
  ///
  /// In en, this message translates to:
  /// **'Back-off'**
  String get enumBackOff;

  /// No description provided for @enumTechnique.
  ///
  /// In en, this message translates to:
  /// **'Technique'**
  String get enumTechnique;

  /// No description provided for @enumExternalLoad.
  ///
  /// In en, this message translates to:
  /// **'External load'**
  String get enumExternalLoad;

  /// No description provided for @enumBandResistance.
  ///
  /// In en, this message translates to:
  /// **'Band / resistance'**
  String get enumBandResistance;

  /// No description provided for @enumTotalLoad.
  ///
  /// In en, this message translates to:
  /// **'Total load'**
  String get enumTotalLoad;

  /// No description provided for @enumPerImplement.
  ///
  /// In en, this message translates to:
  /// **'Per implement'**
  String get enumPerImplement;

  /// No description provided for @enumOneImplement.
  ///
  /// In en, this message translates to:
  /// **'One implement'**
  String get enumOneImplement;

  /// No description provided for @enumBothSides.
  ///
  /// In en, this message translates to:
  /// **'Both sides'**
  String get enumBothSides;

  /// No description provided for @enumAlternatingTotalReps.
  ///
  /// In en, this message translates to:
  /// **'Alternating, total reps'**
  String get enumAlternatingTotalReps;

  /// No description provided for @enumPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get enumPartial;

  /// No description provided for @enumFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get enumFailed;

  /// No description provided for @enumStraightSets.
  ///
  /// In en, this message translates to:
  /// **'Straight sets'**
  String get enumStraightSets;

  /// No description provided for @enumSuperset.
  ///
  /// In en, this message translates to:
  /// **'Superset'**
  String get enumSuperset;

  /// No description provided for @enumCircuit.
  ///
  /// In en, this message translates to:
  /// **'Circuit'**
  String get enumCircuit;

  /// No description provided for @enumRir.
  ///
  /// In en, this message translates to:
  /// **'RIR'**
  String get enumRir;

  /// No description provided for @enumRpe110.
  ///
  /// In en, this message translates to:
  /// **'RPE 1–10'**
  String get enumRpe110;

  /// No description provided for @enumBeforeTraining.
  ///
  /// In en, this message translates to:
  /// **'Before training'**
  String get enumBeforeTraining;

  /// No description provided for @enumAfterTraining.
  ///
  /// In en, this message translates to:
  /// **'After training'**
  String get enumAfterTraining;

  /// No description provided for @enumResting.
  ///
  /// In en, this message translates to:
  /// **'Resting'**
  String get enumResting;

  /// No description provided for @enumSeated.
  ///
  /// In en, this message translates to:
  /// **'Seated'**
  String get enumSeated;

  /// No description provided for @enumLyingDown.
  ///
  /// In en, this message translates to:
  /// **'Lying down'**
  String get enumLyingDown;

  /// No description provided for @duringRoutineGelsAreNot.
  ///
  /// In en, this message translates to:
  /// **'During: routine gels are not needed for this short/easy session. Drink to thirst.'**
  String get duringRoutineGelsAreNot;

  /// No description provided for @duringSpreadCarbohydrateAndDrinks.
  ///
  /// In en, this message translates to:
  /// **'During: spread carbohydrate and drinks over small, regular feeds. Count drink carbohydrate in the same total as gels and food.'**
  String get duringSpreadCarbohydrateAndDrinks;

  /// No description provided for @fluidIsAnEditableStarting.
  ///
  /// In en, this message translates to:
  /// **'Fluid is an editable starting estimate, not a quota. Use thirst, practised intake and measured sweat losses; do not force extra water.'**
  String get fluidIsAnEditableStarting;

  /// No description provided for @afterHaveCarbohydrateAndA.
  ///
  /// In en, this message translates to:
  /// **'After: have carbohydrate and a protein-containing meal. Prioritise refuelling and rehydration when another session is soon.'**
  String get afterHaveCarbohydrateAndA;

  /// No description provided for @swimmingPlaceALabelledBottle.
  ///
  /// In en, this message translates to:
  /// **'Swimming: place a labelled bottle on the pool deck and use set breaks for sips or feeds. Pool conditions may differ from outdoor weather.'**
  String get swimmingPlaceALabelledBottle;

  /// No description provided for @runningCarryAccessibleGelsFlasks.
  ///
  /// In en, this message translates to:
  /// **'Running: carry accessible gels/flasks or plan aid-station feeds; practise the same products and timing before racing.'**
  String get runningCarryAccessibleGelsFlasks;

  /// No description provided for @servingSizesAndToleranceMust.
  ///
  /// In en, this message translates to:
  /// **'Serving sizes and tolerance must be positive.'**
  String get servingSizesAndToleranceMust;

  /// No description provided for @enterFiniteNonNegativeMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Enter finite, non-negative measurements.'**
  String get enterFiniteNonNegativeMeasurements;

  /// No description provided for @targetsMustBeFiniteAnd.
  ///
  /// In en, this message translates to:
  /// **'Targets must be finite and non-negative.'**
  String get targetsMustBeFiniteAnd;

  /// No description provided for @conditionsMustBeFiniteOr.
  ///
  /// In en, this message translates to:
  /// **'Conditions must be finite or unknown.'**
  String get conditionsMustBeFiniteOr;

  /// No description provided for @humidityMustBeBetween0.
  ///
  /// In en, this message translates to:
  /// **'Humidity must be between 0 and 100%.'**
  String get humidityMustBeBetween0;

  /// No description provided for @noIntakeCannotIncludeFood.
  ///
  /// In en, this message translates to:
  /// **'“No intake” cannot include food or drinks.'**
  String get noIntakeCannotIncludeFood;

  /// No description provided for @addAnItemOrConfirm.
  ///
  /// In en, this message translates to:
  /// **'Add an item or confirm that you had no intake.'**
  String get addAnItemOrConfirm;

  /// No description provided for @eachIntakeNeedsAProduct.
  ///
  /// In en, this message translates to:
  /// **'Each intake needs a product and a valid timing.'**
  String get eachIntakeNeedsAProduct;

  /// No description provided for @quantityMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be positive.'**
  String get quantityMustBePositive;

  /// No description provided for @thisActivityNoLongerExists.
  ///
  /// In en, this message translates to:
  /// **'This activity no longer exists.'**
  String get thisActivityNoLongerExists;

  /// No description provided for @practisedCarbohydrateToleranceMustNot.
  ///
  /// In en, this message translates to:
  /// **'Practised carbohydrate tolerance must not exceed 120 g/h.'**
  String get practisedCarbohydrateToleranceMustNot;

  /// No description provided for @measuredSweatRateMustBe.
  ///
  /// In en, this message translates to:
  /// **'Measured sweat rate must be positive or left unknown.'**
  String get measuredSweatRateMustBe;

  /// No description provided for @increasePractisedToleranceInNutrition.
  ///
  /// In en, this message translates to:
  /// **'Increase practised tolerance in Nutrition settings before choosing a higher target.'**
  String get increasePractisedToleranceInNutrition;

  /// No description provided for @fluidTargetExceedsYourMeasured.
  ///
  /// In en, this message translates to:
  /// **'Fluid target exceeds your measured sweat rate. Review the measurement or target.'**
  String get fluidTargetExceedsYourMeasured;

  /// No description provided for @elapsedWorkoutTimeMustBe.
  ///
  /// In en, this message translates to:
  /// **'Elapsed workout time must be positive or left blank.'**
  String get elapsedWorkoutTimeMustBe;

  /// No description provided for @intakeAmountsMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Intake amounts must be finite and non-negative.'**
  String get intakeAmountsMustBeFinite;

  /// No description provided for @selectedStrategyUnavailableChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Selected strategy unavailable. Choose another strategy or no comparison.'**
  String get selectedStrategyUnavailableChooseAnother;

  /// No description provided for @recordYourWorkoutNutrition.
  ///
  /// In en, this message translates to:
  /// **'Record your workout nutrition'**
  String get recordYourWorkoutNutrition;

  /// No description provided for @addTheFoodAndFluids.
  ///
  /// In en, this message translates to:
  /// **'Add the food and fluids you actually consumed in your activity history.'**
  String get addTheFoodAndFluids;

  /// No description provided for @logIntake.
  ///
  /// In en, this message translates to:
  /// **'Log intake'**
  String get logIntake;

  /// No description provided for @nutritionReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'New activity: {name}'**
  String nutritionReminderTitle(String name);

  /// No description provided for @nutritionReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Add what you ate and drank.'**
  String get nutritionReminderBody;

  /// No description provided for @nutritionReminderHrvHint.
  ///
  /// In en, this message translates to:
  /// **'Your post-workout HRV hasn\'t been measured yet.'**
  String get nutritionReminderHrvHint;

  /// No description provided for @in30Minutes.
  ///
  /// In en, this message translates to:
  /// **'In 30 minutes'**
  String get in30Minutes;

  /// No description provided for @loadSuggestionsCoverStraightSets.
  ///
  /// In en, this message translates to:
  /// **'Load suggestions cover straight sets with repetitions only.'**
  String get loadSuggestionsCoverStraightSets;

  /// No description provided for @needsStrengthprogressionminsessionsRecordedSessionsOf.
  ///
  /// In en, this message translates to:
  /// **'Needs {strengthProgressionMinSessions} recorded sessions of this exercise.'**
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  );

  /// No description provided for @recentHistoryIsTooOld.
  ///
  /// In en, this message translates to:
  /// **'Recent history is too old for a suggestion.'**
  String get recentHistoryIsTooOld;

  /// No description provided for @theLastSessionDidNot.
  ///
  /// In en, this message translates to:
  /// **'The last session did not use one known load.'**
  String get theLastSessionDidNot;

  /// No description provided for @theLoadChangedBetweenThe.
  ///
  /// In en, this message translates to:
  /// **'The load changed between the recent sessions.'**
  String get theLoadChangedBetweenThe;

  /// No description provided for @notEverySetReachedThe.
  ///
  /// In en, this message translates to:
  /// **'Not every set reached the top of its repetition target.'**
  String get notEverySetReachedThe;

  /// No description provided for @recordEffortRirOrRpe.
  ///
  /// In en, this message translates to:
  /// **'Record effort (RIR or RPE) on the last set to get suggestions.'**
  String get recordEffortRirOrRpe;

  /// No description provided for @recentSetsWereHarderThan.
  ///
  /// In en, this message translates to:
  /// **'Recent sets were harder than intended.'**
  String get recentSetsWereHarderThan;

  /// No description provided for @thisWorkoutAlreadyHasIts.
  ///
  /// In en, this message translates to:
  /// **'This workout already has its own load; it stays as set.'**
  String get thisWorkoutAlreadyHasIts;

  /// No description provided for @yourRecentSetsMetThe.
  ///
  /// In en, this message translates to:
  /// **'Your recent sets met the progression rule. Set the smallest load step for this equipment to review a load.'**
  String get yourRecentSetsMetThe;

  /// No description provided for @thisWorkoutNoLongerExists.
  ///
  /// In en, this message translates to:
  /// **'This workout no longer exists.'**
  String get thisWorkoutNoLongerExists;

  /// No description provided for @thisStrengthPlanCannotBe.
  ///
  /// In en, this message translates to:
  /// **'This strength plan cannot be read ({message}).'**
  String thisStrengthPlanCannotBe(Object message);

  /// No description provided for @thisStrengthPlanCannotBe2.
  ///
  /// In en, this message translates to:
  /// **'This strength plan cannot be read.'**
  String get thisStrengthPlanCannotBe2;

  /// No description provided for @addAtLeastOneExercise.
  ///
  /// In en, this message translates to:
  /// **'Add at least one exercise.'**
  String get addAtLeastOneExercise;

  /// No description provided for @thisWorkoutWasChangedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'This workout was changed elsewhere. Your edits are kept; reload to see the newer version.'**
  String get thisWorkoutWasChangedElsewhere;

  /// No description provided for @thePlanThisWorkoutIs.
  ///
  /// In en, this message translates to:
  /// **'The plan this workout is compared with cannot be read.'**
  String get thePlanThisWorkoutIs;

  /// No description provided for @thisLogWasChangedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'This log was changed elsewhere. Your entries are kept; reload to see the newer version.'**
  String get thisLogWasChangedElsewhere;

  /// No description provided for @thisZipIsNotA.
  ///
  /// In en, this message translates to:
  /// **'This ZIP is not a supported Fjelia backup.'**
  String get thisZipIsNotA;

  /// No description provided for @theBackupDatabaseIsDamaged.
  ///
  /// In en, this message translates to:
  /// **'The backup database is damaged.'**
  String get theBackupDatabaseIsDamaged;

  /// No description provided for @invalidBackupData.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup data.'**
  String get invalidBackupData;

  /// No description provided for @backupTablesDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Backup tables do not match.'**
  String get backupTablesDoNotMatch;

  /// No description provided for @invalidBackupColumns.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup columns.'**
  String get invalidBackupColumns;

  /// No description provided for @migratingOriginalAppBackup.
  ///
  /// In en, this message translates to:
  /// **'Migrating original app backup'**
  String get migratingOriginalAppBackup;

  /// No description provided for @theOriginalBackupIsMissing.
  ///
  /// In en, this message translates to:
  /// **'The original backup is missing required tables.'**
  String get theOriginalBackupIsMissing;

  /// No description provided for @backupFormatOrDatabaseVersion.
  ///
  /// In en, this message translates to:
  /// **'Backup format or database version does not match.'**
  String get backupFormatOrDatabaseVersion;

  /// No description provided for @restoringRecords.
  ///
  /// In en, this message translates to:
  /// **'Restoring records'**
  String get restoringRecords;

  /// No description provided for @restoringSettings.
  ///
  /// In en, this message translates to:
  /// **'Restoring settings'**
  String get restoringSettings;

  /// No description provided for @restoreComplete.
  ///
  /// In en, this message translates to:
  /// **'Restore complete'**
  String get restoreComplete;

  /// No description provided for @effortMustBeANumber.
  ///
  /// In en, this message translates to:
  /// **'Effort must be a number.'**
  String get effortMustBeANumber;

  /// No description provided for @theDurationEstimateMustBe.
  ///
  /// In en, this message translates to:
  /// **'The duration estimate must be positive.'**
  String get theDurationEstimateMustBe;

  /// No description provided for @restCannotBeNegative.
  ///
  /// In en, this message translates to:
  /// **'Rest cannot be negative.'**
  String get restCannotBeNegative;

  /// No description provided for @enterTheRepetitionsDoneThe.
  ///
  /// In en, this message translates to:
  /// **'Enter the repetitions done; the plan has a range.'**
  String get enterTheRepetitionsDoneThe;

  /// No description provided for @enterTheLoadThePlan.
  ///
  /// In en, this message translates to:
  /// **'Enter the load; the plan has none.'**
  String get enterTheLoadThePlan;

  /// No description provided for @enterTheResistanceThePlan.
  ///
  /// In en, this message translates to:
  /// **'Enter the resistance; the plan has none.'**
  String get enterTheResistanceThePlan;

  /// No description provided for @poorSensorContact.
  ///
  /// In en, this message translates to:
  /// **'Poor sensor contact'**
  String get poorSensorContact;

  /// No description provided for @moreThan25FromLocal.
  ///
  /// In en, this message translates to:
  /// **'More than 25% from local median'**
  String get moreThan25FromLocal;

  /// No description provided for @workoutNutrition.
  ///
  /// In en, this message translates to:
  /// **'Workout nutrition'**
  String get workoutNutrition;

  /// No description provided for @postWorkoutFoodAndFluid.
  ///
  /// In en, this message translates to:
  /// **'Post-workout food and fluid log reminder'**
  String get postWorkoutFoodAndFluid;

  /// No description provided for @postTrainingHrvMeasurementReminder.
  ///
  /// In en, this message translates to:
  /// **'Post-training HRV measurement reminder'**
  String get postTrainingHrvMeasurementReminder;

  /// No description provided for @rirRunsFrom0To.
  ///
  /// In en, this message translates to:
  /// **'RIR runs from 0 to 10+.'**
  String get rirRunsFrom0To;

  /// No description provided for @rpeRunsFrom1To.
  ///
  /// In en, this message translates to:
  /// **'RPE runs from 1 to 10.'**
  String get rpeRunsFrom1To;

  /// No description provided for @repetitionsCannotBeNegative.
  ///
  /// In en, this message translates to:
  /// **'Repetitions cannot be negative.'**
  String get repetitionsCannotBeNegative;

  /// No description provided for @timedWorkMustBeLonger.
  ///
  /// In en, this message translates to:
  /// **'Timed work must be longer than zero seconds.'**
  String get timedWorkMustBeLonger;

  /// No description provided for @chooseRepetitionsOrTimedWork.
  ///
  /// In en, this message translates to:
  /// **'Choose repetitions or timed work, not both.'**
  String get chooseRepetitionsOrTimedWork;

  /// No description provided for @loadMustBeAFinite.
  ///
  /// In en, this message translates to:
  /// **'Load must be a finite, non-negative number.'**
  String get loadMustBeAFinite;

  /// No description provided for @durationCannotBeNegative.
  ///
  /// In en, this message translates to:
  /// **'Duration cannot be negative.'**
  String get durationCannotBeNegative;

  /// No description provided for @hrTimeline.
  ///
  /// In en, this message translates to:
  /// **'HR Timeline'**
  String get hrTimeline;

  /// No description provided for @dayTrainingLoad.
  ///
  /// In en, this message translates to:
  /// **'Day Training Load'**
  String get dayTrainingLoad;

  /// No description provided for @weekdayComparison.
  ///
  /// In en, this message translates to:
  /// **'Weekday Comparison'**
  String get weekdayComparison;

  /// No description provided for @weeklyTrainingLoad.
  ///
  /// In en, this message translates to:
  /// **'Weekly Training Load'**
  String get weeklyTrainingLoad;

  /// No description provided for @zonePolarization.
  ///
  /// In en, this message translates to:
  /// **'Zone Polarization'**
  String get zonePolarization;

  /// No description provided for @elevationOverview.
  ///
  /// In en, this message translates to:
  /// **'Elevation Overview'**
  String get elevationOverview;

  /// No description provided for @trainingMonitor.
  ///
  /// In en, this message translates to:
  /// **'Training Monitor'**
  String get trainingMonitor;

  /// No description provided for @formAtlCtlTsb.
  ///
  /// In en, this message translates to:
  /// **'ATL / CTL / TSB Form'**
  String get formAtlCtlTsb;

  /// No description provided for @trainingPlanProgress.
  ///
  /// In en, this message translates to:
  /// **'Training Plan Progress'**
  String get trainingPlanProgress;

  /// No description provided for @rhrSleep.
  ///
  /// In en, this message translates to:
  /// **'RHR Sleep'**
  String get rhrSleep;

  /// No description provided for @hrvSleep.
  ///
  /// In en, this message translates to:
  /// **'HRV Sleep'**
  String get hrvSleep;

  /// No description provided for @spo2Sleep.
  ///
  /// In en, this message translates to:
  /// **'SpO₂ Sleep'**
  String get spo2Sleep;

  /// No description provided for @respRate.
  ///
  /// In en, this message translates to:
  /// **'Resp Rate'**
  String get respRate;

  /// No description provided for @stress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get stress;

  /// No description provided for @skinTemp.
  ///
  /// In en, this message translates to:
  /// **'Skin Temp'**
  String get skinTemp;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @tonightsSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep need'**
  String get tonightsSleep;

  /// No description provided for @activityLog.
  ///
  /// In en, this message translates to:
  /// **'Activity Log'**
  String get activityLog;

  /// No description provided for @activityLog2.
  ///
  /// In en, this message translates to:
  /// **'Activity log'**
  String get activityLog2;

  /// No description provided for @history2.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get history2;

  /// No description provided for @durationsecondshDurationseconds2mDistancemetersKmAvgheartrate.
  ///
  /// In en, this message translates to:
  /// **'{durationSeconds}h {durationSeconds2}m · {distanceMeters} km · {avgHeartRate} bpm · ↑{totalElevation} m'**
  String durationsecondshDurationseconds2mDistancemetersKmAvgheartrate(
    Object durationSeconds,
    Object durationSeconds2,
    Object distanceMeters,
    Object avgHeartRate,
    Object totalElevation,
  );

  /// No description provided for @heatAcclimation2.
  ///
  /// In en, this message translates to:
  /// **'HEAT ACCLIMATION'**
  String get heatAcclimation2;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'{score}%'**
  String score(Object score);

  /// No description provided for @elevation.
  ///
  /// In en, this message translates to:
  /// **'ELEVATION'**
  String get elevation;

  /// No description provided for @t12WeekHistory.
  ///
  /// In en, this message translates to:
  /// **'12-WEEK HISTORY'**
  String get t12WeekHistory;

  /// No description provided for @zonePolarization2.
  ///
  /// In en, this message translates to:
  /// **'ZONE POLARIZATION'**
  String get zonePolarization2;

  /// No description provided for @t5WeekHistory.
  ///
  /// In en, this message translates to:
  /// **'5-WEEK HISTORY'**
  String get t5WeekHistory;

  /// No description provided for @easy.
  ///
  /// In en, this message translates to:
  /// **'EASY %'**
  String get easy;

  /// No description provided for @withzonesOfRecordedActivitiesWith.
  ///
  /// In en, this message translates to:
  /// **'{withZones} of {recorded} activities with HR-zone data'**
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded);

  /// No description provided for @fromsamplesReconstructedFromRecordedHr.
  ///
  /// In en, this message translates to:
  /// **'{fromSamples} reconstructed from recorded HR samples'**
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples);

  /// No description provided for @easyZ12ModerateZ3.
  ///
  /// In en, this message translates to:
  /// **'Easy: Z1–2 · Moderate: Z3 · Hard: Z4–5'**
  String get easyZ12ModerateZ3;

  /// No description provided for @activitiesWithoutHrZoneData.
  ///
  /// In en, this message translates to:
  /// **'Activities without HR-zone data are excluded from percentages.'**
  String get activitiesWithoutHrZoneData;

  /// No description provided for @avgAverageUnit.
  ///
  /// In en, this message translates to:
  /// **'AVG  {average} {unit}'**
  String avgAverageUnit(Object average, Object unit);

  /// No description provided for @weekdayComparison2.
  ///
  /// In en, this message translates to:
  /// **'WEEKDAY COMPARISON'**
  String get weekdayComparison2;

  /// No description provided for @trainingPlanProgress2.
  ///
  /// In en, this message translates to:
  /// **'TRAINING PLAN PROGRESS'**
  String get trainingPlanProgress2;

  /// No description provided for @weekCurrentweekDurationinweeks.
  ///
  /// In en, this message translates to:
  /// **'Week {currentWeek} / {durationInWeeks}'**
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  );

  /// No description provided for @t30MinTimeTrialLt2.
  ///
  /// In en, this message translates to:
  /// **'30-MIN TIME TRIAL — LT2'**
  String get t30MinTimeTrialLt2;

  /// No description provided for @run30MinutesAtThe.
  ///
  /// In en, this message translates to:
  /// **'Run 30 minutes at the hardest effort you can sustain — controlled, not sprinting. Build into the effort; do not start too fast. The average pace and HR of the final 20 minutes are your LT2.'**
  String get run30MinutesAtThe;

  /// No description provided for @recordAsANormalOutdoor.
  ///
  /// In en, this message translates to:
  /// **'Record as a normal outdoor run. Start your watch, note the time, run 30 min at race effort.'**
  String get recordAsANormalOutdoor;

  /// No description provided for @t50MinTotalFlatCourse.
  ///
  /// In en, this message translates to:
  /// **'~50 min total · flat course · not after hard training'**
  String get t50MinTotalFlatCourse;

  /// No description provided for @doNotStartTooFast.
  ///
  /// In en, this message translates to:
  /// **'Do not start too fast. Aim for even splits.'**
  String get doNotStartTooFast;

  /// No description provided for @theAppAveragesHrAnd.
  ///
  /// In en, this message translates to:
  /// **'The app averages HR and pace over the final 20 minutes of the TT, after the warm-up and first 10 minutes. Select the recorded activity in Calculate.'**
  String get theAppAveragesHrAnd;

  /// No description provided for @lt2Pace.
  ///
  /// In en, this message translates to:
  /// **'LT2 PACE'**
  String get lt2Pace;

  /// No description provided for @activityRunningEnoughTimeFor.
  ///
  /// In en, this message translates to:
  /// **'Activity (running, enough time for warm-up + 30 min, with HR)'**
  String get activityRunningEnoughTimeFor;

  /// No description provided for @selectTheTtActivity.
  ///
  /// In en, this message translates to:
  /// **'Select the TT activity'**
  String get selectTheTtActivity;

  /// No description provided for @nameStartdate.
  ///
  /// In en, this message translates to:
  /// **'{name} · {startDate}'**
  String nameStartdate(Object name, Object startDate);

  /// No description provided for @warmUpBeforeTt.
  ///
  /// In en, this message translates to:
  /// **'Warm-up before TT'**
  String get warmUpBeforeTt;

  /// No description provided for @roundMin.
  ///
  /// In en, this message translates to:
  /// **'{round} min'**
  String roundMin(Object round);

  /// No description provided for @clearResults.
  ///
  /// In en, this message translates to:
  /// **'Clear results'**
  String get clearResults;

  /// No description provided for @heartRate2.
  ///
  /// In en, this message translates to:
  /// **'HEART RATE'**
  String get heartRate2;

  /// No description provided for @paceSecKmLowerIs.
  ///
  /// In en, this message translates to:
  /// **'PACE (sec/km — lower is faster)'**
  String get paceSecKmLowerIs;

  /// No description provided for @thresholdsFitnessTests.
  ///
  /// In en, this message translates to:
  /// **'Thresholds & Fitness Tests'**
  String get thresholdsFitnessTests;

  /// No description provided for @lt1.
  ///
  /// In en, this message translates to:
  /// **'LT1'**
  String get lt1;

  /// No description provided for @lt2.
  ///
  /// In en, this message translates to:
  /// **'LT2'**
  String get lt2;

  /// No description provided for @voPace.
  ///
  /// In en, this message translates to:
  /// **'VO₂ Pace'**
  String get voPace;

  /// No description provided for @ftp.
  ///
  /// In en, this message translates to:
  /// **'FTP'**
  String get ftp;

  /// No description provided for @setFtpManually.
  ///
  /// In en, this message translates to:
  /// **'Set FTP manually'**
  String get setFtpManually;

  /// No description provided for @calculateFromAnActivity.
  ///
  /// In en, this message translates to:
  /// **'Calculate from an activity'**
  String get calculateFromAnActivity;

  /// No description provided for @setFtp.
  ///
  /// In en, this message translates to:
  /// **'Set FTP'**
  String get setFtp;

  /// No description provided for @ftpWatts.
  ///
  /// In en, this message translates to:
  /// **'FTP (watts)'**
  String get ftpWatts;

  /// No description provided for @ftpCyclingThresholdPower.
  ///
  /// In en, this message translates to:
  /// **'FTP — CYCLING THRESHOLD POWER'**
  String get ftpCyclingThresholdPower;

  /// No description provided for @ftpHistory.
  ///
  /// In en, this message translates to:
  /// **'FTP HISTORY'**
  String get ftpHistory;

  /// No description provided for @updateFromActivity.
  ///
  /// In en, this message translates to:
  /// **'UPDATE FROM ACTIVITY'**
  String get updateFromActivity;

  /// No description provided for @tapAnActivityFtpBest.
  ///
  /// In en, this message translates to:
  /// **'Tap an activity — FTP = best 20-min power × 0.95'**
  String get tapAnActivityFtpBest;

  /// No description provided for @ridew.
  ///
  /// In en, this message translates to:
  /// **'{ride}W'**
  String ridew(Object ride);

  /// No description provided for @ftpRoundw.
  ///
  /// In en, this message translates to:
  /// **'→ FTP {round}W'**
  String ftpRoundw(Object round);

  /// No description provided for @noRidesWith20Minutes.
  ///
  /// In en, this message translates to:
  /// **'No rides with 20 minutes of continuous power samples.'**
  String get noRidesWith20Minutes;

  /// No description provided for @enterFtpManually.
  ///
  /// In en, this message translates to:
  /// **'Enter FTP manually'**
  String get enterFtpManually;

  /// No description provided for @selectTheTestActivity.
  ///
  /// In en, this message translates to:
  /// **'Select the test activity'**
  String get selectTheTestActivity;

  /// No description provided for @formAtlCtlTsb2.
  ///
  /// In en, this message translates to:
  /// **'FORM · ATL / CTL / TSB'**
  String get formAtlCtlTsb2;

  /// No description provided for @closeTrainingFormFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Close training form fullscreen'**
  String get closeTrainingFormFullscreen;

  /// No description provided for @expandTrainingForm.
  ///
  /// In en, this message translates to:
  /// **'Expand training form'**
  String get expandTrainingForm;

  /// No description provided for @calculatedFromTheFirstAvailable.
  ///
  /// In en, this message translates to:
  /// **'Calculated from the first available load record. Days without recorded load count as zero; earlier training is unknown.'**
  String get calculatedFromTheFirstAvailable;

  /// No description provided for @trainingMonitor2.
  ///
  /// In en, this message translates to:
  /// **'TRAINING MONITOR'**
  String get trainingMonitor2;

  /// No description provided for @cyclingPowerZones.
  ///
  /// In en, this message translates to:
  /// **'CYCLING POWER ZONES'**
  String get cyclingPowerZones;

  /// No description provided for @weeklyTrainingLoad2.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY TRAINING LOAD'**
  String get weeklyTrainingLoad2;

  /// No description provided for @prevWeek.
  ///
  /// In en, this message translates to:
  /// **'PREV WEEK'**
  String get prevWeek;

  /// No description provided for @bySport.
  ///
  /// In en, this message translates to:
  /// **'BY SPORT'**
  String get bySport;

  /// No description provided for @noActivitiesThisWeek.
  ///
  /// In en, this message translates to:
  /// **'No activities this week'**
  String get noActivitiesThisWeek;

  /// No description provided for @garminWorkoutScheduleddate.
  ///
  /// In en, this message translates to:
  /// **'Garmin Workout · {scheduledDate}'**
  String garminWorkoutScheduleddate(Object scheduledDate);

  /// No description provided for @yourNote.
  ///
  /// In en, this message translates to:
  /// **'Your note'**
  String get yourNote;

  /// No description provided for @askAiCoach.
  ///
  /// In en, this message translates to:
  /// **'Ask FjeliaAI'**
  String get askAiCoach;

  /// No description provided for @aiSettings.
  ///
  /// In en, this message translates to:
  /// **'AI settings'**
  String get aiSettings;

  /// No description provided for @askYourCoach.
  ///
  /// In en, this message translates to:
  /// **'Ask FjeliaAI…'**
  String get askYourCoach;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessage;

  /// No description provided for @sendFeedbackOrReportA.
  ///
  /// In en, this message translates to:
  /// **'Send feedback or report a bug'**
  String get sendFeedbackOrReportA;

  /// No description provided for @addMeasurement2.
  ///
  /// In en, this message translates to:
  /// **'Add measurement'**
  String get addMeasurement2;

  /// No description provided for @syncLabel2.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get syncLabel2;

  /// No description provided for @syncToday.
  ///
  /// In en, this message translates to:
  /// **'Sync Today'**
  String get syncToday;

  /// No description provided for @fullSync1Year.
  ///
  /// In en, this message translates to:
  /// **'Full Sync · 1 year'**
  String get fullSync1Year;

  /// No description provided for @fullSyncComplete.
  ///
  /// In en, this message translates to:
  /// **'Full Sync · Complete'**
  String get fullSyncComplete;

  /// No description provided for @syncingYourData.
  ///
  /// In en, this message translates to:
  /// **'Syncing your data…'**
  String get syncingYourData;

  /// No description provided for @lLeftkgRRightkgKg2.
  ///
  /// In en, this message translates to:
  /// **'L {leftKg}  R {rightKg} kg'**
  String lLeftkgRRightkgKg2(Object leftKg, Object rightKg);

  /// No description provided for @weightKgFatBodyfatMuscle.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg · Fat {bodyFat}% · Muscle {muscleMass} kg'**
  String weightKgFatBodyfatMuscle(
    Object weight,
    Object bodyFat,
    Object muscleMass,
  );

  /// No description provided for @titleSportTolowercase.
  ///
  /// In en, this message translates to:
  /// **'{title}, {sport}, {toLowerCase}'**
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase);

  /// No description provided for @weatherUnavailableTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Weather unavailable · Tap to retry'**
  String get weatherUnavailableTapToRetry;

  /// No description provided for @weatherSetYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Weather · Set your location'**
  String get weatherSetYourLocation;

  /// No description provided for @t7DayForecast.
  ///
  /// In en, this message translates to:
  /// **'7-DAY FORECAST'**
  String get t7DayForecast;

  /// No description provided for @minMax.
  ///
  /// In en, this message translates to:
  /// **'min/max'**
  String get minMax;

  /// No description provided for @rainMm2.
  ///
  /// In en, this message translates to:
  /// **'rain mm'**
  String get rainMm2;

  /// No description provided for @uvMax.
  ///
  /// In en, this message translates to:
  /// **'UV max'**
  String get uvMax;

  /// No description provided for @kmH.
  ///
  /// In en, this message translates to:
  /// **'km/h'**
  String get kmH;

  /// No description provided for @alt.
  ///
  /// In en, this message translates to:
  /// **'→ {alt}'**
  String alt(Object alt);

  /// No description provided for @raceGoalsLength.
  ///
  /// In en, this message translates to:
  /// **'Race goals · {length}'**
  String raceGoalsLength(Object length);

  /// No description provided for @gWk.
  ///
  /// In en, this message translates to:
  /// **'{g} wk'**
  String gWk(Object g);

  /// No description provided for @weeks.
  ///
  /// In en, this message translates to:
  /// **'{weeks}'**
  String weeks(Object weeks);

  /// No description provided for @weeks2.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeks2;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get upcoming;

  /// No description provided for @lengthMoreDays.
  ///
  /// In en, this message translates to:
  /// **'+ {length} more days'**
  String lengthMoreDays(Object length);

  /// No description provided for @yearMonth.
  ///
  /// In en, this message translates to:
  /// **'{year} / {month}'**
  String yearMonth(Object year, Object month);

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'{day}'**
  String day(Object day);

  /// No description provided for @plannedCompletedSkipped.
  ///
  /// In en, this message translates to:
  /// **'○ Planned   ● Completed   ✕ Skipped'**
  String get plannedCompletedSkipped;

  /// No description provided for @heartRate3.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get heartRate3;

  /// No description provided for @watts.
  ///
  /// In en, this message translates to:
  /// **'Watts'**
  String get watts;

  /// No description provided for @theStepsAddUpTo.
  ///
  /// In en, this message translates to:
  /// **'The steps add up to {total}; the plan counts {plannedDurationMin} min.'**
  String theStepsAddUpTo(Object total, Object plannedDurationMin);

  /// No description provided for @typicalSplitForThisKind.
  ///
  /// In en, this message translates to:
  /// **'Typical split for this kind of session; no steps to calculate it from.'**
  String get typicalSplitForThisKind;

  /// No description provided for @labelGetsEachExerciseWith.
  ///
  /// In en, this message translates to:
  /// **'{label} gets each exercise with its sets, reps and loads. Rep ranges, effort and tempo stay in Fjelia.'**
  String labelGetsEachExerciseWith(Object label);

  /// No description provided for @markAsRest.
  ///
  /// In en, this message translates to:
  /// **'Mark as Rest'**
  String get markAsRest;

  /// No description provided for @changeSport.
  ///
  /// In en, this message translates to:
  /// **'Change sport'**
  String get changeSport;

  /// No description provided for @replacementSport.
  ///
  /// In en, this message translates to:
  /// **'Replacement sport'**
  String get replacementSport;

  /// No description provided for @replacementLoadNote.
  ///
  /// In en, this message translates to:
  /// **'Duration, planned heart-rate zones and load target are preserved. Pace and power targets are adapted to the new sport.'**
  String get replacementLoadNote;

  /// No description provided for @replacementCalendarNote.
  ///
  /// In en, this message translates to:
  /// **'The original workout will be removed from these training calendars: {platforms}.'**
  String replacementCalendarNote(String platforms);

  /// No description provided for @applySportChange.
  ///
  /// In en, this message translates to:
  /// **'Plan replacement workout'**
  String get applySportChange;

  /// No description provided for @restoreWorkout.
  ///
  /// In en, this message translates to:
  /// **'Restore workout'**
  String get restoreWorkout;

  /// No description provided for @skipThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Skip this workout?'**
  String get skipThisWorkout;

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @backToThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Back to this week'**
  String get backToThisWeek;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @today2.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get today2;

  /// No description provided for @route.
  ///
  /// In en, this message translates to:
  /// **'ROUTE'**
  String get route;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @plannedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Planned Workout'**
  String get plannedWorkout;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @chatAi.
  ///
  /// In en, this message translates to:
  /// **'Chat AI'**
  String get chatAi;

  /// No description provided for @trainingLoad.
  ///
  /// In en, this message translates to:
  /// **'Training Load'**
  String get trainingLoad;

  /// No description provided for @dayTrainingLoad2.
  ///
  /// In en, this message translates to:
  /// **'DAY TRAINING LOAD'**
  String get dayTrainingLoad2;

  /// No description provided for @trimp.
  ///
  /// In en, this message translates to:
  /// **' TRIMP'**
  String get trimp;

  /// No description provided for @scorebeforeScoreafter.
  ///
  /// In en, this message translates to:
  /// **'{scoreBefore} → {scoreAfter}'**
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter);

  /// No description provided for @temperatureOverTime.
  ///
  /// In en, this message translates to:
  /// **'TEMPERATURE OVER TIME'**
  String get temperatureOverTime;

  /// No description provided for @roundh.
  ///
  /// In en, this message translates to:
  /// **'{round}h'**
  String roundh(Object round);

  /// No description provided for @timeInHrZones.
  ///
  /// In en, this message translates to:
  /// **'Time in HR zones'**
  String get timeInHrZones;

  /// No description provided for @route2.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get route2;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @gpx.
  ///
  /// In en, this message translates to:
  /// **'GPX'**
  String get gpx;

  /// No description provided for @touppercasesubstringBriefing.
  ///
  /// In en, this message translates to:
  /// **'{toUpperCase}{substring} Briefing'**
  String touppercasesubstringBriefing(Object toUpperCase, Object substring);

  /// No description provided for @chatWithAiAboutThis.
  ///
  /// In en, this message translates to:
  /// **'Chat with AI about this briefing'**
  String get chatWithAiAboutThis;

  /// No description provided for @whyThisRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Why this recommendation?'**
  String get whyThisRecommendation;

  /// No description provided for @titleDateLabel.
  ///
  /// In en, this message translates to:
  /// **'{title}, {date}, {label}'**
  String titleDateLabel(Object title, Object date, Object label);

  /// No description provided for @previousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDay;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating'**
  String get updating;

  /// No description provided for @resting.
  ///
  /// In en, this message translates to:
  /// **'RESTING'**
  String get resting;

  /// No description provided for @noTimedReadings.
  ///
  /// In en, this message translates to:
  /// **'No timed readings'**
  String get noTimedReadings;

  /// No description provided for @avg.
  ///
  /// In en, this message translates to:
  /// **'AVG'**
  String get avg;

  /// No description provided for @peak.
  ///
  /// In en, this message translates to:
  /// **'PEAK'**
  String get peak;

  /// No description provided for @tolocalRoundmin.
  ///
  /// In en, this message translates to:
  /// **'{toLocal} · {round}min'**
  String tolocalRoundmin(Object toLocal, Object round);

  /// No description provided for @avgheartrateBpmAvg.
  ///
  /// In en, this message translates to:
  /// **'{avgHeartRate} bpm avg'**
  String avgheartrateBpmAvg(Object avgHeartRate);

  /// No description provided for @timeWeightedAverageOverRecorded.
  ///
  /// In en, this message translates to:
  /// **'Time-weighted average over recorded periods. Gaps without readings are excluded.'**
  String get timeWeightedAverageOverRecorded;

  /// No description provided for @previousHeartRatePeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous heart-rate period'**
  String get previousHeartRatePeriod;

  /// No description provided for @nextHeartRatePeriod.
  ///
  /// In en, this message translates to:
  /// **'Next heart-rate period'**
  String get nextHeartRatePeriod;

  /// No description provided for @avgHr.
  ///
  /// In en, this message translates to:
  /// **'Avg HR'**
  String get avgHr;

  /// No description provided for @restingHr.
  ///
  /// In en, this message translates to:
  /// **'Resting HR'**
  String get restingHr;

  /// No description provided for @both.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get both;

  /// No description provided for @averagelabelFixedMs.
  ///
  /// In en, this message translates to:
  /// **'{averageLabel} {fixed} ms'**
  String averagelabelFixedMs(Object averageLabel, Object fixed);

  /// No description provided for @measureWithPolarH10.
  ///
  /// In en, this message translates to:
  /// **'Measure with Polar H10'**
  String get measureWithPolarH10;

  /// No description provided for @ms.
  ///
  /// In en, this message translates to:
  /// **'ms'**
  String get ms;

  /// No description provided for @noWorkoutInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'No workout in this period has a comparable before and after pair.'**
  String get noWorkoutInThisPeriod;

  /// No description provided for @textEachWorkoutCountsOnce.
  ///
  /// In en, this message translates to:
  /// **'{text}. Each workout counts once; this describes your pairs, it does not score them.'**
  String textEachWorkoutCountsOnce(Object text);

  /// No description provided for @workoutFinished.
  ///
  /// In en, this message translates to:
  /// **'Workout finished?'**
  String get workoutFinished;

  /// No description provided for @yourWorkoutIsNotIn.
  ///
  /// In en, this message translates to:
  /// **'Your workout is not in Fjelia yet. If it ended, say when, and the reminder can follow its real end. Otherwise it appears once your watch syncs.'**
  String get yourWorkoutIsNotIn;

  /// No description provided for @workoutFinished2.
  ///
  /// In en, this message translates to:
  /// **'Workout finished'**
  String get workoutFinished2;

  /// No description provided for @theWorkoutMustStartAfter.
  ///
  /// In en, this message translates to:
  /// **'The workout must start after the measurement and end after it started, not in the future.'**
  String get theWorkoutMustStartAfter;

  /// No description provided for @daysDAvg.
  ///
  /// In en, this message translates to:
  /// **'{days} D AVG'**
  String daysDAvg(Object days);

  /// No description provided for @averageUnit.
  ///
  /// In en, this message translates to:
  /// **'{average} {unit}'**
  String averageUnit(Object average, Object unit);

  /// No description provided for @baselineUnit.
  ///
  /// In en, this message translates to:
  /// **'{baseline} {unit}'**
  String baselineUnit(Object baseline, Object unit);

  /// No description provided for @previousPeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous period'**
  String get previousPeriod;

  /// No description provided for @nextPeriod.
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get nextPeriod;

  /// No description provided for @overnightHrvReflectsRecoveryCompare.
  ///
  /// In en, this message translates to:
  /// **'Overnight HRV reflects recovery. Compare your readings with your own baseline over time.'**
  String get overnightHrvReflectsRecoveryCompare;

  /// No description provided for @moveThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'MOVE THIS WORKOUT'**
  String get moveThisWorkout;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick date'**
  String get pickDate;

  /// No description provided for @movedFromMovedfrom.
  ///
  /// In en, this message translates to:
  /// **'Moved from {movedFrom}'**
  String movedFromMovedfrom(Object movedFrom);

  /// No description provided for @hrvAroundThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'HRV around this workout'**
  String get hrvAroundThisWorkout;

  /// No description provided for @measureAfterTraining.
  ///
  /// In en, this message translates to:
  /// **'Measure after training'**
  String get measureAfterTraining;

  /// No description provided for @measureAgain.
  ///
  /// In en, this message translates to:
  /// **'Measure again'**
  String get measureAgain;

  /// No description provided for @explainWithAi.
  ///
  /// In en, this message translates to:
  /// **'Explain with AI'**
  String get explainWithAi;

  /// No description provided for @beforeEndedPregapAheadOf.
  ///
  /// In en, this message translates to:
  /// **'Before ended {preGap} ahead of the start.'**
  String beforeEndedPregapAheadOf(Object preGap);

  /// No description provided for @lengthFurtherMeasurementSAfter.
  ///
  /// In en, this message translates to:
  /// **'{length} further measurement(s) after this workout are kept as extra observations.'**
  String lengthFurtherMeasurementSAfter(Object length);

  /// No description provided for @noHrvMeasurementRecordedAround.
  ///
  /// In en, this message translates to:
  /// **'No HRV measurement recorded around this workout.'**
  String get noHrvMeasurementRecordedAround;

  /// No description provided for @measureHrv.
  ///
  /// In en, this message translates to:
  /// **'Measure HRV'**
  String get measureHrv;

  /// No description provided for @deltamsMs.
  ///
  /// In en, this message translates to:
  /// **'{deltaMs} ms'**
  String deltamsMs(Object deltaMs);

  /// No description provided for @deltapercent.
  ///
  /// In en, this message translates to:
  /// **'{deltaPercent} %'**
  String deltapercent(Object deltaPercent);

  /// No description provided for @aDescriptionOfThisPair.
  ///
  /// In en, this message translates to:
  /// **'A description of this pair, not a score for the workout.'**
  String get aDescriptionOfThisPair;

  /// No description provided for @notEnoughComparableWorkoutsYet.
  ///
  /// In en, this message translates to:
  /// **'Not enough comparable workouts yet, {eligible} of {need}.'**
  String notEnoughComparableWorkoutsYet(Object eligible, Object need);

  /// No description provided for @notEnoughComparableWorkoutsYet2.
  ///
  /// In en, this message translates to:
  /// **'Not enough comparable workouts yet ({eligible} of {need}).'**
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need);

  /// No description provided for @yourEligibleSimilarWorkoutsTolocal.
  ///
  /// In en, this message translates to:
  /// **'Your {eligible} similar workouts · {toLocal}–{toLocal2}'**
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  );

  /// No description provided for @middleHalfQ1msToQ3ms.
  ///
  /// In en, this message translates to:
  /// **'Middle half {q1Ms} to {q3Ms} ms · median {medianMs} ms · this workout {delta} ms'**
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  );

  /// No description provided for @rpeI.
  ///
  /// In en, this message translates to:
  /// **'RPE {i}'**
  String rpeI(Object i);

  /// No description provided for @easy2.
  ///
  /// In en, this message translates to:
  /// **'easy'**
  String get easy2;

  /// No description provided for @allOut.
  ///
  /// In en, this message translates to:
  /// **'all out'**
  String get allOut;

  /// No description provided for @workoutProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Workout profile: {description}'**
  String workoutProfileDescription(Object description);

  /// No description provided for @noActivitiesInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'No activities in this period'**
  String get noActivitiesInThisPeriod;

  /// No description provided for @enableHeatAcclimationInTraining.
  ///
  /// In en, this message translates to:
  /// **'Enable heat acclimation in Training settings.'**
  String get enableHeatAcclimationInTraining;

  /// No description provided for @noElevationThisWeek.
  ///
  /// In en, this message translates to:
  /// **'No elevation this week'**
  String get noElevationThisWeek;

  /// No description provided for @noActivitiesSynced.
  ///
  /// In en, this message translates to:
  /// **'No activities synced'**
  String get noActivitiesSynced;

  /// No description provided for @noHrZoneData.
  ///
  /// In en, this message translates to:
  /// **'No HR-zone data'**
  String get noHrZoneData;

  /// No description provided for @easyJogGetHrElevated.
  ///
  /// In en, this message translates to:
  /// **'Easy jog — get HR elevated, legs loose'**
  String get easyJogGetHrElevated;

  /// No description provided for @fastestSustainablePaceLikeA.
  ///
  /// In en, this message translates to:
  /// **'Fastest sustainable pace — like a 30-min race'**
  String get fastestSustainablePaceLikeA;

  /// No description provided for @walkCardiacRecovery.
  ///
  /// In en, this message translates to:
  /// **'Walk — cardiac recovery'**
  String get walkCardiacRecovery;

  /// No description provided for @selectTheTtActivityFirst.
  ///
  /// In en, this message translates to:
  /// **'Select the TT activity first.'**
  String get selectTheTtActivityFirst;

  /// No description provided for @calculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating…'**
  String get calculating;

  /// No description provided for @calculateLt2.
  ///
  /// In en, this message translates to:
  /// **'Calculate LT2'**
  String get calculateLt2;

  /// No description provided for @enterFtpBetween30And.
  ///
  /// In en, this message translates to:
  /// **'Enter FTP between 30 and 1000 W.'**
  String get enterFtpBetween30And;

  /// No description provided for @aerobicThreshold.
  ///
  /// In en, this message translates to:
  /// **'Aerobic Threshold'**
  String get aerobicThreshold;

  /// No description provided for @functionalThresholdPower.
  ///
  /// In en, this message translates to:
  /// **'Functional Threshold Power'**
  String get functionalThresholdPower;

  /// No description provided for @estimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get estimated;

  /// No description provided for @afterWarmingUpRunFive.
  ///
  /// In en, this message translates to:
  /// **'After warming up, run five minutes at your fastest sustainable effort. Record the run with speed or distance data.'**
  String get afterWarmingUpRunFive;

  /// No description provided for @recordAtLeast40Minutes.
  ///
  /// In en, this message translates to:
  /// **'Record at least 40 minutes of steady running at a constant effort. The test compares heart rate in each half to estimate aerobic drift.'**
  String get recordAtLeast40Minutes;

  /// No description provided for @theFastestFiveMinuteWindow.
  ///
  /// In en, this message translates to:
  /// **'The fastest five-minute window provides your VO2max pace.'**
  String get theFastestFiveMinuteWindow;

  /// No description provided for @noResultYet.
  ///
  /// In en, this message translates to:
  /// **'No result yet'**
  String get noResultYet;

  /// No description provided for @calculateVo2maxPace.
  ///
  /// In en, this message translates to:
  /// **'Calculate VO2max pace'**
  String get calculateVo2maxPace;

  /// No description provided for @calculateLt1.
  ///
  /// In en, this message translates to:
  /// **'Calculate LT1'**
  String get calculateLt1;

  /// No description provided for @loading2.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading2;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @noTrainingHistory.
  ///
  /// In en, this message translates to:
  /// **'No training history'**
  String get noTrainingHistory;

  /// No description provided for @fitnessCtl.
  ///
  /// In en, this message translates to:
  /// **'Fitness (CTL)'**
  String get fitnessCtl;

  /// No description provided for @fatigueAtl.
  ///
  /// In en, this message translates to:
  /// **'Fatigue (ATL)'**
  String get fatigueAtl;

  /// No description provided for @formTsb.
  ///
  /// In en, this message translates to:
  /// **'Form (TSB)'**
  String get formTsb;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'No history'**
  String get noHistory;

  /// No description provided for @fresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get fresh;

  /// No description provided for @optimal.
  ///
  /// In en, this message translates to:
  /// **'Optimal'**
  String get optimal;

  /// No description provided for @neutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get neutral;

  /// No description provided for @tired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get tired;

  /// No description provided for @veryFatigued.
  ///
  /// In en, this message translates to:
  /// **'Very Fatigued'**
  String get veryFatigued;

  /// No description provided for @garminRunningVo2max.
  ///
  /// In en, this message translates to:
  /// **'Garmin running VO2max'**
  String get garminRunningVo2max;

  /// No description provided for @garminCyclingVo2max.
  ///
  /// In en, this message translates to:
  /// **'Garmin cycling VO2max'**
  String get garminCyclingVo2max;

  /// No description provided for @aerobicThreshold2.
  ///
  /// In en, this message translates to:
  /// **'Aerobic threshold'**
  String get aerobicThreshold2;

  /// No description provided for @driftDriftAt.
  ///
  /// In en, this message translates to:
  /// **'Drift {drift}% · {at}'**
  String driftDriftAt(Object drift, Object at);

  /// No description provided for @activityHours.
  ///
  /// In en, this message translates to:
  /// **'Activity hours'**
  String get activityHours;

  /// No description provided for @activityKm.
  ///
  /// In en, this message translates to:
  /// **'Activity km'**
  String get activityKm;

  /// No description provided for @tap5MinuteMaxTest.
  ///
  /// In en, this message translates to:
  /// **'Tap · 5-minute max test'**
  String get tap5MinuteMaxTest;

  /// No description provided for @setFtpToCalculatePower.
  ///
  /// In en, this message translates to:
  /// **'Set FTP to calculate power zones'**
  String get setFtpToCalculatePower;

  /// No description provided for @cyclingPowerZones2.
  ///
  /// In en, this message translates to:
  /// **'Cycling power zones'**
  String get cyclingPowerZones2;

  /// No description provided for @setFtpToCalculatePower2.
  ///
  /// In en, this message translates to:
  /// **'Set FTP to calculate power zones.'**
  String get setFtpToCalculatePower2;

  /// No description provided for @endurance.
  ///
  /// In en, this message translates to:
  /// **'Endurance'**
  String get endurance;

  /// No description provided for @threshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold'**
  String get threshold;

  /// No description provided for @anaerobic.
  ///
  /// In en, this message translates to:
  /// **'Anaerobic'**
  String get anaerobic;

  /// No description provided for @whatExplainsThisRise.
  ///
  /// In en, this message translates to:
  /// **'What explains this rise?'**
  String get whatExplainsThisRise;

  /// No description provided for @whatExplainsThisDrop.
  ///
  /// In en, this message translates to:
  /// **'What explains this drop'**
  String get whatExplainsThisDrop;

  /// No description provided for @whatExplainsThisRise2.
  ///
  /// In en, this message translates to:
  /// **'What explains this rise'**
  String get whatExplainsThisRise2;

  /// No description provided for @editsAreKeptInFjelia.
  ///
  /// In en, this message translates to:
  /// **'Edits are kept in Fjelia as a local copy for this date. The workout on Garmin is not changed.'**
  String get editsAreKeptInFjelia;

  /// No description provided for @howDoIExecuteThis.
  ///
  /// In en, this message translates to:
  /// **'How do I execute this workout?'**
  String get howDoIExecuteThis;

  /// No description provided for @shareHealthContextWithName.
  ///
  /// In en, this message translates to:
  /// **'Share health context with {name}?'**
  String shareHealthContextWithName(Object name);

  /// No description provided for @yourMessageAndAHealth.
  ///
  /// In en, this message translates to:
  /// **'Your message and a health/training summary will be sent to this cloud AI provider. Names and GPS are excluded from the generated summary.'**
  String get yourMessageAndAHealth;

  /// No description provided for @couldNotGetAReply.
  ///
  /// In en, this message translates to:
  /// **'Could not get a reply. Check your AI settings and try again.'**
  String get couldNotGetAReply;

  /// No description provided for @askAboutYourRecoveryTraining.
  ///
  /// In en, this message translates to:
  /// **'Ask about your recovery, training, or today’s plan.'**
  String get askAboutYourRecoveryTraining;

  /// No description provided for @noSyncYet.
  ///
  /// In en, this message translates to:
  /// **'No sync yet'**
  String get noSyncYet;

  /// No description provided for @lastSyncLastContext.
  ///
  /// In en, this message translates to:
  /// **'Last sync: {last} {context}'**
  String lastSyncLastContext(Object last, Object context);

  /// No description provided for @seasonWithTradeOffs.
  ///
  /// In en, this message translates to:
  /// **'Season: with trade-offs'**
  String get seasonWithTradeOffs;

  /// No description provided for @seasonNeedsYourDecision.
  ///
  /// In en, this message translates to:
  /// **'Season: needs your decision'**
  String get seasonNeedsYourDecision;

  /// No description provided for @seasonCannotBeCombined.
  ///
  /// In en, this message translates to:
  /// **'Season: cannot be combined'**
  String get seasonCannotBeCombined;

  /// No description provided for @seasonProvisional.
  ///
  /// In en, this message translates to:
  /// **'Season: provisional'**
  String get seasonProvisional;

  /// No description provided for @season.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get season;

  /// No description provided for @allGoalsFit.
  ///
  /// In en, this message translates to:
  /// **'All goals fit.'**
  String get allGoalsFit;

  /// No description provided for @goalTargetfinishsecondsgoal.
  ///
  /// In en, this message translates to:
  /// **'Goal {targetFinishSeconds}{goal}'**
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal);

  /// No description provided for @estEstimateestimate2.
  ///
  /// In en, this message translates to:
  /// **'Est. {estimate}{estimate2}'**
  String estEstimateestimate2(Object estimate, Object estimate2);

  /// No description provided for @doneDoneby.
  ///
  /// In en, this message translates to:
  /// **'Done · {doneBy}'**
  String doneDoneby(Object doneBy);

  /// No description provided for @garminWorkoutWorkout.
  ///
  /// In en, this message translates to:
  /// **'Garmin Workout · {workout}'**
  String garminWorkoutWorkout(Object workout);

  /// No description provided for @moveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Move anyway?'**
  String get moveAnyway;

  /// No description provided for @wattsNeedYourFtpSet.
  ///
  /// In en, this message translates to:
  /// **'Watts need your FTP: set it under Load, Thresholds.'**
  String get wattsNeedYourFtpSet;

  /// No description provided for @mainTargetInWattsFrom.
  ///
  /// In en, this message translates to:
  /// **'Main target in watts from your FTP, heart rate as the guide.'**
  String get mainTargetInWattsFrom;

  /// No description provided for @mainTargetHeartRateWatts.
  ///
  /// In en, this message translates to:
  /// **'Main target heart rate, watts are not set on the watch.'**
  String get mainTargetHeartRateWatts;

  /// No description provided for @taperPhase.
  ///
  /// In en, this message translates to:
  /// **'Taper phase'**
  String get taperPhase;

  /// No description provided for @recoverySession.
  ///
  /// In en, this message translates to:
  /// **'Recovery session'**
  String get recoverySession;

  /// No description provided for @closeToYourEvent.
  ///
  /// In en, this message translates to:
  /// **'Close to your event'**
  String get closeToYourEvent;

  /// No description provided for @noWorkoutStructureAvailable.
  ///
  /// In en, this message translates to:
  /// **'No workout structure available.'**
  String get noWorkoutStructureAvailable;

  /// No description provided for @aerobic.
  ///
  /// In en, this message translates to:
  /// **'Aerobic'**
  String get aerobic;

  /// No description provided for @pushAgainToUpdateYour.
  ///
  /// In en, this message translates to:
  /// **'Push again to update your watch calendar.'**
  String get pushAgainToUpdateYour;

  /// No description provided for @workoutSentToLabel.
  ///
  /// In en, this message translates to:
  /// **'Workout sent to {label}'**
  String workoutSentToLabel(Object label);

  /// No description provided for @updating2.
  ///
  /// In en, this message translates to:
  /// **'Updating…'**
  String get updating2;

  /// No description provided for @pushToLabel.
  ///
  /// In en, this message translates to:
  /// **'Push to {label}'**
  String pushToLabel(Object label);

  /// No description provided for @shareExerciseListForLabel.
  ///
  /// In en, this message translates to:
  /// **'Share exercise list for {label}'**
  String shareExerciseListForLabel(Object label);

  /// No description provided for @shareWorkoutForLabel.
  ///
  /// In en, this message translates to:
  /// **'Share workout for {label}'**
  String shareWorkoutForLabel(Object label);

  /// No description provided for @whyNothingIsAddedTo.
  ///
  /// In en, this message translates to:
  /// **'Why? Nothing is added to make it up.'**
  String get whyNothingIsAddedTo;

  /// No description provided for @workout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get workout;

  /// No description provided for @recordedActivityLinkedToThis.
  ///
  /// In en, this message translates to:
  /// **'Recorded activity linked to this workout'**
  String get recordedActivityLinkedToThis;

  /// No description provided for @matchedToTheRecordedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Matched to the recorded workout start'**
  String get matchedToTheRecordedWorkout;

  /// No description provided for @matchedByWorkoutNameSport.
  ///
  /// In en, this message translates to:
  /// **'Matched by workout name, sport and date'**
  String get matchedByWorkoutNameSport;

  /// No description provided for @matchedBySportDateAnd.
  ///
  /// In en, this message translates to:
  /// **'Matched by sport, date and duration'**
  String get matchedBySportDateAnd;

  /// No description provided for @planPlannedminutesMin.
  ///
  /// In en, this message translates to:
  /// **'Plan {plannedMinutes} min'**
  String planPlannedminutesMin(Object plannedMinutes);

  /// No description provided for @maxHr.
  ///
  /// In en, this message translates to:
  /// **'Max HR'**
  String get maxHr;

  /// No description provided for @trainingLoad2.
  ///
  /// In en, this message translates to:
  /// **'Training load'**
  String get trainingLoad2;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @avgPace.
  ///
  /// In en, this message translates to:
  /// **'Avg pace'**
  String get avgPace;

  /// No description provided for @avgSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg speed'**
  String get avgSpeed;

  /// No description provided for @avgPower.
  ///
  /// In en, this message translates to:
  /// **'Avg power'**
  String get avgPower;

  /// No description provided for @elevation2.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get elevation2;

  /// No description provided for @altitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get altitude;

  /// No description provided for @explainMyHrvBeforeAnd.
  ///
  /// In en, this message translates to:
  /// **'Explain my HRV before and after this workout. What is comparable, what is not, and what is still unknown?'**
  String get explainMyHrvBeforeAnd;

  /// No description provided for @deleteActivity.
  ///
  /// In en, this message translates to:
  /// **'Delete activity?'**
  String get deleteActivity;

  /// No description provided for @removeThisActivityFromThe.
  ///
  /// In en, this message translates to:
  /// **'Delete this activity? It stays deleted, also after your devices sync again. You can restore it in Settings under Recently deleted.'**
  String get removeThisActivityFromThe;

  /// No description provided for @howDidThisSessionGo.
  ///
  /// In en, this message translates to:
  /// **'How did this session go, and what does it mean for my next days?'**
  String get howDidThisSessionGo;

  /// No description provided for @currentFixedFixed2.
  ///
  /// In en, this message translates to:
  /// **'Current {fixed}, {fixed2}'**
  String currentFixedFixed2(Object fixed, Object fixed2);

  /// No description provided for @setUpInTrainingSettings.
  ///
  /// In en, this message translates to:
  /// **'Set up in Training settings'**
  String get setUpInTrainingSettings;

  /// No description provided for @couldNotLoadHeatData.
  ///
  /// In en, this message translates to:
  /// **'Could not load heat data — tap for details'**
  String get couldNotLoadHeatData;

  /// No description provided for @loadingHeatHistory.
  ///
  /// In en, this message translates to:
  /// **'Loading heat history…'**
  String get loadingHeatHistory;

  /// No description provided for @noHeatDataYet.
  ///
  /// In en, this message translates to:
  /// **'No heat data yet'**
  String get noHeatDataYet;

  /// No description provided for @optimalLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Optimal {low}–{high}'**
  String optimalLowHigh(Object low, Object high);

  /// No description provided for @optimalLowHighTrimp.
  ///
  /// In en, this message translates to:
  /// **'Optimal: {low}–{high} TRIMP'**
  String optimalLowHighTrimp(Object low, Object high);

  /// No description provided for @targetUnavailableSyncTrainingHistory.
  ///
  /// In en, this message translates to:
  /// **'Target unavailable — sync training history'**
  String get targetUnavailableSyncTrainingHistory;

  /// No description provided for @workoutQualifiedForHeatAccumulation.
  ///
  /// In en, this message translates to:
  /// **'Workout qualified for heat accumulation.'**
  String get workoutQualifiedForHeatAccumulation;

  /// No description provided for @workoutDidNotAddHeat.
  ///
  /// In en, this message translates to:
  /// **'Workout did not add heat accumulation.'**
  String get workoutDidNotAddHeat;

  /// No description provided for @performanceTime.
  ///
  /// In en, this message translates to:
  /// **'Performance / Time'**
  String get performanceTime;

  /// No description provided for @performanceDistance.
  ///
  /// In en, this message translates to:
  /// **'Performance / Distance'**
  String get performanceDistance;

  /// No description provided for @noRecordedRoute.
  ///
  /// In en, this message translates to:
  /// **'No recorded route'**
  String get noRecordedRoute;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @fitRoute.
  ///
  /// In en, this message translates to:
  /// **'Fit route'**
  String get fitRoute;

  /// No description provided for @fullscreenMap.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen map'**
  String get fullscreenMap;

  /// No description provided for @openstreetmapContributors2.
  ///
  /// In en, this message translates to:
  /// **'OpenStreetMap contributors'**
  String get openstreetmapContributors2;

  /// No description provided for @appleIntelligenceIsUnavailableShowing.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence is unavailable. Showing a non-AI summary.'**
  String get appleIntelligenceIsUnavailableShowing;

  /// No description provided for @generateAiBriefing.
  ///
  /// In en, this message translates to:
  /// **'Generate AI briefing?'**
  String get generateAiBriefing;

  /// No description provided for @retryAiBriefing.
  ///
  /// In en, this message translates to:
  /// **'Retry AI briefing'**
  String get retryAiBriefing;

  /// No description provided for @generateBriefing.
  ///
  /// In en, this message translates to:
  /// **'Generate briefing'**
  String get generateBriefing;

  /// No description provided for @discussThisBriefingWithMe.
  ///
  /// In en, this message translates to:
  /// **'Discuss this briefing with me and suggest the next best action.\n\n{text}'**
  String discussThisBriefingWithMe(Object text);

  /// No description provided for @whyThisRecommendationWhichOf.
  ///
  /// In en, this message translates to:
  /// **'Why this recommendation? Which of my figures and which gaps in the data led to it, and what would change it?\n\n{text}'**
  String whyThisRecommendationWhichOf(Object text);

  /// No description provided for @avg2.
  ///
  /// In en, this message translates to:
  /// **'Avg'**
  String get avg2;

  /// No description provided for @peak2.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get peak2;

  /// No description provided for @notEnoughContinuousReadingsFor.
  ///
  /// In en, this message translates to:
  /// **'Not enough continuous readings for an average.'**
  String get notEnoughContinuousReadingsFor;

  /// No description provided for @recordedCoverageInhourshInminutesminTime.
  ///
  /// In en, this message translates to:
  /// **'Recorded coverage: {inHours}h {inMinutes}min · Time-weighted average'**
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  );

  /// No description provided for @lying.
  ///
  /// In en, this message translates to:
  /// **'Lying'**
  String get lying;

  /// No description provided for @noHrvReadingsInThis.
  ///
  /// In en, this message translates to:
  /// **'No HRV readings in this period'**
  String get noHrvReadingsInThis;

  /// No description provided for @overnightHrvComesFromYour.
  ///
  /// In en, this message translates to:
  /// **'Overnight HRV comes from your watch, spot readings from the Polar H10 (RMSSD). The methods differ: compare trends, not single values.'**
  String get overnightHrvComesFromYour;

  /// No description provided for @noReadings.
  ///
  /// In en, this message translates to:
  /// **'No readings'**
  String get noReadings;

  /// No description provided for @whenDidTheWorkoutStart.
  ///
  /// In en, this message translates to:
  /// **'When did the workout start?'**
  String get whenDidTheWorkoutStart;

  /// No description provided for @whenDidItEnd.
  ///
  /// In en, this message translates to:
  /// **'When did it end?'**
  String get whenDidItEnd;

  /// No description provided for @last3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get last3Months;

  /// No description provided for @lastYear.
  ///
  /// In en, this message translates to:
  /// **'Last year'**
  String get lastYear;

  /// No description provided for @lastDaysDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String lastDaysDays(Object days);

  /// No description provided for @monthView.
  ///
  /// In en, this message translates to:
  /// **'Month view'**
  String get monthView;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get syncing;

  /// No description provided for @trendUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Trend unavailable'**
  String get trendUnavailable;

  /// No description provided for @stable.
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get stable;

  /// No description provided for @increasing.
  ///
  /// In en, this message translates to:
  /// **'Increasing'**
  String get increasing;

  /// No description provided for @decreasing.
  ///
  /// In en, this message translates to:
  /// **'Decreasing'**
  String get decreasing;

  /// No description provided for @unclear.
  ///
  /// In en, this message translates to:
  /// **'Unclear'**
  String get unclear;

  /// No description provided for @notComparable.
  ///
  /// In en, this message translates to:
  /// **'Not comparable'**
  String get notComparable;

  /// No description provided for @waitingForAfter.
  ///
  /// In en, this message translates to:
  /// **'Waiting for after'**
  String get waitingForAfter;

  /// No description provided for @afterOnly.
  ///
  /// In en, this message translates to:
  /// **'After only'**
  String get afterOnly;

  /// No description provided for @waitingForTheActualWorkout.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the actual workout end.'**
  String get waitingForTheActualWorkout;

  /// No description provided for @reminderAroundTolocal.
  ///
  /// In en, this message translates to:
  /// **'Reminder around {toLocal}'**
  String reminderAroundTolocal(Object toLocal);

  /// No description provided for @reminderIsDueMeasureWhen.
  ///
  /// In en, this message translates to:
  /// **'Reminder is due. Measure when you are ready.'**
  String get reminderIsDueMeasureWhen;

  /// No description provided for @thisReminderIsNoLonger.
  ///
  /// In en, this message translates to:
  /// **'This reminder is no longer current. Open the workout to view your measurements.'**
  String get thisReminderIsNoLonger;

  /// No description provided for @beforeFixedMilliseconds.
  ///
  /// In en, this message translates to:
  /// **'Before {fixed} milliseconds. '**
  String beforeFixedMilliseconds(Object fixed);

  /// No description provided for @afterFixedMilliseconds.
  ///
  /// In en, this message translates to:
  /// **'After {fixed} milliseconds'**
  String afterFixedMilliseconds(Object fixed);

  /// No description provided for @changeDeltamsMillisecondsDeltapercentPercent.
  ///
  /// In en, this message translates to:
  /// **'Change {deltaMs} milliseconds, {deltaPercent} percent.'**
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  );

  /// No description provided for @noPreTrainingMeasurementRecorded.
  ///
  /// In en, this message translates to:
  /// **'No pre-training measurement recorded.'**
  String get noPreTrainingMeasurementRecorded;

  /// No description provided for @notMeasuredYet.
  ///
  /// In en, this message translates to:
  /// **'Not measured yet'**
  String get notMeasuredYet;

  /// No description provided for @leftOutOfTheComparison.
  ///
  /// In en, this message translates to:
  /// **'Left out of the comparison: {excludedTotal} workouts ({c}).'**
  String leftOutOfTheComparison(Object excludedTotal, Object c);

  /// No description provided for @notFromThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'Not from this workout'**
  String get notFromThisWorkout;

  /// No description provided for @useAsBefore.
  ///
  /// In en, this message translates to:
  /// **'Use as before'**
  String get useAsBefore;

  /// No description provided for @useAsAfter.
  ///
  /// In en, this message translates to:
  /// **'Use as after'**
  String get useAsAfter;

  /// No description provided for @beforeNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'Before · not measured'**
  String get beforeNotMeasured;

  /// No description provided for @beforeTolocal.
  ///
  /// In en, this message translates to:
  /// **'Before · {toLocal}'**
  String beforeTolocal(Object toLocal);

  /// No description provided for @workoutWorkouttext.
  ///
  /// In en, this message translates to:
  /// **'Workout · {workoutText}'**
  String workoutWorkouttext(Object workoutText);

  /// No description provided for @afterNotMeasuredYet.
  ///
  /// In en, this message translates to:
  /// **'After · not measured yet'**
  String get afterNotMeasuredYet;

  /// No description provided for @afterTolocal.
  ///
  /// In en, this message translates to:
  /// **'After · {toLocal}'**
  String afterTolocal(Object toLocal);

  /// No description provided for @yourSimilarWorkoutsEligibleTolocal.
  ///
  /// In en, this message translates to:
  /// **'Your similar workouts ({eligible}, {toLocal}–{toLocal2}): median {medianMs} ms, middle half {q1Ms} to {q3Ms} ms.'**
  String yourSimilarWorkoutsEligibleTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
    Object medianMs,
    Object q1Ms,
    Object q3Ms,
  );

  /// No description provided for @howHardDidItFeel.
  ///
  /// In en, this message translates to:
  /// **'How hard did it feel? (RPE)'**
  String get howHardDidItFeel;

  /// No description provided for @loadMetric.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get loadMetric;

  /// No description provided for @clearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearAction;

  /// No description provided for @routeFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get routeFinish;

  /// No description provided for @month2.
  ///
  /// In en, this message translates to:
  /// **'MONTH'**
  String get month2;

  /// No description provided for @week2.
  ///
  /// In en, this message translates to:
  /// **'WEEK'**
  String get week2;

  /// No description provided for @quarter.
  ///
  /// In en, this message translates to:
  /// **'QUARTER'**
  String get quarter;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'YEAR'**
  String get year;

  /// No description provided for @easy3.
  ///
  /// In en, this message translates to:
  /// **'EASY'**
  String get easy3;

  /// No description provided for @mod.
  ///
  /// In en, this message translates to:
  /// **'MOD'**
  String get mod;

  /// No description provided for @hard.
  ///
  /// In en, this message translates to:
  /// **'HARD'**
  String get hard;

  /// No description provided for @protocol.
  ///
  /// In en, this message translates to:
  /// **'PROTOCOL'**
  String get protocol;

  /// No description provided for @calculate.
  ///
  /// In en, this message translates to:
  /// **'CALCULATE'**
  String get calculate;

  /// No description provided for @warmUp.
  ///
  /// In en, this message translates to:
  /// **'WARM-UP'**
  String get warmUp;

  /// No description provided for @coolDown.
  ///
  /// In en, this message translates to:
  /// **'COOL-DOWN'**
  String get coolDown;

  /// No description provided for @ftpCycling.
  ///
  /// In en, this message translates to:
  /// **'FTP cycling'**
  String get ftpCycling;

  /// No description provided for @ftpFtpwattsWWattsperkgW.
  ///
  /// In en, this message translates to:
  /// **'FTP {ftpWatts} W · {wattsPerKg} W/kg'**
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg);

  /// No description provided for @thisWeekSoFar.
  ///
  /// In en, this message translates to:
  /// **'THIS WEEK · SO FAR'**
  String get thisWeekSoFar;

  /// No description provided for @duration2.
  ///
  /// In en, this message translates to:
  /// **'DURATION'**
  String get duration2;

  /// No description provided for @distance2.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE'**
  String get distance2;

  /// No description provided for @sport2.
  ///
  /// In en, this message translates to:
  /// **'SPORT'**
  String get sport2;

  /// No description provided for @repeatSets.
  ///
  /// In en, this message translates to:
  /// **'REPEAT SETS'**
  String get repeatSets;

  /// No description provided for @aboutThisWorkout.
  ///
  /// In en, this message translates to:
  /// **'ABOUT THIS WORKOUT'**
  String get aboutThisWorkout;

  /// No description provided for @workoutStructure.
  ///
  /// In en, this message translates to:
  /// **'WORKOUT STRUCTURE'**
  String get workoutStructure;

  /// No description provided for @health2.
  ///
  /// In en, this message translates to:
  /// **'HEALTH'**
  String get health2;

  /// No description provided for @high2.
  ///
  /// In en, this message translates to:
  /// **'HIGH'**
  String get high2;

  /// No description provided for @elevated.
  ///
  /// In en, this message translates to:
  /// **'ELEVATED'**
  String get elevated;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'NORMAL'**
  String get normal;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'TOMORROW'**
  String get tomorrow;

  /// No description provided for @skipped2.
  ///
  /// In en, this message translates to:
  /// **'SKIPPED'**
  String get skipped2;

  /// No description provided for @weeklyPlan.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY PLAN'**
  String get weeklyPlan;

  /// No description provided for @activityLog3.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY LOG'**
  String get activityLog3;

  /// No description provided for @skippedTouppercase.
  ///
  /// In en, this message translates to:
  /// **'SKIPPED · {toUpperCase}'**
  String skippedTouppercase(Object toUpperCase);

  /// No description provided for @primaryZone.
  ///
  /// In en, this message translates to:
  /// **'PRIMARY ZONE'**
  String get primaryZone;

  /// No description provided for @coachingCues.
  ///
  /// In en, this message translates to:
  /// **'COACHING CUES'**
  String get coachingCues;

  /// No description provided for @targets.
  ///
  /// In en, this message translates to:
  /// **'TARGETS'**
  String get targets;

  /// No description provided for @adaptation.
  ///
  /// In en, this message translates to:
  /// **'ADAPTATION'**
  String get adaptation;

  /// No description provided for @done2.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get done2;

  /// No description provided for @notRecorded2.
  ///
  /// In en, this message translates to:
  /// **'NOT RECORDED'**
  String get notRecorded2;

  /// No description provided for @planned.
  ///
  /// In en, this message translates to:
  /// **'PLANNED'**
  String get planned;

  /// No description provided for @extra.
  ///
  /// In en, this message translates to:
  /// **'EXTRA'**
  String get extra;

  /// No description provided for @optimal2.
  ///
  /// In en, this message translates to:
  /// **'OPTIMAL'**
  String get optimal2;

  /// No description provided for @qualified.
  ///
  /// In en, this message translates to:
  /// **'QUALIFIED'**
  String get qualified;

  /// No description provided for @temp.
  ///
  /// In en, this message translates to:
  /// **'TEMP'**
  String get temp;

  /// No description provided for @humidity2.
  ///
  /// In en, this message translates to:
  /// **'HUMIDITY'**
  String get humidity2;

  /// No description provided for @pressure.
  ///
  /// In en, this message translates to:
  /// **'PRESSURE'**
  String get pressure;

  /// No description provided for @wetBulb.
  ///
  /// In en, this message translates to:
  /// **'WET BULB'**
  String get wetBulb;

  /// No description provided for @paceMinKm.
  ///
  /// In en, this message translates to:
  /// **'PACE (min/km)'**
  String get paceMinKm;

  /// No description provided for @speedKmH.
  ///
  /// In en, this message translates to:
  /// **'SPEED (km/h)'**
  String get speedKmH;

  /// No description provided for @elevationM.
  ///
  /// In en, this message translates to:
  /// **'ELEVATION (m)'**
  String get elevationM;

  /// No description provided for @powerW.
  ///
  /// In en, this message translates to:
  /// **'POWER (W)'**
  String get powerW;

  /// No description provided for @performanceTime2.
  ///
  /// In en, this message translates to:
  /// **'PERFORMANCE / TIME'**
  String get performanceTime2;

  /// No description provided for @performanceDistance2.
  ///
  /// In en, this message translates to:
  /// **'PERFORMANCE / DISTANCE'**
  String get performanceDistance2;

  /// No description provided for @load2.
  ///
  /// In en, this message translates to:
  /// **'LOAD'**
  String get load2;

  /// No description provided for @day2.
  ///
  /// In en, this message translates to:
  /// **'DAY'**
  String get day2;

  /// No description provided for @allTime.
  ///
  /// In en, this message translates to:
  /// **'ALL-TIME'**
  String get allTime;

  /// No description provided for @hrvAroundThisWorkout2.
  ///
  /// In en, this message translates to:
  /// **'HRV around this workout. '**
  String get hrvAroundThisWorkout2;

  /// No description provided for @lowReserve.
  ///
  /// In en, this message translates to:
  /// **'LOW RESERVE'**
  String get lowReserve;

  /// No description provided for @goodReserve.
  ///
  /// In en, this message translates to:
  /// **'GOOD RESERVE'**
  String get goodReserve;

  /// No description provided for @latestReadingAtTolocal.
  ///
  /// In en, this message translates to:
  /// **'Latest reading at {toLocal}'**
  String latestReadingAtTolocal(Object toLocal);

  /// No description provided for @weeklyAvg.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY AVG'**
  String get weeklyAvg;

  /// No description provided for @monthlyAvg.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY AVG'**
  String get monthlyAvg;

  /// No description provided for @systolic2.
  ///
  /// In en, this message translates to:
  /// **'SYSTOLIC'**
  String get systolic2;

  /// No description provided for @diastolic2.
  ///
  /// In en, this message translates to:
  /// **'DIASTOLIC'**
  String get diastolic2;

  /// No description provided for @hourlyVariation.
  ///
  /// In en, this message translates to:
  /// **'HOURLY VARIATION'**
  String get hourlyVariation;

  /// No description provided for @dailyVariation.
  ///
  /// In en, this message translates to:
  /// **'DAILY VARIATION'**
  String get dailyVariation;

  /// No description provided for @sys2.
  ///
  /// In en, this message translates to:
  /// **'SYS'**
  String get sys2;

  /// No description provided for @dia.
  ///
  /// In en, this message translates to:
  /// **'DIA'**
  String get dia;

  /// No description provided for @bluetoothDevices.
  ///
  /// In en, this message translates to:
  /// **'BLUETOOTH DEVICES'**
  String get bluetoothDevices;

  /// No description provided for @accountsServices.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNTS & SERVICES'**
  String get accountsServices;

  /// No description provided for @flowLoginOptional.
  ///
  /// In en, this message translates to:
  /// **'FLOW LOGIN (OPTIONAL)'**
  String get flowLoginOptional;

  /// No description provided for @polarFlowLogin.
  ///
  /// In en, this message translates to:
  /// **'POLAR FLOW LOGIN'**
  String get polarFlowLogin;

  /// No description provided for @raceGoal.
  ///
  /// In en, this message translates to:
  /// **'RACE GOAL'**
  String get raceGoal;

  /// No description provided for @experienceLevel.
  ///
  /// In en, this message translates to:
  /// **'EXPERIENCE LEVEL'**
  String get experienceLevel;

  /// No description provided for @weeklySchedule2.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY SCHEDULE'**
  String get weeklySchedule2;

  /// No description provided for @sessionsPerDay2.
  ///
  /// In en, this message translates to:
  /// **'SESSIONS PER DAY'**
  String get sessionsPerDay2;

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'ABOUT YOU'**
  String get aboutYou;

  /// No description provided for @yourActivities2.
  ///
  /// In en, this message translates to:
  /// **'YOUR ACTIVITIES'**
  String get yourActivities2;

  /// No description provided for @latestReadingAtTimestamp.
  ///
  /// In en, this message translates to:
  /// **'Latest reading at {timestamp}'**
  String latestReadingAtTimestamp(Object timestamp);

  /// No description provided for @poorSleep.
  ///
  /// In en, this message translates to:
  /// **'POOR SLEEP'**
  String get poorSleep;

  /// No description provided for @fairSleep.
  ///
  /// In en, this message translates to:
  /// **'FAIR SLEEP'**
  String get fairSleep;

  /// No description provided for @goodSleep.
  ///
  /// In en, this message translates to:
  /// **'GOOD SLEEP'**
  String get goodSleep;

  /// No description provided for @hoursOfSleep.
  ///
  /// In en, this message translates to:
  /// **'HOURS OF SLEEP'**
  String get hoursOfSleep;

  /// No description provided for @sleepNeeded.
  ///
  /// In en, this message translates to:
  /// **'SLEEP NEEDED'**
  String get sleepNeeded;

  /// No description provided for @deepSleep.
  ///
  /// In en, this message translates to:
  /// **'DEEP SLEEP'**
  String get deepSleep;

  /// No description provided for @sleepRem.
  ///
  /// In en, this message translates to:
  /// **'REM SLEEP'**
  String get sleepRem;

  /// No description provided for @sleepEfficiency.
  ///
  /// In en, this message translates to:
  /// **'EFFICIENCY'**
  String get sleepEfficiency;

  /// No description provided for @sleepFellAsleep.
  ///
  /// In en, this message translates to:
  /// **'FELL ASLEEP'**
  String get sleepFellAsleep;

  /// No description provided for @sleepWokeUp.
  ///
  /// In en, this message translates to:
  /// **'WOKE UP'**
  String get sleepWokeUp;

  /// No description provided for @exercises2.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercises2;

  /// No description provided for @strengthSummary.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH SUMMARY'**
  String get strengthSummary;

  /// No description provided for @strengthDraft.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH · DRAFT'**
  String get strengthDraft;

  /// No description provided for @strengthFinishedWithGaps.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH · FINISHED WITH GAPS'**
  String get strengthFinishedWithGaps;

  /// No description provided for @strength2.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH'**
  String get strength2;

  /// No description provided for @wind.
  ///
  /// In en, this message translates to:
  /// **'WIND'**
  String get wind;

  /// No description provided for @sun2.
  ///
  /// In en, this message translates to:
  /// **'SUN'**
  String get sun2;

  /// No description provided for @cloud.
  ///
  /// In en, this message translates to:
  /// **'CLOUD'**
  String get cloud;

  /// No description provided for @dataSourceUpdatedFetchedat.
  ///
  /// In en, this message translates to:
  /// **'Data: {source} · Updated {fetchedAt}'**
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt);

  /// No description provided for @coros2.
  ///
  /// In en, this message translates to:
  /// **'COROS'**
  String get coros2;

  /// No description provided for @rmssdMs.
  ///
  /// In en, this message translates to:
  /// **'RMSSD · ms'**
  String get rmssdMs;

  /// No description provided for @sdnnMs.
  ///
  /// In en, this message translates to:
  /// **'SDNN · ms'**
  String get sdnnMs;

  /// No description provided for @now2.
  ///
  /// In en, this message translates to:
  /// **'NOW'**
  String get now2;

  /// No description provided for @awake.
  ///
  /// In en, this message translates to:
  /// **'AWAKE'**
  String get awake;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'LIGHT'**
  String get light;

  /// No description provided for @deep2.
  ///
  /// In en, this message translates to:
  /// **'DEEP'**
  String get deep2;

  /// No description provided for @sqliteOrm.
  ///
  /// In en, this message translates to:
  /// **'SQLite ORM'**
  String get sqliteOrm;

  /// No description provided for @httpClients.
  ///
  /// In en, this message translates to:
  /// **'HTTP clients'**
  String get httpClients;

  /// No description provided for @gpsLocation.
  ///
  /// In en, this message translates to:
  /// **'GPS location'**
  String get gpsLocation;

  /// No description provided for @hdlCholesterol.
  ///
  /// In en, this message translates to:
  /// **'HDL Cholesterol'**
  String get hdlCholesterol;

  /// No description provided for @ldlCholesterol.
  ///
  /// In en, this message translates to:
  /// **'LDL Cholesterol'**
  String get ldlCholesterol;

  /// No description provided for @raceName.
  ///
  /// In en, this message translates to:
  /// **'RACE NAME'**
  String get raceName;

  /// No description provided for @mtb.
  ///
  /// In en, this message translates to:
  /// **'MTB'**
  String get mtb;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE (km)'**
  String get distanceKm;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'PRIORITY'**
  String get priority;

  /// No description provided for @elevationGainM.
  ///
  /// In en, this message translates to:
  /// **'ELEVATION GAIN (m)'**
  String get elevationGainM;

  /// No description provided for @targetTime.
  ///
  /// In en, this message translates to:
  /// **'TARGET TIME'**
  String get targetTime;

  /// No description provided for @raceDate.
  ///
  /// In en, this message translates to:
  /// **'RACE DATE'**
  String get raceDate;

  /// No description provided for @participation.
  ///
  /// In en, this message translates to:
  /// **'PARTICIPATION'**
  String get participation;

  /// No description provided for @whatIWantFromIt.
  ///
  /// In en, this message translates to:
  /// **'WHAT I WANT FROM IT'**
  String get whatIWantFromIt;

  /// No description provided for @periodTimeline.
  ///
  /// In en, this message translates to:
  /// **'{period} TIMELINE'**
  String periodTimeline(Object period);

  /// No description provided for @tabPlan.
  ///
  /// In en, this message translates to:
  /// **'PLAN'**
  String get tabPlan;

  /// No description provided for @tabLoad.
  ///
  /// In en, this message translates to:
  /// **'LOAD'**
  String get tabLoad;

  /// No description provided for @tabCoach.
  ///
  /// In en, this message translates to:
  /// **'COACH'**
  String get tabCoach;

  /// No description provided for @hrDriftTestLt1.
  ///
  /// In en, this message translates to:
  /// **'HR DRIFT TEST — LT1'**
  String get hrDriftTestLt1;

  /// No description provided for @asSentByGarmin.
  ///
  /// In en, this message translates to:
  /// **'AS SENT BY GARMIN'**
  String get asSentByGarmin;

  /// No description provided for @noData2.
  ///
  /// In en, this message translates to:
  /// **'NO DATA'**
  String get noData2;

  /// No description provided for @noTarget.
  ///
  /// In en, this message translates to:
  /// **'NO TARGET'**
  String get noTarget;

  /// No description provided for @noHeatLoad.
  ///
  /// In en, this message translates to:
  /// **'NO HEAT LOAD'**
  String get noHeatLoad;

  /// No description provided for @hrBpm.
  ///
  /// In en, this message translates to:
  /// **'HR (bpm)'**
  String get hrBpm;

  /// No description provided for @aiBriefingUnavailableShowingA.
  ///
  /// In en, this message translates to:
  /// **'AI briefing unavailable. Showing a non-AI summary.'**
  String get aiBriefingUnavailableShowingA;

  /// No description provided for @uvIndex2.
  ///
  /// In en, this message translates to:
  /// **'UV INDEX'**
  String get uvIndex2;

  /// No description provided for @aiBriefing.
  ///
  /// In en, this message translates to:
  /// **'AI Briefing'**
  String get aiBriefing;

  /// No description provided for @uiFrameworkByGoogle.
  ///
  /// In en, this message translates to:
  /// **'UI framework by Google'**
  String get uiFrameworkByGoogle;

  /// No description provided for @unableToLoadData.
  ///
  /// In en, this message translates to:
  /// **'Unable to load data'**
  String get unableToLoadData;

  /// No description provided for @briefingSummary.
  ///
  /// In en, this message translates to:
  /// **'Recovery {recovery} / 100. Sleep {sleep} / 100. Today’s training load is {load} TRIMP.'**
  String briefingSummary(Object recovery, Object sleep, Object load);

  /// No description provided for @morningBriefing.
  ///
  /// In en, this message translates to:
  /// **'Morning briefing'**
  String get morningBriefing;

  /// No description provided for @lunchBriefing.
  ///
  /// In en, this message translates to:
  /// **'Lunch briefing'**
  String get lunchBriefing;

  /// No description provided for @afternoonBriefing.
  ///
  /// In en, this message translates to:
  /// **'Afternoon briefing'**
  String get afternoonBriefing;

  /// No description provided for @eveningBriefing.
  ///
  /// In en, this message translates to:
  /// **'Evening briefing'**
  String get eveningBriefing;

  /// No description provided for @appleUnusableAnswer.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence could not produce a usable answer: it repeated itself or your data. Try rephrasing the question, or choose another AI provider in the settings.'**
  String get appleUnusableAnswer;

  /// No description provided for @appleCouldNotAnswer.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence could not answer. Please try again.'**
  String get appleCouldNotAnswer;

  /// No description provided for @appleNotAvailableOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence is not available on this device.'**
  String get appleNotAvailableOnDevice;

  /// No description provided for @appleLanguageRejected.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence rejected the request’s language. Try a short question in English. Also check the language settings for iPhone and Siri.'**
  String get appleLanguageRejected;

  /// No description provided for @appleRequestTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Apple Intelligence could not fit this request. Try a shorter question.'**
  String get appleRequestTooLarge;

  /// No description provided for @messageTooLongForApple.
  ///
  /// In en, this message translates to:
  /// **'This message is too long for Apple Intelligence. Shorten it and send again.'**
  String get messageTooLongForApple;

  /// No description provided for @vo2maxRunning.
  ///
  /// In en, this message translates to:
  /// **'VO₂max running'**
  String get vo2maxRunning;

  /// No description provided for @vo2maxCycling.
  ///
  /// In en, this message translates to:
  /// **'VO₂max cycling'**
  String get vo2maxCycling;

  /// No description provided for @vo2maxPaceLabel.
  ///
  /// In en, this message translates to:
  /// **'VO₂max pace'**
  String get vo2maxPaceLabel;

  /// No description provided for @lt1Threshold.
  ///
  /// In en, this message translates to:
  /// **'LT1 threshold'**
  String get lt1Threshold;

  /// No description provided for @lt2Threshold.
  ///
  /// In en, this message translates to:
  /// **'LT2 threshold'**
  String get lt2Threshold;

  /// No description provided for @hoursPreviousWeek.
  ///
  /// In en, this message translates to:
  /// **'{value} h previous week'**
  String hoursPreviousWeek(Object value);

  /// No description provided for @kmPreviousWeek.
  ///
  /// In en, this message translates to:
  /// **'{value} km previous week'**
  String kmPreviousWeek(Object value);

  /// No description provided for @thirtyMinuteTimeTrial.
  ///
  /// In en, this message translates to:
  /// **'30-minute time trial'**
  String get thirtyMinuteTimeTrial;

  /// No description provided for @thirtyMinTtDate.
  ///
  /// In en, this message translates to:
  /// **'30-min TT · {date}'**
  String thirtyMinTtDate(Object date);

  /// No description provided for @yesterday2.
  ///
  /// In en, this message translates to:
  /// **'YESTERDAY'**
  String get yesterday2;

  /// No description provided for @briefHeadGreen.
  ///
  /// In en, this message translates to:
  /// **'You are well recovered.'**
  String get briefHeadGreen;

  /// No description provided for @briefHeadYellow.
  ///
  /// In en, this message translates to:
  /// **'You are carrying some strain.'**
  String get briefHeadYellow;

  /// No description provided for @briefHeadRed.
  ///
  /// In en, this message translates to:
  /// **'You are clearly under strain.'**
  String get briefHeadRed;

  /// No description provided for @briefMain.
  ///
  /// In en, this message translates to:
  /// **'Main reasons: {reasons}.'**
  String briefMain(Object reasons);

  /// No description provided for @briefAllClear.
  ///
  /// In en, this message translates to:
  /// **'None of your values shows a warning sign.'**
  String get briefAllClear;

  /// No description provided for @briefAdviceGreen.
  ///
  /// In en, this message translates to:
  /// **'Train as planned.'**
  String get briefAdviceGreen;

  /// No description provided for @briefAdviceYellow.
  ///
  /// In en, this message translates to:
  /// **'Keep your plan but add no extra intensity.'**
  String get briefAdviceYellow;

  /// No description provided for @briefAdviceRed.
  ///
  /// In en, this message translates to:
  /// **'Recovery comes first: take an easy day or rest.'**
  String get briefAdviceRed;

  /// No description provided for @briefProposalShorter.
  ///
  /// In en, this message translates to:
  /// **'Fjelia suggests making today\'s sessions shorter and easier; take a look at the proposal.'**
  String get briefProposalShorter;

  /// No description provided for @briefProposalRest.
  ///
  /// In en, this message translates to:
  /// **'Fjelia suggests dropping a session today; take a look at the proposal.'**
  String get briefProposalRest;

  /// No description provided for @briefProposalReplan.
  ///
  /// In en, this message translates to:
  /// **'Fjelia suggests rebuilding your training plan; take a look at the proposal.'**
  String get briefProposalReplan;

  /// No description provided for @briefReasonHrvLow.
  ///
  /// In en, this message translates to:
  /// **'low sleep HRV'**
  String get briefReasonHrvLow;

  /// No description provided for @briefReasonHrvHigh.
  ///
  /// In en, this message translates to:
  /// **'high sleep HRV'**
  String get briefReasonHrvHigh;

  /// No description provided for @briefReasonRhrUp.
  ///
  /// In en, this message translates to:
  /// **'raised resting heart rate'**
  String get briefReasonRhrUp;

  /// No description provided for @briefReasonRhrDown.
  ///
  /// In en, this message translates to:
  /// **'low resting heart rate'**
  String get briefReasonRhrDown;

  /// No description provided for @briefReasonSleepShort.
  ///
  /// In en, this message translates to:
  /// **'too little sleep'**
  String get briefReasonSleepShort;

  /// No description provided for @briefReasonSleepGood.
  ///
  /// In en, this message translates to:
  /// **'sleep need met'**
  String get briefReasonSleepGood;

  /// No description provided for @briefReasonEnergyLow.
  ///
  /// In en, this message translates to:
  /// **'low energy'**
  String get briefReasonEnergyLow;

  /// No description provided for @briefReasonEnergyHigh.
  ///
  /// In en, this message translates to:
  /// **'good energy'**
  String get briefReasonEnergyHigh;

  /// No description provided for @briefReasonStressHigh.
  ///
  /// In en, this message translates to:
  /// **'high stress'**
  String get briefReasonStressHigh;

  /// No description provided for @briefReasonRespHigh.
  ///
  /// In en, this message translates to:
  /// **'raised breathing rate'**
  String get briefReasonRespHigh;

  /// No description provided for @briefReasonSpo2Low.
  ///
  /// In en, this message translates to:
  /// **'low blood oxygen'**
  String get briefReasonSpo2Low;

  /// No description provided for @briefReasonSkinTempOff.
  ///
  /// In en, this message translates to:
  /// **'unusual skin temperature'**
  String get briefReasonSkinTempOff;

  /// No description provided for @briefReasonFormTired.
  ///
  /// In en, this message translates to:
  /// **'accumulated training fatigue'**
  String get briefReasonFormTired;

  /// No description provided for @briefReasonFormVeryTired.
  ///
  /// In en, this message translates to:
  /// **'very high training fatigue'**
  String get briefReasonFormVeryTired;

  /// No description provided for @briefReasonFormFresh.
  ///
  /// In en, this message translates to:
  /// **'fresh and rested'**
  String get briefReasonFormFresh;

  /// No description provided for @briefTrainingHrvUp.
  ///
  /// In en, this message translates to:
  /// **'Your HRV rose after training, a good sign.'**
  String get briefTrainingHrvUp;

  /// No description provided for @briefTrainingHrvDown.
  ///
  /// In en, this message translates to:
  /// **'Your HRV fell after training, a less good sign.'**
  String get briefTrainingHrvDown;

  /// No description provided for @reminderNeedsNotifications.
  ///
  /// In en, this message translates to:
  /// **'The reminder needs notifications. Allow them for Fjelia in the system settings, then switch it on again.'**
  String get reminderNeedsNotifications;

  /// No description provided for @whatDidYouHave.
  ///
  /// In en, this message translates to:
  /// **'What did you have?'**
  String get whatDidYouHave;

  /// No description provided for @intakeSomething.
  ///
  /// In en, this message translates to:
  /// **'I had something'**
  String get intakeSomething;

  /// No description provided for @intakeNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing'**
  String get intakeNothing;

  /// No description provided for @totalIntake.
  ///
  /// In en, this message translates to:
  /// **'Total intake'**
  String get totalIntake;

  /// No description provided for @carbsLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get carbsLabel;

  /// No description provided for @fluidLabel.
  ///
  /// In en, this message translates to:
  /// **'Fluid'**
  String get fluidLabel;

  /// No description provided for @sodiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodiumLabel;

  /// No description provided for @caffeineLabel.
  ///
  /// In en, this message translates to:
  /// **'Caffeine'**
  String get caffeineLabel;

  /// No description provided for @detailsOptional.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get detailsOptional;

  /// No description provided for @atMinute.
  ///
  /// In en, this message translates to:
  /// **'minute {minute}'**
  String atMinute(Object minute);

  /// No description provided for @nothingAddedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing added yet. Add what you ate or drank, or choose “Nothing”.'**
  String get nothingAddedYet;

  /// No description provided for @followFocusWeek.
  ///
  /// In en, this message translates to:
  /// **'What should I focus on this week?'**
  String get followFocusWeek;

  /// No description provided for @followRecoveryTrend.
  ///
  /// In en, this message translates to:
  /// **'How is my recovery trending?'**
  String get followRecoveryTrend;

  /// No description provided for @followLoadTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Is my training load too high?'**
  String get followLoadTooHigh;

  /// No description provided for @followImproveSleep.
  ///
  /// In en, this message translates to:
  /// **'What would improve my sleep?'**
  String get followImproveSleep;

  /// No description provided for @followIntervalsFeel.
  ///
  /// In en, this message translates to:
  /// **'How should the intervals feel?'**
  String get followIntervalsFeel;

  /// No description provided for @followTiredToday.
  ///
  /// In en, this message translates to:
  /// **'What if I feel tired today?'**
  String get followTiredToday;

  /// No description provided for @followEatBefore.
  ///
  /// In en, this message translates to:
  /// **'What should I eat before it?'**
  String get followEatBefore;

  /// No description provided for @followAdjustToday.
  ///
  /// In en, this message translates to:
  /// **'Should I adjust it today?'**
  String get followAdjustToday;

  /// No description provided for @followNextDays.
  ///
  /// In en, this message translates to:
  /// **'What does it mean for my next days?'**
  String get followNextDays;

  /// No description provided for @followCompareSimilar.
  ///
  /// In en, this message translates to:
  /// **'How does it compare with similar sessions?'**
  String get followCompareSimilar;

  /// No description provided for @followRecover.
  ///
  /// In en, this message translates to:
  /// **'What should I do to recover?'**
  String get followRecover;

  /// No description provided for @followIntensityRight.
  ///
  /// In en, this message translates to:
  /// **'Was the intensity right?'**
  String get followIntensityRight;

  /// No description provided for @statusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get statusPlanned;

  /// No description provided for @statusAdapted.
  ///
  /// In en, this message translates to:
  /// **'Adapted'**
  String get statusAdapted;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get statusRest;

  /// No description provided for @loadValue.
  ///
  /// In en, this message translates to:
  /// **'{value} load'**
  String loadValue(Object value);

  /// No description provided for @actIntensityEasy.
  ///
  /// In en, this message translates to:
  /// **'That was an easy aerobic session.'**
  String get actIntensityEasy;

  /// No description provided for @actIntensityModerate.
  ///
  /// In en, this message translates to:
  /// **'That was a moderate session.'**
  String get actIntensityModerate;

  /// No description provided for @actIntensityHard.
  ///
  /// In en, this message translates to:
  /// **'That was a hard session.'**
  String get actIntensityHard;

  /// No description provided for @actIntensityUnknown.
  ///
  /// In en, this message translates to:
  /// **'That session is logged.'**
  String get actIntensityUnknown;

  /// No description provided for @actLenLonger.
  ///
  /// In en, this message translates to:
  /// **'It was longer than your similar sessions.'**
  String get actLenLonger;

  /// No description provided for @actLenShorter.
  ///
  /// In en, this message translates to:
  /// **'It was shorter than your similar sessions.'**
  String get actLenShorter;

  /// No description provided for @actLoadHigher.
  ///
  /// In en, this message translates to:
  /// **'The load was higher than usual.'**
  String get actLoadHigher;

  /// No description provided for @actLoadLower.
  ///
  /// In en, this message translates to:
  /// **'The load was lower than usual.'**
  String get actLoadLower;

  /// No description provided for @actLoadSame.
  ///
  /// In en, this message translates to:
  /// **'The load was about the same as usual.'**
  String get actLoadSame;

  /// No description provided for @actHrLower.
  ///
  /// In en, this message translates to:
  /// **'Your heart rate was lower than usual, so it felt easier.'**
  String get actHrLower;

  /// No description provided for @actHrHigher.
  ///
  /// In en, this message translates to:
  /// **'Your heart rate was higher than usual, so it felt harder.'**
  String get actHrHigher;

  /// No description provided for @actAdviceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Plan your next days by how you feel.'**
  String get actAdviceUnknown;

  /// No description provided for @briefOutlookRest.
  ///
  /// In en, this message translates to:
  /// **'With about {days} easy days your form is back in the optimal range.'**
  String briefOutlookRest(Object days);

  /// No description provided for @briefOrderTwo.
  ///
  /// In en, this message translates to:
  /// **'First {first} ({firstWhen}), then {second} ({secondWhen}).'**
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  );

  /// No description provided for @briefOrderTwoNoTimes.
  ///
  /// In en, this message translates to:
  /// **'First {first}, then {second}, ideally a few hours apart.'**
  String briefOrderTwoNoTimes(Object first, Object second);

  /// No description provided for @briefOutlookLongRest.
  ///
  /// In en, this message translates to:
  /// **'Your form needs more than a few easy days to recover.'**
  String get briefOutlookLongRest;

  /// No description provided for @briefOutlookPlanTired.
  ///
  /// In en, this message translates to:
  /// **'Following the plan keeps your form low for the next days.'**
  String get briefOutlookPlanTired;

  /// No description provided for @localQwen.
  ///
  /// In en, this message translates to:
  /// **'Qwen3.5 · local'**
  String get localQwen;

  /// No description provided for @localModelDescription.
  ///
  /// In en, this message translates to:
  /// **'Optional Qwen3.5, 4-bit MLX. Download once, then use chat and briefings on this device without an API key. Your health data stays on this device.'**
  String get localModelDescription;

  /// No description provided for @localModelSizeMb.
  ///
  /// In en, this message translates to:
  /// **'{megabytes} MB download · additional memory is needed while running.'**
  String localModelSizeMb(Object megabytes);

  /// No description provided for @localModelDownload.
  ///
  /// In en, this message translates to:
  /// **'Download model'**
  String get localModelDownload;

  /// No description provided for @localModelResumeDownload.
  ///
  /// In en, this message translates to:
  /// **'Resume download'**
  String get localModelResumeDownload;

  /// No description provided for @localModelDownloading.
  ///
  /// In en, this message translates to:
  /// **'{downloaded} / {total} MB'**
  String localModelDownloading(Object downloaded, Object total);

  /// No description provided for @localModelInstalled.
  ///
  /// In en, this message translates to:
  /// **'Downloaded · available offline'**
  String get localModelInstalled;

  /// No description provided for @localModelRemove.
  ///
  /// In en, this message translates to:
  /// **'Delete model'**
  String get localModelRemove;

  /// No description provided for @localModelUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This MLX model needs an iPhone with iOS 17 or later and an A14 or newer chip. Older devices are not supported.'**
  String get localModelUnsupported;

  /// No description provided for @localModelMemoryUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This device does not have enough memory to run the local model.'**
  String get localModelMemoryUnsupported;

  /// No description provided for @localModelDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Try again; completed files are kept.'**
  String get localModelDownloadFailed;

  /// No description provided for @localModelDownloadFirst.
  ///
  /// In en, this message translates to:
  /// **'Download Qwen in Settings → AI & More first.'**
  String get localModelDownloadFirst;

  /// No description provided for @localModelContextTooLong.
  ///
  /// In en, this message translates to:
  /// **'This conversation is too long for the local model. Start a new chat or shorten your question.'**
  String get localModelContextTooLong;

  /// No description provided for @localModelBusy.
  ///
  /// In en, this message translates to:
  /// **'The local model is answering another request. Try again shortly.'**
  String get localModelBusy;

  /// No description provided for @localModelInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Local generation was interrupted. Keep Fjelia open and try again.'**
  String get localModelInterrupted;

  /// No description provided for @localModelCouldNotAnswer.
  ///
  /// In en, this message translates to:
  /// **'The local model could not answer. Check the model in Settings → AI & More and try again.'**
  String get localModelCouldNotAnswer;

  /// No description provided for @localModelBriefingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Local AI briefing unavailable. Showing the app\'s summary.'**
  String get localModelBriefingUnavailable;

  /// No description provided for @localModelInfo.
  ///
  /// In en, this message translates to:
  /// **'Model details & licence'**
  String get localModelInfo;

  /// No description provided for @localModelRamGb.
  ///
  /// In en, this message translates to:
  /// **'Requires at least {gigabytes} GB of device memory.'**
  String localModelRamGb(int gigabytes);

  /// No description provided for @localModelIPhone18.
  ///
  /// In en, this message translates to:
  /// **'4B is available on iPhone 18 and later.'**
  String get localModelIPhone18;

  /// Number of remaining planned training sessions today; completed sessions are excluded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{There is 1 training session planned for today.} other{There are {count} training sessions planned for today.}}'**
  String briefPlannedTodayCount(int count);

  /// No description provided for @coachDataFallback.
  ///
  /// In en, this message translates to:
  /// **'The model\'s answer conflicts with the data. Here is Fjelia\'s summary:'**
  String get coachDataFallback;

  /// No description provided for @coachSevenDayAverage.
  ///
  /// In en, this message translates to:
  /// **'7-day average'**
  String get coachSevenDayAverage;

  /// No description provided for @coachSleepNeedAndShortfall.
  ///
  /// In en, this message translates to:
  /// **'Sleep need: {need} h; shortfall: {shortfall} h.'**
  String coachSleepNeedAndShortfall(String need, String shortfall);

  /// No description provided for @coachCurrentForm.
  ///
  /// In en, this message translates to:
  /// **'Current form (TSB): {value} points.'**
  String coachCurrentForm(String value);

  /// No description provided for @aiOnboardingStep.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3'**
  String get aiOnboardingStep;

  /// No description provided for @aiOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI.\nYour way.'**
  String get aiOnboardingTitle;

  /// No description provided for @aiOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn your health data into insights for better training and recovery.'**
  String get aiOnboardingSubtitle;

  /// No description provided for @aiOnboardingChoose.
  ///
  /// In en, this message translates to:
  /// **'SET UP FJELIAAI'**
  String get aiOnboardingChoose;

  /// No description provided for @aiOnboardingFreeDetail.
  ///
  /// In en, this message translates to:
  /// **'Free · No AI account needed'**
  String get aiOnboardingFreeDetail;

  /// No description provided for @aiOnboardingFreeBody.
  ///
  /// In en, this message translates to:
  /// **'Cloud AI for training and recovery.'**
  String get aiOnboardingFreeBody;

  /// No description provided for @aiOnboardingRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get aiOnboardingRecommended;

  /// No description provided for @aiOnboardingOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On your device'**
  String get aiOnboardingOnDevice;

  /// No description provided for @aiOnboardingLocalBody.
  ///
  /// In en, this message translates to:
  /// **'Your AI requests stay on this device.'**
  String get aiOnboardingLocalBody;

  /// No description provided for @aiOnboardingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Currently unavailable'**
  String get aiOnboardingUnavailable;

  /// No description provided for @aiOnboardingMore.
  ///
  /// In en, this message translates to:
  /// **'More AI models'**
  String get aiOnboardingMore;

  /// No description provided for @aiOnboardingMoreBody.
  ///
  /// In en, this message translates to:
  /// **'Local Qwen or your own cloud provider'**
  String get aiOnboardingMoreBody;

  /// No description provided for @aiOnboardingConsent.
  ///
  /// In en, this message translates to:
  /// **'Cloud requests only after your confirmation.'**
  String get aiOnboardingConsent;

  /// No description provided for @aiOnboardingError.
  ///
  /// In en, this message translates to:
  /// **'Your AI choice could not be saved or loaded. Please try again.'**
  String get aiOnboardingError;

  /// No description provided for @aiOnboardingWithout.
  ///
  /// In en, this message translates to:
  /// **'Continue without AI'**
  String get aiOnboardingWithout;

  /// No description provided for @aiOnboardingConfigure.
  ///
  /// In en, this message translates to:
  /// **'Set up model'**
  String get aiOnboardingConfigure;

  /// No description provided for @aiOnboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue with {provider}'**
  String aiOnboardingContinue(String provider);

  /// No description provided for @aiOnboardingChangeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get aiOnboardingChangeLater;

  /// No description provided for @creditsAndLicenses.
  ///
  /// In en, this message translates to:
  /// **'Credits & licenses'**
  String get creditsAndLicenses;

  /// No description provided for @bioAgeActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get bioAgeActivity;

  /// No description provided for @bioAgeActivityBasis.
  ///
  /// In en, this message translates to:
  /// **'Activity data · last 7 days'**
  String get bioAgeActivityBasis;

  /// No description provided for @bioAgeActivityReported.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes of endurance activity (watch and workouts)'**
  String bioAgeActivityReported(String minutes);

  /// No description provided for @bioAgeActivitySteps.
  ///
  /// In en, this message translates to:
  /// **'≈ {minutes} walking minutes estimated from steps'**
  String bioAgeActivitySteps(String minutes);

  /// No description provided for @bioAgeActivityCoverage.
  ///
  /// In en, this message translates to:
  /// **'Data for {days} of 7 days'**
  String bioAgeActivityCoverage(int days);

  /// No description provided for @bioAgeActivityEstimateNotice.
  ///
  /// In en, this message translates to:
  /// **'Assumption: 100 steps ≈ 1 walking minute. Daily step totals do not reveal pace or intensity. Reported minutes take priority each day; that day’s steps are not counted again.'**
  String get bioAgeActivityEstimateNotice;

  /// No description provided for @bioAgeActivityIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Activity data is missing. An activity contribution in years is calculated only when all 7 days have data.'**
  String get bioAgeActivityIncomplete;

  /// No description provided for @bioAgeActivityEstimatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Activity includes estimated walking time.'**
  String get bioAgeActivityEstimatedLabel;

  /// No description provided for @bioAgeActivityUnknownLabel.
  ///
  /// In en, this message translates to:
  /// **'Activity data is incomplete'**
  String get bioAgeActivityUnknownLabel;

  /// No description provided for @mixTitle.
  ///
  /// In en, this message translates to:
  /// **'Mix a drink'**
  String get mixTitle;

  /// No description provided for @mixMyBottle.
  ///
  /// In en, this message translates to:
  /// **'Mix my bottle'**
  String get mixMyBottle;

  /// No description provided for @mixRecipes.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get mixRecipes;

  /// No description provided for @mixIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get mixIngredients;

  /// No description provided for @mixAddIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get mixAddIngredient;

  /// No description provided for @mixBottle.
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get mixBottle;

  /// No description provided for @mixFilledWithWater.
  ///
  /// In en, this message translates to:
  /// **'topped up with water'**
  String get mixFilledWithWater;

  /// No description provided for @mixPerBottle.
  ///
  /// In en, this message translates to:
  /// **'per {ml} ml bottle'**
  String mixPerBottle(String ml);

  /// No description provided for @mixStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get mixStrength;

  /// No description provided for @mixRatio.
  ///
  /// In en, this message translates to:
  /// **'Glucose : fructose'**
  String get mixRatio;

  /// No description provided for @mixGlucose.
  ///
  /// In en, this message translates to:
  /// **'Glucose'**
  String get mixGlucose;

  /// No description provided for @mixFructose.
  ///
  /// In en, this message translates to:
  /// **'Fructose'**
  String get mixFructose;

  /// No description provided for @mixGlucoseOnly.
  ///
  /// In en, this message translates to:
  /// **'Glucose only'**
  String get mixGlucoseOnly;

  /// No description provided for @mixGentle.
  ///
  /// In en, this message translates to:
  /// **'Easy on the stomach – up to 8 %.'**
  String get mixGentle;

  /// No description provided for @mixStrong.
  ///
  /// In en, this message translates to:
  /// **'Concentrated – only with a trained gut.'**
  String get mixStrong;

  /// No description provided for @mixTooStrong.
  ///
  /// In en, this message translates to:
  /// **'Very concentrated – add water.'**
  String get mixTooStrong;

  /// No description provided for @mixNoFructoseHint.
  ///
  /// In en, this message translates to:
  /// **'Glucose only: above about 60 g carbohydrate per hour, add fructose (sugar) – around 2:1 is absorbed better.'**
  String get mixNoFructoseHint;

  /// No description provided for @mixFructoseHeavyHint.
  ///
  /// In en, this message translates to:
  /// **'More fructose than glucose can upset the stomach – add maltodextrin or dextrose.'**
  String get mixFructoseHeavyHint;

  /// No description provided for @mixSpoonNote.
  ///
  /// In en, this message translates to:
  /// **'Spoon sizes vary. Weigh your spoon once, or use grams for exact values.'**
  String get mixSpoonNote;

  /// No description provided for @mixTooMuchLiquid.
  ///
  /// In en, this message translates to:
  /// **'Juice and cola alone are more than the bottle holds – make the bottle bigger.'**
  String get mixTooMuchLiquid;

  /// No description provided for @mixAddToIntake.
  ///
  /// In en, this message translates to:
  /// **'Add to intake'**
  String get mixAddToIntake;

  /// No description provided for @mixUseAsBottle.
  ///
  /// In en, this message translates to:
  /// **'Use as my bottle'**
  String get mixUseAsBottle;

  /// No description provided for @mixDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Drink mix'**
  String get mixDefaultName;

  /// No description provided for @mixEmpty.
  ///
  /// In en, this message translates to:
  /// **'Pick a recipe or add an ingredient.'**
  String get mixEmpty;

  /// No description provided for @mixRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get mixRemove;

  /// No description provided for @mixRowGrams.
  ///
  /// In en, this message translates to:
  /// **'≈ {grams} g'**
  String mixRowGrams(String grams);

  /// No description provided for @mixBottleSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved as your bottle: {carbs} g carbohydrate per {ml} ml.'**
  String mixBottleSaved(String carbs, String ml);

  /// No description provided for @mixMaltodextrin.
  ///
  /// In en, this message translates to:
  /// **'Maltodextrin'**
  String get mixMaltodextrin;

  /// No description provided for @mixSugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get mixSugar;

  /// No description provided for @mixDextrose.
  ///
  /// In en, this message translates to:
  /// **'Dextrose'**
  String get mixDextrose;

  /// No description provided for @mixHoney.
  ///
  /// In en, this message translates to:
  /// **'Honey'**
  String get mixHoney;

  /// No description provided for @mixSalt.
  ///
  /// In en, this message translates to:
  /// **'Salt'**
  String get mixSalt;

  /// No description provided for @mixOrangeJuice.
  ///
  /// In en, this message translates to:
  /// **'Orange juice'**
  String get mixOrangeJuice;

  /// No description provided for @mixAppleJuice.
  ///
  /// In en, this message translates to:
  /// **'Apple juice'**
  String get mixAppleJuice;

  /// No description provided for @mixCola.
  ///
  /// In en, this message translates to:
  /// **'Cola'**
  String get mixCola;

  /// No description provided for @unitTspLevel.
  ///
  /// In en, this message translates to:
  /// **'level tsp'**
  String get unitTspLevel;

  /// No description provided for @unitTspHeaped.
  ///
  /// In en, this message translates to:
  /// **'heaped tsp'**
  String get unitTspHeaped;

  /// No description provided for @unitTbspLevel.
  ///
  /// In en, this message translates to:
  /// **'level tbsp'**
  String get unitTbspLevel;

  /// No description provided for @unitTbspHeaped.
  ///
  /// In en, this message translates to:
  /// **'heaped tbsp'**
  String get unitTbspHeaped;

  /// No description provided for @unitPinch.
  ///
  /// In en, this message translates to:
  /// **'pinch'**
  String get unitPinch;

  /// No description provided for @unitTsp.
  ///
  /// In en, this message translates to:
  /// **'tsp'**
  String get unitTsp;

  /// No description provided for @unitTbsp.
  ///
  /// In en, this message translates to:
  /// **'tbsp'**
  String get unitTbsp;

  /// No description provided for @mixRecipeMaltoSugar.
  ///
  /// In en, this message translates to:
  /// **'Malto + sugar 2:1'**
  String get mixRecipeMaltoSugar;

  /// No description provided for @mixRecipeJuice.
  ///
  /// In en, this message translates to:
  /// **'Juice spritzer'**
  String get mixRecipeJuice;

  /// No description provided for @mixRecipeJuicePlus.
  ///
  /// In en, this message translates to:
  /// **'Juice spritzer + malto'**
  String get mixRecipeJuicePlus;

  /// No description provided for @mixRecipeCola.
  ///
  /// In en, this message translates to:
  /// **'Cola spritzer'**
  String get mixRecipeCola;

  /// No description provided for @missedWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Still on your plan today'**
  String get missedWorkoutTitle;

  /// No description provided for @missedWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'{workouts}. Still today, move it or skip it?'**
  String missedWorkoutBody(String workouts);

  /// No description provided for @stillToday.
  ///
  /// In en, this message translates to:
  /// **'Still today'**
  String get stillToday;

  /// No description provided for @moveWorkoutAction.
  ///
  /// In en, this message translates to:
  /// **'Move…'**
  String get moveWorkoutAction;

  /// No description provided for @missedWorkoutChannel.
  ///
  /// In en, this message translates to:
  /// **'Missed workouts'**
  String get missedWorkoutChannel;

  /// No description provided for @missedWorkoutChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Evening reminder of planned workouts still open that day'**
  String get missedWorkoutChannelDescription;

  /// No description provided for @missedWorkoutReminder.
  ///
  /// In en, this message translates to:
  /// **'Missed workout reminder'**
  String get missedWorkoutReminder;

  /// No description provided for @missedWorkoutReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'In the evening, if a planned workout is still open'**
  String get missedWorkoutReminderSubtitle;

  /// No description provided for @moveWithinDays.
  ///
  /// In en, this message translates to:
  /// **'Move within'**
  String get moveWithinDays;

  /// No description provided for @daysN.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String daysN(int count);

  /// No description provided for @notificationsAreOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Fjelia. Allow them to get this reminder.'**
  String get notificationsAreOff;

  /// No description provided for @openNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Open notification settings'**
  String get openNotificationSettings;

  /// No description provided for @allowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotifications;

  /// No description provided for @openWorkoutToday.
  ///
  /// In en, this message translates to:
  /// **'Still open today'**
  String get openWorkoutToday;

  /// No description provided for @checkingForWorkout.
  ///
  /// In en, this message translates to:
  /// **'Looking for your workout…'**
  String get checkingForWorkout;

  /// No description provided for @alreadyDone.
  ///
  /// In en, this message translates to:
  /// **'Already done ✓'**
  String get alreadyDone;

  /// No description provided for @alreadyDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Your workout was recorded. Nothing left to do today.'**
  String get alreadyDoneBody;

  /// No description provided for @dropIt.
  ///
  /// In en, this message translates to:
  /// **'Drop it'**
  String get dropIt;

  /// No description provided for @askCoachSends.
  ///
  /// In en, this message translates to:
  /// **'Sends your training summary to {provider}.'**
  String askCoachSends(String provider);

  /// No description provided for @coachThinking.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI is thinking…'**
  String get coachThinking;

  /// No description provided for @coachCouldNotAnswer.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI could not answer. The suggestion above still holds.'**
  String get coachCouldNotAnswer;

  /// No description provided for @whySkip.
  ///
  /// In en, this message translates to:
  /// **'Why skip it?'**
  String get whySkip;

  /// No description provided for @skipReasonIllness.
  ///
  /// In en, this message translates to:
  /// **'Illness'**
  String get skipReasonIllness;

  /// No description provided for @skipReasonInjury.
  ///
  /// In en, this message translates to:
  /// **'Injury or pain'**
  String get skipReasonInjury;

  /// No description provided for @skipReasonFatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get skipReasonFatigue;

  /// No description provided for @skipReasonNoTime.
  ///
  /// In en, this message translates to:
  /// **'No time'**
  String get skipReasonNoTime;

  /// No description provided for @skipReasonTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get skipReasonTravel;

  /// No description provided for @skipReasonConditions.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get skipReasonConditions;

  /// No description provided for @skipReasonMyChoice.
  ///
  /// In en, this message translates to:
  /// **'My choice'**
  String get skipReasonMyChoice;

  /// No description provided for @onbReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay on track'**
  String get onbReminderTitle;

  /// No description provided for @onbReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If a planned workout is still open in the evening, Fjelia reminds you once, so you can still do it, move it or skip it.'**
  String get onbReminderSubtitle;

  /// No description provided for @onbExampleWorkout.
  ///
  /// In en, this message translates to:
  /// **'Easy run (45 min)'**
  String get onbExampleWorkout;

  /// No description provided for @onbReminderToggle.
  ///
  /// In en, this message translates to:
  /// **'Evening reminder'**
  String get onbReminderToggle;

  /// No description provided for @onbReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Remind me at'**
  String get onbReminderTime;

  /// No description provided for @onbReminderFootnote.
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in Settings → Training.'**
  String get onbReminderFootnote;

  /// No description provided for @nowLabel.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get nowLabel;

  /// No description provided for @coachSuggests.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI suggests'**
  String get coachSuggests;

  /// No description provided for @suggestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggestion'**
  String get suggestionLabel;

  /// No description provided for @askCoachShort.
  ///
  /// In en, this message translates to:
  /// **'Ask FjeliaAI'**
  String get askCoachShort;

  /// No description provided for @otherDay.
  ///
  /// In en, this message translates to:
  /// **'Other day'**
  String get otherDay;

  /// No description provided for @skipEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Skip…'**
  String get skipEllipsis;

  /// No description provided for @pickADay.
  ///
  /// In en, this message translates to:
  /// **'Tap a day above'**
  String get pickADay;

  /// No description provided for @dayDoesNotFit.
  ///
  /// In en, this message translates to:
  /// **'That day doesn’t fit the plan.'**
  String get dayDoesNotFit;

  /// No description provided for @planUpdated.
  ///
  /// In en, this message translates to:
  /// **'Plan updated'**
  String get planUpdated;

  /// No description provided for @missedTodayTag.
  ///
  /// In en, this message translates to:
  /// **'missed today'**
  String get missedTodayTag;

  /// No description provided for @summaryMove.
  ///
  /// In en, this message translates to:
  /// **'Move it to {day}.'**
  String summaryMove(String day);

  /// No description provided for @summaryMoveIndoor.
  ///
  /// In en, this message translates to:
  /// **'Move it to {day}, indoors – rain is forecast.'**
  String summaryMoveIndoor(String day);

  /// No description provided for @summaryDropEasy.
  ///
  /// In en, this message translates to:
  /// **'Drop it – an easy session isn’t worth making up.'**
  String get summaryDropEasy;

  /// No description provided for @summaryDropNoDay.
  ///
  /// In en, this message translates to:
  /// **'Drop it – no day fits in the next {days} days.'**
  String summaryDropNoDay(int days);

  /// No description provided for @tagIndoor.
  ///
  /// In en, this message translates to:
  /// **'indoor'**
  String get tagIndoor;

  /// No description provided for @tagEasier.
  ///
  /// In en, this message translates to:
  /// **'easier'**
  String get tagEasier;

  /// No description provided for @tagRecovery.
  ///
  /// In en, this message translates to:
  /// **'recovery'**
  String get tagRecovery;

  /// No description provided for @summaryMoveEasier.
  ///
  /// In en, this message translates to:
  /// **'Move it to {day}, a bit easier – it sits next to a hard day.'**
  String summaryMoveEasier(String day);

  /// No description provided for @briefRestDayToday.
  ///
  /// In en, this message translates to:
  /// **'Today is a planned rest day.'**
  String get briefRestDayToday;

  /// No description provided for @briefAwayToday.
  ///
  /// In en, this message translates to:
  /// **'Entered for today: {kind}, no training.'**
  String briefAwayToday(String kind);

  /// No description provided for @briefAwayTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Entered for tomorrow: {kind}, no training.'**
  String briefAwayTomorrow(String kind);

  /// No description provided for @briefRestDayTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow is a planned rest day.'**
  String get briefRestDayTomorrow;

  /// No description provided for @briefBackFrom.
  ///
  /// In en, this message translates to:
  /// **'First week after {kind}: keep it easy and short.'**
  String briefBackFrom(String kind);

  /// No description provided for @restDayPlannedNote.
  ///
  /// In en, this message translates to:
  /// **'Recovery is part of your plan.'**
  String get restDayPlannedNote;

  /// No description provided for @restDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDayTitle;

  /// No description provided for @importActivityFile.
  ///
  /// In en, this message translates to:
  /// **'Import activity file'**
  String get importActivityFile;

  /// No description provided for @activityFileImportHint.
  ///
  /// In en, this message translates to:
  /// **'FIT, GPX or TCX files (also zipped, as Garmin Connect exports them) from a bike computer, Zwift, Strava or another app. You can also share a file to Fjelia from the Files app or the share sheet.'**
  String get activityFileImportHint;

  /// No description provided for @chooseActivityFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose files'**
  String get chooseActivityFiles;

  /// No description provided for @chooseOtherFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose other files'**
  String get chooseOtherFiles;

  /// No description provided for @activityFileUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Not a readable activity file'**
  String get activityFileUnreadable;

  /// No description provided for @activityFileAlreadyImported.
  ///
  /// In en, this message translates to:
  /// **'Already imported'**
  String get activityFileAlreadyImported;

  /// No description provided for @activityFileAlreadyFrom.
  ///
  /// In en, this message translates to:
  /// **'Already in Fjelia from {source}'**
  String activityFileAlreadyFrom(String source);

  /// No description provided for @importActivities.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Import {count} activity} other{Import {count} activities}}'**
  String importActivities(int count);

  /// No description provided for @activitiesImported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} activity imported.} other{{count} activities imported.}}'**
  String activitiesImported(int count);

  /// No description provided for @activityFileSource.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get activityFileSource;

  /// No description provided for @dfaAlpha1Title.
  ///
  /// In en, this message translates to:
  /// **'Aerobic threshold (DFA α1)'**
  String get dfaAlpha1Title;

  /// No description provided for @dfaHrvt1.
  ///
  /// In en, this message translates to:
  /// **'Aerobic threshold (HRVT1)'**
  String get dfaHrvt1;

  /// No description provided for @dfaHrvt2.
  ///
  /// In en, this message translates to:
  /// **'Anaerobic threshold (HRVT2)'**
  String get dfaHrvt2;

  /// No description provided for @dfaEasyShare.
  ///
  /// In en, this message translates to:
  /// **'{percent} % of the session below your aerobic threshold (α1 ≥ 0.75).'**
  String dfaEasyShare(String percent);

  /// No description provided for @dfaNoThreshold.
  ///
  /// In en, this message translates to:
  /// **'The session didn\'t cross a threshold clearly. A ramp, or a session that builds from easy to hard, gives an estimate.'**
  String get dfaNoThreshold;

  /// No description provided for @dfaNoProgression.
  ///
  /// In en, this message translates to:
  /// **'No threshold estimate: not a progression. Thresholds come only from sessions that build from easy to hard, e.g. 10 min warm-up, then a little faster every 3 min.'**
  String get dfaNoProgression;

  /// No description provided for @dfaBeats.
  ///
  /// In en, this message translates to:
  /// **'{beats} beats · {artifacts} % artifacts'**
  String dfaBeats(int beats, String artifacts);

  /// No description provided for @dfaArtifactsHigh.
  ///
  /// In en, this message translates to:
  /// **'Many artifacts: check that the chest strap sits firmly and the electrodes are moist.'**
  String get dfaArtifactsHigh;

  /// No description provided for @dfaExplainer.
  ///
  /// In en, this message translates to:
  /// **'From the beat-to-beat data of a chest strap. α1 near 1 is easy, 0.75 marks the aerobic threshold, 0.5 the anaerobic one. An estimate, not a lab test.'**
  String get dfaExplainer;

  /// No description provided for @thresholdOrderNote.
  ///
  /// In en, this message translates to:
  /// **'Fjelia works out LT1 and LT2 from your training by itself and compares every source: first your training and the app\'s own tests, then your watch, then DFA α1 over several sessions, then the Polar profile and formulas. Nothing changes until you apply it.'**
  String get thresholdOrderNote;

  /// No description provided for @thresholdInUse.
  ///
  /// In en, this message translates to:
  /// **'In use: {value}'**
  String thresholdInUse(String value);

  /// No description provided for @thresholdProposal.
  ///
  /// In en, this message translates to:
  /// **'Suggested: {value} from {source}'**
  String thresholdProposal(String value, String source);

  /// No description provided for @keepCurrent.
  ///
  /// In en, this message translates to:
  /// **'Keep current'**
  String get keepCurrent;

  /// No description provided for @lt2Cycling.
  ///
  /// In en, this message translates to:
  /// **'LT2 · Cycling'**
  String get lt2Cycling;

  /// No description provided for @thresholdSourceTt.
  ///
  /// In en, this message translates to:
  /// **'30-minute time trial'**
  String get thresholdSourceTt;

  /// No description provided for @thresholdSourceDrift.
  ///
  /// In en, this message translates to:
  /// **'HR drift test'**
  String get thresholdSourceDrift;

  /// No description provided for @thresholdSourceDfaRamp.
  ///
  /// In en, this message translates to:
  /// **'DFA α1 ramp test'**
  String get thresholdSourceDfaRamp;

  /// No description provided for @rampTestsSetting.
  ///
  /// In en, this message translates to:
  /// **'Ramp test in the plan'**
  String get rampTestsSetting;

  /// No description provided for @rampTestsSettingHint.
  ///
  /// In en, this message translates to:
  /// **'About every 4 weeks, at the end of a recovery week: thresholds from DFA α1. Only with a chest strap.'**
  String get rampTestsSettingHint;

  /// No description provided for @thresholdSourceDfa.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{DFA α1, {count} session} other{DFA α1, {count} sessions}}'**
  String thresholdSourceDfa(int count);

  /// No description provided for @thresholdSourceEftp.
  ///
  /// In en, this message translates to:
  /// **'eFTP from rides'**
  String get thresholdSourceEftp;

  /// No description provided for @thresholdSourcePolarProfile.
  ///
  /// In en, this message translates to:
  /// **'Polar profile'**
  String get thresholdSourcePolarProfile;

  /// No description provided for @thresholdFormulaLt2.
  ///
  /// In en, this message translates to:
  /// **'LT2 − 30 bpm'**
  String get thresholdFormulaLt2;

  /// No description provided for @thresholdFormulaMaxHr.
  ///
  /// In en, this message translates to:
  /// **'77 % of max HR'**
  String get thresholdFormulaMaxHr;

  /// No description provided for @thresholdStale.
  ///
  /// In en, this message translates to:
  /// **'older than 6 months'**
  String get thresholdStale;

  /// No description provided for @thresholdsCoachLocked.
  ///
  /// In en, this message translates to:
  /// **'Your coach manages your thresholds, so they can\'t be changed here.'**
  String get thresholdsCoachLocked;

  /// No description provided for @mediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos & videos'**
  String get mediaTitle;

  /// No description provided for @mediaAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get mediaAdd;

  /// No description provided for @mediaFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Choose from library'**
  String get mediaFromLibrary;

  /// No description provided for @mediaTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get mediaTakePhoto;

  /// No description provided for @mediaRecordVideo.
  ///
  /// In en, this message translates to:
  /// **'Record video'**
  String get mediaRecordVideo;

  /// No description provided for @mediaAdding.
  ///
  /// In en, this message translates to:
  /// **'Adding {done} of {total}…'**
  String mediaAdding(int done, int total);

  /// No description provided for @mediaMoveEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get mediaMoveEarlier;

  /// No description provided for @mediaMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get mediaMoveLater;

  /// No description provided for @mediaDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete from Fjelia?'**
  String get mediaDeleteTitle;

  /// No description provided for @mediaDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes the photo or video from Fjelia. The original in your photo library stays.'**
  String get mediaDeleteMessage;

  /// No description provided for @mediaAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Some files couldn\'t be added.'**
  String get mediaAddFailed;

  /// No description provided for @mediaHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to view, hold to move or delete.'**
  String get mediaHint;

  /// No description provided for @mediaShareCard.
  ///
  /// In en, this message translates to:
  /// **'Share as card'**
  String get mediaShareCard;

  /// No description provided for @mediaShareCardHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the panel or the route to move them. Pinch and drag the photo to frame it; double-tap resets it.'**
  String get mediaShareCardHint;

  /// No description provided for @shareGymPhoto.
  ///
  /// In en, this message translates to:
  /// **'Gym photo'**
  String get shareGymPhoto;

  /// No description provided for @shareWithoutPhoto.
  ///
  /// In en, this message translates to:
  /// **'Without photo'**
  String get shareWithoutPhoto;

  /// No description provided for @shareStyleGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get shareStyleGlass;

  /// No description provided for @shareStylePoster.
  ///
  /// In en, this message translates to:
  /// **'Poster'**
  String get shareStylePoster;

  /// No description provided for @shareStyleMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get shareStyleMinimal;

  /// No description provided for @shareStyleNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon'**
  String get shareStyleNeon;

  /// No description provided for @shareStyleSticker.
  ///
  /// In en, this message translates to:
  /// **'Sticker'**
  String get shareStyleSticker;

  /// No description provided for @shareStyleReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get shareStyleReceipt;

  /// No description provided for @shareStyleKpop.
  ///
  /// In en, this message translates to:
  /// **'K-Pop'**
  String get shareStyleKpop;

  /// No description provided for @shareStylePixel.
  ///
  /// In en, this message translates to:
  /// **'Pixel'**
  String get shareStylePixel;

  /// No description provided for @shareStyleRobot.
  ///
  /// In en, this message translates to:
  /// **'Robot'**
  String get shareStyleRobot;

  /// No description provided for @shareStyleScifi.
  ///
  /// In en, this message translates to:
  /// **'Sci-Fi'**
  String get shareStyleScifi;

  /// No description provided for @shareStyleCard.
  ///
  /// In en, this message translates to:
  /// **'Trading card'**
  String get shareStyleCard;

  /// No description provided for @shareStyleComic.
  ///
  /// In en, this message translates to:
  /// **'Comic'**
  String get shareStyleComic;

  /// No description provided for @shareStyleOutdoor.
  ///
  /// In en, this message translates to:
  /// **'Outdoor'**
  String get shareStyleOutdoor;

  /// No description provided for @shareStyleHolo.
  ///
  /// In en, this message translates to:
  /// **'Holo card'**
  String get shareStyleHolo;

  /// No description provided for @shareStyleHoloFull.
  ///
  /// In en, this message translates to:
  /// **'Full-art card'**
  String get shareStyleHoloFull;

  /// No description provided for @nowcastRainSoon.
  ///
  /// In en, this message translates to:
  /// **'Rain in about {minutes} min'**
  String nowcastRainSoon(int minutes);

  /// No description provided for @nowcastRainingStops.
  ///
  /// In en, this message translates to:
  /// **'Raining now · dry in about {minutes} min'**
  String nowcastRainingStops(int minutes);

  /// No description provided for @nowcastRainingOn.
  ///
  /// In en, this message translates to:
  /// **'Raining now, for at least {minutes} min'**
  String nowcastRainingOn(int minutes);

  /// No description provided for @nowcastDry.
  ///
  /// In en, this message translates to:
  /// **'Dry for the next {minutes} min'**
  String nowcastDry(int minutes);

  /// No description provided for @sunAndMoon.
  ///
  /// In en, this message translates to:
  /// **'Sun & moon'**
  String get sunAndMoon;

  /// No description provided for @moonNew.
  ///
  /// In en, this message translates to:
  /// **'New moon'**
  String get moonNew;

  /// No description provided for @moonWaxingCrescent.
  ///
  /// In en, this message translates to:
  /// **'Waxing crescent'**
  String get moonWaxingCrescent;

  /// No description provided for @moonFirstQuarter.
  ///
  /// In en, this message translates to:
  /// **'First quarter'**
  String get moonFirstQuarter;

  /// No description provided for @moonWaxingGibbous.
  ///
  /// In en, this message translates to:
  /// **'Waxing gibbous'**
  String get moonWaxingGibbous;

  /// No description provided for @moonFull.
  ///
  /// In en, this message translates to:
  /// **'Full moon'**
  String get moonFull;

  /// No description provided for @moonWaningGibbous.
  ///
  /// In en, this message translates to:
  /// **'Waning gibbous'**
  String get moonWaningGibbous;

  /// No description provided for @moonLastQuarter.
  ///
  /// In en, this message translates to:
  /// **'Last quarter'**
  String get moonLastQuarter;

  /// No description provided for @moonWaningCrescent.
  ///
  /// In en, this message translates to:
  /// **'Waning crescent'**
  String get moonWaningCrescent;

  /// No description provided for @moonLit.
  ///
  /// In en, this message translates to:
  /// **'{percent} % lit'**
  String moonLit(int percent);

  /// No description provided for @daylightLength.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min daylight'**
  String daylightLength(int hours, int minutes);

  /// No description provided for @h10Battery.
  ///
  /// In en, this message translates to:
  /// **'Battery {level} %'**
  String h10Battery(int level);

  /// No description provided for @h10BatteryUnknown.
  ///
  /// In en, this message translates to:
  /// **'Battery not read yet'**
  String get h10BatteryUnknown;

  /// No description provided for @h10BatteryChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked {date}'**
  String h10BatteryChecked(String date);

  /// No description provided for @h10BatteryLowHint.
  ///
  /// In en, this message translates to:
  /// **'Low: replace the CR2025 coin cell soon.'**
  String get h10BatteryLowHint;

  /// No description provided for @h10BatteryCheck.
  ///
  /// In en, this message translates to:
  /// **'Check battery'**
  String get h10BatteryCheck;

  /// No description provided for @h10BatteryUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The H10 didn\'t answer. Put it on (or wet the contacts) and try again.'**
  String get h10BatteryUnreachable;

  /// No description provided for @shareRaceCalendar.
  ///
  /// In en, this message translates to:
  /// **'Share race calendar'**
  String get shareRaceCalendar;

  /// No description provided for @raceSeasonTitle.
  ///
  /// In en, this message translates to:
  /// **'My race season'**
  String get raceSeasonTitle;

  /// No description provided for @raceShareStylePoster.
  ///
  /// In en, this message translates to:
  /// **'Poster'**
  String get raceShareStylePoster;

  /// No description provided for @raceShareStyleTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get raceShareStyleTickets;

  /// No description provided for @raceShareStyleTimeline.
  ///
  /// In en, this message translates to:
  /// **'Neon timeline'**
  String get raceShareStyleTimeline;

  /// No description provided for @raceShareStyleMagazine.
  ///
  /// In en, this message translates to:
  /// **'Magazine'**
  String get raceShareStyleMagazine;

  /// No description provided for @raceShareShowTarget.
  ///
  /// In en, this message translates to:
  /// **'Show target times'**
  String get raceShareShowTarget;

  /// No description provided for @bpOptimal.
  ///
  /// In en, this message translates to:
  /// **'OPTIMAL'**
  String get bpOptimal;

  /// No description provided for @bpHighNormal.
  ///
  /// In en, this message translates to:
  /// **'HIGH NORMAL'**
  String get bpHighNormal;

  /// No description provided for @bpLow.
  ///
  /// In en, this message translates to:
  /// **'LOW'**
  String get bpLow;

  /// No description provided for @bpLowHint.
  ///
  /// In en, this message translates to:
  /// **'Low blood pressure: only a concern if you feel dizzy or light-headed.'**
  String get bpLowHint;

  /// No description provided for @waistCircumference.
  ///
  /// In en, this message translates to:
  /// **'Waist circumference'**
  String get waistCircumference;

  /// No description provided for @hipOptional.
  ///
  /// In en, this message translates to:
  /// **'Hip (optional)'**
  String get hipOptional;

  /// No description provided for @waistToHeightRatio.
  ///
  /// In en, this message translates to:
  /// **'Waist-to-height ratio'**
  String get waistToHeightRatio;

  /// No description provided for @waistToHipRatio.
  ///
  /// In en, this message translates to:
  /// **'Waist-to-hip ratio'**
  String get waistToHipRatio;

  /// No description provided for @waistRiskLow.
  ///
  /// In en, this message translates to:
  /// **'Very slim'**
  String get waistRiskLow;

  /// No description provided for @waistRiskHealthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy'**
  String get waistRiskHealthy;

  /// No description provided for @waistRiskIncreased.
  ///
  /// In en, this message translates to:
  /// **'Increased risk'**
  String get waistRiskIncreased;

  /// No description provided for @waistRiskHigh.
  ///
  /// In en, this message translates to:
  /// **'High risk'**
  String get waistRiskHigh;

  /// No description provided for @waistHowToMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measure in the morning, standing, after breathing out: waist midway between the lowest rib and the top of the hip bone, hip at the widest point.'**
  String get waistHowToMeasure;

  /// No description provided for @waistNeedsHeight.
  ///
  /// In en, this message translates to:
  /// **'Add your height in Settings → Profile.'**
  String get waistNeedsHeight;

  /// No description provided for @waistNeedsHip.
  ///
  /// In en, this message translates to:
  /// **'Measure your hip once for the WHR.'**
  String get waistNeedsHip;

  /// No description provided for @waistSyncsProfile.
  ///
  /// In en, this message translates to:
  /// **'The newest measurement is also your waist in Settings.'**
  String get waistSyncsProfile;

  /// No description provided for @waistChange30d.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get waistChange30d;

  /// No description provided for @waistChange90d.
  ///
  /// In en, this message translates to:
  /// **'90 days'**
  String get waistChange90d;

  /// No description provided for @waistChange1y.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get waistChange1y;

  /// No description provided for @waistDeleteText.
  ///
  /// In en, this message translates to:
  /// **'This removes the selected waist measurement.'**
  String get waistDeleteText;

  /// No description provided for @waistAndHip.
  ///
  /// In en, this message translates to:
  /// **'{waist} cm · hip {hip} cm'**
  String waistAndHip(String waist, String hip);

  /// No description provided for @hipValue.
  ///
  /// In en, this message translates to:
  /// **'Hip {hip} cm'**
  String hipValue(String hip);

  /// No description provided for @whtrTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Keep your waist under half your height.'**
  String get whtrTargetHint;

  /// No description provided for @noWaistYet.
  ///
  /// In en, this message translates to:
  /// **'No waist measured yet.'**
  String get noWaistYet;

  /// No description provided for @enterValidWaist.
  ///
  /// In en, this message translates to:
  /// **'Enter a waist and hip between 20 and 300 cm.'**
  String get enterValidWaist;

  /// No description provided for @waistFromProfile.
  ///
  /// In en, this message translates to:
  /// **'From your profile, not dated'**
  String get waistFromProfile;

  /// No description provided for @phaseBase.
  ///
  /// In en, this message translates to:
  /// **'BASE'**
  String get phaseBase;

  /// No description provided for @phaseBuild.
  ///
  /// In en, this message translates to:
  /// **'BUILD'**
  String get phaseBuild;

  /// No description provided for @phasePeak.
  ///
  /// In en, this message translates to:
  /// **'PEAK'**
  String get phasePeak;

  /// No description provided for @phaseTaper.
  ///
  /// In en, this message translates to:
  /// **'TAPER'**
  String get phaseTaper;

  /// No description provided for @phaseRecovery.
  ///
  /// In en, this message translates to:
  /// **'RECOVERY'**
  String get phaseRecovery;

  /// No description provided for @phaseRace.
  ///
  /// In en, this message translates to:
  /// **'RACE'**
  String get phaseRace;

  /// No description provided for @sessionTypeKey.
  ///
  /// In en, this message translates to:
  /// **'KEY'**
  String get sessionTypeKey;

  /// No description provided for @sessionTypeLong.
  ///
  /// In en, this message translates to:
  /// **'LONG'**
  String get sessionTypeLong;

  /// No description provided for @sessionTypeRecovery.
  ///
  /// In en, this message translates to:
  /// **'RECOVERY'**
  String get sessionTypeRecovery;

  /// No description provided for @sessionTypeAssessment.
  ///
  /// In en, this message translates to:
  /// **'TEST'**
  String get sessionTypeAssessment;

  /// No description provided for @sessionTypeEndurance.
  ///
  /// In en, this message translates to:
  /// **'ENDURANCE'**
  String get sessionTypeEndurance;

  /// No description provided for @sessionTypeStrength.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH'**
  String get sessionTypeStrength;

  /// No description provided for @sessionTypeYoga.
  ///
  /// In en, this message translates to:
  /// **'YOGA'**
  String get sessionTypeYoga;

  /// No description provided for @sessionStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get sessionStatusCompleted;

  /// No description provided for @sessionStatusAdapted.
  ///
  /// In en, this message translates to:
  /// **'ADAPTED'**
  String get sessionStatusAdapted;

  /// No description provided for @stepWarmUp.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get stepWarmUp;

  /// No description provided for @stepCoolDown.
  ///
  /// In en, this message translates to:
  /// **'Cool-down'**
  String get stepCoolDown;

  /// No description provided for @stepRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get stepRecovery;

  /// No description provided for @stepRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get stepRest;

  /// No description provided for @stepInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get stepInterval;

  /// No description provided for @stepWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get stepWorkout;

  /// No description provided for @stepRepeat.
  ///
  /// In en, this message translates to:
  /// **'{n}× repeat'**
  String stepRepeat(int n);

  /// No description provided for @stepOpenEnded.
  ///
  /// In en, this message translates to:
  /// **'Open-ended'**
  String get stepOpenEnded;

  /// No description provided for @stepSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n} sec'**
  String stepSeconds(int n);

  /// No description provided for @objectiveOptionalVariety.
  ///
  /// In en, this message translates to:
  /// **'Optional variety you chose in the settings'**
  String get objectiveOptionalVariety;

  /// No description provided for @objectiveStrengthSupport.
  ///
  /// In en, this message translates to:
  /// **'Strength to support your training'**
  String get objectiveStrengthSupport;

  /// No description provided for @objectiveRecoveryCore.
  ///
  /// In en, this message translates to:
  /// **'Core and stability in the recovery week'**
  String get objectiveRecoveryCore;

  /// No description provided for @objectiveIntervals.
  ///
  /// In en, this message translates to:
  /// **'Intervals for {goal}'**
  String objectiveIntervals(String goal);

  /// No description provided for @objectiveSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady quality {sport} for {goal}'**
  String objectiveSteady(String sport, String goal);

  /// No description provided for @objectiveEasyRecovery.
  ///
  /// In en, this message translates to:
  /// **'Easy {sport}: recovery around {goal}'**
  String objectiveEasyRecovery(String sport, String goal);

  /// No description provided for @objectiveEasyEndurance.
  ///
  /// In en, this message translates to:
  /// **'Easy endurance {sport} for {goal}'**
  String objectiveEasyEndurance(String sport, String goal);

  /// No description provided for @objectiveLong.
  ///
  /// In en, this message translates to:
  /// **'Long {sport} for {goal}'**
  String objectiveLong(String sport, String goal);

  /// No description provided for @unmetWeekMinutes.
  ///
  /// In en, this message translates to:
  /// **'The week holds {minutes} min, too little for a long {sport} for {goal}.'**
  String unmetWeekMinutes(int minutes, String sport, String goal);

  /// No description provided for @unmetWeekHours.
  ///
  /// In en, this message translates to:
  /// **'The week holds {hours} h, too little for {what}.'**
  String unmetWeekHours(String hours, String what);

  /// No description provided for @unmetTrainingDays.
  ///
  /// In en, this message translates to:
  /// **'Not enough training days for {what}.'**
  String unmetTrainingDays(String what);

  /// No description provided for @altMoveOneEvent.
  ///
  /// In en, this message translates to:
  /// **'Move one of the events'**
  String get altMoveOneEvent;

  /// No description provided for @altMarkOneCancelled.
  ///
  /// In en, this message translates to:
  /// **'Mark one as cancelled'**
  String get altMarkOneCancelled;

  /// No description provided for @altMakePriorityB.
  ///
  /// In en, this message translates to:
  /// **'Make {goal} priority B'**
  String altMakePriorityB(String goal);

  /// No description provided for @altSkipGoal.
  ///
  /// In en, this message translates to:
  /// **'Skip {goal}'**
  String altSkipGoal(String goal);

  /// No description provided for @altTreatAsTraining.
  ///
  /// In en, this message translates to:
  /// **'Treat {goal} as a training event'**
  String altTreatAsTraining(String goal);

  /// No description provided for @altControlledEffort.
  ///
  /// In en, this message translates to:
  /// **'Ride {goal} as a controlled effort'**
  String altControlledEffort(String goal);

  /// No description provided for @conflictSameDay.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} are on the same day. Only one can be raced.'**
  String conflictSameDay(String a, String b);

  /// No description provided for @conflictBothPriorityA.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} are both priority A, {gap} days apart. Recovery after the first and sharpening for the second need {more} more days than that.'**
  String conflictBothPriorityA(String a, String b, int gap, int more);

  /// No description provided for @conflictFlexibleOverlap.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} are {gap} days apart and overlap by {overlap} days. {skip} is marked flexible: dropping it would free the weeks before the other event.'**
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  );

  /// No description provided for @conflictRecoveryOverlap.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} are {gap} days apart: recovery after the first overlaps sharpening for the second by {overlap} days. The lower priority preparation is limited to protect the other.'**
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap);

  /// No description provided for @conflictTightSpacing.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} are {gap} days apart. Recovery and sharpening fit with {spare} days to spare, so any setback leaves no room.'**
  String conflictTightSpacing(String a, String b, int gap, int spare);

  /// No description provided for @seasonShortened.
  ///
  /// In en, this message translates to:
  /// **'In {n} of {of} weeks the weekly time cannot hold the full long sessions of every goal, so they are shortened together.'**
  String seasonShortened(int n, int of);

  /// No description provided for @seasonAlternating.
  ///
  /// In en, this message translates to:
  /// **'In {n} weeks the week cannot hold every long session; the sports take turns.'**
  String seasonAlternating(int n);

  /// No description provided for @seasonLongAway.
  ///
  /// In en, this message translates to:
  /// **'In {n} weeks a long session of over two and a half hours sits away from its usual day, because of your rest days and the other sessions.'**
  String seasonLongAway(int n);

  /// No description provided for @seasonMovedOntoEvent.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 session you moved sits on an event day or the rest day before it. The plan keeps it where you put it.} other{{n} sessions you moved sit on an event day or the rest day before it. The plan keeps them where you put them.}}'**
  String seasonMovedOntoEvent(int n);

  /// No description provided for @seasonNoRoom.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 session was left out because the workouts chosen for it ran longer than the time left in the week.} other{{n} sessions were left out because the workouts chosen for them ran longer than the time left in the week.}}'**
  String seasonNoRoom(int n);

  /// No description provided for @seasonMovedHardNearEvent.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hard session you moved sits in the easy days after an event. The plan keeps it where you put it.} other{{n} hard sessions you moved sit in the easy days after an event. The plan keeps them where you put them.}}'**
  String seasonMovedHardNearEvent(int n);

  /// No description provided for @seasonEventWeeks.
  ///
  /// In en, this message translates to:
  /// **'Event weeks count the event as training, so the rest of the week is lighter.'**
  String get seasonEventWeeks;

  /// No description provided for @seasonUnmet.
  ///
  /// In en, this message translates to:
  /// **'In {n} weeks the training days do not hold every protected session: {detail}'**
  String seasonUnmet(int n, String detail);

  /// No description provided for @seasonNoHistory.
  ///
  /// In en, this message translates to:
  /// **'There is no recent {sport} in your history, so the plan for the {priority} goal is provisional.'**
  String seasonNoHistory(String sport, String priority);

  /// No description provided for @zoneRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get zoneRecovery;

  /// No description provided for @workoutSentKeptInFjelia.
  ///
  /// In en, this message translates to:
  /// **'Sent to {provider}. Kept in Fjelia only: {items}.'**
  String workoutSentKeptInFjelia(String provider, String items);

  /// No description provided for @paceGuideRange.
  ///
  /// In en, this message translates to:
  /// **'Pace guide {low} to {high}'**
  String paceGuideRange(String low, String high);

  /// No description provided for @paceGuideFromGoal.
  ///
  /// In en, this message translates to:
  /// **', estimated from your goal'**
  String get paceGuideFromGoal;

  /// No description provided for @paceGuideGoalFlat.
  ///
  /// In en, this message translates to:
  /// **' · goal pace on the flat {pace}'**
  String paceGuideGoalFlat(String pace);

  /// No description provided for @paceGuideHeartRateDecides.
  ///
  /// In en, this message translates to:
  /// **'Heart rate decides.'**
  String get paceGuideHeartRateDecides;

  /// No description provided for @moveKeyRestDay.
  ///
  /// In en, this message translates to:
  /// **'rest day'**
  String get moveKeyRestDay;

  /// No description provided for @moveKeyEvent.
  ///
  /// In en, this message translates to:
  /// **'event'**
  String get moveKeyEvent;

  /// No description provided for @moveKeyEasyOnly.
  ///
  /// In en, this message translates to:
  /// **'easy only'**
  String get moveKeyEasyOnly;

  /// No description provided for @moveKeyHasSession.
  ///
  /// In en, this message translates to:
  /// **'has a session'**
  String get moveKeyHasSession;

  /// No description provided for @calendarCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get calendarCompleted;

  /// No description provided for @calendarPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get calendarPlanned;

  /// No description provided for @recentlyDeleted.
  ///
  /// In en, this message translates to:
  /// **'Recently deleted'**
  String get recentlyDeleted;

  /// No description provided for @recentlyDeletedExplain.
  ///
  /// In en, this message translates to:
  /// **'Deleted activities stay deleted, also when your devices sync again. Restore one to bring it back; its source then sends route and curves again where it still has them.'**
  String get recentlyDeletedExplain;

  /// No description provided for @noDeletedActivities.
  ///
  /// In en, this message translates to:
  /// **'No deleted activities.'**
  String get noDeletedActivities;

  /// No description provided for @activityDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String activityDeleted(String name);

  /// No description provided for @activityRestored.
  ///
  /// In en, this message translates to:
  /// **'{name} restored'**
  String activityRestored(String name);

  /// No description provided for @activityRestoredSummaryOnly.
  ///
  /// In en, this message translates to:
  /// **'{name} restored with its totals; its source no longer sends route and curves.'**
  String activityRestoredSummaryOnly(String name);

  /// No description provided for @deletedOn.
  ///
  /// In en, this message translates to:
  /// **'deleted {date}'**
  String deletedOn(String date);

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @coachWhyThisToday.
  ///
  /// In en, this message translates to:
  /// **'Why this workout today?'**
  String get coachWhyThisToday;

  /// No description provided for @coachHowDidItGo.
  ///
  /// In en, this message translates to:
  /// **'How did this session go?'**
  String get coachHowDidItGo;

  /// No description provided for @coachWhyRestDay.
  ///
  /// In en, this message translates to:
  /// **'Why is this a rest day?'**
  String get coachWhyRestDay;

  /// No description provided for @coachWhatInstead.
  ///
  /// In en, this message translates to:
  /// **'What should I do instead?'**
  String get coachWhatInstead;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get newChat;

  /// No description provided for @weekOfPlanned.
  ///
  /// In en, this message translates to:
  /// **'of {duration} planned'**
  String weekOfPlanned(String duration);

  /// No description provided for @weekDoneNothingPlanned.
  ///
  /// In en, this message translates to:
  /// **'completed · no workouts planned'**
  String get weekDoneNothingPlanned;

  /// No description provided for @sessionDropped.
  ///
  /// In en, this message translates to:
  /// **'{reason} · {duration} dropped'**
  String sessionDropped(String reason, String duration);

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importTitle;

  /// No description provided for @stravaArchive.
  ///
  /// In en, this message translates to:
  /// **'Strava archive'**
  String get stravaArchive;

  /// No description provided for @stravaArchiveZip.
  ///
  /// In en, this message translates to:
  /// **'Strava archive (ZIP)'**
  String get stravaArchiveZip;

  /// No description provided for @stravaArchiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your whole Strava history with routes and photos'**
  String get stravaArchiveSubtitle;

  /// No description provided for @stravaIntro.
  ///
  /// In en, this message translates to:
  /// **'Bring your whole Strava history to Fjelia: activities with route, heart rate and power, and their photos.'**
  String get stravaIntro;

  /// No description provided for @stravaHowTo.
  ///
  /// In en, this message translates to:
  /// **'On strava.com: Settings → My Account → Download or delete your account → Request your archive. Strava emails you a ZIP; choose it here as it is, without unpacking it.'**
  String get stravaHowTo;

  /// No description provided for @stravaChooseZip.
  ///
  /// In en, this message translates to:
  /// **'Choose ZIP'**
  String get stravaChooseZip;

  /// No description provided for @stravaReading.
  ///
  /// In en, this message translates to:
  /// **'Reading the archive…'**
  String get stravaReading;

  /// No description provided for @stravaNotArchive.
  ///
  /// In en, this message translates to:
  /// **'This ZIP is not a Strava account archive: activities.csv is missing.'**
  String get stravaNotArchive;

  /// No description provided for @stravaFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 activity found} other{{count} activities found}}'**
  String stravaFound(int count);

  /// No description provided for @stravaWithFiles.
  ///
  /// In en, this message translates to:
  /// **'{count} with a recording (route and curves)'**
  String stravaWithFiles(int count);

  /// No description provided for @stravaPhotos.
  ///
  /// In en, this message translates to:
  /// **'{photos} photos, {videos} videos'**
  String stravaPhotos(int photos, int videos);

  /// No description provided for @stravaAlready.
  ///
  /// In en, this message translates to:
  /// **'{count} duplicates, already in Fjelia or twice in Strava: only their missing photos are added'**
  String stravaAlready(int count);

  /// No description provided for @stravaDeletedSkip.
  ///
  /// In en, this message translates to:
  /// **'{count} deleted earlier, skipped'**
  String stravaDeletedSkip(int count);

  /// No description provided for @stravaNew.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String stravaNew(int count);

  /// No description provided for @stravaStorage.
  ///
  /// In en, this message translates to:
  /// **'about {mb} MB for photos and videos'**
  String stravaStorage(int mb);

  /// No description provided for @stravaPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Everything is read on this device. Nothing is uploaded, and no Strava login is needed.'**
  String get stravaPrivacy;

  /// No description provided for @stravaImportButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 activity} other{Import {count} activities}}'**
  String stravaImportButton(int count);

  /// No description provided for @stravaImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing Strava archive'**
  String get stravaImporting;

  /// No description provided for @stravaProgressActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities: {done} / {total}'**
  String stravaProgressActivities(String done, String total);

  /// No description provided for @stravaImportedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 activity imported} other{{count} activities imported}}'**
  String stravaImportedCount(int count);

  /// No description provided for @stravaProgressPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos: {count} imported'**
  String stravaProgressPhotos(int count);

  /// No description provided for @stravaProgressDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Duplicates: {count} skipped'**
  String stravaProgressDuplicates(int count);

  /// No description provided for @stravaProgressDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted earlier: {count} skipped'**
  String stravaProgressDeleted(int count);

  /// No description provided for @stravaProgressErrors.
  ///
  /// In en, this message translates to:
  /// **'Errors: {count}'**
  String stravaProgressErrors(int count);

  /// No description provided for @stravaKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'You can use the app meanwhile. Keep Fjelia open until the import is finished.'**
  String get stravaKeepOpen;

  /// No description provided for @stravaComplete.
  ///
  /// In en, this message translates to:
  /// **'Strava import complete'**
  String get stravaComplete;

  /// No description provided for @stravaPartial.
  ///
  /// In en, this message translates to:
  /// **'Strava import incomplete'**
  String get stravaPartial;

  /// No description provided for @stravaCancelled.
  ///
  /// In en, this message translates to:
  /// **'Strava import cancelled'**
  String get stravaCancelled;

  /// No description provided for @stravaShowErrors.
  ///
  /// In en, this message translates to:
  /// **'Show errors'**
  String get stravaShowErrors;

  /// No description provided for @stravaAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Importing the same archive again adds only what is still missing.'**
  String get stravaAgainHint;

  /// No description provided for @renameActivity.
  ///
  /// In en, this message translates to:
  /// **'Rename activity'**
  String get renameActivity;

  /// No description provided for @activityTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get activityTitleLabel;

  /// No description provided for @activityTitleKept.
  ///
  /// In en, this message translates to:
  /// **'Your title stays when the activity syncs again. It only changes in Fjelia, not on the platform it came from.'**
  String get activityTitleKept;

  /// No description provided for @originalTitle.
  ///
  /// In en, this message translates to:
  /// **'Original: {name}'**
  String originalTitle(String name);

  /// No description provided for @useOriginalTitle.
  ///
  /// In en, this message translates to:
  /// **'Use original title'**
  String get useOriginalTitle;

  /// No description provided for @loadOlderActivities.
  ///
  /// In en, this message translates to:
  /// **'Load older activities'**
  String get loadOlderActivities;

  /// No description provided for @noOlderActivities.
  ///
  /// In en, this message translates to:
  /// **'No older activities'**
  String get noOlderActivities;

  /// No description provided for @maxSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max speed'**
  String get maxSpeed;

  /// No description provided for @caloriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get caloriesLabel;

  /// No description provided for @activityDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get activityDescription;

  /// No description provided for @nightCurves.
  ///
  /// In en, this message translates to:
  /// **'Night curves'**
  String get nightCurves;

  /// No description provided for @noPhaseTimeline.
  ///
  /// In en, this message translates to:
  /// **'This watch does not provide when each sleep stage happened, only the totals above. These are the HRV and stress it measured through the night.'**
  String get noPhaseTimeline;

  /// No description provided for @stagesEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated by Fjelia from the HRV and stress your COROS watch measured overnight. The stage totals are COROS\'s own; when each stage happened is an approximation.'**
  String get stagesEstimated;

  /// No description provided for @nightCurvesBasis.
  ///
  /// In en, this message translates to:
  /// **'The HRV and stress measured overnight. The stage estimate above is built from them.'**
  String get nightCurvesBasis;

  /// No description provided for @swimShort.
  ///
  /// In en, this message translates to:
  /// **'Water is generally sufficient. No energy gels needed: a normal meal before and after covers this swim.'**
  String get swimShort;

  /// No description provided for @swimPoolLong.
  ///
  /// In en, this message translates to:
  /// **'Consider a carbohydrate-containing drink during longer breaks between sets, particularly if the session is intensive. Gels are not needed in the pool.'**
  String get swimPoolLong;

  /// No description provided for @swimOpenFeeds.
  ///
  /// In en, this message translates to:
  /// **'Plan carbohydrate and fluid intake around the available feeding opportunities (boat, kayak, shore). Avoid relying on nutrition you cannot reach safely during the swim.'**
  String get swimOpenFeeds;

  /// No description provided for @swimOpenUnsupported.
  ///
  /// In en, this message translates to:
  /// **'No feeds during an unsupported swim: fuel well beforehand, keep the swim within what that covers, and refuel right after.'**
  String get swimOpenUnsupported;

  /// No description provided for @swimOpenFeedsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Open water: set whether feeds are possible (supported or unsupported) under Edit strategy.'**
  String get swimOpenFeedsUnknown;

  /// No description provided for @swimFluidPool.
  ///
  /// In en, this message translates to:
  /// **'Hydration matters in the pool too: you sweat less in water than on land, but not nothing. Keep a labelled bottle on the deck and drink in set breaks.'**
  String get swimFluidPool;

  /// No description provided for @swimFluidOpen.
  ///
  /// In en, this message translates to:
  /// **'Air forecasts do not give the water temperature, and cold water dulls thirst: drink before the start, at every feed and right after.'**
  String get swimFluidOpen;

  /// No description provided for @swimBeforeAfter.
  ///
  /// In en, this message translates to:
  /// **'Before: a familiar carbohydrate meal 1–4 h ahead. After: about 1 g carbohydrate per kg with 20–25 g protein; if you weighed yourself, drink about 1.5 l per kg lost, with some sodium.'**
  String get swimBeforeAfter;

  /// No description provided for @swimNoDuration.
  ///
  /// In en, this message translates to:
  /// **'No planned duration: water at the pool edge is enough for most swims; add a carbohydrate drink only for swims over 90 minutes.'**
  String get swimNoDuration;

  /// No description provided for @swimCarryPool.
  ///
  /// In en, this message translates to:
  /// **'No gels. Bottle at the pool edge: {bottles} × {bottleMl} ml; {drinkCarbs} g carbohydrate comes from the drink mix.'**
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs);

  /// No description provided for @swimCarryOpen.
  ///
  /// In en, this message translates to:
  /// **'No gels while swimming. At feeds: {bottles} × {bottleMl} ml; {drinkCarbs} g carbohydrate comes from the drink mix.'**
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs);

  /// No description provided for @swimPerBreak.
  ///
  /// In en, this message translates to:
  /// **'Per 20 minutes, at a break or feed: about {carbs} g carbs and {fluid} ml.'**
  String swimPerBreak(String carbs, String fluid);

  /// No description provided for @feedsLabel.
  ///
  /// In en, this message translates to:
  /// **'Feeds (open water)'**
  String get feedsLabel;

  /// No description provided for @feedsSupported.
  ///
  /// In en, this message translates to:
  /// **'Supported (boat, kayak, shore)'**
  String get feedsSupported;

  /// No description provided for @feedsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Unsupported'**
  String get feedsUnsupported;

  /// No description provided for @feedsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not known'**
  String get feedsUnknown;

  /// No description provided for @ecgTitle.
  ///
  /// In en, this message translates to:
  /// **'ECG'**
  String get ecgTitle;

  /// No description provided for @ecgChooseDevice.
  ///
  /// In en, this message translates to:
  /// **'Choose Polar H10'**
  String get ecgChooseDevice;

  /// No description provided for @ecgStart.
  ///
  /// In en, this message translates to:
  /// **'Record ECG'**
  String get ecgStart;

  /// No description provided for @ecgStopSave.
  ///
  /// In en, this message translates to:
  /// **'Stop and save'**
  String get ecgStopSave;

  /// No description provided for @ecgImport.
  ///
  /// In en, this message translates to:
  /// **'Import ECG file'**
  String get ecgImport;

  /// No description provided for @ecgHistory.
  ///
  /// In en, this message translates to:
  /// **'ECG history'**
  String get ecgHistory;

  /// No description provided for @ecgWaveform.
  ///
  /// In en, this message translates to:
  /// **'Waveform'**
  String get ecgWaveform;

  /// No description provided for @ecgReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get ecgReport;

  /// No description provided for @ecgExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export waveform (CSV)'**
  String get ecgExportCsv;

  /// No description provided for @ecgExportMetadata.
  ///
  /// In en, this message translates to:
  /// **'Export ECG metadata'**
  String get ecgExportMetadata;

  /// No description provided for @ecgExportOriginal.
  ///
  /// In en, this message translates to:
  /// **'Share original file'**
  String get ecgExportOriginal;

  /// No description provided for @ecgRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording ECG'**
  String get ecgRecording;

  /// No description provided for @ecgRecordingDate.
  ///
  /// In en, this message translates to:
  /// **'Recording date and time'**
  String get ecgRecordingDate;

  /// No description provided for @ecgLinkedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Linked workout'**
  String get ecgLinkedWorkout;

  /// No description provided for @ecgIndependent.
  ///
  /// In en, this message translates to:
  /// **'No linked workout'**
  String get ecgIndependent;

  /// No description provided for @ecgNoRecordings.
  ///
  /// In en, this message translates to:
  /// **'No ECG recordings yet.'**
  String get ecgNoRecordings;

  /// No description provided for @ecgSamples.
  ///
  /// In en, this message translates to:
  /// **'{count} samples'**
  String ecgSamples(int count);

  /// No description provided for @ecgSignalGaps.
  ///
  /// In en, this message translates to:
  /// **'{count} signal gaps'**
  String ecgSignalGaps(int count);

  /// No description provided for @ecgDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete this recording and its original file?'**
  String get ecgDeleteConfirm;

  /// No description provided for @ecgDescription.
  ///
  /// In en, this message translates to:
  /// **'Record with Polar H10, import CSV waveforms or keep PDF reports.'**
  String get ecgDescription;

  /// No description provided for @ecgPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Stored on this device and included in your backups. Raw signals are not sent to FjeliaAI.'**
  String get ecgPrivacy;

  /// No description provided for @ecgLimitations.
  ///
  /// In en, this message translates to:
  /// **'For personal recording and review. ECG-derived HRV and signal quality are not validated here; no diagnosis or recovery score is calculated.'**
  String get ecgLimitations;

  /// No description provided for @ecgImportLimitations.
  ///
  /// In en, this message translates to:
  /// **'Garmin and Apple Watch PDF exports are reports. Waveforms require CSV columns time_seconds (or time_ms) and ecg_uv (or ecg_mv).'**
  String get ecgImportLimitations;

  /// No description provided for @ecgReportOnly.
  ///
  /// In en, this message translates to:
  /// **'Report only. No raw waveform samples are available. Share the original file to view the report.'**
  String get ecgReportOnly;

  /// No description provided for @indoorTitle.
  ///
  /// In en, this message translates to:
  /// **'Indoor Training'**
  String get indoorTitle;

  /// No description provided for @indoorEquipment.
  ///
  /// In en, this message translates to:
  /// **'Fitness equipment'**
  String get indoorEquipment;

  /// No description provided for @indoorChooseEquipment.
  ///
  /// In en, this message translates to:
  /// **'Choose equipment'**
  String get indoorChooseEquipment;

  /// No description provided for @indoorChooseHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Choose heart-rate sensor'**
  String get indoorChooseHeartRate;

  /// No description provided for @indoorStart.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get indoorStart;

  /// No description provided for @indoorPause.
  ///
  /// In en, this message translates to:
  /// **'Pause recording'**
  String get indoorPause;

  /// No description provided for @indoorFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish and save'**
  String get indoorFinish;

  /// No description provided for @indoorSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to activity history'**
  String get indoorSaved;

  /// No description provided for @indoorExportFit.
  ///
  /// In en, this message translates to:
  /// **'Share FIT activity'**
  String get indoorExportFit;

  /// No description provided for @indoorUnfinished.
  ///
  /// In en, this message translates to:
  /// **'Unfinished recordings'**
  String get indoorUnfinished;

  /// No description provided for @indoorReviewResume.
  ///
  /// In en, this message translates to:
  /// **'Review or resume'**
  String get indoorReviewResume;

  /// No description provided for @indoorDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard recording'**
  String get indoorDiscard;

  /// No description provided for @indoorDiscardConfirm.
  ///
  /// In en, this message translates to:
  /// **'Permanently discard this unfinished recording?'**
  String get indoorDiscardConfirm;

  /// No description provided for @indoorExternalHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Use external heart-rate sensor'**
  String get indoorExternalHeartRate;

  /// No description provided for @indoorEquipmentHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Off: use heart rate from the equipment'**
  String get indoorEquipmentHeartRate;

  /// No description provided for @indoorCurrentInterval.
  ///
  /// In en, this message translates to:
  /// **'Current interval'**
  String get indoorCurrentInterval;

  /// No description provided for @indoorNextInterval.
  ///
  /// In en, this message translates to:
  /// **'Next interval'**
  String get indoorNextInterval;

  /// No description provided for @indoorPlanComplete.
  ///
  /// In en, this message translates to:
  /// **'Planned intervals complete'**
  String get indoorPlanComplete;

  /// No description provided for @indoorAuthorizeControl.
  ///
  /// In en, this message translates to:
  /// **'Allow equipment control'**
  String get indoorAuthorizeControl;

  /// No description provided for @indoorManualOverride.
  ///
  /// In en, this message translates to:
  /// **'Use manual control'**
  String get indoorManualOverride;

  /// No description provided for @indoorAutoPower.
  ///
  /// In en, this message translates to:
  /// **'Follow interval power automatically'**
  String get indoorAutoPower;

  /// No description provided for @indoorApplyTarget.
  ///
  /// In en, this message translates to:
  /// **'Apply target'**
  String get indoorApplyTarget;

  /// No description provided for @indoorDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect Bluetooth FTMS equipment and record an indoor workout.'**
  String get indoorDescription;

  /// No description provided for @indoorKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Recording continues when you switch apps or lock the screen. Pause stops recording metrics; use the equipment controls to pause the machine.'**
  String get indoorKeepOpen;

  /// No description provided for @indoorFitHint.
  ///
  /// In en, this message translates to:
  /// **'Save the FIT file or open it in a compatible training app using the share sheet.'**
  String get indoorFitHint;

  /// No description provided for @indoorNoEquipment.
  ///
  /// In en, this message translates to:
  /// **'No FTMS equipment found. Wake the machine and enable its Bluetooth connection.'**
  String get indoorNoEquipment;

  /// No description provided for @indoorControlPrompt.
  ///
  /// In en, this message translates to:
  /// **'Allow Fjelia to change targets for this session? Stay near the machine controls. You can switch to manual control at any time.'**
  String get indoorControlPrompt;

  /// No description provided for @indoorTreadmillSafety.
  ///
  /// In en, this message translates to:
  /// **'Attach the safety key and stay near the controls. Confirm only small changes, up to 0.5 km/h or 1% incline. Use the machine controls for larger changes.'**
  String get indoorTreadmillSafety;

  /// No description provided for @recordingTime.
  ///
  /// In en, this message translates to:
  /// **'Recording time'**
  String get recordingTime;

  /// No description provided for @recordingSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get recordingSpeed;

  /// No description provided for @recordingPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get recordingPower;

  /// No description provided for @recordingCadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence / stroke rate'**
  String get recordingCadence;

  /// No description provided for @recordingIncline.
  ///
  /// In en, this message translates to:
  /// **'Incline'**
  String get recordingIncline;

  /// No description provided for @recordingResistance.
  ///
  /// In en, this message translates to:
  /// **'Resistance'**
  String get recordingResistance;

  /// No description provided for @recordingSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get recordingSource;

  /// No description provided for @recordingNext.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get recordingNext;

  /// No description provided for @recordingConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get recordingConnecting;

  /// No description provided for @recordingReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting'**
  String get recordingReconnecting;

  /// No description provided for @recordingInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Interrupted'**
  String get recordingInterrupted;

  /// No description provided for @recordingPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get recordingPaused;

  /// No description provided for @indoorMatrixReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Matrix treadmill recording only. Use the console for speed and incline; remote control has not been verified for this model.'**
  String get indoorMatrixReadOnly;

  /// No description provided for @ecgCoverage.
  ///
  /// In en, this message translates to:
  /// **'{value}% sample coverage'**
  String ecgCoverage(String value);

  /// No description provided for @recordingBeforeRestore.
  ///
  /// In en, this message translates to:
  /// **'Finish the device recording before restoring a backup.'**
  String get recordingBeforeRestore;

  /// No description provided for @gymTitle.
  ///
  /// In en, this message translates to:
  /// **'Gym treadmills'**
  String get gymTitle;

  /// No description provided for @gymDescription.
  ///
  /// In en, this message translates to:
  /// **'Record with your phone, import xID workouts, or scan the console summary.'**
  String get gymDescription;

  /// No description provided for @gymDirectConnection.
  ///
  /// In en, this message translates to:
  /// **'Direct connection'**
  String get gymDirectConnection;

  /// No description provided for @gymConsoleSupport.
  ///
  /// In en, this message translates to:
  /// **'Connection options depend on the console. An older Matrix console may support xID instead of live Bluetooth data.'**
  String get gymConsoleSupport;

  /// No description provided for @gymFindEquipment.
  ///
  /// In en, this message translates to:
  /// **'Find gym equipment'**
  String get gymFindEquipment;

  /// No description provided for @gymLiveAvailable.
  ///
  /// In en, this message translates to:
  /// **'This console can send workout data directly to Fjelia.'**
  String get gymLiveAvailable;

  /// No description provided for @gymLiveUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No supported live workout data found. Import xID workouts or save a console summary.'**
  String get gymLiveUnavailable;

  /// No description provided for @gymSpeedOnly.
  ///
  /// In en, this message translates to:
  /// **'Speed and cadence are available. This connection does not provide incline or remote control.'**
  String get gymSpeedOnly;

  /// No description provided for @gymUseMachine.
  ///
  /// In en, this message translates to:
  /// **'Use this machine'**
  String get gymUseMachine;

  /// No description provided for @gymConnectionReport.
  ///
  /// In en, this message translates to:
  /// **'Connection report'**
  String get gymConnectionReport;

  /// No description provided for @gymShareReport.
  ///
  /// In en, this message translates to:
  /// **'Share connection report'**
  String get gymShareReport;

  /// No description provided for @gymXid.
  ///
  /// In en, this message translates to:
  /// **'Matrix xID'**
  String get gymXid;

  /// No description provided for @gymXidDescription.
  ///
  /// In en, this message translates to:
  /// **'Import treadmill workouts saved by your gym’s xID network.'**
  String get gymXidDescription;

  /// No description provided for @gymPortal.
  ///
  /// In en, this message translates to:
  /// **'Gym Netpulse portal'**
  String get gymPortal;

  /// No description provided for @gymPortalHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the Netpulse portal address provided by your gym.'**
  String get gymPortalHelp;

  /// No description provided for @gymPasscode.
  ///
  /// In en, this message translates to:
  /// **'xID passcode'**
  String get gymPasscode;

  /// No description provided for @gymSessionHelp.
  ///
  /// In en, this message translates to:
  /// **'Your session is stored securely. Your passcode is not saved.'**
  String get gymSessionHelp;

  /// No description provided for @gymAutoSync.
  ///
  /// In en, this message translates to:
  /// **'Sync xID workouts automatically'**
  String get gymAutoSync;

  /// No description provided for @gymLastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String gymLastDays(int days);

  /// No description provided for @gymLoadWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Load workouts'**
  String get gymLoadWorkouts;

  /// No description provided for @gymNoWorkouts.
  ///
  /// In en, this message translates to:
  /// **'No treadmill workouts found for this period.'**
  String get gymNoWorkouts;

  /// No description provided for @gymSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count} unreadable workouts skipped.'**
  String gymSkipped(int count);

  /// No description provided for @gymImported.
  ///
  /// In en, this message translates to:
  /// **'{count} workouts imported; {duplicates} duplicates skipped.'**
  String gymImported(int count, int duplicates);

  /// No description provided for @gymSummary.
  ///
  /// In en, this message translates to:
  /// **'Treadmill summary'**
  String get gymSummary;

  /// No description provided for @gymSummaryDescription.
  ///
  /// In en, this message translates to:
  /// **'Photograph the final console screen, then review the values before saving.'**
  String get gymSummaryDescription;

  /// No description provided for @gymTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get gymTakePhoto;

  /// No description provided for @gymChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get gymChoosePhoto;

  /// No description provided for @gymReview.
  ///
  /// In en, this message translates to:
  /// **'Check the units, start time and values. Photos are read on your phone. Only the workout summary is saved.'**
  String get gymReview;

  /// No description provided for @gymStartTime.
  ///
  /// In en, this message translates to:
  /// **'Workout start'**
  String get gymStartTime;

  /// No description provided for @gymDurationHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter mm:ss or hh:mm:ss, for example 30:00.'**
  String get gymDurationHelp;

  /// No description provided for @gymDistanceUnit.
  ///
  /// In en, this message translates to:
  /// **'Distance unit'**
  String get gymDistanceUnit;

  /// No description provided for @gymCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get gymCalories;

  /// No description provided for @manualRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Record activity'**
  String get manualRecordTitle;

  /// No description provided for @manualRecordDescription.
  ///
  /// In en, this message translates to:
  /// **'Record an activity with optional GPS, ECG and heart rate. Recording continues when you switch apps or lock the screen, until you press Pause or Stop.'**
  String get manualRecordDescription;

  /// No description provided for @manualTreadmill.
  ///
  /// In en, this message translates to:
  /// **'Treadmill run'**
  String get manualTreadmill;

  /// No description provided for @manualChooseH10.
  ///
  /// In en, this message translates to:
  /// **'Choose Polar H10'**
  String get manualChooseH10;

  /// No description provided for @manualRecordEcg.
  ///
  /// In en, this message translates to:
  /// **'Record ECG with Polar H10'**
  String get manualRecordEcg;

  /// No description provided for @manualChooseHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a Polar H10 to record ECG and heart rate.'**
  String get manualChooseHelp;

  /// No description provided for @manualEcgSegments.
  ///
  /// In en, this message translates to:
  /// **'Linked ECG segments: {count}'**
  String manualEcgSegments(int count);

  /// No description provided for @manualEcgInterrupted.
  ///
  /// In en, this message translates to:
  /// **'ECG stopped. The activity timer is still running.'**
  String get manualEcgInterrupted;

  /// No description provided for @manualRestartEcg.
  ///
  /// In en, this message translates to:
  /// **'Restart ECG recording'**
  String get manualRestartEcg;

  /// No description provided for @manualFinalDistance.
  ///
  /// In en, this message translates to:
  /// **'Final distance (optional)'**
  String get manualFinalDistance;

  /// No description provided for @manualDiscardNote.
  ///
  /// In en, this message translates to:
  /// **'Discard this activity? ECG recordings stay in ECG history.'**
  String get manualDiscardNote;

  /// No description provided for @manualRecordHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Record heart rate'**
  String get manualRecordHeartRate;

  /// No description provided for @manualChooseHr.
  ///
  /// In en, this message translates to:
  /// **'Choose a heart-rate sensor'**
  String get manualChooseHr;

  /// No description provided for @manualHrWithEcg.
  ///
  /// In en, this message translates to:
  /// **'Uses the same H10 connection as ECG.'**
  String get manualHrWithEcg;

  /// No description provided for @manualRecordGps.
  ///
  /// In en, this message translates to:
  /// **'Record GPS route and distance'**
  String get manualRecordGps;

  /// No description provided for @manualGpsHelp.
  ///
  /// In en, this message translates to:
  /// **'For outdoor activities. Allow precise location to record your route with the screen off.'**
  String get manualGpsHelp;

  /// No description provided for @manualGpsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an accurate GPS fix'**
  String get manualGpsWaiting;

  /// No description provided for @manualGpsAccuracy.
  ///
  /// In en, this message translates to:
  /// **'GPS accuracy: {meters} m'**
  String manualGpsAccuracy(int meters);

  /// No description provided for @manualRecordBp.
  ///
  /// In en, this message translates to:
  /// **'Include blood pressure readings'**
  String get manualRecordBp;

  /// No description provided for @manualBpHelp.
  ///
  /// In en, this message translates to:
  /// **'Shows Hilo, Aktiia and Health readings taken during this recording, including after later syncs.'**
  String get manualBpHelp;

  /// No description provided for @manualBpUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure readings could not be loaded.'**
  String get manualBpUnavailable;

  /// No description provided for @manualBpEmpty.
  ///
  /// In en, this message translates to:
  /// **'No blood pressure readings during this recording.'**
  String get manualBpEmpty;

  /// No description provided for @manualHrDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Heart-rate sensor disconnected.'**
  String get manualHrDisconnected;

  /// No description provided for @manualReconnectHr.
  ///
  /// In en, this message translates to:
  /// **'Reconnect heart-rate sensor'**
  String get manualReconnectHr;

  /// No description provided for @manualBackgroundNotification.
  ///
  /// In en, this message translates to:
  /// **'Recording continues with the screen off'**
  String get manualBackgroundNotification;

  /// No description provided for @ecgAskCoach.
  ///
  /// In en, this message translates to:
  /// **'Discuss with FjeliaAI'**
  String get ecgAskCoach;

  /// No description provided for @ecgCoachWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Not medical advice'**
  String get ecgCoachWarningTitle;

  /// No description provided for @ecgCoachWarningBody.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI is not a doctor and cannot make a diagnosis. A chest-strap ECG has only one lead: it cannot rule out a heart attack or other heart disease, and the analysis can be wrong.\n\nChest pain or pressure, shortness of breath, pain in the arm, jaw or back, cold sweat or fainting: call 999 or 112 now. Do not wait for an answer from the AI.\n\nThe analysed figures and 10 seconds of the raw signal go to the AI model chosen in AI settings.'**
  String get ecgCoachWarningBody;

  /// No description provided for @ecgCoachUnderstood.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get ecgCoachUnderstood;

  /// No description provided for @ecgCoachBanner.
  ///
  /// In en, this message translates to:
  /// **'Not medical advice. The AI is not a doctor and cannot rule out a heart attack. Emergency: call 999 or 112.'**
  String get ecgCoachBanner;

  /// No description provided for @ecgCoachCardTitle.
  ///
  /// In en, this message translates to:
  /// **'ECG pre-analysis'**
  String get ecgCoachCardTitle;

  /// No description provided for @statusMeasured.
  ///
  /// In en, this message translates to:
  /// **'Measured'**
  String get statusMeasured;

  /// No description provided for @ecgQuestionOverview.
  ///
  /// In en, this message translates to:
  /// **'What does my ECG show?'**
  String get ecgQuestionOverview;

  /// No description provided for @ecgQuestionRhythm.
  ///
  /// In en, this message translates to:
  /// **'Is my heart rhythm regular?'**
  String get ecgQuestionRhythm;

  /// No description provided for @ecgQuestionDoctor.
  ///
  /// In en, this message translates to:
  /// **'Should a doctor look at this?'**
  String get ecgQuestionDoctor;

  /// No description provided for @ecgFollowSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Which symptoms mean I should see a doctor?'**
  String get ecgFollowSymptoms;

  /// No description provided for @ecgFollowRiskFactors.
  ///
  /// In en, this message translates to:
  /// **'How do my risk factors change this?'**
  String get ecgFollowRiskFactors;

  /// No description provided for @ecgFollowTraining.
  ///
  /// In en, this message translates to:
  /// **'Can I train normally?'**
  String get ecgFollowTraining;

  /// No description provided for @ecgFollowBetterRecording.
  ///
  /// In en, this message translates to:
  /// **'How do I record a better ECG?'**
  String get ecgFollowBetterRecording;

  /// No description provided for @manualTreadmillConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect treadmill (Bluetooth, optional)'**
  String get manualTreadmillConnect;

  /// No description provided for @manualTreadmillHelp.
  ///
  /// In en, this message translates to:
  /// **'Speed, distance and incline then come from the treadmill. Without a connection, enter the distance at the end.'**
  String get manualTreadmillHelp;

  /// No description provided for @sportIndoorCycling.
  ///
  /// In en, this message translates to:
  /// **'Indoor cycling'**
  String get sportIndoorCycling;

  /// No description provided for @sportElliptical.
  ///
  /// In en, this message translates to:
  /// **'Elliptical'**
  String get sportElliptical;

  /// No description provided for @sportStairClimber.
  ///
  /// In en, this message translates to:
  /// **'Stair climber'**
  String get sportStairClimber;

  /// No description provided for @manualWrongMachine.
  ///
  /// In en, this message translates to:
  /// **'This equipment does not match the chosen sport.'**
  String get manualWrongMachine;

  /// No description provided for @manualEquipmentHelp.
  ///
  /// In en, this message translates to:
  /// **'Connect Bluetooth (FTMS) equipment. Speed, power, cadence and distance come from the machine.'**
  String get manualEquipmentHelp;

  /// No description provided for @plusTitle.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get plusTitle;

  /// No description provided for @plusStartWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get plusStartWorkout;

  /// No description provided for @plusStartWorkoutHint.
  ///
  /// In en, this message translates to:
  /// **'Live with GPS, treadmill or indoor bike · ECG & heart rate'**
  String get plusStartWorkoutHint;

  /// No description provided for @plusGroupTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get plusGroupTraining;

  /// No description provided for @plusGroupHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart & circulation'**
  String get plusGroupHeart;

  /// No description provided for @plusGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get plusGroupBody;

  /// No description provided for @plusGroupRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get plusGroupRecovery;

  /// No description provided for @plusLogWorkout.
  ///
  /// In en, this message translates to:
  /// **'Log a workout'**
  String get plusLogWorkout;

  /// No description provided for @plusLogWorkoutHint.
  ///
  /// In en, this message translates to:
  /// **'Add a past session by hand'**
  String get plusLogWorkoutHint;

  /// No description provided for @plusImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get plusImport;

  /// No description provided for @plusImportHint.
  ///
  /// In en, this message translates to:
  /// **'Strava, FIT, GPX, gym treadmill'**
  String get plusImportHint;

  /// No description provided for @plusEcg.
  ///
  /// In en, this message translates to:
  /// **'Record ECG'**
  String get plusEcg;

  /// No description provided for @plusEcgHint.
  ///
  /// In en, this message translates to:
  /// **'Polar H10 or ECG file'**
  String get plusEcgHint;

  /// No description provided for @plusHrv.
  ///
  /// In en, this message translates to:
  /// **'HRV check'**
  String get plusHrv;

  /// No description provided for @plusHrvHint.
  ///
  /// In en, this message translates to:
  /// **'Short reading with Polar H10'**
  String get plusHrvHint;

  /// No description provided for @plusBpMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measure with Hilo cuff'**
  String get plusBpMeasure;

  /// No description provided for @plusBpMeasureHint.
  ///
  /// In en, this message translates to:
  /// **'Pair the Hilo blood-pressure cuff over Bluetooth'**
  String get plusBpMeasureHint;

  /// No description provided for @plusBpLog.
  ///
  /// In en, this message translates to:
  /// **'Log BP'**
  String get plusBpLog;

  /// No description provided for @plusBpLogHint.
  ///
  /// In en, this message translates to:
  /// **'Type in a reading'**
  String get plusBpLogHint;

  /// No description provided for @plusBpReport.
  ///
  /// In en, this message translates to:
  /// **'Hilo report'**
  String get plusBpReport;

  /// No description provided for @plusBpReportHint.
  ///
  /// In en, this message translates to:
  /// **'Import the PDF'**
  String get plusBpReportHint;

  /// No description provided for @plusSpo2.
  ///
  /// In en, this message translates to:
  /// **'SpO₂ & pulse'**
  String get plusSpo2;

  /// No description provided for @plusSpo2Hint.
  ///
  /// In en, this message translates to:
  /// **'From a pulse oximeter'**
  String get plusSpo2Hint;

  /// No description provided for @plusWeigh.
  ///
  /// In en, this message translates to:
  /// **'Weigh in'**
  String get plusWeigh;

  /// No description provided for @plusWeighHint.
  ///
  /// In en, this message translates to:
  /// **'RENPHO scale via Bluetooth'**
  String get plusWeighHint;

  /// No description provided for @plusWeightLog.
  ///
  /// In en, this message translates to:
  /// **'Log weight'**
  String get plusWeightLog;

  /// No description provided for @plusWeightLogHint.
  ///
  /// In en, this message translates to:
  /// **'Weight, body fat, BMI'**
  String get plusWeightLogHint;

  /// No description provided for @plusWaist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get plusWaist;

  /// No description provided for @plusWaistHint.
  ///
  /// In en, this message translates to:
  /// **'Circumference & ratios'**
  String get plusWaistHint;

  /// No description provided for @plusGrip.
  ///
  /// In en, this message translates to:
  /// **'Grip strength'**
  String get plusGrip;

  /// No description provided for @plusGripHint.
  ///
  /// In en, this message translates to:
  /// **'Dynamometer reading'**
  String get plusGripHint;

  /// No description provided for @plusSleep.
  ///
  /// In en, this message translates to:
  /// **'Log sleep'**
  String get plusSleep;

  /// No description provided for @plusSleepHint.
  ///
  /// In en, this message translates to:
  /// **'Duration, deep and REM'**
  String get plusSleepHint;

  /// No description provided for @recPace.
  ///
  /// In en, this message translates to:
  /// **'Pace (min/km)'**
  String get recPace;

  /// No description provided for @recAvgPace.
  ///
  /// In en, this message translates to:
  /// **'Avg pace'**
  String get recAvgPace;

  /// No description provided for @recPace500.
  ///
  /// In en, this message translates to:
  /// **'Pace (min/500 m)'**
  String get recPace500;

  /// No description provided for @recSpeedKmh.
  ///
  /// In en, this message translates to:
  /// **'Speed (km/h)'**
  String get recSpeedKmh;

  /// No description provided for @recPowerW.
  ///
  /// In en, this message translates to:
  /// **'Power (W)'**
  String get recPowerW;

  /// No description provided for @recDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'Distance (km)'**
  String get recDistanceKm;

  /// No description provided for @recHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get recHeartRate;

  /// No description provided for @recMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get recMap;

  /// No description provided for @recStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get recStart;

  /// No description provided for @recResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get recResume;

  /// No description provided for @recFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get recFinish;

  /// No description provided for @recDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get recDiscard;

  /// No description provided for @recLive.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recLive;

  /// No description provided for @recNew.
  ///
  /// In en, this message translates to:
  /// **'New activity'**
  String get recNew;

  /// No description provided for @recCadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence'**
  String get recCadence;

  /// No description provided for @recMachine.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get recMachine;

  /// No description provided for @recGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get recGps;

  /// No description provided for @recEcg.
  ///
  /// In en, this message translates to:
  /// **'ECG'**
  String get recEcg;

  /// No description provided for @recBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get recBloodPressure;

  /// No description provided for @recBannerOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to open'**
  String get recBannerOpen;

  /// No description provided for @bpActivityHint.
  ///
  /// In en, this message translates to:
  /// **'Cuffs often cannot measure while you move. Readings from before or after the activity are not shown here.'**
  String get bpActivityHint;

  /// No description provided for @objectiveKeyLong.
  ///
  /// In en, this message translates to:
  /// **'Key long {sport} for {goal}'**
  String objectiveKeyLong(String sport, String goal);

  /// No description provided for @seasonKeyRides.
  ///
  /// In en, this message translates to:
  /// **'In {n} weeks a key long session steps up towards half the event, once per block and never next to another event.'**
  String seasonKeyRides(int n);

  /// No description provided for @seasonEventAsLong.
  ///
  /// In en, this message translates to:
  /// **'In {n} weeks another event is the long session for a bigger goal.'**
  String seasonEventAsLong(int n);

  /// No description provided for @objectiveThreshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold {sport} for {goal}'**
  String objectiveThreshold(String sport, String goal);

  /// No description provided for @objectiveHills.
  ///
  /// In en, this message translates to:
  /// **'Hill {sport} for {goal}'**
  String objectiveHills(String sport, String goal);

  /// No description provided for @objectiveOpeners.
  ///
  /// In en, this message translates to:
  /// **'Openers for {goal}'**
  String objectiveOpeners(String goal);

  /// No description provided for @planAdjustedTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan adjusted automatically'**
  String get planAdjustedTitle;

  /// No description provided for @planAdjSwap.
  ///
  /// In en, this message translates to:
  /// **'{session}: done on {day} instead of {from}.'**
  String planAdjSwap(String session, String day, String from);

  /// No description provided for @planAdjSubstitute.
  ///
  /// In en, this message translates to:
  /// **'{activity} counts as {session} from {from}.'**
  String planAdjSubstitute(String activity, String session, String from);

  /// No description provided for @planAdjStrengthCredit.
  ///
  /// In en, this message translates to:
  /// **'{activity} covers the leg strength of {session}.'**
  String planAdjStrengthCredit(String activity, String session);

  /// No description provided for @planAdjMoved.
  ///
  /// In en, this message translates to:
  /// **'{session} moves to {day}, which became free.'**
  String planAdjMoved(String session, String day);

  /// No description provided for @planAdjMovedEasy.
  ///
  /// In en, this message translates to:
  /// **'{session} moves to {day}, easier: your legs recover from {activity}.'**
  String planAdjMovedEasy(String session, String day, String activity);

  /// No description provided for @planAdjUndone.
  ///
  /// In en, this message translates to:
  /// **'Change undone.'**
  String get planAdjUndone;

  /// No description provided for @shortSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Shorter than planned – why?'**
  String get shortSessionTitle;

  /// No description provided for @shortSessionLine.
  ///
  /// In en, this message translates to:
  /// **'{session}: {done} of {planned} min'**
  String shortSessionLine(String session, int done, int planned);

  /// No description provided for @shortReasonTime.
  ///
  /// In en, this message translates to:
  /// **'No time'**
  String get shortReasonTime;

  /// No description provided for @shortReasonWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get shortReasonWeather;

  /// No description provided for @shortReasonFatigue.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get shortReasonFatigue;

  /// No description provided for @shortReasonPain.
  ///
  /// In en, this message translates to:
  /// **'Pain'**
  String get shortReasonPain;

  /// No description provided for @shortReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get shortReasonOther;

  /// No description provided for @styleTitle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get styleTitle;

  /// No description provided for @styleAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get styleAuto;

  /// No description provided for @styleAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Follows your phone: LightFjelia by day, DarkFjelia at night.'**
  String get styleAutoHint;

  /// No description provided for @connectMyWhoosh.
  ///
  /// In en, this message translates to:
  /// **'Connect MyWhoosh'**
  String get connectMyWhoosh;

  /// No description provided for @myWhooshSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your MyWhoosh account to bring in your indoor rides with power, cadence and heart rate.'**
  String get myWhooshSubtitle;

  /// No description provided for @myWhooshCredentialsInfo.
  ///
  /// In en, this message translates to:
  /// **'MyWhoosh credentials are stored encrypted on your device. Fjelia reads your rides directly from MyWhoosh, through the interface of the MyWhoosh app. Fjelia is not affiliated with MyWhoosh.'**
  String get myWhooshCredentialsInfo;

  /// No description provided for @myWhooshTile.
  ///
  /// In en, this message translates to:
  /// **'Indoor rides'**
  String get myWhooshTile;

  /// No description provided for @myWhooshSignedInElsewhere.
  ///
  /// In en, this message translates to:
  /// **'MyWhoosh allows one session per account and you are signed in on another device. Close MyWhoosh there (sign out if needed), then try again.'**
  String get myWhooshSignedInElsewhere;

  /// No description provided for @syncSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'{platform}: please sign in again under Settings → Connections.'**
  String syncSignInAgain(String platform);

  /// No description provided for @syncPlatformFailed.
  ///
  /// In en, this message translates to:
  /// **'{platform}: nothing could be loaded. Fjelia tries again with the next sync.'**
  String syncPlatformFailed(String platform);

  /// No description provided for @recAutoPause.
  ///
  /// In en, this message translates to:
  /// **'Auto-pause'**
  String get recAutoPause;

  /// No description provided for @recAutoPauseHelp.
  ///
  /// In en, this message translates to:
  /// **'Stops the time while you stand still, for example at a traffic light.'**
  String get recAutoPauseHelp;

  /// No description provided for @recAutoPaused.
  ///
  /// In en, this message translates to:
  /// **'Auto-paused'**
  String get recAutoPaused;

  /// No description provided for @recLap.
  ///
  /// In en, this message translates to:
  /// **'Lap'**
  String get recLap;

  /// No description provided for @recLastKm.
  ///
  /// In en, this message translates to:
  /// **'Last km'**
  String get recLastKm;

  /// No description provided for @splitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Splits'**
  String get splitsTitle;

  /// No description provided for @lapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Laps'**
  String get lapsTitle;

  /// No description provided for @errOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get errOffline;

  /// No description provided for @errSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your login is no longer valid. Please sign in again under Settings → Connections.'**
  String get errSignInAgain;

  /// No description provided for @errWrongLogin.
  ///
  /// In en, this message translates to:
  /// **'The login or password is not right. Please check both.'**
  String get errWrongLogin;

  /// No description provided for @errLoginBlocked.
  ///
  /// In en, this message translates to:
  /// **'Too many sign-in attempts. Please try again in 30 minutes.'**
  String get errLoginBlocked;

  /// No description provided for @errWrongCode.
  ///
  /// In en, this message translates to:
  /// **'The code did not work. Enter the newest one again.'**
  String get errWrongCode;

  /// No description provided for @errService.
  ///
  /// In en, this message translates to:
  /// **'The service could not do this right now. Please try again later.'**
  String get errService;

  /// No description provided for @errBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off or not allowed. Switch it on and allow it for Fjelia.'**
  String get errBluetoothOff;

  /// No description provided for @errScanBusy.
  ///
  /// In en, this message translates to:
  /// **'Another Bluetooth search is running. Try again in a moment.'**
  String get errScanBusy;

  /// No description provided for @errOtherRecording.
  ///
  /// In en, this message translates to:
  /// **'Finish the other recording or measurement first.'**
  String get errOtherRecording;

  /// No description provided for @errKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep Fjelia open until the recording runs.'**
  String get errKeepOpen;

  /// No description provided for @errSensorLost.
  ///
  /// In en, this message translates to:
  /// **'The sensor lost its connection. Connect it again and repeat.'**
  String get errSensorLost;

  /// No description provided for @errSensorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This device does not provide the data needed for this.'**
  String get errSensorUnsupported;

  /// No description provided for @errMachineReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Connection lost. Fjelia is reconnecting; the time keeps running.'**
  String get errMachineReconnecting;

  /// No description provided for @errMachineLost.
  ///
  /// In en, this message translates to:
  /// **'Connect the machine again, or finish and save what is there.'**
  String get errMachineLost;

  /// No description provided for @errMachineRefused.
  ///
  /// In en, this message translates to:
  /// **'The machine did not accept this. Please use its own controls.'**
  String get errMachineRefused;

  /// No description provided for @errLocationOff.
  ///
  /// In en, this message translates to:
  /// **'Location is off or not allowed. Allow it in the settings, or record without GPS.'**
  String get errLocationOff;

  /// No description provided for @errGpsGone.
  ///
  /// In en, this message translates to:
  /// **'No GPS right now. Time and sensors go on.'**
  String get errGpsGone;

  /// No description provided for @errCheckValues.
  ///
  /// In en, this message translates to:
  /// **'Please check the values you entered.'**
  String get errCheckValues;

  /// No description provided for @errGone.
  ///
  /// In en, this message translates to:
  /// **'This entry no longer exists.'**
  String get errGone;

  /// No description provided for @errNotInBuild.
  ///
  /// In en, this message translates to:
  /// **'This is not available in this version of Fjelia.'**
  String get errNotInBuild;

  /// No description provided for @errFile.
  ///
  /// In en, this message translates to:
  /// **'This file could not be read.'**
  String get errFile;

  /// No description provided for @errMatchEquipment.
  ///
  /// In en, this message translates to:
  /// **'Connect equipment that fits the planned sport.'**
  String get errMatchEquipment;

  /// No description provided for @errNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Saving did not work. Pause and try again.'**
  String get errNotSaved;

  /// No description provided for @errAi.
  ///
  /// In en, this message translates to:
  /// **'Fjelia AI could not answer. Please try again later.'**
  String get errAi;

  /// No description provided for @errMonitor.
  ///
  /// In en, this message translates to:
  /// **'The blood pressure monitor sent nothing. Start its transfer or pairing again and keep it close.'**
  String get errMonitor;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errUnknown;

  /// No description provided for @histConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to your accounts…'**
  String get histConnecting;

  /// No description provided for @histLoading.
  ///
  /// In en, this message translates to:
  /// **'{name}: loading activities and health data…'**
  String histLoading(String name);

  /// No description provided for @histDone.
  ///
  /// In en, this message translates to:
  /// **'{name}: activities and health data loaded'**
  String histDone(String name);

  /// No description provided for @histOlder.
  ///
  /// In en, this message translates to:
  /// **'{name}: loading older sessions…'**
  String histOlder(String name);

  /// No description provided for @histZones.
  ///
  /// In en, this message translates to:
  /// **'Applying heart rate zones…'**
  String get histZones;

  /// No description provided for @histPlan.
  ///
  /// In en, this message translates to:
  /// **'Fitting your training plan…'**
  String get histPlan;

  /// No description provided for @histStopped.
  ///
  /// In en, this message translates to:
  /// **'The history import stopped. You can start it again with the sync button.'**
  String get histStopped;

  /// No description provided for @openActivity.
  ///
  /// In en, this message translates to:
  /// **'Open activity'**
  String get openActivity;

  /// No description provided for @shareWorkout.
  ///
  /// In en, this message translates to:
  /// **'Share workout'**
  String get shareWorkout;

  /// No description provided for @shareFitFile.
  ///
  /// In en, this message translates to:
  /// **'Share as FIT file'**
  String get shareFitFile;

  /// No description provided for @shareFitFileHint.
  ///
  /// In en, this message translates to:
  /// **'For Strava, COROS, TrainingPeaks and other apps'**
  String get shareFitFileHint;

  /// No description provided for @sendToGarmin.
  ///
  /// In en, this message translates to:
  /// **'Send to Garmin Connect'**
  String get sendToGarmin;

  /// No description provided for @sendToGarminHint.
  ///
  /// In en, this message translates to:
  /// **'Uploads the workout to your Garmin account'**
  String get sendToGarminHint;

  /// No description provided for @sentToGarmin.
  ///
  /// In en, this message translates to:
  /// **'Sent to Garmin Connect'**
  String get sentToGarmin;

  /// No description provided for @alreadyOnGarmin.
  ///
  /// In en, this message translates to:
  /// **'This workout is already in Garmin Connect'**
  String get alreadyOnGarmin;

  /// No description provided for @missedWorkoutPastTitle.
  ///
  /// In en, this message translates to:
  /// **'Missed workout'**
  String get missedWorkoutPastTitle;

  /// No description provided for @leaveIt.
  ///
  /// In en, this message translates to:
  /// **'Leave it'**
  String get leaveIt;

  /// No description provided for @reviewChange.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewChange;

  /// No description provided for @keepPlan.
  ///
  /// In en, this message translates to:
  /// **'Keep plan'**
  String get keepPlan;

  /// No description provided for @missedYesterdayTitle.
  ///
  /// In en, this message translates to:
  /// **'Missed yesterday'**
  String get missedYesterdayTitle;

  /// No description provided for @proposalReplanTitle.
  ///
  /// In en, this message translates to:
  /// **'Rebuild your plan?'**
  String get proposalReplanTitle;

  /// No description provided for @proposalRestTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest day today?'**
  String get proposalRestTitle;

  /// No description provided for @proposalRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Only easy today?'**
  String get proposalRecoveryTitle;

  /// No description provided for @proposalEasierTitle.
  ///
  /// In en, this message translates to:
  /// **'A bit easier today?'**
  String get proposalEasierTitle;

  /// No description provided for @proposalReplanBody.
  ///
  /// In en, this message translates to:
  /// **'Load or HRV point to a rebuilt plan.'**
  String get proposalReplanBody;

  /// No description provided for @proposalCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggestion for today'**
  String get proposalCardTitle;

  /// No description provided for @replanMissed.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get replanMissed;

  /// No description provided for @askBeforePlanChanges.
  ///
  /// In en, this message translates to:
  /// **'Ask before plan changes'**
  String get askBeforePlanChanges;

  /// No description provided for @askBeforePlanChangesHint.
  ///
  /// In en, this message translates to:
  /// **'Readiness and trends suggest changes, you decide. Off: Fjelia adjusts the plan by itself.'**
  String get askBeforePlanChangesHint;

  /// No description provided for @missedOnDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Missed on {day}'**
  String missedOnDayTitle(String day);

  /// No description provided for @missedPastBody.
  ///
  /// In en, this message translates to:
  /// **'{names}. Move or skip?'**
  String missedPastBody(String names);

  /// No description provided for @proposalDropsLine.
  ///
  /// In en, this message translates to:
  /// **'{title} is dropped'**
  String proposalDropsLine(String title);

  /// No description provided for @proposalChangeLine.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to}'**
  String proposalChangeLine(String from, String to);

  /// No description provided for @proposalAnswered.
  ///
  /// In en, this message translates to:
  /// **'Already answered, nothing left to decide.'**
  String get proposalAnswered;

  /// No description provided for @ecgTrainingWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'For training only'**
  String get ecgTrainingWarningTitle;

  /// No description provided for @ecgTrainingWarningBody.
  ///
  /// In en, this message translates to:
  /// **'Fjelia does not read ECGs medically. FjeliaAI explains heart rate, HRV and signal quality for your training only. It says nothing about heart conditions or rhythm disorders: for that, export the recording and show it to a doctor.\n\nChest pain or pressure, shortness of breath, pain in the arm, jaw or back, cold sweat or fainting: call 999 or 112 now.\n\nHeart rate, HRV and signal quality go to the AI model chosen in AI settings.'**
  String get ecgTrainingWarningBody;

  /// No description provided for @ecgQuestionTraining.
  ///
  /// In en, this message translates to:
  /// **'What does my ECG say for training?'**
  String get ecgQuestionTraining;

  /// No description provided for @ecgFollowHrv.
  ///
  /// In en, this message translates to:
  /// **'What does the HRV say about my recovery?'**
  String get ecgFollowHrv;

  /// No description provided for @ecgFollowHeartRate.
  ///
  /// In en, this message translates to:
  /// **'How did my heart rate develop?'**
  String get ecgFollowHeartRate;

  /// No description provided for @bioLeanMuchYounger.
  ///
  /// In en, this message translates to:
  /// **'Way younger on the road'**
  String get bioLeanMuchYounger;

  /// No description provided for @bioLeanYounger.
  ///
  /// In en, this message translates to:
  /// **'Younger on the road'**
  String get bioLeanYounger;

  /// No description provided for @bioLeanEven.
  ///
  /// In en, this message translates to:
  /// **'Right on track'**
  String get bioLeanEven;

  /// No description provided for @bioLeanOlder.
  ///
  /// In en, this message translates to:
  /// **'Some room to grow'**
  String get bioLeanOlder;

  /// No description provided for @bioLeanMuchOlder.
  ///
  /// In en, this message translates to:
  /// **'Lots of room to grow'**
  String get bioLeanMuchOlder;

  /// No description provided for @fitnessSameAsAge.
  ///
  /// In en, this message translates to:
  /// **'Fit like your age'**
  String get fitnessSameAsAge;

  /// No description provided for @lifespanBandTitle.
  ///
  /// In en, this message translates to:
  /// **'Your life span'**
  String get lifespanBandTitle;

  /// No description provided for @lifespanBandNote.
  ///
  /// In en, this message translates to:
  /// **'A band from statistics for people with similar values, not a forecast for you.'**
  String get lifespanBandNote;

  /// No description provided for @factorHelps.
  ///
  /// In en, this message translates to:
  /// **'Helps you'**
  String get factorHelps;

  /// No description provided for @factorSlows.
  ///
  /// In en, this message translates to:
  /// **'Holds you back'**
  String get factorSlows;

  /// No description provided for @bioFactorBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get bioFactorBloodPressure;

  /// No description provided for @bioFactorVisceralFat.
  ///
  /// In en, this message translates to:
  /// **'Visceral fat'**
  String get bioFactorVisceralFat;

  /// No description provided for @bioFactorLipids.
  ///
  /// In en, this message translates to:
  /// **'Blood lipids'**
  String get bioFactorLipids;

  /// No description provided for @bioFactorInflammation.
  ///
  /// In en, this message translates to:
  /// **'Inflammation (CRP)'**
  String get bioFactorInflammation;

  /// No description provided for @bioFactorKidney.
  ///
  /// In en, this message translates to:
  /// **'Kidney function'**
  String get bioFactorKidney;

  /// No description provided for @bioAgeModelNote.
  ///
  /// In en, this message translates to:
  /// **'Fitness age compares your VO₂max with age norms. The life span comes from a model built on study values: no medical statement and no personal prediction.'**
  String get bioAgeModelNote;

  /// No description provided for @fitnessYoungerBy.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year younger than your age} other{{years} years younger than your age}}'**
  String fitnessYoungerBy(int years);

  /// No description provided for @fitnessOlderBy.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year above your age} other{{years} years above your age}}'**
  String fitnessOlderBy(int years);

  /// No description provided for @lifespanBandYears.
  ///
  /// In en, this message translates to:
  /// **'{low}–{high}'**
  String lifespanBandYears(int low, int high);

  /// No description provided for @todayAge.
  ///
  /// In en, this message translates to:
  /// **'Today {age}'**
  String todayAge(int age);

  /// No description provided for @vo2ClassBelowAvg.
  ///
  /// In en, this message translates to:
  /// **'below average'**
  String get vo2ClassBelowAvg;

  /// No description provided for @vo2ClassAverage.
  ///
  /// In en, this message translates to:
  /// **'average'**
  String get vo2ClassAverage;

  /// No description provided for @vo2ClassAboveAvg.
  ///
  /// In en, this message translates to:
  /// **'above average'**
  String get vo2ClassAboveAvg;

  /// No description provided for @vo2ClassGood.
  ///
  /// In en, this message translates to:
  /// **'good'**
  String get vo2ClassGood;

  /// No description provided for @vo2ClassExcellent.
  ///
  /// In en, this message translates to:
  /// **'excellent'**
  String get vo2ClassExcellent;

  /// No description provided for @vo2ClassElite.
  ///
  /// In en, this message translates to:
  /// **'elite'**
  String get vo2ClassElite;

  /// AI settings, shown while a local coach (Apple Intelligence or Qwen) is selected and FjeliaPro can be bought.
  ///
  /// In en, this message translates to:
  /// **'FjeliaPro gives you more detailed information and analyses.'**
  String get fjeliaProHint;

  /// No description provided for @rowingStrokeRate.
  ///
  /// In en, this message translates to:
  /// **'Strokes / min'**
  String get rowingStrokeRate;

  /// No description provided for @rowingStrokeAverage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Ø 1 stroke} other{Ø {count} strokes}}'**
  String rowingStrokeAverage(int count);

  /// No description provided for @rowingTapToSwitch.
  ///
  /// In en, this message translates to:
  /// **'Tap to switch'**
  String get rowingTapToSwitch;

  /// AI coach chat, FjeliaPro: button under an answer that copies it.
  ///
  /// In en, this message translates to:
  /// **'Copy answer'**
  String get copyAnswer;

  /// Snack bar after an AI coach answer was copied.
  ///
  /// In en, this message translates to:
  /// **'Copied ✨'**
  String get answerCopied;

  /// FjeliaPro: the athlete's own notes for the AI coach, as cards.
  ///
  /// In en, this message translates to:
  /// **'Memory Cards'**
  String get coachMemories;

  /// No description provided for @coachMemoriesIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell FjeliaAI what it should always know. Your cards go along with every chat.'**
  String get coachMemoriesIntro;

  /// No description provided for @coachMemoryNew.
  ///
  /// In en, this message translates to:
  /// **'New card'**
  String get coachMemoryNew;

  /// No description provided for @coachMemoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get coachMemoryTitle;

  /// No description provided for @coachMemoryTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Left knee'**
  String get coachMemoryTitleHint;

  /// No description provided for @coachMemoryBody.
  ///
  /// In en, this message translates to:
  /// **'What should FjeliaAI know?'**
  String get coachMemoryBody;

  /// No description provided for @coachMemoryBodyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Runs downhill hurt since the spring. Climbs are fine.'**
  String get coachMemoryBodyHint;

  /// No description provided for @coachMemoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cards yet. Drop your first one 🔥'**
  String get coachMemoryEmpty;

  /// No description provided for @coachMemoryDeleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this card?'**
  String get coachMemoryDeleteQuestion;

  /// No description provided for @coachMemoryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No cards} one{1 card in FjeliaAI\'s memory} other{{count} cards in FjeliaAI\'s memory}}'**
  String coachMemoryCount(int count);

  /// Recording sheet sport: a Concept2 SkiErg (PM5), saved as Nordic skiing.
  ///
  /// In en, this message translates to:
  /// **'SkiErg (Nordic indoor)'**
  String get sportSkiErg;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'RAIN'**
  String get weatherRain;

  /// No description provided for @weatherLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Low {low}° · High {high}°'**
  String weatherLowHigh(int low, int high);

  /// No description provided for @weatherDayPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak of the day'**
  String get weatherDayPeak;

  /// No description provided for @weatherDayTotal.
  ///
  /// In en, this message translates to:
  /// **'Total for the day'**
  String get weatherDayTotal;

  /// No description provided for @proTagline.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI. On pro level.'**
  String get proTagline;

  /// No description provided for @proBenefitCoach.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI with the Pro model: faster, more thorough, its own budget'**
  String get proBenefitCoach;

  /// No description provided for @proBenefitMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory Cards: what FjeliaAI should always know'**
  String get proBenefitMemory;

  /// No description provided for @proBenefitEcg.
  ///
  /// In en, this message translates to:
  /// **'Detailed ECG analysis'**
  String get proBenefitEcg;

  /// No description provided for @proBenefitCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy answers with one tap'**
  String get proBenefitCopy;

  /// No description provided for @proMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get proMonthly;

  /// No description provided for @proYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get proYearly;

  /// No description provided for @proPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} / month'**
  String proPerMonth(String price);

  /// No description provided for @proPerYear.
  ///
  /// In en, this message translates to:
  /// **'{price} / year'**
  String proPerYear(String price);

  /// No description provided for @proBestValue.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get proBestValue;

  /// No description provided for @proSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Get FjeliaPro'**
  String get proSubscribe;

  /// No description provided for @proRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get proRestore;

  /// No description provided for @proManage.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get proManage;

  /// No description provided for @proActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'Pro is on until {date}'**
  String proActiveUntil(String date);

  /// No description provided for @proAutoRenew.
  ///
  /// In en, this message translates to:
  /// **'The subscription renews automatically unless you cancel it at least 24 hours before the end of the period in your Apple account settings. Payment is charged to your Apple account.'**
  String get proAutoRenew;

  /// No description provided for @proTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get proTerms;

  /// No description provided for @proPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get proPrivacy;

  /// No description provided for @proProblemStore.
  ///
  /// In en, this message translates to:
  /// **'The App Store did not complete the purchase.'**
  String get proProblemStore;

  /// No description provided for @proProblemService.
  ///
  /// In en, this message translates to:
  /// **'Your purchase is there, but it could not be checked yet. Fjelia tries again on the next start.'**
  String get proProblemService;

  /// No description provided for @proProblemNothing.
  ///
  /// In en, this message translates to:
  /// **'No FjeliaPro subscription to restore.'**
  String get proProblemNothing;

  /// No description provided for @proProblemNotActive.
  ///
  /// In en, this message translates to:
  /// **'This subscription has ended.'**
  String get proProblemNotActive;

  /// No description provided for @proUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The subscriptions cannot be loaded right now. Please try again later.'**
  String get proUnavailable;

  /// No description provided for @proWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to FjeliaPro 🔥'**
  String get proWelcome;

  /// No description provided for @proUsesFjeliaAi.
  ///
  /// In en, this message translates to:
  /// **'The Pro model answers when \"Fjelia AI\" is chosen in the AI settings.'**
  String get proUsesFjeliaAi;

  /// No description provided for @proToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pro analyses'**
  String get proToolsTitle;

  /// No description provided for @proPlanCheck.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan check'**
  String get proPlanCheck;

  /// No description provided for @proPlanCheckHint.
  ///
  /// In en, this message translates to:
  /// **'Does today\'s plan fit your recovery?'**
  String get proPlanCheckHint;

  /// No description provided for @proWeekReview.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get proWeekReview;

  /// No description provided for @weeklyReviewPushTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week in review'**
  String get weeklyReviewPushTitle;

  /// No description provided for @weeklyReviewPushBody.
  ///
  /// In en, this message translates to:
  /// **'The week is over. Tap to see how it went.'**
  String get weeklyReviewPushBody;

  /// No description provided for @weeklyReviewReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week in review is ready'**
  String get weeklyReviewReadyTitle;

  /// No description provided for @weeklyReviewReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap to read how your week went.'**
  String get weeklyReviewReadyBody;

  /// No description provided for @weeklyReviewChannel.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get weeklyReviewChannel;

  /// No description provided for @weeklyReviewAuto.
  ///
  /// In en, this message translates to:
  /// **'Weekly review by itself'**
  String get weeklyReviewAuto;

  /// No description provided for @weeklyReviewAutoHint.
  ///
  /// In en, this message translates to:
  /// **'At the start of each week (00:00) a push, and Fjelia AI Pro writes last week\'s review as soon as the app runs. Your training context is sent to Fjelia AI Pro for this.'**
  String get weeklyReviewAutoHint;

  /// No description provided for @weekDiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly reviews'**
  String get weekDiaryTitle;

  /// No description provided for @weekDiaryOpen.
  ///
  /// In en, this message translates to:
  /// **'Earlier reviews'**
  String get weekDiaryOpen;

  /// No description provided for @weekDiaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet. Fjelia writes the first one at the start of the next week, or you write one now.'**
  String get weekDiaryEmpty;

  /// No description provided for @weekDiaryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String weekDiaryCount(int count);

  /// No description provided for @weekDiaryWeek.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String weekDiaryWeek(int week);

  /// No description provided for @weekDiaryHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get weekDiaryHours;

  /// No description provided for @proWeekReviewHint.
  ///
  /// In en, this message translates to:
  /// **'What worked, what to change next week'**
  String get proWeekReviewHint;

  /// No description provided for @proRacePlan.
  ///
  /// In en, this message translates to:
  /// **'Race plan'**
  String get proRacePlan;

  /// No description provided for @proRacePlanHint.
  ///
  /// In en, this message translates to:
  /// **'{race}: taper, pacing, fuelling'**
  String proRacePlanHint(String race);

  /// No description provided for @proSeason.
  ///
  /// In en, this message translates to:
  /// **'Season analysis'**
  String get proSeason;

  /// No description provided for @proSeasonHint.
  ///
  /// In en, this message translates to:
  /// **'Goals, phases and risks of your season'**
  String get proSeasonHint;

  /// No description provided for @proAnalysisCreate.
  ///
  /// In en, this message translates to:
  /// **'Create analysis'**
  String get proAnalysisCreate;

  /// No description provided for @proAnalysisRedo.
  ///
  /// In en, this message translates to:
  /// **'Create again'**
  String get proAnalysisRedo;

  /// No description provided for @proAnalysisFrom.
  ///
  /// In en, this message translates to:
  /// **'Created {time}'**
  String proAnalysisFrom(String time);

  /// No description provided for @proAnalysisWorking.
  ///
  /// In en, this message translates to:
  /// **'The large model is analysing…'**
  String get proAnalysisWorking;

  /// No description provided for @proAnalysisFailed.
  ///
  /// In en, this message translates to:
  /// **'The analysis did not work. Please try again.'**
  String get proAnalysisFailed;

  /// No description provided for @proBenefitPlanCheck.
  ///
  /// In en, this message translates to:
  /// **'Morning proposal and plan check: FjeliaAI reworks the day\'s training'**
  String get proBenefitPlanCheck;

  /// No description provided for @proBenefitReview.
  ///
  /// In en, this message translates to:
  /// **'Weekly review and season analysis'**
  String get proBenefitReview;

  /// No description provided for @proBenefitRacePlan.
  ///
  /// In en, this message translates to:
  /// **'Race plan: taper, pacing, fuelling'**
  String get proBenefitRacePlan;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsLast4Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 4 weeks · per week'**
  String get statsLast4Weeks;

  /// No description provided for @statsElevation.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get statsElevation;

  /// No description provided for @statsAllTimeTotals.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get statsAllTimeTotals;

  /// No description provided for @statsBestEfforts.
  ///
  /// In en, this message translates to:
  /// **'Best efforts'**
  String get statsBestEfforts;

  /// No description provided for @statsLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get statsLongest;

  /// No description provided for @statsMostElevation.
  ///
  /// In en, this message translates to:
  /// **'Most elevation'**
  String get statsMostElevation;

  /// No description provided for @statsNone.
  ///
  /// In en, this message translates to:
  /// **'No activities yet.'**
  String get statsNone;

  /// No description provided for @proBenefitStats.
  ///
  /// In en, this message translates to:
  /// **'Statistics: best efforts, this year and the last 4 weeks'**
  String get proBenefitStats;

  /// No description provided for @statsFourWeeks.
  ///
  /// In en, this message translates to:
  /// **'4 weeks'**
  String get statsFourWeeks;

  /// No description provided for @statsTickerWeek.
  ///
  /// In en, this message translates to:
  /// **'per week, last 4 weeks'**
  String get statsTickerWeek;

  /// No description provided for @statsTickerYear.
  ///
  /// In en, this message translates to:
  /// **'in {year}'**
  String statsTickerYear(String year);

  /// No description provided for @statsTickerBest.
  ///
  /// In en, this message translates to:
  /// **'Best {distance}'**
  String statsTickerBest(String distance);

  /// No description provided for @statsPerWeekShort.
  ///
  /// In en, this message translates to:
  /// **'/ week'**
  String get statsPerWeekShort;

  /// No description provided for @gripLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get gripLeft;

  /// No description provided for @gripRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get gripRight;

  /// No description provided for @muscleShort.
  ///
  /// In en, this message translates to:
  /// **'Muscle'**
  String get muscleShort;

  /// No description provided for @vsYesterday.
  ///
  /// In en, this message translates to:
  /// **'{arrow} vs. yesterday'**
  String vsYesterday(String arrow);

  /// No description provided for @proposalProCoach.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI writes the morning push'**
  String get proposalProCoach;

  /// No description provided for @proposalProCoachHint.
  ///
  /// In en, this message translates to:
  /// **'FjeliaPro: today\'s readiness, plan and health context go to Fjelia AI Pro, which words the proposal shortly after the morning sync.'**
  String get proposalProCoachHint;

  /// No description provided for @proCoachAskTitle.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI writes the morning push?'**
  String get proCoachAskTitle;

  /// No description provided for @proCoachAskBody.
  ///
  /// In en, this message translates to:
  /// **'When the readiness check suggests changing the day\'s training, FjeliaPro can word the morning push. For this, Fjelia sends that day\'s and the next day\'s sessions, the rest of the week, your training settings, the weather forecast, race goals without names and the health summary to Fjelia AI Pro (Mistral in the EU, OpenAI as fallback), without asking each time.\n\nWithout it, proposals are made on your device by fixed rules. You can change this any time in Settings → Training.'**
  String get proCoachAskBody;

  /// No description provided for @proCoachAskAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get proCoachAskAllow;

  /// No description provided for @proCoachAskDeny.
  ///
  /// In en, this message translates to:
  /// **'Keep on device'**
  String get proCoachAskDeny;

  /// No description provided for @heatShort.
  ///
  /// In en, this message translates to:
  /// **'Heat'**
  String get heatShort;

  /// No description provided for @coachRevisionLabel.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI proposal'**
  String get coachRevisionLabel;

  /// No description provided for @revisionBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get revisionBefore;

  /// No description provided for @revisionAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get revisionAfter;

  /// No description provided for @revisionSwapped.
  ///
  /// In en, this message translates to:
  /// **'Swapped'**
  String get revisionSwapped;

  /// No description provided for @revisionRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day instead'**
  String get revisionRestDay;

  /// No description provided for @revisionDropped.
  ///
  /// In en, this message translates to:
  /// **'left out'**
  String get revisionDropped;

  /// No description provided for @revisionAccept.
  ///
  /// In en, this message translates to:
  /// **'Take it'**
  String get revisionAccept;

  /// No description provided for @revisionSets.
  ///
  /// In en, this message translates to:
  /// **'{sets} × {reps}'**
  String revisionSets(String sets, String reps);

  /// No description provided for @testMorningProposal.
  ///
  /// In en, this message translates to:
  /// **'Test morning proposal'**
  String get testMorningProposal;

  /// No description provided for @testMorningProposalHint.
  ///
  /// In en, this message translates to:
  /// **'Runs the morning check now with readiness as yellow; the push comes in 5 seconds.'**
  String get testMorningProposalHint;

  /// No description provided for @proposalRulesEasier.
  ///
  /// In en, this message translates to:
  /// **'Recovery is not quite there: today\'s sessions get shorter and easier, their purpose stays.'**
  String get proposalRulesEasier;

  /// No description provided for @proposalRulesRecovery.
  ///
  /// In en, this message translates to:
  /// **'Clear signs of fatigue: today only easy, or rest.'**
  String get proposalRulesRecovery;

  /// No description provided for @proposalCoachUnavailable.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI could not be reached just now; this is the proposal by the rules.'**
  String get proposalCoachUnavailable;

  /// No description provided for @revisionKeep.
  ///
  /// In en, this message translates to:
  /// **'Stays as planned'**
  String get revisionKeep;

  /// No description provided for @revisionAlternative.
  ///
  /// In en, this message translates to:
  /// **'Alternative'**
  String get revisionAlternative;

  /// No description provided for @revisionTakeAlternative.
  ///
  /// In en, this message translates to:
  /// **'Take this instead'**
  String get revisionTakeAlternative;

  /// No description provided for @proposalForDay.
  ///
  /// In en, this message translates to:
  /// **'Proposal for {day}'**
  String proposalForDay(String day);

  /// No description provided for @proposalDayTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get proposalDayTomorrow;

  /// No description provided for @feelingQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do you feel today?'**
  String get feelingQuestion;

  /// No description provided for @feelingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get feelingGood;

  /// No description provided for @feelingTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get feelingTired;

  /// No description provided for @feelingSore.
  ///
  /// In en, this message translates to:
  /// **'Sore'**
  String get feelingSore;

  /// No description provided for @feelingIll.
  ///
  /// In en, this message translates to:
  /// **'Ill'**
  String get feelingIll;

  /// No description provided for @feelingShort.
  ///
  /// In en, this message translates to:
  /// **'Short on time'**
  String get feelingShort;

  /// No description provided for @feelingAsking.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI is thinking again…'**
  String get feelingAsking;

  /// No description provided for @proSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Use ProAI?'**
  String get proSwitchTitle;

  /// No description provided for @proSwitchBody.
  ///
  /// In en, this message translates to:
  /// **'Your FjeliaPro subscription is active. Should FjeliaAI use ProAI from now on instead of {provider}?'**
  String proSwitchBody(String provider);

  /// No description provided for @proAiRouting.
  ///
  /// In en, this message translates to:
  /// **'FjeliaPro uses a more powerful AI for race and season plans. FjeliaAI and the daily training suggestions use the regular Pro model.'**
  String get proAiRouting;

  /// No description provided for @proActiveUntilShort.
  ///
  /// In en, this message translates to:
  /// **'Active until {date}'**
  String proActiveUntilShort(String date);

  /// No description provided for @shortSessionNote.
  ///
  /// In en, this message translates to:
  /// **'Shorter than planned ({done} of {planned} min)'**
  String shortSessionNote(int done, int planned);

  /// No description provided for @noteForCoach.
  ///
  /// In en, this message translates to:
  /// **'Note for the coach (optional)'**
  String get noteForCoach;

  /// No description provided for @activityNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get activityNote;

  /// No description provided for @activityNoteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a note for the coach'**
  String get activityNoteAdd;

  /// No description provided for @plusOmronBle.
  ///
  /// In en, this message translates to:
  /// **'Find BLE blood-pressure monitors'**
  String get plusOmronBle;

  /// No description provided for @plusOmronBleHint.
  ///
  /// In en, this message translates to:
  /// **'Search for standard Bluetooth blood-pressure devices and supported Omron profiles.'**
  String get plusOmronBleHint;

  /// No description provided for @bpMonitorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth blood-pressure monitors'**
  String get bpMonitorsTitle;

  /// No description provided for @bpMonitorsNone.
  ///
  /// In en, this message translates to:
  /// **'No monitor saved yet. Add your Hilo cuff, Omron or standard Bluetooth monitor.'**
  String get bpMonitorsNone;

  /// No description provided for @bpMonitorAdd.
  ///
  /// In en, this message translates to:
  /// **'Add monitor'**
  String get bpMonitorAdd;

  /// No description provided for @bpMonitorKindMemory.
  ///
  /// In en, this message translates to:
  /// **'Omron or standard'**
  String get bpMonitorKindMemory;

  /// No description provided for @bpMonitorKindHiloCuff.
  ///
  /// In en, this message translates to:
  /// **'Hilo cuff'**
  String get bpMonitorKindHiloCuff;

  /// No description provided for @bpMonitorKindOmron.
  ///
  /// In en, this message translates to:
  /// **'Omron or Bluetooth BP monitor'**
  String get bpMonitorKindOmron;

  /// No description provided for @bpMonitorLive.
  ///
  /// In en, this message translates to:
  /// **'Measures on request'**
  String get bpMonitorLive;

  /// No description provided for @bpMonitorMemory.
  ///
  /// In en, this message translates to:
  /// **'Reads its stored readings'**
  String get bpMonitorMemory;

  /// No description provided for @bpMonitorModel.
  ///
  /// In en, this message translates to:
  /// **'Monitor model'**
  String get bpMonitorModel;

  /// No description provided for @bpMonitorStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard Bluetooth blood-pressure monitor'**
  String get bpMonitorStandard;

  /// No description provided for @bpMonitorFound.
  ///
  /// In en, this message translates to:
  /// **'Monitor found'**
  String get bpMonitorFound;

  /// No description provided for @bpMonitorSearch.
  ///
  /// In en, this message translates to:
  /// **'Search for monitors'**
  String get bpMonitorSearch;

  /// No description provided for @bpMonitorNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No monitor found. Turn on Bluetooth and wake the monitor.'**
  String get bpMonitorNoneFound;

  /// No description provided for @bpMonitorChoose.
  ///
  /// In en, this message translates to:
  /// **'Which monitor do you measure with?'**
  String get bpMonitorChoose;

  /// No description provided for @plusBpBle.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure via Bluetooth'**
  String get plusBpBle;

  /// No description provided for @plusBpBleHint.
  ///
  /// In en, this message translates to:
  /// **'Measure with your saved monitor or fetch its readings'**
  String get plusBpBleHint;

  /// No description provided for @sleepEcgTitle.
  ///
  /// In en, this message translates to:
  /// **'Record sleep'**
  String get sleepEcgTitle;

  /// No description provided for @sleepEcgHint.
  ///
  /// In en, this message translates to:
  /// **'ECG and movement with Polar H10'**
  String get sleepEcgHint;

  /// No description provided for @sleepEcgDescription.
  ///
  /// In en, this message translates to:
  /// **'Records ECG at 130 Hz and three-axis movement at 25 Hz at the same time. Wear the Polar H10 and keep your iPhone within Bluetooth range. Sleep-stage estimation is optional and runs separately; breathing rate and medical findings are not calculated.'**
  String get sleepEcgDescription;

  /// No description provided for @sleepEcgStart.
  ///
  /// In en, this message translates to:
  /// **'Start overnight recording'**
  String get sleepEcgStart;

  /// No description provided for @sleepEcgMotionSamples.
  ///
  /// In en, this message translates to:
  /// **'Movement samples: {count}'**
  String sleepEcgMotionSamples(int count);

  /// No description provided for @sleepEcgKeepOpenHint.
  ///
  /// In en, this message translates to:
  /// **'You can leave this screen while recording continues. Keep Fjelia open in the app switcher and your iPhone near the H10. Force quitting the app interrupts the recording.'**
  String get sleepEcgKeepOpenHint;

  /// No description provided for @sleepEcgRawNote.
  ///
  /// In en, this message translates to:
  /// **'Raw overnight ECG and movement data. You can run an experimental sleep-stage estimate separately. Breathing rate and medical findings are not calculated.'**
  String get sleepEcgRawNote;

  /// No description provided for @sleepEcgExportRaw.
  ///
  /// In en, this message translates to:
  /// **'Export raw ECG + movement CSVs'**
  String get sleepEcgExportRaw;

  /// No description provided for @sleepEcgStagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated sleep stages'**
  String get sleepEcgStagesTitle;

  /// No description provided for @sleepEcgStagesButton.
  ///
  /// In en, this message translates to:
  /// **'Estimate sleep stages'**
  String get sleepEcgStagesButton;

  /// No description provided for @sleepEcgStagesAgain.
  ///
  /// In en, this message translates to:
  /// **'Estimate again'**
  String get sleepEcgStagesAgain;

  /// No description provided for @sleepEcgStagesDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Experimental estimate from Polar H10 ECG. The model\'s 30-second outputs are grouped into five-minute blocks for the overview. N1 and N2 are grouped as light sleep. This is not a PSG or medical measurement.'**
  String get sleepEcgStagesDisclaimer;

  /// No description provided for @sleepEcgStagesWorking.
  ///
  /// In en, this message translates to:
  /// **'Estimating sleep stages…'**
  String get sleepEcgStagesWorking;

  /// No description provided for @sleepEcgStagesFailed.
  ///
  /// In en, this message translates to:
  /// **'Sleep stages could not be estimated. Check that the recording is complete and try again.'**
  String get sleepEcgStagesFailed;

  /// No description provided for @replacementPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review replacement workout'**
  String get replacementPreviewTitle;

  /// No description provided for @replacementGoalLoad.
  ///
  /// In en, this message translates to:
  /// **'Goal: {objective} · {load} planned load'**
  String replacementGoalLoad(String objective, int load);

  /// No description provided for @replacementHistoryEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated from {count} recent workouts in this sport: {sampleCount} with heart-rate samples sorted into your zones, {averageCount} with average heart rate only.'**
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  );

  /// No description provided for @replacementLimitedHistoryEstimate.
  ///
  /// In en, this message translates to:
  /// **'Usable recent workouts in this sport: {count}. That is too few for your personal history, so Fjelia uses a conservative estimate for the sport.'**
  String replacementLimitedHistoryEstimate(int count);

  /// No description provided for @replacementFallbackEstimate.
  ///
  /// In en, this message translates to:
  /// **'There is not enough recent training data for this sport. Duration is a conservative estimate.'**
  String get replacementFallbackEstimate;

  /// No description provided for @replacementEstimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The duration estimates a similar cardiovascular load. Technique, muscle demands and mechanical stress can still differ.'**
  String get replacementEstimateDisclaimer;

  /// No description provided for @replacementRestSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Rest may be the better choice for your current training schedule.'**
  String get replacementRestSuggestion;

  /// No description provided for @replacementObjectiveRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get replacementObjectiveRecovery;

  /// No description provided for @replacementObjectiveBase.
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get replacementObjectiveBase;

  /// No description provided for @replacementObjectiveTempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get replacementObjectiveTempo;

  /// No description provided for @replacementObjectiveThreshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold'**
  String get replacementObjectiveThreshold;

  /// No description provided for @replacementObjectiveVo2.
  ///
  /// In en, this message translates to:
  /// **'VO₂max'**
  String get replacementObjectiveVo2;

  /// No description provided for @replacementObjectiveLong.
  ///
  /// In en, this message translates to:
  /// **'Long endurance'**
  String get replacementObjectiveLong;

  /// No description provided for @replacementWarningNoHistory.
  ///
  /// In en, this message translates to:
  /// **'There is not enough recent load history for this sport.'**
  String get replacementWarningNoHistory;

  /// No description provided for @replacementWarningLimitedHistory.
  ///
  /// In en, this message translates to:
  /// **'Usable recent workouts in this sport: {count} of 5 needed. The duration is a conservative estimate.'**
  String replacementWarningLimitedHistory(int count);

  /// No description provided for @replacementWarningStructureMinimum.
  ///
  /// In en, this message translates to:
  /// **'Work and recovery intervals were kept as planned, so the replacement is longer than the estimated duration.'**
  String get replacementWarningStructureMinimum;

  /// No description provided for @replacementWarningRunningStructure.
  ///
  /// In en, this message translates to:
  /// **'The intervals would exceed the running limit. Fjelia suggests an easy run within the limit instead.'**
  String get replacementWarningRunningStructure;

  /// No description provided for @replacementWarningRunningCap.
  ///
  /// In en, this message translates to:
  /// **'Running volume was capped conservatively to limit mechanical stress.'**
  String get replacementWarningRunningCap;

  /// No description provided for @replacementWarningLong.
  ///
  /// In en, this message translates to:
  /// **'Long sessions cannot be fully replaced by another sport. Check the duration, or choose rest.'**
  String get replacementWarningLong;

  /// No description provided for @replacementWarningRace.
  ///
  /// In en, this message translates to:
  /// **'This workout has race priority; its sport-specific benefit may not be preserved.'**
  String get replacementWarningRace;

  /// No description provided for @replacementWarningSwim.
  ///
  /// In en, this message translates to:
  /// **'Some aerobic stimulus carries over, but not swim technique or sport-specific muscular demands.'**
  String get replacementWarningSwim;

  /// No description provided for @replacementWarningStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength and endurance workouts are not equivalent and cannot preserve the same training effect.'**
  String get replacementWarningStrength;

  /// No description provided for @replacementWarningNearby.
  ///
  /// In en, this message translates to:
  /// **'Another hard workout falls within 72 hours. Check recovery and spacing.'**
  String get replacementWarningNearby;

  /// No description provided for @replacementWarningWeekly.
  ///
  /// In en, this message translates to:
  /// **'This workout is a large share of the other planned training load this week.'**
  String get replacementWarningWeekly;

  /// No description provided for @replacementWarningLowRecovery.
  ///
  /// In en, this message translates to:
  /// **'Your most recently stored recovery score is low. Consider reducing intensity or resting.'**
  String get replacementWarningLowRecovery;

  /// No description provided for @replacementWarningRecentVolume.
  ///
  /// In en, this message translates to:
  /// **'Your training load in the last seven days is notably higher than in the previous seven-day period.'**
  String get replacementWarningRecentVolume;

  /// No description provided for @replacementPartial.
  ///
  /// In en, this message translates to:
  /// **'For a similar load about {minutes} min would be needed. This replacement covers only part of the original workout.'**
  String replacementPartial(int minutes);

  /// No description provided for @replacementWarningTargetHistory.
  ///
  /// In en, this message translates to:
  /// **'Your longest session in this sport in the last 60 days lasted {minutes} min, so the replacement is at most about 10 % longer: your muscles are not used to more in this sport yet.'**
  String replacementWarningTargetHistory(int minutes);

  /// No description provided for @replacementWarningNoTargetHistory.
  ///
  /// In en, this message translates to:
  /// **'You have not trained this sport in the last 60 days, so the replacement is at most 60 min.'**
  String get replacementWarningNoTargetHistory;

  /// No description provided for @replacementWarningTargetHistoryStructure.
  ///
  /// In en, this message translates to:
  /// **'The intervals would not fit within that limit. Fjelia suggests an easy session within it instead.'**
  String get replacementWarningTargetHistoryStructure;

  /// No description provided for @replacementOnlyShorter.
  ///
  /// In en, this message translates to:
  /// **'Only {minutes} min'**
  String replacementOnlyShorter(int minutes);

  /// No description provided for @replacementTrainingGoal.
  ///
  /// In en, this message translates to:
  /// **'TRAINING GOAL'**
  String get replacementTrainingGoal;

  /// No description provided for @replacementPreviewWarnings.
  ///
  /// In en, this message translates to:
  /// **'PLAN NOTES'**
  String get replacementPreviewWarnings;

  /// No description provided for @skipReasonReplaced.
  ///
  /// In en, this message translates to:
  /// **'Replaced with another sport'**
  String get skipReasonReplaced;

  /// No description provided for @skipReasonRestInstead.
  ///
  /// In en, this message translates to:
  /// **'Rest instead of a replacement'**
  String get skipReasonRestInstead;

  /// No description provided for @replacesWorkout.
  ///
  /// In en, this message translates to:
  /// **'Replaces: {title}'**
  String replacesWorkout(String title);

  /// No description provided for @replacedByWorkout.
  ///
  /// In en, this message translates to:
  /// **'Replaced by: {title}'**
  String replacedByWorkout(String title);

  /// No description provided for @adaptationReadiness.
  ///
  /// In en, this message translates to:
  /// **'Adjusted to your readiness.'**
  String get adaptationReadiness;

  /// No description provided for @adaptationMorningCheck.
  ///
  /// In en, this message translates to:
  /// **'Adjusted by the morning plan check.'**
  String get adaptationMorningCheck;

  /// No description provided for @corosPushNote.
  ///
  /// In en, this message translates to:
  /// **'Sync COROS to your watch after sending. A changed or moved workout replaces the earlier one in the Training Hub.'**
  String get corosPushNote;

  /// No description provided for @polarPushNote.
  ///
  /// In en, this message translates to:
  /// **'Uses your Polar sport profile’s heart-rate zones; check they match Fjelia. One workout: 16:00. Two workouts: 09:00 and 18:00. Sync Polar Flow to your watch after sending.'**
  String get polarPushNote;

  /// No description provided for @skipAlsoRemovedFrom.
  ///
  /// In en, this message translates to:
  /// **'It is also taken off your calendar on {platforms}. Nothing is added to make it up.'**
  String skipAlsoRemovedFrom(String platforms);

  /// No description provided for @strengthShareNote.
  ///
  /// In en, this message translates to:
  /// **'{provider} does not take strength exercises from Fjelia. Share the list and enter it in the {provider} app.'**
  String strengthShareNote(String provider);

  /// No description provided for @sharedAsText.
  ///
  /// In en, this message translates to:
  /// **'Shared as text.'**
  String get sharedAsText;

  /// No description provided for @bpPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get bpPeriodDay;

  /// No description provided for @bpTodaysReading.
  ///
  /// In en, this message translates to:
  /// **'TODAY’S READING'**
  String get bpTodaysReading;

  /// No description provided for @metricHrvSleep.
  ///
  /// In en, this message translates to:
  /// **'HRV Sleep'**
  String get metricHrvSleep;

  /// No description provided for @metricRhrSleep.
  ///
  /// In en, this message translates to:
  /// **'RHR Sleep'**
  String get metricRhrSleep;

  /// No description provided for @metricSpo2Sleep.
  ///
  /// In en, this message translates to:
  /// **'SpO2 Sleep'**
  String get metricSpo2Sleep;

  /// No description provided for @metricRespRate.
  ///
  /// In en, this message translates to:
  /// **'Resp Rate'**
  String get metricRespRate;

  /// No description provided for @metricSkinTemp.
  ///
  /// In en, this message translates to:
  /// **'Skin Temp'**
  String get metricSkinTemp;

  /// No description provided for @metricTonightSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep need'**
  String get metricTonightSleep;

  /// No description provided for @metricMuscleMass.
  ///
  /// In en, this message translates to:
  /// **'Muscle Mass'**
  String get metricMuscleMass;

  /// No description provided for @metricBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI'**
  String get metricBmi;

  /// No description provided for @metricBodyWater.
  ///
  /// In en, this message translates to:
  /// **'Body Water'**
  String get metricBodyWater;

  /// No description provided for @metricProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get metricProtein;

  /// No description provided for @metricVisceralFat.
  ///
  /// In en, this message translates to:
  /// **'Visceral Fat'**
  String get metricVisceralFat;

  /// No description provided for @metricBmr.
  ///
  /// In en, this message translates to:
  /// **'BMR'**
  String get metricBmr;

  /// No description provided for @metricBoneMass.
  ///
  /// In en, this message translates to:
  /// **'Bone Mass'**
  String get metricBoneMass;

  /// No description provided for @metricHintLower.
  ///
  /// In en, this message translates to:
  /// **'Lower is better'**
  String get metricHintLower;

  /// No description provided for @metricHintHigher.
  ///
  /// In en, this message translates to:
  /// **'Higher is better'**
  String get metricHintHigher;

  /// No description provided for @metricHintUsual.
  ///
  /// In en, this message translates to:
  /// **'Within your usual range is better'**
  String get metricHintUsual;

  /// No description provided for @metricHintSteps.
  ///
  /// In en, this message translates to:
  /// **'Work toward your daily step goal'**
  String get metricHintSteps;

  /// No description provided for @metricHintSleep.
  ///
  /// In en, this message translates to:
  /// **'Aim for your recommended sleep duration'**
  String get metricHintSleep;

  /// No description provided for @metricPeriodDays.
  ///
  /// In en, this message translates to:
  /// **'{days} Days'**
  String metricPeriodDays(int days);

  /// No description provided for @metricAvgShort.
  ///
  /// In en, this message translates to:
  /// **'{days}D avg'**
  String metricAvgShort(int days);

  /// No description provided for @metricAvgLegend.
  ///
  /// In en, this message translates to:
  /// **'{days}D average'**
  String metricAvgLegend(int days);

  /// No description provided for @metricAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get metricAverage;

  /// No description provided for @metricRecommended.
  ///
  /// In en, this message translates to:
  /// **'for tonight'**
  String get metricRecommended;

  /// No description provided for @metricStepGoal.
  ///
  /// In en, this message translates to:
  /// **'/ 10k steps'**
  String get metricStepGoal;

  /// No description provided for @unitSteps.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get unitSteps;

  /// No description provided for @briefingReadMore.
  ///
  /// In en, this message translates to:
  /// **'read more'**
  String get briefingReadMore;

  /// No description provided for @briefingShowLess.
  ///
  /// In en, this message translates to:
  /// **'show less'**
  String get briefingShowLess;

  /// No description provided for @hrvSeriesSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get hrvSeriesSleep;

  /// No description provided for @hrvSeriesBefore.
  ///
  /// In en, this message translates to:
  /// **'Before training'**
  String get hrvSeriesBefore;

  /// No description provided for @hrvSeriesAfter.
  ///
  /// In en, this message translates to:
  /// **'After training'**
  String get hrvSeriesAfter;

  /// No description provided for @hrvSeriesResting.
  ///
  /// In en, this message translates to:
  /// **'Resting'**
  String get hrvSeriesResting;

  /// No description provided for @hrvReadingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 reading} other{{count} readings}}'**
  String hrvReadingCount(int count);

  /// No description provided for @hrvReadingsMixed.
  ///
  /// In en, this message translates to:
  /// **'Readings: {count} · mixed positions'**
  String hrvReadingsMixed(int count);

  /// No description provided for @hrvPairSummary.
  ///
  /// In en, this message translates to:
  /// **'Comparable workout pairs: {pairs} · median change {ms} ms ({pct} %)'**
  String hrvPairSummary(int pairs, String ms, String pct);

  /// No description provided for @hrvOlderReading.
  ///
  /// In en, this message translates to:
  /// **'older reading, quality not recorded'**
  String get hrvOlderReading;

  /// No description provided for @hrvEndedBefore.
  ///
  /// In en, this message translates to:
  /// **'ended {time} before the workout'**
  String hrvEndedBefore(String time);

  /// No description provided for @hrvAfterWorkout.
  ///
  /// In en, this message translates to:
  /// **'{time} after the workout'**
  String hrvAfterWorkout(String time);

  /// No description provided for @hrvExtraAfter.
  ///
  /// In en, this message translates to:
  /// **'extra reading after the workout'**
  String get hrvExtraAfter;

  /// No description provided for @hrvNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'not assigned to a workout'**
  String get hrvNotAssigned;

  /// No description provided for @metricBaseline7.
  ///
  /// In en, this message translates to:
  /// **'7D BASELINE'**
  String get metricBaseline7;

  /// No description provided for @sportVirtualRide.
  ///
  /// In en, this message translates to:
  /// **'Virtual ride'**
  String get sportVirtualRide;

  /// No description provided for @sportVirtualRun.
  ///
  /// In en, this message translates to:
  /// **'Virtual run'**
  String get sportVirtualRun;

  /// No description provided for @sportMountainBike.
  ///
  /// In en, this message translates to:
  /// **'Mountain bike'**
  String get sportMountainBike;

  /// No description provided for @activitySportKept.
  ///
  /// In en, this message translates to:
  /// **'Only changes in Fjelia and stays when the activity syncs again. Load, zones and statistics use the new sport.'**
  String get activitySportKept;

  /// No description provided for @useOriginalSport.
  ///
  /// In en, this message translates to:
  /// **'Use original sport'**
  String get useOriginalSport;

  /// No description provided for @markNotDone.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get markNotDone;

  /// No description provided for @markDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markDoneTitle;

  /// No description provided for @markDoneWhich.
  ///
  /// In en, this message translates to:
  /// **'Which activity was it?'**
  String get markDoneWhich;

  /// No description provided for @markDoneWithoutActivity.
  ///
  /// In en, this message translates to:
  /// **'Without an activity'**
  String get markDoneWithoutActivity;

  /// No description provided for @plusAbsence.
  ///
  /// In en, this message translates to:
  /// **'Absence'**
  String get plusAbsence;

  /// No description provided for @plusAbsenceHint.
  ///
  /// In en, this message translates to:
  /// **'Ill, holiday, off-season'**
  String get plusAbsenceHint;

  /// No description provided for @absenceIllness.
  ///
  /// In en, this message translates to:
  /// **'Illness'**
  String get absenceIllness;

  /// No description provided for @absenceInjury.
  ///
  /// In en, this message translates to:
  /// **'Injury'**
  String get absenceInjury;

  /// No description provided for @absenceVacation.
  ///
  /// In en, this message translates to:
  /// **'Holiday'**
  String get absenceVacation;

  /// No description provided for @absenceOffseason.
  ///
  /// In en, this message translates to:
  /// **'Off-season'**
  String get absenceOffseason;

  /// No description provided for @absencePeriod.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get absencePeriod;

  /// No description provided for @absenceNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get absenceNote;

  /// No description provided for @absenceExplain.
  ///
  /// In en, this message translates to:
  /// **'Planned sessions in this period are cancelled and the plan is built again around it. After an illness or injury the first week back is easy and short.'**
  String get absenceExplain;

  /// No description provided for @absenceSave.
  ///
  /// In en, this message translates to:
  /// **'Enter absence'**
  String get absenceSave;

  /// No description provided for @absenceEntered.
  ///
  /// In en, this message translates to:
  /// **'Entered'**
  String get absenceEntered;

  /// No description provided for @absenceRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove absence'**
  String get absenceRemove;

  /// No description provided for @trainingWindowsTitle.
  ///
  /// In en, this message translates to:
  /// **'Training times'**
  String get trainingWindowsTitle;

  /// No description provided for @trainingWindowsHint.
  ///
  /// In en, this message translates to:
  /// **'Mark when you can train. Days without a window become rest days, no session is planned longer than the day\'s longest window, and the reminder comes an hour before the day\'s last window ends.'**
  String get trainingWindowsHint;

  /// No description provided for @trainingWindowsPaint.
  ///
  /// In en, this message translates to:
  /// **'Can train'**
  String get trainingWindowsPaint;

  /// No description provided for @trainingWindowsErase.
  ///
  /// In en, this message translates to:
  /// **'No time'**
  String get trainingWindowsErase;

  /// No description provided for @trainingWindowsNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set: the plan uses your rest days'**
  String get trainingWindowsNotSet;

  /// No description provided for @trainingWindowsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get trainingWindowsClear;

  /// No description provided for @windowPresetMorning.
  ///
  /// In en, this message translates to:
  /// **'Before work'**
  String get windowPresetMorning;

  /// No description provided for @windowPresetLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch break'**
  String get windowPresetLunch;

  /// No description provided for @windowPresetEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get windowPresetEvening;

  /// No description provided for @windowPresetWeekend.
  ///
  /// In en, this message translates to:
  /// **'Weekend'**
  String get windowPresetWeekend;

  /// No description provided for @missedWorkoutWindowsNote.
  ///
  /// In en, this message translates to:
  /// **'With training times set, the reminder comes an hour before the day\'s last window ends; this time is for days without one.'**
  String get missedWorkoutWindowsNote;

  /// No description provided for @moveIntoAbsence.
  ///
  /// In en, this message translates to:
  /// **'That day is during your absence ({kind}). Pick another day.'**
  String moveIntoAbsence(String kind);

  /// No description provided for @absenceOpenEnd.
  ///
  /// In en, this message translates to:
  /// **'End not known yet'**
  String get absenceOpenEnd;

  /// No description provided for @absenceOpenEndHint.
  ///
  /// In en, this message translates to:
  /// **'Fjelia keeps the days free one by one until you say you\'re fit again.'**
  String get absenceOpenEndHint;

  /// No description provided for @absenceSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String absenceSince(String date);

  /// No description provided for @absenceFitAgain.
  ///
  /// In en, this message translates to:
  /// **'Fit again'**
  String get absenceFitAgain;

  /// No description provided for @absenceOpenCard.
  ///
  /// In en, this message translates to:
  /// **'Since {date} (day {days}). Sessions stay cancelled day by day; once you are fit again, the first week back is easy.'**
  String absenceOpenCard(String date, int days);

  /// No description provided for @ownKeys.
  ///
  /// In en, this message translates to:
  /// **'Own keys'**
  String get ownKeys;

  /// No description provided for @ownKeysIntro.
  ///
  /// In en, this message translates to:
  /// **'Fjelia CE talks to these services with your own keys. They stay on this phone and are only sent to the service they belong to.'**
  String get ownKeysIntro;

  /// No description provided for @ownKeysGet.
  ///
  /// In en, this message translates to:
  /// **'Get key'**
  String get ownKeysGet;

  /// No description provided for @ownKeysSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. Save an empty field to remove it.'**
  String get ownKeysSaved;

  /// No description provided for @ownKeysPolarHint.
  ///
  /// In en, this message translates to:
  /// **'Create an AccessLink client and enter {url} as its redirect URL. Then enter its client ID and secret here; you sign in with your Polar account under Connections.'**
  String ownKeysPolarHint(String url);

  /// No description provided for @ownKeysWeatherHint.
  ///
  /// In en, this message translates to:
  /// **'Optional: one more weather source besides Open-Meteo and Bright Sky.'**
  String get ownKeysWeatherHint;

  /// No description provided for @ownKeysAiHint.
  ///
  /// In en, this message translates to:
  /// **'AI keys are entered under {section}.'**
  String ownKeysAiHint(String section);

  /// No description provided for @aiOnboardingMoreBodyCloud.
  ///
  /// In en, this message translates to:
  /// **'Your own cloud provider and API key'**
  String get aiOnboardingMoreBodyCloud;

  /// No description provided for @raceLibraryWhichDistance.
  ///
  /// In en, this message translates to:
  /// **'Which distance?'**
  String get raceLibraryWhichDistance;

  /// No description provided for @raceLibraryFilledFrom.
  ///
  /// In en, this message translates to:
  /// **'Filled in from the race library ({source}). Check the organiser\'s website before you register.'**
  String raceLibraryFilledFrom(String source);

  /// No description provided for @hrZoneTrendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Heart rate zone trends'**
  String get hrZoneTrendsTitle;

  /// No description provided for @hrZoneTrendsHint.
  ///
  /// In en, this message translates to:
  /// **'Time in Z1–Z5 over weeks and months, against your plan'**
  String get hrZoneTrendsHint;

  /// No description provided for @hrZoneWindowDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String hrZoneWindowDays(int count);

  /// No description provided for @hrZoneWindowMonths.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String hrZoneWindowMonths(int count);

  /// No description provided for @hrZoneUnitTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get hrZoneUnitTime;

  /// No description provided for @hrZoneUnitShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get hrZoneUnitShare;

  /// No description provided for @hrZoneAllSports.
  ///
  /// In en, this message translates to:
  /// **'All sports'**
  String get hrZoneAllSports;

  /// No description provided for @hrZoneOtherSports.
  ///
  /// In en, this message translates to:
  /// **'Other sports'**
  String get hrZoneOtherSports;

  /// No description provided for @hrZoneNoHr.
  ///
  /// In en, this message translates to:
  /// **'No heart rate'**
  String get hrZoneNoHr;

  /// No description provided for @hrZoneDetail.
  ///
  /// In en, this message translates to:
  /// **'{hr} with heart rate of {total} workout time ({coverage} %)'**
  String hrZoneDetail(String hr, String total, int coverage);

  /// No description provided for @hrZoneWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts: {count}'**
  String hrZoneWorkouts(int count);

  /// No description provided for @hrZonePartial.
  ///
  /// In en, this message translates to:
  /// **'Period not complete'**
  String get hrZonePartial;

  /// No description provided for @hrZoneMixedSports.
  ///
  /// In en, this message translates to:
  /// **'All sports together: the zone boundaries differ by sport.'**
  String get hrZoneMixedSports;

  /// No description provided for @hrZoneHistoricalNote.
  ///
  /// In en, this message translates to:
  /// **'Each workout keeps the zones that were in force when it was recorded.'**
  String get hrZoneHistoricalNote;

  /// No description provided for @hrZoneEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts with heart rate in this period.'**
  String get hrZoneEmpty;

  /// No description provided for @hrZoneTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a bar for the exact times.'**
  String get hrZoneTapHint;

  /// No description provided for @hrZoneCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 28 days vs the 28 before'**
  String get hrZoneCompareTitle;

  /// No description provided for @hrZoneTrainingTime.
  ///
  /// In en, this message translates to:
  /// **'Training time'**
  String get hrZoneTrainingTime;

  /// No description provided for @hrZoneCoverageLabel.
  ///
  /// In en, this message translates to:
  /// **'Heart rate coverage'**
  String get hrZoneCoverageLabel;

  /// No description provided for @hrZonePerZone.
  ///
  /// In en, this message translates to:
  /// **'Per zone'**
  String get hrZonePerZone;

  /// No description provided for @hrZoneObservationsNote.
  ///
  /// In en, this message translates to:
  /// **'Observations, not verdicts: what they mean depends on your goal, phase and recovery.'**
  String get hrZoneObservationsNote;

  /// No description provided for @hrZoneObsInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Too little heart rate time in one of the two periods to compare.'**
  String get hrZoneObsInsufficient;

  /// No description provided for @hrZoneObsVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Training time rose by {pct} %.'**
  String hrZoneObsVolumeUp(int pct);

  /// No description provided for @hrZoneObsVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Training time fell by {pct} %.'**
  String hrZoneObsVolumeDown(int pct);

  /// No description provided for @hrZoneObsVolumeSteady.
  ///
  /// In en, this message translates to:
  /// **'Training time stayed about the same.'**
  String get hrZoneObsVolumeSteady;

  /// No description provided for @hrZoneObsHardUpVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Time in Z4+Z5 rose while total training time rose as well.'**
  String get hrZoneObsHardUpVolumeUp;

  /// No description provided for @hrZoneObsHardUpVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Time in Z4+Z5 rose while total training time fell.'**
  String get hrZoneObsHardUpVolumeDown;

  /// No description provided for @hrZoneObsHardUpVolumeSteady.
  ///
  /// In en, this message translates to:
  /// **'Time in Z4+Z5 rose at about the same training time.'**
  String get hrZoneObsHardUpVolumeSteady;

  /// No description provided for @hrZoneObsHardDown.
  ///
  /// In en, this message translates to:
  /// **'Time in Z4+Z5 fell.'**
  String get hrZoneObsHardDown;

  /// No description provided for @hrZoneObsEasyShareUp.
  ///
  /// In en, this message translates to:
  /// **'Easy time (Z1+Z2) is a larger share of the heart rate time.'**
  String get hrZoneObsEasyShareUp;

  /// No description provided for @hrZoneObsEasyShareDown.
  ///
  /// In en, this message translates to:
  /// **'Easy time (Z1+Z2) is a smaller share of the heart rate time.'**
  String get hrZoneObsEasyShareDown;

  /// No description provided for @hrZoneObsMiddleUp.
  ///
  /// In en, this message translates to:
  /// **'Time in Z3 rose.'**
  String get hrZoneObsMiddleUp;

  /// No description provided for @hrZoneObsMiddleDown.
  ///
  /// In en, this message translates to:
  /// **'Time in Z3 fell.'**
  String get hrZoneObsMiddleDown;

  /// No description provided for @hrZoneObsCoverage.
  ///
  /// In en, this message translates to:
  /// **'Heart rate coverage differs between the periods: part of a change can be missing data.'**
  String get hrZoneObsCoverage;

  /// No description provided for @hrZonePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Planned vs recorded'**
  String get hrZonePlanTitle;

  /// No description provided for @hrZoneThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get hrZoneThisWeek;

  /// No description provided for @hrZoneLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last week'**
  String get hrZoneLastWeek;

  /// No description provided for @hrZonePlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get hrZonePlanned;

  /// No description provided for @hrZoneRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get hrZoneRecorded;

  /// No description provided for @hrZonePlanCoverage.
  ///
  /// In en, this message translates to:
  /// **'Comparable: {comparable} of {total} planned sessions'**
  String hrZonePlanCoverage(int comparable, int total);

  /// No description provided for @hrZonePlanMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed: {count} (left out of the planned time)'**
  String hrZonePlanMissed(int count);

  /// No description provided for @hrZoneGapPower.
  ///
  /// In en, this message translates to:
  /// **'Planned by power: {count}'**
  String hrZoneGapPower(int count);

  /// No description provided for @hrZoneGapPace.
  ///
  /// In en, this message translates to:
  /// **'Planned by pace: {count}'**
  String hrZoneGapPace(int count);

  /// No description provided for @hrZoneGapNoHr.
  ///
  /// In en, this message translates to:
  /// **'Without heart rate targets: {count}'**
  String hrZoneGapNoHr(int count);

  /// No description provided for @hrZonePlanNone.
  ///
  /// In en, this message translates to:
  /// **'No comparable planned sessions in this week.'**
  String get hrZonePlanNone;

  /// No description provided for @hrZoneDeviation.
  ///
  /// In en, this message translates to:
  /// **'Notable difference'**
  String get hrZoneDeviation;

  /// No description provided for @hrZonePlanNote.
  ///
  /// In en, this message translates to:
  /// **'Only sessions planned in heart rate zones are compared; recorded time comes from the same sports.'**
  String get hrZonePlanNote;

  /// No description provided for @hrZoneBoundsTitle.
  ///
  /// In en, this message translates to:
  /// **'Zones used'**
  String get hrZoneBoundsTitle;

  /// No description provided for @hrZoneHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Zone limits over time'**
  String get hrZoneHistoryTitle;

  /// No description provided for @hrZoneSince.
  ///
  /// In en, this message translates to:
  /// **'from {date}'**
  String hrZoneSince(String date);

  /// No description provided for @hrZoneFromStart.
  ///
  /// In en, this message translates to:
  /// **'from the start'**
  String get hrZoneFromStart;

  /// No description provided for @polarizationEasyShare.
  ///
  /// In en, this message translates to:
  /// **'{percent} % easy'**
  String polarizationEasyShare(int percent);

  /// No description provided for @polarizationZoneTime.
  ///
  /// In en, this message translates to:
  /// **'{time} with heart rate'**
  String polarizationZoneTime(String time);

  /// No description provided for @elevationThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{meters} m this week'**
  String elevationThisWeek(String meters);

  /// No description provided for @myZones.
  ///
  /// In en, this message translates to:
  /// **'My zones'**
  String get myZones;

  /// No description provided for @myZonesHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get myZonesHeartRate;

  /// No description provided for @myZonesPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get myZonesPower;

  /// No description provided for @exerciseAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get exerciseAbout;

  /// No description provided for @exerciseMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles'**
  String get exerciseMuscles;

  /// No description provided for @exerciseNoMuscleData.
  ///
  /// In en, this message translates to:
  /// **'No muscle data for your own exercises.'**
  String get exerciseNoMuscleData;

  /// No description provided for @musclePrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get musclePrimary;

  /// No description provided for @muscleSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get muscleSecondary;

  /// No description provided for @muscleQuads.
  ///
  /// In en, this message translates to:
  /// **'Quads'**
  String get muscleQuads;

  /// No description provided for @muscleHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hamstrings'**
  String get muscleHamstrings;

  /// No description provided for @muscleGlutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscleGlutes;

  /// No description provided for @muscleCalves.
  ///
  /// In en, this message translates to:
  /// **'Calves'**
  String get muscleCalves;

  /// No description provided for @muscleAdductors.
  ///
  /// In en, this message translates to:
  /// **'Adductors'**
  String get muscleAdductors;

  /// No description provided for @muscleCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get muscleCore;

  /// No description provided for @muscleObliques.
  ///
  /// In en, this message translates to:
  /// **'Obliques'**
  String get muscleObliques;

  /// No description provided for @muscleLowerBack.
  ///
  /// In en, this message translates to:
  /// **'Lower back'**
  String get muscleLowerBack;

  /// No description provided for @muscleLats.
  ///
  /// In en, this message translates to:
  /// **'Lats'**
  String get muscleLats;

  /// No description provided for @muscleUpperBack.
  ///
  /// In en, this message translates to:
  /// **'Upper back'**
  String get muscleUpperBack;

  /// No description provided for @muscleChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscleChest;

  /// No description provided for @muscleShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscleShoulders;

  /// No description provided for @muscleTriceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscleTriceps;

  /// No description provided for @muscleBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscleBiceps;

  /// No description provided for @muscleForearms.
  ///
  /// In en, this message translates to:
  /// **'Forearms'**
  String get muscleForearms;

  /// No description provided for @pinnedNote.
  ///
  /// In en, this message translates to:
  /// **'Pinned note'**
  String get pinnedNote;

  /// No description provided for @pinnedNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Shows every time you do this exercise, in every workout.'**
  String get pinnedNoteHint;

  /// No description provided for @searchYoutube.
  ///
  /// In en, this message translates to:
  /// **'Search on YouTube'**
  String get searchYoutube;

  /// No description provided for @searchYoutubeHint.
  ///
  /// In en, this message translates to:
  /// **'Opens YouTube with the exercise name. Nothing else leaves the app.'**
  String get searchYoutubeHint;

  /// No description provided for @exerciseVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get exerciseVideos;

  /// No description provided for @exerciseVideosHint.
  ///
  /// In en, this message translates to:
  /// **'Found on YouTube by the exercise name alone. Tap one to watch it.'**
  String get exerciseVideosHint;

  /// No description provided for @workoutNote.
  ///
  /// In en, this message translates to:
  /// **'Workout note'**
  String get workoutNote;

  /// No description provided for @exerciseNoteToday.
  ///
  /// In en, this message translates to:
  /// **'Note for today'**
  String get exerciseNoteToday;

  /// No description provided for @routineNote.
  ///
  /// In en, this message translates to:
  /// **'Routine note'**
  String get routineNote;

  /// No description provided for @routineNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Shows in gym mode every time you start this workout.'**
  String get routineNoteHint;

  /// No description provided for @quickStartEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exercises yet. Add each one as you start it.'**
  String get quickStartEmpty;

  /// No description provided for @plusQuickStrength.
  ///
  /// In en, this message translates to:
  /// **'Quick strength'**
  String get plusQuickStrength;

  /// No description provided for @plusQuickStrengthHint.
  ///
  /// In en, this message translates to:
  /// **'Gym mode without a plan'**
  String get plusQuickStrengthHint;

  /// No description provided for @reflectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get reflectionTitle;

  /// No description provided for @reflectionPrompt.
  ///
  /// In en, this message translates to:
  /// **'How did it go? A few words help the coach.'**
  String get reflectionPrompt;

  /// No description provided for @reflectionFeltStrong.
  ///
  /// In en, this message translates to:
  /// **'Felt strong'**
  String get reflectionFeltStrong;

  /// No description provided for @reflectionLegsHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy legs'**
  String get reflectionLegsHeavy;

  /// No description provided for @reflectionTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get reflectionTired;

  /// No description provided for @reflectionSleptBadly.
  ///
  /// In en, this message translates to:
  /// **'Slept badly'**
  String get reflectionSleptBadly;

  /// No description provided for @reflectionPain.
  ///
  /// In en, this message translates to:
  /// **'Something hurt'**
  String get reflectionPain;

  /// No description provided for @reflectionHeat.
  ///
  /// In en, this message translates to:
  /// **'Too hot'**
  String get reflectionHeat;

  /// No description provided for @metricNoReading.
  ///
  /// In en, this message translates to:
  /// **'No reading'**
  String get metricNoReading;

  /// No description provided for @metricGapTitle.
  ///
  /// In en, this message translates to:
  /// **'No reading for {date}'**
  String metricGapTitle(String date);

  /// No description provided for @metricGapNight.
  ///
  /// In en, this message translates to:
  /// **'Nothing arrived for this night. Wear the watch or ring overnight and sync – the night appears once a source sends it.'**
  String get metricGapNight;

  /// No description provided for @metricGapDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing arrived for this day yet. Sync to fetch it; these values come from the watch during the day.'**
  String get metricGapDay;

  /// No description provided for @metricGapLast.
  ///
  /// In en, this message translates to:
  /// **'Last reading: {value} on {date}.'**
  String metricGapLast(String value, String date);

  /// No description provided for @sleepGapTitle.
  ///
  /// In en, this message translates to:
  /// **'No sleep recorded for {date}'**
  String sleepGapTitle(String date);

  /// No description provided for @coachMessage.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI message'**
  String get coachMessage;

  /// No description provided for @coachDayTitle.
  ///
  /// In en, this message translates to:
  /// **'{date} · Overview'**
  String coachDayTitle(String date);

  /// No description provided for @coachDayEmpty.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI left no briefing for this day.'**
  String get coachDayEmpty;

  /// No description provided for @coachDayKept.
  ///
  /// In en, this message translates to:
  /// **'Briefings are kept on this device for 400 days.'**
  String get coachDayKept;

  /// No description provided for @coachDayOverview.
  ///
  /// In en, this message translates to:
  /// **'Day overview ({count})'**
  String coachDayOverview(int count);

  /// No description provided for @coachDayMessages.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI messages during the day'**
  String get coachDayMessages;

  /// No description provided for @coachDayMessagesHint.
  ///
  /// In en, this message translates to:
  /// **'FjeliaPro: when your stress rises clearly or your energy runs low, today\'s values and the health summary go to Fjelia AI Pro, which leaves a short message on Home. At most 3 a day, no pushes.'**
  String get coachDayMessagesHint;

  /// No description provided for @proBriefing.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI writes the briefing'**
  String get proBriefing;

  /// No description provided for @proBriefingHint.
  ///
  /// In en, this message translates to:
  /// **'FjeliaPro: Fjelia AI Pro (the small model) writes your briefings instead of Apple Intelligence. Readiness, plan and the health summary go to Fjelia AI Pro (Mistral in the EU, OpenAI as fallback). If it does not answer, Apple Intelligence writes it as before.'**
  String get proBriefingHint;

  /// No description provided for @homeSky.
  ///
  /// In en, this message translates to:
  /// **'Weather sky on Home'**
  String get homeSky;

  /// No description provided for @homeSkyHint.
  ///
  /// In en, this message translates to:
  /// **'A soft sky at the top of Home that follows today\'s weather and the time of day.'**
  String get homeSkyHint;

  /// No description provided for @syncComputers.
  ///
  /// In en, this message translates to:
  /// **'Computers'**
  String get syncComputers;

  /// No description provided for @syncComputersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync with Fjelia on a Mac or PC'**
  String get syncComputersSubtitle;

  /// No description provided for @syncComputersFooter.
  ///
  /// In en, this message translates to:
  /// **'Your computer gets a copy of your activities, plans and health data over the local network, and through the internet if you allow it below.'**
  String get syncComputersFooter;

  /// No description provided for @syncOverInternet.
  ///
  /// In en, this message translates to:
  /// **'Sync over the internet'**
  String get syncOverInternet;

  /// No description provided for @syncOverInternetHint.
  ///
  /// In en, this message translates to:
  /// **'When your computer is not on the same network, your training goes to it through Fjelia\'s relay, end-to-end encrypted. Photos and videos wait for the local network.'**
  String get syncOverInternetHint;

  /// No description provided for @syncViaInternet.
  ///
  /// In en, this message translates to:
  /// **'Not on this network: your training goes to it through the internet.'**
  String get syncViaInternet;

  /// No description provided for @syncRelaySending.
  ///
  /// In en, this message translates to:
  /// **'Sending through the internet… {count} changes sent'**
  String syncRelaySending(int count);

  /// No description provided for @syncRelaySent.
  ///
  /// In en, this message translates to:
  /// **'Last sent through the internet {when} · {count} changes'**
  String syncRelaySent(String when, int count);

  /// No description provided for @syncPairComputer.
  ///
  /// In en, this message translates to:
  /// **'Pair with a computer'**
  String get syncPairComputer;

  /// No description provided for @syncScanHint.
  ///
  /// In en, this message translates to:
  /// **'On your computer, open Fjelia and choose Pair Phone. Then scan the code it shows.'**
  String get syncScanHint;

  /// No description provided for @syncNotAPairingCode.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a Fjelia pairing code.'**
  String get syncNotAPairingCode;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncUnpair.
  ///
  /// In en, this message translates to:
  /// **'Unpair'**
  String get syncUnpair;

  /// No description provided for @syncUnpairTitle.
  ///
  /// In en, this message translates to:
  /// **'Unpair {name}?'**
  String syncUnpairTitle(String name);

  /// No description provided for @syncUnpairMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} keeps the data it already has but gets no more changes from this phone.'**
  String syncUnpairMessage(String name);

  /// No description provided for @syncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Syncing… {count} changes sent'**
  String syncInProgress(int count);

  /// No description provided for @syncDone.
  ///
  /// In en, this message translates to:
  /// **'Up to date · {count} changes sent'**
  String syncDone(int count);

  /// No description provided for @syncUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the computer. Make sure Fjelia is open on it and both devices are on the same network.'**
  String get syncUnreachable;

  /// No description provided for @syncCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code is no longer valid. Show a new code on the computer.'**
  String get syncCodeExpired;

  /// No description provided for @syncUpdateBoth.
  ///
  /// In en, this message translates to:
  /// **'Update Fjelia on both devices, then sync again.'**
  String get syncUpdateBoth;

  /// No description provided for @syncPairAgain.
  ///
  /// In en, this message translates to:
  /// **'The computer no longer knows this phone. Pair it again.'**
  String get syncPairAgain;

  /// No description provided for @syncNoComputers.
  ///
  /// In en, this message translates to:
  /// **'No computer paired yet.'**
  String get syncNoComputers;

  /// No description provided for @syncDoneBoth.
  ///
  /// In en, this message translates to:
  /// **'Up to date · {sent} sent, {received} received'**
  String syncDoneBoth(int sent, int received);

  /// No description provided for @thresholdSourceLab.
  ///
  /// In en, this message translates to:
  /// **'Lab test'**
  String get thresholdSourceLab;

  /// No description provided for @gearTitle.
  ///
  /// In en, this message translates to:
  /// **'Gear'**
  String get gearTitle;

  /// No description provided for @gearEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add your shoes and bikes to see how far each has gone and when to replace it.'**
  String get gearEmpty;

  /// No description provided for @gearAdd.
  ///
  /// In en, this message translates to:
  /// **'Add gear'**
  String get gearAdd;

  /// No description provided for @gearEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit gear'**
  String get gearEdit;

  /// No description provided for @gearKindShoes.
  ///
  /// In en, this message translates to:
  /// **'Shoes'**
  String get gearKindShoes;

  /// No description provided for @gearKindBike.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get gearKindBike;

  /// No description provided for @gearKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get gearKindOther;

  /// No description provided for @gearName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get gearName;

  /// No description provided for @gearBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get gearBrand;

  /// No description provided for @gearStartKm.
  ///
  /// In en, this message translates to:
  /// **'Distance before Fjelia (km)'**
  String get gearStartKm;

  /// No description provided for @gearRetireAt.
  ///
  /// In en, this message translates to:
  /// **'Replace at (km)'**
  String get gearRetireAt;

  /// No description provided for @gearDefault.
  ///
  /// In en, this message translates to:
  /// **'Count every run or ride for it unless another is chosen'**
  String get gearDefault;

  /// No description provided for @gearRetire.
  ///
  /// In en, this message translates to:
  /// **'Retire'**
  String get gearRetire;

  /// No description provided for @gearUseAgain.
  ///
  /// In en, this message translates to:
  /// **'Use again'**
  String get gearUseAgain;

  /// No description provided for @gearRetired.
  ///
  /// In en, this message translates to:
  /// **'Retired'**
  String get gearRetired;

  /// No description provided for @gearLeft.
  ///
  /// In en, this message translates to:
  /// **'{km} km left of {limit}'**
  String gearLeft(int km, int limit);

  /// No description provided for @gearDue.
  ///
  /// In en, this message translates to:
  /// **'Time to replace: past {limit} km'**
  String gearDue(int limit);

  /// No description provided for @gearActivities.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 activity} other{{count} activities}}'**
  String gearActivities(int count);

  /// No description provided for @gearNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get gearNone;

  /// No description provided for @diaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get diaryTitle;

  /// No description provided for @diaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Notes you write on activities, sessions and how a workout felt appear here, all in one place.'**
  String get diaryEmpty;

  /// No description provided for @diarySearch.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get diarySearch;

  /// No description provided for @diaryKindActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity note'**
  String get diaryKindActivity;

  /// No description provided for @diaryKindSession.
  ///
  /// In en, this message translates to:
  /// **'Session note'**
  String get diaryKindSession;

  /// No description provided for @diaryKindFeeling.
  ///
  /// In en, this message translates to:
  /// **'How it felt'**
  String get diaryKindFeeling;

  /// No description provided for @diaryKindCoach.
  ///
  /// In en, this message translates to:
  /// **'Note for the coach'**
  String get diaryKindCoach;

  /// No description provided for @diaryKindAbsence.
  ///
  /// In en, this message translates to:
  /// **'Time away'**
  String get diaryKindAbsence;

  /// No description provided for @diaryKindEcg.
  ///
  /// In en, this message translates to:
  /// **'ECG note'**
  String get diaryKindEcg;

  /// No description provided for @diaryEffort.
  ///
  /// In en, this message translates to:
  /// **'Effort {n} of 10'**
  String diaryEffort(int n);

  /// No description provided for @diaryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No note contains that.'**
  String get diaryNoResults;

  /// No description provided for @labTitle.
  ///
  /// In en, this message translates to:
  /// **'Lab tests'**
  String get labTitle;

  /// No description provided for @labEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a lactate step test to find your aerobic and anaerobic thresholds.'**
  String get labEmpty;

  /// No description provided for @labEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter a test'**
  String get labEnter;

  /// No description provided for @labBike.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get labBike;

  /// No description provided for @labRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get labRun;

  /// No description provided for @labPower.
  ///
  /// In en, this message translates to:
  /// **'Power (W)'**
  String get labPower;

  /// No description provided for @labPace.
  ///
  /// In en, this message translates to:
  /// **'Pace (min:s per km)'**
  String get labPace;

  /// No description provided for @labHr.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get labHr;

  /// No description provided for @labLactate.
  ///
  /// In en, this message translates to:
  /// **'Lactate (mmol/l)'**
  String get labLactate;

  /// No description provided for @labAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get labAddStep;

  /// No description provided for @labSave.
  ///
  /// In en, this message translates to:
  /// **'Save test'**
  String get labSave;

  /// No description provided for @labLt1.
  ///
  /// In en, this message translates to:
  /// **'Aerobic threshold (LT1)'**
  String get labLt1;

  /// No description provided for @labLt2.
  ///
  /// In en, this message translates to:
  /// **'Anaerobic threshold (LT2)'**
  String get labLt2;

  /// No description provided for @labUse.
  ///
  /// In en, this message translates to:
  /// **'Use as thresholds'**
  String get labUse;

  /// No description provided for @labUsed.
  ///
  /// In en, this message translates to:
  /// **'Saved to your thresholds.'**
  String get labUsed;

  /// No description provided for @labDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete test'**
  String get labDelete;

  /// No description provided for @labTooFew.
  ///
  /// In en, this message translates to:
  /// **'At least three steps are needed.'**
  String get labTooFew;

  /// No description provided for @labExplain.
  ///
  /// In en, this message translates to:
  /// **'LT1 is where lactate first rises 0.5 mmol/l above resting; LT2 is where it starts to climb steeply. Easy training stays below LT1.'**
  String get labExplain;

  /// No description provided for @syncProgress.
  ///
  /// In en, this message translates to:
  /// **'Syncing… {sent} of {total}'**
  String syncProgress(int sent, int total);

  /// No description provided for @syncLastAt.
  ///
  /// In en, this message translates to:
  /// **'Last synced {when}'**
  String syncLastAt(String when);

  /// No description provided for @courseTitle.
  ///
  /// In en, this message translates to:
  /// **'Course'**
  String get courseTitle;

  /// No description provided for @courseAdd.
  ///
  /// In en, this message translates to:
  /// **'Add the course'**
  String get courseAdd;

  /// No description provided for @courseAddHint.
  ///
  /// In en, this message translates to:
  /// **'Many races have their course in the race library, with aid stations and cut-offs. Otherwise add the organiser\'s GPX file.'**
  String get courseAddHint;

  /// No description provided for @courseFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Find in race library'**
  String get courseFromLibrary;

  /// No description provided for @courseFromFile.
  ///
  /// In en, this message translates to:
  /// **'Open GPX file'**
  String get courseFromFile;

  /// No description provided for @courseNoLibraryCourse.
  ///
  /// In en, this message translates to:
  /// **'No course in the library'**
  String get courseNoLibraryCourse;

  /// No description provided for @courseNotFetched.
  ///
  /// In en, this message translates to:
  /// **'The organiser\'s course could not be fetched. Try again, or add the GPX file yourself.'**
  String get courseNotFetched;

  /// No description provided for @courseUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This file has no course in it.'**
  String get courseUnreadable;

  /// No description provided for @courseNoElevation.
  ///
  /// In en, this message translates to:
  /// **'This course has no heights, so its climbs can\'t be shown. Try the organiser\'s file.'**
  String get courseNoElevation;

  /// No description provided for @courseDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get courseDistance;

  /// No description provided for @courseClimb.
  ///
  /// In en, this message translates to:
  /// **'Climb'**
  String get courseClimb;

  /// No description provided for @courseDescent.
  ///
  /// In en, this message translates to:
  /// **'Descent'**
  String get courseDescent;

  /// No description provided for @courseEffort.
  ///
  /// In en, this message translates to:
  /// **'Effort'**
  String get courseEffort;

  /// No description provided for @courseEffortNote.
  ///
  /// In en, this message translates to:
  /// **'km + climb / 100 (ITRA)'**
  String get courseEffortNote;

  /// No description provided for @courseSteep.
  ///
  /// In en, this message translates to:
  /// **'Steep parts'**
  String get courseSteep;

  /// No description provided for @courseSteepNote.
  ///
  /// In en, this message translates to:
  /// **'steepest 5 % of 100 m'**
  String get courseSteepNote;

  /// No description provided for @courseHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest point'**
  String get courseHighest;

  /// No description provided for @courseClimbs.
  ///
  /// In en, this message translates to:
  /// **'Climbs'**
  String get courseClimbs;

  /// No description provided for @courseClimbsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of 50 m or more'**
  String courseClimbsCount(int count);

  /// No description provided for @courseNoClimbs.
  ///
  /// In en, this message translates to:
  /// **'No climb of 50 m or more'**
  String get courseNoClimbs;

  /// No description provided for @courseGradients.
  ///
  /// In en, this message translates to:
  /// **'Gradients'**
  String get courseGradients;

  /// No description provided for @courseBandSteepDown.
  ///
  /// In en, this message translates to:
  /// **'Steep down'**
  String get courseBandSteepDown;

  /// No description provided for @courseBandDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get courseBandDown;

  /// No description provided for @courseBandGentlyDown.
  ///
  /// In en, this message translates to:
  /// **'Gently down'**
  String get courseBandGentlyDown;

  /// No description provided for @courseBandFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get courseBandFlat;

  /// No description provided for @courseBandGentlyUp.
  ///
  /// In en, this message translates to:
  /// **'Gently up'**
  String get courseBandGentlyUp;

  /// No description provided for @courseBandUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get courseBandUp;

  /// No description provided for @courseBandSteepUp.
  ///
  /// In en, this message translates to:
  /// **'Steep up'**
  String get courseBandSteepUp;

  /// No description provided for @coursePlan.
  ///
  /// In en, this message translates to:
  /// **'Your race'**
  String get coursePlan;

  /// No description provided for @coursePlanFrom.
  ///
  /// In en, this message translates to:
  /// **'From your running on hills in the last six months'**
  String get coursePlanFrom;

  /// No description provided for @coursePlanNeedsRuns.
  ///
  /// In en, this message translates to:
  /// **'Record a few runs with altitude on hills: your time on this course is worked out from them.'**
  String get coursePlanNeedsRuns;

  /// No description provided for @courseFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get courseFinish;

  /// No description provided for @courseArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival'**
  String get courseArrival;

  /// No description provided for @courseSetStart.
  ///
  /// In en, this message translates to:
  /// **'Set start'**
  String get courseSetStart;

  /// No description provided for @courseStartAt.
  ///
  /// In en, this message translates to:
  /// **'Start {time}'**
  String courseStartAt(String time);

  /// No description provided for @courseLegTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get courseLegTo;

  /// No description provided for @courseLeg.
  ///
  /// In en, this message translates to:
  /// **'Leg'**
  String get courseLeg;

  /// No description provided for @courseTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get courseTotal;

  /// No description provided for @courseCutoff.
  ///
  /// In en, this message translates to:
  /// **'Cut-off'**
  String get courseCutoff;

  /// No description provided for @courseAhead.
  ///
  /// In en, this message translates to:
  /// **'{time} ahead'**
  String courseAhead(String time);

  /// No description provided for @courseLate.
  ///
  /// In en, this message translates to:
  /// **'{time} late'**
  String courseLate(String time);

  /// No description provided for @coursePlanNote.
  ///
  /// In en, this message translates to:
  /// **'Moving time at your pace on each grade, slowed for the length of the race, the dark and the heat you set, with your aid station stops.'**
  String get coursePlanNote;

  /// No description provided for @coursePace.
  ///
  /// In en, this message translates to:
  /// **'Your pace on hills'**
  String get coursePace;

  /// No description provided for @coursePaceNote.
  ///
  /// In en, this message translates to:
  /// **'Grade-adjusted pace {pace} · grades you ran less than 2 km on use the Minetti formula'**
  String coursePaceNote(String pace);

  /// No description provided for @courseProTeaser.
  ///
  /// In en, this message translates to:
  /// **'Your finish time, the time at each checkpoint and the margin to each cut-off, from your own running on hills.'**
  String get courseProTeaser;

  /// No description provided for @courseCheckpoints.
  ///
  /// In en, this message translates to:
  /// **'Checkpoints'**
  String get courseCheckpoints;

  /// No description provided for @courseCheckpointAdd.
  ///
  /// In en, this message translates to:
  /// **'Add checkpoint'**
  String get courseCheckpointAdd;

  /// No description provided for @courseCheckpointName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get courseCheckpointName;

  /// No description provided for @courseCutoffAfterStart.
  ///
  /// In en, this message translates to:
  /// **'Cut-off (h:mm after start)'**
  String get courseCutoffAfterStart;

  /// No description provided for @courseSetStartFirst.
  ///
  /// In en, this message translates to:
  /// **'Set the race start to enter cut-offs.'**
  String get courseSetStartFirst;

  /// No description provided for @courseReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace course'**
  String get courseReplace;

  /// No description provided for @courseRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove course'**
  String get courseRemove;

  /// No description provided for @courseSearchLibrary.
  ///
  /// In en, this message translates to:
  /// **'Race name or town'**
  String get courseSearchLibrary;

  /// No description provided for @courseNoRaceFound.
  ///
  /// In en, this message translates to:
  /// **'No race found. Try the town, or add the GPX file yourself.'**
  String get courseNoRaceFound;

  /// No description provided for @courseAidStations.
  ///
  /// In en, this message translates to:
  /// **'{count} aid stations'**
  String courseAidStations(int count);

  /// No description provided for @courseRun.
  ///
  /// In en, this message translates to:
  /// **'{km} km run'**
  String courseRun(String km);

  /// No description provided for @courseRaceDay.
  ///
  /// In en, this message translates to:
  /// **'Race day'**
  String get courseRaceDay;

  /// No description provided for @courseHigh.
  ///
  /// In en, this message translates to:
  /// **'Expected high (°C)'**
  String get courseHigh;

  /// No description provided for @courseHighNote.
  ///
  /// In en, this message translates to:
  /// **'Above 15 °C each degree slows the daylight by about 0.55 % (0.34–0.77 %, Wegelin & Hoffman 2011).'**
  String get courseHighNote;

  /// No description provided for @courseNight.
  ///
  /// In en, this message translates to:
  /// **'Slower in the dark'**
  String get courseNight;

  /// No description provided for @courseNightNote.
  ///
  /// In en, this message translates to:
  /// **'Your own estimate: how much slower you run with a headlamp.'**
  String get courseNightNote;

  /// No description provided for @courseStop.
  ///
  /// In en, this message translates to:
  /// **'Minutes at each aid station'**
  String get courseStop;

  /// No description provided for @courseInDark.
  ///
  /// In en, this message translates to:
  /// **'{time} in the dark'**
  String courseInDark(String time);

  /// No description provided for @courseFuelPerHour.
  ///
  /// In en, this message translates to:
  /// **'{carbs} g carbohydrate, {fluid} ml, {sodium} mg sodium per hour'**
  String courseFuelPerHour(int carbs, int fluid, int sodium);

  /// No description provided for @courseLegFuel.
  ///
  /// In en, this message translates to:
  /// **'{carbs} g · {litres} l'**
  String courseLegFuel(int carbs, String litres);

  /// No description provided for @courseReadiness.
  ///
  /// In en, this message translates to:
  /// **'Ready for this course?'**
  String get courseReadiness;

  /// No description provided for @courseReadinessNote.
  ///
  /// In en, this message translates to:
  /// **'Your last eight weeks of running next to what the course asks for.'**
  String get courseReadinessNote;

  /// No description provided for @courseLongestRun.
  ///
  /// In en, this message translates to:
  /// **'Longest run'**
  String get courseLongestRun;

  /// No description provided for @courseWeekClimb.
  ///
  /// In en, this message translates to:
  /// **'Most climbing in a week'**
  String get courseWeekClimb;

  /// No description provided for @courseBiggestClimb.
  ///
  /// In en, this message translates to:
  /// **'Biggest climb in one go'**
  String get courseBiggestClimb;

  /// No description provided for @courseBiggestDescent.
  ///
  /// In en, this message translates to:
  /// **'Biggest descent in one go'**
  String get courseBiggestDescent;

  /// No description provided for @courseVersus.
  ///
  /// In en, this message translates to:
  /// **'{you} · course {course}'**
  String courseVersus(String you, String course);

  /// No description provided for @courseResult.
  ///
  /// In en, this message translates to:
  /// **'As planned and as run'**
  String get courseResult;

  /// No description provided for @courseResultNote.
  ///
  /// In en, this message translates to:
  /// **'Each checkpoint at the same share of your watch\'s distance as of the course\'s.'**
  String get courseResultNote;

  /// No description provided for @courseFaster.
  ///
  /// In en, this message translates to:
  /// **'{time} faster'**
  String courseFaster(String time);

  /// No description provided for @courseSlower.
  ///
  /// In en, this message translates to:
  /// **'{time} slower'**
  String courseSlower(String time);

  /// No description provided for @crewCard.
  ///
  /// In en, this message translates to:
  /// **'Crew card'**
  String get crewCard;

  /// No description provided for @crewCheckpoint.
  ///
  /// In en, this message translates to:
  /// **'Checkpoint'**
  String get crewCheckpoint;

  /// No description provided for @crewUpDown.
  ///
  /// In en, this message translates to:
  /// **'Up / down'**
  String get crewUpDown;

  /// No description provided for @crewDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get crewDue;

  /// No description provided for @crewHandOver.
  ///
  /// In en, this message translates to:
  /// **'Hand over for the next leg'**
  String get crewHandOver;

  /// No description provided for @crewStart.
  ///
  /// In en, this message translates to:
  /// **'Start {time}'**
  String crewStart(String time);

  /// No description provided for @crewFinishRange.
  ///
  /// In en, this message translates to:
  /// **'Finish {time} ({from}–{to})'**
  String crewFinishRange(String time, String from, String to);

  /// No description provided for @crewFuel.
  ///
  /// In en, this message translates to:
  /// **'{carbs} g carbohydrate · {litres} l · {sodium} mg sodium'**
  String crewFuel(int carbs, String litres, int sodium);

  /// No description provided for @crewFooter.
  ///
  /// In en, this message translates to:
  /// **'Planned with Fjelia from my own running on hills.'**
  String get crewFooter;

  /// No description provided for @messagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesTitle;

  /// No description provided for @messagesEmpty.
  ///
  /// In en, this message translates to:
  /// **'You and your coach meet when this phone syncs with the coach\'s computer nearby. Then you can write to each other from anywhere.'**
  String get messagesEmpty;

  /// No description provided for @messagesNoThreads.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get messagesNoThreads;

  /// No description provided for @messagesWriteTo.
  ///
  /// In en, this message translates to:
  /// **'Write to {name}'**
  String messagesWriteTo(String name);

  /// No description provided for @messagesYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get messagesYourName;

  /// No description provided for @messagesYourNameHelp.
  ///
  /// In en, this message translates to:
  /// **'The name your coach and group see.'**
  String get messagesYourNameHelp;

  /// No description provided for @messagesHint.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messagesHint;

  /// No description provided for @messagesSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get messagesSend;

  /// No description provided for @messagesWaiting.
  ///
  /// In en, this message translates to:
  /// **'waiting to send'**
  String get messagesWaiting;

  /// No description provided for @messagesLeaveGroup.
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get messagesLeaveGroup;

  /// No description provided for @messagesGone.
  ///
  /// In en, this message translates to:
  /// **'You are no longer in this group.'**
  String get messagesGone;

  /// No description provided for @messagesYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get messagesYou;

  /// No description provided for @messagesStarted.
  ///
  /// In en, this message translates to:
  /// **'{who} started \"{title}\"'**
  String messagesStarted(String who, String title);

  /// No description provided for @messagesAdded.
  ///
  /// In en, this message translates to:
  /// **'{who} added {names}'**
  String messagesAdded(String who, String names);

  /// No description provided for @messagesRemoved.
  ///
  /// In en, this message translates to:
  /// **'{who} removed {names}'**
  String messagesRemoved(String who, String names);

  /// No description provided for @messagesLeft.
  ///
  /// In en, this message translates to:
  /// **'{who} left'**
  String messagesLeft(String who);

  /// No description provided for @messagesRenamed.
  ///
  /// In en, this message translates to:
  /// **'{who} renamed the group \"{title}\"'**
  String messagesRenamed(String who, String title);

  /// No description provided for @messagesPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Encrypted on this phone for each device in the conversation. Fjelia\'s server only passes messages on and cannot read them.'**
  String get messagesPrivacy;

  /// No description provided for @messagesRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get messagesRecovery;

  /// No description provided for @messagesRecoveryMake.
  ///
  /// In en, this message translates to:
  /// **'Make a new recovery code'**
  String get messagesRecoveryMake;

  /// No description provided for @messagesRecoveryHelp.
  ///
  /// In en, this message translates to:
  /// **'If this phone is lost, a new one continues as you with this code: your coach, your groups, your messages to come. A new code stops the old one.'**
  String get messagesRecoveryHelp;

  /// No description provided for @messagesRecoveryShown.
  ///
  /// In en, this message translates to:
  /// **'Write this code down or keep it in your password manager. It is shown only now.'**
  String get messagesRecoveryShown;

  /// No description provided for @messagesRecoveryUnreachable.
  ///
  /// In en, this message translates to:
  /// **'No connection to Fjelia\'s server. Try again later.'**
  String get messagesRecoveryUnreachable;

  /// No description provided for @messagesRestore.
  ///
  /// In en, this message translates to:
  /// **'I have a recovery code'**
  String get messagesRestore;

  /// No description provided for @messagesRestoreHint.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get messagesRestoreHint;

  /// No description provided for @messagesRestoreWrong.
  ///
  /// In en, this message translates to:
  /// **'This code was not found or does not fit.'**
  String get messagesRestoreWrong;

  /// No description provided for @messagesCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get messagesCopy;

  /// No description provided for @messagesDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get messagesDone;

  /// No description provided for @coachingTitle.
  ///
  /// In en, this message translates to:
  /// **'Coaching'**
  String get coachingTitle;

  /// No description provided for @coachingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your coach and what they see'**
  String get coachingSubtitle;

  /// No description provided for @coachingNone.
  ///
  /// In en, this message translates to:
  /// **'No coach yet. When a coach invites you, open their link here.'**
  String get coachingNone;

  /// No description provided for @coachingJoin.
  ///
  /// In en, this message translates to:
  /// **'Join a coach'**
  String get coachingJoin;

  /// No description provided for @coachingJoinHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste the invitation link your coach sent you.'**
  String get coachingJoinHelp;

  /// No description provided for @coachingNotInvite.
  ///
  /// In en, this message translates to:
  /// **'This is not a Fjelia coaching invitation.'**
  String get coachingNotInvite;

  /// No description provided for @coachingOwnInvite.
  ///
  /// In en, this message translates to:
  /// **'This invitation is your own.'**
  String get coachingOwnInvite;

  /// No description provided for @coachingCoachUnknown.
  ///
  /// In en, this message translates to:
  /// **'This coach\'s devices are not known yet. Ask them to open Fjelia, then try again.'**
  String get coachingCoachUnknown;

  /// No description provided for @coachingUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Fjelia\'s server cannot be reached. Try again when you are online.'**
  String get coachingUnreachable;

  /// No description provided for @coachingConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Be coached by {name}?'**
  String coachingConsentTitle(String name);

  /// No description provided for @coachingConsentIntro.
  ///
  /// In en, this message translates to:
  /// **'{name} invited you. Choose what {name} may see. You can change it or end coaching at any time.'**
  String coachingConsentIntro(String name);

  /// No description provided for @coachingConsentHealth.
  ///
  /// In en, this message translates to:
  /// **'Health, ECG and nutrition are health data: they reach {name} only if you turn them on.'**
  String coachingConsentHealth(String name);

  /// No description provided for @coachingConsentPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Encrypted on this phone for {name}\'s devices. Fjelia\'s server passes it on and cannot read it.'**
  String coachingConsentPrivacy(String name);

  /// No description provided for @coachingConsentCode.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s screen shows this code. Read it to them, in person or by phone:'**
  String coachingConsentCode(String name);

  /// No description provided for @coachingConsentShare.
  ///
  /// In en, this message translates to:
  /// **'Share and send'**
  String get coachingConsentShare;

  /// No description provided for @coachingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get coachingCancel;

  /// No description provided for @coachingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get coachingContinue;

  /// No description provided for @coachingReadCode.
  ///
  /// In en, this message translates to:
  /// **'Read this code to {name}: {code}. Once {name} accepts, they see what you chose.'**
  String coachingReadCode(String name, String code);

  /// No description provided for @coachingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to accept'**
  String coachingWaiting(String name);

  /// No description provided for @coachingSince.
  ///
  /// In en, this message translates to:
  /// **'Coached since {date}'**
  String coachingSince(String date);

  /// No description provided for @coachingEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended {date}'**
  String coachingEnded(String date);

  /// No description provided for @coachingShares.
  ///
  /// In en, this message translates to:
  /// **'What {name} sees'**
  String coachingShares(String name);

  /// No description provided for @coachingEnd.
  ///
  /// In en, this message translates to:
  /// **'End coaching'**
  String get coachingEnd;

  /// No description provided for @coachingEndConfirm.
  ///
  /// In en, this message translates to:
  /// **'End coaching with {name}?'**
  String coachingEndConfirm(String name);

  /// No description provided for @coachingEndBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing new reaches {name}. What they already received stays with them.'**
  String coachingEndBody(String name);

  /// No description provided for @coachingEndAction.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get coachingEndAction;

  /// No description provided for @coachingScopePlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get coachingScopePlan;

  /// No description provided for @coachingScopeActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get coachingScopeActivities;

  /// No description provided for @coachingScopeHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get coachingScopeHealth;

  /// No description provided for @coachingScopeEcg.
  ///
  /// In en, this message translates to:
  /// **'ECG'**
  String get coachingScopeEcg;

  /// No description provided for @coachingScopeNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get coachingScopeNutrition;

  /// No description provided for @coachingScopeAiCoach.
  ///
  /// In en, this message translates to:
  /// **'FjeliaAI notes'**
  String get coachingScopeAiCoach;

  /// No description provided for @coachingScopeMedia.
  ///
  /// In en, this message translates to:
  /// **'Photos and files'**
  String get coachingScopeMedia;

  /// No description provided for @messagesChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get messagesChoosePhoto;

  /// No description provided for @messagesRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get messagesRemovePhoto;

  /// No description provided for @messagesRelayProblem.
  ///
  /// In en, this message translates to:
  /// **'Fjelia\'s server cannot pass messages right now. They wait on this phone and go out by themselves once it can.'**
  String get messagesRelayProblem;

  /// No description provided for @sessionComments.
  ///
  /// In en, this message translates to:
  /// **'Comments with your coach'**
  String get sessionComments;

  /// No description provided for @sessionCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Write to your coach about this session'**
  String get sessionCommentHint;

  /// No description provided for @coachingConsentAssistant.
  ///
  /// In en, this message translates to:
  /// **'{name} is an assistant coach: sees what you share and can comment, but does not change your plan.'**
  String coachingConsentAssistant(String name);

  /// No description provided for @tabFjeliaAi.
  ///
  /// In en, this message translates to:
  /// **'FJELIA AI'**
  String get tabFjeliaAi;

  /// No description provided for @messagesShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get messagesShare;

  /// No description provided for @messagesSavePhoto.
  ///
  /// In en, this message translates to:
  /// **'Save to Photos'**
  String get messagesSavePhoto;

  /// No description provided for @messagesPhotoSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to Photos.'**
  String get messagesPhotoSaved;

  /// No description provided for @messagesPhotoNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved. Fjelia may need permission to add photos (Settings › Fjelia › Photos).'**
  String get messagesPhotoNotSaved;

  /// No description provided for @coachingAi.
  ///
  /// In en, this message translates to:
  /// **'Let FjeliaAI analyse it for {name}'**
  String coachingAi(String name);

  /// No description provided for @coachingAiHelp.
  ///
  /// In en, this message translates to:
  /// **'Your shared data then goes to an AI provider through Fjelia, only when {name} asks FjeliaAI about you. Off unless you turn it on.'**
  String coachingAiHelp(String name);

  /// No description provided for @coachPlanChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} changed your plan'**
  String coachPlanChangedTitle(String name);

  /// No description provided for @coachPlanAdded.
  ///
  /// In en, this message translates to:
  /// **'Added: {title}, {day}'**
  String coachPlanAdded(String title, String day);

  /// No description provided for @coachPlanMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved: {title}, {from} → {to}'**
  String coachPlanMoved(String title, String from, String to);

  /// No description provided for @coachPlanChanged.
  ///
  /// In en, this message translates to:
  /// **'Changed: {title}, {day}'**
  String coachPlanChanged(String title, String day);

  /// No description provided for @coachPlanRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed: {title}, {day}'**
  String coachPlanRemoved(String title, String day);

  /// No description provided for @coachPlanGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get coachPlanGotIt;

  /// No description provided for @coachPlanReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get coachPlanReply;

  /// No description provided for @notificationChannelMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get notificationChannelMessages;

  /// No description provided for @relayNotificationPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get relayNotificationPhoto;

  /// No description provided for @coachingRecoveryNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep a recovery code'**
  String get coachingRecoveryNudgeTitle;

  /// No description provided for @coachingRecoveryNudge.
  ///
  /// In en, this message translates to:
  /// **'If you lose this phone, the code brings your coaching links and conversations to a new one. Nobody else can restore them for you.'**
  String get coachingRecoveryNudge;

  /// No description provided for @coachingNothingSent.
  ///
  /// In en, this message translates to:
  /// **'Nothing sent yet'**
  String get coachingNothingSent;

  /// No description provided for @coachingLastSent.
  ///
  /// In en, this message translates to:
  /// **'Last sent {when}'**
  String coachingLastSent(String when);

  /// No description provided for @coachingSharingChanged.
  ///
  /// In en, this message translates to:
  /// **'Sharing changed {day}'**
  String coachingSharingChanged(String day);

  /// No description provided for @findCoachAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask to be coached'**
  String get findCoachAsk;

  /// No description provided for @findCoachReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get findCoachReport;

  /// No description provided for @findCoachReported.
  ///
  /// In en, this message translates to:
  /// **'Thanks, someone at Fjelia will look at it.'**
  String get findCoachReported;

  /// No description provided for @messagesTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get messagesTakePhoto;

  /// No description provided for @findCoachQualifications.
  ///
  /// In en, this message translates to:
  /// **'Licenses & qualifications'**
  String get findCoachQualifications;

  /// No description provided for @findCoachQualificationsNote.
  ///
  /// In en, this message translates to:
  /// **'As the coach states them; not checked by Fjelia.'**
  String get findCoachQualificationsNote;

  /// No description provided for @directoryOrder.
  ///
  /// In en, this message translates to:
  /// **'Order: coaches taking athletes first, then shuffled anew every day. Nobody pays for a place.'**
  String get directoryOrder;

  /// No description provided for @coachingMyCoaches.
  ///
  /// In en, this message translates to:
  /// **'My coaches'**
  String get coachingMyCoaches;

  /// No description provided for @askSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get askSend;

  /// No description provided for @askNoteHint.
  ///
  /// In en, this message translates to:
  /// **'A few words for {name}: your goal, your experience (optional)'**
  String askNoteHint(String name);

  /// No description provided for @askSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get askSentTitle;

  /// No description provided for @askSentBody.
  ///
  /// In en, this message translates to:
  /// **'{name} has your request now. You will get a message as soon as {name} says yes; until then {name} waits under My coaches.'**
  String askSentBody(String name);

  /// No description provided for @payPaypal.
  ///
  /// In en, this message translates to:
  /// **'PayPal'**
  String get payPaypal;

  /// No description provided for @payCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get payCard;

  /// No description provided for @payTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get payTransfer;

  /// No description provided for @payInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get payInvoice;

  /// No description provided for @payOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get payOther;

  /// No description provided for @coachPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment: {methods}'**
  String coachPayment(String methods);

  /// No description provided for @safePayTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay safely'**
  String get safePayTitle;

  /// No description provided for @safePayBody.
  ///
  /// In en, this message translates to:
  /// **'Fjelia handles no money: you pay your coach directly. Pay month by month, never large sums in advance, and prefer payment with buyer protection (PayPal goods and services, card).'**
  String get safePayBody;

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified by Fjelia'**
  String get verifiedBadge;

  /// No description provided for @coachingMayChange.
  ///
  /// In en, this message translates to:
  /// **'What {name} may change'**
  String coachingMayChange(String name);

  /// No description provided for @coachingWritePlan.
  ///
  /// In en, this message translates to:
  /// **'Sessions, races, absences'**
  String get coachingWritePlan;

  /// No description provided for @coachingWriteActivities.
  ///
  /// In en, this message translates to:
  /// **'Title, sport, strength logs'**
  String get coachingWriteActivities;

  /// No description provided for @coachingWriteHealth.
  ///
  /// In en, this message translates to:
  /// **'Heart-rate zones and thresholds'**
  String get coachingWriteHealth;

  /// No description provided for @addCoach.
  ///
  /// In en, this message translates to:
  /// **'Add your coach'**
  String get addCoach;

  /// No description provided for @addCoachTile.
  ///
  /// In en, this message translates to:
  /// **'With the code from your coach'**
  String get addCoachTile;

  /// No description provided for @addCoachHelp.
  ///
  /// In en, this message translates to:
  /// **'Your coach gives you their coach code. Enter it to see who it is and ask them to coach you.'**
  String get addCoachHelp;

  /// No description provided for @addCoachCode.
  ///
  /// In en, this message translates to:
  /// **'Coach code'**
  String get addCoachCode;

  /// No description provided for @addCoachFind.
  ///
  /// In en, this message translates to:
  /// **'Find coach'**
  String get addCoachFind;

  /// No description provided for @addCoachNotFound.
  ///
  /// In en, this message translates to:
  /// **'No coach has this code. Check it with your coach.'**
  String get addCoachNotFound;

  /// No description provided for @addCoachUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Fjelia cannot be reached right now. Try again later.'**
  String get addCoachUnreachable;

  /// No description provided for @addCoachForCoaches.
  ///
  /// In en, this message translates to:
  /// **'Are you a coach? Fjelia for Mac gives you your coach code.'**
  String get addCoachForCoaches;

  /// No description provided for @inviteCoachTitle.
  ///
  /// In en, this message translates to:
  /// **'Your coach isn\'t on Fjelia yet?'**
  String get inviteCoachTitle;

  /// No description provided for @inviteCoach.
  ///
  /// In en, this message translates to:
  /// **'Invite your coach'**
  String get inviteCoach;

  /// No description provided for @inviteCoachText.
  ///
  /// In en, this message translates to:
  /// **'I train with Fjelia and would like you to coach me with it. It\'s free for me, Fjelia takes nothing of your fees, and you see my training data directly. Here\'s how it works: {link}'**
  String inviteCoachText(String link);

  /// No description provided for @coachingEndForget.
  ///
  /// In en, this message translates to:
  /// **'Also ask {name} to delete my data'**
  String coachingEndForget(String name);

  /// No description provided for @bestPowerRide.
  ///
  /// In en, this message translates to:
  /// **'Best power, ride'**
  String get bestPowerRide;

  /// No description provided for @bestPowerYears.
  ///
  /// In en, this message translates to:
  /// **'{year} against {last}'**
  String bestPowerYears(String year, String last);

  /// No description provided for @criticalPowerLine.
  ///
  /// In en, this message translates to:
  /// **'Critical power {cp} W · W′ {wPrime} kJ this year'**
  String criticalPowerLine(String cp, String wPrime);

  /// No description provided for @addCoachOwnCode.
  ///
  /// In en, this message translates to:
  /// **'That is your own coach code. Give it to your athletes.'**
  String get addCoachOwnCode;

  /// No description provided for @btwopBleConnection.
  ///
  /// In en, this message translates to:
  /// **'Direct Bluetooth connection'**
  String get btwopBleConnection;

  /// No description provided for @btwopConnectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth import for WHOOP bands (unofficial)'**
  String get btwopConnectionTitle;

  /// No description provided for @btwopBleIntro.
  ///
  /// In en, this message translates to:
  /// **'Sync stored sensor history directly from your WHOOP strap. No WHOOP account or internet connection is needed.'**
  String get btwopBleIntro;

  /// No description provided for @btwopPairingHint.
  ///
  /// In en, this message translates to:
  /// **'Disconnect the WHOOP app and other devices first. Put your strap in pairing mode and keep it nearby. If pairing fails, check Bluetooth permission and any old pairing in your phone’s Bluetooth settings.'**
  String get btwopPairingHint;

  /// No description provided for @btwopLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last completed sync: {date}'**
  String btwopLastSync(String date);

  /// No description provided for @btwopDeepData.
  ///
  /// In en, this message translates to:
  /// **'Enable additional WHOOP 5 data'**
  String get btwopDeepData;

  /// No description provided for @btwopDeepDataHint.
  ///
  /// In en, this message translates to:
  /// **'On the next sync, writes persistent sensor settings to the strap. Turning this switch off does not undo earlier changes.'**
  String get btwopDeepDataHint;

  /// No description provided for @btwopSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get btwopSyncNow;

  /// No description provided for @btwopScanning.
  ///
  /// In en, this message translates to:
  /// **'Searching for WHOOP…'**
  String get btwopScanning;

  /// No description provided for @btwopConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting and pairing…'**
  String get btwopConnecting;

  /// No description provided for @btwopSyncProgress.
  ///
  /// In en, this message translates to:
  /// **'Saving history. Frames: {frames}; heart-rate samples: {samples}.'**
  String btwopSyncProgress(int frames, int samples);

  /// No description provided for @btwopSyncComplete.
  ///
  /// In en, this message translates to:
  /// **'Transfer finished. Saved frames: {frames}; heart-rate samples: {samples}.'**
  String btwopSyncComplete(int frames, int samples);

  /// No description provided for @btwopSyncError.
  ///
  /// In en, this message translates to:
  /// **'Sync did not finish. Check Bluetooth, wear the strap, close the WHOOP app and retry. Stored chunks are kept; unconfirmed history is requested again.'**
  String get btwopSyncError;

  /// No description provided for @btwopBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery: {percent}%'**
  String btwopBattery(int percent);

  /// No description provided for @btwopScan.
  ///
  /// In en, this message translates to:
  /// **'Find WHOOP'**
  String get btwopScan;

  /// No description provided for @btwopDataLimits.
  ///
  /// In en, this message translates to:
  /// **'Heart rate is shown live and recognized history is added to your heart-rate chart. All history frames, including R-R and raw sensors, are kept locally for later decoding. Sleep stages, SpO₂ and recovery are not calculated yet. Raw history stays on this device.'**
  String get btwopDataLimits;

  /// No description provided for @btwopNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No WHOOP found. Put it in pairing mode and try again.'**
  String get btwopNoDevices;

  /// No description provided for @sleepReference.
  ///
  /// In en, this message translates to:
  /// **'SLEEP REFERENCE'**
  String get sleepReference;

  /// No description provided for @sleepDeviceEstimate.
  ///
  /// In en, this message translates to:
  /// **'DEVICE ESTIMATE'**
  String get sleepDeviceEstimate;

  /// No description provided for @sleepReferenceHistory.
  ///
  /// In en, this message translates to:
  /// **'Automatic comparison from {nights} previous nights; not a measured personal sleep need.'**
  String sleepReferenceHistory(int nights);

  /// No description provided for @sleepReferenceDefault.
  ///
  /// In en, this message translates to:
  /// **'8 h reference while fewer than 14 nights are recorded.'**
  String get sleepReferenceDefault;

  /// No description provided for @sleepReferenceCaution.
  ///
  /// In en, this message translates to:
  /// **'A longer night does not establish full recovery after repeated short sleep.'**
  String get sleepReferenceCaution;

  /// No description provided for @sleepOwnModel.
  ///
  /// In en, this message translates to:
  /// **'Fjelia sleep orientation'**
  String get sleepOwnModel;

  /// No description provided for @sleepModelMissingTime.
  ///
  /// In en, this message translates to:
  /// **'Sleep onset is missing; using the historical reference.'**
  String get sleepModelMissingTime;

  /// No description provided for @sleepModelSparse.
  ///
  /// In en, this message translates to:
  /// **'Too little comparable history; using the reference.'**
  String get sleepModelSparse;

  /// No description provided for @sleepModelIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Sleep/wake history has gaps; using the historical reference.'**
  String get sleepModelIncomplete;

  /// No description provided for @sleepModelAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Experimental adjustment from your sleep/wake history.'**
  String get sleepModelAdjusted;

  /// No description provided for @sleepModelTime.
  ///
  /// In en, this message translates to:
  /// **'Comparison for sleep starting {time}.'**
  String sleepModelTime(String time);

  /// No description provided for @sleepModelRange.
  ///
  /// In en, this message translates to:
  /// **'Model range: {lower}–{upper}.'**
  String sleepModelRange(String lower, String upper);

  /// No description provided for @sleepModelCoverage.
  ///
  /// In en, this message translates to:
  /// **'Sleep/wake coverage in the preceding 24 h: {percent}%.'**
  String sleepModelCoverage(int percent);

  /// No description provided for @sleepModelCalibration.
  ///
  /// In en, this message translates to:
  /// **'Suitable calibration nights: {nights}.'**
  String sleepModelCalibration(int nights);

  /// No description provided for @sleepModelUncalibrated.
  ///
  /// In en, this message translates to:
  /// **'Personal calibration is incomplete; the model uses its reference state.'**
  String get sleepModelUncalibrated;

  /// No description provided for @sleepModelSourceChanged.
  ///
  /// In en, this message translates to:
  /// **'A source change interrupted personal calibration.'**
  String get sleepModelSourceChanged;

  /// No description provided for @sleepModelLimited.
  ///
  /// In en, this message translates to:
  /// **'The estimate reached the model limit.'**
  String get sleepModelLimited;

  /// No description provided for @sleepModelShortNights.
  ///
  /// In en, this message translates to:
  /// **'{short} of {count} recorded nights in the past 7 days were below reference.'**
  String sleepModelShortNights(int short, int count);

  /// No description provided for @sleepModelDeviceComparison.
  ///
  /// In en, this message translates to:
  /// **'Device estimate: {duration}.'**
  String sleepModelDeviceComparison(String duration);

  /// No description provided for @hiloArchiveDescription.
  ///
  /// In en, this message translates to:
  /// **'Research archive of Hilo BLE frames and manufacturer BP/HR results. Recordings can span many frames. Results stay unassigned until explicitly linked. Local blood pressure calculation is not available yet.'**
  String get hiloArchiveDescription;

  /// No description provided for @hiloArchiveExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export full archive (JSON)'**
  String get hiloArchiveExportJson;

  /// No description provided for @hiloArchiveExportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Export HEX / BP / HR table (Markdown)'**
  String get hiloArchiveExportMarkdown;

  /// No description provided for @hiloArchiveImportJson.
  ///
  /// In en, this message translates to:
  /// **'Import archive or recording annotations (JSON)'**
  String get hiloArchiveImportJson;

  /// No description provided for @hiloArchiveBackupHint.
  ///
  /// In en, this message translates to:
  /// **'This separate research database is not included in the normal app backup or device sync. Keep the full JSON export as its backup. Storage failures are reported here; the production Hilo sync continues unchanged.'**
  String get hiloArchiveBackupHint;

  /// No description provided for @chestStrapReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Wear your chest strap'**
  String get chestStrapReminderTitle;

  /// No description provided for @chestStrapReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Today’s plan includes a DFA α1 workout. Wear your chest strap to record beat-to-beat RR intervals; optical wrist sensors cannot provide the data needed.'**
  String get chestStrapReminderBody;

  /// No description provided for @hiloCalibrationTitle.
  ///
  /// In en, this message translates to:
  /// **'BP measurement (offline)'**
  String get hiloCalibrationTitle;

  /// No description provided for @hiloMeasureNowTitle.
  ///
  /// In en, this message translates to:
  /// **'Measure blood pressure'**
  String get hiloMeasureNowTitle;

  /// No description provided for @hiloMeasureNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the cuff and the wearables; three rounds a minute apart, kept on this phone'**
  String get hiloMeasureNowSubtitle;

  /// No description provided for @hiloMeasureReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to measure.'**
  String get hiloMeasureReady;

  /// No description provided for @hiloMeasureRound.
  ///
  /// In en, this message translates to:
  /// **'Measurement {round} of {count}'**
  String hiloMeasureRound(int round, int count);

  /// No description provided for @hiloMeasurePause.
  ///
  /// In en, this message translates to:
  /// **'Next measurement in {seconds} s. Sit still, arm relaxed.'**
  String hiloMeasurePause(int seconds);

  /// No description provided for @hiloMeasureAverage.
  ///
  /// In en, this message translates to:
  /// **'Average {systolic}/{diastolic} mmHg'**
  String hiloMeasureAverage(int systolic, int diastolic);

  /// No description provided for @hiloBusyRetry.
  ///
  /// In en, this message translates to:
  /// **'Hilo is busy, probably syncing. Trying again in {seconds} s.'**
  String hiloBusyRetry(int seconds);

  /// No description provided for @hiloDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get hiloDevicesTitle;

  /// No description provided for @hiloDevicePod.
  ///
  /// In en, this message translates to:
  /// **'Pod'**
  String get hiloDevicePod;

  /// No description provided for @hiloDeviceCuff.
  ///
  /// In en, this message translates to:
  /// **'Cuff'**
  String get hiloDeviceCuff;

  /// No description provided for @hiloDeviceNotPaired.
  ///
  /// In en, this message translates to:
  /// **'Not paired'**
  String get hiloDeviceNotPaired;

  /// No description provided for @hiloDevicesRole.
  ///
  /// In en, this message translates to:
  /// **'The pod records the pulse wave, the cuff measures the pressure. Together they set the level of the offline estimate.'**
  String get hiloDevicesRole;

  /// No description provided for @hiloCalibrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pod and cuff together, kept on this phone'**
  String get hiloCalibrationSubtitle;

  /// No description provided for @hiloCalibrationRequired.
  ///
  /// In en, this message translates to:
  /// **'Pair the pod and the cuff in Connections first.'**
  String get hiloCalibrationRequired;

  /// No description provided for @hiloCalibrationReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to calibrate'**
  String get hiloCalibrationReady;

  /// No description provided for @hiloCalibrationPreparing.
  ///
  /// In en, this message translates to:
  /// **'Connecting the pod and cuff…'**
  String get hiloCalibrationPreparing;

  /// No description provided for @hiloCalibrationQuality.
  ///
  /// In en, this message translates to:
  /// **'Checking the pod signal…'**
  String get hiloCalibrationQuality;

  /// No description provided for @hiloCalibrationCountdown.
  ///
  /// In en, this message translates to:
  /// **'Next measurement in {seconds} s'**
  String hiloCalibrationCountdown(int seconds);

  /// No description provided for @hiloCalibrationRound.
  ///
  /// In en, this message translates to:
  /// **'Measurement {round} of 3'**
  String hiloCalibrationRound(int round);

  /// No description provided for @hiloCalibrationUploading.
  ///
  /// In en, this message translates to:
  /// **'Sending the paired measurements to Hilo…'**
  String get hiloCalibrationUploading;

  /// No description provided for @hiloCalibrationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Hilo accepted the calibration.'**
  String get hiloCalibrationSuccess;

  /// No description provided for @hiloCalibrationAttention.
  ///
  /// In en, this message translates to:
  /// **'Hilo requests another step. Open the Hilo app for instructions.'**
  String get hiloCalibrationAttention;

  /// No description provided for @hiloCalibrationStopped.
  ///
  /// In en, this message translates to:
  /// **'Measurement stopped.'**
  String get hiloCalibrationStopped;

  /// No description provided for @hiloCalibrationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Calibration is not available in this build.'**
  String get hiloCalibrationUnavailable;

  /// No description provided for @hiloCalibrationUnsupportedCuff.
  ///
  /// In en, this message translates to:
  /// **'The cuff returned an unsupported measurement format. Use the Hilo app to calibrate.'**
  String get hiloCalibrationUnsupportedCuff;

  /// No description provided for @hiloCalibrationBusy.
  ///
  /// In en, this message translates to:
  /// **'A Hilo operation is already running. Wait for it to finish.'**
  String get hiloCalibrationBusy;

  /// No description provided for @hiloCalibrationSignal.
  ///
  /// In en, this message translates to:
  /// **'Movement or poor signal detected. Check the fit, sit still and try again.'**
  String get hiloCalibrationSignal;

  /// No description provided for @hiloCalibrationError.
  ///
  /// In en, this message translates to:
  /// **'The measurement failed. Check Bluetooth and the devices, then try again.'**
  String get hiloCalibrationError;

  /// No description provided for @hiloResearchTitle.
  ///
  /// In en, this message translates to:
  /// **'24 h BP measurement (offline)'**
  String get hiloResearchTitle;

  /// No description provided for @hiloResearchCount.
  ///
  /// In en, this message translates to:
  /// **'Stored on this phone: {count}'**
  String hiloResearchCount(int count);

  /// No description provided for @hiloResearchMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measure now'**
  String get hiloResearchMeasure;

  /// No description provided for @hiloResearchSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone.'**
  String get hiloResearchSaved;

  /// No description provided for @hiloResearchSeries.
  ///
  /// In en, this message translates to:
  /// **'Automatic: a measurement every hour for 24 hours. It goes on with the screen locked or in another app: while it runs, Fjelia keeps a coarse location session open (blue indicator; no position is used). Keep the phone near the pod and cuff, ideally on the charger.'**
  String get hiloResearchSeries;

  /// No description provided for @hiloResearchSeriesActive.
  ///
  /// In en, this message translates to:
  /// **'Measuring every hour until {time}'**
  String hiloResearchSeriesActive(String time);

  /// No description provided for @hiloResearchSeriesStart.
  ///
  /// In en, this message translates to:
  /// **'Start 24 h calibration'**
  String get hiloResearchSeriesStart;

  /// No description provided for @hiloResearchSeriesStop.
  ///
  /// In en, this message translates to:
  /// **'Stop measuring'**
  String get hiloResearchSeriesStop;

  /// No description provided for @hiloResearchNext.
  ///
  /// In en, this message translates to:
  /// **'Next measurement: {time}'**
  String hiloResearchNext(String time);

  /// No description provided for @hiloResearchProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} good pairs, {blocks} of 8 three-hour blocks covered'**
  String hiloResearchProgress(int done, int blocks);

  /// No description provided for @hiloResearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pod and cuff every hour for 24 hours, kept on this phone'**
  String get hiloResearchSubtitle;

  /// No description provided for @hiloAutoNextIn.
  ///
  /// In en, this message translates to:
  /// **'Next measurement in {time}'**
  String hiloAutoNextIn(String time);

  /// No description provided for @hiloAutoOff.
  ///
  /// In en, this message translates to:
  /// **'Not running. Start it below.'**
  String get hiloAutoOff;

  /// No description provided for @hiloStepRecording.
  ///
  /// In en, this message translates to:
  /// **'The pod records your pulse: {seconds} s left. Keep still.'**
  String hiloStepRecording(int seconds);

  /// No description provided for @hiloStepCountdown.
  ///
  /// In en, this message translates to:
  /// **'Measurement {round} of 3 starts in {seconds} s. Sit still, arm relaxed.'**
  String hiloStepCountdown(int round, int seconds);

  /// No description provided for @hiloStepCountdownSingle.
  ///
  /// In en, this message translates to:
  /// **'The measurement starts in {seconds} s. Sit still, arm relaxed.'**
  String hiloStepCountdownSingle(int seconds);

  /// No description provided for @hiloStepMeasuring.
  ///
  /// In en, this message translates to:
  /// **'The cuff inflates while the pod measures: about {seconds} s left. Don\'t move or talk.'**
  String hiloStepMeasuring(int seconds);

  /// No description provided for @hiloStepFinishing.
  ///
  /// In en, this message translates to:
  /// **'Almost done: the cuff is releasing…'**
  String get hiloStepFinishing;

  /// No description provided for @bluetoothDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth devices'**
  String get bluetoothDevicesTitle;

  /// No description provided for @bpCuffLegend.
  ///
  /// In en, this message translates to:
  /// **'Cuff reading'**
  String get bpCuffLegend;

  /// No description provided for @bpCuffAverage.
  ///
  /// In en, this message translates to:
  /// **'Cuff {systolic}/{diastolic} mmHg · {count, plural, one{{count} reading} other{{count} readings}}'**
  String bpCuffAverage(int systolic, int diastolic, int count);

  /// No description provided for @briefingSourceOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On device'**
  String get briefingSourceOnDevice;

  /// No description provided for @briefingSourceRules.
  ///
  /// In en, this message translates to:
  /// **'Fjelia rules'**
  String get briefingSourceRules;

  /// No description provided for @sleepStagesNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'This device records when you sleep, not your sleep stages.'**
  String get sleepStagesNotMeasured;

  /// No description provided for @hrvByDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep HRV by device'**
  String get hrvByDeviceTitle;

  /// No description provided for @hrvByDeviceNote.
  ///
  /// In en, this message translates to:
  /// **'Each device measures HRV its own way, so each line is compared only with itself. The bracelet\'s value is estimated from the pulse at the wrist.'**
  String get hrvByDeviceNote;

  /// No description provided for @hrvNightCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 night} other{{count} nights}}'**
  String hrvNightCount(int count);

  /// No description provided for @bpOfflineLegend.
  ///
  /// In en, this message translates to:
  /// **'Offline estimate'**
  String get bpOfflineLegend;

  /// No description provided for @bpOfflineAverage.
  ///
  /// In en, this message translates to:
  /// **'Offline {systolic}/{diastolic} mmHg · {count, plural, one{{count} recording} other{{count} recordings}}'**
  String bpOfflineAverage(int systolic, int diastolic, int count);

  /// No description provided for @bpHiloReferenceLegend.
  ///
  /// In en, this message translates to:
  /// **'Hilo (reference)'**
  String get bpHiloReferenceLegend;

  /// No description provided for @bpHiloReferenceAverage.
  ///
  /// In en, this message translates to:
  /// **'Hilo {systolic}/{diastolic} mmHg · {count, plural, one{{count} reading} other{{count} readings}}'**
  String bpHiloReferenceAverage(int systolic, int diastolic, int count);

  /// No description provided for @recCameraSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed from the iPhone camera'**
  String get recCameraSpeed;

  /// No description provided for @recCameraSpeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Experimental: the phone on the console, its camera on the belt. Tap to place where it measures.'**
  String get recCameraSpeedHelp;

  /// No description provided for @recCameraMeasuring.
  ///
  /// In en, this message translates to:
  /// **'Camera measuring'**
  String get recCameraMeasuring;

  /// No description provided for @recCameraFinding.
  ///
  /// In en, this message translates to:
  /// **'Camera: finding the belt'**
  String get recCameraFinding;

  /// No description provided for @recCameraLost.
  ///
  /// In en, this message translates to:
  /// **'Camera: belt not in view'**
  String get recCameraLost;

  /// No description provided for @offlineBpCalibrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline calibration'**
  String get offlineBpCalibrationTitle;

  /// No description provided for @offlineBpCalibrate.
  ///
  /// In en, this message translates to:
  /// **'Calibrate'**
  String get offlineBpCalibrate;

  /// No description provided for @offlineBpCheckPushTitle.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure check'**
  String get offlineBpCheckPushTitle;

  /// No description provided for @offlineBpCheckPushBody.
  ///
  /// In en, this message translates to:
  /// **'Measure once with cuff and pod to check the offline calibration.'**
  String get offlineBpCheckPushBody;

  /// No description provided for @offlineBpCalibratePushTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline calibration expired'**
  String get offlineBpCalibratePushTitle;

  /// No description provided for @offlineBpCalibratePushBody.
  ///
  /// In en, this message translates to:
  /// **'Three measurements with cuff and pod, or a 24 h measurement, calibrate it again.'**
  String get offlineBpCalibratePushBody;

  /// No description provided for @bpNotWornLegend.
  ///
  /// In en, this message translates to:
  /// **'Not worn'**
  String get bpNotWornLegend;

  /// No description provided for @bpNoPulseLegend.
  ///
  /// In en, this message translates to:
  /// **'Worn, no pulse read'**
  String get bpNoPulseLegend;

  /// No description provided for @bpNightDippingPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent} % lower at night'**
  String bpNightDippingPercent(String percent);

  /// No description provided for @strengthLastTime.
  ///
  /// In en, this message translates to:
  /// **'Last time ({date}): {result}'**
  String strengthLastTime(String date, String result);

  /// No description provided for @strengthRestOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest is over'**
  String get strengthRestOverTitle;

  /// No description provided for @strengthRestOverBody.
  ///
  /// In en, this message translates to:
  /// **'Next: {next}'**
  String strengthRestOverBody(String next);

  /// No description provided for @strengthRestNotify.
  ///
  /// In en, this message translates to:
  /// **'Notify me when rest is over'**
  String get strengthRestNotify;

  /// No description provided for @strengthRestTarget.
  ///
  /// In en, this message translates to:
  /// **'Target {time}'**
  String strengthRestTarget(String time);

  /// No description provided for @strengthRestLess.
  ///
  /// In en, this message translates to:
  /// **'15 s less'**
  String get strengthRestLess;

  /// No description provided for @strengthRestMore.
  ///
  /// In en, this message translates to:
  /// **'15 s more'**
  String get strengthRestMore;

  /// No description provided for @strengthRecordNew.
  ///
  /// In en, this message translates to:
  /// **'New personal record: {records}'**
  String strengthRecordNew(String records);

  /// No description provided for @strengthRecordHeaviest.
  ///
  /// In en, this message translates to:
  /// **'heaviest weight'**
  String get strengthRecordHeaviest;

  /// No description provided for @strengthRecordOneRm.
  ///
  /// In en, this message translates to:
  /// **'best estimated 1RM'**
  String get strengthRecordOneRm;

  /// No description provided for @strengthRecordVolume.
  ///
  /// In en, this message translates to:
  /// **'best set volume'**
  String get strengthRecordVolume;

  /// No description provided for @strengthRecordCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 personal record} other{{count} personal records}}'**
  String strengthRecordCount(int count);

  /// No description provided for @zwiftExport.
  ///
  /// In en, this message translates to:
  /// **'Export for Zwift, Incyclist, MyWhoosh (.zwo)'**
  String get zwiftExport;

  /// No description provided for @zwiftExportNote.
  ///
  /// In en, this message translates to:
  /// **'A file the trainer app imports; power as a share of your FTP.'**
  String get zwiftExportNote;

  /// No description provided for @ecgZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get ecgZoomIn;

  /// No description provided for @ecgZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get ecgZoomOut;

  /// No description provided for @courseWeatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather along the course'**
  String get courseWeatherTitle;

  /// No description provided for @courseWeatherNone.
  ///
  /// In en, this message translates to:
  /// **'No forecast yet for race day: it comes about two weeks before.'**
  String get courseWeatherNone;

  /// No description provided for @courseWeatherHeadwind.
  ///
  /// In en, this message translates to:
  /// **'headwind {kmh} km/h'**
  String courseWeatherHeadwind(int kmh);

  /// No description provided for @courseWeatherTailwind.
  ///
  /// In en, this message translates to:
  /// **'tailwind {kmh} km/h'**
  String courseWeatherTailwind(int kmh);

  /// No description provided for @courseWeatherCrosswind.
  ///
  /// In en, this message translates to:
  /// **'crosswind {kmh} km/h'**
  String courseWeatherCrosswind(int kmh);

  /// No description provided for @courseWeatherDark.
  ///
  /// In en, this message translates to:
  /// **'dark'**
  String get courseWeatherDark;

  /// No description provided for @bpNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get bpNow;

  /// No description provided for @bpTileRange.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get bpTileRange;

  /// No description provided for @bpTileNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get bpTileNight;

  /// No description provided for @bpSourceOffline.
  ///
  /// In en, this message translates to:
  /// **'offline'**
  String get bpSourceOffline;

  /// No description provided for @bpPulse.
  ///
  /// In en, this message translates to:
  /// **'pulse {bpm}'**
  String bpPulse(int bpm);

  /// No description provided for @garminPushActive.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications active'**
  String get garminPushActive;

  /// No description provided for @garminPushLastActivity.
  ///
  /// In en, this message translates to:
  /// **'last activity received {when}'**
  String garminPushLastActivity(String when);

  /// No description provided for @garminPushSettingUp.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications: setting up…'**
  String get garminPushSettingUp;

  /// No description provided for @garminPushWaiting.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications: waiting for the next Garmin sync'**
  String get garminPushWaiting;

  /// No description provided for @garminPushNeedsPro.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications need FjeliaPro'**
  String get garminPushNeedsPro;

  /// No description provided for @garminPushRefused.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications: the server refused ({code}), trying again'**
  String garminPushRefused(int code);

  /// No description provided for @garminPushNoLogin.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications: Garmin login missing, sign in to Garmin again'**
  String get garminPushNoLogin;

  /// No description provided for @garminPushOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications: another Garmin account, setting up again'**
  String get garminPushOtherAccount;

  /// No description provided for @garminPushUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Activity notifications: not available in this build'**
  String get garminPushUnsupported;

  /// No description provided for @livePublish.
  ///
  /// In en, this message translates to:
  /// **'Publish live activity'**
  String get livePublish;

  /// No description provided for @livePublishHelp.
  ///
  /// In en, this message translates to:
  /// **'Off: nothing is sent. On: people follow you on a map at races.fjelia.com.'**
  String get livePublishHelp;

  /// No description provided for @livePublishNote.
  ///
  /// In en, this message translates to:
  /// **'Your position and track go out every 300 m, at least every 5 minutes, at once on start, pause and finish. Without a connection they wait on the phone. Heart rate and other health data are never sent.'**
  String get livePublishNote;

  /// No description provided for @liveTitle.
  ///
  /// In en, this message translates to:
  /// **'Live activity'**
  String get liveTitle;

  /// No description provided for @liveRaceToday.
  ///
  /// In en, this message translates to:
  /// **'Race today'**
  String get liveRaceToday;

  /// No description provided for @liveWithRoute.
  ///
  /// In en, this message translates to:
  /// **'with course'**
  String get liveWithRoute;

  /// No description provided for @liveOwnActivity.
  ///
  /// In en, this message translates to:
  /// **'Own activity'**
  String get liveOwnActivity;

  /// No description provided for @liveName.
  ///
  /// In en, this message translates to:
  /// **'Activity name'**
  String get liveName;

  /// No description provided for @liveDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get liveDescription;

  /// No description provided for @livePlannedKm.
  ///
  /// In en, this message translates to:
  /// **'Planned distance in km (optional)'**
  String get livePlannedKm;

  /// No description provided for @liveExpectedFinish.
  ///
  /// In en, this message translates to:
  /// **'Expected finish (optional)'**
  String get liveExpectedFinish;

  /// No description provided for @liveAddGpx.
  ///
  /// In en, this message translates to:
  /// **'Add a GPX route (optional)'**
  String get liveAddGpx;

  /// No description provided for @liveGpxAdded.
  ///
  /// In en, this message translates to:
  /// **'Route: {km} km'**
  String liveGpxAdded(String km);

  /// No description provided for @liveGpxUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This file has no route.'**
  String get liveGpxUnreadable;

  /// No description provided for @liveVisibility.
  ///
  /// In en, this message translates to:
  /// **'Who can see it'**
  String get liveVisibility;

  /// No description provided for @liveVisibilityPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get liveVisibilityPublic;

  /// No description provided for @liveVisibilityUnlisted.
  ///
  /// In en, this message translates to:
  /// **'Link only'**
  String get liveVisibilityUnlisted;

  /// No description provided for @liveVisibilityPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get liveVisibilityPrivate;

  /// No description provided for @liveVisibilityPublicHelp.
  ///
  /// In en, this message translates to:
  /// **'On its link, on race pages and in the list of live races'**
  String get liveVisibilityPublicHelp;

  /// No description provided for @liveVisibilityUnlistedHelp.
  ///
  /// In en, this message translates to:
  /// **'Only people who have the link'**
  String get liveVisibilityUnlistedHelp;

  /// No description provided for @liveVisibilityPrivateHelp.
  ///
  /// In en, this message translates to:
  /// **'Only you; the link shows nothing'**
  String get liveVisibilityPrivateHelp;

  /// No description provided for @liveStart.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get liveStart;

  /// No description provided for @liveConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Publish your location?'**
  String get liveConsentTitle;

  /// No description provided for @liveConsentBody.
  ///
  /// In en, this message translates to:
  /// **'While you record, Fjelia sends your position and track to races.fjelia.com, with your display name and picture. Heart rate and other health data are never sent. You decide who can see it, and you can stop, hide or delete it at any time. No account is needed.'**
  String get liveConsentBody;

  /// No description provided for @liveConsentAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get liveConsentAgree;

  /// No description provided for @liveDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get liveDisplayName;

  /// No description provided for @liveStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Starts with the recording'**
  String get liveStatusWaiting;

  /// No description provided for @liveStatusSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get liveStatusSending;

  /// No description provided for @liveStatusSynced.
  ///
  /// In en, this message translates to:
  /// **'Sent {time}'**
  String liveStatusSynced(String time);

  /// No description provided for @liveNextSync.
  ///
  /// In en, this message translates to:
  /// **'next about {time}'**
  String liveNextSync(String time);

  /// No description provided for @liveStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Kept on the phone and sent later.'**
  String get liveStatusOffline;

  /// No description provided for @liveStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Not sent: {error}'**
  String liveStatusFailed(String error);

  /// No description provided for @liveShare.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get liveShare;

  /// No description provided for @liveStop.
  ///
  /// In en, this message translates to:
  /// **'Stop publishing'**
  String get liveStop;

  /// No description provided for @liveStopConfirm.
  ///
  /// In en, this message translates to:
  /// **'The page disappears for everyone at once. Your recording goes on.'**
  String get liveStopConfirm;

  /// No description provided for @liveProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Tracking Profile'**
  String get liveProfileTitle;

  /// No description provided for @liveAvatarChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose picture'**
  String get liveAvatarChoose;

  /// No description provided for @liveAvatarRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove picture'**
  String get liveAvatarRemove;

  /// No description provided for @liveAvatarHelp.
  ///
  /// In en, this message translates to:
  /// **'Without a picture your initials are shown. Pictures are made small and lose their location and camera data.'**
  String get liveAvatarHelp;

  /// No description provided for @liveTrackColor.
  ///
  /// In en, this message translates to:
  /// **'Track colour'**
  String get liveTrackColor;

  /// No description provided for @liveColorAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get liveColorAuto;

  /// No description provided for @liveDefaults.
  ///
  /// In en, this message translates to:
  /// **'Defaults'**
  String get liveDefaults;

  /// No description provided for @liveDefaultOn.
  ///
  /// In en, this message translates to:
  /// **'Publish by default'**
  String get liveDefaultOn;

  /// No description provided for @liveDefaultOnHelp.
  ///
  /// In en, this message translates to:
  /// **'The switch is on when you start an outdoor recording.'**
  String get liveDefaultOnHelp;

  /// No description provided for @liveDefaultVisibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get liveDefaultVisibility;

  /// No description provided for @livePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get livePrivacy;

  /// No description provided for @liveHideEnds.
  ///
  /// In en, this message translates to:
  /// **'Hide start and finish'**
  String get liveHideEnds;

  /// No description provided for @liveHideEndsOff.
  ///
  /// In en, this message translates to:
  /// **'Shown'**
  String get liveHideEndsOff;

  /// No description provided for @liveMetres.
  ///
  /// In en, this message translates to:
  /// **'{m} m'**
  String liveMetres(int m);

  /// No description provided for @liveRetention.
  ///
  /// In en, this message translates to:
  /// **'Keep activities'**
  String get liveRetention;

  /// No description provided for @liveRetainDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String liveRetainDays(int days);

  /// No description provided for @liveRetainForever.
  ///
  /// In en, this message translates to:
  /// **'Until I delete them'**
  String get liveRetainForever;

  /// No description provided for @liveZones.
  ///
  /// In en, this message translates to:
  /// **'Privacy zones'**
  String get liveZones;

  /// No description provided for @liveZonesHelp.
  ///
  /// In en, this message translates to:
  /// **'Nothing inside a zone is ever sent.'**
  String get liveZonesHelp;

  /// No description provided for @liveZoneAddHere.
  ///
  /// In en, this message translates to:
  /// **'Add a zone around my location'**
  String get liveZoneAddHere;

  /// No description provided for @liveZoneRadius.
  ///
  /// In en, this message translates to:
  /// **'{m} m around {place}'**
  String liveZoneRadius(int m, String place);

  /// No description provided for @liveNoLocation.
  ///
  /// In en, this message translates to:
  /// **'Your location is not available.'**
  String get liveNoLocation;

  /// No description provided for @liveOpenList.
  ///
  /// In en, this message translates to:
  /// **'Open live races'**
  String get liveOpenList;

  /// No description provided for @liveDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all live data'**
  String get liveDeleteAll;

  /// No description provided for @liveDeleteAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete your live profile, picture and every published activity and track from races.fjelia.com?'**
  String get liveDeleteAllConfirm;

  /// No description provided for @liveDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get liveDeleted;

  /// No description provided for @liveProfileNote.
  ///
  /// In en, this message translates to:
  /// **'No Fjelia account is needed. The profile on races.fjelia.com is made with your first publication; only this phone can change or delete it.'**
  String get liveProfileNote;

  /// No description provided for @proBenefitLive.
  ///
  /// In en, this message translates to:
  /// **'Live tracking: others follow your race on a map'**
  String get proBenefitLive;

  /// No description provided for @liveProTeaser.
  ///
  /// In en, this message translates to:
  /// **'With FjeliaPro, others follow your race or ride live on a map at races.fjelia.com.'**
  String get liveProTeaser;

  /// No description provided for @btwopClearStrap.
  ///
  /// In en, this message translates to:
  /// **'Clear history on the strap'**
  String get btwopClearStrap;

  /// No description provided for @btwopClearStrapHint.
  ///
  /// In en, this message translates to:
  /// **'For a used strap: Fjelia reads the history stored on the strap once and confirms it without keeping anything, so the strap deletes it. Keep the strap close until it is done.'**
  String get btwopClearStrapHint;

  /// No description provided for @btwopClearStrapConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear the history on the strap? It cannot be restored.'**
  String get btwopClearStrapConfirm;

  /// No description provided for @btwopClearOnPair.
  ///
  /// In en, this message translates to:
  /// **'Discard the strap\'s earlier history when pairing'**
  String get btwopClearOnPair;

  /// No description provided for @btwopClearComplete.
  ///
  /// In en, this message translates to:
  /// **'History on the strap cleared; {frames} data packets discarded.'**
  String btwopClearComplete(int frames);

  /// No description provided for @btwopClearProgress.
  ///
  /// In en, this message translates to:
  /// **'Clearing the strap\'s history; nothing is saved. Data packets discarded: {frames}.'**
  String btwopClearProgress(int frames);

  /// No description provided for @btwopDeleteOlder.
  ///
  /// In en, this message translates to:
  /// **'Delete earlier strap data on this phone…'**
  String get btwopDeleteOlder;

  /// No description provided for @btwopDeleteOlderHint.
  ///
  /// In en, this message translates to:
  /// **'For data a used strap brought along: removes its heart rate before this time from your charts, and its raw history on this phone. Data from other devices stays.'**
  String get btwopDeleteOlderHint;

  /// No description provided for @btwopDeleteOlderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the strap\'s data from before {time}?'**
  String btwopDeleteOlderConfirm(String time);

  /// No description provided for @btwopDeletedOlder.
  ///
  /// In en, this message translates to:
  /// **'Deleted: {count} heart-rate values.'**
  String btwopDeletedOlder(int count);

  /// Chart legend for experimental blood pressure estimated from WHOOP optical data
  ///
  /// In en, this message translates to:
  /// **'WHOOP (research)'**
  String get bpBtwopLegend;

  /// No description provided for @bpBtwopUncheckedShow.
  ///
  /// In en, this message translates to:
  /// **'Show unchecked estimate'**
  String get bpBtwopUncheckedShow;

  /// No description provided for @bpBtwopUncheckedNote.
  ///
  /// In en, this message translates to:
  /// **'Research only: not stored, not in the summary or Status, not sent to the Mac.'**
  String get bpBtwopUncheckedNote;

  /// No description provided for @bpBtwopUncheckedLegend.
  ///
  /// In en, this message translates to:
  /// **'WHOOP (unchecked)'**
  String get bpBtwopUncheckedLegend;

  /// No description provided for @rhrByDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep resting heart rate by device'**
  String get rhrByDeviceTitle;

  /// No description provided for @rhrByDeviceNote.
  ///
  /// In en, this message translates to:
  /// **'Each device measures resting heart rate its own way, so each line is compared only with itself.'**
  String get rhrByDeviceNote;

  /// No description provided for @noRhrReadingsInThis.
  ///
  /// In en, this message translates to:
  /// **'No resting heart rate in this period'**
  String get noRhrReadingsInThis;

  /// No description provided for @btwopWhoopWarnTitle.
  ///
  /// In en, this message translates to:
  /// **'WHOOP users: don\'t reconnect to the WHOOP app'**
  String get btwopWhoopWarnTitle;

  /// No description provided for @btwopWhoopWarnBody.
  ///
  /// In en, this message translates to:
  /// **'If you use OpenStrap or another open-source app, or may switch to one later, do not reconnect your strap to the official WHOOP app. It can install firmware updates automatically. Uninstall or disable the WHOOP app so it cannot update your strap.'**
  String get btwopWhoopWarnBody;

  /// No description provided for @btwopWhoopWarnFirmware.
  ///
  /// In en, this message translates to:
  /// **'Reports on WHOOP 5.0 / MG firmware 50.43.1.0 and 50.43.2.0 describe blocked data access. Bluetooth can still connect. OpenStrap cannot issue the WHOOP-signed membership token that unlocks affected straps. A fix is being worked on, but there is none yet.'**
  String get btwopWhoopWarnFirmware;

  /// No description provided for @otherCuffMeasureNow.
  ///
  /// In en, this message translates to:
  /// **'Measure with your cuff now'**
  String get otherCuffMeasureNow;

  /// No description provided for @otherCuffEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter the cuff\'s reading'**
  String get otherCuffEnter;

  /// No description provided for @otherCuffSave.
  ///
  /// In en, this message translates to:
  /// **'Save reading'**
  String get otherCuffSave;

  /// No description provided for @otherCuffOptical.
  ///
  /// In en, this message translates to:
  /// **'Optical data (uses battery)'**
  String get otherCuffOptical;

  /// No description provided for @bpMeasureCuff.
  ///
  /// In en, this message translates to:
  /// **'Cuff'**
  String get bpMeasureCuff;

  /// No description provided for @bpMeasureCuffHilo.
  ///
  /// In en, this message translates to:
  /// **'Hilo cuff'**
  String get bpMeasureCuffHilo;

  /// No description provided for @bpMeasureCuffOther.
  ///
  /// In en, this message translates to:
  /// **'Other cuff (type in)'**
  String get bpMeasureCuffOther;

  /// No description provided for @bpMeasureAlong.
  ///
  /// In en, this message translates to:
  /// **'Also measuring'**
  String get bpMeasureAlong;

  /// No description provided for @bpMeasureCuffNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get bpMeasureCuffNone;

  /// No description provided for @bpMeasureWith.
  ///
  /// In en, this message translates to:
  /// **'Measure with {device} now'**
  String bpMeasureWith(String device);

  /// No description provided for @bpMeasureFetch.
  ///
  /// In en, this message translates to:
  /// **'Get the reading from {device}'**
  String bpMeasureFetch(String device);

  /// No description provided for @bpMeasureFetchNone.
  ///
  /// In en, this message translates to:
  /// **'No new reading on the monitor yet. Measure, then try again.'**
  String get bpMeasureFetchNone;

  /// No description provided for @bpBtwopTitle.
  ///
  /// In en, this message translates to:
  /// **'WHOOP calibration'**
  String get bpBtwopTitle;

  /// No description provided for @bpBtwopWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the strap\'s data…'**
  String get bpBtwopWaiting;

  /// No description provided for @bpBtwopDone.
  ///
  /// In en, this message translates to:
  /// **'Calibrated and checked: the strap\'s blood pressure is shown.'**
  String get bpBtwopDone;

  /// No description provided for @bpBtwopFlat.
  ///
  /// In en, this message translates to:
  /// **'Calibrated, but the estimate does not vary yet. Measurements on other days help.'**
  String get bpBtwopFlat;

  /// No description provided for @bpBtwopSessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more measurement with cuff and strap, on a day not measured yet} other{{count} more measurements with cuff and strap, each on its own day}}'**
  String bpBtwopSessions(int count);

  /// No description provided for @bpBtwopTeacher.
  ///
  /// In en, this message translates to:
  /// **'Hilo pairs: {have} of {need}. They come by themselves while the pod and the strap measure at the same time.'**
  String bpBtwopTeacher(int have, int need);

  /// No description provided for @bpBtwop247.
  ///
  /// In en, this message translates to:
  /// **'WHOOP around the clock'**
  String get bpBtwop247;

  /// No description provided for @bpBtwop247Hint.
  ///
  /// In en, this message translates to:
  /// **'Every 30 min by day, every 60 min at night, 2 min each; a paired Hilo pod measures along.'**
  String get bpBtwop247Hint;

  /// No description provided for @bpBtwop247Next.
  ///
  /// In en, this message translates to:
  /// **'On: next window at {time}'**
  String bpBtwop247Next(String time);

  /// No description provided for @bpBtwopPreparing.
  ///
  /// In en, this message translates to:
  /// **'Switching on the strap\'s optical data…'**
  String get bpBtwopPreparing;

  /// No description provided for @bpBtwopScore.
  ///
  /// In en, this message translates to:
  /// **'Off by {estimate} mmHg on average in {count} checks; your cuff\'s mean alone: {baseline} mmHg.'**
  String bpBtwopScore(String estimate, int count, String baseline);

  /// No description provided for @bpBtwopNotBetter.
  ///
  /// In en, this message translates to:
  /// **'Checked, but not yet closer to the cuff than its mean alone, so it is not shown. More measurements help.'**
  String get bpBtwopNotBetter;

  /// No description provided for @hrPickerLive.
  ///
  /// In en, this message translates to:
  /// **'{bpm} bpm'**
  String hrPickerLive(int bpm);

  /// No description provided for @hrPickerNoSignal.
  ///
  /// In en, this message translates to:
  /// **'No pulse'**
  String get hrPickerNoSignal;

  /// No description provided for @hrPickerEcgNote.
  ///
  /// In en, this message translates to:
  /// **'The ECG needs the H10: another device switches the ECG off.'**
  String get hrPickerEcgNote;

  /// No description provided for @backupMediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Include photos and videos?'**
  String get backupMediaTitle;

  /// No description provided for @backupMediaMessage.
  ///
  /// In en, this message translates to:
  /// **'Your photos and videos take {size}. Without them the backup is much smaller. Restored on this phone, they stay; on a new phone they are missing.'**
  String backupMediaMessage(String size);

  /// No description provided for @backupWithMedia.
  ///
  /// In en, this message translates to:
  /// **'With photos and videos'**
  String get backupWithMedia;

  /// No description provided for @backupWithoutMedia.
  ///
  /// In en, this message translates to:
  /// **'Without photos and videos'**
  String get backupWithoutMedia;

  /// No description provided for @bioAgeYoungerThan.
  ///
  /// In en, this message translates to:
  /// **'{years} years younger than your age'**
  String bioAgeYoungerThan(String years);

  /// No description provided for @bioAgeOlderThan.
  ///
  /// In en, this message translates to:
  /// **'{years} years above your age'**
  String bioAgeOlderThan(String years);

  /// No description provided for @bioAgeSameAsAge.
  ///
  /// In en, this message translates to:
  /// **'Like your age'**
  String get bioAgeSameAsAge;

  /// No description provided for @bioAgeRange.
  ///
  /// In en, this message translates to:
  /// **'Range {low}–{high} years'**
  String bioAgeRange(String low, String high);

  /// No description provided for @bioAgeChange4Weeks.
  ///
  /// In en, this message translates to:
  /// **'{change} years in 4 weeks'**
  String bioAgeChange4Weeks(String change);

  /// No description provided for @fitnessAgeLine.
  ///
  /// In en, this message translates to:
  /// **'Fitness age from VO₂max: {age}'**
  String fitnessAgeLine(String age);

  /// No description provided for @bioAgeYoungerShort.
  ///
  /// In en, this message translates to:
  /// **'{years} years younger'**
  String bioAgeYoungerShort(String years);

  /// No description provided for @bioAgeOlderShort.
  ///
  /// In en, this message translates to:
  /// **'{years} years older'**
  String bioAgeOlderShort(String years);

  /// No description provided for @calendarAge.
  ///
  /// In en, this message translates to:
  /// **'Calendar age'**
  String get calendarAge;

  /// No description provided for @ageYearsUnit.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get ageYearsUnit;

  /// No description provided for @proposalMoveLine.
  ///
  /// In en, this message translates to:
  /// **'{title} → {day}'**
  String proposalMoveLine(String title, String day);

  /// No description provided for @proposalSwapInLine.
  ///
  /// In en, this message translates to:
  /// **'Today instead: {title}'**
  String proposalSwapInLine(String title);

  /// No description provided for @revisionMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get revisionMoved;

  /// No description provided for @bpCuffShort.
  ///
  /// In en, this message translates to:
  /// **'Cuff'**
  String get bpCuffShort;

  /// No description provided for @loadWeekN.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String loadWeekN(String week);

  /// No description provided for @loadWeekDay.
  ///
  /// In en, this message translates to:
  /// **'Week {week}, day {day} of 7'**
  String loadWeekDay(String week, String day);

  /// No description provided for @loadNothingYet.
  ///
  /// In en, this message translates to:
  /// **'{where}: no activity on record yet.'**
  String loadNothingYet(String where);

  /// No description provided for @loadTotal.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}.'**
  String loadTotal(String where, String amount);

  /// No description provided for @loadSoFar.
  ///
  /// In en, this message translates to:
  /// **'{amount} so far'**
  String loadSoFar(String amount);

  /// No description provided for @loadSameSameDays.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}, about the same as the same days last week.'**
  String loadSameSameDays(String where, String amount);

  /// No description provided for @loadSameWeekBefore.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}, about the same as the week before.'**
  String loadSameWeekBefore(String where, String amount);

  /// No description provided for @loadAboveSameDays.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}, {percent} above the same days last week.'**
  String loadAboveSameDays(String where, String amount, String percent);

  /// No description provided for @loadAboveWeekBefore.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}, {percent} above the week before.'**
  String loadAboveWeekBefore(String where, String amount, String percent);

  /// No description provided for @loadBelowSameDays.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}, {percent} below the same days last week.'**
  String loadBelowSameDays(String where, String amount, String percent);

  /// No description provided for @loadBelowWeekBefore.
  ///
  /// In en, this message translates to:
  /// **'{where}: {amount}, {percent} below the week before.'**
  String loadBelowWeekBefore(String where, String amount, String percent);

  /// No description provided for @loadPoints.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get loadPoints;

  /// No description provided for @loadRemainingToMax.
  ///
  /// In en, this message translates to:
  /// **'{amount} remaining until the recommended maximum'**
  String loadRemainingToMax(String amount);

  /// No description provided for @loadAboveMax.
  ///
  /// In en, this message translates to:
  /// **'{amount} above the recommended maximum'**
  String loadAboveMax(String amount);

  /// No description provided for @loadLimitLegend.
  ///
  /// In en, this message translates to:
  /// **'10% limit'**
  String get loadLimitLegend;

  /// No description provided for @loadThisWeekSoFar.
  ///
  /// In en, this message translates to:
  /// **'this week (so far)'**
  String get loadThisWeekSoFar;

  /// No description provided for @loadSelectedWeek.
  ///
  /// In en, this message translates to:
  /// **'selected week'**
  String get loadSelectedWeek;

  /// No description provided for @loadSoFarParen.
  ///
  /// In en, this message translates to:
  /// **'(so far)'**
  String get loadSoFarParen;

  /// No description provided for @a11yRising.
  ///
  /// In en, this message translates to:
  /// **'rising'**
  String get a11yRising;

  /// No description provided for @a11yFalling.
  ///
  /// In en, this message translates to:
  /// **'falling'**
  String get a11yFalling;

  /// No description provided for @a11ySteady.
  ///
  /// In en, this message translates to:
  /// **'steady'**
  String get a11ySteady;

  /// No description provided for @a11yOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Opens details'**
  String get a11yOpenDetails;

  /// No description provided for @briefingLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get briefingLocal;

  /// No description provided for @briefingLocalHint.
  ///
  /// In en, this message translates to:
  /// **'On this device: nothing leaves the phone, no tokens.'**
  String get briefingLocalHint;

  /// No description provided for @briefingCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get briefingCloud;

  /// No description provided for @briefingCloudHint.
  ///
  /// In en, this message translates to:
  /// **'Fjelia AI writes it (the Pro model with FjeliaPro). Readiness, plan and health summary are sent to it; if it does not answer, the device writes.'**
  String get briefingCloudHint;

  /// No description provided for @workoutsToWatch.
  ///
  /// In en, this message translates to:
  /// **'Workouts to the watch'**
  String get workoutsToWatch;

  /// No description provided for @workoutAutoSend.
  ///
  /// In en, this message translates to:
  /// **'Send the plan automatically'**
  String get workoutAutoSend;

  /// No description provided for @workoutAutoSendHint.
  ///
  /// In en, this message translates to:
  /// **'New and synced sessions go to {names} by themselves. Off: you send a workout when you want it; one already on the watch is still updated when it changes.'**
  String workoutAutoSendHint(String names);

  /// No description provided for @workoutSendWeek.
  ///
  /// In en, this message translates to:
  /// **'Send the next 7 days now'**
  String get workoutSendWeek;

  /// No description provided for @workoutSendWeekDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing new to send} =1{1 workout sent} other{{count} workouts sent}}'**
  String workoutSendWeekDone(int count);

  /// No description provided for @blIllness.
  ///
  /// In en, this message translates to:
  /// **'Skin temperature, resting heart rate and breathing rate have risen together.'**
  String get blIllness;

  /// No description provided for @blOne.
  ///
  /// In en, this message translates to:
  /// **'One value is outside your normal range.'**
  String get blOne;

  /// No description provided for @blOneClearly.
  ///
  /// In en, this message translates to:
  /// **'One value is clearly outside your normal range.'**
  String get blOneClearly;

  /// No description provided for @blTwo.
  ///
  /// In en, this message translates to:
  /// **'Two values are outside your normal range.'**
  String get blTwo;

  /// No description provided for @blTwoClearly.
  ///
  /// In en, this message translates to:
  /// **'Two values are clearly outside your normal range.'**
  String get blTwoClearly;

  /// No description provided for @blCombination.
  ///
  /// In en, this message translates to:
  /// **'Two values are slightly off at the same time.'**
  String get blCombination;

  /// No description provided for @blTrend.
  ///
  /// In en, this message translates to:
  /// **'One value has been drifting from your normal range for a week.'**
  String get blTrend;

  /// No description provided for @blTrendTwo.
  ///
  /// In en, this message translates to:
  /// **'Two values have been drifting from your normal range for a week.'**
  String get blTrendTwo;

  /// No description provided for @blMissed.
  ///
  /// In en, this message translates to:
  /// **'Today\'s planned session did not happen.'**
  String get blMissed;

  /// No description provided for @blHarder.
  ///
  /// In en, this message translates to:
  /// **'Today was clearly harder than planned.'**
  String get blHarder;

  /// No description provided for @blMarkerRange.
  ///
  /// In en, this message translates to:
  /// **'{marker} {value} {unit} (normal {low}–{high})'**
  String blMarkerRange(
    String marker,
    String value,
    String unit,
    String low,
    String high,
  );

  /// No description provided for @blMarkerUsual.
  ///
  /// In en, this message translates to:
  /// **'{marker} {value} {unit} (usually {usual})'**
  String blMarkerUsual(String marker, String value, String unit, String usual);

  /// No description provided for @blMarkerWeek.
  ///
  /// In en, this message translates to:
  /// **'{marker} 7-day mean {value} {unit} (usually {usual})'**
  String blMarkerWeek(String marker, String value, String unit, String usual);

  /// No description provided for @blPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned: {sessions}.'**
  String blPlanned(String sessions);

  /// No description provided for @blDone.
  ///
  /// In en, this message translates to:
  /// **'Done: {sessions}.'**
  String blDone(String sessions);

  /// No description provided for @blToday.
  ///
  /// In en, this message translates to:
  /// **'Today: {sessions}'**
  String blToday(String sessions);

  /// No description provided for @blTodayRest.
  ///
  /// In en, this message translates to:
  /// **'Today: rest day in the plan'**
  String get blTodayRest;

  /// No description provided for @blTodayNothing.
  ///
  /// In en, this message translates to:
  /// **'Today: nothing more planned'**
  String get blTodayNothing;

  /// No description provided for @blTodayAway.
  ///
  /// In en, this message translates to:
  /// **'Today: {kind}, no training'**
  String blTodayAway(String kind);

  /// No description provided for @blTodaySwap.
  ///
  /// In en, this message translates to:
  /// **'Today: {done} instead of {planned}'**
  String blTodaySwap(String done, String planned);

  /// No description provided for @blTodayDone.
  ///
  /// In en, this message translates to:
  /// **'Today: {sessions} done'**
  String blTodayDone(String sessions);

  /// No description provided for @blTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow: {sessions}'**
  String blTomorrow(String sessions);

  /// No description provided for @blTomorrowRest.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow: rest day'**
  String get blTomorrowRest;

  /// No description provided for @blTomorrowNothing.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow: nothing planned'**
  String get blTomorrowNothing;

  /// No description provided for @blTomorrowAway.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow: {kind}, no training'**
  String blTomorrowAway(String kind);

  /// No description provided for @blHrv.
  ///
  /// In en, this message translates to:
  /// **'HRV'**
  String get blHrv;

  /// No description provided for @blRhr.
  ///
  /// In en, this message translates to:
  /// **'Resting heart rate'**
  String get blRhr;

  /// No description provided for @blSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get blSleep;

  /// No description provided for @blResp.
  ///
  /// In en, this message translates to:
  /// **'Breathing rate'**
  String get blResp;

  /// No description provided for @blSkinTemp.
  ///
  /// In en, this message translates to:
  /// **'Skin temperature'**
  String get blSkinTemp;

  /// No description provided for @blSpo2.
  ///
  /// In en, this message translates to:
  /// **'Blood oxygen'**
  String get blSpo2;

  /// No description provided for @blStress.
  ///
  /// In en, this message translates to:
  /// **'Yesterday\'s stress'**
  String get blStress;

  /// No description provided for @blSystolic.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get blSystolic;

  /// No description provided for @blTipIllness.
  ///
  /// In en, this message translates to:
  /// **'Rest well, drink enough and watch for a sore throat or fever.'**
  String get blTipIllness;

  /// No description provided for @blTipBedEarlier.
  ///
  /// In en, this message translates to:
  /// **'Go to bed about {minutes} min earlier tonight.'**
  String blTipBedEarlier(String minutes);

  /// No description provided for @blTipRefuel.
  ///
  /// In en, this message translates to:
  /// **'Eat carbohydrates and protein in the next few hours.'**
  String get blTipRefuel;

  /// No description provided for @blTipNoCatchUp.
  ///
  /// In en, this message translates to:
  /// **'No need to make up the session.'**
  String get blTipNoCatchUp;

  /// No description provided for @blTipSleepRoutine.
  ///
  /// In en, this message translates to:
  /// **'Go to bed at your usual time.'**
  String get blTipSleepRoutine;

  /// No description provided for @blTipListenToBody.
  ///
  /// In en, this message translates to:
  /// **'Pay attention to how you feel today.'**
  String get blTipListenToBody;

  /// No description provided for @blTipCalmDay.
  ///
  /// In en, this message translates to:
  /// **'Plan breaks today and eat and drink enough.'**
  String get blTipCalmDay;

  /// No description provided for @txAvgSpeed.
  ///
  /// In en, this message translates to:
  /// **'{speed} km/h on average'**
  String txAvgSpeed(String speed);

  /// No description provided for @txAvgPace.
  ///
  /// In en, this message translates to:
  /// **'{pace} on average'**
  String txAvgPace(String pace);

  /// No description provided for @txAvgPaceFlat.
  ///
  /// In en, this message translates to:
  /// **'{pace} on average, {flat} on the flat'**
  String txAvgPaceFlat(String pace, String flat);

  /// No description provided for @txExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. {value}'**
  String txExample(String value);

  /// No description provided for @txExampleOptional.
  ///
  /// In en, this message translates to:
  /// **'e.g. {value} (optional)'**
  String txExampleOptional(String value);

  /// No description provided for @txGoalATime.
  ///
  /// In en, this message translates to:
  /// **'A time'**
  String get txGoalATime;

  /// No description provided for @txRestored.
  ///
  /// In en, this message translates to:
  /// **'{activities} activities · {sessions} planned sessions · {workouts} scheduled workouts'**
  String txRestored(String activities, String sessions, String workouts);

  /// No description provided for @txSingleSession.
  ///
  /// In en, this message translates to:
  /// **'1 — Single session'**
  String get txSingleSession;

  /// No description provided for @txDoubleDay.
  ///
  /// In en, this message translates to:
  /// **'2 — Double day possible'**
  String get txDoubleDay;

  /// No description provided for @txLast12Weeks.
  ///
  /// In en, this message translates to:
  /// **'Your last 12 weeks: {average} h on average, busiest week {peak} h.'**
  String txLast12Weeks(String average, String peak);

  /// No description provided for @txFarAbove.
  ///
  /// In en, this message translates to:
  /// **'{hours} h is far above that; the plan builds up from what you do and will stay below it.'**
  String txFarAbove(String hours);

  /// No description provided for @txGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating workouts…'**
  String get txGenerating;

  /// No description provided for @txRebuildSchedule.
  ///
  /// In en, this message translates to:
  /// **'Replace future workouts and rebuild them using your current schedule?'**
  String get txRebuildSchedule;

  /// No description provided for @txRebuildGoal.
  ///
  /// In en, this message translates to:
  /// **'Replace future workouts and rebuild toward {goal} using your current schedule?'**
  String txRebuildGoal(String goal);

  /// No description provided for @txRebuildGoals.
  ///
  /// In en, this message translates to:
  /// **'Replace future workouts and rebuild toward {goal} and your other goals ({count}) using your current schedule?'**
  String txRebuildGoals(String goal, String count);

  /// No description provided for @txRecoveryEasy.
  ///
  /// In en, this message translates to:
  /// **'Recovery / Easy'**
  String get txRecoveryEasy;

  /// No description provided for @txDeleteChatQ.
  ///
  /// In en, this message translates to:
  /// **'Delete chat?'**
  String get txDeleteChatQ;

  /// No description provided for @txDeleteChatBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this chat and its messages locally.'**
  String get txDeleteChatBody;

  /// No description provided for @txDeleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get txDeleteChat;

  /// No description provided for @txArchiveChat.
  ///
  /// In en, this message translates to:
  /// **'Archive chat'**
  String get txArchiveChat;

  /// No description provided for @txRestoreChat.
  ///
  /// In en, this message translates to:
  /// **'Restore chat'**
  String get txRestoreChat;

  /// No description provided for @txArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get txArchive;

  /// No description provided for @txGoalFaster.
  ///
  /// In en, this message translates to:
  /// **'goal {percent}% faster'**
  String txGoalFaster(String percent);

  /// No description provided for @txDayBelongsTo.
  ///
  /// In en, this message translates to:
  /// **'{day} belongs to {event}. Pick another day.'**
  String txDayBelongsTo(String day, String event);

  /// No description provided for @txDayIsRest.
  ///
  /// In en, this message translates to:
  /// **'{day} is a rest day in your plan.'**
  String txDayIsRest(String day);

  /// No description provided for @txDayHas.
  ///
  /// In en, this message translates to:
  /// **'{day} already has {count, plural, =1{1 session} other{{count} sessions}}.'**
  String txDayHas(String day, int count);

  /// No description provided for @txStepOnScale.
  ///
  /// In en, this message translates to:
  /// **'Step on your RENPHO scale and stay on until the reading appears.'**
  String get txStepOnScale;

  /// No description provided for @txBpRange.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure: minimum, maximum and average'**
  String get txBpRange;

  /// No description provided for @txDailyLoad.
  ///
  /// In en, this message translates to:
  /// **'Daily load'**
  String get txDailyLoad;

  /// No description provided for @txWeekHours.
  ///
  /// In en, this message translates to:
  /// **'Week hours'**
  String get txWeekHours;

  /// No description provided for @txPrevWeekHours.
  ///
  /// In en, this message translates to:
  /// **'Previous week hours'**
  String get txPrevWeekHours;

  /// No description provided for @txWeekKm.
  ///
  /// In en, this message translates to:
  /// **'Week distance (km)'**
  String get txWeekKm;

  /// No description provided for @txPrevWeekKm.
  ///
  /// In en, this message translates to:
  /// **'Previous week distance (km)'**
  String get txPrevWeekKm;

  /// No description provided for @txActiveRecovery.
  ///
  /// In en, this message translates to:
  /// **'Active recovery'**
  String get txActiveRecovery;

  /// No description provided for @txHistorySince.
  ///
  /// In en, this message translates to:
  /// **'History since {date}'**
  String txHistorySince(String date);

  /// No description provided for @txBuildingBaseline.
  ///
  /// In en, this message translates to:
  /// **'building baseline'**
  String get txBuildingBaseline;

  /// No description provided for @txLoadPrompt.
  ///
  /// In en, this message translates to:
  /// **'My training load this week is {current} points{change}, last week it was {previous}. {question}, and which sessions drove it?'**
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  );

  /// No description provided for @txSamePoint.
  ///
  /// In en, this message translates to:
  /// **'{percent}% against the same point of last week'**
  String txSamePoint(String percent);

  /// No description provided for @tx5MinMax.
  ///
  /// In en, this message translates to:
  /// **'5-minute max'**
  String get tx5MinMax;

  /// No description provided for @tx5MinTitle.
  ///
  /// In en, this message translates to:
  /// **'5-MIN MAX TEST — VO2MAX PACE'**
  String get tx5MinTitle;

  /// No description provided for @txLowDrift.
  ///
  /// In en, this message translates to:
  /// **'A low drift indicates that this steady effort is at or below your aerobic threshold.'**
  String get txLowDrift;

  /// No description provided for @txLt2Pace.
  ///
  /// In en, this message translates to:
  /// **'LT2 pace'**
  String get txLt2Pace;

  /// No description provided for @txDaysAvg.
  ///
  /// In en, this message translates to:
  /// **'{days}-day avg'**
  String txDaysAvg(String days);

  /// No description provided for @txWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'{what} must be a whole number.'**
  String txWholeNumber(String what);

  /// No description provided for @txRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get txRecent;

  /// No description provided for @txTrendAfterTwo.
  ///
  /// In en, this message translates to:
  /// **'A trend appears after two logged sessions with this exercise, equipment and load setup.'**
  String get txTrendAfterTwo;

  /// No description provided for @txSetsCompleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 completed set} other{{count} completed sets}}'**
  String txSetsCompleted(int count);

  /// No description provided for @txTopLoad.
  ///
  /// In en, this message translates to:
  /// **'top {load}'**
  String txTopLoad(String load);

  /// No description provided for @txWarmups.
  ///
  /// In en, this message translates to:
  /// **'{count} warm-up'**
  String txWarmups(String count);

  /// No description provided for @txDetailsUnaffected.
  ///
  /// In en, this message translates to:
  /// **'The workout details above are unaffected.'**
  String get txDetailsUnaffected;

  /// No description provided for @txActivityUnaffected.
  ///
  /// In en, this message translates to:
  /// **'The activity itself is unaffected.'**
  String get txActivityUnaffected;

  /// No description provided for @txReps.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps'**
  String txReps(String reps);

  /// No description provided for @txRepsKnown.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps known ({count} sets unknown)'**
  String txRepsKnown(String reps, String count);

  /// No description provided for @txTimedWork.
  ///
  /// In en, this message translates to:
  /// **'{time} timed work'**
  String txTimedWork(String time);

  /// No description provided for @txAvgRest.
  ///
  /// In en, this message translates to:
  /// **'Average rest {time} ({count} recorded)'**
  String txAvgRest(String time, String count);

  /// No description provided for @txComparedWith.
  ///
  /// In en, this message translates to:
  /// **'Compared with “{plan}”, chosen after the workout.'**
  String txComparedWith(String plan);

  /// No description provided for @txASavedWorkout.
  ///
  /// In en, this message translates to:
  /// **'a saved workout'**
  String get txASavedWorkout;

  /// No description provided for @txAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get txAdded;

  /// No description provided for @txPlanSummary.
  ///
  /// In en, this message translates to:
  /// **'{exercises} exercises · {sets} working sets'**
  String txPlanSummary(String exercises, String sets);

  /// No description provided for @txSetsOpen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set is} other{{count} sets are}} not recorded. They stay unrecorded; finishing does not mark them as done.'**
  String txSetsOpen(int count);

  /// No description provided for @txSetsRecorded.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} sets recorded'**
  String txSetsRecorded(String done, String total);

  /// No description provided for @txTarget.
  ///
  /// In en, this message translates to:
  /// **'target {value}'**
  String txTarget(String value);

  /// No description provided for @txPerSide.
  ///
  /// In en, this message translates to:
  /// **'{reps}/side'**
  String txPerSide(String reps);

  /// No description provided for @txEach.
  ///
  /// In en, this message translates to:
  /// **'{load} each'**
  String txEach(String load);

  /// No description provided for @txBetweenExercises.
  ///
  /// In en, this message translates to:
  /// **'{time} between exercises'**
  String txBetweenExercises(String time);

  /// No description provided for @txBetweenRounds.
  ///
  /// In en, this message translates to:
  /// **'{time} between rounds'**
  String txBetweenRounds(String time);

  /// No description provided for @txRounds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 round} other{{count} rounds}}'**
  String txRounds(int count);

  /// No description provided for @txLastTime.
  ///
  /// In en, this message translates to:
  /// **'Last time: {result}'**
  String txLastTime(String result);

  /// No description provided for @txOlderThan.
  ///
  /// In en, this message translates to:
  /// **'older than {weeks} weeks'**
  String txOlderThan(String weeks);

  /// No description provided for @txSignInCoros.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Coros account to sync nightly HRV, resting HR, VO₂max and sleep stages.'**
  String get txSignInCoros;

  /// No description provided for @txPairHiloIntro.
  ///
  /// In en, this message translates to:
  /// **'Connect your Hilo / Aktiia wristband via Bluetooth to sync raw blood pressure data directly from the pod.'**
  String get txPairHiloIntro;

  /// No description provided for @txPairH10Intro.
  ///
  /// In en, this message translates to:
  /// **'Use your Polar H10 chest strap for spot HRV readings before and after training, next to your overnight HRV.'**
  String get txPairH10Intro;

  /// No description provided for @txPairRenphoIntro.
  ///
  /// In en, this message translates to:
  /// **'Connect your RENPHO smart scale over Bluetooth to measure weight and body composition straight from the scale.'**
  String get txPairRenphoIntro;

  /// No description provided for @txSignInGarmin.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Garmin Connect account to import HRV, sleep, and activity data.'**
  String get txSignInGarmin;

  /// No description provided for @txGarminMfa.
  ///
  /// In en, this message translates to:
  /// **'Garmin requires two-factor authentication. Check your Garmin Connect app or email for the verification code.'**
  String get txGarminMfa;

  /// No description provided for @txSignInSuunto.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Suunto account to sync sleep, recovery, HRV and activity data.'**
  String get txSignInSuunto;

  /// No description provided for @txSignInHealth.
  ///
  /// In en, this message translates to:
  /// **'Connect Apple Health to automatically sync sleep, heart rate, HRV, steps, and SpO2.'**
  String get txSignInHealth;

  /// No description provided for @txSignInPolar.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Polar Flow account to sync sleep stages, nightly HRV, resting HR and workout data.'**
  String get txSignInPolar;

  /// No description provided for @txSignInRenpho.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Renpho account to import body weight and composition data.'**
  String get txSignInRenpho;

  /// No description provided for @txSignInHilo.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Hilo account to import continuous blood pressure data.'**
  String get txSignInHilo;

  /// No description provided for @txSleepStages.
  ///
  /// In en, this message translates to:
  /// **'Sleep stages'**
  String get txSleepStages;

  /// No description provided for @txSleepStagesList.
  ///
  /// In en, this message translates to:
  /// **'Deep, REM, light, awake'**
  String get txSleepStagesList;

  /// No description provided for @txDailySteps.
  ///
  /// In en, this message translates to:
  /// **'Daily step count'**
  String get txDailySteps;

  /// No description provided for @txSpo2Breathing.
  ///
  /// In en, this message translates to:
  /// **'SpO₂ & respiration'**
  String get txSpo2Breathing;

  /// No description provided for @txSpo2BreathingSub.
  ///
  /// In en, this message translates to:
  /// **'Blood oxygen & breathing rate'**
  String get txSpo2BreathingSub;

  /// No description provided for @txBodyTemp.
  ///
  /// In en, this message translates to:
  /// **'Body temperature'**
  String get txBodyTemp;

  /// No description provided for @txSkinTempDelta.
  ///
  /// In en, this message translates to:
  /// **'Overnight skin temp delta'**
  String get txSkinTempDelta;

  /// No description provided for @txConditions.
  ///
  /// In en, this message translates to:
  /// **'{temperature} °C · {humidity}% humidity · {wind} km/h wind. {surface} · ascent {ascent} m · altitude {altitude} m.'**
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  );

  /// No description provided for @txGCarbs.
  ///
  /// In en, this message translates to:
  /// **'g carbs'**
  String get txGCarbs;

  /// No description provided for @txMgSodium.
  ///
  /// In en, this message translates to:
  /// **'mg sodium'**
  String get txMgSodium;

  /// No description provided for @txMgCaffeine.
  ///
  /// In en, this message translates to:
  /// **'mg caffeine'**
  String get txMgCaffeine;

  /// No description provided for @txGProtein.
  ///
  /// In en, this message translates to:
  /// **'g protein'**
  String get txGProtein;

  /// No description provided for @txAllPhases.
  ///
  /// In en, this message translates to:
  /// **'All phases'**
  String get txAllPhases;

  /// No description provided for @txSavedPlan.
  ///
  /// In en, this message translates to:
  /// **'saved plan {rate} g/h'**
  String txSavedPlan(String rate);

  /// No description provided for @txEditLabelValues.
  ///
  /// In en, this message translates to:
  /// **'edit label values'**
  String get txEditLabelValues;

  /// No description provided for @txGelCarbs.
  ///
  /// In en, this message translates to:
  /// **'Your gel carbohydrate g / serving'**
  String get txGelCarbs;

  /// No description provided for @txBottleSize.
  ///
  /// In en, this message translates to:
  /// **'Bottle / flask size ml'**
  String get txBottleSize;

  /// No description provided for @txDrinkCarbs.
  ///
  /// In en, this message translates to:
  /// **'Drink carbohydrate g / full bottle (0 for water)'**
  String get txDrinkCarbs;

  /// No description provided for @txSweatRate.
  ///
  /// In en, this message translates to:
  /// **'Measured sweat ml/h in comparable conditions'**
  String get txSweatRate;

  /// No description provided for @txSweatSodium.
  ///
  /// In en, this message translates to:
  /// **'Measured sweat sodium mg/L'**
  String get txSweatSodium;

  /// No description provided for @txMinutesAfterEnd.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes after the workout ended'**
  String txMinutesAfterEnd(String minutes);

  /// No description provided for @txHideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get txHideDetails;

  /// No description provided for @txDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get txDetails;

  /// No description provided for @txAssociation.
  ///
  /// In en, this message translates to:
  /// **'Association: {how}'**
  String txAssociation(String how);

  /// No description provided for @txAssocAuto.
  ///
  /// In en, this message translates to:
  /// **'found automatically'**
  String get txAssocAuto;

  /// No description provided for @txAssocByYou.
  ///
  /// In en, this message translates to:
  /// **'set by you'**
  String get txAssocByYou;

  /// No description provided for @txAssocOneSide.
  ///
  /// In en, this message translates to:
  /// **'one side only'**
  String get txAssocOneSide;

  /// No description provided for @txAssocUnclear.
  ///
  /// In en, this message translates to:
  /// **'unclear (overlapping workouts)'**
  String get txAssocUnclear;

  /// No description provided for @txAssocNone.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get txAssocNone;

  /// No description provided for @txNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'not assigned'**
  String get txNotAssigned;

  /// No description provided for @txTimeAfter.
  ///
  /// In en, this message translates to:
  /// **'+{time} after'**
  String txTimeAfter(String time);

  /// No description provided for @txFromPlanSession.
  ///
  /// In en, this message translates to:
  /// **'from your plan session'**
  String get txFromPlanSession;

  /// No description provided for @tx14Days.
  ///
  /// In en, this message translates to:
  /// **'14 DAYS'**
  String get tx14Days;

  /// No description provided for @txReadingsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reading added} other{{count} readings added}}'**
  String txReadingsAdded(int count);

  /// No description provided for @txWrittenToHealth.
  ///
  /// In en, this message translates to:
  /// **'{count} written to Apple Health'**
  String txWrittenToHealth(String count);

  /// No description provided for @txReadingsRange.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reading} other{{count} readings}}, {from} to {to}'**
  String txReadingsRange(int count, String from, String to);

  /// No description provided for @txNewStored.
  ///
  /// In en, this message translates to:
  /// **'{added} new, {stored} already stored'**
  String txNewStored(String added, String stored);

  /// No description provided for @txSkippedImplausible.
  ///
  /// In en, this message translates to:
  /// **'{count} skipped (implausible)'**
  String txSkippedImplausible(String count);

  /// No description provided for @txWeekView.
  ///
  /// In en, this message translates to:
  /// **'Week view'**
  String get txWeekView;

  /// No description provided for @txListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get txListView;

  /// No description provided for @txSamples.
  ///
  /// In en, this message translates to:
  /// **'{count} samples'**
  String txSamples(String count);

  /// No description provided for @recAutoLap.
  ///
  /// In en, this message translates to:
  /// **'Automatic laps'**
  String get recAutoLap;

  /// No description provided for @recAutoLapHelp.
  ///
  /// In en, this message translates to:
  /// **'A new lap every {km} km. Tap to change.'**
  String recAutoLapHelp(String km);

  /// No description provided for @recAutoLapOff.
  ///
  /// In en, this message translates to:
  /// **'A new lap after a set distance.'**
  String get recAutoLapOff;

  /// No description provided for @recSpoken.
  ///
  /// In en, this message translates to:
  /// **'Spoken times'**
  String get recSpoken;

  /// No description provided for @recSpokenRun.
  ///
  /// In en, this message translates to:
  /// **'Time, pace and heart rate after every kilometre, also with the phone locked.'**
  String get recSpokenRun;

  /// No description provided for @recSpokenRide.
  ///
  /// In en, this message translates to:
  /// **'Time, speed and heart rate every 5 km, also with the phone locked.'**
  String get recSpokenRide;

  /// No description provided for @sayKilometres.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 kilometre} other{{count} kilometres}}'**
  String sayKilometres(int count);

  /// No description provided for @sayHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour} other{{count} hours}}'**
  String sayHours(int count);

  /// No description provided for @sayMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String sayMinutes(int count);

  /// No description provided for @saySeconds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second} other{{count} seconds}}'**
  String saySeconds(int count);

  /// No description provided for @sayTime.
  ///
  /// In en, this message translates to:
  /// **'Time: {time}'**
  String sayTime(String time);

  /// No description provided for @sayLastKilometre.
  ///
  /// In en, this message translates to:
  /// **'Last kilometre: {time}'**
  String sayLastKilometre(String time);

  /// No description provided for @saySpeed.
  ///
  /// In en, this message translates to:
  /// **'Last {km} kilometres: {speed} kilometres per hour'**
  String saySpeed(String km, String speed);

  /// No description provided for @sayHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate: {bpm}'**
  String sayHeartRate(String bpm);

  /// No description provided for @sayMetres.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 metre} other{{count} metres}}'**
  String sayMetres(int count);

  /// No description provided for @sayHeartRateRange.
  ///
  /// In en, this message translates to:
  /// **'Heart rate {low} to {high}'**
  String sayHeartRateRange(String low, String high);

  /// No description provided for @sayWattRange.
  ///
  /// In en, this message translates to:
  /// **'{low} to {high} watts'**
  String sayWattRange(String low, String high);

  /// No description provided for @sayPaceRange.
  ///
  /// In en, this message translates to:
  /// **'Pace from {low} to {high}'**
  String sayPaceRange(String low, String high);

  /// No description provided for @sayZone.
  ///
  /// In en, this message translates to:
  /// **'Zone {zone}'**
  String sayZone(String zone);

  /// No description provided for @sayStepSoon.
  ///
  /// In en, this message translates to:
  /// **'In {seconds} seconds: {step}'**
  String sayStepSoon(String seconds, String step);

  /// No description provided for @recSpokenPlan.
  ///
  /// In en, this message translates to:
  /// **'Each step with its target, and every kilometre.'**
  String get recSpokenPlan;

  /// No description provided for @recPlanWithout.
  ///
  /// In en, this message translates to:
  /// **'Record without the plan'**
  String get recPlanWithout;

  /// No description provided for @gymExerciseOf.
  ///
  /// In en, this message translates to:
  /// **'Exercise {exercise} of {total}'**
  String gymExerciseOf(String exercise, String total);

  /// No description provided for @gymGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal: {target}'**
  String gymGoal(String target);

  /// No description provided for @gymStartSet.
  ///
  /// In en, this message translates to:
  /// **'Start set {set}'**
  String gymStartSet(String set);

  /// No description provided for @gymSetDone.
  ///
  /// In en, this message translates to:
  /// **'Set {set} done'**
  String gymSetDone(String set);

  /// No description provided for @gymWhatDone.
  ///
  /// In en, this message translates to:
  /// **'Set {set}: what did you do?'**
  String gymWhatDone(String set);

  /// No description provided for @gymSkipSet.
  ///
  /// In en, this message translates to:
  /// **'Skip set {set}'**
  String gymSkipSet(String set);

  /// No description provided for @gymClockWaits.
  ///
  /// In en, this message translates to:
  /// **'The time starts with your first set'**
  String get gymClockWaits;

  /// No description provided for @gymCorrectDuration.
  ///
  /// In en, this message translates to:
  /// **'Correct duration'**
  String get gymCorrectDuration;

  /// No description provided for @gymCorrectDurationHint.
  ///
  /// In en, this message translates to:
  /// **'The workout ended at {time}. That stays; the start moves.'**
  String gymCorrectDurationHint(String time);

  /// No description provided for @gymMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get gymMinutes;

  /// No description provided for @gymMinutesRange.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to 600 minutes.'**
  String get gymMinutesRange;

  /// No description provided for @vo2maxWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch {value}'**
  String vo2maxWatch(String value);

  /// No description provided for @vo2maxOwnRuns.
  ///
  /// In en, this message translates to:
  /// **'Fjelia works this out itself from heart rate and speed on {count} steady runs of the last four months. Likely range: {low}–{high}. Maximum heart rate used: {hr} bpm.'**
  String vo2maxOwnRuns(String count, String low, String high, String hr);

  /// No description provided for @vo2maxOwnRides.
  ///
  /// In en, this message translates to:
  /// **'Fjelia works this out itself from heart rate and measured power on {count} steady rides of the last four months. Likely range: {low}–{high}. Maximum heart rate used: {hr} bpm.'**
  String vo2maxOwnRides(String count, String low, String high, String hr);

  /// No description provided for @vo2maxFromWatch.
  ///
  /// In en, this message translates to:
  /// **'This value comes from your watch. Fjelia works out its own once it has five steady sessions with heart rate, for cycling also with a power meter.'**
  String get vo2maxFromWatch;

  /// No description provided for @thresholdSourceTraining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{From your training, {count} session} other{From your training, {count} sessions}}'**
  String thresholdSourceTraining(int count);

  /// No description provided for @thresholdLikelyRange.
  ///
  /// In en, this message translates to:
  /// **'Likely {low}–{high} bpm'**
  String thresholdLikelyRange(String low, String high);

  /// No description provided for @lt1DriftAbove.
  ///
  /// In en, this message translates to:
  /// **'The heart rate drifted {drift} % in this run: it was above LT1. The test needs a run with less than 5 %.'**
  String lt1DriftAbove(String drift);

  /// No description provided for @lt1DriftBelow.
  ///
  /// In en, this message translates to:
  /// **'This run was too easy to show LT1. Your training places it at {low}–{high} bpm.'**
  String lt1DriftBelow(String low, String high);

  /// No description provided for @bpMeasureOrder.
  ///
  /// In en, this message translates to:
  /// **'First {devices} at rest, then the cuff: it squeezes the arm and would disturb the signal.'**
  String bpMeasureOrder(String devices);

  /// No description provided for @bpMeasureStrapQuiet.
  ///
  /// In en, this message translates to:
  /// **'WHOOP records your pulse: {seconds} s left. Keep still.'**
  String bpMeasureStrapQuiet(String seconds);

  /// No description provided for @bpMeasureCuffAfter.
  ///
  /// In en, this message translates to:
  /// **'The cuff comes next. Don\'t start it yet.'**
  String get bpMeasureCuffAfter;

  /// No description provided for @bpMeasureCuffRunning.
  ///
  /// In en, this message translates to:
  /// **'The cuff is measuring. Don\'t move or talk.'**
  String get bpMeasureCuffRunning;

  /// No description provided for @bpMeasureCuffFailed.
  ///
  /// In en, this message translates to:
  /// **'The cuff gave no reading. Switch it on, keep it close and try again.'**
  String get bpMeasureCuffFailed;

  /// No description provided for @bpMeasurePodConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting the pod…'**
  String get bpMeasurePodConnecting;

  /// No description provided for @syncWeakConnection.
  ///
  /// In en, this message translates to:
  /// **'{platforms}: no answer in time because the connection was too weak. Fjelia tries again with the next sync.'**
  String syncWeakConnection(String platforms);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ca',
    'da',
    'de',
    'en',
    'es',
    'fi',
    'fr',
    'it',
    'nb',
    'nl',
    'pl',
    'pt',
    'sk',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'sk':
      return AppLocalizationsSk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
