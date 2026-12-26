// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'Pour que Free AI reste fiable et accessible à tous, nous envoyons un identifiant d\'installation aléatoire. Il nous aide à repérer une utilisation inhabituelle et à bloquer les requêtes abusives. Cet identifiant ne contient ni votre nom ni les informations de votre compte.';

  @override
  String freeAiDescription(String host) {
    return 'IA gratuite dans le cloud pour le chat et les résumés via $host. Aucun compte ni clé API personnels nécessaires. Après votre confirmation, les messages et un résumé de santé et d\'entraînement sont envoyés à ce service.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI n\'est pas disponible dans cette version. Choisissez un autre fournisseur.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'Un résumé de vos données de santé et d\'entraînement sera envoyé à $name. Ce consentement unique couvre aussi les futurs services d\'IA cloud que vous choisirez pour les bilans.';
  }

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get settings => 'Réglages';

  @override
  String get profile => 'Profil';

  @override
  String get training => 'Entraînement';

  @override
  String get weatherLocation => 'Météo et position';

  @override
  String get display => 'Affichage';

  @override
  String get connections => 'Connexions';

  @override
  String get aiAndMore => 'IA et plus';

  @override
  String get system => 'Système';

  @override
  String get runSetupAgain => 'Relancer la configuration';

  @override
  String get runSetupAgainSubtitle =>
      'Comptes, objectif de course et plan d\'entraînement';

  @override
  String get back => 'Retour';

  @override
  String get close => 'Fermer';

  @override
  String get dataExport => 'Export des données';

  @override
  String get dataExportSubtitle => 'Export CSV, sauvegarde et restauration';

  @override
  String get developer => 'Développeur';

  @override
  String get developerSubtitle => 'Mode débogage, diagnostic';

  @override
  String get debug => 'Débogage';

  @override
  String get debugMode => 'Mode débogage';

  @override
  String get debugModeSubtitle => 'Affiche l\'onglet DEBUG';

  @override
  String get support => 'Assistance';

  @override
  String get reportBug => 'Signaler un bogue';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'Activer FjeliaAI';

  @override
  String get onDeviceAiOrCloud => 'IA sur l\'appareil ou fournisseur cloud';

  @override
  String get provider => 'Fournisseur';

  @override
  String get model => 'Modèle';

  @override
  String get chatAndAiBriefingsUse =>
      'Le chat et les briefings IA utilisent Apple Intelligence sur cet appareil. Aucune clé API requise. Si le modèle n\'est pas disponible, les briefings affichent un résumé sans IA.';

  @override
  String get briefing => 'Briefing';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Utiliser Apple Intelligence pour les briefings';

  @override
  String get useOnDeviceAiFor =>
      'Utiliser l\'IA sur l\'appareil pour les briefings tout en gardant le fournisseur choisi pour le chat.';

  @override
  String get healthDataSharing => 'Partage des données de santé';

  @override
  String get askOncePerChatSession => 'Demander une fois par session de chat';

  @override
  String get otherwiseAskBeforeEveryCloud =>
      'Sinon, demander avant chaque message cloud';

  @override
  String get reportABug => 'Signaler un bogue';

  @override
  String get weatherData => 'Données météo';

  @override
  String get openSourceLibraries => 'Bibliothèques open source';

  @override
  String get license => 'Licence';

  @override
  String get licenses => 'Licences';

  @override
  String get apiKey => 'Clé API';

  @override
  String get saveApiKey => 'Enregistrer la clé API';

  @override
  String get feedbackBugReport => 'Retour et rapport de bogue';

  @override
  String get reportSentThankYou => 'Rapport envoyé. Merci !';

  @override
  String get weReadEveryMessageIf =>
      'Nous lisons chaque message. Si tu as indiqué ton e-mail, tu recevras peut-être une réponse.';

  @override
  String get done => 'Terminé';

  @override
  String get shareAnIdeaSuggestAn =>
      'Partage une idée, propose une amélioration ou dis-nous ce qui s\'est passé et ce que tu attendais.';

  @override
  String get whatHappenedAndWhatDid =>
      'Que s\'est-il passé et qu\'attendais-tu ?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Merci de ne pas indiquer de mots de passe, de clés API ni de mesures de santé personnelles.';

  @override
  String get includeDiagnostics => 'Inclure les diagnostics';

  @override
  String get optionalLogsMayContainAccount =>
      'Facultatif. Les journaux peuvent contenir des informations de compte ou de santé. Vérifie-les ci-dessous avant l\'envoi.';

  @override
  String get diagnosticsPreview => 'APERÇU DES DIAGNOSTICS';

  @override
  String get sendingSharesYourEmailSubject =>
      'L\'envoi partage ton e-mail, l\'objet, le message et les diagnostics sélectionnés avec l\'assistance Fjelia à www.fjelia.com.';

  @override
  String get copyReport => 'Copier le rapport';

  @override
  String get shareReport => 'Partager le rapport';

  @override
  String get appleHealth => 'Apple Santé';

  @override
  String get connectedServices => 'Services connectés';

  @override
  String get hiloBloodPressureBle => 'Hilo tension artérielle (BLE)';

  @override
  String get writeHeartDataToApple =>
      'Écrire les données cardiaques dans Apple Santé';

  @override
  String get writeWeightDataToApple =>
      'Écrire les données de poids dans Apple Santé';

  @override
  String get renphoScaleBle => 'Balance Renpho (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (ceinture VFC, BLE)';

  @override
  String get dataSourcePriority => 'Priorité des sources de données';

  @override
  String get whenMultipleSourcesProvideThe =>
      'Quand plusieurs sources fournissent la même mesure, la source la plus haute l\'emporte. Fais glisser pour réorganiser.';

  @override
  String get resetToDefault => 'Rétablir les valeurs par défaut';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get healthPage => 'Page Santé';

  @override
  String get loadPage => 'Page Charge';

  @override
  String get healthMonitor => 'Suivi de santé';

  @override
  String get hrZones => 'Zones de FC';

  @override
  String get t30MinTtAvailableSync =>
      'TT de 30 min disponible : synchroniser les zones de FC';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SYNCHRO';

  @override
  String get autoadjust => 'AJUSTEMENT AUTO';

  @override
  String zoneI(Object i) {
    return 'Zone $i';
  }

  @override
  String get hrZones2 => 'ZONES DE FC';

  @override
  String ageRound(Object round) {
    return 'âge $round';
  }

  @override
  String get basics => 'Informations de base';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Mets à jour ton tour de taille chaque mois – utilisé pour estimer la graisse viscérale.';

  @override
  String get alcohol => 'Alcool';

  @override
  String get t1Drink033L =>
      '1 verre ≈ 0,33 l de bière / 0,2 l de vin / 4 cl d\'alcool fort';

  @override
  String get clinicalLabsOptional => 'Analyses biologiques (facultatif)';

  @override
  String get glycemic => 'Glycémie';

  @override
  String get optimalForLongevity48 =>
      'Optimal pour la longévité : 4,8–5,4 % · Prédiabète : 5,7–6,4 %';

  @override
  String get lipids => 'Lipides';

  @override
  String get apobReplacesLdlWhenBoth =>
      'L\'ApoB remplace le LDL lorsque les deux sont saisis.';

  @override
  String get inflammationKidney => 'Inflammation et reins';

  @override
  String get changesAreSavedAutomatically =>
      'Les modifications sont enregistrées automatiquement';

  @override
  String get optionalTotalClimbingForThis =>
      'Dénivelé positif total facultatif pour cette course.';

  @override
  String get moreAboutThisEvent => 'Plus d\'infos sur cet événement';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return 'Distance de $distanceKm km ?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return 'Garder $distanceKm km';
  }

  @override
  String useLikelyKm(Object likely) {
    return 'Utiliser $likely km';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'Cette sauvegarde ne contient aucune activité de calendrier.';

  @override
  String get activities => 'Activités';

  @override
  String get exportActivitiesCsv => 'Exporter les activités en CSV';

  @override
  String get backupRestore => 'Sauvegarde et restauration';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get restoreFromBackup => 'Restaurer depuis une sauvegarde';

  @override
  String get backupRestoredRestartTheApp =>
      'Sauvegarde restaurée. Redémarre l\'app pour recharger tous les réglages.';

  @override
  String get raceGoals => 'Objectifs de course';

  @override
  String get casualGoalTitle => 'Sans course';

  @override
  String get casualGoalHint =>
      'Pas de course prévue ? Fjelia planifie quand même, selon ton niveau. Sans entraînement préalable, le plan commence par une séance facile de 25 minutes.';

  @override
  String get casualFun => 'Plaisir';

  @override
  String get casualFunHint =>
      'Des séances faciles dans tes sports, pour le plaisir de bouger.';

  @override
  String get casualFitness => 'Forme';

  @override
  String get casualFitnessHint =>
      'Progresser en douceur, avec une séance plus exigeante par semaine.';

  @override
  String get casualNone => 'Aucun';

  @override
  String get casualGoalAfterRace =>
      'S’applique dès qu’aucun objectif de course n’est fixé.';

  @override
  String get yourActivities => 'Tes activités';

  @override
  String get usedByAiCoachAnd =>
      'Utilisé par FjeliaAI et le plan d\'entraînement. Les sports du plan sont marqués d\'un ✦.';

  @override
  String get calendarWeekStart => 'Début de semaine du calendrier';

  @override
  String get trainingSecGoals => 'Objectifs et sports';

  @override
  String get trainingSecGoalsHint => 'Objectifs de course et tes sports';

  @override
  String get trainingSecSchedule => 'Semaine et horaires';

  @override
  String get trainingSecScheduleHint =>
      'Début de semaine, jours de repos et de force, horaires, heures';

  @override
  String get trainingSecDetails => 'Force et nutrition';

  @override
  String get trainingSecDetailsHint => 'Unité de poids et ravitaillement';

  @override
  String get trainingSecReminders => 'Rappels et chaleur';

  @override
  String get trainingSecRemindersHint =>
      'Séances manquées et acclimatation à la chaleur';

  @override
  String get trainingSecPlanHint =>
      'Régénérer ou supprimer les séances prévues';

  @override
  String get planDefaultView => 'Vue par défaut du plan';

  @override
  String get weeklySchedule => 'Planning hebdomadaire';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek jours d\'entraînement',
      one: '$trainingDaysPerWeek jour d\'entraînement',
    );
    return '$_temp0 · touche pour alterner Entraînement / Repos / Renforcement';
  }

  @override
  String get updatePlanToThisSchedule =>
      'Mettre le plan à jour selon ce planning';

  @override
  String get updateStrengthSessions =>
      'Mettre à jour les séances de renforcement';

  @override
  String get sessionsPerDay => 'Séances par jour';

  @override
  String get canYouFitTwoWorkouts =>
      'Peux-tu caser deux séances dans la même journée ?';

  @override
  String get strengthLoadUnit => 'Unité de charge en musculation';

  @override
  String get weightsThemselvesAreSetIn =>
      'Les charges se règlent dans chaque séance et sont mémorisées d\'après ton historique.';

  @override
  String get hoursAvailableWeek => 'Heures disponibles / semaine';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek h / semaine';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek h';
  }

  @override
  String get heatAcclimation => 'Acclimatation à la chaleur';

  @override
  String get showHeatAcclimation => 'Afficher l\'acclimatation à la chaleur';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'La météo est évaluée pour un lieu configurable.';

  @override
  String get trainingPlan => 'Plan d\'entraînement';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Régénérer remplace les séances à venir et reconstruit le plan dès aujourd\'hui avec les réglages actuels.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$value séances à venir générées',
      one: '$value séance à venir générée',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Échec de la génération. Vérifie ton objectif de course et réessaie.';

  @override
  String get deleteAllWorkouts => 'Supprimer toutes les séances';

  @override
  String get changesAreSavedAutomatically2 =>
      '✓ Les modifications sont enregistrées automatiquement';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances à venir générées',
      one: '$count séance à venir générée',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin =>
      'Importer les objectifs de course depuis Garmin';

  @override
  String get addRaceGoal => 'Ajouter un objectif de course';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Priorité $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Les objectifs sont partagés avec FjeliaAI. La priorité A, B ou C détermine le poids de chaque course dans le plan.';

  @override
  String get deletingWorkouts => 'Suppression des séances';

  @override
  String get cityOrTown => 'Ville ou commune';

  @override
  String get eGHannoverOrPalma => 'p. ex. Hanovre ou Palma';

  @override
  String get noCitiesFoundTryA =>
      'Aucune ville trouvée. Essaie une commune voisine.';

  @override
  String get chooseTheLocationForThe =>
      'Choisis le lieu pour les prévisions du plan, le radar et l\'acclimatation à la chaleur. La météo fonctionne même si l\'acclimatation est désactivée.';

  @override
  String get none => 'Aucune';

  @override
  String get disableLocalWeatherAndLocation =>
      'Désactiver la météo locale et les demandes de position';

  @override
  String get currentLocation => 'Position actuelle';

  @override
  String get followYourDeviceLocation => 'Suivre la position de ton appareil';

  @override
  String get fixedLocation => 'Position fixe';

  @override
  String get chooseACityOrEnter =>
      'Choisis une ville ou saisis des coordonnées';

  @override
  String get chooseCity => 'Choisir une ville';

  @override
  String get coordinates => 'Coordonnées';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get saveLocation => 'Enregistrer la position';

  @override
  String get refreshCurrentLocation => 'Actualiser la position actuelle';

  @override
  String get citySearchOpenMeteoGeonames =>
      'Recherche de villes : Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'Noms de villes : © OpenStreetMap';

  @override
  String get energy => 'ÉNERGIE';

  @override
  String get currentEnergy => 'ÉNERGIE ACTUELLE';

  @override
  String get dailyTimeline => 'CHRONOLOGIE DU JOUR';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Énergie';

  @override
  String get noData => 'Aucune donnée';

  @override
  String get bloodPressureInsights => 'ANALYSE DE LA TENSION';

  @override
  String get sys => ' Sys';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod => 'Période de tension précédente';

  @override
  String get nextBloodPressurePeriod => 'Période de tension suivante';

  @override
  String get nightDipping => 'Baisse nocturne';

  @override
  String get noMeasurementsInThisPeriod => 'Aucune mesure sur cette période';

  @override
  String get fullscreenBloodPressureChart =>
      'Graphique de tension en plein écran';

  @override
  String get barsMinMaxLineDots =>
      'Barres : min–max · points : moyenne · touche pour les détails';

  @override
  String get noMeasurements => 'Aucune mesure';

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
      other: '$length mesures',
      one: '$length mesure',
    );
    return '$_temp0 · moyenne / min–max';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'TENSION · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Fermer le graphique de tension en plein écran';

  @override
  String get chooseScale => 'Choisir une balance';

  @override
  String get noScalesFoundStepOn =>
      'Aucune balance trouvée. Monte sur ta balance et réessaie.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO enregistrée :';

  @override
  String get renphoScaleBle2 => 'Balance RENPHO (BLE)';

  @override
  String get changeMeasurementType => 'Changer le type de mesure';

  @override
  String get addMeasurement => 'Ajouter une mesure';

  @override
  String get whatAreYouMeasuring => 'Que mesures-tu ?';

  @override
  String get chooseAnotherMeasurement => 'Choisir une autre mesure';

  @override
  String get saveMeasurement => 'Enregistrer la mesure';

  @override
  String get skip => 'Passer';

  @override
  String get connectHiloService => 'Connecter le service Hilo';

  @override
  String get connectHilo => 'Connecter Hilo';

  @override
  String get connectCoros => 'Connecter Coros';

  @override
  String get europe => 'Europe';

  @override
  String get unitedStates => 'États-Unis';

  @override
  String get asia => 'Asie';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · tension artérielle';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, standard, brassard Hilo';

  @override
  String get onbIndoorTile => 'Bluetooth · Concept2, rameurs, vélos';

  @override
  String get cloudCuffData => 'Cloud · données du brassard';

  @override
  String get apiSync => 'Synchro API';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · ceinture VFC';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'Données de santé du système';

  @override
  String get cloudScaleHistory => 'Cloud · historique de la balance';

  @override
  String get bluetoothWeightBody => 'Bluetooth · poids et corps';

  @override
  String get connectYourDevices => 'Connecte tes appareils';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get connectGarmin => 'Connecter Garmin';

  @override
  String get connectAppleHealth => 'Connecter Apple Santé';

  @override
  String get dataSynced => 'DONNÉES SYNCHRONISÉES';

  @override
  String get pairHiloPod => 'Associer le Hilo Pod';

  @override
  String get chooseStrap => 'Choisir la ceinture';

  @override
  String namePaired(Object name) {
    return '$name associé.';
  }

  @override
  String get pairPolarH10 => 'Associer le Polar H10';

  @override
  String get forget => 'Oublier';

  @override
  String get sendWorkoutToPolar => 'Envoyer la séance à Polar';

  @override
  String get connectPolar => 'Connecter Polar';

  @override
  String get signInWithPolarFlow => 'Se connecter avec Polar Flow';

  @override
  String get syncsSleepStagesHrvResting =>
      'Synchronise phases de sommeil · VFC · FC au repos · séances · pas';

  @override
  String savedForV(Object v) {
    return 'Enregistré pour $v';
  }

  @override
  String get remove => 'Supprimer';

  @override
  String get polarEMail => 'E-mail Polar';

  @override
  String get polarPassword => 'Mot de passe Polar';

  @override
  String get pairRenphoScale => 'Associer la balance RENPHO';

  @override
  String get connectRenpho => 'Connecter Renpho';

  @override
  String get connectSuunto => 'Connecter Suunto';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS envoyé à $trim';
  }

  @override
  String get resendSms => 'Renvoyer le SMS';

  @override
  String get retryLoadingPreferences => 'Réessayer de charger les préférences';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'TEMPS D\'ENTRAÎNEMENT HEBDOMADAIRE · $toStringAsFixed h';
  }

  @override
  String get tapADayToCycle =>
      'Touche un jour pour alterner Entraînement / Repos / Renforcement.';

  @override
  String get wipeAllData => 'Effacer toutes les données';

  @override
  String get wipeAllDataSubtitle =>
      'Tout ce qui se trouve sur cet appareil, comme après une nouvelle installation';

  @override
  String get wipeTitle => 'Effacer toutes les données ?';

  @override
  String get wipeMessage =>
      'Cela efface tout ce que Fjelia conserve sur cet appareil : activités, plans, valeurs de santé, photos et vidéos, réglages et connexions. Impossible d’annuler. Fais d’abord une sauvegarde si tu veux garder tes données.';

  @override
  String get wipeMakeBackup => 'Faire une sauvegarde';

  @override
  String get wipeContinue => 'Continuer';

  @override
  String get wipeSureTitle => 'Vraiment tout effacer ?';

  @override
  String get wipeSureMessage =>
      'Fjelia redémarre ensuite comme après une nouvelle installation. Apple Santé et les services connectés gardent leurs propres données ; les modèles d’IA téléchargés restent.';

  @override
  String get wipeConfirm => 'Tout effacer';

  @override
  String get wipeRunning => 'Effacement de toutes les données…';

  @override
  String get wipeRecordingActive => 'Arrête d’abord l’enregistrement.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport : deux jeux de zones différents';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia gardait tes zones à deux endroits, et elles diffèrent. Lesquelles sont justes ? Ton choix s’applique depuis le début des zones actuelles.';

  @override
  String get hrZoneConflictHistory => 'Historique des zones';

  @override
  String get hrZoneConflictSettings => 'Anciens réglages';

  @override
  String get hrZoneConflictEstimate => 'Estimation (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Vérifie tes zones';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Mesuré avec les zones du $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Mesuré avec tes premières zones';

  @override
  String get zoneSourceManual => 'réglées par toi';

  @override
  String get zoneSourceDevice => 'de ta montre';

  @override
  String get zoneSourceLt1 => 'test LT1';

  @override
  String get zoneSourceLt2 => 'test LT2';

  @override
  String get zoneSourceLt2Bike => 'seuil vélo';

  @override
  String get zoneSourceDerived => 'd’après tes zones de course';

  @override
  String get zoneSourceEstimate => 'estimation (Karvonen)';

  @override
  String get zoneSourceResolved => 'ton choix';

  @override
  String get zoneSourceInitial => 'premières zones';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport : tes zones s’écartent de plus de 10 bpm de l’estimation ($zones). Les vérifier ?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Tes zones vélo sont au-dessus de tes zones de course. Elles sont d’habitude environ 5 bpm plus basses. Les vérifier ?';

  @override
  String get hrZoneUseEstimate => 'Utiliser l’estimation';

  @override
  String get zoneChangeStart => 'Changer la date de début';

  @override
  String get hrZoneNoticeTitle => 'Tes zones de FC ont changé';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source) : $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone dès $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'Zones de FC';

  @override
  String get hrZoneNoticeSetting => 'Me prévenir quand mes zones changent';

  @override
  String get hrZoneNoticeSettingHint =>
      'Quand ta montre change tes zones de FC. Au plus une fois par jour.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport : nouvelles zones de FC depuis le $date';
  }

  @override
  String get doubleDayOk => 'Double séance OK';

  @override
  String get doubleDayNeedsHours =>
      'Les doubles journées demandent au moins 5 h par semaine.';

  @override
  String get birthYearOptional => 'Année de naissance (facultatif)';

  @override
  String get addAnother => 'Ajouter un autre';

  @override
  String get knowYourBodyTrainSmarter =>
      'Connais ton corps.\nEntraîne-toi mieux.';

  @override
  String get allYourHealthDevicesOne =>
      'Tous tes appareils de santé. Une seule vue intelligente.';

  @override
  String get areYouReadyToTrain => 'Es-tu prêt à t\'entraîner aujourd\'hui ?';

  @override
  String get hrvRecoveryScoreRestingHr =>
      'VFC · Score de récupération · FC au repos';

  @override
  String get didYouActuallyRecoverLast =>
      'As-tu vraiment récupéré cette nuit ?';

  @override
  String get sleepStagesDeepSleepSpo =>
      'Phases de sommeil · Sommeil profond · SpO₂';

  @override
  String get isYourBloodPressureUnder => 'Ta tension est-elle sous contrôle ?';

  @override
  String get continuousBpNightDippingTrends =>
      'Tension continue · Baisse nocturne · Tendances';

  @override
  String get howHardDidYouPush => 'À quel point as-tu forcé cette semaine ?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Charge d\'entraînement · TRIMP · Score de contrainte';

  @override
  String get isYourBodyCompositionImproving =>
      'Ta composition corporelle s\'améliore-t-elle ?';

  @override
  String get weightBodyFatMuscleMass =>
      'Poids · Masse grasse · Masse musculaire';

  @override
  String get getStarted => 'Commencer';

  @override
  String get yourDataStaysOnYour =>
      'Vos données. Vous choisissez ce que vous partagez.';

  @override
  String get bodyScale => 'Pèse-personne';

  @override
  String get bodyComposition => 'Composition corporelle';

  @override
  String get sleep => 'SOMMEIL';

  @override
  String get sleepPerformance => 'PERFORMANCE DU SOMMEIL';

  @override
  String get sleepHistory => 'Historique du sommeil';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String lessLabel(Object label) {
    return 'Moins de $label';
  }

  @override
  String moreLabel(Object label) {
    return 'Plus de $label';
  }

  @override
  String get gymMode => 'Mode salle';

  @override
  String get finishWorkout => 'Terminer la séance';

  @override
  String get workoutActions => 'Actions de la séance';

  @override
  String get discardWorkout => 'Abandonner la séance';

  @override
  String get allSetsRecorded => 'Toutes les séries enregistrées';

  @override
  String get reviewSets => 'Revoir les séries';

  @override
  String get rest => 'REPOS';

  @override
  String plannedResttarget(Object restTarget) {
    return 'Prévu $restTarget';
  }

  @override
  String get seconds => 'Secondes';

  @override
  String get everySetIsSavedAs =>
      'Chaque série est enregistrée au fur et à mesure. Ferme cet écran quand tu veux et reprends depuis la séance prévue.';

  @override
  String get cancel => 'Annuler';

  @override
  String get unofficialTitle => 'Connexion non officielle';

  @override
  String unofficialAccountBody(String service) {
    return '$service n’est ni proposé ni pris en charge par son fabricant : Fjelia se connecte comme le fait l’app du fabricant. La connexion peut cesser de fonctionner à tout moment, et son utilisation peut aller à l’encontre des conditions d’utilisation de $service. Utilise-la uniquement avec ton propre compte. Tes identifiants restent sur cet appareil.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia lit $service directement en Bluetooth, sans l’app, le compte ni les serveurs du fabricant. Ce n’est ni proposé ni pris en charge par le fabricant. Cela peut cesser de fonctionner à tout moment, et son utilisation peut aller à l’encontre des conditions du fabricant. Utilise-le uniquement avec ton propre appareil.';
  }

  @override
  String get unofficialAccept => 'J’ai compris';

  @override
  String get apply => 'Appliquer';

  @override
  String get effortScale => 'Échelle d\'effort';

  @override
  String get setType => 'Type de série';

  @override
  String get reps => 'Répétitions';

  @override
  String get range => 'Plage';

  @override
  String get time => 'Durée';

  @override
  String get t45Or100 => '45 ou 1:00';

  @override
  String get blankWhenNotSet => 'Vide si non défini';

  @override
  String get redBand => 'Bande rouge';

  @override
  String get t90Or130 => '90 ou 1:30';

  @override
  String get blankWhenUnknown => 'Vide si inconnu';

  @override
  String get usePlannedLoad => 'Utiliser la charge prévue';

  @override
  String get blankWhenNotMeasured => 'Vide si non mesuré';

  @override
  String get exercise => 'Exercice';

  @override
  String get changingTheLoadConventionStarts =>
      'Changer la convention de charge crée un historique séparé pour cet exercice.';

  @override
  String get barbellMachine => 'Barre, machine…';

  @override
  String get load => 'Charge';

  @override
  String get loadRefersTo => 'La charge se rapporte à';

  @override
  String get t2ForAPair => '2 pour une paire';

  @override
  String get repetitions => 'Répétitions';

  @override
  String get availablePlatesOrDumbbells => 'Disques ou haltères disponibles';

  @override
  String get rememberForThisEquipment => 'Mémoriser pour cet équipement';

  @override
  String get findOrNameAnExercise => 'Trouver ou nommer un exercice';

  @override
  String createTrim(Object trim) {
    return 'Créer « $trim »';
  }

  @override
  String get customExercise => 'Exercice personnalisé';

  @override
  String get smallestLoadStep => 'Plus petit pas de charge';

  @override
  String whatRemoved(Object what) {
    return '$what supprimé';
  }

  @override
  String get undo => 'Annuler';

  @override
  String get retry => 'Réessayer';

  @override
  String get performance => 'Performance';

  @override
  String get addExercise => 'Ajouter un exercice';

  @override
  String get finishLog => 'Terminer le journal';

  @override
  String get keepAsDraft => 'Garder comme brouillon';

  @override
  String actionsForName(Object name) {
    return 'Actions pour $name';
  }

  @override
  String get editExercise => 'Modifier l\'exercice';

  @override
  String get moveUp => 'Monter';

  @override
  String get moveDown => 'Descendre';

  @override
  String get addSet => 'Ajouter une série';

  @override
  String get removeLastSet => 'Supprimer la dernière série';

  @override
  String get saveAsTemplate => 'Enregistrer comme modèle';

  @override
  String savedTitleAsATemplate(Object title) {
    return '« $title » enregistré comme modèle. Cette séance reste inchangée tant que tu ne l\'enregistres pas.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Série $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · Toutes les séries de travail';
  }

  @override
  String labelRest(Object label) {
    return 'Repos $label';
  }

  @override
  String get secondsOrMSs => 'Secondes ou m:ss';

  @override
  String get applyToAllSets => 'Appliquer à toutes les séries';

  @override
  String get duplicate => 'Dupliquer';

  @override
  String get supersetWithNext => 'Superset avec la suivante';

  @override
  String get circuitWithNext => 'Circuit avec la suivante';

  @override
  String actionsForSetN(Object n) {
    return 'Actions pour la série $n';
  }

  @override
  String get editSet => 'Modifier la série';

  @override
  String get duplicateSet => 'Dupliquer la série';

  @override
  String get removeSet => 'Supprimer la série';

  @override
  String labelActions(Object label) {
    return 'Actions $label';
  }

  @override
  String get editRests => 'Modifier les repos';

  @override
  String get ungroup => 'Dissocier';

  @override
  String get editExercises => 'Modifier les exercices';

  @override
  String get unsavedChanges => 'Modifications non enregistrées';

  @override
  String couldNotSaveError(Object error) {
    return 'Impossible d\'enregistrer : $error';
  }

  @override
  String get history => 'Historique';

  @override
  String get exercises => 'Exercices';

  @override
  String get noExercisesArePlannedFor =>
      'Aucun exercice n\'est encore prévu pour cette séance. Les notes ci-dessus la décrivent.';

  @override
  String get addExercises => 'Ajouter des exercices';

  @override
  String get fromTheBuiltInTemplate =>
      'Issu du modèle intégré. Les charges sont à toi ; l\'historique apparaît après ta première séance enregistrée.';

  @override
  String get shareExerciseList => 'Partager la liste d\'exercices';

  @override
  String get noSavedStrengthTemplatesYet =>
      'Aucun modèle de force enregistré pour l\'instant. Enregistres-en un depuis une séance prévue.';

  @override
  String get compareWith => 'Comparer avec';

  @override
  String estimated1rmUnit(Object unit) {
    return '1RM estimé $unit';
  }

  @override
  String get plannedNotRecorded => 'Prévu, non enregistré';

  @override
  String get notes => 'Notes';

  @override
  String get editPerformance => 'Modifier la performance';

  @override
  String get compareWithASavedWorkout => 'Comparer avec une séance enregistrée';

  @override
  String get sessions => 'Séances';

  @override
  String get radarUnavailableRetry => 'Radar indisponible · Réessayer';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Données météo par RainViewer';

  @override
  String get openstreetmapContributors => '© contributeurs d\'OpenStreetMap';

  @override
  String get weather => 'Météo';

  @override
  String get weatherUnavailableRetry => 'Météo indisponible · Réessayer';

  @override
  String get chooseAFixedLocationIn =>
      'Choisis un lieu fixe dans les réglages Météo et position, ou autorise l\'accès à la position pour la météo locale.';

  @override
  String get locationSettings => 'Réglages de position';

  @override
  String get retryLocation => 'Réessayer la position';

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
    return 'Bulbe humide $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Jour de prévision précédent';

  @override
  String get nextForecastDay => 'Jour de prévision suivant';

  @override
  String daysDayForecast(Object days) {
    return 'Prévisions sur $days jours';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'Ce fournisseur fournit actuellement $days jours de prévision sur $days2.';
  }

  @override
  String get now => 'Maintenant';

  @override
  String get sunriseSunset => 'Lever / coucher du soleil';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Utiliser';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Les détails des exercices n\'ont pas été fournis par cette source d\'activité.';

  @override
  String get logFromPlan => 'Enregistrer depuis le plan';

  @override
  String get addExerciseDetails => 'Ajouter les détails des exercices';

  @override
  String get loadSuggestion => 'Suggestion de charge';

  @override
  String get applyToThisWorkout => 'Appliquer à cette séance';

  @override
  String get keepCurrentLoad => 'Garder la charge actuelle';

  @override
  String get setLoadStep => 'Définir le pas de charge';

  @override
  String get viewSupportingSets => 'Voir les séries concernées';

  @override
  String get supportingSets => 'Séries concernées';

  @override
  String get noRecordedSessionsYet =>
      'Aucune séance enregistrée pour l\'instant.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return 'Démonstration de $name. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'Aucune balance trouvée. Monte sur la balance et réessaie.';

  @override
  String get scalePaired => 'Balance associée';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Associé – prêt à mesurer';

  @override
  String get chooseHiloCuff => 'Choisir le brassard Hilo';

  @override
  String get noCuffFoundWakeYour =>
      'Aucun brassard trouvé. Réveille ton brassard et relance la recherche.';

  @override
  String get hiloCuffAktiiaC => 'Brassard Hilo (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia => 'Tension à la demande via BLE';

  @override
  String get selectHiloPodWristband => 'Sélectionner le Hilo Pod (bracelet)';

  @override
  String get rescan => 'Relancer la recherche';

  @override
  String get noDevicesFoundTapTo =>
      'Aucun appareil trouvé. Touche ↻ pour relancer la recherche.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · VFC ponctuelle';

  @override
  String get aSeparateHrvReadingBefore =>
      'Une mesure de VFC distincte avant ou après l\'entraînement. Ces mesures ne remplacent pas la VFC nocturne de Garmin et ne modifient pas ton score de préparation.';

  @override
  String get wearTheStrapWithMoist =>
      'Porte la ceinture avec les électrodes humidifiées. Reste immobile et respire normalement. Utilise la même posture et la même durée pour comparer. Après l\'entraînement, note combien de temps tu t\'es reposé d\'abord.';

  @override
  String get measurement => 'Mesure';

  @override
  String get posture => 'Posture';

  @override
  String get recordingLengthPlus1Min =>
      'Durée d\'enregistrement · plus 1 min de stabilisation';

  @override
  String get t2Minutes => '2 minutes';

  @override
  String get t5Minutes => '5 minutes';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minutes depuis la fin de l\'entraînement (facultatif)';

  @override
  String get sessionOrNotesOptional => 'Séance ou notes (facultatif)';

  @override
  String connectName(Object name) {
    return 'Connecter $name';
  }

  @override
  String get findPolarH10 => 'Rechercher le Polar H10';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Connecté : $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'En attente de la fréquence cardiaque et des intervalles RR. Vérifie le contact de la ceinture.';

  @override
  String get startMeasurement => 'Démarrer la mesure';

  @override
  String get cancelMeasurement => 'Annuler la mesure';

  @override
  String get spotHrvRmssd => 'VFC ponctuelle · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length intervalles exploitables · $toStringAsFixed % de couverture';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD : $lnRmssd · RMSSD brut : $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'La qualité du signal est trop faible pour enregistrer. Refais la mesure avec un bon contact de la ceinture. Il faut au moins 95 % d\'intervalles exploitables et 90 % de couverture.';

  @override
  String get savedToSpotHrvHistory =>
      'Enregistré dans l\'historique de VFC ponctuelle.';

  @override
  String get newMeasurement => 'Nouvelle mesure';

  @override
  String get signalScreeningExcludesPoorContact =>
      'Le filtrage du signal exclut les mauvais contacts, les RR hors de 250–2500 ms et les intervalles à plus de 25 % de la médiane locale. Les lacunes ne sont pas comblées. Ce n\'est ni un test médical ni un score de préparation autonome.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'Historique · $label · $label2 · $duration min';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Seules les mesures de même contexte, posture et durée sont affichées ensemble.';

  @override
  String get noMatchingMeasurementsYet =>
      'Aucune mesure correspondante pour l\'instant.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'Exporter les intervalles RR (CSV)';

  @override
  String get deleteMeasurement => 'Supprimer la mesure';

  @override
  String get remindMeToMeasureHrv =>
      'Me rappeler de mesurer la VFC après l\'entraînement';

  @override
  String get appleHealthIsNoLonger => 'Apple Santé n\'est plus disponible';

  @override
  String get later => 'Plus tard';

  @override
  String get reconnect => 'Reconnecter';

  @override
  String get gripStrength => 'Force de préhension';

  @override
  String get leftKg => 'Gauche (kg)';

  @override
  String get rightKg => 'Droite (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'G $leftKg · D $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Les notifications sont désactivées. Tu peux toujours mesurer depuis ta séance.';

  @override
  String get noRemindersFrom2200 => 'Aucun rappel de 22:00 à 07:00';

  @override
  String get aReminderThatWouldFall =>
      'Un rappel qui tomberait dans cette plage est ignoré, pas reporté au matin.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Les rappels arrivent discrètement dans la liste des notifications.';

  @override
  String get noForecastForThisDay => 'Aucune prévision pour ce jour';

  @override
  String get fullscreen => 'Plein écran';

  @override
  String source(Object source) {
    return '● $source';
  }

  @override
  String get temperatureC => '● Température °C';

  @override
  String get rainMm => '▥ Pluie mm';

  @override
  String get uvIndex => '— Indice UV';

  @override
  String get closeFullscreenWeatherChart =>
      'Fermer le graphique météo en plein écran';

  @override
  String get sleepStages => 'PHASES DE SOMMEIL';

  @override
  String get noStageTimelineForThis =>
      'Aucune chronologie des phases pour cette nuit.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Exemples uniquement : vérifie et saisis les valeurs de l\'étiquette de ton produit par portion. Laisse vides les nutriments inconnus ; saisis 0 seulement si la valeur est connue.';

  @override
  String get nutritionStrategy => 'Stratégie nutritionnelle';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'Aucune stratégie nutritionnelle d\'avant-séance n\'a été enregistrée.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g de glucides/h · $fluid ml/h · $sodium mg de sodium/h';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Prévisions mises à jour : vérifie ou recalcule la stratégie enregistrée.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Stratégie enregistrée $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'Total pendant l\'effort : $totalCarbs g de glucides · $totalFluid ml · $totalSodium mg de sodium';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Toutes les 20 min : environ $carbs g de glucides et $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Les quantités à emporter comptent des contenants entiers ; il n\'est pas obligatoire de tout consommer.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Séance modifiée : vérifie ou recalcule la stratégie enregistrée.';

  @override
  String get conditionsAndFeedingPlan => 'Conditions et plan d\'alimentation';

  @override
  String get editStrategy => 'Modifier la stratégie';

  @override
  String get recalculate => 'Recalculer';

  @override
  String get actualNutrition => 'Nutrition réelle';

  @override
  String get someProductValuesAreUnknown =>
      'Certaines valeurs de produits sont inconnues ; les totaux sont incomplets.';

  @override
  String get logFoodAndFluids => 'Enregistrer aliments et liquides';

  @override
  String get recordWhatYouActuallyHad =>
      'Note ce que tu as réellement consommé. L\'apport prévu n\'est pas copié dans ce journal.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Minutes écoulées, arrêts compris (facultatif)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Durée enregistrée : $activity min';
  }

  @override
  String get compareWithSavedStrategy =>
      'Comparer avec la stratégie enregistrée';

  @override
  String get useMatchedSessionIfAvailable =>
      'Utiliser la séance correspondante si disponible';

  @override
  String get noPlanComparison => 'Aucune comparaison avec le plan';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable => 'Stratégie liée indisponible';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Supprimer l\'apport';

  @override
  String get addFoodOrDrink => 'Ajouter un aliment ou une boisson';

  @override
  String get iHadNoIntake => 'Je n\'ai rien consommé';

  @override
  String get giGutComfort => 'Confort digestif';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'Ce qui a marché / symptômes / problèmes d\'accès';

  @override
  String get saveDraft => 'Enregistrer le brouillon';

  @override
  String get skipLoggingThisActivity => 'Ne pas enregistrer cette activité';

  @override
  String get nutritionAndFluids => 'Nutrition et hydratation';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Produits, tolérance et pertes de sueur mesurées';

  @override
  String get postWorkoutIntakeReminder =>
      'Rappel d\'apport après l\'entraînement';

  @override
  String get onceAfterARecentEndurance =>
      'Une fois après une séance d\'endurance récente ; heures calmes 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Ajouter un rapport de tension Hilo';

  @override
  String get readingPdfReportsIsOnly =>
      'La lecture des rapports PDF n\'est disponible que sur iOS et macOS.';

  @override
  String get chooseAnotherReport => 'Choisir un autre rapport';

  @override
  String get biologicalAge => 'Âge biologique';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂max $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Contribution des facteurs';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Plage estimée : $round–$round2 ans. Estimation d\'un modèle, pas un diagnostic médical.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'Aucune mesure d\'énergie pour ce jour';

  @override
  String get scanningStepOnTheScale =>
      'Recherche… monte sur la balance quand tu es prêt.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Tour de taille : $waist cm – à mettre à jour chaque mois dans Profil';
  }

  @override
  String get measuring => 'Mesure…';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get systolic => 'Systolique';

  @override
  String get diastolic => 'Diastolique';

  @override
  String get heartRate => 'Fréquence cardiaque';

  @override
  String get weight => 'Poids';

  @override
  String get bodyFat => 'Masse grasse';

  @override
  String get duration => 'Durée';

  @override
  String get deep => 'Profond';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Nom de l\'activité';

  @override
  String get sport => 'Sport';

  @override
  String get distance => 'Distance';

  @override
  String get saved => 'Enregistré';

  @override
  String get connectionFailedCheckYourInternet =>
      'Échec de la connexion. Vérifie ta connexion internet.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get passwordTooShort => 'Mot de passe trop court';

  @override
  String get loginFailedCheckYourEmail =>
      'Échec de la connexion. Vérifie ton e-mail et ton mot de passe.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Échec de la connexion. Vérifie tes identifiants et ta connexion internet.';

  @override
  String get region => 'Région';

  @override
  String get hiloPod => 'Hilo Pod';

  @override
  String get hiloAccount => 'Compte Hilo';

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
  String get renphoAccount => 'Compte Renpho';

  @override
  String get garminConnectEmail => 'E-mail Garmin Connect';

  @override
  String get verifyMfaCode => 'Vérifier le code MFA';

  @override
  String get verificationCode => 'Code de vérification';

  @override
  String errorE(Object e) {
    return 'Erreur : $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'Aucun Hilo Pod trouvé. Vérifie qu\'il est chargé et à proximité.';

  @override
  String scanFailedE(Object e) {
    return 'Échec de la recherche : $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Rechercher le pod';

  @override
  String get scanForPolarH10 => 'Rechercher le Polar H10';

  @override
  String get couldNotReachPolarCheck =>
      'Impossible de joindre Polar. Vérifie ta connexion.';

  @override
  String get signInAndSendWorkout => 'Se connecter et envoyer la séance';

  @override
  String get scanForScale => 'Rechercher la balance';

  @override
  String get passwordRequired => 'Mot de passe requis';

  @override
  String get enterYourPhoneNumberWith =>
      'Saisis ton numéro de téléphone (avec l\'indicatif du pays, p. ex. +33…) et ton e-mail Suunto.';

  @override
  String get enterThePinFromThe => 'Saisis le code PIN reçu par SMS.';

  @override
  String get incorrectPinPleaseTryAgain => 'PIN incorrect. Réessaie.';

  @override
  String get phoneNumber => 'Numéro de téléphone';

  @override
  String get suuntoAccountEmail => 'E-mail du compte Suunto';

  @override
  String get enterPinFromSms => 'Saisir le PIN reçu par SMS';

  @override
  String get verifyConnect => 'Vérifier et connecter';

  @override
  String get sendSmsCode => 'Envoyer le code par SMS';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'Impossible d\'enregistrer les préférences : $e';
  }

  @override
  String get mon => 'Lun';

  @override
  String get tue => 'Mar';

  @override
  String get wed => 'Mer';

  @override
  String get thu => 'Jeu';

  @override
  String get fri => 'Ven';

  @override
  String get sat => 'Sam';

  @override
  String get sun => 'Dim';

  @override
  String get male => 'Homme';

  @override
  String get female => 'Femme';

  @override
  String get other => 'Autre';

  @override
  String get running => 'Course à pied';

  @override
  String get trailRunning => 'Course en sentier';

  @override
  String get cycling => 'Cyclisme';

  @override
  String get swimming => 'Natation';

  @override
  String get triathlon => 'Triathlon';

  @override
  String get hiking => 'Randonnée';

  @override
  String get rowing => 'Aviron';

  @override
  String get buildMyPlan => 'Créer mon plan';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Garde des heures de coucher et de lever régulières pour soutenir ta routine de sommeil.';

  @override
  String get thisWorkoutHasNoSets => 'Cette séance n\'a aucune série.';

  @override
  String loadName(Object name) {
    return 'Charge ($name)';
  }

  @override
  String get setLabel => 'Série';

  @override
  String get lowestReps => 'Répétitions minimales';

  @override
  String get highestReps => 'Répétitions maximales';

  @override
  String get repsPerSide => 'Répétitions par côté';

  @override
  String get fromReps => 'De (rép.)';

  @override
  String get toReps => 'À (rép.)';

  @override
  String get addedLoad => 'Charge ajoutée';

  @override
  String get assistance => 'Assistance';

  @override
  String get tempoOptional => 'Tempo (facultatif)';

  @override
  String get notesOptional => 'Notes (facultatif)';

  @override
  String get enterTheRepetitionsDone => 'Saisis les répétitions effectuées.';

  @override
  String plannedUnit(Object unit) {
    return 'Prévu $unit';
  }

  @override
  String get repsDone => 'Répétitions effectuées';

  @override
  String get resistance => 'Résistance';

  @override
  String get implementsLabel => 'Accessoires';

  @override
  String get name => 'Nom';

  @override
  String get instructionsOptional => 'Instructions (facultatif)';

  @override
  String get remember => 'Mémoriser';

  @override
  String get notSavedYet => 'Pas encore enregistré';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get couldNotSave => 'Impossible d\'enregistrer';

  @override
  String get plannedValuesAreHintsNot =>
      'Les valeurs prévues sont des indications, pas des résultats. Touche une série pour l\'enregistrer.';

  @override
  String get completedAsPlanned => 'Terminé comme prévu';

  @override
  String get save => 'Enregistrer';

  @override
  String get nameTheTemplate => 'Nomme le modèle.';

  @override
  String setN(Object n) {
    return 'Série $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Les modifications ne s\'appliquent qu\'à cette séance. Les séances terminées et les autres restent inchangées.';

  @override
  String get saveForThisWorkout => 'Enregistrer pour cette séance';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Connu pour $known séries chargées sur $of';
  }

  @override
  String get sessionEstimate => 'Estimation de la séance';

  @override
  String get calculatedRange => 'Plage calculée';

  @override
  String get timedWork => 'Travail chronométré';

  @override
  String get strengthTraining => 'Renforcement musculaire';

  @override
  String get theExercisesCouldNotBe => 'Impossible de charger les exercices.';

  @override
  String get resumeWorkout => 'Reprendre la séance';

  @override
  String get strengthWorkout => 'Séance de renforcement';

  @override
  String get untitledTemplate => 'Modèle sans titre';

  @override
  String get theRecordedExercisesCouldNot =>
      'Impossible de charger les exercices enregistrés.';

  @override
  String get exercisesPerformed => 'Exercices effectués';

  @override
  String get comparedWithThePlanAs =>
      'Comparé au plan tel qu\'il était au début de l\'enregistrement.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Charge de travail maximale ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => '1RM estimé, milieu de la plage';

  @override
  String get noLoggedSessionsYet =>
      'Aucune séance enregistrée pour l\'instant.';

  @override
  String get noRadarFramesAvailable => 'Aucune image radar disponible';

  @override
  String get playRadar => 'Lire le radar';

  @override
  String get pauseRadar => 'Mettre le radar en pause';

  @override
  String get high => 'Élevé';

  @override
  String get clear => 'Dégagé';

  @override
  String get bodyweight => 'Poids du corps';

  @override
  String get resistance2 => 'Résistance —';

  @override
  String assistUnit(Object unit) {
    return 'Assistance $unit';
  }

  @override
  String get reps2 => 'Rép. —';

  @override
  String get notRecorded => 'Non enregistré';

  @override
  String get skipped => 'Ignoré';

  @override
  String get health => 'Santé';

  @override
  String get manual => 'Manuel';

  @override
  String expandName(Object name) {
    return 'Développer $name';
  }

  @override
  String get open => 'Ouvrir';

  @override
  String get noScalePaired => 'Aucune balance associée';

  @override
  String get paired => 'Associé';

  @override
  String get change => 'Modifier';

  @override
  String get noCuffPaired => 'Aucun brassard associé';

  @override
  String get noPolarH10FoundWear =>
      'Aucun Polar H10 trouvé. Porte la ceinture, humidifie les électrodes et vérifie qu\'aucune autre app n\'utilise les deux connexions Bluetooth.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Saisis les minutes écoulées depuis la fin de l\'entraînement, de 0 à 1440.';

  @override
  String get timingFollowsYourWorkout => 'Le moment suit ta séance.';

  @override
  String get recordingStayStill => 'Enregistrement · reste immobile';

  @override
  String get meanHrBpm => 'FC moyenne · bpm';

  @override
  String get pairAPolarH10First => 'Associe d\'abord un Polar H10.';

  @override
  String get around30MinutesAfterTraining =>
      'Environ 30 minutes après l\'entraînement, lorsque la séance est disponible à temps.';

  @override
  String get reminderDiagnostics => 'Diagnostic des rappels';

  @override
  String get forecast => 'Prévisions';

  @override
  String forecastRange(int count) {
    return 'Zone ombrée : écart de $count prévisions';
  }

  @override
  String get enterAName => 'Saisis un nom';

  @override
  String get enterAValidAmount => 'Saisis une quantité valide';

  @override
  String get enterAPositiveAmount => 'Saisis une quantité positive';

  @override
  String get maximum120GH => 'Maximum 120 g/h';

  @override
  String get carbohydrateTargetGH => 'Objectif glucides g/h';

  @override
  String get fluidTargetMlH => 'Objectif liquides ml/h';

  @override
  String get sodiumTargetMgHNot => 'Objectif sodium mg/h (pas le sel)';

  @override
  String get surfaceFeedingAccess => 'Surface / accès au ravitaillement';

  @override
  String get expectedAscentM => 'Dénivelé positif prévu m';

  @override
  String get expectedAltitudeM => 'Altitude prévue m';

  @override
  String get humidity => 'Humidité %';

  @override
  String get windKmH => 'Vent km/h';

  @override
  String get dayForecast => 'Prévisions du jour';

  @override
  String get enteredConditions => 'Conditions saisies';

  @override
  String get productFoodName => 'Nom du produit / aliment';

  @override
  String get servingsQuantity => 'Portions / quantité';

  @override
  String get when => 'Quand';

  @override
  String get carbohydrateGServing => 'Glucides g / portion';

  @override
  String get fluidMlServing => 'Liquide ml / portion';

  @override
  String get caffeineMgServing => 'Caféine mg / portion';

  @override
  String get proteinGServing => 'Protéines g / portion';

  @override
  String get gel => 'Gel';

  @override
  String get water => 'Eau';

  @override
  String get sportsDrink => 'Boisson sportive';

  @override
  String get bar => 'Barre';

  @override
  String get finishIntakeLog => 'Terminer le journal d\'apport';

  @override
  String get importing => 'Importation…';

  @override
  String importNewreadings(Object newReadings) {
    return 'Importer $newReadings';
  }

  @override
  String get reading => 'Lecture…';

  @override
  String get chooseReportPdf => 'Choisir un rapport (PDF)';

  @override
  String get yourTrainingHistoryIsReady =>
      'Ton historique d\'entraînement est prêt';

  @override
  String get importingYourTrainingHistory =>
      'Importation de ton historique d\'entraînement';

  @override
  String get stopImport => 'Arrêter l\'importation';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Briefing sans IA';

  @override
  String get noBriefing => 'Aucun briefing';

  @override
  String get ruleBasedSummaryFromYour =>
      'Résumé basé sur des règles à partir de tes données de santé – aucun appel d\'API';

  @override
  String get hideTheBriefingCard => 'Masquer la carte de briefing';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'Gestion d\'état';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Cartes interactives';

  @override
  String get chartsGraphs => 'Graphiques et diagrammes';

  @override
  String get secureCredentialStorage => 'Stockage sécurisé des identifiants';

  @override
  String get markdownRendering => 'Rendu Markdown';

  @override
  String get appleOnDeviceAi => 'IA Apple sur l\'appareil';

  @override
  String get cryptography => 'Cryptographie';

  @override
  String get appleHealthHealthConnect => 'Apple Santé et Health Connect';

  @override
  String get runtimePermissions => 'Autorisations d\'exécution';

  @override
  String get shareExport => 'Partage et export';

  @override
  String get openUrls => 'Ouvrir des URL';

  @override
  String get internationalisation => 'Internationalisation';

  @override
  String get utilities => 'Utilitaires';

  @override
  String get icons => 'Icônes';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Retour sur Fjelia';

  @override
  String get couldNotSendTheReport =>
      'Impossible d\'envoyer le rapport. Ton texte est toujours là. Réessaie.';

  @override
  String get yourEmail => 'Ton e-mail';

  @override
  String get enterAValidEmailAddress => 'Saisis une adresse e-mail valide.';

  @override
  String get subject => 'Objet';

  @override
  String get sending => 'Envoi…';

  @override
  String get sendReport => 'Envoyer le rapport';

  @override
  String get sleepRecovery => 'Sommeil et récupération';

  @override
  String get activitiesTraining => 'Activités et entraînement';

  @override
  String get bodyWellness => 'Corps et bien-être';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Balance Renpho';

  @override
  String get connected => 'Connecté';

  @override
  String get notConnected => 'Non connecté';

  @override
  String get manage => 'Gérer';

  @override
  String get connect => 'Connecter';

  @override
  String get habits => 'Habitudes';

  @override
  String get smokingAlcohol => 'Tabac, alcool';

  @override
  String get clinicalLab => 'Analyses';

  @override
  String get hba1cLipidsKidney => 'HbA1c, lipides, reins';

  @override
  String get sex => 'Sexe';

  @override
  String get smoking => 'Tabagisme';

  @override
  String get never => 'Jamais';

  @override
  String get former => 'Ancien';

  @override
  String get current => 'Actuel';

  @override
  String get hba1c => 'HbA1c';

  @override
  String get diabetes => 'Diabète';

  @override
  String get prediabetes => 'Prédiabète';

  @override
  String get type1 => 'Type 1';

  @override
  String get type2 => 'Type 2';

  @override
  String get apob => 'ApoB';

  @override
  String get optionalPlansAndPaceGuides =>
      'Facultatif. Les plans et les repères d\'allure l\'utilisent ; le dénivelé ci-dessus influence aussi l\'entraînement.';

  @override
  String get addRaceGoal2 => 'Ajouter un objectif de course';

  @override
  String get editRaceGoal => 'Modifier l\'objectif de course';

  @override
  String get trailRunning2 => 'Course en sentier';

  @override
  String get roadCycling => 'Cyclisme sur route';

  @override
  String get gravel => 'Gravel';

  @override
  String get indoorRowing => 'Aviron en salle';

  @override
  String get selectDate => 'Choisir la date';

  @override
  String get committed => 'Engagé';

  @override
  String get flexible => 'Flexible';

  @override
  String get notGoing => 'Pas de participation';

  @override
  String get notSaid => 'Non précisé';

  @override
  String get finish => 'Temps d\'arrivée';

  @override
  String get saveGoal => 'Enregistrer l\'objectif';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Exporter toutes les séances enregistrées sous forme de tableur.';

  @override
  String get backupsIncludeYourHealthData =>
      'Les sauvegardes incluent tes données de santé, tes plans d\'entraînement et les réglages du profil. Les identifiants de connexion sont exclus. La restauration remplace les données locales.';

  @override
  String get trail => 'Sentier';

  @override
  String get inlineSkating => 'Roller en ligne';

  @override
  String get nordicClassic => 'Ski nordique classique';

  @override
  String get skateSkiing => 'Ski de skating';

  @override
  String get strength => 'Renforcement';

  @override
  String get walking => 'Marche';

  @override
  String get yoga => 'Yoga';

  @override
  String get skiing => 'Ski';

  @override
  String get climbing => 'Escalade';

  @override
  String get monday => 'Lundi';

  @override
  String get sunday => 'Dimanche';

  @override
  String get month => 'Mois';

  @override
  String get week => 'Semaine';

  @override
  String get list => 'Liste';

  @override
  String get train => 'Entraînement';

  @override
  String get restDay => 'Repos';

  @override
  String get kilogramsKg => 'Kilogrammes (kg)';

  @override
  String get poundsLb => 'Livres (lb)';

  @override
  String get regenerateWorkouts => 'Régénérer les séances';

  @override
  String get starting => 'Démarrage';

  @override
  String get allPlannedWorkoutsDeleted =>
      'Toutes les séances prévues ont été supprimées.';

  @override
  String get searching => 'Recherche…';

  @override
  String get searchCity => 'Rechercher une ville';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Position fixe enregistrée. La météo va s\'actualiser.';

  @override
  String get locationDisabledThePlanWeather =>
      'Position désactivée. La carte météo du plan est masquée.';

  @override
  String locationSetToName(Object name) {
    return 'Position définie sur $name';
  }

  @override
  String get notEnoughDaytimeAndNighttime =>
      'Pas assez de mesures de jour et de nuit';

  @override
  String get onlyTheWeightWasReceived =>
      'Seul le poids a été reçu. Pour la masse grasse, les muscles et les autres valeurs, reste pieds nus sur les électrodes métalliques jusqu\'à la fin de la mesure.';

  @override
  String get addYourWaistInProfile =>
      'Ajoute ton tour de taille dans Profil pour la graisse viscérale.';

  @override
  String get manualActivity => 'Activité manuelle';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'Ces identifiants sont stockés chiffrés sur ton appareil (trousseau iOS / Android Keystore). Ils ne sont jamais envoyés à un autre serveur que Hilo.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Les identifiants Coros sont stockés chiffrés sur ton appareil. Fjelia lit les données directement via l\'API cloud de Coros, la même que l\'application web Coros Training Hub.';

  @override
  String get connectAnyCombinationYouCan =>
      'Connecte la combinaison de ton choix – tu pourras toujours en ajouter plus tard dans les réglages.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Les identifiants Garmin sont stockés chiffrés sur ton appareil. Fjelia utilise l\'API Garmin Connect non officielle, la même approche que de nombreuses apps communautaires.';

  @override
  String get enterTheVerificationCode => 'Saisir le code de vérification';

  @override
  String get appleHealthDataAccess =>
      'Fjelia lit tes données de santé depuis Apple Santé. Avec ton autorisation, elle peut aussi y écrire des données synchronisées. Gère les accès dans les réglages de ton appareil.';

  @override
  String get scanAgain => 'Rechercher à nouveau';

  @override
  String get wearTheHiloBandDuring =>
      'Porte le bracelet Hilo pendant le sommeil pour un suivi continu de la tension. Les données se synchronisent automatiquement chaque matin à l\'ouverture de l\'app.';

  @override
  String get noPolarH10FoundWear2 =>
      'Aucun Polar H10 trouvé. Porte la ceinture avec les électrodes humides et vérifie qu\'aucune autre app (ou montre) n\'y est connectée, puis relance la recherche.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Porte la ceinture avec les électrodes humides avant la recherche. Mesure ensuite via + → Mesure VFC Polar H10 ; les résultats apparaissent à côté de ta VFC nocturne.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Connecté. Les séances prévues peuvent maintenant être envoyées à Polar. Les séances plus anciennes sont importées lors de la prochaine synchronisation complète de l\'historique.';

  @override
  String get saveYourPolarFlowLogin =>
      'Enregistre ta connexion Polar Flow pour envoyer des séances prévues et importer des séances de plus de 30 jours. Elle reste dans le trousseau de cet appareil et n\'est envoyée qu\'à Polar. Envoie une séance depuis sa fiche du planning, puis synchronise Polar Flow avec ta montre. Vérifie que tes zones de fréquence cardiaque Polar correspondent à celles de Fjelia.';

  @override
  String get signInToSendThis =>
      'Connecte-toi pour envoyer cette séance à ton calendrier Polar Flow. Ta connexion reste dans le trousseau de cet appareil et n\'est envoyée qu\'à Polar. Après l\'envoi, synchronise Polar Flow avec ta montre.';

  @override
  String get checkAndSave => 'Vérifier et enregistrer';

  @override
  String get noScaleFoundStepOn =>
      'Aucune balance trouvée. Monte sur la balance pour la réveiller, puis relance la recherche.';

  @override
  String get stepOnTheScaleBefore =>
      'Monte sur la balance avant la recherche pour la réveiller. Plus tard, utilise + → Balance RENPHO pour mesurer.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Les identifiants Renpho sont stockés chiffrés sur ton appareil. Fjelia communique directement avec l\'API cloud de Renpho.';

  @override
  String get couldNotSendSmsCheck =>
      'Impossible d\'envoyer le SMS. Vérifie ton numéro de téléphone et ta connexion internet.';

  @override
  String get theEmailIsUsedFor =>
      'L\'e-mail sert à signer les requêtes de façon sécurisée et n\'est pas envoyé aux serveurs Suunto.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto utilise la vérification par SMS (comme l\'app Suunto). Un code PIN à usage unique sera envoyé sur ton téléphone. Tes identifiants sont stockés chiffrés uniquement sur l\'appareil.';

  @override
  String get tellUsAboutYourRace =>
      'Parle-nous de ta course et de ton emploi du temps. Fjelia construit ton plan maintenant et détermine ton niveau à partir de tes activités passées (Garmin, Suunto, Polar, COROS, Apple Santé) une fois téléchargées.';

  @override
  String get noAccountConnectedSoFjelia =>
      'Aucun compte connecté, donc Fjelia n\'a pas d\'historique pour apprendre. Connecte Garmin, Suunto, Polar, COROS ou Apple Santé et ton entraînement réel décidera.';

  @override
  String get yourPastActivitiesAreStill =>
      'Tes activités passées sont encore en cours d\'importation. Tu peux déjà créer ton plan – il sera affiné automatiquement à la fin de l\'importation.';

  @override
  String get buildingYourPlan => 'Création de ton plan…';

  @override
  String get saveContinue => 'Enregistrer et continuer';

  @override
  String get addYourMainPriorityA =>
      'Ajoute ta course principale (priorité A). Le plan est périodisé en fonction : base, développement, pic et affûtage.';

  @override
  String get noMeasurementsYet => 'Aucune mesure pour l\'instant';

  @override
  String get date => 'Date';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'Le sommeil profond est inférieur à l\'optimum ($round %). Évite l\'alcool et les repas copieux 3 h avant le coucher.';
  }

  @override
  String get finishWithSetsOpen => 'Terminer avec des séries ouvertes ?';

  @override
  String get completeThePlannedWorkout => 'Terminer la séance prévue ?';

  @override
  String get marksThePlannedSessionAs =>
      'Marque la séance prévue comme terminée avec cette séance.';

  @override
  String get discardThisWorkout => 'Abandonner cette séance ?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Supprime la séance et chaque série enregistrée.';

  @override
  String assistanceName(Object name) {
    return 'Assistance ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Saisis des secondes ou m:ss.';

  @override
  String get enterTheLoadAsA => 'Saisis la charge sous forme de nombre.';

  @override
  String get loadCannotBeNegative => 'La charge ne peut pas être négative.';

  @override
  String get enterTheEffortValue => 'Saisis la valeur d\'effort.';

  @override
  String get nameTheExercise => 'Nomme l\'exercice.';

  @override
  String get atLeastOneImplement => 'Au moins un accessoire.';

  @override
  String get anIncrementMustBePositive => 'Un incrément doit être positif.';

  @override
  String get enterAPositiveStep => 'Saisis un pas positif.';

  @override
  String get repsInReserve => 'Répétitions en réserve';

  @override
  String get loadPerImplement => 'Charge par accessoire';

  @override
  String get restAfterThisSet => 'Repos après cette série';

  @override
  String get enterHowLongTheSet => 'Saisis la durée de la série.';

  @override
  String get repsDonePerSide => 'Répétitions effectuées par côté';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Prévu $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext => 'Repos pris avant la série suivante';

  @override
  String get equipment => 'Équipement';

  @override
  String get implementsUsedTogether => 'Accessoires utilisés ensemble';

  @override
  String get smallestLoadStepOptional =>
      'Plus petit pas de charge (facultatif)';

  @override
  String get theSmallestChangeYourPlates =>
      'La plus petite variation permise par tes disques, haltères ou machine, mémorisée pour cet équipement.';

  @override
  String get loadStep => 'Pas de charge';

  @override
  String get finishWithIncompleteData =>
      'Terminer avec des données incomplètes ?';

  @override
  String get leaveWithoutSaving => 'Quitter sans enregistrer ?';

  @override
  String get theLastChangeCouldNot =>
      'La dernière modification n\'a pas pu être enregistrée.';

  @override
  String get comparedWithAPlanChosen =>
      'Comparé à un plan choisi après la séance. Les valeurs prévues sont des indications, pas des résultats.';

  @override
  String get lastSet => 'Dernière série';

  @override
  String get templateName => 'Nom du modèle';

  @override
  String get betweenExercises => 'Entre les exercices';

  @override
  String get betweenRounds => 'Entre les tours';

  @override
  String get discardChanges => 'Abandonner les modifications ?';

  @override
  String get yourEditsToThisWorkout =>
      'Tes modifications de cette séance ne sont pas enregistrées.';

  @override
  String get estimatedDuration => 'Durée estimée';

  @override
  String get workingSets => 'Séries de travail';

  @override
  String get estimatedExternalVolume => 'Volume externe estimé';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Charge passée de $unit à $unit2 après ta revue (règle v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'La séance prévue ne contient aucun exercice à enregistrer.';

  @override
  String get completedSets => 'Séries terminées';

  @override
  String get knownExternalVolume => 'Volume externe connu';

  @override
  String get updateStrengthSessions2 =>
      'Mettre à jour les séances de renforcement ?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Les séances à venir sont replanifiées à partir d\'aujourd\'hui : le renforcement suit tes objectifs de course à chaque jour de renforcement, avec des séances variées. Les séances terminées et ignorées sont conservées ; les exercices que tu as modifiés dans une prochaine séance de renforcement sont remplacés.';

  @override
  String get thisSessionUsesAnEarlier =>
      'Cette séance utilise un ancien modèle de renforcement. Les plans mis à jour varient le renforcement selon la phase et l\'objectif de course et utilisent chaque jour de renforcement.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'Le 1RM estimé utilise Epley et Brzycki sur les séries de travail terminées de 1 à 10 répétitions avec une charge connue, affiché comme la plage entre les deux. C\'est une estimation, pas un maximum testé.';

  @override
  String get localWeather => 'Météo locale';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get low => 'Faible';

  @override
  String get moderate => 'Modéré';

  @override
  String get overcast => 'Couvert';

  @override
  String get partlyCloudy => 'Partiellement nuageux';

  @override
  String collapseName(Object name) {
    return 'Réduire $name';
  }

  @override
  String get variableLoads => 'Charges variables';

  @override
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  ) {
    return 'Règle v$strengthProgressionRuleVersion : les $strengthProgressionMinSessions dernières séances comparables, chaque série au sommet de sa cible de répétitions, avec effort enregistré et pas plus dur que prévu. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Monte sur ta balance avant la recherche';

  @override
  String get scanning => 'Recherche…';

  @override
  String get pair => 'Associer';

  @override
  String get selectYourAktiiaPWristband =>
      'Sélectionne ton bracelet AKTIIA P…. Pose-le sur le chargeur pour le réveiller s\'il n\'apparaît pas.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Mesure interrompue pendant que l\'app était en arrière-plan. Refais-la.';

  @override
  String get noRecentRrDataWith =>
      'Aucune donnée RR récente avec un bon contact. Vérifie la ceinture et refais la mesure.';

  @override
  String get settlingStayStill => 'Stabilisation · reste immobile';

  @override
  String get deleteSpotHrvMeasurement =>
      'Supprimer la mesure de VFC ponctuelle ?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'Cela supprime l\'enregistrement et ses intervalles RR bruts.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Santé ne répond plus, Fjelia l\'a donc déconnecté et ne lit ni n\'écrit plus de données de santé.\n\nAutorise à nouveau Fjelia dans Réglages → Santé → Accès aux données et appareils → Fjelia, puis reconnecte Apple Santé.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'Cela supprime la mesure de force de préhension sélectionnée.';

  @override
  String get hideReminderDiagnostics => 'Masquer le diagnostic des rappels';

  @override
  String get loading => 'Chargement…';

  @override
  String get touchTheChartForDetails => 'Touche le graphique pour les détails';

  @override
  String get indoor => 'Intérieur';

  @override
  String get road => 'Route';

  @override
  String get technical => 'Technique';

  @override
  String get snow => 'Neige';

  @override
  String get pool => 'Piscine';

  @override
  String get openWater => 'Eau libre';

  @override
  String get ambientTemperatureC => 'Température ambiante °C';

  @override
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  ) {
    return 'Emporte environ $gels gels ($gelCarbs g de glucides chacun) + $bottles × bidons de $bottleMl ml. $drinkCarbs g de glucides proviennent de la poudre de boisson.';
  }

  @override
  String get intakeNotRecorded => 'Apport non enregistré';

  @override
  String get loggingDeclinedIntakeUnknown =>
      'Enregistrement refusé – apport inconnu';

  @override
  String get confirmedNoIntake => 'Confirmé : aucun apport';

  @override
  String get draft => 'Brouillon · ';

  @override
  String get actualIntakePerServing => 'Apport réel · par portion';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minute de la séance (pendant seulement, facultatif)';

  @override
  String get sodiumMgServingNotSalt => 'Sodium mg / portion (pas le sel)';

  @override
  String get comfortable => 'Confortable';

  @override
  String get mildSymptoms => 'Symptômes légers';

  @override
  String get moderateSymptoms => 'Symptômes modérés';

  @override
  String get severeSymptoms => 'Symptômes sévères';

  @override
  String get personalNutritionSettings => 'Réglages nutritionnels personnels';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Tolérance aux glucides entraînée g/h (jusqu\'à 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Exporte le rapport mensuel en PDF dans l\'app Hilo, puis choisis-le ici. Seules les mesures sont importées ; le nom, l\'e-mail et les données corporelles du rapport sont ignorés.';

  @override
  String get nothingNewAllReadingsWere =>
      'Rien de nouveau : toutes les mesures étaient déjà enregistrées.';

  @override
  String get historyImportIncomplete =>
      'Importation de l\'historique incomplète';

  @override
  String get youCanKeepUsingFjelia =>
      'Tu peux continuer à utiliser Fjelia, mais garde-la ouverte : iOS met l\'importation en pause quand l\'app est en arrière-plan et la reprend à la prochaine ouverture. Ton plan est calibré à la fin de l\'importation.';

  @override
  String get addYourBirthYearIn =>
      'Ajoute ton année de naissance dans Réglages → Profil pour voir ton estimation.';

  @override
  String get fitnessAge => 'Âge de forme';

  @override
  String get estLifespan => 'Espérance de vie est.';

  @override
  String get delta => 'Écart';

  @override
  String couldNotOpenKey(Object key) {
    return 'Impossible d\'ouvrir $key';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence n\'est pas disponible sur cet appareil. Utilisez Free AI ou choisissez un autre fournisseur.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Résumé personnalisé du matin, midi, après-midi et soir';

  @override
  String get enterASubject => 'Saisis un objet.';

  @override
  String get message => 'Message';

  @override
  String get enterAMessageOfAt =>
      'Saisis un message d\'au moins 10 caractères.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (tension artérielle)';

  @override
  String get renphoBodyScale => 'Renpho (pèse-personne)';

  @override
  String get hiloPodCuff => 'Hilo Pod / brassard';

  @override
  String disconnectLabel(Object label) {
    return 'Déconnecter $label ?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'Tes mesures enregistrées restent sur cet appareil.';

  @override
  String get notEnoughRecentHeartRate =>
      'Pas assez de données récentes de fréquence cardiaque pour ajuster les zones.';

  @override
  String get aerobicBase => 'Base aérobie';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Seuil lactique';

  @override
  String get birthYearHeightWaist =>
      'Année de naissance, taille, tour de taille';

  @override
  String get enterAValidValue => 'Saisis une valeur valide';

  @override
  String get birthYear => 'Année de naissance';

  @override
  String get height => 'Taille';

  @override
  String get waist => 'Tour de taille';

  @override
  String get yearsSinceQuit => 'Années depuis l\'arrêt';

  @override
  String get cigarettesPerDay => 'Cigarettes par jour';

  @override
  String get standardDrinksPerMonth => 'Verres standard par mois';

  @override
  String get enterAValidNumber => 'Saisis un nombre valide';

  @override
  String get enterARaceName => 'Saisis un nom de course';

  @override
  String get useHMmOrH =>
      'Utilise h:mm ou h:mm:ss, un temps que tu pourrais vraiment courir';

  @override
  String get flexibleThePlanMayDrop =>
      'Flexible : le plan peut abandonner cet événement s\'il entre en conflit avec un plus important.';

  @override
  String get selectARaceDate => 'Choisis une date de course';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'C\'est dix fois (ou un dixième de) la distance habituelle de $likely km. Utiliser $likely km à la place ?';
  }

  @override
  String get addGoal => 'Ajouter l\'objectif';

  @override
  String get restoreFailed => 'Échec de la restauration';

  @override
  String get replaceLocalData => 'Remplacer les données locales ?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Restaurer cette sauvegarde remplace tous les enregistrements locaux de santé et d\'entraînement. Les identifiants de connexion existants sont conservés.';

  @override
  String get openingBackupZip => 'Ouverture du ZIP de sauvegarde';

  @override
  String get addAFutureRaceGoal =>
      'Ajoute d\'abord un objectif de course à venir.';

  @override
  String get deleteAllWorkouts2 => 'Supprimer toutes les séances ?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'Cela supprime les séances prévues sur ce téléphone et sur ta plateforme de montre connectée. Les activités terminées sont conservées.';

  @override
  String get regenerateWorkouts2 => 'Régénérer les séances ?';

  @override
  String get noRaceGoalsYetAdd =>
      'Aucun objectif de course pour l\'instant. Ajoutes-en un ou synchronise depuis Garmin.';

  @override
  String get deleteRaceGoal => 'Supprimer l\'objectif de course ?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Échec de la suppression : $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'Toutes les séances prévues ont été supprimées. Supprimées de tes plateformes : $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Utilisation de la position actuelle : $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Sommeil';

  @override
  String get typeBloodPressure => 'Tension artérielle';

  @override
  String get addHiloBpReportPdf => 'Ajouter un rapport de tension Hilo (PDF)';

  @override
  String get hiloCuffBle => 'Brassard Hilo (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / oxymètre de pouls';

  @override
  String get typeWeightScale => 'Pèse-personne';

  @override
  String get polarH10HrvMeasurement => 'Mesure VFC Polar H10';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'L\'échantillonnage commencerait environ $minutes min après la fin de ta séance.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'L\'échantillonnage a démarré $minutes min après la fin de ta séance.';
  }

  @override
  String get unknown => 'Inconnu';

  @override
  String get before => 'Avant';

  @override
  String get during => 'Pendant';

  @override
  String get after => 'Après';

  @override
  String get enumWarmUp => 'Échauffement';

  @override
  String get enumWorking => 'Travail';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Technique';

  @override
  String get enumExternalLoad => 'Charge externe';

  @override
  String get enumBandResistance => 'Bande / résistance';

  @override
  String get enumTotalLoad => 'Charge totale';

  @override
  String get enumPerImplement => 'Par accessoire';

  @override
  String get enumOneImplement => 'Un accessoire';

  @override
  String get enumBothSides => 'Les deux côtés';

  @override
  String get enumAlternatingTotalReps => 'Alterné, total des répétitions';

  @override
  String get enumPartial => 'Partiel';

  @override
  String get enumFailed => 'Échec';

  @override
  String get enumStraightSets => 'Séries classiques';

  @override
  String get enumSuperset => 'Superset';

  @override
  String get enumCircuit => 'Circuit';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Avant l\'entraînement';

  @override
  String get enumAfterTraining => 'Après l\'entraînement';

  @override
  String get enumResting => 'Au repos';

  @override
  String get enumSeated => 'Assis';

  @override
  String get enumLyingDown => 'Allongé';

  @override
  String get duringRoutineGelsAreNot =>
      'Pendant : les gels réguliers ne sont pas nécessaires pour cette séance courte/facile. Bois selon ta soif.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'Pendant : répartis glucides et boissons en petites prises régulières. Compte les glucides des boissons dans le même total que les gels et la nourriture.';

  @override
  String get fluidIsAnEditableStarting =>
      'Les liquides sont une estimation de départ modifiable, pas un quota. Appuie-toi sur la soif, l\'apport habituel et les pertes de sueur mesurées ; ne force pas à boire plus.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'Après : prends des glucides et un repas contenant des protéines. Privilégie le réapprovisionnement et la réhydratation si une autre séance approche.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Natation : place une bouteille étiquetée au bord du bassin et profite des pauses entre les séries pour boire ou t\'alimenter. Les conditions de la piscine peuvent différer de la météo extérieure.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Course à pied : emporte des gels/flasques accessibles ou prévois le ravitaillement aux postes ; entraîne-toi avec les mêmes produits et le même timing avant la course.';

  @override
  String get servingSizesAndToleranceMust =>
      'Les tailles de portion et la tolérance doivent être positives.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Saisis des mesures finies et non négatives.';

  @override
  String get targetsMustBeFiniteAnd =>
      'Les objectifs doivent être finis et non négatifs.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Les conditions doivent être finies ou inconnues.';

  @override
  String get humidityMustBeBetween0 =>
      'L\'humidité doit être comprise entre 0 et 100 %.';

  @override
  String get noIntakeCannotIncludeFood =>
      '« Aucun apport » ne peut pas inclure d\'aliments ni de boissons.';

  @override
  String get addAnItemOrConfirm =>
      'Ajoute un élément ou confirme que tu n\'as rien consommé.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Chaque apport nécessite un produit et un moment valide.';

  @override
  String get quantityMustBePositive => 'La quantité doit être positive.';

  @override
  String get thisActivityNoLongerExists => 'Cette activité n\'existe plus.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'La tolérance aux glucides entraînée ne doit pas dépasser 120 g/h.';

  @override
  String get measuredSweatRateMustBe =>
      'Le taux de sudation mesuré doit être positif ou laissé inconnu.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Augmente la tolérance entraînée dans les réglages de nutrition avant de choisir un objectif plus élevé.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'L\'objectif de liquides dépasse ton taux de sudation mesuré. Vérifie la mesure ou l\'objectif.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'Le temps de séance écoulé doit être positif ou laissé vide.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Les quantités d\'apport doivent être finies et non négatives.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'La stratégie sélectionnée est indisponible. Choisis une autre stratégie ou aucune comparaison.';

  @override
  String get recordYourWorkoutNutrition =>
      'Enregistre ta nutrition d\'entraînement';

  @override
  String get addTheFoodAndFluids =>
      'Ajoute les aliments et liquides que tu as réellement consommés dans l\'historique de ton activité.';

  @override
  String get logIntake => 'Enregistrer l\'apport';

  @override
  String nutritionReminderTitle(String name) {
    return 'Nouvelle activité : $name';
  }

  @override
  String get nutritionReminderBody => 'Ajoute ce que tu as mangé et bu.';

  @override
  String get nutritionReminderHrvHint =>
      'Ta VFC après l\'entraînement n\'est pas encore mesurée.';

  @override
  String get in30Minutes => 'Dans 30 minutes';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Les suggestions de charge ne couvrent que les séries classiques avec répétitions.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Nécessite $strengthProgressionMinSessions séances enregistrées de cet exercice.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'L\'historique récent est trop ancien pour une suggestion.';

  @override
  String get theLastSessionDidNot =>
      'La dernière séance n\'utilisait pas une charge connue unique.';

  @override
  String get theLoadChangedBetweenThe =>
      'La charge a changé entre les séances récentes.';

  @override
  String get notEverySetReachedThe =>
      'Toutes les séries n\'ont pas atteint le haut de leur objectif de répétitions.';

  @override
  String get recordEffortRirOrRpe =>
      'Enregistre l\'effort (RIR ou RPE) sur la dernière série pour obtenir des suggestions.';

  @override
  String get recentSetsWereHarderThan =>
      'Les séries récentes étaient plus dures que prévu.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'Cette séance a déjà sa propre charge ; elle reste telle que définie.';

  @override
  String get yourRecentSetsMetThe =>
      'Tes séries récentes respectent la règle de progression. Définis le plus petit pas de charge de cet équipement pour examiner une charge.';

  @override
  String get thisWorkoutNoLongerExists => 'Cette séance n\'existe plus.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'Ce plan de renforcement est illisible ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 =>
      'Ce plan de renforcement est illisible.';

  @override
  String get addAtLeastOneExercise => 'Ajoute au moins un exercice.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'Cette séance a été modifiée ailleurs. Tes modifications sont conservées ; recharge pour voir la version plus récente.';

  @override
  String get thePlanThisWorkoutIs =>
      'Le plan auquel cette séance est comparée est illisible.';

  @override
  String get thisLogWasChangedElsewhere =>
      'Ce journal a été modifié ailleurs. Tes saisies sont conservées ; recharge pour voir la version plus récente.';

  @override
  String get thisZipIsNotA =>
      'Ce ZIP n\'est pas une sauvegarde Fjelia prise en charge.';

  @override
  String get theBackupDatabaseIsDamaged =>
      'La base de données de la sauvegarde est endommagée.';

  @override
  String get invalidBackupData => 'Données de sauvegarde invalides.';

  @override
  String get backupTablesDoNotMatch =>
      'Les tables de la sauvegarde ne correspondent pas.';

  @override
  String get invalidBackupColumns => 'Colonnes de sauvegarde invalides.';

  @override
  String get migratingOriginalAppBackup =>
      'Migration de la sauvegarde de l\'app d\'origine';

  @override
  String get theOriginalBackupIsMissing =>
      'Il manque des tables requises dans la sauvegarde d\'origine.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'Le format de sauvegarde ou la version de la base de données ne correspond pas.';

  @override
  String get restoringRecords => 'Restauration des enregistrements';

  @override
  String get restoringSettings => 'Restauration des réglages';

  @override
  String get restoreComplete => 'Restauration terminée';

  @override
  String get effortMustBeANumber => 'L\'effort doit être un nombre.';

  @override
  String get theDurationEstimateMustBe =>
      'L\'estimation de durée doit être positive.';

  @override
  String get restCannotBeNegative => 'Le repos ne peut pas être négatif.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Saisis les répétitions effectuées ; le plan prévoit une plage.';

  @override
  String get enterTheLoadThePlan =>
      'Saisis la charge ; le plan n\'en prévoit aucune.';

  @override
  String get enterTheResistanceThePlan =>
      'Saisis la résistance ; le plan n\'en prévoit aucune.';

  @override
  String get poorSensorContact => 'Mauvais contact du capteur';

  @override
  String get moreThan25FromLocal => 'À plus de 25 % de la médiane locale';

  @override
  String get workoutNutrition => 'Nutrition d\'entraînement';

  @override
  String get postWorkoutFoodAndFluid =>
      'Rappel du journal d\'aliments et de liquides après l\'entraînement';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Rappel de mesure de VFC après l\'entraînement';

  @override
  String get rirRunsFrom0To => 'RIR va de 0 à 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE va de 1 à 10.';

  @override
  String get repetitionsCannotBeNegative =>
      'Les répétitions ne peuvent pas être négatives.';

  @override
  String get timedWorkMustBeLonger =>
      'Le travail chronométré doit durer plus de zéro seconde.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Choisis des répétitions ou un travail chronométré, pas les deux.';

  @override
  String get loadMustBeAFinite =>
      'La charge doit être un nombre fini et non négatif.';

  @override
  String get durationCannotBeNegative => 'La durée ne peut pas être négative.';

  @override
  String get hrTimeline => 'Chronologie de FC';

  @override
  String get dayTrainingLoad => 'Charge d\'entraînement du jour';

  @override
  String get weekdayComparison => 'Comparaison par jour de la semaine';

  @override
  String get weeklyTrainingLoad => 'Charge d\'entraînement hebdomadaire';

  @override
  String get zonePolarization => 'Polarisation des zones';

  @override
  String get elevationOverview => 'Aperçu du dénivelé';

  @override
  String get trainingMonitor => 'Suivi d\'entraînement';

  @override
  String get formAtlCtlTsb => 'Forme ATL / CTL / TSB';

  @override
  String get trainingPlanProgress => 'Progression du plan d\'entraînement';

  @override
  String get rhrSleep => 'FC au repos (sommeil)';

  @override
  String get hrvSleep => 'VFC (sommeil)';

  @override
  String get spo2Sleep => 'SpO₂ (sommeil)';

  @override
  String get respRate => 'Fréquence respiratoire';

  @override
  String get stress => 'Stress';

  @override
  String get skinTemp => 'Température cutanée';

  @override
  String get steps => 'Pas';

  @override
  String get tonightsSleep => 'Besoin de sommeil';

  @override
  String get activityLog => 'Journal d\'activité';

  @override
  String get activityLog2 => 'Journal d\'activité';

  @override
  String get history2 => 'HISTORIQUE';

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
  String get heatAcclimation2 => 'ACCLIMATATION À LA CHALEUR';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'DÉNIVELÉ';

  @override
  String get t12WeekHistory => 'HISTORIQUE SUR 12 SEMAINES';

  @override
  String get zonePolarization2 => 'POLARISATION DES ZONES';

  @override
  String get t5WeekHistory => 'HISTORIQUE SUR 5 SEMAINES';

  @override
  String get easy => 'FACILE %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones activités sur $recorded avec données de zones de FC';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples reconstituées à partir des échantillons de FC enregistrés';
  }

  @override
  String get easyZ12ModerateZ3 =>
      'Facile : Z1–2 · Modéré : Z3 · Intense : Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Les activités sans données de zones de FC sont exclues des pourcentages.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'MOY $average $unit';
  }

  @override
  String get weekdayComparison2 => 'COMPARAISON PAR JOUR DE LA SEMAINE';

  @override
  String get trainingPlanProgress2 => 'PROGRESSION DU PLAN D\'ENTRAÎNEMENT';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Semaine $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => 'CONTRE-LA-MONTRE DE 30 MIN – LT2';

  @override
  String get run30MinutesAtThe =>
      'Cours 30 minutes à l\'effort le plus soutenu que tu peux tenir – contrôlé, sans sprinter. Monte progressivement dans l\'effort ; ne pars pas trop vite. L\'allure et la FC moyennes des 20 dernières minutes sont ta LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Enregistre-le comme une sortie normale en extérieur. Lance ta montre, note l\'heure et cours 30 min à intensité de course.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 min au total · parcours plat · pas après un entraînement dur';

  @override
  String get doNotStartTooFast =>
      'Ne pars pas trop vite. Vise des intermédiaires réguliers.';

  @override
  String get theAppAveragesHrAnd =>
      'L\'app calcule la moyenne de la FC et de l\'allure sur les 20 dernières minutes du test, après l\'échauffement et les 10 premières minutes. Sélectionne l\'activité enregistrée dans Calculer.';

  @override
  String get lt2Pace => 'ALLURE LT2';

  @override
  String get activityRunningEnoughTimeFor =>
      'Activité (course, assez de temps pour échauffement + 30 min, avec FC)';

  @override
  String get selectTheTtActivity => 'Sélectionne l\'activité du test';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Échauffement avant le test';

  @override
  String roundMin(Object round) {
    return '$round min';
  }

  @override
  String get clearResults => 'Effacer les résultats';

  @override
  String get heartRate2 => 'FRÉQUENCE CARDIAQUE';

  @override
  String get paceSecKmLowerIs => 'Allure (s/km – plus bas = plus rapide)';

  @override
  String get thresholdsFitnessTests => 'Seuils et tests de forme';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'Allure VO₂';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'Définir la FTP manuellement';

  @override
  String get calculateFromAnActivity => 'Calculer à partir d\'une activité';

  @override
  String get setFtp => 'Définir la FTP';

  @override
  String get ftpWatts => 'FTP (watts)';

  @override
  String get ftpCyclingThresholdPower => 'FTP – PUISSANCE SEUIL EN CYCLISME';

  @override
  String get ftpHistory => 'HISTORIQUE FTP';

  @override
  String get updateFromActivity => 'METTRE À JOUR DEPUIS UNE ACTIVITÉ';

  @override
  String get tapAnActivityFtpBest =>
      'Touche une activité – FTP = meilleure puissance sur 20 min × 0,95';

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
      'Aucune sortie avec 20 minutes d\'échantillons de puissance continus.';

  @override
  String get enterFtpManually => 'Saisir la FTP manuellement';

  @override
  String get selectTheTestActivity => 'Sélectionne l\'activité du test';

  @override
  String get formAtlCtlTsb2 => 'FORME · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen =>
      'Fermer la forme d\'entraînement en plein écran';

  @override
  String get expandTrainingForm => 'Agrandir la forme d\'entraînement';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Calculé à partir du premier enregistrement de charge disponible. Les jours sans charge enregistrée comptent pour zéro ; l\'entraînement antérieur est inconnu.';

  @override
  String get trainingMonitor2 => 'SUIVI D\'ENTRAÎNEMENT';

  @override
  String get cyclingPowerZones => 'ZONES DE PUISSANCE EN CYCLISME';

  @override
  String get weeklyTrainingLoad2 => 'CHARGE D\'ENTRAÎNEMENT HEBDOMADAIRE';

  @override
  String get prevWeek => 'SEM. PRÉC.';

  @override
  String get bySport => 'PAR SPORT';

  @override
  String get noActivitiesThisWeek => 'Aucune activité cette semaine';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Séance Garmin · $scheduledDate';
  }

  @override
  String get yourNote => 'Ta note';

  @override
  String get askAiCoach => 'Demander à FjeliaAI';

  @override
  String get aiSettings => 'Réglages IA';

  @override
  String get askYourCoach => 'Demander à FjeliaAI…';

  @override
  String get sendMessage => 'Envoyer le message';

  @override
  String get sendFeedbackOrReportA => 'Envoyer un retour ou signaler un bogue';

  @override
  String get addMeasurement2 => 'Ajouter une mesure';

  @override
  String get syncLabel2 => 'Synchroniser';

  @override
  String get syncToday => 'Synchroniser aujourd\'hui';

  @override
  String get fullSync1Year => 'Synchro complète · 1 an';

  @override
  String get fullSyncComplete => 'Synchro complète · Terminée';

  @override
  String get syncingYourData => 'Synchronisation de tes données…';

  @override
  String lLeftkgRRightkgKg2(Object leftKg, Object rightKg) {
    return 'G $leftKg  D $rightKg kg';
  }

  @override
  String weightKgFatBodyfatMuscle(
    Object weight,
    Object bodyFat,
    Object muscleMass,
  ) {
    return '$weight kg · Gras $bodyFat % · Muscle $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Météo indisponible · Touche pour réessayer';

  @override
  String get weatherSetYourLocation => 'Météo · Définis ta position';

  @override
  String get t7DayForecast => 'PRÉVISIONS SUR 7 JOURS';

  @override
  String get minMax => 'min/max';

  @override
  String get rainMm2 => 'pluie mm';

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
    return 'Objectifs de course · $length';
  }

  @override
  String gWk(Object g) {
    return '$g sem.';
  }

  @override
  String weeks(Object weeks) {
    return '$weeks';
  }

  @override
  String get weeks2 => 'semaines';

  @override
  String get upcoming => 'À VENIR';

  @override
  String lengthMoreDays(Object length) {
    return '+ $length jours de plus';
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
  String get plannedCompletedSkipped => '○ Prévu   ● Terminé   ✕ Ignoré';

  @override
  String get heartRate3 => 'Fréquence cardiaque';

  @override
  String get watts => 'Watts';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'Les étapes totalisent $total ; le plan compte $plannedDurationMin min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Répartition typique pour ce type de séance ; aucune étape pour la calculer.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label reçoit chaque exercice avec ses séries, répétitions et charges. Les plages de répétitions, l\'effort et le tempo restent dans Fjelia.';
  }

  @override
  String get markAsRest => 'Marquer comme repos';

  @override
  String get changeSport => 'Changer de sport';

  @override
  String get replacementSport => 'Sport de remplacement';

  @override
  String get replacementLoadNote =>
      'La durée, les zones de fréquence cardiaque prévues et l\'objectif de charge sont conservés. Les objectifs d\'allure et de puissance sont adaptés au nouveau sport.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'La séance d\'origine sera retirée de ces calendriers d\'entraînement : $platforms.';
  }

  @override
  String get applySportChange => 'Planifier la séance de remplacement';

  @override
  String get restoreWorkout => 'Restaurer la séance';

  @override
  String get skipThisWorkout => 'Ignorer cette séance ?';

  @override
  String get previousWeek => 'Semaine précédente';

  @override
  String get backToThisWeek => 'Retour à cette semaine';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get nextWeek => 'Semaine suivante';

  @override
  String get today2 => 'AUJOURD\'HUI';

  @override
  String get route => 'PARCOURS';

  @override
  String get feedback => 'Retour';

  @override
  String get plannedWorkout => 'Séance prévue';

  @override
  String get delete => 'Supprimer';

  @override
  String get chatAi => 'Chat IA';

  @override
  String get trainingLoad => 'Charge d\'entraînement';

  @override
  String get dayTrainingLoad2 => 'CHARGE D\'ENTRAÎNEMENT DU JOUR';

  @override
  String get trimp => ' TRIMP';

  @override
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter) {
    return '$scoreBefore → $scoreAfter';
  }

  @override
  String get temperatureOverTime => 'TEMPÉRATURE AU FIL DU TEMPS';

  @override
  String roundh(Object round) {
    return '${round}h';
  }

  @override
  String get timeInHrZones => 'Temps dans les zones de FC';

  @override
  String get route2 => 'Parcours';

  @override
  String get start => 'Départ';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return 'Briefing $toUpperCase$substring';
  }

  @override
  String get chatWithAiAboutThis => 'Discuter de ce briefing avec l\'IA';

  @override
  String get whyThisRecommendation => 'Pourquoi cette recommandation ?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Jour précédent';

  @override
  String get nextDay => 'Jour suivant';

  @override
  String get updating => 'Mise à jour';

  @override
  String get resting => 'AU REPOS';

  @override
  String get noTimedReadings => 'Aucune mesure horodatée';

  @override
  String get avg => 'MOY';

  @override
  String get peak => 'PIC';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return '$avgHeartRate bpm moy.';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Moyenne pondérée dans le temps sur les périodes enregistrées. Les trous sans mesures sont exclus.';

  @override
  String get previousHeartRatePeriod =>
      'Période de fréquence cardiaque précédente';

  @override
  String get nextHeartRatePeriod => 'Période de fréquence cardiaque suivante';

  @override
  String get avgHr => 'FC moy.';

  @override
  String get restingHr => 'FC au repos';

  @override
  String get both => 'Les deux';

  @override
  String averagelabelFixedMs(Object averageLabel, Object fixed) {
    return '$averageLabel $fixed ms';
  }

  @override
  String get measureWithPolarH10 => 'Mesurer avec le Polar H10';

  @override
  String get ms => 'ms';

  @override
  String get noWorkoutInThisPeriod =>
      'Aucune séance de cette période n\'a de paire avant/après comparable.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Chaque séance compte une fois ; cela décrit tes paires, sans les noter.';
  }

  @override
  String get workoutFinished => 'Séance terminée ?';

  @override
  String get yourWorkoutIsNotIn =>
      'Ta séance n\'est pas encore dans Fjelia. Si elle est terminée, indique quand, et le rappel pourra suivre sa vraie fin. Sinon elle apparaîtra à la synchronisation de ta montre.';

  @override
  String get workoutFinished2 => 'Séance terminée';

  @override
  String get theWorkoutMustStartAfter =>
      'La séance doit commencer après la mesure et finir après son début, pas dans le futur.';

  @override
  String daysDAvg(Object days) {
    return '$days J moy.';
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
  String get previousPeriod => 'Période précédente';

  @override
  String get nextPeriod => 'Période suivante';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'La VFC nocturne reflète la récupération. Compare tes mesures à ta propre référence au fil du temps.';

  @override
  String get moveThisWorkout => 'DÉPLACER CETTE SÉANCE';

  @override
  String get pickDate => 'Choisir une date';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Déplacée depuis $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'VFC autour de cette séance';

  @override
  String get measureAfterTraining => 'Mesurer après l\'entraînement';

  @override
  String get measureAgain => 'Mesurer à nouveau';

  @override
  String get explainWithAi => 'Expliquer avec l\'IA';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Avant s\'est terminé $preGap avant le début.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length autre(s) mesure(s) après cette séance sont conservées comme observations supplémentaires.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'Aucune mesure de VFC enregistrée autour de cette séance.';

  @override
  String get measureHrv => 'Mesurer la VFC';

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
      'Une description de cette paire, pas une note pour la séance.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Pas encore assez de séances comparables, $eligible sur $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Pas encore assez de séances comparables ($eligible sur $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Tes $eligible séances similaires · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Moitié centrale $q1Ms à $q3Ms ms · médiane $medianMs ms · cette séance $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'facile';

  @override
  String get allOut => 'À fond';

  @override
  String workoutProfileDescription(Object description) {
    return 'Profil de la séance : $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'Aucune activité sur cette période';

  @override
  String get enableHeatAcclimationInTraining =>
      'Active l\'acclimatation à la chaleur dans les réglages d\'entraînement.';

  @override
  String get noElevationThisWeek => 'Aucun dénivelé cette semaine';

  @override
  String get noActivitiesSynced => 'Aucune activité synchronisée';

  @override
  String get noHrZoneData => 'Aucune donnée de zones de FC';

  @override
  String get easyJogGetHrElevated =>
      'Footing facile – monte la FC, jambes déliées';

  @override
  String get fastestSustainablePaceLikeA =>
      'Allure soutenable la plus rapide – comme une course de 30 min';

  @override
  String get walkCardiacRecovery => 'Marche – récupération cardiaque';

  @override
  String get selectTheTtActivityFirst =>
      'Sélectionne d\'abord l\'activité du test.';

  @override
  String get calculating => 'Calcul…';

  @override
  String get calculateLt2 => 'Calculer la LT2';

  @override
  String get enterFtpBetween30And => 'Saisis une FTP entre 30 et 1000 W.';

  @override
  String get aerobicThreshold => 'Seuil aérobie';

  @override
  String get functionalThresholdPower => 'Puissance au seuil fonctionnel';

  @override
  String get estimated => 'Estimé';

  @override
  String get afterWarmingUpRunFive =>
      'Après l\'échauffement, cours cinq minutes à ton effort soutenable le plus rapide. Enregistre la sortie avec des données de vitesse ou de distance.';

  @override
  String get recordAtLeast40Minutes =>
      'Enregistre au moins 40 minutes de course régulière à effort constant. Le test compare la fréquence cardiaque dans chaque moitié pour estimer la dérive aérobie.';

  @override
  String get theFastestFiveMinuteWindow =>
      'La fenêtre de cinq minutes la plus rapide donne ton allure VO2max.';

  @override
  String get noResultYet => 'Pas encore de résultat';

  @override
  String get calculateVo2maxPace => 'Calculer l\'allure VO2max';

  @override
  String get calculateLt1 => 'Calculer la LT1';

  @override
  String get loading2 => 'Chargement';

  @override
  String get unavailable => 'Indisponible';

  @override
  String get noTrainingHistory => 'Aucun historique d\'entraînement';

  @override
  String get fitnessCtl => 'Forme physique (CTL)';

  @override
  String get fatigueAtl => 'Fatigue (ATL)';

  @override
  String get formTsb => 'Fraîcheur (TSB)';

  @override
  String get noHistory => 'Aucun historique';

  @override
  String get fresh => 'Frais';

  @override
  String get optimal => 'Optimal';

  @override
  String get neutral => 'Neutre';

  @override
  String get tired => 'Fatigué';

  @override
  String get veryFatigued => 'Très fatigué';

  @override
  String get garminRunningVo2max => 'VO2max course Garmin';

  @override
  String get garminCyclingVo2max => 'VO2max cyclisme Garmin';

  @override
  String get aerobicThreshold2 => 'Seuil aérobie';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Dérive $drift % · $at';
  }

  @override
  String get activityHours => 'Heures d\'activité';

  @override
  String get activityKm => 'Km d\'activité';

  @override
  String get tap5MinuteMaxTest => 'Touche · test max de 5 min';

  @override
  String get setFtpToCalculatePower =>
      'Définis la FTP pour calculer les zones de puissance';

  @override
  String get cyclingPowerZones2 => 'Zones de puissance en cyclisme';

  @override
  String get setFtpToCalculatePower2 =>
      'Définis la FTP pour calculer les zones de puissance.';

  @override
  String get endurance => 'Endurance';

  @override
  String get threshold => 'Seuil';

  @override
  String get anaerobic => 'Anaérobie';

  @override
  String get whatExplainsThisRise => 'Qu\'est-ce qui explique cette hausse ?';

  @override
  String get whatExplainsThisDrop => 'Qu\'est-ce qui explique cette baisse';

  @override
  String get whatExplainsThisRise2 => 'Qu\'est-ce qui explique cette hausse';

  @override
  String get editsAreKeptInFjelia =>
      'Les modifications sont conservées dans Fjelia comme copie locale pour cette date. La séance sur Garmin n\'est pas modifiée.';

  @override
  String get howDoIExecuteThis => 'Comment exécuter cette séance ?';

  @override
  String shareHealthContextWithName(Object name) {
    return 'Partager le contexte de santé avec $name ?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Ton message et un résumé santé/entraînement seront envoyés à ce fournisseur d\'IA cloud. Les noms et le GPS sont exclus du résumé généré.';

  @override
  String get couldNotGetAReply =>
      'Impossible d\'obtenir une réponse. Vérifie tes réglages IA et réessaie.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Pose des questions sur ta récupération, ton entraînement ou le plan du jour.';

  @override
  String get noSyncYet => 'Pas encore synchronisé';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Dernière synchro : $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Saison : avec compromis';

  @override
  String get seasonNeedsYourDecision => 'Saison : nécessite ta décision';

  @override
  String get seasonCannotBeCombined => 'Saison : impossible à combiner';

  @override
  String get seasonProvisional => 'Saison : provisoire';

  @override
  String get season => 'Saison';

  @override
  String get allGoalsFit => 'Tous les objectifs sont compatibles.';

  @override
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal) {
    return 'Objectif $targetFinishSeconds$goal';
  }

  @override
  String estEstimateestimate2(Object estimate, Object estimate2) {
    return 'Est. $estimate$estimate2';
  }

  @override
  String doneDoneby(Object doneBy) {
    return 'Terminé · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Séance Garmin · $workout';
  }

  @override
  String get moveAnyway => 'Déplacer quand même ?';

  @override
  String get wattsNeedYourFtpSet =>
      'Les watts nécessitent ta FTP : définis-la dans Charge, Seuils.';

  @override
  String get mainTargetInWattsFrom =>
      'Objectif principal en watts d\'après ta FTP, la fréquence cardiaque sert de repère.';

  @override
  String get mainTargetHeartRateWatts =>
      'Objectif principal : fréquence cardiaque ; les watts ne sont pas définis sur la montre.';

  @override
  String get taperPhase => 'Phase d\'affûtage';

  @override
  String get recoverySession => 'Séance de récupération';

  @override
  String get closeToYourEvent => 'Proche de ton événement';

  @override
  String get noWorkoutStructureAvailable =>
      'Aucune structure de séance disponible.';

  @override
  String get aerobic => 'Aérobie';

  @override
  String get pushAgainToUpdateYour =>
      'Renvoie pour mettre à jour le calendrier de ta montre.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Séance envoyée à $label';
  }

  @override
  String get updating2 => 'Mise à jour…';

  @override
  String pushToLabel(Object label) {
    return 'Envoyer à $label';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Partager la liste d\'exercices pour $label';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Partager la séance pour $label';
  }

  @override
  String get whyNothingIsAddedTo =>
      'Pourquoi ? Rien n\'est ajouté pour le compléter.';

  @override
  String get workout => 'Séance';

  @override
  String get recordedActivityLinkedToThis =>
      'Activité enregistrée liée à cette séance';

  @override
  String get matchedToTheRecordedWorkout =>
      'Associé au début de la séance enregistrée';

  @override
  String get matchedByWorkoutNameSport =>
      'Associé par nom de séance, sport et date';

  @override
  String get matchedBySportDateAnd => 'Associé par sport, date et durée';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plan $plannedMinutes min';
  }

  @override
  String get maxHr => 'FC max';

  @override
  String get trainingLoad2 => 'Charge d\'entraînement';

  @override
  String get active => 'Actif';

  @override
  String get avgPace => 'Allure moy.';

  @override
  String get avgSpeed => 'Vitesse moy.';

  @override
  String get avgPower => 'Puissance moy.';

  @override
  String get elevation2 => 'Dénivelé';

  @override
  String get altitude => 'Altitude';

  @override
  String get explainMyHrvBeforeAnd =>
      'Explique ma VFC avant et après cette séance. Qu\'est-ce qui est comparable, qu\'est-ce qui ne l\'est pas et qu\'est-ce qui reste inconnu ?';

  @override
  String get deleteActivity => 'Supprimer l\'activité ?';

  @override
  String get removeThisActivityFromThe =>
      'Supprimer cette activité ? Elle reste supprimée, même après une nouvelle synchronisation de tes appareils. Tu peux la restaurer dans les Réglages, sous Supprimées récemment.';

  @override
  String get howDidThisSessionGo =>
      'Comment s\'est passée cette séance et qu\'est-ce que cela signifie pour mes prochains jours ?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Actuel $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings =>
      'À configurer dans les réglages d\'entraînement';

  @override
  String get couldNotLoadHeatData =>
      'Impossible de charger les données de chaleur – touche pour les détails';

  @override
  String get loadingHeatHistory => 'Chargement de l\'historique de chaleur…';

  @override
  String get noHeatDataYet => 'Pas encore de données de chaleur';

  @override
  String optimalLowHigh(Object low, Object high) {
    return 'Optimal $low–$high';
  }

  @override
  String optimalLowHighTrimp(Object low, Object high) {
    return 'Optimal : $low–$high TRIMP';
  }

  @override
  String get targetUnavailableSyncTrainingHistory =>
      'Objectif indisponible – synchronise l\'historique d\'entraînement';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'La séance a compté pour l\'accumulation de chaleur.';

  @override
  String get workoutDidNotAddHeat =>
      'La séance n\'a pas ajouté d\'accumulation de chaleur.';

  @override
  String get performanceTime => 'Performance / Temps';

  @override
  String get performanceDistance => 'Performance / Distance';

  @override
  String get noRecordedRoute => 'Aucun parcours enregistré';

  @override
  String get zoomIn => 'Zoom avant';

  @override
  String get zoomOut => 'Zoom arrière';

  @override
  String get fitRoute => 'Ajuster le parcours';

  @override
  String get fullscreenMap => 'Carte en plein écran';

  @override
  String get openstreetmapContributors2 => 'contributeurs d\'OpenStreetMap';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence est indisponible. Affichage d\'un résumé sans IA.';

  @override
  String get generateAiBriefing => 'Générer le briefing IA ?';

  @override
  String get retryAiBriefing => 'Réessayer le briefing IA';

  @override
  String get generateBriefing => 'Générer le briefing';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Discute de ce briefing avec moi et propose la meilleure prochaine action.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return 'Pourquoi cette recommandation ? Quels chiffres et quelles lacunes de données y ont mené, et qu\'est-ce qui la changerait ?\n\n$text';
  }

  @override
  String get avg2 => 'Moy.';

  @override
  String get peak2 => 'Pic';

  @override
  String get notEnoughContinuousReadingsFor =>
      'Pas assez de mesures continues pour une moyenne.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Couverture enregistrée : $inHours h $inMinutes min · moyenne pondérée dans le temps';
  }

  @override
  String get lying => 'Allongé';

  @override
  String get noHrvReadingsInThis => 'Aucune mesure de VFC sur cette période';

  @override
  String get overnightHrvComesFromYour =>
      'La VFC nocturne vient de ta montre, les mesures ponctuelles du Polar H10 (RMSSD). Les méthodes diffèrent : compare les tendances, pas les valeurs isolées.';

  @override
  String get noReadings => 'Aucune mesure';

  @override
  String get whenDidTheWorkoutStart => 'Quand la séance a-t-elle commencé ?';

  @override
  String get whenDidItEnd => 'Quand s\'est-elle terminée ?';

  @override
  String get last3Months => '3 derniers mois';

  @override
  String get lastYear => 'Dernière année';

  @override
  String lastDaysDays(Object days) {
    return '$days derniers jours';
  }

  @override
  String get monthView => 'Vue mensuelle';

  @override
  String get syncing => 'Synchronisation';

  @override
  String get trendUnavailable => 'Tendance indisponible';

  @override
  String get stable => 'Stable';

  @override
  String get increasing => 'En hausse';

  @override
  String get decreasing => 'En baisse';

  @override
  String get unclear => 'Incertain';

  @override
  String get notComparable => 'Non comparable';

  @override
  String get waitingForAfter => 'En attente de l\'après';

  @override
  String get afterOnly => 'Après seulement';

  @override
  String get waitingForTheActualWorkout =>
      'En attente de la fin réelle de la séance.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Rappel vers $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'Le rappel est dû. Mesure quand tu es prêt.';

  @override
  String get thisReminderIsNoLonger =>
      'Ce rappel n\'est plus d\'actualité. Ouvre la séance pour voir tes mesures.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Avant $fixed millisecondes. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'Après $fixed millisecondes';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Variation de $deltaMs millisecondes, $deltaPercent pour cent.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'Aucune mesure avant l\'entraînement enregistrée.';

  @override
  String get notMeasuredYet => 'Pas encore mesuré';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Exclues de la comparaison : $excludedTotal séances ($c).';
  }

  @override
  String get notFromThisWorkout => 'Pas de cette séance';

  @override
  String get useAsBefore => 'Utiliser comme avant';

  @override
  String get useAsAfter => 'Utiliser comme après';

  @override
  String get beforeNotMeasured => 'Avant · non mesuré';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Avant · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Séance · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'Après · pas encore mesuré';

  @override
  String afterTolocal(Object toLocal) {
    return 'Après · $toLocal';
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
    return 'Tes séances similaires ($eligible, $toLocal–$toLocal2) : médiane $medianMs ms, moitié centrale $q1Ms à $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => 'À quel point était-ce dur ? (RPE)';

  @override
  String get loadMetric => 'Charge';

  @override
  String get clearAction => 'Effacer';

  @override
  String get routeFinish => 'Arrivée';

  @override
  String get month2 => 'MOIS';

  @override
  String get week2 => 'SEMAINE';

  @override
  String get quarter => 'TRIMESTRE';

  @override
  String get year => 'ANNÉE';

  @override
  String get easy3 => 'FACILE';

  @override
  String get mod => 'MOD.';

  @override
  String get hard => 'INTENSE';

  @override
  String get protocol => 'PROTOCOLE';

  @override
  String get calculate => 'CALCULER';

  @override
  String get warmUp => 'ÉCHAUFFEMENT';

  @override
  String get coolDown => 'RETOUR AU CALME';

  @override
  String get ftpCycling => 'FTP cyclisme';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'CETTE SEMAINE · JUSQU\'ICI';

  @override
  String get duration2 => 'DURÉE';

  @override
  String get distance2 => 'DISTANCE';

  @override
  String get sport2 => 'SPORT';

  @override
  String get repeatSets => 'SÉRIES RÉPÉTÉES';

  @override
  String get aboutThisWorkout => 'À PROPOS DE CETTE SÉANCE';

  @override
  String get workoutStructure => 'STRUCTURE DE LA SÉANCE';

  @override
  String get health2 => 'SANTÉ';

  @override
  String get high2 => 'ÉLEVÉ';

  @override
  String get elevated => 'ÉLEVÉ';

  @override
  String get normal => 'NORMAL';

  @override
  String get tomorrow => 'DEMAIN';

  @override
  String get skipped2 => 'IGNORÉ';

  @override
  String get weeklyPlan => 'PLAN HEBDOMADAIRE';

  @override
  String get activityLog3 => 'JOURNAL D\'ACTIVITÉ';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'IGNORÉ · $toUpperCase';
  }

  @override
  String get primaryZone => 'ZONE PRINCIPALE';

  @override
  String get coachingCues => 'CONSEILS DU COACH';

  @override
  String get targets => 'OBJECTIFS';

  @override
  String get adaptation => 'ADAPTATION';

  @override
  String get done2 => 'TERMINÉ';

  @override
  String get notRecorded2 => 'NON ENREGISTRÉ';

  @override
  String get planned => 'PRÉVU';

  @override
  String get extra => 'SUPPLÉMENTAIRE';

  @override
  String get optimal2 => 'OPTIMAL';

  @override
  String get qualified => 'QUALIFIÉE';

  @override
  String get temp => 'TEMP.';

  @override
  String get humidity2 => 'HUMIDITÉ';

  @override
  String get pressure => 'PRESSION';

  @override
  String get wetBulb => 'BULBE HUMIDE';

  @override
  String get paceMinKm => 'Allure (min/km)';

  @override
  String get speedKmH => 'Vitesse (km/h)';

  @override
  String get elevationM => 'Dénivelé (m)';

  @override
  String get powerW => 'PUISSANCE (W)';

  @override
  String get performanceTime2 => 'PERFORMANCE / TEMPS';

  @override
  String get performanceDistance2 => 'PERFORMANCE / DISTANCE';

  @override
  String get load2 => 'CHARGE';

  @override
  String get day2 => 'JOUR';

  @override
  String get allTime => 'DEPUIS TOUJOURS';

  @override
  String get hrvAroundThisWorkout2 => 'VFC autour de cette séance. ';

  @override
  String get lowReserve => 'RÉSERVE FAIBLE';

  @override
  String get goodReserve => 'BONNE RÉSERVE';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Dernière mesure à $toLocal';
  }

  @override
  String get weeklyAvg => 'MOY. HEBDO';

  @override
  String get monthlyAvg => 'MOY. MENSUELLE';

  @override
  String get systolic2 => 'SYSTOLIQUE';

  @override
  String get diastolic2 => 'DIASTOLIQUE';

  @override
  String get hourlyVariation => 'VARIATION HORAIRE';

  @override
  String get dailyVariation => 'VARIATION QUOTIDIENNE';

  @override
  String get sys2 => 'SYS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'APPAREILS BLUETOOTH';

  @override
  String get accountsServices => 'COMPTES ET SERVICES';

  @override
  String get flowLoginOptional => 'CONNEXION FLOW (FACULTATIF)';

  @override
  String get polarFlowLogin => 'CONNEXION POLAR FLOW';

  @override
  String get raceGoal => 'OBJECTIF DE COURSE';

  @override
  String get experienceLevel => 'NIVEAU D\'EXPÉRIENCE';

  @override
  String get weeklySchedule2 => 'PLANNING HEBDOMADAIRE';

  @override
  String get sessionsPerDay2 => 'SÉANCES PAR JOUR';

  @override
  String get aboutYou => 'À PROPOS DE TOI';

  @override
  String get yourActivities2 => 'TES ACTIVITÉS';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Dernière mesure à $timestamp';
  }

  @override
  String get poorSleep => 'MAUVAIS SOMMEIL';

  @override
  String get fairSleep => 'SOMMEIL MOYEN';

  @override
  String get goodSleep => 'BON SOMMEIL';

  @override
  String get hoursOfSleep => 'HEURES DE SOMMEIL';

  @override
  String get sleepNeeded => 'SOMMEIL NÉCESSAIRE';

  @override
  String get deepSleep => 'SOMMEIL PROFOND';

  @override
  String get sleepRem => 'SOMMEIL PARADOXAL';

  @override
  String get sleepEfficiency => 'EFFICACITÉ';

  @override
  String get sleepFellAsleep => 'ENDORMI À';

  @override
  String get sleepWokeUp => 'RÉVEIL';

  @override
  String get exercises2 => 'EXERCICES';

  @override
  String get strengthSummary => 'RÉSUMÉ DU RENFORCEMENT';

  @override
  String get strengthDraft => 'RENFORCEMENT · BROUILLON';

  @override
  String get strengthFinishedWithGaps =>
      'RENFORCEMENT · TERMINÉ AVEC DES LACUNES';

  @override
  String get strength2 => 'RENFORCEMENT';

  @override
  String get wind => 'VENT';

  @override
  String get sun2 => 'SOLEIL';

  @override
  String get cloud => 'NUAGES';

  @override
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt) {
    return 'Données : $source · Mis à jour $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'MAINTENANT';

  @override
  String get awake => 'ÉVEILLÉ';

  @override
  String get light => 'LÉGER';

  @override
  String get deep2 => 'PROFOND';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'Clients HTTP';

  @override
  String get gpsLocation => 'Position GPS';

  @override
  String get hdlCholesterol => 'Cholestérol HDL';

  @override
  String get ldlCholesterol => 'Cholestérol LDL';

  @override
  String get raceName => 'NOM DE LA COURSE';

  @override
  String get mtb => 'VTT';

  @override
  String get distanceKm => 'Distance (km)';

  @override
  String get priority => 'PRIORITÉ';

  @override
  String get elevationGainM => 'Dénivelé positif (m)';

  @override
  String get targetTime => 'TEMPS VISÉ';

  @override
  String get raceDate => 'DATE DE LA COURSE';

  @override
  String get participation => 'PARTICIPATION';

  @override
  String get whatIWantFromIt => 'CE QUE J\'EN ATTENDS';

  @override
  String periodTimeline(Object period) {
    return '$period · ÉVOLUTION';
  }

  @override
  String get tabPlan => 'PLAN';

  @override
  String get tabLoad => 'CHARGE';

  @override
  String get tabCoach => 'COACH';

  @override
  String get hrDriftTestLt1 => 'TEST DE DÉRIVE DE FC – LT1';

  @override
  String get asSentByGarmin => 'TEL QU\'ENVOYÉ PAR GARMIN';

  @override
  String get noData2 => 'AUCUNE DONNÉE';

  @override
  String get noTarget => 'AUCUN OBJECTIF';

  @override
  String get noHeatLoad => 'AUCUNE CHARGE THERMIQUE';

  @override
  String get hrBpm => 'FC (bpm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'Briefing IA indisponible. Affichage d\'un résumé sans IA.';

  @override
  String get uvIndex2 => 'INDICE UV';

  @override
  String get aiBriefing => 'Briefing IA';

  @override
  String get uiFrameworkByGoogle => 'Framework d\'interface de Google';

  @override
  String get unableToLoadData => 'Impossible de charger les données';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Récupération $recovery / 100. Sommeil $sleep / 100. La charge d\'entraînement du jour est de $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Briefing du matin';

  @override
  String get lunchBriefing => 'Briefing du midi';

  @override
  String get afternoonBriefing => 'Briefing de l\'après-midi';

  @override
  String get eveningBriefing => 'Briefing du soir';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence n\'a pas pu produire de réponse exploitable : elle s\'est répétée ou a répété tes données. Reformule la question ou choisis un autre fournisseur d\'IA dans les réglages.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence n\'a pas pu répondre. Réessaie.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence n\'est pas disponible sur cet appareil.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence a refusé la langue de la requête. Essaie une question courte en anglais. Vérifie aussi les réglages de langue de l\'iPhone et de Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence n\'a pas pu traiter cette requête. Essaie une question plus courte.';

  @override
  String get messageTooLongForApple =>
      'Ce message est trop long pour Apple Intelligence. Raccourcis-le et renvoie-le.';

  @override
  String get vo2maxRunning => 'VO₂max course';

  @override
  String get vo2maxCycling => 'VO₂max cyclisme';

  @override
  String get vo2maxPaceLabel => 'Allure VO₂max';

  @override
  String get lt1Threshold => 'Seuil LT1';

  @override
  String get lt2Threshold => 'Seuil LT2';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value h la semaine précédente';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km la semaine précédente';
  }

  @override
  String get thirtyMinuteTimeTrial => 'Contre-la-montre de 30 minutes';

  @override
  String thirtyMinTtDate(Object date) {
    return 'TT 30 min · $date';
  }

  @override
  String get yesterday2 => 'HIER';

  @override
  String get briefHeadGreen => 'Tu es bien récupéré.';

  @override
  String get briefHeadYellow => 'Tu portes une certaine fatigue.';

  @override
  String get briefHeadRed => 'Tu es nettement fatigué.';

  @override
  String briefMain(Object reasons) {
    return 'Principales raisons : $reasons.';
  }

  @override
  String get briefAllClear =>
      'Aucune de tes valeurs ne montre de signal d\'alerte.';

  @override
  String get briefAdviceGreen => 'Entraîne-toi comme prévu.';

  @override
  String get briefAdviceYellow =>
      'Garde ton plan, mais n\'ajoute pas d\'intensité.';

  @override
  String get briefAdviceRed =>
      'La récupération d\'abord : journée facile ou repos.';

  @override
  String get briefProposalShorter =>
      'Fjelia propose de raccourcir et d\'alléger les séances d\'aujourd\'hui ; jette un œil à la proposition.';

  @override
  String get briefProposalRest =>
      'Fjelia propose de supprimer une séance aujourd\'hui ; jette un œil à la proposition.';

  @override
  String get briefProposalReplan =>
      'Fjelia propose de reconstruire ton plan d\'entraînement ; jette un œil à la proposition.';

  @override
  String get briefReasonHrvLow => 'VFC du sommeil basse';

  @override
  String get briefReasonHrvHigh => 'VFC du sommeil élevée';

  @override
  String get briefReasonRhrUp => 'FC au repos élevée';

  @override
  String get briefReasonRhrDown => 'FC au repos basse';

  @override
  String get briefReasonSleepShort => 'manque de sommeil';

  @override
  String get briefReasonSleepGood => 'besoin de sommeil couvert';

  @override
  String get briefReasonEnergyLow => 'énergie faible';

  @override
  String get briefReasonEnergyHigh => 'bonne énergie';

  @override
  String get briefReasonStressHigh => 'stress élevé';

  @override
  String get briefReasonRespHigh => 'fréquence respiratoire élevée';

  @override
  String get briefReasonSpo2Low => 'oxygène sanguin bas';

  @override
  String get briefReasonSkinTempOff => 'température cutanée inhabituelle';

  @override
  String get briefReasonFormTired => 'fatigue d\'entraînement accumulée';

  @override
  String get briefReasonFormVeryTired => 'fatigue d\'entraînement très élevée';

  @override
  String get briefReasonFormFresh => 'frais et reposé';

  @override
  String get briefTrainingHrvUp =>
      'Ta VFC a augmenté après l\'entraînement, bon signe.';

  @override
  String get briefTrainingHrvDown =>
      'Ta VFC a baissé après l\'entraînement, signe moins favorable.';

  @override
  String get reminderNeedsNotifications =>
      'Le rappel a besoin des notifications. Autorise-les pour Fjelia dans les réglages système, puis réactive-le.';

  @override
  String get whatDidYouHave => 'Qu\'as-tu consommé ?';

  @override
  String get intakeSomething => 'J\'ai consommé quelque chose';

  @override
  String get intakeNothing => 'Rien';

  @override
  String get totalIntake => 'Apport total';

  @override
  String get carbsLabel => 'Glucides';

  @override
  String get fluidLabel => 'Liquide';

  @override
  String get sodiumLabel => 'Sodium';

  @override
  String get caffeineLabel => 'Caféine';

  @override
  String get detailsOptional => 'Détails (facultatif)';

  @override
  String atMinute(Object minute) {
    return 'minute $minute';
  }

  @override
  String get nothingAddedYet =>
      'Rien d\'ajouté pour l\'instant. Ajoute ce que tu as mangé ou bu, ou choisis « Rien ».';

  @override
  String get followFocusWeek => 'Sur quoi me concentrer cette semaine ?';

  @override
  String get followRecoveryTrend => 'Comment évolue ma récupération ?';

  @override
  String get followLoadTooHigh =>
      'Ma charge d\'entraînement est-elle trop élevée ?';

  @override
  String get followImproveSleep => 'Qu\'est-ce qui améliorerait mon sommeil ?';

  @override
  String get followIntervalsFeel =>
      'Quelle sensation doivent donner les intervalles ?';

  @override
  String get followTiredToday => 'Et si je me sens fatigué aujourd\'hui ?';

  @override
  String get followEatBefore => 'Que dois-je manger avant ?';

  @override
  String get followAdjustToday => 'Dois-je l\'adapter aujourd\'hui ?';

  @override
  String get followNextDays =>
      'Qu\'est-ce que cela signifie pour mes prochains jours ?';

  @override
  String get followCompareSimilar =>
      'Comment cela se compare-t-il à des séances similaires ?';

  @override
  String get followRecover => 'Que dois-je faire pour récupérer ?';

  @override
  String get followIntensityRight => 'L\'intensité était-elle la bonne ?';

  @override
  String get statusPlanned => 'Prévu';

  @override
  String get statusAdapted => 'Adapté';

  @override
  String get statusCompleted => 'Terminé';

  @override
  String get statusRest => 'Repos';

  @override
  String loadValue(Object value) {
    return 'Charge $value';
  }

  @override
  String get actIntensityEasy => 'C\'était une séance aérobie facile.';

  @override
  String get actIntensityModerate => 'C\'était une séance modérée.';

  @override
  String get actIntensityHard => 'C\'était une séance intense.';

  @override
  String get actIntensityUnknown => 'La séance est enregistrée.';

  @override
  String get actLenLonger =>
      'Elle était plus longue que tes séances similaires.';

  @override
  String get actLenShorter =>
      'Elle était plus courte que tes séances similaires.';

  @override
  String get actLoadHigher => 'La charge était plus élevée que d\'habitude.';

  @override
  String get actLoadLower => 'La charge était plus faible que d\'habitude.';

  @override
  String get actLoadSame => 'La charge était à peu près habituelle.';

  @override
  String get actHrLower =>
      'Ta FC était plus basse que d\'habitude, c\'était plus facile.';

  @override
  String get actHrHigher =>
      'Ta FC était plus haute que d\'habitude, c\'était plus dur.';

  @override
  String get actAdviceUnknown =>
      'Organise tes prochains jours selon ton ressenti.';

  @override
  String briefOutlookRest(Object days) {
    return 'Avec environ $days jours faciles, ta forme revient dans la plage optimale.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'D’abord $first ($firstWhen), puis $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'D’abord $first, puis $second, idéalement à quelques heures d’intervalle.';
  }

  @override
  String get briefOutlookLongRest =>
      'Ta forme a besoin de plus de quelques jours faciles pour récupérer.';

  @override
  String get briefOutlookPlanTired =>
      'Si tu suis le plan, ta forme reste basse les prochains jours.';

  @override
  String get localQwen => 'Qwen3.5 · local';

  @override
  String get localModelDescription =>
      'Qwen3.5 en option, MLX 4 bits. Télécharge-le une fois, puis utilise le chat et les briefings sur cet appareil sans clé API. Tes données de santé restent sur cet appareil.';

  @override
  String localModelSizeMb(Object megabytes) {
    return 'Téléchargement de $megabytes Mo · de la mémoire supplémentaire est nécessaire pendant l\'utilisation.';
  }

  @override
  String get localModelDownload => 'Télécharger le modèle';

  @override
  String get localModelResumeDownload => 'Reprendre le téléchargement';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total Mo';
  }

  @override
  String get localModelInstalled => 'Téléchargé · disponible hors ligne';

  @override
  String get localModelRemove => 'Supprimer le modèle';

  @override
  String get localModelUnsupported =>
      'Ce modèle MLX nécessite un iPhone avec iOS 17 ou ultérieur et une puce A14 ou plus récente. Les appareils plus anciens ne sont pas pris en charge.';

  @override
  String get localModelMemoryUnsupported =>
      'Cet appareil n\'a pas assez de mémoire pour exécuter le modèle local.';

  @override
  String get localModelDownloadFailed =>
      'Échec du téléchargement. Réessaie ; les fichiers complets sont conservés.';

  @override
  String get localModelDownloadFirst =>
      'Télécharge d\'abord Qwen dans Réglages → IA et plus.';

  @override
  String get localModelContextTooLong =>
      'Cette conversation est trop longue pour le modèle local. Commence un nouveau chat ou raccourcis ta question.';

  @override
  String get localModelBusy =>
      'Le modèle local répond à une autre demande. Réessaie dans un instant.';

  @override
  String get localModelInterrupted =>
      'La génération locale a été interrompue. Garde Fjelia ouverte et réessaie.';

  @override
  String get localModelCouldNotAnswer =>
      'Le modèle local n\'a pas pu répondre. Vérifie le modèle dans Réglages → IA et plus, puis réessaie.';

  @override
  String get localModelBriefingUnavailable =>
      'Briefing IA local indisponible. Affichage du résumé de l\'app.';

  @override
  String get localModelInfo => 'Détails du modèle et licence';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Nécessite au moins $gigabytes Go de mémoire vive.';
  }

  @override
  String get localModelIPhone18 =>
      'Le modèle 4B est disponible sur iPhone 18 et les modèles ultérieurs.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aujourd’hui, $count séances sont prévues.',
      one: 'Aujourd’hui, 1 séance est prévue.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'La réponse du modèle contredit les données. Voici le résumé de Fjelia :';

  @override
  String get coachSevenDayAverage => 'moyenne sur 7 jours';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Besoin de sommeil : $need h ; déficit : $shortfall h.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Forme actuelle (TSB) : $value points.';
  }

  @override
  String get aiOnboardingStep => 'Étape 2 sur 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nÀ votre façon.';

  @override
  String get aiOnboardingSubtitle =>
      'Transformez vos données de santé en conseils pour mieux vous entraîner et récupérer.';

  @override
  String get aiOnboardingChoose => 'CONFIGURER FJELIAAI';

  @override
  String get aiOnboardingFreeDetail => 'Gratuit · Sans compte IA';

  @override
  String get aiOnboardingFreeBody =>
      'Une IA dans le cloud pour l’entraînement et la récupération.';

  @override
  String get aiOnboardingRecommended => 'Recommandé';

  @override
  String get aiOnboardingOnDevice => 'Sur votre appareil';

  @override
  String get aiOnboardingLocalBody =>
      'Vos requêtes IA restent sur cet appareil.';

  @override
  String get aiOnboardingUnavailable => 'Indisponible pour le moment';

  @override
  String get aiOnboardingMore => 'Autres modèles IA';

  @override
  String get aiOnboardingMoreBody =>
      'Qwen en local ou votre propre fournisseur cloud';

  @override
  String get aiOnboardingConsent =>
      'Requêtes cloud uniquement après votre accord.';

  @override
  String get aiOnboardingError =>
      'Votre choix d’IA n’a pas pu être enregistré ou chargé. Veuillez réessayer.';

  @override
  String get aiOnboardingWithout => 'Continuer sans IA';

  @override
  String get aiOnboardingConfigure => 'Configurer le modèle';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Continuer avec $provider';
  }

  @override
  String get aiOnboardingChangeLater =>
      'Modifiable à tout moment dans les réglages.';

  @override
  String get creditsAndLicenses => 'Licences et remerciements';

  @override
  String get bioAgeActivity => 'Activité';

  @override
  String get bioAgeActivityBasis => 'Données d’activité · 7 derniers jours';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes minutes d’endurance (montre et activités)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes minutes de marche estimées à partir des pas';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Données pour $days jours sur 7';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Hypothèse : 100 pas ≈ 1 minute de marche. Le total quotidien des pas ne révèle ni l’allure ni l’intensité. Les minutes rapportées sont prioritaires chaque jour ; les pas du même jour ne sont pas comptés en plus.';

  @override
  String get bioAgeActivityIncomplete =>
      'Des données d’activité manquent. La contribution de l’activité en années est calculée uniquement lorsque les 7 jours disposent de données.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'L’activité inclut une durée de marche estimée.';

  @override
  String get bioAgeActivityUnknownLabel => 'Données d’activité incomplètes';

  @override
  String get mixTitle => 'Préparer une boisson';

  @override
  String get mixMyBottle => 'Préparer mon bidon';

  @override
  String get mixRecipes => 'Recettes';

  @override
  String get mixIngredients => 'Ingrédients';

  @override
  String get mixAddIngredient => 'Ajouter un ingrédient';

  @override
  String get mixBottle => 'Bidon';

  @override
  String get mixFilledWithWater => 'complété avec de l\'eau';

  @override
  String mixPerBottle(String ml) {
    return 'par bidon de $ml ml';
  }

  @override
  String get mixStrength => 'Concentration';

  @override
  String get mixRatio => 'Glucose : fructose';

  @override
  String get mixGlucose => 'Glucose';

  @override
  String get mixFructose => 'Fructose';

  @override
  String get mixGlucoseOnly => 'Glucose seul';

  @override
  String get mixGentle => 'Facile à digérer – jusqu\'à 8 %.';

  @override
  String get mixStrong => 'Concentré – seulement avec un intestin entraîné.';

  @override
  String get mixTooStrong => 'Très concentré – ajoute de l\'eau.';

  @override
  String get mixNoFructoseHint =>
      'Glucose seul : au-delà d\'environ 60 g de glucides par heure, ajoute du fructose (sucre) – environ 2:1 est mieux absorbé.';

  @override
  String get mixFructoseHeavyHint =>
      'Plus de fructose que de glucose peut gêner l\'estomac – ajoute de la maltodextrine ou du dextrose.';

  @override
  String get mixSpoonNote =>
      'Les cuillères varient. Pèse ta cuillère une fois, ou utilise les grammes pour des valeurs exactes.';

  @override
  String get mixTooMuchLiquid =>
      'Le jus et le cola seuls dépassent déjà le bidon – augmente la taille du bidon.';

  @override
  String get mixAddToIntake => 'Ajouter à l\'apport';

  @override
  String get mixUseAsBottle => 'Utiliser comme mon bidon';

  @override
  String get mixDefaultName => 'Mélange de boisson';

  @override
  String get mixEmpty => 'Choisis une recette ou ajoute un ingrédient.';

  @override
  String get mixRemove => 'Retirer';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Enregistré comme ton bidon : $carbs g de glucides pour $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodextrine';

  @override
  String get mixSugar => 'Sucre';

  @override
  String get mixDextrose => 'Dextrose';

  @override
  String get mixHoney => 'Miel';

  @override
  String get mixSalt => 'Sel';

  @override
  String get mixOrangeJuice => 'Jus d\'orange';

  @override
  String get mixAppleJuice => 'Jus de pomme';

  @override
  String get mixCola => 'Cola';

  @override
  String get unitTspLevel => 'c. à c. rase';

  @override
  String get unitTspHeaped => 'c. à c. bombée';

  @override
  String get unitTbspLevel => 'c. à s. rase';

  @override
  String get unitTbspHeaped => 'c. à s. bombée';

  @override
  String get unitPinch => 'pincée';

  @override
  String get unitTsp => 'c. à c.';

  @override
  String get unitTbsp => 'c. à s.';

  @override
  String get mixRecipeMaltoSugar => 'Malto + sucre 2:1';

  @override
  String get mixRecipeJuice => 'Jus allongé d\'eau';

  @override
  String get mixRecipeJuicePlus => 'Jus allongé + malto';

  @override
  String get mixRecipeCola => 'Cola allongé d\'eau';

  @override
  String get missedWorkoutTitle => 'Encore au programme aujourd’hui';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. Encore aujourd’hui, déplacer ou passer ?';
  }

  @override
  String get stillToday => 'Encore aujourd’hui';

  @override
  String get moveWorkoutAction => 'Déplacer…';

  @override
  String get missedWorkoutChannel => 'Entraînements manqués';

  @override
  String get missedWorkoutChannelDescription =>
      'Rappel du soir pour les entraînements prévus encore à faire';

  @override
  String get missedWorkoutReminder => 'Rappel d’entraînement manqué';

  @override
  String get missedWorkoutReminderSubtitle =>
      'Le soir, si un entraînement prévu n’est pas encore fait';

  @override
  String get moveWithinDays => 'Déplacer dans les';

  @override
  String daysN(int count) {
    return '$count jours';
  }

  @override
  String get notificationsAreOff =>
      'Les notifications sont désactivées pour Fjelia. Autorise-les pour recevoir ce rappel.';

  @override
  String get openNotificationSettings =>
      'Ouvrir les réglages des notifications';

  @override
  String get allowNotifications => 'Autoriser les notifications';

  @override
  String get openWorkoutToday => 'Encore à faire aujourd’hui';

  @override
  String get checkingForWorkout => 'Recherche de ton entraînement…';

  @override
  String get alreadyDone => 'Déjà fait ✓';

  @override
  String get alreadyDoneBody =>
      'Ton entraînement a été enregistré. Plus rien à faire aujourd’hui.';

  @override
  String get dropIt => 'Laisser tomber';

  @override
  String askCoachSends(String provider) {
    return 'Envoie ton résumé d’entraînement à $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI réfléchit…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI n’a pas pu répondre. La suggestion ci-dessus reste valable.';

  @override
  String get whySkip => 'Pourquoi la passer ?';

  @override
  String get skipReasonIllness => 'Maladie';

  @override
  String get skipReasonInjury => 'Blessure ou douleur';

  @override
  String get skipReasonFatigue => 'Fatigue';

  @override
  String get skipReasonNoTime => 'Pas le temps';

  @override
  String get skipReasonTravel => 'Voyage';

  @override
  String get skipReasonConditions => 'Conditions';

  @override
  String get skipReasonMyChoice => 'Mon choix';

  @override
  String get onbReminderTitle => 'Garde le cap';

  @override
  String get onbReminderSubtitle =>
      'Si un entraînement prévu n’est pas fait le soir, Fjelia te le rappelle une fois, pour le faire quand même, le déplacer ou le passer.';

  @override
  String get onbExampleWorkout => 'Footing facile (45 min)';

  @override
  String get onbReminderToggle => 'Rappel du soir';

  @override
  String get onbReminderTime => 'Me rappeler à';

  @override
  String get onbReminderFootnote =>
      'Tu peux modifier cela à tout moment dans Réglages → Entraînement.';

  @override
  String get nowLabel => 'maintenant';

  @override
  String get coachSuggests => 'FjeliaAI propose';

  @override
  String get suggestionLabel => 'Suggestion';

  @override
  String get askCoachShort => 'Demander à FjeliaAI';

  @override
  String get otherDay => 'Autre jour';

  @override
  String get skipEllipsis => 'Passer…';

  @override
  String get pickADay => 'Touche un jour ci-dessus';

  @override
  String get dayDoesNotFit => 'Ce jour ne convient pas au plan.';

  @override
  String get planUpdated => 'Plan mis à jour';

  @override
  String get missedTodayTag => 'manqué aujourd’hui';

  @override
  String summaryMove(String day) {
    return 'Déplace-le au $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Déplace-le au $day, en intérieur – de la pluie est prévue.';
  }

  @override
  String get summaryDropEasy =>
      'Laisse tomber – une séance facile ne vaut pas d’être rattrapée.';

  @override
  String summaryDropNoDay(int days) {
    return 'Laisse tomber – aucun jour ne convient dans les $days prochains jours.';
  }

  @override
  String get tagIndoor => 'intérieur';

  @override
  String get tagEasier => 'plus facile';

  @override
  String get tagRecovery => 'récup';

  @override
  String summaryMoveEasier(String day) {
    return 'Déplace-le au $day, un peu plus facile – il est à côté d’un jour difficile.';
  }

  @override
  String get briefRestDayToday => 'Aujourd’hui est un jour de repos prévu.';

  @override
  String briefAwayToday(String kind) {
    return 'Saisi pour aujourd\'hui : $kind, pas d\'entraînement.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Saisi pour demain : $kind, pas d\'entraînement.';
  }

  @override
  String get briefRestDayTomorrow => 'Demain est un jour de repos prévu.';

  @override
  String briefBackFrom(String kind) {
    return 'Première semaine après : $kind. Facile et court.';
  }

  @override
  String get restDayPlannedNote => 'La récupération fait partie de ton plan.';

  @override
  String get restDayTitle => 'Jour de repos';

  @override
  String get importActivityFile => 'Importer un fichier d’activité';

  @override
  String get activityFileImportHint =>
      'Fichiers FIT, GPX ou TCX (aussi compressés en ZIP, comme les exporte Garmin Connect) d’un compteur vélo, de Zwift, de Strava ou d’une autre app. Vous pouvez aussi partager un fichier vers Fjelia depuis l’app Fichiers ou le menu Partager.';

  @override
  String get chooseActivityFiles => 'Choisir des fichiers';

  @override
  String get chooseOtherFiles => 'Choisir d’autres fichiers';

  @override
  String get activityFileUnreadable => 'Fichier d’activité illisible';

  @override
  String get activityFileAlreadyImported => 'Déjà importé';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Déjà dans Fjelia via $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count activités',
      one: 'Importer $count activité',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activités importées.',
      one: '$count activité importée.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'Fichier';

  @override
  String get dfaAlpha1Title => 'Seuil aérobie (DFA α1)';

  @override
  String get dfaHrvt1 => 'Seuil aérobie (HRVT1)';

  @override
  String get dfaHrvt2 => 'Seuil anaérobie (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % de la séance sous votre seuil aérobie (α1 ≥ 0,75).';
  }

  @override
  String get dfaNoThreshold =>
      'La séance n’a pas franchi de seuil nettement. Un test progressif, ou une séance qui monte du facile au difficile, donne une estimation.';

  @override
  String get dfaNoProgression =>
      'Pas d\'estimation de seuil : pas une progression. Les seuils ne viennent que des séances qui vont du facile au difficile, p. ex. 10 min d\'échauffement puis un peu plus vite toutes les 3 min.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats battements · $artifacts % d’artefacts';
  }

  @override
  String get dfaArtifactsHigh =>
      'Beaucoup d’artefacts : vérifiez que la ceinture est bien serrée et les électrodes humides.';

  @override
  String get dfaExplainer =>
      'D’après les données battement par battement d’une ceinture cardio. α1 proche de 1 est facile, 0,75 marque le seuil aérobie, 0,5 le seuil anaérobie. Une estimation, pas un test en laboratoire.';

  @override
  String get thresholdOrderNote =>
      'Fjelia détermine lui-même LT1 et LT2 à partir de votre entraînement et compare toutes les sources : d’abord votre entraînement et les tests de l’app, puis votre montre, puis DFA α1 sur plusieurs séances, puis le profil Polar et les formules. Rien ne change tant que vous ne l’appliquez pas.';

  @override
  String thresholdInUse(String value) {
    return 'Utilisé : $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Suggestion : $value via $source';
  }

  @override
  String get keepCurrent => 'Conserver';

  @override
  String get lt2Cycling => 'LT2 · Vélo';

  @override
  String get thresholdSourceTt => 'Contre-la-montre de 30 minutes';

  @override
  String get thresholdSourceDrift => 'Test de dérive cardiaque';

  @override
  String get thresholdSourceDfaRamp => 'Test progressif DFA α1';

  @override
  String get rampTestsSetting => 'Test progressif dans le plan';

  @override
  String get rampTestsSettingHint =>
      'Environ toutes les 4 semaines, en fin de semaine de récupération : seuils issus de DFA α1. Uniquement avec ceinture cardio.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count séances',
      one: 'DFA α1, $count séance',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP des sorties vélo';

  @override
  String get thresholdSourcePolarProfile => 'Profil Polar';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 bpm';

  @override
  String get thresholdFormulaMaxHr => '77 % de la FC max';

  @override
  String get thresholdStale => 'plus de 6 mois';

  @override
  String get thresholdsCoachLocked =>
      'Votre coach gère vos seuils, ils ne peuvent donc pas être modifiés ici.';

  @override
  String get mediaTitle => 'Photos et vidéos';

  @override
  String get mediaAdd => 'Ajouter';

  @override
  String get mediaFromLibrary => 'Choisir dans la photothèque';

  @override
  String get mediaTakePhoto => 'Prendre une photo';

  @override
  String get mediaRecordVideo => 'Filmer une vidéo';

  @override
  String mediaAdding(int done, int total) {
    return 'Ajout de $done sur $total…';
  }

  @override
  String get mediaMoveEarlier => 'Déplacer avant';

  @override
  String get mediaMoveLater => 'Déplacer après';

  @override
  String get mediaDeleteTitle => 'Supprimer de Fjelia ?';

  @override
  String get mediaDeleteMessage =>
      'La photo ou la vidéo est retirée de Fjelia. L’original reste dans votre photothèque.';

  @override
  String get mediaAddFailed => 'Certains fichiers n’ont pas pu être ajoutés.';

  @override
  String get mediaHint =>
      'Touchez pour afficher, maintenez pour déplacer ou supprimer.';

  @override
  String get mediaShareCard => 'Partager en carte';

  @override
  String get mediaShareCardHint =>
      'Faites glisser le panneau ou le parcours pour les déplacer. Pincez et faites glisser la photo pour la cadrer ; touchez deux fois pour réinitialiser.';

  @override
  String get shareGymPhoto => 'Photo de salle';

  @override
  String get shareWithoutPhoto => 'Sans photo';

  @override
  String get shareStyleGlass => 'Verre';

  @override
  String get shareStylePoster => 'Affiche';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Néon';

  @override
  String get shareStyleSticker => 'Sticker';

  @override
  String get shareStyleReceipt => 'Ticket';

  @override
  String get shareStyleKpop => 'K-pop';

  @override
  String get shareStylePixel => 'Pixel';

  @override
  String get shareStyleRobot => 'Robot';

  @override
  String get shareStyleScifi => 'Science-fiction';

  @override
  String get shareStyleCard => 'Carte à collectionner';

  @override
  String get shareStyleComic => 'BD';

  @override
  String get shareStyleOutdoor => 'Outdoor';

  @override
  String get shareStyleHolo => 'Carte holo';

  @override
  String get shareStyleHoloFull => 'Carte full art';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Pluie dans environ $minutes min';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Il pleut · sec dans environ $minutes min';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Il pleut, encore au moins $minutes min';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Sec pendant les $minutes prochaines min';
  }

  @override
  String get sunAndMoon => 'Soleil et lune';

  @override
  String get moonNew => 'Nouvelle lune';

  @override
  String get moonWaxingCrescent => 'Premier croissant';

  @override
  String get moonFirstQuarter => 'Premier quartier';

  @override
  String get moonWaxingGibbous => 'Lune gibbeuse croissante';

  @override
  String get moonFull => 'Pleine lune';

  @override
  String get moonWaningGibbous => 'Lune gibbeuse décroissante';

  @override
  String get moonLastQuarter => 'Dernier quartier';

  @override
  String get moonWaningCrescent => 'Dernier croissant';

  @override
  String moonLit(int percent) {
    return '$percent % éclairée';
  }

  @override
  String daylightLength(int hours, int minutes) {
    return '$hours h $minutes min de jour';
  }

  @override
  String h10Battery(int level) {
    return 'Batterie $level %';
  }

  @override
  String get h10BatteryUnknown => 'Batterie pas encore lue';

  @override
  String h10BatteryChecked(String date) {
    return 'Vérifiée $date';
  }

  @override
  String get h10BatteryLowHint => 'Faible : remplacez bientôt la pile CR2025.';

  @override
  String get h10BatteryCheck => 'Vérifier la batterie';

  @override
  String get h10BatteryUnreachable =>
      'Le H10 n’a pas répondu. Portez-le (ou humidifiez les contacts) et réessayez.';

  @override
  String get shareRaceCalendar => 'Partager le calendrier des courses';

  @override
  String get raceSeasonTitle => 'Ma saison de courses';

  @override
  String get raceShareStylePoster => 'Affiche';

  @override
  String get raceShareStyleTickets => 'Billets';

  @override
  String get raceShareStyleTimeline => 'Frise néon';

  @override
  String get raceShareStyleMagazine => 'Magazine';

  @override
  String get raceShareShowTarget => 'Afficher les temps visés';

  @override
  String get bpOptimal => 'OPTIMALE';

  @override
  String get bpHighNormal => 'NORMALE HAUTE';

  @override
  String get bpLow => 'BASSE';

  @override
  String get bpLowHint =>
      'Tension basse : à surveiller seulement en cas de vertiges.';

  @override
  String get waistCircumference => 'Tour de taille';

  @override
  String get hipOptional => 'Hanches (facultatif)';

  @override
  String get waistToHeightRatio => 'Rapport taille/taille corporelle';

  @override
  String get waistToHipRatio => 'Rapport taille/hanches';

  @override
  String get waistRiskLow => 'Très mince';

  @override
  String get waistRiskHealthy => 'Sain';

  @override
  String get waistRiskIncreased => 'Risque accru';

  @override
  String get waistRiskHigh => 'Risque élevé';

  @override
  String get waistHowToMeasure =>
      'Mesure le matin, debout, après avoir expiré : la taille à mi-chemin entre la dernière côte et le haut de l’os iliaque, les hanches à l’endroit le plus large.';

  @override
  String get waistNeedsHeight =>
      'Ajoute ta taille corporelle dans Réglages → Profil.';

  @override
  String get waistNeedsHip => 'Mesure une fois tes hanches pour le WHR.';

  @override
  String get waistSyncsProfile =>
      'La mesure la plus récente est aussi ton tour de taille dans les réglages.';

  @override
  String get waistChange30d => '30 jours';

  @override
  String get waistChange90d => '90 jours';

  @override
  String get waistChange1y => '1 an';

  @override
  String get waistDeleteText =>
      'Cela supprime la mesure de tour de taille sélectionnée.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · hanches $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Hanches $hip cm';
  }

  @override
  String get whtrTargetHint =>
      'Garde ton tour de taille sous la moitié de ta taille corporelle.';

  @override
  String get noWaistYet => 'Aucun tour de taille mesuré.';

  @override
  String get enterValidWaist =>
      'Saisis une taille et des hanches entre 20 et 300 cm.';

  @override
  String get waistFromProfile => 'Depuis ton profil, sans date';

  @override
  String get phaseBase => 'BASE';

  @override
  String get phaseBuild => 'DÉVELOPPEMENT';

  @override
  String get phasePeak => 'PIC';

  @override
  String get phaseTaper => 'AFFÛTAGE';

  @override
  String get phaseRecovery => 'RÉCUPÉRATION';

  @override
  String get phaseRace => 'COURSE';

  @override
  String get sessionTypeKey => 'CLÉ';

  @override
  String get sessionTypeLong => 'LONGUE';

  @override
  String get sessionTypeRecovery => 'RÉCUPÉRATION';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'ENDURANCE';

  @override
  String get sessionTypeStrength => 'FORCE';

  @override
  String get sessionTypeYoga => 'YOGA';

  @override
  String get sessionStatusCompleted => 'TERMINÉ';

  @override
  String get sessionStatusAdapted => 'ADAPTÉ';

  @override
  String get stepWarmUp => 'Échauffement';

  @override
  String get stepCoolDown => 'Retour au calme';

  @override
  String get stepRecovery => 'Récupération';

  @override
  String get stepRest => 'Repos';

  @override
  String get stepInterval => 'Intervalle';

  @override
  String get stepWorkout => 'Séance';

  @override
  String stepRepeat(int n) {
    return '$n× répéter';
  }

  @override
  String get stepOpenEnded => 'Sans fin';

  @override
  String stepSeconds(int n) {
    return '$n s';
  }

  @override
  String get objectiveOptionalVariety =>
      'Variété facultative choisie dans les réglages';

  @override
  String get objectiveStrengthSupport => 'Force pour soutenir ton entraînement';

  @override
  String get objectiveRecoveryCore =>
      'Gainage et stabilité pendant la semaine de récupération';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervalles pour $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return '$sport : séance de qualité régulière pour $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return '$sport facile : récupération autour de $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return '$sport : endurance facile pour $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return '$sport : sortie longue pour $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'La semaine compte $minutes min, trop peu pour une sortie longue ($sport) pour $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'La semaine compte $hours h, trop peu pour : $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'Pas assez de jours d’entraînement pour : $what.';
  }

  @override
  String get altMoveOneEvent => 'Déplacer l’un des événements';

  @override
  String get altMarkOneCancelled => 'Marquer l’un comme annulé';

  @override
  String altMakePriorityB(String goal) {
    return 'Passer $goal en priorité B';
  }

  @override
  String altSkipGoal(String goal) {
    return 'Renoncer à $goal';
  }

  @override
  String altTreatAsTraining(String goal) {
    return 'Faire de $goal une course d’entraînement';
  }

  @override
  String altControlledEffort(String goal) {
    return 'Faire $goal en effort maîtrisé';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a et $b ont lieu le même jour. Une seule course est possible.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a et $b sont tous deux en priorité A, à $gap jours d’intervalle. La récupération après le premier et l’affûtage pour le second demandent $more jours de plus.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a et $b sont à $gap jours d’intervalle et se chevauchent de $overlap jours. $skip est marqué flexible : y renoncer libérerait les semaines avant l’autre événement.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a et $b sont à $gap jours d’intervalle : la récupération après le premier chevauche l’affûtage pour le second de $overlap jours. La préparation de moindre priorité est limitée pour protéger l’autre.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a et $b sont à $gap jours d’intervalle. Récupération et affûtage tiennent avec $spare jours de marge : le moindre contretemps ne laisse aucune latitude.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'Sur $n des $of semaines, le temps hebdomadaire ne suffit pas pour toutes les sorties longues de chaque objectif : elles sont raccourcies ensemble.';
  }

  @override
  String seasonAlternating(int n) {
    return 'Pendant $n semaines, la semaine ne peut pas contenir toutes les sorties longues ; les sports alternent.';
  }

  @override
  String seasonLongAway(int n) {
    return 'Pendant $n semaines, une sortie longue de plus de deux heures et demie n’est pas à son jour habituel, à cause de tes jours de repos et des autres séances.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n séances que tu as déplacées tombent un jour d’événement ou le jour de repos qui le précède. Le plan les laisse où tu les as mises.',
      one: '1 séance que tu as déplacée tombe un jour d’événement ou le jour de repos qui le précède. Le plan la laisse où tu l’as mise.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n séances ont été retirées car les entraînements choisis duraient plus longtemps que le temps restant dans la semaine.',
      one: '1 séance a été retirée car l’entraînement choisi durait plus longtemps que le temps restant dans la semaine.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n séances intenses que tu as déplacées tombent dans les jours faciles après un événement. Le plan les laisse où tu les as mises.',
      one: '1 séance intense que tu as déplacée tombe dans les jours faciles après un événement. Le plan la laisse où tu l’as mise.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'Les semaines d’événement comptent l’événement comme entraînement : le reste de la semaine est plus léger.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'Pendant $n semaines, les jours d’entraînement ne contiennent pas toutes les séances protégées : $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'Ton historique ne contient pas d’entraînement récent ($sport) : le plan pour l’objectif $priority est provisoire.';
  }

  @override
  String get zoneRecovery => 'Récupération';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'Envoyé à $provider. Seulement dans Fjelia : $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Repère d’allure $low à $high';
  }

  @override
  String get paceGuideFromGoal => ', estimé d’après ton objectif';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · allure cible sur le plat $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'La fréquence cardiaque décide.';

  @override
  String get moveKeyRestDay => 'jour de repos';

  @override
  String get moveKeyEvent => 'événement';

  @override
  String get moveKeyEasyOnly => 'facile uniquement';

  @override
  String get moveKeyHasSession => 'a une séance';

  @override
  String get calendarCompleted => 'Terminé';

  @override
  String get calendarPlanned => 'Prévu';

  @override
  String get recentlyDeleted => 'Supprimées récemment';

  @override
  String get recentlyDeletedExplain =>
      'Les activités supprimées le restent, même quand tes appareils se synchronisent à nouveau. Restaure-en une pour la récupérer ; sa source renvoie alors le tracé et les courbes si elle les a encore.';

  @override
  String get noDeletedActivities => 'Aucune activité supprimée.';

  @override
  String activityDeleted(String name) {
    return '$name supprimée';
  }

  @override
  String activityRestored(String name) {
    return '$name restaurée';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name restaurée avec ses totaux ; sa source ne renvoie plus le tracé ni les courbes.';
  }

  @override
  String deletedOn(String date) {
    return 'supprimée le $date';
  }

  @override
  String get restore => 'Restaurer';

  @override
  String get coachWhyThisToday => 'Pourquoi cette séance aujourd’hui ?';

  @override
  String get coachHowDidItGo => 'Comment s’est passée cette séance ?';

  @override
  String get coachWhyRestDay => 'Pourquoi est-ce un jour de repos ?';

  @override
  String get coachWhatInstead => 'Que devrais-je faire à la place ?';

  @override
  String get newChat => 'Nouvelle discussion';

  @override
  String weekOfPlanned(String duration) {
    return 'sur $duration prévues';
  }

  @override
  String get weekDoneNothingPlanned => 'fait · aucune séance prévue';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration supprimées';
  }

  @override
  String get importTitle => 'Importer';

  @override
  String get stravaArchive => 'Archive Strava';

  @override
  String get stravaArchiveZip => 'Archive Strava (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Tout ton historique Strava avec tracés et photos';

  @override
  String get stravaIntro =>
      'Apporte tout ton historique Strava dans Fjelia : activités avec tracé, fréquence cardiaque et puissance, et leurs photos.';

  @override
  String get stravaHowTo =>
      'Sur strava.com : Paramètres → Mon compte → Télécharger ou supprimer votre compte → Demander votre archive. Strava t’envoie un ZIP par e-mail ; choisis-le ici tel quel, sans le décompresser.';

  @override
  String get stravaChooseZip => 'Choisir le ZIP';

  @override
  String get stravaReading => 'Lecture de l’archive…';

  @override
  String get stravaNotArchive =>
      'Ce ZIP n’est pas une archive de compte Strava : activities.csv est absent.';

  @override
  String stravaFound(int count) {
    return '$count activités trouvées';
  }

  @override
  String stravaWithFiles(int count) {
    return '$count avec enregistrement (tracé et courbes)';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return '$photos photos, $videos vidéos';
  }

  @override
  String stravaAlready(int count) {
    return '$count doublons, déjà dans Fjelia ou en double sur Strava : seules les photos manquantes sont ajoutées';
  }

  @override
  String stravaDeletedSkip(int count) {
    return '$count supprimées auparavant, ignorées';
  }

  @override
  String stravaNew(int count) {
    return '$count nouvelles';
  }

  @override
  String stravaStorage(int mb) {
    return 'environ $mb Mo pour photos et vidéos';
  }

  @override
  String get stravaPrivacy =>
      'Tout est lu sur cet appareil. Rien n’est envoyé et aucune connexion Strava n’est nécessaire.';

  @override
  String stravaImportButton(int count) {
    return 'Importer $count activités';
  }

  @override
  String get stravaImporting => 'Import de l’archive Strava';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Activités : $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    return '$count activités importées';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Photos : $count importées';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Doublons : $count ignorés';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Supprimées auparavant : $count ignorées';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Erreurs : $count';
  }

  @override
  String get stravaKeepOpen =>
      'Tu peux utiliser l’app pendant ce temps. Garde Fjelia ouverte jusqu’à la fin de l’import.';

  @override
  String get stravaComplete => 'Import Strava terminé';

  @override
  String get stravaPartial => 'Import Strava incomplet';

  @override
  String get stravaCancelled => 'Import Strava annulé';

  @override
  String get stravaShowErrors => 'Afficher les erreurs';

  @override
  String get stravaAgainHint =>
      'Réimporter la même archive n’ajoute que ce qui manque encore.';

  @override
  String get renameActivity => 'Renommer l’activité';

  @override
  String get activityTitleLabel => 'Titre';

  @override
  String get activityTitleKept =>
      'Ton titre reste lors des prochaines synchronisations. Il ne change que dans Fjelia, pas sur la plateforme d’origine.';

  @override
  String originalTitle(String name) {
    return 'Original : $name';
  }

  @override
  String get useOriginalTitle => 'Reprendre le titre d’origine';

  @override
  String get loadOlderActivities => 'Charger les activités plus anciennes';

  @override
  String get noOlderActivities => 'Aucune activité plus ancienne';

  @override
  String get maxSpeed => 'Vitesse max.';

  @override
  String get caloriesLabel => 'Calories';

  @override
  String get activityDescription => 'Description';

  @override
  String get nightCurves => 'Courbes de la nuit';

  @override
  String get noPhaseTimeline =>
      'Cette montre ne fournit pas le moment de chaque phase de sommeil, seulement les totaux ci-dessus. Voici la VFC et le stress mesurés pendant la nuit.';

  @override
  String get stagesEstimated =>
      'Estimé par Fjelia à partir de la VFC et du stress mesurés cette nuit par ta montre COROS. Les totaux des phases sont ceux de COROS ; le moment de chaque phase est une approximation.';

  @override
  String get nightCurvesBasis =>
      'La VFC et le stress mesurés pendant la nuit. L’estimation des phases ci-dessus en est tirée.';

  @override
  String get swimShort =>
      'L’eau suffit en général. Pas besoin de gels : un repas normal avant et après couvre cette séance.';

  @override
  String get swimPoolLong =>
      'Prévois une boisson glucidique pendant les pauses plus longues entre les séries, surtout si la séance est intense. Pas besoin de gels à la piscine.';

  @override
  String get swimOpenFeeds =>
      'Planifie glucides et boissons autour des possibilités de ravitaillement (bateau, kayak, rive). Ne compte pas sur ce que tu ne peux pas atteindre en sécurité en nageant.';

  @override
  String get swimOpenUnsupported =>
      'Pas de ravitaillement sans accompagnement : mange bien avant, adapte la distance et recharge juste après.';

  @override
  String get swimOpenFeedsUnknown =>
      'Eau libre : indique dans « Modifier la stratégie » si un ravitaillement est possible (accompagné ou non).';

  @override
  String get swimFluidPool =>
      'L’hydratation compte aussi à la piscine : on transpire moins dans l’eau que sur terre, mais pas du tout rien. Garde une bouteille marquée au bord et bois pendant les pauses.';

  @override
  String get swimFluidOpen =>
      'Les prévisions ne donnent pas la température de l’eau, et l’eau froide atténue la soif : bois avant le départ, à chaque ravitaillement et juste après.';

  @override
  String get swimBeforeAfter =>
      'Avant : un repas glucidique habituel 1–4 h avant. Après : environ 1 g de glucides par kg avec 20–25 g de protéines ; si tu t’es pesé, bois environ 1,5 l par kg perdu, avec un peu de sodium.';

  @override
  String get swimNoDuration =>
      'Pas de durée prévue : de l’eau au bord suffit pour la plupart des séances ; une boisson glucidique seulement au-delà de 90 minutes.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'Pas de gels. Bouteille au bord du bassin : $bottles × $bottleMl ml ; $drinkCarbs g de glucides viennent de la boisson.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'Pas de gels en nageant. Aux ravitaillements : $bottles × $bottleMl ml ; $drinkCarbs g de glucides viennent de la boisson.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Par tranche de 20 minutes, à une pause ou un ravitaillement : environ $carbs g de glucides et $fluid ml.';
  }

  @override
  String get feedsLabel => 'Ravitaillement (eau libre)';

  @override
  String get feedsSupported => 'Accompagné (bateau, kayak, rive)';

  @override
  String get feedsUnsupported => 'Sans accompagnement';

  @override
  String get feedsUnknown => 'Inconnu';

  @override
  String get ecgTitle => 'ECG';

  @override
  String get ecgChooseDevice => 'Choisir le Polar H10';

  @override
  String get ecgStart => 'Enregistrer un ECG';

  @override
  String get ecgStopSave => 'Arrêter et enregistrer';

  @override
  String get ecgImport => 'Importer un fichier ECG';

  @override
  String get ecgHistory => 'Historique ECG';

  @override
  String get ecgWaveform => 'Signal';

  @override
  String get ecgReport => 'Rapport';

  @override
  String get ecgExportCsv => 'Exporter le signal (CSV)';

  @override
  String get ecgExportMetadata => 'Exporter les métadonnées ECG';

  @override
  String get ecgExportOriginal => 'Partager le fichier original';

  @override
  String get ecgRecording => 'Enregistrement ECG';

  @override
  String get ecgRecordingDate => 'Date et heure de l’enregistrement';

  @override
  String get ecgLinkedWorkout => 'Séance associée';

  @override
  String get ecgIndependent => 'Aucune séance associée';

  @override
  String get ecgNoRecordings => 'Aucun enregistrement ECG.';

  @override
  String ecgSamples(int count) {
    return '$count échantillons';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count interruptions du signal';
  }

  @override
  String get ecgDeleteConfirm =>
      'Supprimer définitivement cet enregistrement et son fichier original ?';

  @override
  String get ecgDescription =>
      'Enregistrez avec le Polar H10, importez des signaux CSV ou conservez des rapports PDF.';

  @override
  String get ecgPrivacy =>
      'Stocké sur cet appareil et inclus dans vos sauvegardes. Les signaux bruts ne sont pas envoyés à FjeliaAI.';

  @override
  String get ecgLimitations =>
      'Pour l’enregistrement et la consultation personnels. La VFC issue de l’ECG et la qualité du signal ne sont pas validées ici ; aucun diagnostic ni score de récupération n’est calculé.';

  @override
  String get ecgImportLimitations =>
      'Les PDF Garmin et Apple Watch sont des rapports. Les signaux nécessitent les colonnes CSV time_seconds (ou time_ms) et ecg_uv (ou ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Rapport uniquement. Aucun échantillon brut disponible. Partagez le fichier original pour consulter le rapport.';

  @override
  String get indoorTitle => 'Entraînement en intérieur';

  @override
  String get indoorEquipment => 'Appareil de fitness';

  @override
  String get indoorChooseEquipment => 'Choisir un appareil';

  @override
  String get indoorChooseHeartRate => 'Choisir un capteur cardiaque';

  @override
  String get indoorStart => 'Démarrer l’enregistrement';

  @override
  String get indoorPause => 'Suspendre l’enregistrement';

  @override
  String get indoorFinish => 'Terminer et enregistrer';

  @override
  String get indoorSaved => 'Enregistré dans l’historique';

  @override
  String get indoorExportFit => 'Partager l’activité FIT';

  @override
  String get indoorUnfinished => 'Enregistrements inachevés';

  @override
  String get indoorReviewResume => 'Consulter ou reprendre';

  @override
  String get indoorDiscard => 'Supprimer l’enregistrement';

  @override
  String get indoorDiscardConfirm =>
      'Supprimer définitivement cet enregistrement inachevé ?';

  @override
  String get indoorExternalHeartRate => 'Utiliser le capteur cardiaque externe';

  @override
  String get indoorEquipmentHeartRate =>
      'Désactivé : utiliser le pouls de l’appareil';

  @override
  String get indoorCurrentInterval => 'Intervalle actuel';

  @override
  String get indoorNextInterval => 'Intervalle suivant';

  @override
  String get indoorPlanComplete => 'Intervalles prévus terminés';

  @override
  String get indoorAuthorizeControl => 'Autoriser le contrôle de l’appareil';

  @override
  String get indoorManualOverride => 'Passer au contrôle manuel';

  @override
  String get indoorAutoPower =>
      'Suivre automatiquement la puissance des intervalles';

  @override
  String get indoorApplyTarget => 'Appliquer la cible';

  @override
  String get indoorDescription =>
      'Connectez un appareil Bluetooth FTMS et enregistrez une séance en intérieur.';

  @override
  String get indoorKeepOpen =>
      'L’enregistrement continue dans une autre app ou écran verrouillé. Pause arrête les mesures ; utilisez les commandes de la machine pour la mettre en pause.';

  @override
  String get indoorFitHint =>
      'Enregistrez le fichier FIT ou ouvrez-le dans une application compatible via le partage.';

  @override
  String get indoorNoEquipment =>
      'Aucun appareil FTMS trouvé. Allumez l’appareil et activez sa connexion Bluetooth.';

  @override
  String get indoorControlPrompt =>
      'Autoriser Fjelia à modifier les cibles de cette séance ? Restez près des commandes. Vous pouvez repasser au contrôle manuel à tout moment.';

  @override
  String get indoorTreadmillSafety =>
      'Attachez la clé de sécurité et restez près des commandes. Confirmez seulement les petits changements, jusqu’à 0,5 km/h ou 1% de pente. Utilisez l’appareil pour les autres changements.';

  @override
  String get recordingTime => 'Durée d’enregistrement';

  @override
  String get recordingSpeed => 'Vitesse';

  @override
  String get recordingPower => 'Puissance';

  @override
  String get recordingCadence => 'Cadence';

  @override
  String get recordingIncline => 'Pente';

  @override
  String get recordingResistance => 'Résistance';

  @override
  String get recordingSource => 'Source';

  @override
  String get recordingNext => 'Étape suivante';

  @override
  String get recordingConnecting => 'Connexion en cours';

  @override
  String get recordingReconnecting => 'Reconnexion en cours';

  @override
  String get recordingInterrupted => 'Interrompu';

  @override
  String get recordingPaused => 'En pause';

  @override
  String get indoorMatrixReadOnly =>
      'Enregistrement uniquement sur les tapis Matrix. Réglez vitesse et pente sur la console ; le contrôle à distance n’est pas vérifié pour ce modèle.';

  @override
  String ecgCoverage(String value) {
    return '$value% des échantillons capturés';
  }

  @override
  String get recordingBeforeRestore =>
      'Terminez l’enregistrement avant de restaurer une sauvegarde.';

  @override
  String get gymTitle => 'Tapis de course en salle';

  @override
  String get gymDescription =>
      'Enregistrez avec votre téléphone, importez les séances xID ou scannez le résumé de la console.';

  @override
  String get gymDirectConnection => 'Connexion directe';

  @override
  String get gymConsoleSupport =>
      'Les connexions dépendent de la console. Une ancienne console Matrix peut proposer xID plutôt que des données Bluetooth en direct.';

  @override
  String get gymFindEquipment => 'Rechercher des appareils';

  @override
  String get gymLiveAvailable =>
      'Cette console peut envoyer les données directement à Fjelia.';

  @override
  String get gymLiveUnavailable =>
      'Aucune donnée en direct compatible. Importez les séances xID ou enregistrez un résumé de console.';

  @override
  String get gymSpeedOnly =>
      'La vitesse et la cadence sont disponibles. Cette connexion ne fournit ni inclinaison ni commande à distance.';

  @override
  String get gymUseMachine => 'Utiliser cet appareil';

  @override
  String get gymConnectionReport => 'Rapport de connexion';

  @override
  String get gymShareReport => 'Partager le rapport de connexion';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Importez les séances sur tapis enregistrées par le réseau xID de votre salle.';

  @override
  String get gymPortal => 'Portail Netpulse de la salle';

  @override
  String get gymPortalHelp =>
      'Saisissez l’adresse du portail Netpulse fournie par votre salle.';

  @override
  String get gymPasscode => 'Code xID';

  @override
  String get gymSessionHelp =>
      'Votre session est conservée de manière sécurisée. Votre code n’est pas enregistré.';

  @override
  String get gymAutoSync => 'Synchroniser automatiquement les séances xID';

  @override
  String gymLastDays(int days) {
    return '$days derniers jours';
  }

  @override
  String get gymLoadWorkouts => 'Charger les séances';

  @override
  String get gymNoWorkouts =>
      'Aucune séance sur tapis trouvée pour cette période.';

  @override
  String gymSkipped(int count) {
    return '$count séances illisibles ignorées.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count séances importées ; $duplicates doublons ignorés.';
  }

  @override
  String get gymSummary => 'Résumé du tapis';

  @override
  String get gymSummaryDescription =>
      'Photographiez l’écran final de la console, puis vérifiez les valeurs avant de les enregistrer.';

  @override
  String get gymTakePhoto => 'Prendre une photo';

  @override
  String get gymChoosePhoto => 'Choisir une photo';

  @override
  String get gymReview =>
      'Vérifiez les unités, l’heure et les valeurs. Les photos sont lues sur votre téléphone. Seul le résumé est enregistré.';

  @override
  String get gymStartTime => 'Début de la séance';

  @override
  String get gymDurationHelp =>
      'Saisissez mm:ss ou hh:mm:ss, par exemple 30:00.';

  @override
  String get gymDistanceUnit => 'Unité de distance';

  @override
  String get gymCalories => 'Calories';

  @override
  String get manualRecordTitle => 'Enregistrer une activité';

  @override
  String get manualRecordDescription =>
      'Enregistrez une activité avec GPS, ECG et fréquence cardiaque en option. L’enregistrement continue si vous changez d’app ou verrouillez l’écran, jusqu’à Pause ou Arrêter.';

  @override
  String get manualTreadmill => 'Course sur tapis';

  @override
  String get manualChooseH10 => 'Choisir un Polar H10';

  @override
  String get manualRecordEcg => 'Enregistrer l’ECG avec Polar H10';

  @override
  String get manualChooseHelp =>
      'Choisissez un Polar H10 pour enregistrer l’ECG et la fréquence cardiaque.';

  @override
  String manualEcgSegments(int count) {
    return 'Segments ECG liés : $count';
  }

  @override
  String get manualEcgInterrupted =>
      'ECG arrêté. Le chronomètre de l’activité continue.';

  @override
  String get manualRestartEcg => 'Relancer l’enregistrement ECG';

  @override
  String get manualFinalDistance => 'Distance finale (facultatif)';

  @override
  String get manualDiscardNote =>
      'Abandonner cette activité ? Les enregistrements ECG restent dans l’historique ECG.';

  @override
  String get manualRecordHeartRate => 'Enregistrer la fréquence cardiaque';

  @override
  String get manualChooseHr => 'Choisir un capteur cardiaque';

  @override
  String get manualHrWithEcg => 'Utilise la même connexion H10 que l’ECG.';

  @override
  String get manualRecordGps => 'Enregistrer le parcours GPS et la distance';

  @override
  String get manualGpsHelp =>
      'Pour les activités en extérieur. Autorisez la position précise pour enregistrer écran éteint.';

  @override
  String get manualGpsWaiting => 'En attente d’une position GPS précise';

  @override
  String manualGpsAccuracy(int meters) {
    return 'Précision GPS : $meters m';
  }

  @override
  String get manualRecordBp => 'Inclure les mesures de tension';

  @override
  String get manualBpHelp =>
      'Affiche les mesures Hilo, Aktiia et Health prises pendant l’enregistrement, même après une synchronisation ultérieure.';

  @override
  String get manualBpUnavailable =>
      'Impossible de charger les mesures de tension.';

  @override
  String get manualBpEmpty =>
      'Aucune mesure de tension pendant cet enregistrement.';

  @override
  String get manualHrDisconnected => 'Capteur cardiaque déconnecté.';

  @override
  String get manualReconnectHr => 'Reconnecter le capteur cardiaque';

  @override
  String get manualBackgroundNotification =>
      'L’enregistrement continue écran éteint';

  @override
  String get ecgAskCoach => 'En parler à FjeliaAI';

  @override
  String get ecgCoachWarningTitle => 'Pas un avis médical';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI n\'est pas un médecin et ne peut pas poser de diagnostic. Un ECG de ceinture thoracique n\'a qu\'une seule dérivation : il ne peut pas exclure un infarctus ou une autre maladie cardiaque, et l\'analyse peut être fausse.\n\nDouleur ou oppression dans la poitrine, essoufflement, douleur dans le bras, la mâchoire ou le dos, sueurs froides ou malaise : appelle le 112 maintenant. N\'attends pas la réponse de l\'IA.\n\nLes valeurs analysées et 10 secondes du signal brut sont envoyées au modèle d\'IA choisi dans les réglages IA.';

  @override
  String get ecgCoachUnderstood => 'J\'ai compris';

  @override
  String get ecgCoachBanner =>
      'Pas un avis médical. L\'IA n\'est pas un médecin et ne peut pas exclure un infarctus. Urgence : appelle le 112.';

  @override
  String get ecgCoachCardTitle => 'Pré-analyse ECG';

  @override
  String get statusMeasured => 'Mesuré';

  @override
  String get ecgQuestionOverview => 'Que montre mon ECG ?';

  @override
  String get ecgQuestionRhythm => 'Mon rythme cardiaque est-il régulier ?';

  @override
  String get ecgQuestionDoctor => 'Un médecin devrait-il regarder cela ?';

  @override
  String get ecgFollowSymptoms =>
      'Quels symptômes doivent m\'amener chez le médecin ?';

  @override
  String get ecgFollowRiskFactors => 'Que changent mes facteurs de risque ?';

  @override
  String get ecgFollowTraining => 'Puis-je m\'entraîner normalement ?';

  @override
  String get ecgFollowBetterRecording =>
      'Comment enregistrer un meilleur ECG ?';

  @override
  String get manualTreadmillConnect =>
      'Connecter le tapis de course (Bluetooth, facultatif)';

  @override
  String get manualTreadmillHelp =>
      'La vitesse, la distance et l\'inclinaison viennent alors du tapis. Sans connexion, saisis la distance à la fin.';

  @override
  String get sportIndoorCycling => 'Vélo d’intérieur';

  @override
  String get sportElliptical => 'Vélo elliptique';

  @override
  String get sportStairClimber => 'Stepper';

  @override
  String get manualWrongMachine =>
      'Cet appareil ne correspond pas au sport choisi.';

  @override
  String get manualEquipmentHelp =>
      'Connecte un appareil Bluetooth (FTMS). La vitesse, la puissance, la cadence et la distance viennent de l’appareil.';

  @override
  String get plusTitle => 'Suivre';

  @override
  String get plusStartWorkout => 'Démarrer une séance';

  @override
  String get plusStartWorkoutHint =>
      'En direct avec GPS, tapis ou vélo d’intérieur · ECG & pouls';

  @override
  String get plusGroupTraining => 'Entraînement';

  @override
  String get plusGroupHeart => 'Cœur & circulation';

  @override
  String get plusGroupBody => 'Corps';

  @override
  String get plusGroupRecovery => 'Récupération';

  @override
  String get plusLogWorkout => 'Ajouter une séance';

  @override
  String get plusLogWorkoutHint => 'Une séance passée, à la main';

  @override
  String get plusImport => 'Importer';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, tapis de salle';

  @override
  String get plusEcg => 'Enregistrer un ECG';

  @override
  String get plusEcgHint => 'Polar H10 ou fichier ECG';

  @override
  String get plusHrv => 'Check VFC';

  @override
  String get plusHrvHint => 'Mesure courte avec Polar H10';

  @override
  String get plusBpMeasure => 'Mesurer avec le brassard Hilo';

  @override
  String get plusBpMeasureHint => 'Associer le brassard Hilo en Bluetooth';

  @override
  String get plusBpLog => 'Saisir la tension';

  @override
  String get plusBpLogHint => 'Entrer une mesure';

  @override
  String get plusBpReport => 'Rapport Hilo';

  @override
  String get plusBpReportHint => 'Importer le PDF';

  @override
  String get plusSpo2 => 'SpO₂ & pouls';

  @override
  String get plusSpo2Hint => 'Depuis un oxymètre';

  @override
  String get plusWeigh => 'Se peser';

  @override
  String get plusWeighHint => 'Balance RENPHO en Bluetooth';

  @override
  String get plusWeightLog => 'Saisir le poids';

  @override
  String get plusWeightLogHint => 'Poids, masse grasse, IMC';

  @override
  String get plusWaist => 'Tour de taille';

  @override
  String get plusWaistHint => 'Tour & rapports';

  @override
  String get plusGrip => 'Force de préhension';

  @override
  String get plusGripHint => 'Mesure au dynamomètre';

  @override
  String get plusSleep => 'Saisir le sommeil';

  @override
  String get plusSleepHint => 'Durée, profond et paradoxal';

  @override
  String get recPace => 'Allure (min/km)';

  @override
  String get recAvgPace => 'Allure moy.';

  @override
  String get recPace500 => 'Allure (min/500 m)';

  @override
  String get recSpeedKmh => 'Vitesse (km/h)';

  @override
  String get recPowerW => 'Puissance (W)';

  @override
  String get recDistanceKm => 'Distance (km)';

  @override
  String get recHeartRate => 'Fréquence cardiaque';

  @override
  String get recMap => 'Carte';

  @override
  String get recStart => 'Démarrer';

  @override
  String get recResume => 'Reprendre';

  @override
  String get recFinish => 'Terminer';

  @override
  String get recDiscard => 'Supprimer';

  @override
  String get recLive => 'Enregistrement';

  @override
  String get recNew => 'Nouvelle activité';

  @override
  String get recCadence => 'Cadence';

  @override
  String get recMachine => 'Appareil';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'ECG';

  @override
  String get recBloodPressure => 'Tension';

  @override
  String get recBannerOpen => 'Touche pour ouvrir';

  @override
  String get bpActivityHint =>
      'Les brassards mesurent souvent mal en mouvement. Les mesures avant ou après l’activité n’apparaissent pas ici.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return '$sport : sortie longue clé pour $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'Pendant $n semaines, une sortie longue clé progresse vers la moitié de l\'épreuve, une fois par bloc et jamais à côté d\'une autre épreuve.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'Pendant $n semaines, une autre épreuve sert de sortie longue pour un objectif plus important.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return '$sport au seuil pour $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return '$sport en côte pour $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Rappels d\'intensité pour $goal';
  }

  @override
  String get planAdjustedTitle => 'Plan ajusté automatiquement';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session : faite le $day au lieu du $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity compte comme $session du $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity couvre la force des jambes de $session.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session passe au $day, devenu libre.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session passe au $day, plus facile : tes jambes récupèrent de $activity.';
  }

  @override
  String get planAdjUndone => 'Modification annulée.';

  @override
  String get shortSessionTitle => 'Plus court que prévu – pourquoi ?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session : $done sur $planned min';
  }

  @override
  String get shortReasonTime => 'Pas le temps';

  @override
  String get shortReasonWeather => 'Météo';

  @override
  String get shortReasonFatigue => 'Fatigué';

  @override
  String get shortReasonPain => 'Douleur';

  @override
  String get shortReasonOther => 'Autre';

  @override
  String get styleTitle => 'Style';

  @override
  String get styleAuto => 'Auto';

  @override
  String get styleAutoHint =>
      'Suit ton téléphone : LightFjelia le jour, DarkFjelia la nuit.';

  @override
  String get connectMyWhoosh => 'Connecter MyWhoosh';

  @override
  String get myWhooshSubtitle =>
      'Connecte-toi avec ton compte MyWhoosh pour importer tes sorties indoor avec puissance, cadence et fréquence cardiaque.';

  @override
  String get myWhooshCredentialsInfo =>
      'Les identifiants MyWhoosh sont stockés chiffrés sur ton appareil. Fjelia lit tes sorties directement chez MyWhoosh, via l\'interface de l\'app MyWhoosh. Fjelia n\'est pas affilié à MyWhoosh.';

  @override
  String get myWhooshTile => 'Sorties indoor';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh n\'autorise qu\'une session par compte et tu es connecté sur un autre appareil. Ferme MyWhoosh là-bas (déconnecte-toi si besoin), puis réessaie.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform : reconnectez-vous dans Réglages → Connexions.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform : rien n\'a pu être chargé. Fjelia réessaiera à la prochaine synchronisation.';
  }

  @override
  String get recAutoPause => 'Pause automatique';

  @override
  String get recAutoPauseHelp =>
      'Arrête le chrono tant que vous êtes à l\'arrêt, par exemple à un feu.';

  @override
  String get recAutoPaused => 'En pause automatique';

  @override
  String get recLap => 'Tour';

  @override
  String get recLastKm => 'Dernier km';

  @override
  String get splitsTitle => 'Temps par km';

  @override
  String get lapsTitle => 'Tours';

  @override
  String get errOffline =>
      'Pas de connexion. Vérifiez votre accès Internet et réessayez.';

  @override
  String get errSignInAgain =>
      'Votre connexion n\'est plus valable. Reconnectez-vous dans Réglages → Connexions.';

  @override
  String get errWrongLogin =>
      'L\'identifiant ou le mot de passe est incorrect. Vérifiez les deux.';

  @override
  String get errLoginBlocked =>
      'Trop de tentatives de connexion. Réessayez dans 30 minutes.';

  @override
  String get errWrongCode =>
      'Le code n\'a pas fonctionné. Saisissez à nouveau le plus récent.';

  @override
  String get errService =>
      'Le service n\'a pas pu le faire pour l\'instant. Réessayez plus tard.';

  @override
  String get errBluetoothOff =>
      'Le Bluetooth est désactivé ou non autorisé. Activez-le et autorisez-le pour Fjelia.';

  @override
  String get errScanBusy =>
      'Une autre recherche Bluetooth est en cours. Réessayez dans un instant.';

  @override
  String get errOtherRecording =>
      'Terminez d\'abord l\'autre enregistrement ou mesure.';

  @override
  String get errKeepOpen =>
      'Gardez Fjelia ouvert jusqu\'au début de l\'enregistrement.';

  @override
  String get errSensorLost =>
      'Le capteur a perdu la connexion. Reconnectez-le et recommencez.';

  @override
  String get errSensorUnsupported =>
      'Cet appareil ne fournit pas les données nécessaires.';

  @override
  String get errMachineReconnecting =>
      'Connexion perdue. Fjelia se reconnecte, le chrono continue.';

  @override
  String get errMachineLost =>
      'Reconnectez la machine, ou terminez et enregistrez ce qui existe.';

  @override
  String get errMachineRefused =>
      'La machine n\'a pas accepté. Utilisez ses propres commandes.';

  @override
  String get errLocationOff =>
      'La position est désactivée ou non autorisée. Autorisez-la dans les réglages ou enregistrez sans GPS.';

  @override
  String get errGpsGone =>
      'Pas de GPS pour l\'instant. Le chrono et les capteurs continuent.';

  @override
  String get errCheckValues => 'Vérifiez les valeurs saisies.';

  @override
  String get errGone => 'Cette entrée n\'existe plus.';

  @override
  String get errNotInBuild =>
      'Ceci n\'est pas disponible dans cette version de Fjelia.';

  @override
  String get errFile => 'Ce fichier n\'a pas pu être lu.';

  @override
  String get errMatchEquipment =>
      'Connectez un appareil adapté au sport prévu.';

  @override
  String get errNotSaved =>
      'L\'enregistrement a échoué. Mettez en pause et réessayez.';

  @override
  String get errAi => 'Fjelia AI n\'a pas pu répondre. Réessayez plus tard.';

  @override
  String get errMonitor =>
      'Le tensiomètre n\'a rien envoyé. Relancez le transfert ou l\'association et gardez-le à proximité.';

  @override
  String get errUnknown => 'Un problème est survenu. Réessayez.';

  @override
  String get histConnecting => 'Connexion à vos comptes…';

  @override
  String histLoading(String name) {
    return '$name : chargement des activités et données de santé…';
  }

  @override
  String histDone(String name) {
    return '$name : activités et données de santé chargées';
  }

  @override
  String histOlder(String name) {
    return '$name : chargement des séances plus anciennes…';
  }

  @override
  String get histZones => 'Application des zones de fréquence cardiaque…';

  @override
  String get histPlan => 'Ajustement de votre plan d\'entraînement…';

  @override
  String get histStopped =>
      'L\'import de l\'historique s\'est arrêté. Relancez-le avec le bouton de synchronisation.';

  @override
  String get openActivity => 'Ouvrir l\'activité';

  @override
  String get shareWorkout => 'Partager la séance';

  @override
  String get shareFitFile => 'Partager en fichier FIT';

  @override
  String get shareFitFileHint =>
      'Pour Strava, COROS, TrainingPeaks et d\'autres apps';

  @override
  String get sendToGarmin => 'Envoyer à Garmin Connect';

  @override
  String get sendToGarminHint => 'Importe la séance dans ton compte Garmin';

  @override
  String get sentToGarmin => 'Envoyé à Garmin Connect';

  @override
  String get alreadyOnGarmin => 'Cette séance est déjà dans Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Séance manquée';

  @override
  String get leaveIt => 'Laisser tel quel';

  @override
  String get reviewChange => 'Voir';

  @override
  String get keepPlan => 'Garder le plan';

  @override
  String get missedYesterdayTitle => 'Manqué hier';

  @override
  String get proposalReplanTitle => 'Recalculer ton plan ?';

  @override
  String get proposalRestTitle => 'Repos aujourd\'hui ?';

  @override
  String get proposalRecoveryTitle => 'Seulement facile aujourd\'hui ?';

  @override
  String get proposalEasierTitle => 'Un peu plus facile aujourd\'hui ?';

  @override
  String get proposalReplanBody =>
      'La charge ou la VFC plaident pour un nouveau plan.';

  @override
  String get proposalCardTitle => 'Suggestion pour aujourd\'hui';

  @override
  String get replanMissed => 'Replanifier';

  @override
  String get askBeforePlanChanges => 'Demander avant de modifier le plan';

  @override
  String get askBeforePlanChangesHint =>
      'La forme et les tendances proposent des changements, tu décides. Désactivé : Fjelia ajuste le plan seul.';

  @override
  String missedOnDayTitle(String day) {
    return 'Manqué $day';
  }

  @override
  String missedPastBody(String names) {
    return '$names. Déplacer ou sauter ?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title est annulé';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered => 'Déjà répondu, plus rien à décider.';

  @override
  String get ecgTrainingWarningTitle => 'Uniquement pour l\'entraînement';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia n\'interprète pas les ECG sur le plan médical. FjeliaAI explique uniquement la fréquence cardiaque, la VFC et la qualité du signal pour ton entraînement. Elle ne dit rien des maladies cardiaques ni des troubles du rythme : pour cela, exporte l\'enregistrement et montre-le à un médecin.\n\nDouleur ou pression dans la poitrine, essoufflement, douleur dans le bras, la mâchoire ou le dos, sueurs froides ou malaise : appelle le 112 maintenant.\n\nLa fréquence cardiaque, la VFC et la qualité du signal sont envoyées au modèle d\'IA choisi dans les réglages IA.';

  @override
  String get ecgQuestionTraining => 'Que dit mon ECG pour l\'entraînement ?';

  @override
  String get ecgFollowHrv => 'Que dit la VFC de ma récupération ?';

  @override
  String get ecgFollowHeartRate => 'Comment a évolué ma fréquence cardiaque ?';

  @override
  String get bioLeanMuchYounger => 'Bien plus jeune en route';

  @override
  String get bioLeanYounger => 'Plus jeune en route';

  @override
  String get bioLeanEven => 'Pile dans la moyenne';

  @override
  String get bioLeanOlder => 'Un peu de marge';

  @override
  String get bioLeanMuchOlder => 'Beaucoup de marge';

  @override
  String get fitnessSameAsAge => 'En forme comme ton âge';

  @override
  String get lifespanBandTitle => 'Ta durée de vie';

  @override
  String get lifespanBandNote =>
      'Une fourchette issue des statistiques pour des personnes aux valeurs proches, pas une prévision pour toi.';

  @override
  String get factorHelps => 'T\'aide';

  @override
  String get factorSlows => 'Te freine';

  @override
  String get bioFactorBloodPressure => 'Tension artérielle';

  @override
  String get bioFactorVisceralFat => 'Graisse viscérale';

  @override
  String get bioFactorLipids => 'Lipides sanguins';

  @override
  String get bioFactorInflammation => 'Inflammation (CRP)';

  @override
  String get bioFactorKidney => 'Fonction rénale';

  @override
  String get bioAgeModelNote =>
      'L\'âge de forme compare ta VO₂max aux normes par âge. La durée de vie vient d\'un modèle fondé sur des études : ni avis médical ni prévision personnelle.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ans de moins que ton âge',
      one: '1 an de moins que ton âge',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ans au-dessus de ton âge',
      one: '1 an au-dessus de ton âge',
    );
    return '$_temp0';
  }

  @override
  String lifespanBandYears(int low, int high) {
    return '$low–$high';
  }

  @override
  String todayAge(int age) {
    return 'Aujourd\'hui $age';
  }

  @override
  String get vo2ClassBelowAvg => 'sous la moyenne';

  @override
  String get vo2ClassAverage => 'dans la moyenne';

  @override
  String get vo2ClassAboveAvg => 'au-dessus de la moyenne';

  @override
  String get vo2ClassGood => 'bon';

  @override
  String get vo2ClassExcellent => 'excellent';

  @override
  String get vo2ClassElite => 'élite';

  @override
  String get fjeliaProHint =>
      'FjeliaPro vous donne des informations et des analyses plus détaillées.';

  @override
  String get rowingStrokeRate => 'Coups / min';

  @override
  String rowingStrokeAverage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ø $count coups',
      one: 'Ø 1 coup',
    );
    return '$_temp0';
  }

  @override
  String get rowingTapToSwitch => 'Toucher pour changer';

  @override
  String get copyAnswer => 'Copier la réponse';

  @override
  String get answerCopied => 'Copié ✨';

  @override
  String get coachMemories => 'Cartes mémoire';

  @override
  String get coachMemoriesIntro =>
      'Dis à FjeliaAI ce qu’elle doit toujours savoir. Tes cartes accompagnent chaque chat.';

  @override
  String get coachMemoryNew => 'Nouvelle carte';

  @override
  String get coachMemoryTitle => 'Titre';

  @override
  String get coachMemoryTitleHint => 'ex. Genou gauche';

  @override
  String get coachMemoryBody => 'Que doit savoir FjeliaAI ?';

  @override
  String get coachMemoryBodyHint =>
      'ex. Courir en descente fait mal depuis le printemps. La montée, ça va.';

  @override
  String get coachMemoryEmpty => 'Pas encore de cartes. Crée la première 🔥';

  @override
  String get coachMemoryDeleteQuestion => 'Supprimer cette carte ?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes dans la mémoire de FjeliaAI',
      one: '1 carte dans la mémoire de FjeliaAI',
      zero: 'Aucune carte',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (ski de fond en salle)';

  @override
  String get weatherRain => 'PLUIE';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Min $low° · Max $high°';
  }

  @override
  String get weatherDayPeak => 'Pic de la journée';

  @override
  String get weatherDayTotal => 'Total de la journée';

  @override
  String get proTagline => 'FjeliaAI. Niveau pro.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI avec le modèle Pro : plus rapide, plus complet, quota dédié';

  @override
  String get proBenefitMemory =>
      'Cartes mémoire : ce que FjeliaAI doit toujours savoir';

  @override
  String get proBenefitEcg => 'Analyse détaillée de l\'ECG';

  @override
  String get proBenefitCopy => 'Copie les réponses d\'un geste';

  @override
  String get proMonthly => 'Mensuel';

  @override
  String get proYearly => 'Annuel';

  @override
  String proPerMonth(String price) {
    return '$price / mois';
  }

  @override
  String proPerYear(String price) {
    return '$price / an';
  }

  @override
  String get proBestValue => 'MEILLEUR PRIX';

  @override
  String get proSubscribe => 'Obtenir FjeliaPro';

  @override
  String get proRestore => 'Restaurer les achats';

  @override
  String get proManage => 'Gérer l\'abonnement';

  @override
  String proActiveUntil(String date) {
    return 'Pro actif jusqu\'au $date';
  }

  @override
  String get proAutoRenew =>
      'L\'abonnement se renouvelle automatiquement sauf si tu le résilies au moins 24 heures avant la fin de la période dans les réglages de ton compte Apple. Le paiement est débité de ton compte Apple.';

  @override
  String get proTerms => 'Conditions d\'utilisation';

  @override
  String get proPrivacy => 'Confidentialité';

  @override
  String get proProblemStore => 'L\'App Store n\'a pas finalisé l\'achat.';

  @override
  String get proProblemService =>
      'Ton achat est bien là, mais n\'a pas encore pu être vérifié. Fjelia réessaiera au prochain démarrage.';

  @override
  String get proProblemNothing => 'Aucun abonnement FjeliaPro à restaurer.';

  @override
  String get proProblemNotActive => 'Cet abonnement a pris fin.';

  @override
  String get proUnavailable =>
      'Les abonnements ne peuvent pas être chargés pour le moment. Réessaie plus tard.';

  @override
  String get proWelcome => 'Bienvenue dans FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'Le modèle Pro répond quand « Fjelia AI » est choisi dans les réglages IA.';

  @override
  String get proToolsTitle => 'Analyses Pro';

  @override
  String get proPlanCheck => 'Vérif du plan du jour';

  @override
  String get proPlanCheckHint =>
      'Le plan du jour colle-t-il à ta récupération ?';

  @override
  String get proWeekReview => 'Bilan de la semaine';

  @override
  String get weeklyReviewPushTitle => 'Ta semaine en revue';

  @override
  String get weeklyReviewPushBody =>
      'La semaine est terminée. Touche pour voir comment elle s\'est passée.';

  @override
  String get weeklyReviewReadyTitle => 'Ton bilan de la semaine est prêt';

  @override
  String get weeklyReviewReadyBody =>
      'Touche pour lire comment ta semaine s’est passée.';

  @override
  String get weeklyReviewChannel => 'Bilan de la semaine';

  @override
  String get weeklyReviewAuto => 'Bilan de la semaine automatique';

  @override
  String get weeklyReviewAutoHint =>
      'Au début de chaque semaine (00:00) une notification, et Fjelia AI Pro rédige le bilan de la semaine passée dès que l\'app tourne. Ton contexte d\'entraînement est envoyé à Fjelia AI Pro pour cela.';

  @override
  String get weekDiaryTitle => 'Bilans de la semaine';

  @override
  String get weekDiaryOpen => 'Bilans précédents';

  @override
  String get weekDiaryEmpty =>
      'Pas encore de bilan. Fjelia écrit le premier au début de la semaine prochaine, ou tu le crées maintenant.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'Semaine $week';
  }

  @override
  String get weekDiaryHours => 'Heures';

  @override
  String get proWeekReviewHint =>
      'Ce qui a marché, ce qu\'il faut changer la semaine prochaine';

  @override
  String get proRacePlan => 'Plan de course';

  @override
  String proRacePlanHint(String race) {
    return '$race : affûtage, allure, ravitaillement';
  }

  @override
  String get proSeason => 'Analyse de saison';

  @override
  String get proSeasonHint => 'Objectifs, phases et risques de ta saison';

  @override
  String get proAnalysisCreate => 'Créer l\'analyse';

  @override
  String get proAnalysisRedo => 'Recréer';

  @override
  String proAnalysisFrom(String time) {
    return 'Créé $time';
  }

  @override
  String get proAnalysisWorking => 'Le grand modèle analyse…';

  @override
  String get proAnalysisFailed => 'L\'analyse n\'a pas abouti. Réessaie.';

  @override
  String get proBenefitPlanCheck =>
      'Proposition du matin et contrôle du plan : FjeliaAI adapte l\'entraînement du jour';

  @override
  String get proBenefitReview => 'Bilan hebdo et analyse de saison';

  @override
  String get proBenefitRacePlan =>
      'Plan de course : affûtage, allure, ravitaillement';

  @override
  String get statsTitle => 'Statistiques';

  @override
  String get statsLast4Weeks => '4 dernières semaines · par semaine';

  @override
  String get statsElevation => 'Dénivelé';

  @override
  String get statsAllTimeTotals => 'Total';

  @override
  String get statsBestEfforts => 'Meilleures performances';

  @override
  String get statsLongest => 'Plus longue';

  @override
  String get statsMostElevation => 'Plus de dénivelé';

  @override
  String get statsNone => 'Pas encore d\'activités.';

  @override
  String get proBenefitStats =>
      'Statistiques : meilleures performances, cette année et les 4 dernières semaines';

  @override
  String get statsFourWeeks => '4 semaines';

  @override
  String get statsTickerWeek => 'par semaine, 4 dernières semaines';

  @override
  String statsTickerYear(String year) {
    return 'en $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Record $distance';
  }

  @override
  String get statsPerWeekShort => '/ sem.';

  @override
  String get gripLeft => 'Gauche';

  @override
  String get gripRight => 'Droite';

  @override
  String get muscleShort => 'Muscle';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. hier';
  }

  @override
  String get proposalProCoach => 'FjeliaAI rédige la notification du matin';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro : la forme du jour, le plan et le contexte santé sont envoyés à Fjelia AI Pro, qui formule la proposition peu après la synchronisation du matin.';

  @override
  String get proCoachAskTitle => 'FjeliaAI rédige la notification du matin ?';

  @override
  String get proCoachAskBody =>
      'Quand le contrôle de forme suggère de modifier l’entraînement du jour, FjeliaPro peut rédiger la notification du matin. Pour cela, Fjelia envoie les séances du jour et du lendemain, le reste de la semaine, vos réglages d’entraînement, les prévisions météo, les objectifs de course sans leur nom et le résumé santé à Fjelia AI Pro (Mistral dans l’UE, OpenAI en secours), sans demander à chaque fois.\n\nSans cela, les propositions sont faites sur votre appareil selon des règles fixes. Vous pouvez le modifier à tout moment dans Réglages → Entraînement.';

  @override
  String get proCoachAskAllow => 'Autoriser';

  @override
  String get proCoachAskDeny => 'Garder sur l’appareil';

  @override
  String get heatShort => 'Chaleur';

  @override
  String get coachRevisionLabel => 'Proposition de FjeliaAI';

  @override
  String get revisionBefore => 'Avant';

  @override
  String get revisionAfter => 'Après';

  @override
  String get revisionSwapped => 'Échangé';

  @override
  String get revisionRestDay => 'Jour de repos à la place';

  @override
  String get revisionDropped => 'retiré';

  @override
  String get revisionAccept => 'Appliquer';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Tester la proposition du matin';

  @override
  String get testMorningProposalHint =>
      'Lance le contrôle du matin maintenant avec une forme jaune ; la notification arrive dans 5 secondes.';

  @override
  String get proposalRulesEasier =>
      'La récupération n\'est pas tout à fait là : les séances du jour deviennent plus courtes et plus faciles, leur but reste.';

  @override
  String get proposalRulesRecovery =>
      'Signes nets de fatigue : aujourd\'hui seulement facile, ou repos.';

  @override
  String get proposalCoachUnavailable =>
      'FjeliaAI n\'a pas pu être jointe ; voici la proposition selon les règles.';

  @override
  String get revisionKeep => 'Reste comme prévu';

  @override
  String get revisionAlternative => 'Alternative';

  @override
  String get revisionTakeAlternative => 'Prendre plutôt ceci';

  @override
  String proposalForDay(String day) {
    return 'Proposition pour $day';
  }

  @override
  String get proposalDayTomorrow => 'demain';

  @override
  String get feelingQuestion => 'Comment te sens-tu aujourd\'hui ?';

  @override
  String get feelingGood => 'Bien';

  @override
  String get feelingTired => 'Fatigué';

  @override
  String get feelingSore => 'Courbatures';

  @override
  String get feelingIll => 'Malade';

  @override
  String get feelingShort => 'Peu de temps';

  @override
  String get feelingAsking => 'FjeliaAI réfléchit à nouveau…';

  @override
  String get proSwitchTitle => 'Passer à ProAI ?';

  @override
  String proSwitchBody(String provider) {
    return 'Ton abonnement FjeliaPro est actif. FjeliaAI doit-elle utiliser ProAI désormais au lieu de $provider ?';
  }

  @override
  String get proAiRouting =>
      'FjeliaAI et les propositions du jour utilisent ProAI ; le plan de course et l\'analyse de saison prennent d\'eux-mêmes le modèle plus grand ProAI-deep.';

  @override
  String proActiveUntilShort(String date) {
    return 'Actif jusqu\'au $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Plus court que prévu ($done sur $planned min)';
  }

  @override
  String get noteForCoach => 'Note pour le coach (facultatif)';

  @override
  String get activityNote => 'Note';

  @override
  String get activityNoteAdd => 'Ajouter une note pour le coach';

  @override
  String get plusOmronBle => 'Rechercher des tensiomètres BLE';

  @override
  String get plusOmronBleHint =>
      'Recherchez des tensiomètres Bluetooth standard et des profils Omron compatibles.';

  @override
  String get bpMonitorsTitle => 'Tensiomètres Bluetooth';

  @override
  String get bpMonitorsNone =>
      'Aucun appareil enregistré. Ajoute ton brassard Hilo, ton Omron ou ton tensiomètre Bluetooth standard.';

  @override
  String get bpMonitorAdd => 'Ajouter un appareil';

  @override
  String get bpMonitorKindMemory => 'Omron ou standard';

  @override
  String get bpMonitorKindHiloCuff => 'Brassard Hilo';

  @override
  String get bpMonitorKindOmron => 'Omron ou tensiomètre Bluetooth';

  @override
  String get bpMonitorLive => 'Mesure à la demande';

  @override
  String get bpMonitorMemory => 'Lit les mesures enregistrées';

  @override
  String get bpMonitorModel => 'Modèle de l\'appareil';

  @override
  String get bpMonitorStandard => 'Tensiomètre Bluetooth standard';

  @override
  String get bpMonitorFound => 'Appareil trouvé';

  @override
  String get bpMonitorSearch => 'Rechercher des appareils';

  @override
  String get bpMonitorNoneFound =>
      'Aucun appareil trouvé. Active le Bluetooth et réveille le tensiomètre.';

  @override
  String get bpMonitorChoose => 'Avec quel appareil mesures-tu ?';

  @override
  String get plusBpBle => 'Tension par Bluetooth';

  @override
  String get plusBpBleHint =>
      'Mesure avec ton appareil enregistré ou récupère ses mesures';

  @override
  String get sleepEcgTitle => 'Record sleep';

  @override
  String get sleepEcgHint => 'ECG and movement with Polar H10';

  @override
  String get sleepEcgDescription =>
      'Enregistre simultanément l’ECG à 130 Hz et les mouvements sur trois axes à 25 Hz. Portez le Polar H10 et gardez votre iPhone à portée Bluetooth. L’estimation des phases de sommeil est facultative et s’effectue séparément ; la fréquence respiratoire et les résultats médicaux ne sont pas calculés.';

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
      'Données brutes de l’ECG et des mouvements enregistrés pendant la nuit. Vous pouvez lancer séparément une estimation expérimentale des phases de sommeil. La fréquence respiratoire et les résultats médicaux ne sont pas calculés.';

  @override
  String get sleepEcgExportRaw => 'Export raw ECG + movement CSVs';

  @override
  String get sleepEcgStagesTitle => 'Phases de sommeil estimées';

  @override
  String get sleepEcgStagesButton => 'Estimer les phases de sommeil';

  @override
  String get sleepEcgStagesAgain => 'Estimer à nouveau';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Estimation expérimentale à partir de l’ECG Polar H10 avec un modèle de recherche utilisant uniquement l’ECG. N1 et N2 sont regroupés en sommeil léger. Ce n’est ni une polysomnographie ni une mesure médicale.';

  @override
  String get sleepEcgStagesWorking => 'Estimation des phases de sommeil…';

  @override
  String get sleepEcgStagesFailed =>
      'Impossible d’estimer les phases de sommeil. Vérifiez que l’enregistrement est complet, puis réessayez.';

  @override
  String get replacementPreviewTitle => 'Vérifier la séance de remplacement';

  @override
  String replacementGoalLoad(String objective, int load) {
    return 'Objectif : $objective · charge prévue $load';
  }

  @override
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  ) {
    return 'Estimé à partir de $count séances récentes dans ce sport : $sampleCount avec données cardiaques brutes classées dans tes zones, $averageCount avec la fréquence cardiaque moyenne seulement.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Séances récentes exploitables dans ce sport : $count. C\'est trop peu pour ton historique personnel, Fjelia utilise donc une estimation prudente pour ce sport.';
  }

  @override
  String get replacementFallbackEstimate =>
      'Il n\'y a pas assez de données d\'entraînement récentes pour ce sport. La durée est une estimation prudente.';

  @override
  String get replacementEstimateDisclaimer =>
      'La durée estime une charge cardiovasculaire similaire. La technique, la sollicitation musculaire et le stress mécanique peuvent quand même différer.';

  @override
  String get replacementRestSuggestion =>
      'Le repos pourrait être le meilleur choix pour ton programme d\'entraînement actuel.';

  @override
  String get replacementObjectiveRecovery => 'Récupération';

  @override
  String get replacementObjectiveBase => 'Endurance de base';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Seuil';

  @override
  String get replacementObjectiveVo2 => 'VO₂max';

  @override
  String get replacementObjectiveLong => 'Endurance longue';

  @override
  String get replacementWarningNoHistory =>
      'L\'historique de charge récent est insuffisant pour ce sport.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Séances récentes exploitables dans ce sport : $count sur les 5 nécessaires. La durée est une estimation prudente.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Les intervalles d\'effort et de récupération sont gardés comme prévu, le remplacement est donc plus long que la durée estimée.';

  @override
  String get replacementWarningRunningStructure =>
      'Les intervalles dépasseraient la limite de course à pied. Fjelia propose plutôt une course facile dans cette limite.';

  @override
  String get replacementWarningRunningCap =>
      'Le volume de course a été limité par prudence pour réduire la contrainte mécanique.';

  @override
  String get replacementWarningLong =>
      'Les séances longues ne peuvent pas être entièrement remplacées par un autre sport. Vérifie la durée ou choisis le repos.';

  @override
  String get replacementWarningRace =>
      'Cette séance a une priorité compétition ; son bénéfice spécifique au sport risque de ne pas être conservé.';

  @override
  String get replacementWarningSwim =>
      'Une partie du stimulus aérobie est conservée, mais pas la technique de nage ni les exigences musculaires spécifiques.';

  @override
  String get replacementWarningStrength =>
      'Les séances de force et d\'endurance ne sont pas équivalentes et ne peuvent pas conserver le même effet d\'entraînement.';

  @override
  String get replacementWarningNearby =>
      'Une autre séance intense tombe dans les 72 heures. Vérifie la récupération et l\'espacement.';

  @override
  String get replacementWarningWeekly =>
      'Cette séance représente une grande part de la charge d\'entraînement prévue cette semaine.';

  @override
  String get replacementWarningLowRecovery =>
      'Ton dernier score de récupération enregistré est bas. Envisage de réduire l\'intensité ou de te reposer.';

  @override
  String get replacementWarningRecentVolume =>
      'Ta charge d\'entraînement des sept derniers jours est nettement plus élevée que celle des sept jours précédents.';

  @override
  String replacementPartial(int minutes) {
    return 'Pour une charge similaire, il faudrait environ $minutes min. Ce remplacement ne couvre qu\'une partie de la séance d\'origine.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Ta séance la plus longue dans ce sport sur les 60 derniers jours a duré $minutes min, donc le remplacement dure au plus environ 10 % de plus : tes muscles ne sont pas encore habitués à davantage dans ce sport.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'Tu n\'as pas pratiqué ce sport ces 60 derniers jours, donc le remplacement dure au plus 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'Les intervalles ne tiennent pas dans cette limite. Fjelia propose plutôt une séance facile dans la limite.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Seulement $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'OBJECTIF D\'ENTRAÎNEMENT';

  @override
  String get replacementPreviewWarnings => 'REMARQUES SUR LE PLAN';

  @override
  String get skipReasonReplaced => 'Remplacée par un autre sport';

  @override
  String get skipReasonRestInstead => 'Repos au lieu d\'un remplacement';

  @override
  String replacesWorkout(String title) {
    return 'Remplace : $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Remplacée par : $title';
  }

  @override
  String get adaptationReadiness => 'Adaptée à ta forme du jour.';

  @override
  String get adaptationMorningCheck =>
      'Adaptée par le contrôle du plan du matin.';

  @override
  String get corosPushNote =>
      'Synchronise COROS avec ta montre après l\'envoi. Une séance modifiée ou déplacée remplace la précédente dans le Training Hub.';

  @override
  String get polarPushNote =>
      'Utilise les zones de fréquence cardiaque de ton profil sportif Polar ; vérifie qu\'elles correspondent à Fjelia. Une séance : 16:00. Deux séances : 09:00 et 18:00. Synchronise Polar Flow avec ta montre après l\'envoi.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'Elle est aussi retirée de ton calendrier sur $platforms. Rien n\'est ajouté pour la rattraper.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider ne reprend pas les exercices de musculation de Fjelia. Partage la liste et saisis-la dans l\'app $provider.';
  }

  @override
  String get sharedAsText => 'Partagé en texte.';

  @override
  String get bpPeriodDay => 'Jour';

  @override
  String get bpTodaysReading => 'MESURE DU JOUR';

  @override
  String get metricHrvSleep => 'VFC sommeil';

  @override
  String get metricRhrSleep => 'FC repos sommeil';

  @override
  String get metricSpo2Sleep => 'SpO2 sommeil';

  @override
  String get metricRespRate => 'Fréq. respiratoire';

  @override
  String get metricSkinTemp => 'Temp. cutanée';

  @override
  String get metricTonightSleep => 'Besoin de sommeil';

  @override
  String get metricMuscleMass => 'Masse musculaire';

  @override
  String get metricBmi => 'IMC';

  @override
  String get metricBodyWater => 'Eau corporelle';

  @override
  String get metricProtein => 'Protéines';

  @override
  String get metricVisceralFat => 'Graisse viscérale';

  @override
  String get metricBmr => 'Métabolisme de base';

  @override
  String get metricBoneMass => 'Masse osseuse';

  @override
  String get metricHintLower => 'Plus bas, c\'est mieux';

  @override
  String get metricHintHigher => 'Plus haut, c\'est mieux';

  @override
  String get metricHintUsual => 'Dans ta plage habituelle, c\'est mieux';

  @override
  String get metricHintSteps => 'Vise ton objectif de pas quotidien';

  @override
  String get metricHintSleep => 'Vise ta durée de sommeil recommandée';

  @override
  String metricPeriodDays(int days) {
    return '$days jours';
  }

  @override
  String metricAvgShort(int days) {
    return 'Moy. $days j';
  }

  @override
  String metricAvgLegend(int days) {
    return 'Moyenne $days jours';
  }

  @override
  String get metricAverage => 'Moyenne';

  @override
  String get metricRecommended => 'pour cette nuit';

  @override
  String get metricStepGoal => '/ 10 000 pas';

  @override
  String get unitSteps => 'pas';

  @override
  String get briefingReadMore => 'lire la suite';

  @override
  String get briefingShowLess => 'réduire';

  @override
  String get hrvSeriesSleep => 'Sommeil';

  @override
  String get hrvSeriesBefore => 'Avant l\'entraînement';

  @override
  String get hrvSeriesAfter => 'Après l\'entraînement';

  @override
  String get hrvSeriesResting => 'Au repos';

  @override
  String hrvReadingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesures',
      one: '1 mesure',
    );
    return '$_temp0';
  }

  @override
  String hrvReadingsMixed(int count) {
    return 'Mesures : $count · positions mélangées';
  }

  @override
  String hrvPairSummary(int pairs, String ms, String pct) {
    return 'Paires de séances comparables : $pairs · variation médiane $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'mesure ancienne, qualité non enregistrée';

  @override
  String hrvEndedBefore(String time) {
    return 'terminée $time avant la séance';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time après la séance';
  }

  @override
  String get hrvExtraAfter => 'mesure supplémentaire après la séance';

  @override
  String get hrvNotAssigned => 'non associée à une séance';

  @override
  String get metricBaseline7 => 'BASE 7 J';

  @override
  String get sportVirtualRide => 'Vélo virtuel';

  @override
  String get sportVirtualRun => 'Course virtuelle';

  @override
  String get sportMountainBike => 'VTT';

  @override
  String get activitySportKept =>
      'Ne change que dans Fjelia et reste lors des prochaines synchronisations. La charge, les zones et les statistiques utilisent le nouveau sport.';

  @override
  String get useOriginalSport => 'Utiliser le sport d\'origine';

  @override
  String get markNotDone => 'Pas fait';

  @override
  String get markDoneTitle => 'Marquer comme fait';

  @override
  String get markDoneWhich => 'Avec quelle activité ?';

  @override
  String get markDoneWithoutActivity => 'Sans activité';

  @override
  String get plusAbsence => 'Absence';

  @override
  String get plusAbsenceHint => 'Malade, vacances, intersaison';

  @override
  String get absenceIllness => 'Malade';

  @override
  String get absenceInjury => 'Blessé';

  @override
  String get absenceVacation => 'Vacances';

  @override
  String get absenceOffseason => 'Intersaison';

  @override
  String get absencePeriod => 'Choisir les dates';

  @override
  String get absenceNote => 'Note (facultatif)';

  @override
  String get absenceExplain =>
      'Les séances prévues pendant cette période sont annulées et le plan est reconstruit autour. Après une maladie ou une blessure, la première semaine de reprise est facile et courte.';

  @override
  String get absenceSave => 'Enregistrer l\'absence';

  @override
  String get absenceEntered => 'Enregistrées';

  @override
  String get absenceRemove => 'Supprimer l\'absence';

  @override
  String get trainingWindowsTitle => 'Créneaux d\'entraînement';

  @override
  String get trainingWindowsHint =>
      'Indique quand tu peux t\'entraîner. Les jours sans créneau deviennent des jours de repos, aucune séance n\'est plus longue que le plus long créneau du jour, et le rappel arrive une heure avant la fin du dernier créneau.';

  @override
  String get trainingWindowsPaint => 'Entraînement possible';

  @override
  String get trainingWindowsErase => 'Pas de temps';

  @override
  String get trainingWindowsNotSet =>
      'Non défini : le plan utilise tes jours de repos';

  @override
  String get trainingWindowsClear => 'Tout effacer';

  @override
  String get windowPresetMorning => 'Avant le travail';

  @override
  String get windowPresetLunch => 'Pause déjeuner';

  @override
  String get windowPresetEvening => 'Soir';

  @override
  String get windowPresetWeekend => 'Week-end';

  @override
  String get missedWorkoutWindowsNote =>
      'Avec des créneaux définis, le rappel arrive une heure avant la fin du dernier créneau ; cette heure sert aux jours sans créneau.';

  @override
  String moveIntoAbsence(String kind) {
    return 'Ce jour tombe pendant ton absence ($kind). Choisis un autre jour.';
  }

  @override
  String get absenceOpenEnd => 'Fin pas encore connue';

  @override
  String get absenceOpenEndHint =>
      'Fjelia libère les jours un par un jusqu\'à ce que tu dises que tu es rétabli.';

  @override
  String absenceSince(String date) {
    return 'Depuis $date';
  }

  @override
  String get absenceFitAgain => 'De nouveau en forme';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Depuis $date (jour $days). Les séances restent annulées jour après jour ; une fois rétabli, la première semaine de reprise est facile.';
  }

  @override
  String get ownKeys => 'Mes clés';

  @override
  String get ownKeysIntro =>
      'Fjelia CE utilise vos propres clés pour ces services. Elles restent sur ce téléphone et ne sont envoyées qu’au service concerné.';

  @override
  String get ownKeysGet => 'Obtenir une clé';

  @override
  String get ownKeysSaved =>
      'Enregistrée. Enregistrez un champ vide pour la supprimer.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Créez un client AccessLink et indiquez $url comme URL de redirection. Saisissez ensuite ici son ID client et son secret ; la connexion à votre compte Polar se fait dans Connexions.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Facultatif : une source météo de plus, en plus d’Open-Meteo et Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'Les clés d’IA se saisissent dans $section.';
  }

  @override
  String get aiOnboardingMoreBodyCloud =>
      'Votre propre fournisseur cloud et clé API';

  @override
  String get raceLibraryWhichDistance => 'Quelle distance ?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Rempli depuis la bibliothèque de courses ($source). Vérifie le site de l\'organisateur avant de t\'inscrire.';
  }

  @override
  String get hrZoneTrendsTitle => 'Évolution des zones de fréquence cardiaque';

  @override
  String get hrZoneTrendsHint =>
      'Temps en Z1–Z5 par semaines et mois, face à ton plan';

  @override
  String hrZoneWindowDays(int count) {
    return '$count jours';
  }

  @override
  String hrZoneWindowMonths(int count) {
    return '$count mois';
  }

  @override
  String get hrZoneUnitTime => 'Temps';

  @override
  String get hrZoneUnitShare => 'Part';

  @override
  String get hrZoneAllSports => 'Tous les sports';

  @override
  String get hrZoneOtherSports => 'Autres sports';

  @override
  String get hrZoneNoHr => 'Sans fréquence cardiaque';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr avec fréquence cardiaque sur $total d\'entraînement ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Séances : $count';
  }

  @override
  String get hrZonePartial => 'Période incomplète';

  @override
  String get hrZoneMixedSports =>
      'Tous les sports ensemble : les limites de zones diffèrent selon le sport.';

  @override
  String get hrZoneHistoricalNote =>
      'Chaque séance garde les zones en vigueur lors de son enregistrement.';

  @override
  String get hrZoneEmpty =>
      'Aucune séance avec fréquence cardiaque sur cette période.';

  @override
  String get hrZoneTapHint => 'Touche une barre pour voir les temps exacts.';

  @override
  String get hrZoneCompareTitle => '28 derniers jours face aux 28 précédents';

  @override
  String get hrZoneTrainingTime => 'Temps d\'entraînement';

  @override
  String get hrZoneCoverageLabel => 'Couverture de la fréquence cardiaque';

  @override
  String get hrZonePerZone => 'Par zone';

  @override
  String get hrZoneObservationsNote =>
      'Des observations, pas des jugements : leur sens dépend de ton objectif, de ta phase et de ta récupération.';

  @override
  String get hrZoneObsInsufficient =>
      'Trop peu de temps avec fréquence cardiaque dans l\'une des deux périodes pour comparer.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'Le temps d\'entraînement a augmenté de $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'Le temps d\'entraînement a baissé de $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady =>
      'Le temps d\'entraînement est resté à peu près stable.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'Le temps en Z4+Z5 a augmenté alors que le temps total augmentait aussi.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'Le temps en Z4+Z5 a augmenté alors que le temps total baissait.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'Le temps en Z4+Z5 a augmenté à temps d\'entraînement à peu près égal.';

  @override
  String get hrZoneObsHardDown => 'Le temps en Z4+Z5 a baissé.';

  @override
  String get hrZoneObsEasyShareUp =>
      'Le temps facile (Z1+Z2) représente une plus grande part du temps avec fréquence cardiaque.';

  @override
  String get hrZoneObsEasyShareDown =>
      'Le temps facile (Z1+Z2) représente une plus petite part du temps avec fréquence cardiaque.';

  @override
  String get hrZoneObsMiddleUp => 'Le temps en Z3 a augmenté.';

  @override
  String get hrZoneObsMiddleDown => 'Le temps en Z3 a baissé.';

  @override
  String get hrZoneObsCoverage =>
      'La couverture de la fréquence cardiaque diffère entre les périodes : une partie d\'un changement peut venir de données manquantes.';

  @override
  String get hrZonePlanTitle => 'Prévu et enregistré';

  @override
  String get hrZoneThisWeek => 'Cette semaine';

  @override
  String get hrZoneLastWeek => 'Semaine dernière';

  @override
  String get hrZonePlanned => 'Prévu';

  @override
  String get hrZoneRecorded => 'Enregistré';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Comparables : $comparable sur $total séances prévues';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Manquées : $count (hors du temps prévu)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Prévues en puissance : $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Prévues en allure : $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Sans cible de fréquence cardiaque : $count';
  }

  @override
  String get hrZonePlanNone => 'Aucune séance prévue comparable cette semaine.';

  @override
  String get hrZoneDeviation => 'Écart notable';

  @override
  String get hrZonePlanNote =>
      'Seules les séances prévues en zones de fréquence cardiaque sont comparées ; le temps enregistré vient des mêmes sports.';

  @override
  String get hrZoneBoundsTitle => 'Zones utilisées';

  @override
  String get hrZoneHistoryTitle => 'Limites de zones dans le temps';

  @override
  String hrZoneSince(String date) {
    return 'à partir du $date';
  }

  @override
  String get hrZoneFromStart => 'depuis le début';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % facile';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time avec fréquence cardiaque';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m cette semaine';
  }

  @override
  String get myZones => 'Mes zones';

  @override
  String get myZonesHeartRate => 'Fréquence cardiaque';

  @override
  String get myZonesPower => 'Puissance';

  @override
  String get exerciseAbout => 'À propos';

  @override
  String get exerciseMuscles => 'Muscles';

  @override
  String get exerciseNoMuscleData =>
      'Pas de données musculaires pour tes propres exercices.';

  @override
  String get musclePrimary => 'Principaux';

  @override
  String get muscleSecondary => 'Secondaires';

  @override
  String get muscleQuads => 'Quadriceps';

  @override
  String get muscleHamstrings => 'Ischio-jambiers';

  @override
  String get muscleGlutes => 'Fessiers';

  @override
  String get muscleCalves => 'Mollets';

  @override
  String get muscleAdductors => 'Adducteurs';

  @override
  String get muscleCore => 'Gainage';

  @override
  String get muscleObliques => 'Obliques';

  @override
  String get muscleLowerBack => 'Bas du dos';

  @override
  String get muscleLats => 'Grands dorsaux';

  @override
  String get muscleUpperBack => 'Haut du dos';

  @override
  String get muscleChest => 'Pectoraux';

  @override
  String get muscleShoulders => 'Épaules';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleForearms => 'Avant-bras';

  @override
  String get pinnedNote => 'Note épinglée';

  @override
  String get pinnedNoteHint =>
      'S\'affiche à chaque fois que tu fais cet exercice, dans chaque séance.';

  @override
  String get searchYoutube => 'Chercher sur YouTube';

  @override
  String get searchYoutubeHint =>
      'Ouvre YouTube avec le nom de l\'exercice. Rien d\'autre ne quitte l\'app.';

  @override
  String get exerciseVideos => 'Vidéos';

  @override
  String get exerciseVideosHint =>
      'Trouvées sur YouTube avec le seul nom de l\'exercice. Touchez-en une pour la regarder.';

  @override
  String get workoutNote => 'Note de séance';

  @override
  String get exerciseNoteToday => 'Note du jour';

  @override
  String get routineNote => 'Note de routine';

  @override
  String get routineNoteHint =>
      'S\'affiche en mode salle à chaque début de cette séance.';

  @override
  String get quickStartEmpty =>
      'Pas encore d\'exercice. Ajoute-les au fur et à mesure.';

  @override
  String get plusQuickStrength => 'Muscu libre';

  @override
  String get plusQuickStrengthHint => 'Mode salle sans plan';

  @override
  String get reflectionTitle => 'Ressenti';

  @override
  String get reflectionPrompt =>
      'Comment ça s\'est passé ? Quelques mots aident le coach.';

  @override
  String get reflectionFeltStrong => 'En forme';

  @override
  String get reflectionLegsHeavy => 'Jambes lourdes';

  @override
  String get reflectionTired => 'Fatigué';

  @override
  String get reflectionSleptBadly => 'Mal dormi';

  @override
  String get reflectionPain => 'Une douleur';

  @override
  String get reflectionHeat => 'Trop chaud';

  @override
  String get metricNoReading => 'Aucune mesure';

  @override
  String metricGapTitle(String date) {
    return 'Aucune mesure pour le $date';
  }

  @override
  String get metricGapNight =>
      'Rien n\'est arrivé pour cette nuit. Porte la montre ou la bague la nuit et synchronise – la nuit apparaît dès qu\'une source l\'envoie.';

  @override
  String get metricGapDay =>
      'Rien n\'est encore arrivé pour ce jour. Synchronise pour le récupérer ; ces valeurs viennent de la montre pendant la journée.';

  @override
  String metricGapLast(String value, String date) {
    return 'Dernière mesure : $value le $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'Aucun sommeil enregistré pour le $date';
  }

  @override
  String get coachMessage => 'Message de FjeliaAI';

  @override
  String coachDayTitle(String date) {
    return '$date · Vue d\'ensemble';
  }

  @override
  String get coachDayEmpty => 'FjeliaAI n\'a laissé aucun briefing ce jour-là.';

  @override
  String get coachDayKept =>
      'Les briefings sont conservés 400 jours sur cet appareil.';

  @override
  String coachDayOverview(int count) {
    return 'Vue du jour ($count)';
  }

  @override
  String get coachDayMessages => 'Messages de FjeliaAI dans la journée';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro : quand ton stress monte nettement ou que ton énergie baisse, les valeurs du jour et le résumé santé partent vers Fjelia AI Pro, qui laisse un court message sur l\'accueil. 3 par jour au plus, sans notification.';

  @override
  String get proBriefing => 'FjeliaAI rédige le briefing';

  @override
  String get proBriefingHint =>
      'FjeliaPro : Fjelia AI Pro (le petit modèle) rédige tes briefings à la place d\'Apple Intelligence. La forme du jour, le plan et le résumé santé sont envoyés à Fjelia AI Pro (Mistral dans l\'UE, OpenAI en secours). S\'il ne répond pas, Apple Intelligence le rédige comme avant.';

  @override
  String get homeSky => 'Ciel météo sur l\'accueil';

  @override
  String get homeSkyHint =>
      'Un ciel doux en haut de l\'accueil qui suit la météo du jour et l\'heure.';

  @override
  String get syncComputers => 'Ordinateurs';

  @override
  String get syncComputersSubtitle =>
      'Synchroniser avec Fjelia sur un Mac ou un PC';

  @override
  String get syncComputersFooter =>
      'Votre ordinateur reçoit une copie de vos activités, plans et données de santé via le réseau local et, si vous l\'autorisez ci-dessous, via Internet.';

  @override
  String get syncOverInternet => 'Synchroniser via Internet';

  @override
  String get syncOverInternetHint =>
      'Quand votre ordinateur n\'est pas sur le même réseau, votre entraînement lui parvient par le relais de Fjelia, chiffré de bout en bout. Les photos et vidéos attendent le réseau local.';

  @override
  String get syncViaInternet =>
      'Pas sur le même réseau : votre entraînement lui parvient via Internet.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Envoi via Internet… $countString modifications envoyées';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dernier envoi via Internet $when · $countString modifications';
  }

  @override
  String get syncPairComputer => 'Jumeler avec un ordinateur';

  @override
  String get syncScanHint =>
      'Sur votre ordinateur, ouvrez Fjelia et choisissez Jumeler un téléphone. Scannez ensuite le code affiché.';

  @override
  String get syncNotAPairingCode => 'Ce n\'est pas un code de jumelage Fjelia.';

  @override
  String get syncNow => 'Synchroniser maintenant';

  @override
  String get syncUnpair => 'Dissocier';

  @override
  String syncUnpairTitle(String name) {
    return 'Dissocier $name ?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name conserve les données qu\'il a déjà, mais ne reçoit plus les modifications de ce téléphone.';
  }

  @override
  String syncInProgress(int count) {
    return 'Synchronisation… $count modifications envoyées';
  }

  @override
  String syncDone(int count) {
    return 'À jour · $count modifications envoyées';
  }

  @override
  String get syncUnreachable =>
      'Impossible de joindre l\'ordinateur. Vérifiez que Fjelia y est ouvert et que les deux appareils sont sur le même réseau.';

  @override
  String get syncCodeExpired =>
      'Ce code n\'est plus valide. Affichez un nouveau code sur l\'ordinateur.';

  @override
  String get syncUpdateBoth =>
      'Mettez à jour Fjelia sur les deux appareils, puis synchronisez à nouveau.';

  @override
  String get syncPairAgain =>
      'L\'ordinateur ne reconnaît plus ce téléphone. Jumelez-le à nouveau.';

  @override
  String get syncNoComputers => 'Aucun ordinateur jumelé pour l\'instant.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'À jour · $sent envoyées, $received reçues';
  }

  @override
  String get thresholdSourceLab => 'Test en laboratoire';

  @override
  String get gearTitle => 'Équipement';

  @override
  String get gearEmpty =>
      'Ajoutez vos chaussures et vos vélos pour voir leur kilométrage et quand les remplacer.';

  @override
  String get gearAdd => 'Ajouter un équipement';

  @override
  String get gearEdit => 'Modifier l\'équipement';

  @override
  String get gearKindShoes => 'Chaussures';

  @override
  String get gearKindBike => 'Vélo';

  @override
  String get gearKindOther => 'Autre';

  @override
  String get gearName => 'Nom';

  @override
  String get gearBrand => 'Marque';

  @override
  String get gearStartKm => 'Distance avant Fjelia (km)';

  @override
  String get gearRetireAt => 'Remplacer à (km)';

  @override
  String get gearDefault =>
      'Compter chaque sortie pour lui, sauf si un autre est choisi';

  @override
  String get gearRetire => 'Retirer';

  @override
  String get gearUseAgain => 'Utiliser à nouveau';

  @override
  String get gearRetired => 'Retiré';

  @override
  String gearLeft(int km, int limit) {
    return 'Encore $km km sur $limit';
  }

  @override
  String gearDue(int limit) {
    return 'À remplacer : plus de $limit km';
  }

  @override
  String gearActivities(int count) {
    return '$count activités';
  }

  @override
  String get gearNone => 'Aucun';

  @override
  String get diaryTitle => 'Journal';

  @override
  String get diaryEmpty =>
      'Vos notes sur les activités, les séances et vos sensations apparaissent ici, au même endroit.';

  @override
  String get diarySearch => 'Rechercher dans les notes';

  @override
  String get diaryKindActivity => 'Note d\'activité';

  @override
  String get diaryKindSession => 'Note de séance';

  @override
  String get diaryKindFeeling => 'Sensations';

  @override
  String get diaryKindCoach => 'Note pour le coach';

  @override
  String get diaryKindAbsence => 'Absence';

  @override
  String get diaryKindEcg => 'Note d\'ECG';

  @override
  String diaryEffort(int n) {
    return 'Effort $n sur 10';
  }

  @override
  String get diaryNoResults => 'Aucune note ne contient cela.';

  @override
  String get labTitle => 'Tests en laboratoire';

  @override
  String get labEmpty =>
      'Saisissez un test lactate par paliers pour trouver vos seuils aérobie et anaérobie.';

  @override
  String get labEnter => 'Saisir un test';

  @override
  String get labBike => 'Vélo';

  @override
  String get labRun => 'Course';

  @override
  String get labPower => 'Puissance (W)';

  @override
  String get labPace => 'Allure (min:s par km)';

  @override
  String get labHr => 'Fréquence cardiaque';

  @override
  String get labLactate => 'Lactate (mmol/l)';

  @override
  String get labAddStep => 'Ajouter un palier';

  @override
  String get labSave => 'Enregistrer le test';

  @override
  String get labLt1 => 'Seuil aérobie (LT1)';

  @override
  String get labLt2 => 'Seuil anaérobie (LT2)';

  @override
  String get labUse => 'Utiliser comme seuils';

  @override
  String get labUsed => 'Enregistré dans vos seuils.';

  @override
  String get labDelete => 'Supprimer le test';

  @override
  String get labTooFew => 'Il faut au moins trois paliers.';

  @override
  String get labExplain =>
      'LT1 est le point où le lactate dépasse pour la première fois le repos de 0,5 mmol/l ; LT2, celui où il commence à grimper fortement. L\'entraînement facile reste sous LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Synchronisation… $sent sur $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Dernière synchronisation $when';
  }

  @override
  String get courseTitle => 'Parcours';

  @override
  String get courseAdd => 'Ajouter le parcours';

  @override
  String get courseAddHint =>
      'Beaucoup de courses ont leur parcours dans la bibliothèque de courses, avec ravitaillements et barrières horaires. Sinon, ajoutez le fichier GPX de l\'organisateur.';

  @override
  String get courseFromLibrary => 'Chercher dans la bibliothèque';

  @override
  String get courseFromFile => 'Ouvrir un fichier GPX';

  @override
  String get courseNoLibraryCourse => 'Pas de parcours dans la bibliothèque';

  @override
  String get courseNotFetched =>
      'Le parcours de l\'organisateur n\'a pas pu être récupéré. Réessayez ou ajoutez vous-même le fichier GPX.';

  @override
  String get courseUnreadable => 'Ce fichier ne contient aucun parcours.';

  @override
  String get courseNoElevation =>
      'Ce parcours n\'a pas d\'altitudes, ses montées ne peuvent pas être affichées. Essayez le fichier de l\'organisateur.';

  @override
  String get courseDistance => 'Distance';

  @override
  String get courseClimb => 'Montée';

  @override
  String get courseDescent => 'Descente';

  @override
  String get courseEffort => 'Effort';

  @override
  String get courseEffortNote => 'km + montée / 100 (ITRA)';

  @override
  String get courseSteep => 'Passages raides';

  @override
  String get courseSteepNote => 'les 5 % les plus raides sur 100 m';

  @override
  String get courseHighest => 'Point culminant';

  @override
  String get courseClimbs => 'Montées';

  @override
  String courseClimbsCount(int count) {
    return '$count de 50 m ou plus';
  }

  @override
  String get courseNoClimbs => 'Aucune montée de 50 m ou plus';

  @override
  String get courseGradients => 'Pentes';

  @override
  String get courseBandSteepDown => 'Forte descente';

  @override
  String get courseBandDown => 'Descente';

  @override
  String get courseBandGentlyDown => 'Légère descente';

  @override
  String get courseBandFlat => 'Plat';

  @override
  String get courseBandGentlyUp => 'Légère montée';

  @override
  String get courseBandUp => 'Montée';

  @override
  String get courseBandSteepUp => 'Forte montée';

  @override
  String get coursePlan => 'Votre course';

  @override
  String get coursePlanFrom =>
      'D\'après vos sorties en côte des six derniers mois';

  @override
  String get coursePlanNeedsRuns =>
      'Enregistrez quelques sorties avec altitude en côte : votre temps sur ce parcours en est déduit.';

  @override
  String get courseFinish => 'Arrivée';

  @override
  String get courseArrival => 'Arrivée à';

  @override
  String get courseSetStart => 'Définir le départ';

  @override
  String courseStartAt(String time) {
    return 'Départ $time';
  }

  @override
  String get courseLegTo => 'Jusqu\'à';

  @override
  String get courseLeg => 'Section';

  @override
  String get courseTotal => 'Total';

  @override
  String get courseCutoff => 'Barrière';

  @override
  String courseAhead(String time) {
    return '$time d\'avance';
  }

  @override
  String courseLate(String time) {
    return '$time de retard';
  }

  @override
  String get coursePlanNote =>
      'Temps en mouvement à votre allure sur chaque pente, ralenti selon la longueur de la course, la nuit et la chaleur indiquées, avec vos arrêts aux ravitaillements.';

  @override
  String get coursePace => 'Votre allure en côte';

  @override
  String coursePaceNote(String pace) {
    return 'Allure ajustée à la pente $pace · les pentes courues moins de 2 km utilisent la formule de Minetti';
  }

  @override
  String get courseProTeaser =>
      'Votre temps final, le temps à chaque point de contrôle et la marge sur chaque barrière, d\'après vos propres sorties en côte.';

  @override
  String get courseCheckpoints => 'Points de contrôle';

  @override
  String get courseCheckpointAdd => 'Ajouter un point de contrôle';

  @override
  String get courseCheckpointName => 'Nom';

  @override
  String get courseCutoffAfterStart => 'Barrière (h:mm après le départ)';

  @override
  String get courseSetStartFirst =>
      'Définissez l\'heure de départ pour saisir les barrières.';

  @override
  String get courseReplace => 'Remplacer le parcours';

  @override
  String get courseRemove => 'Supprimer le parcours';

  @override
  String get courseSearchLibrary => 'Nom de la course ou ville';

  @override
  String get courseNoRaceFound =>
      'Aucune course trouvée. Essayez la ville ou ajoutez vous-même le fichier GPX.';

  @override
  String courseAidStations(int count) {
    return '$count ravitaillements';
  }

  @override
  String courseRun(String km) {
    return '$km km courus';
  }

  @override
  String get courseRaceDay => 'Jour de course';

  @override
  String get courseHigh => 'Maximale prévue (°C)';

  @override
  String get courseHighNote =>
      'Au-dessus de 15 °C, chaque degré ralentit les heures de jour d\'environ 0,55 % (0,34–0,77 %, Wegelin et Hoffman 2011).';

  @override
  String get courseNight => 'Plus lent de nuit';

  @override
  String get courseNightNote =>
      'Votre propre estimation : de combien vous courez plus lentement à la frontale.';

  @override
  String get courseStop => 'Minutes à chaque ravitaillement';

  @override
  String courseInDark(String time) {
    return '$time de nuit';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g de glucides, $fluid ml, $sodium mg de sodium par heure';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => 'Prêt pour ce parcours ?';

  @override
  String get courseReadinessNote =>
      'Vos sorties des huit dernières semaines face à ce que demande le parcours.';

  @override
  String get courseLongestRun => 'Plus longue sortie';

  @override
  String get courseWeekClimb => 'Plus de dénivelé en une semaine';

  @override
  String get courseBiggestClimb => 'Plus grande montée d\'un trait';

  @override
  String get courseBiggestDescent => 'Plus grande descente d\'un trait';

  @override
  String courseVersus(String you, String course) {
    return '$you · parcours $course';
  }

  @override
  String get courseResult => 'Prévu et couru';

  @override
  String get courseResultNote =>
      'Chaque point de contrôle à la même part de la distance de la montre que du parcours.';

  @override
  String courseFaster(String time) {
    return '$time plus vite';
  }

  @override
  String courseSlower(String time) {
    return '$time plus lent';
  }

  @override
  String get crewCard => 'Fiche d\'assistance';

  @override
  String get crewCheckpoint => 'Point de contrôle';

  @override
  String get crewUpDown => 'Montée / descente';

  @override
  String get crewDue => 'Prévu';

  @override
  String get crewHandOver => 'À remettre pour la section suivante';

  @override
  String crewStart(String time) {
    return 'Départ $time';
  }

  @override
  String crewFinishRange(String time, String from, String to) {
    return 'Arrivée $time ($from–$to)';
  }

  @override
  String crewFuel(int carbs, String litres, int sodium) {
    return '$carbs g de glucides · $litres l · $sodium mg de sodium';
  }

  @override
  String get crewFooter =>
      'Planifié avec Fjelia d\'après mes propres sorties en côte.';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesEmpty =>
      'Toi et ton coach faites connaissance quand ce téléphone se synchronise à proximité avec l\'ordinateur du coach. Ensuite, vous pouvez vous écrire de partout.';

  @override
  String get messagesNoThreads => 'Pas encore de messages.';

  @override
  String messagesWriteTo(String name) {
    return 'Écrire à $name';
  }

  @override
  String get messagesYourName => 'Ton nom';

  @override
  String get messagesYourNameHelp =>
      'Le nom que voient ton coach et ton groupe.';

  @override
  String get messagesHint => 'Message';

  @override
  String get messagesSend => 'Envoyer';

  @override
  String get messagesWaiting => 'en attente d\'envoi';

  @override
  String get messagesLeaveGroup => 'Quitter le groupe';

  @override
  String get messagesGone => 'Tu ne fais plus partie de ce groupe.';

  @override
  String get messagesYou => 'Toi';

  @override
  String messagesStarted(String who, String title) {
    return '$who a créé « $title »';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who a ajouté $names';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who a retiré $names';
  }

  @override
  String messagesLeft(String who) {
    return '$who a quitté le groupe';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who a renommé le groupe « $title »';
  }

  @override
  String get messagesPrivacy =>
      'Chiffré sur ce téléphone pour chaque appareil de la conversation. Le serveur de Fjelia ne fait que transmettre les messages et ne peut pas les lire.';

  @override
  String get messagesRecovery => 'Code de récupération';

  @override
  String get messagesRecoveryMake => 'Créer un nouveau code de récupération';

  @override
  String get messagesRecoveryHelp =>
      'Si ce téléphone est perdu, un nouveau continue avec ce code en tant que toi : ton coach, tes groupes, tes prochains messages. Un nouveau code annule l\'ancien.';

  @override
  String get messagesRecoveryShown =>
      'Note ce code ou garde-le dans ton gestionnaire de mots de passe. Il n\'est affiché que maintenant.';

  @override
  String get messagesRecoveryUnreachable =>
      'Pas de connexion au serveur de Fjelia. Réessaie plus tard.';

  @override
  String get messagesRestore => 'J\'ai un code de récupération';

  @override
  String get messagesRestoreHint => 'Code de récupération';

  @override
  String get messagesRestoreWrong =>
      'Ce code est introuvable ou ne correspond pas.';

  @override
  String get messagesCopy => 'Copier';

  @override
  String get messagesDone => 'Terminé';

  @override
  String get coachingTitle => 'Coaching';

  @override
  String get coachingSubtitle => 'Ton coach et ce qu\'il voit';

  @override
  String get coachingNone =>
      'Pas encore de coach. Quand un coach t\'invite, ouvre son lien ici.';

  @override
  String get coachingJoin => 'Rejoindre un coach';

  @override
  String get coachingJoinHelp =>
      'Colle le lien d\'invitation que ton coach t\'a envoyé.';

  @override
  String get coachingNotInvite =>
      'Ce n\'est pas une invitation de coaching Fjelia.';

  @override
  String get coachingOwnInvite => 'Cette invitation est la tienne.';

  @override
  String get coachingCoachUnknown =>
      'Les appareils de ce coach ne sont pas encore connus. Demande-lui d\'ouvrir Fjelia, puis réessaie.';

  @override
  String get coachingUnreachable =>
      'Le serveur de Fjelia est injoignable. Réessaie une fois en ligne.';

  @override
  String coachingConsentTitle(String name) {
    return 'Être coaché par $name ?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name t\'a invité. Choisis ce que $name peut voir. Tu peux le modifier ou arrêter le coaching à tout moment.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Santé, ECG et nutrition sont des données de santé : elles n\'arrivent à $name que si tu les actives.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Chiffré sur ce téléphone pour les appareils de $name. Le serveur de Fjelia le transmet sans pouvoir le lire.';
  }

  @override
  String coachingConsentCode(String name) {
    return 'L\'écran de $name affiche ce code. Lis-le-lui, en personne ou au téléphone :';
  }

  @override
  String get coachingConsentShare => 'Partager et envoyer';

  @override
  String get coachingCancel => 'Annuler';

  @override
  String get coachingContinue => 'Continuer';

  @override
  String coachingReadCode(String name, String code) {
    return 'Lis ce code à $name : $code. Dès que $name accepte, il voit ce que tu as choisi.';
  }

  @override
  String coachingWaiting(String name) {
    return 'En attente de l\'acceptation de $name';
  }

  @override
  String coachingSince(String date) {
    return 'Coaché depuis le $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Terminé le $date';
  }

  @override
  String coachingShares(String name) {
    return 'Ce que $name voit';
  }

  @override
  String get coachingEnd => 'Arrêter le coaching';

  @override
  String coachingEndConfirm(String name) {
    return 'Arrêter le coaching avec $name ?';
  }

  @override
  String coachingEndBody(String name) {
    return 'Plus rien de nouveau n\'arrive à $name. Ce qu\'il a déjà reçu lui reste.';
  }

  @override
  String get coachingEndAction => 'Arrêter';

  @override
  String get coachingScopePlan => 'Plan';

  @override
  String get coachingScopeActivities => 'Activités';

  @override
  String get coachingScopeHealth => 'Santé';

  @override
  String get coachingScopeEcg => 'ECG';

  @override
  String get coachingScopeNutrition => 'Nutrition';

  @override
  String get coachingScopeAiCoach => 'Notes de FjeliaAI';

  @override
  String get coachingScopeMedia => 'Photos et fichiers';

  @override
  String get messagesChoosePhoto => 'Choisir une photo';

  @override
  String get messagesRemovePhoto => 'Supprimer la photo';

  @override
  String get messagesRelayProblem =>
      'Le serveur de Fjelia ne peut pas transmettre de messages pour le moment. Ils attendent sur ce téléphone et partent d\'eux-mêmes dès que possible.';

  @override
  String get sessionComments => 'Commentaires avec votre coach';

  @override
  String get sessionCommentHint =>
      'Écrivez à votre coach à propos de cette séance';

  @override
  String coachingConsentAssistant(String name) {
    return '$name est coach assistant : voit ce que vous partagez et peut commenter, mais ne modifie pas votre plan.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Partager';

  @override
  String get messagesSavePhoto => 'Enregistrer dans Photos';

  @override
  String get messagesPhotoSaved => 'Enregistrée dans Photos.';

  @override
  String get messagesPhotoNotSaved =>
      'Non enregistrée. Fjelia a peut-être besoin de l’autorisation d’ajouter des photos (Réglages › Fjelia › Photos).';

  @override
  String coachingAi(String name) {
    return 'Laisser FjeliaAI l’analyser pour $name';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Tes données partagées passent alors par Fjelia vers un fournisseur d’IA, seulement quand $name interroge FjeliaAI à ton sujet. Désactivé tant que tu ne l’actives pas.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name a modifié ton plan';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Ajouté : $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Déplacé : $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Modifié : $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Supprimé : $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Compris';

  @override
  String get coachPlanReply => 'Répondre';

  @override
  String get notificationChannelMessages => 'Messages';

  @override
  String get relayNotificationPhoto => 'Photo';

  @override
  String get coachingRecoveryNudgeTitle => 'Garde un code de récupération';

  @override
  String get coachingRecoveryNudge =>
      'Si tu perds ce téléphone, le code ramène tes liens de coaching et tes conversations sur un nouveau. Personne d’autre ne peut les restaurer pour toi.';

  @override
  String get coachingNothingSent => 'Rien envoyé pour l’instant';

  @override
  String coachingLastSent(String when) {
    return 'Dernier envoi $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Partage modifié le $day';
  }

  @override
  String get findCoachAsk => 'Demander à être coaché';

  @override
  String get findCoachReport => 'Signaler';

  @override
  String get findCoachReported => 'Merci, quelqu’un chez Fjelia va regarder.';

  @override
  String get messagesTakePhoto => 'Prendre une photo';

  @override
  String get findCoachQualifications => 'Licences et qualifications';

  @override
  String get findCoachQualificationsNote =>
      'Telles que le coach les indique ; non vérifiées par Fjelia.';

  @override
  String get directoryOrder =>
      'Ordre : les coachs qui prennent des athlètes d’abord, puis mélangés chaque jour. Personne ne paie pour sa place.';

  @override
  String get coachingMyCoaches => 'Mes coachs';

  @override
  String get askSend => 'Envoyer la demande';

  @override
  String askNoteHint(String name) {
    return 'Quelques mots pour $name : ton objectif, ton expérience (facultatif)';
  }

  @override
  String get askSentTitle => 'Demande envoyée';

  @override
  String askSentBody(String name) {
    return '$name a reçu ta demande. Tu recevras un message dès que $name accepte ; en attendant, $name figure sous Mes coachs.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Carte';

  @override
  String get payTransfer => 'Virement';

  @override
  String get payInvoice => 'Facture';

  @override
  String get payOther => 'Autre';

  @override
  String coachPayment(String methods) {
    return 'Paiement : $methods';
  }

  @override
  String get safePayTitle => 'Payer en sécurité';

  @override
  String get safePayBody =>
      'Fjelia ne gère aucun argent : tu paies ton coach directement. Paie mois par mois, jamais de grosses sommes à l\'avance, et préfère un paiement avec protection de l\'acheteur (PayPal biens et services, carte).';

  @override
  String get verifiedBadge => 'Vérifié par Fjelia';

  @override
  String coachingMayChange(String name) {
    return 'Ce que $name peut modifier';
  }

  @override
  String get coachingWritePlan => 'Séances, courses, absences';

  @override
  String get coachingWriteActivities => 'Titre, sport, séances de renfo';

  @override
  String get coachingWriteHealth => 'Zones cardiaques et seuils';

  @override
  String get addCoach => 'Ajouter ton coach';

  @override
  String get addCoachTile => 'Avec le code de ton coach';

  @override
  String get addCoachHelp =>
      'Ton coach te donne son code coach. Saisis-le pour voir qui c\'est et lui demander de te coacher.';

  @override
  String get addCoachCode => 'Code coach';

  @override
  String get addCoachFind => 'Trouver le coach';

  @override
  String get addCoachNotFound =>
      'Aucun coach n\'a ce code. Vérifie-le avec ton coach.';

  @override
  String get addCoachUnreachable =>
      'Fjelia est injoignable pour l\'instant. Réessaie plus tard.';

  @override
  String get addCoachForCoaches =>
      'Tu es coach ? Fjelia pour Mac te donne ton code coach.';

  @override
  String get inviteCoachTitle => 'Ton coach n\'est pas encore sur Fjelia ?';

  @override
  String get inviteCoach => 'Inviter ton coach';

  @override
  String inviteCoachText(String link) {
    return 'Je m\'entraîne avec Fjelia et j\'aimerais que tu me coaches avec. C\'est gratuit pour moi, Fjelia ne prend rien sur tes honoraires, et tu vois directement mes données d\'entraînement. Voici comment ça marche : $link';
  }

  @override
  String coachingEndForget(String name) {
    return 'Demander aussi à $name de supprimer mes données';
  }

  @override
  String get bestPowerRide => 'Meilleure puissance, vélo';

  @override
  String bestPowerYears(String year, String last) {
    return '$year contre $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Puissance critique $cp W · W′ $wPrime kJ cette année';
  }

  @override
  String get addCoachOwnCode =>
      'C\'est ton propre code coach. Donne-le à tes athlètes.';

  @override
  String get btwopBleConnection => 'Connexion Bluetooth directe';

  @override
  String get btwopConnectionTitle =>
      'Import Bluetooth pour bracelets WHOOP (non officiel)';

  @override
  String get btwopBleIntro =>
      'Synchronise l’historique des capteurs directement depuis ton bracelet WHOOP. Aucun compte WHOOP ni accès internet n’est nécessaire.';

  @override
  String get btwopPairingHint =>
      'Déconnecte d’abord l’app WHOOP et les autres appareils. Mets le bracelet en mode appairage et garde-le à proximité. En cas d’échec, vérifie l’autorisation Bluetooth et les anciens appairages dans les réglages du téléphone.';

  @override
  String btwopLastSync(String date) {
    return 'Dernière synchronisation terminée : $date';
  }

  @override
  String get btwopDeepData => 'Activer les données WHOOP 5 supplémentaires';

  @override
  String get btwopDeepDataHint =>
      'À la prochaine synchronisation, écrit des réglages persistants des capteurs sur le bracelet. Désactiver cette option n’annule pas les modifications précédentes.';

  @override
  String get btwopSyncNow => 'Synchroniser';

  @override
  String get btwopScanning => 'Recherche de WHOOP…';

  @override
  String get btwopConnecting => 'Connexion et appairage…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Enregistrement de l’historique. Trames : $frames ; mesures du pouls : $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Transfert terminé. Trames enregistrées : $frames ; mesures du pouls : $samples.';
  }

  @override
  String get btwopSyncError =>
      'La synchronisation n’est pas terminée. Vérifie Bluetooth, porte le bracelet, ferme WHOOP et réessaie. Les blocs enregistrés sont conservés ; l’historique non confirmé sera redemandé.';

  @override
  String btwopBattery(int percent) {
    return 'Batterie : $percent%';
  }

  @override
  String get btwopScan => 'Rechercher WHOOP';

  @override
  String get btwopDataLimits =>
      'Le pouls s’affiche en direct et l’historique reconnu apparaît dans son graphique. Toutes les trames, y compris les intervalles RR et les capteurs bruts, sont conservées localement pour un décodage ultérieur. Les phases de sommeil, la SpO₂ et la récupération ne sont pas encore calculées. L’historique brut reste sur cet appareil.';

  @override
  String get btwopNoDevices =>
      'Aucun WHOOP trouvé. Active le mode appairage et réessaie.';

  @override
  String get sleepReference => 'REPÈRE DE SOMMEIL';

  @override
  String get sleepDeviceEstimate => 'ESTIMATION DE L’APPAREIL';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Comparaison automatique à partir de $nights nuits précédentes ; ce n’est pas un besoin personnel de sommeil mesuré.';
  }

  @override
  String get sleepReferenceDefault =>
      'Repère de 8 h tant que moins de 14 nuits sont enregistrées.';

  @override
  String get sleepReferenceCaution =>
      'Une nuit plus longue ne prouve pas une récupération complète après des nuits courtes répétées.';

  @override
  String get sleepOwnModel => 'Repère de sommeil Fjelia';

  @override
  String get sleepModelMissingTime =>
      'Le début du sommeil manque ; le repère historique est utilisé.';

  @override
  String get sleepModelSparse =>
      'Historique comparable insuffisant ; le repère est utilisé.';

  @override
  String get sleepModelIncomplete =>
      'L’historique veille/sommeil comporte des lacunes ; le repère historique est utilisé.';

  @override
  String get sleepModelAdjusted =>
      'Ajustement expérimental à partir de votre historique veille/sommeil.';

  @override
  String sleepModelTime(String time) {
    return 'Comparaison pour un sommeil débutant à $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Plage du modèle : $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Couverture veille/sommeil des 24 h précédentes : $percent %.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Nuits adaptées à l’étalonnage : $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'L’étalonnage personnel est incomplet ; le modèle utilise son état de référence.';

  @override
  String get sleepModelSourceChanged =>
      'Un changement de source a interrompu l’étalonnage personnel.';

  @override
  String get sleepModelLimited => 'L’estimation a atteint la limite du modèle.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short des $count nuits enregistrées ces 7 derniers jours étaient sous le repère.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Estimation de l’appareil : $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Archive de recherche des trames BLE Hilo et des résultats de pression artérielle et de fréquence cardiaque du fabricant. Un enregistrement peut couvrir plusieurs trames. Les résultats restent sans attribution jusqu’à leur association explicite. Le calcul local de la pression artérielle n’est pas encore disponible.';

  @override
  String get hiloArchiveExportJson => 'Exporter l’archive complète (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'Exporter le tableau HEX / pression / pouls (Markdown)';

  @override
  String get hiloArchiveImportJson =>
      'Importer une archive ou des annotations (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'Cette base de recherche distincte n’est incluse ni dans la sauvegarde habituelle ni dans la synchronisation des appareils. Conservez l’export JSON complet comme sauvegarde. Les erreurs de stockage sont affichées ici ; la synchronisation Hilo continue sans changement.';

  @override
  String get chestStrapReminderTitle => 'Mets ta ceinture cardiaque';

  @override
  String get chestStrapReminderBody =>
      'Le programme du jour comprend une séance DFA α1. Porte ta ceinture pour enregistrer les intervalles RR ; les capteurs optiques au poignet ne fournissent pas les données nécessaires.';

  @override
  String get hiloCalibrationTitle => 'Mesure de tension (hors ligne)';

  @override
  String get hiloMeasureNowTitle => 'Mesurer la tension';

  @override
  String get hiloMeasureNowSubtitle =>
      'Choisis le brassard et les wearables ; trois manches à une minute d\'intervalle, reste sur ce téléphone';

  @override
  String get hiloMeasureReady => 'Prêt à mesurer.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Mesure $round sur $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Prochaine mesure dans $seconds s. Reste immobile, bras détendu.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Moyenne $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo est occupé, sans doute en synchronisation. Nouvel essai dans $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Appareils';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Brassard';

  @override
  String get hiloDeviceNotPaired => 'Non associé';

  @override
  String get hiloDevicesRole =>
      'Le pod enregistre l’onde de pouls, le brassard mesure la pression. Ensemble, ils fixent le niveau de l’estimation hors ligne.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod et brassard ensemble, conservé sur ce téléphone';

  @override
  String get hiloCalibrationRequired =>
      'Associe d’abord le pod et le brassard dans Connexions.';

  @override
  String get hiloCalibrationReady => 'Prêt pour l’étalonnage';

  @override
  String get hiloCalibrationPreparing => 'Connexion du pod et du brassard…';

  @override
  String get hiloCalibrationQuality => 'Vérification du signal du pod…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Prochaine mesure dans $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Mesure $round sur 3';
  }

  @override
  String get hiloCalibrationUploading => 'Envoi des mesures associées à Hilo…';

  @override
  String get hiloCalibrationSuccess => 'Hilo a accepté l’étalonnage.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo demande une étape supplémentaire. Ouvre l’app Hilo pour les instructions.';

  @override
  String get hiloCalibrationStopped => 'Mesure arrêtée.';

  @override
  String get hiloCalibrationUnavailable =>
      'L’étalonnage n’est pas disponible dans cette version.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'Le brassard a renvoyé un format de mesure non pris en charge. Utilise l’app Hilo pour l’étalonnage.';

  @override
  String get hiloCalibrationBusy =>
      'Une opération Hilo est déjà en cours. Attends qu’elle se termine.';

  @override
  String get hiloCalibrationSignal =>
      'Mouvement ou signal faible détecté. Vérifie le positionnement, reste immobile et réessaie.';

  @override
  String get hiloCalibrationError =>
      'La mesure a échoué. Vérifie Bluetooth et les appareils, puis réessaie.';

  @override
  String get hiloResearchTitle => 'Mesure de tension sur 24 h (hors ligne)';

  @override
  String hiloResearchCount(int count) {
    return 'Enregistrées sur ce téléphone : $count';
  }

  @override
  String get hiloResearchMeasure => 'Mesurer maintenant';

  @override
  String get hiloResearchSaved => 'Enregistrée sur ce téléphone.';

  @override
  String get hiloResearchSeries =>
      'Automatique : une mesure toutes les heures pendant 24 heures. Elle continue écran verrouillé ou dans une autre app : pendant ce temps, Fjelia garde ouverte une session de localisation approximative (indicateur bleu ; aucune position n’est utilisée). Garde le téléphone près du pod et du brassard, idéalement en charge.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Mesure toutes les heures jusqu’à $time';
  }

  @override
  String get hiloResearchSeriesStart => 'Démarrer l’étalonnage 24 h';

  @override
  String get hiloResearchSeriesStop => 'Arrêter la mesure';

  @override
  String hiloResearchNext(String time) {
    return 'Prochaine mesure : $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done paires valides, $blocks sur 8 blocs de trois heures couverts';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod et brassard toutes les heures pendant 24 heures, conservé sur ce téléphone';

  @override
  String hiloAutoNextIn(String time) {
    return 'Prochaine mesure dans $time';
  }

  @override
  String get hiloAutoOff => 'Pas en cours. Lance-la ci-dessous.';

  @override
  String hiloStepRecording(int seconds) {
    return 'Le pod enregistre ton pouls : encore $seconds s. Reste immobile.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'La mesure $round sur 3 commence dans $seconds s. Reste assis, bras détendu.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'La mesure commence dans $seconds s. Reste assis, bras détendu.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'Le brassard se gonfle pendant que le pod mesure : encore environ $seconds s. Ne bouge pas et ne parle pas.';
  }

  @override
  String get hiloStepFinishing => 'Presque fini : le brassard se dégonfle…';

  @override
  String get bluetoothDevicesTitle => 'Appareils Bluetooth';

  @override
  String get bpCuffLegend => 'Mesure au brassard';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesures',
      one: '$count mesure',
    );
    return 'Brassard $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'Sur l’appareil';

  @override
  String get briefingSourceRules => 'Règles de Fjelia';

  @override
  String get sleepStagesNotMeasured =>
      'Cet appareil enregistre quand tu dors, pas tes phases de sommeil.';

  @override
  String get hrvByDeviceTitle => 'VFC du sommeil par appareil';

  @override
  String get hrvByDeviceNote =>
      'Chaque appareil mesure la VFC à sa manière : chaque ligne n\'est comparée qu\'à elle-même. La valeur du bracelet est estimée à partir du pouls au poignet.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '1 nuit',
    );
    return '$_temp0';
  }

  @override
  String get bpOfflineLegend => 'Estimation hors ligne';

  @override
  String bpOfflineAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrements',
      one: '$count enregistrement',
    );
    return 'Hors ligne $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get bpHiloReferenceLegend => 'Hilo (référence)';

  @override
  String bpHiloReferenceAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesures',
      one: '$count mesure',
    );
    return 'Hilo $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get recCameraSpeed => 'Vitesse par la caméra de l’iPhone';

  @override
  String get recCameraSpeedHelp =>
      'Expérimental : le téléphone sur la console, la caméra vers le tapis. Touchez pour choisir où mesurer.';

  @override
  String get recCameraMeasuring => 'La caméra mesure';

  @override
  String get recCameraFinding => 'Caméra : recherche du tapis';

  @override
  String get recCameraLost => 'Caméra : tapis hors de vue';

  @override
  String get offlineBpCalibrationTitle => 'Étalonnage hors ligne';

  @override
  String get offlineBpCalibrate => 'Étalonner';

  @override
  String get offlineBpCheckPushTitle => 'Contrôle de la tension';

  @override
  String get offlineBpCheckPushBody =>
      'Mesure une fois avec le brassard et le pod pour contrôler l’étalonnage hors ligne.';

  @override
  String get offlineBpCalibratePushTitle => 'Étalonnage hors ligne expiré';

  @override
  String get offlineBpCalibratePushBody =>
      'Trois mesures avec le brassard et le pod, ou une mesure sur 24 h, l’étalonnent à nouveau.';

  @override
  String get bpNotWornLegend => 'Non porté';

  @override
  String get bpNoPulseLegend => 'Porté, pouls non lu';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % plus basse la nuit';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'La dernière fois ($date) : $result';
  }

  @override
  String get strengthRestOverTitle => 'Repos terminé';

  @override
  String strengthRestOverBody(String next) {
    return 'Ensuite : $next';
  }

  @override
  String get strengthRestNotify => 'Me prévenir à la fin du repos';

  @override
  String strengthRestTarget(String time) {
    return 'Objectif $time';
  }

  @override
  String get strengthRestLess => '15 s de moins';

  @override
  String get strengthRestMore => '15 s de plus';

  @override
  String strengthRecordNew(String records) {
    return 'Nouveau record personnel : $records';
  }

  @override
  String get strengthRecordHeaviest => 'charge la plus lourde';

  @override
  String get strengthRecordOneRm => 'meilleur 1RM estimé';

  @override
  String get strengthRecordVolume => 'meilleur volume de série';

  @override
  String strengthRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records personnels',
      one: '1 record personnel',
    );
    return '$_temp0';
  }

  @override
  String get zwiftExport => 'Exporter pour Zwift, Incyclist, MyWhoosh (.zwo)';

  @override
  String get zwiftExportNote =>
      'Un fichier à importer dans l’app du home trainer ; puissance en part de ta FTP.';

  @override
  String get ecgZoomIn => 'Zoom avant';

  @override
  String get ecgZoomOut => 'Zoom arrière';

  @override
  String get courseWeatherTitle => 'Météo le long du parcours';

  @override
  String get courseWeatherNone =>
      'Pas encore de prévision pour le jour de course : elle arrive environ deux semaines avant.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'vent de face $kmh km/h';
  }

  @override
  String courseWeatherTailwind(int kmh) {
    return 'vent arrière $kmh km/h';
  }

  @override
  String courseWeatherCrosswind(int kmh) {
    return 'vent de travers $kmh km/h';
  }

  @override
  String get courseWeatherDark => 'nuit';

  @override
  String get bpNow => 'maintenant';

  @override
  String get bpTileRange => 'Plage';

  @override
  String get bpTileNight => 'Nuit';

  @override
  String get bpSourceOffline => 'hors ligne';

  @override
  String bpPulse(int bpm) {
    return 'pouls $bpm';
  }

  @override
  String get garminPushActive => 'Notifications d’activité actives';

  @override
  String garminPushLastActivity(String when) {
    return 'dernière activité reçue $when';
  }

  @override
  String get garminPushSettingUp => 'Notifications d’activité : configuration…';

  @override
  String get garminPushWaiting =>
      'Notifications d’activité : en attente de la prochaine synchronisation Garmin';

  @override
  String get garminPushNeedsPro =>
      'Les notifications d’activité nécessitent FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Notifications d’activité : refusé par le serveur ($code), nouvel essai';
  }

  @override
  String get garminPushNoLogin =>
      'Notifications d’activité : connexion Garmin manquante, reconnecte-toi à Garmin';

  @override
  String get garminPushOtherAccount =>
      'Notifications d’activité : autre compte Garmin, nouvelle configuration';

  @override
  String get garminPushUnsupported =>
      'Notifications d’activité : indisponibles dans cette version';

  @override
  String get livePublish => 'Publier l\'activité en direct';

  @override
  String get livePublishHelp =>
      'Désactivé : rien n\'est envoyé. Activé : on vous suit sur une carte sur races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Votre position et votre trace partent tous les 300 m, au moins toutes les 5 minutes, immédiatement au départ, à la pause et à l\'arrivée. Sans connexion, elles attendent sur le téléphone. La fréquence cardiaque et les autres données de santé ne sont jamais envoyées.';

  @override
  String get liveTitle => 'Activité en direct';

  @override
  String get liveRaceToday => 'Course du jour';

  @override
  String get liveWithRoute => 'avec parcours';

  @override
  String get liveOwnActivity => 'Activité personnelle';

  @override
  String get liveName => 'Nom de l\'activité';

  @override
  String get liveDescription => 'Description (facultatif)';

  @override
  String get livePlannedKm => 'Distance prévue en km (facultatif)';

  @override
  String get liveExpectedFinish => 'Arrivée prévue (facultatif)';

  @override
  String get liveAddGpx => 'Ajouter un parcours GPX (facultatif)';

  @override
  String liveGpxAdded(String km) {
    return 'Parcours : $km km';
  }

  @override
  String get liveGpxUnreadable => 'Ce fichier ne contient pas de parcours.';

  @override
  String get liveVisibility => 'Qui peut la voir';

  @override
  String get liveVisibilityPublic => 'Public';

  @override
  String get liveVisibilityUnlisted => 'Lien seulement';

  @override
  String get liveVisibilityPrivate => 'Privé';

  @override
  String get liveVisibilityPublicHelp =>
      'Par son lien, sur les pages de course et dans la liste des courses en direct';

  @override
  String get liveVisibilityUnlistedHelp =>
      'Seulement les personnes qui ont le lien';

  @override
  String get liveVisibilityPrivateHelp =>
      'Seulement vous ; le lien n\'affiche rien';

  @override
  String get liveStart => 'Publier';

  @override
  String get liveConsentTitle => 'Publier votre position ?';

  @override
  String get liveConsentBody =>
      'Pendant l\'enregistrement, Fjelia envoie votre position et votre trace à races.fjelia.com, avec votre nom affiché et votre photo. La fréquence cardiaque et les autres données de santé ne sont jamais envoyées. Vous décidez qui peut la voir et vous pouvez l\'arrêter, la masquer ou la supprimer à tout moment. Aucun compte n\'est nécessaire.';

  @override
  String get liveConsentAgree => 'J\'accepte';

  @override
  String get liveDisplayName => 'Nom affiché';

  @override
  String get liveStatusWaiting => 'Démarre avec l\'enregistrement';

  @override
  String get liveStatusSending => 'Envoi…';

  @override
  String liveStatusSynced(String time) {
    return 'Envoyé à $time';
  }

  @override
  String liveNextSync(String time) {
    return 'prochain vers $time';
  }

  @override
  String get liveStatusOffline =>
      'Pas de connexion. Conservé sur le téléphone et envoyé plus tard.';

  @override
  String liveStatusFailed(String error) {
    return 'Non envoyé : $error';
  }

  @override
  String get liveShare => 'Partager le lien';

  @override
  String get liveStop => 'Arrêter la publication';

  @override
  String get liveStopConfirm =>
      'La page disparaît immédiatement pour tout le monde. Votre enregistrement continue.';

  @override
  String get liveProfileTitle => 'Profil de suivi en direct';

  @override
  String get liveAvatarChoose => 'Choisir une photo';

  @override
  String get liveAvatarRemove => 'Supprimer la photo';

  @override
  String get liveAvatarHelp =>
      'Sans photo, vos initiales sont affichées. Les photos sont réduites et perdent leurs données de position et d\'appareil.';

  @override
  String get liveTrackColor => 'Couleur de la trace';

  @override
  String get liveColorAuto => 'Automatique';

  @override
  String get liveDefaults => 'Par défaut';

  @override
  String get liveDefaultOn => 'Publier par défaut';

  @override
  String get liveDefaultOnHelp =>
      'L\'interrupteur est activé quand vous démarrez un enregistrement en extérieur.';

  @override
  String get liveDefaultVisibility => 'Visibilité';

  @override
  String get livePrivacy => 'Confidentialité';

  @override
  String get liveHideEnds => 'Masquer le départ et l\'arrivée';

  @override
  String get liveHideEndsOff => 'Affichés';

  @override
  String liveMetres(int m) {
    return '$m m';
  }

  @override
  String get liveRetention => 'Conserver les activités';

  @override
  String liveRetainDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Jusqu\'à ce que je les supprime';

  @override
  String get liveZones => 'Zones de confidentialité';

  @override
  String get liveZonesHelp =>
      'Rien à l\'intérieur d\'une zone n\'est jamais envoyé.';

  @override
  String get liveZoneAddHere => 'Ajouter une zone autour de ma position';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m autour de $place';
  }

  @override
  String get liveNoLocation => 'Votre position n\'est pas disponible.';

  @override
  String get liveOpenList => 'Ouvrir les courses en direct';

  @override
  String get liveDeleteAll => 'Supprimer toutes les données en direct';

  @override
  String get liveDeleteAllConfirm =>
      'Supprimer de races.fjelia.com votre profil en direct, votre photo et toutes les activités et traces publiées ?';

  @override
  String get liveDeleted => 'Supprimé';

  @override
  String get liveProfileNote =>
      'Aucun compte Fjelia n\'est nécessaire. Le profil sur races.fjelia.com est créé à votre première publication ; seul ce téléphone peut le modifier ou le supprimer.';

  @override
  String get proBenefitLive =>
      'Suivi en direct : on suit votre course sur une carte';

  @override
  String get liveProTeaser =>
      'Avec FjeliaPro, on suit votre course ou votre sortie en direct sur une carte sur races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Effacer l’historique du bracelet';

  @override
  String get btwopClearStrapHint =>
      'Pour un bracelet d’occasion : Fjelia lit une fois l’historique enregistré et le confirme sans rien conserver, le bracelet l’efface alors. Garde le bracelet à proximité jusqu’à la fin.';

  @override
  String get btwopClearStrapConfirm =>
      'Effacer l’historique du bracelet ? Il ne pourra pas être restauré.';

  @override
  String get btwopClearOnPair =>
      'Ignorer l’historique antérieur du bracelet lors de l’appairage';

  @override
  String btwopClearComplete(int frames) {
    return 'Historique du bracelet effacé ; $frames paquets de données ignorés.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'Effacement de l’historique du bracelet ; rien n’est enregistré. Paquets de données ignorés : $frames.';
  }

  @override
  String get btwopDeleteOlder =>
      'Supprimer les anciennes données du bracelet sur ce téléphone…';

  @override
  String get btwopDeleteOlderHint =>
      'Pour les données apportées par un bracelet d’occasion : supprime sa fréquence cardiaque antérieure à ce moment de tes graphiques, ainsi que son historique brut sur ce téléphone. Les données des autres appareils restent.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return 'Supprimer les données du bracelet antérieures au $time ?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Supprimées : $count valeurs de fréquence cardiaque.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (recherche)';

  @override
  String get bpBtwopUncheckedShow => 'Afficher l\'estimation non vérifiée';

  @override
  String get bpBtwopUncheckedNote =>
      'Recherche uniquement : non enregistrée, absente du résumé et du statut, non envoyée au Mac.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (non vérifié)';

  @override
  String get rhrByDeviceTitle =>
      'Fréquence cardiaque de repos du sommeil par appareil';

  @override
  String get rhrByDeviceNote =>
      'Chaque appareil mesure la fréquence cardiaque de repos à sa manière, chaque courbe n’est donc comparée qu’à elle-même.';

  @override
  String get noRhrReadingsInThis =>
      'Aucune fréquence cardiaque de repos sur cette période';

  @override
  String get btwopWhoopWarnTitle =>
      'Utilisateurs WHOOP : ne te reconnecte pas à l\'app WHOOP';

  @override
  String get btwopWhoopWarnBody =>
      'Si tu utilises OpenStrap ou une autre app open source, ou que tu pourrais en utiliser une plus tard, ne reconnecte pas ton bracelet à l\'app officielle WHOOP. Elle peut installer des mises à jour du firmware automatiquement. Désinstalle ou désactive l\'app WHOOP pour qu\'elle ne mette pas à jour ton bracelet.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Des rapports sur le firmware WHOOP 5.0 / MG 50.43.1.0 et 50.43.2.0 décrivent un accès aux données bloqué. Le Bluetooth peut toujours se connecter. OpenStrap ne peut pas émettre le jeton d\'adhésion signé par WHOOP qui déverrouille les bracelets concernés. Une solution est en cours, mais il n\'y en a pas encore.';

  @override
  String get otherCuffMeasureNow => 'Mesure maintenant avec ton brassard';

  @override
  String get otherCuffEnter => 'Saisis la valeur du brassard';

  @override
  String get otherCuffSave => 'Enregistrer la valeur';

  @override
  String get otherCuffOptical => 'Données optiques (consomme la batterie)';

  @override
  String get bpMeasureCuff => 'Brassard';

  @override
  String get bpMeasureCuffHilo => 'Brassard Hilo';

  @override
  String get bpMeasureCuffOther => 'Autre (saisir la valeur)';

  @override
  String get bpMeasureAlong => 'Mesurent en même temps';

  @override
  String get bpMeasureCuffNone => 'Aucun';

  @override
  String bpMeasureWith(String device) {
    return 'Mesure maintenant avec $device';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Récupérer la valeur de $device';
  }

  @override
  String get bpMeasureFetchNone =>
      'Pas encore de nouvelle valeur sur l\'appareil. Mesure, puis réessaie.';

  @override
  String get bpBtwopTitle => 'Calibrage WHOOP';

  @override
  String get bpBtwopWaiting => 'En attente des données du bracelet…';

  @override
  String get bpBtwopDone =>
      'Calibré et vérifié : la tension du bracelet est affichée.';

  @override
  String get bpBtwopFlat =>
      'Calibré, mais l\'estimation ne varie pas encore. Des mesures d\'autres jours aident.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Encore $count mesures avec brassard et bande, chacune un jour différent',
      one: 'Encore 1 mesure avec brassard et bande, un jour pas encore mesuré',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Paires Hilo : $have sur $need. Elles viennent d\'elles-mêmes quand le pod et le bracelet mesurent en même temps.';
  }

  @override
  String get bpBtwop247 => 'WHOOP jour et nuit';

  @override
  String get bpBtwop247Hint =>
      'Toutes les 30 min le jour, toutes les 60 min la nuit, 2 min à chaque fois ; un pod Hilo couplé mesure en même temps.';

  @override
  String bpBtwop247Next(String time) {
    return 'Activé : prochaine fenêtre à $time';
  }

  @override
  String get bpBtwopPreparing => 'Activation des données optiques du bracelet…';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'En moyenne $estimate mmHg d\'écart sur $count vérifications ; la moyenne du brassard seule : $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Vérifiée, mais pas encore plus proche du brassard que sa moyenne seule ; elle n\'est donc pas affichée. D\'autres mesures aident.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get hrPickerNoSignal => 'Pas de pouls';

  @override
  String get hrPickerEcgNote =>
      'L\'ECG nécessite le H10 : un autre appareil désactive l\'ECG.';

  @override
  String get backupMediaTitle => 'Inclure les photos et vidéos ?';

  @override
  String backupMediaMessage(String size) {
    return 'Tes photos et vidéos occupent $size. Sans elles, la sauvegarde est bien plus petite. Restaurée sur ce téléphone, elles restent ; sur un nouveau téléphone, elles manquent.';
  }

  @override
  String get backupWithMedia => 'Avec photos et vidéos';

  @override
  String get backupWithoutMedia => 'Sans photos ni vidéos';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years ans de moins que ton âge';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years ans de plus que ton âge';
  }

  @override
  String get bioAgeSameAsAge => 'Comme ton âge';

  @override
  String bioAgeRange(String low, String high) {
    return 'Fourchette $low–$high ans';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change ans en 4 semaines';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Âge de forme selon la VO₂max : $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return '$years ans de moins';
  }

  @override
  String bioAgeOlderShort(String years) {
    return '$years ans de plus';
  }

  @override
  String get calendarAge => 'Âge civil';

  @override
  String get ageYearsUnit => 'ans';

  @override
  String proposalMoveLine(String title, String day) {
    return '$title → $day';
  }

  @override
  String proposalSwapInLine(String title) {
    return 'Aujourd’hui à la place : $title';
  }

  @override
  String get revisionMoved => 'Déplacé';

  @override
  String get bpCuffShort => 'Brassard';

  @override
  String loadWeekN(String week) {
    return 'Semaine $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Semaine $week, jour $day sur 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where : aucune activité enregistrée pour l’instant.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where : $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount pour l’instant';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where : $amount, à peu près comme les mêmes jours la semaine dernière.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where : $amount, à peu près comme la semaine précédente.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where : $amount, $percent de plus que les mêmes jours la semaine dernière.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where : $amount, $percent de plus que la semaine précédente.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where : $amount, $percent de moins que les mêmes jours la semaine dernière.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where : $amount, $percent de moins que la semaine précédente.';
  }

  @override
  String get loadPoints => 'pts';

  @override
  String loadRemainingToMax(String amount) {
    return '$amount avant le maximum recommandé';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount au-dessus du maximum recommandé';
  }

  @override
  String get loadLimitLegend => 'limite de 10 %';

  @override
  String get loadThisWeekSoFar => 'cette semaine (jusqu’ici)';

  @override
  String get loadSelectedWeek => 'semaine choisie';

  @override
  String get loadSoFarParen => '(jusqu’ici)';

  @override
  String get a11yRising => 'en hausse';

  @override
  String get a11yFalling => 'en baisse';

  @override
  String get a11ySteady => 'stable';

  @override
  String get a11yOpenDetails => 'Ouvre les détails';

  @override
  String get briefingLocal => 'Local';

  @override
  String get briefingLocalHint =>
      'Sur cet appareil : rien ne quitte le téléphone, aucun jeton.';

  @override
  String get briefingCloud => 'Cloud';

  @override
  String get briefingCloudHint =>
      'Fjelia AI le rédige (le modèle Pro avec FjeliaPro). Forme, plan et résumé santé lui sont envoyés ; s’il ne répond pas, l’appareil le rédige.';

  @override
  String get workoutsToWatch => 'Séances vers la montre';

  @override
  String get workoutAutoSend => 'Envoyer le plan automatiquement';

  @override
  String workoutAutoSendHint(String names) {
    return 'Les séances nouvelles et synchronisées partent seules vers $names. Désactivé : tu envoies une séance quand tu veux ; celle déjà sur la montre reste mise à jour si elle change.';
  }

  @override
  String get workoutSendWeek => 'Envoyer les 7 prochains jours';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances envoyées',
      one: '1 séance envoyée',
      zero: 'Rien de nouveau à envoyer',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'La température cutanée, la fréquence cardiaque au repos et la fréquence respiratoire ont augmenté ensemble.';

  @override
  String get blOne => 'Une valeur est en dehors de ta plage habituelle.';

  @override
  String get blOneClearly =>
      'Une valeur est nettement en dehors de ta plage habituelle.';

  @override
  String get blTwo => 'Deux valeurs sont en dehors de ta plage habituelle.';

  @override
  String get blTwoClearly =>
      'Deux valeurs sont nettement en dehors de ta plage habituelle.';

  @override
  String get blCombination =>
      'Deux valeurs s\'écartent légèrement en même temps.';

  @override
  String get blTrend =>
      'Une valeur s\'éloigne de ta plage habituelle depuis une semaine.';

  @override
  String get blTrendTwo =>
      'Deux valeurs s\'éloignent de ta plage habituelle depuis une semaine.';

  @override
  String get blMissed => 'La séance prévue aujourd\'hui n\'a pas eu lieu.';

  @override
  String get blHarder => 'Aujourd\'hui a été nettement plus dur que prévu.';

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
    return '$marker $value $unit (habituellement $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker moyenne sur 7 jours $value $unit (habituellement $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Prévu : $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Fait : $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'Aujourd\'hui : $sessions';
  }

  @override
  String get blTodayRest => 'Aujourd\'hui : jour de repos prévu';

  @override
  String get blTodayNothing => 'Aujourd\'hui : plus rien de prévu';

  @override
  String blTodayAway(String kind) {
    return 'Aujourd\'hui : $kind, pas d\'entraînement';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'Aujourd\'hui : $done au lieu de $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'Aujourd\'hui : $sessions fait';
  }

  @override
  String blTomorrow(String sessions) {
    return 'Demain : $sessions';
  }

  @override
  String get blTomorrowRest => 'Demain : jour de repos';

  @override
  String get blTomorrowNothing => 'Demain : rien de prévu';

  @override
  String blTomorrowAway(String kind) {
    return 'Demain : $kind, pas d\'entraînement';
  }

  @override
  String get blHrv => 'VFC';

  @override
  String get blRhr => 'Fréquence cardiaque au repos';

  @override
  String get blSleep => 'Sommeil';

  @override
  String get blResp => 'Fréquence respiratoire';

  @override
  String get blSkinTemp => 'Température cutanée';

  @override
  String get blSpo2 => 'Oxygène sanguin';

  @override
  String get blStress => 'Stress d\'hier';

  @override
  String get blSystolic => 'Tension artérielle';

  @override
  String get blTipIllness =>
      'Repose-toi bien, bois suffisamment et surveille un mal de gorge ou de la fièvre.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Couche-toi environ $minutes min plus tôt ce soir.';
  }

  @override
  String get blTipRefuel =>
      'Mange des glucides et des protéines dans les prochaines heures.';

  @override
  String get blTipNoCatchUp => 'Inutile de rattraper la séance.';

  @override
  String get blTipSleepRoutine => 'Couche-toi à ton heure habituelle.';

  @override
  String get blTipListenToBody =>
      'Sois attentif à ce que tu ressens aujourd\'hui.';

  @override
  String get blTipCalmDay =>
      'Prévois des pauses aujourd\'hui, mange et bois suffisamment.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/h en moyenne';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace en moyenne';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace en moyenne, $flat sur le plat';
  }

  @override
  String txExample(String value) {
    return 'p. ex. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'p. ex. $value (facultatif)';
  }

  @override
  String get txGoalATime => 'Un temps';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return '$activities activités · $sessions séances prévues · $workouts entraînements programmés';
  }

  @override
  String get txSingleSession => '1 — Une séance';

  @override
  String get txDoubleDay => '2 — Double journée possible';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Tes 12 dernières semaines : $average h en moyenne, semaine la plus chargée $peak h.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours h, c\'est bien au-dessus ; le plan part de ce que tu fais et restera en dessous.';
  }

  @override
  String get txGenerating => 'Création des séances…';

  @override
  String get txRebuildSchedule =>
      'Remplacer les séances à venir et les reconstruire selon ton planning actuel ?';

  @override
  String txRebuildGoal(String goal) {
    return 'Remplacer les séances à venir et les reconstruire en vue de $goal selon ton planning actuel ?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return 'Remplacer les séances à venir et les reconstruire en vue de $goal et de tes autres objectifs ($count) selon ton planning actuel ?';
  }

  @override
  String get txRecoveryEasy => 'Récupération / Facile';

  @override
  String get txDeleteChatQ => 'Supprimer la discussion ?';

  @override
  String get txDeleteChatBody =>
      'Cette discussion et ses messages seront supprimés uniquement sur cet appareil.';

  @override
  String get txDeleteChat => 'Supprimer la discussion';

  @override
  String get txArchiveChat => 'Archiver la discussion';

  @override
  String get txRestoreChat => 'Restaurer la discussion';

  @override
  String get txArchive => 'Archives';

  @override
  String txGoalFaster(String percent) {
    return 'objectif $percent % plus rapide';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day est réservé à $event. Choisis un autre jour.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day est un jour de repos dans ton plan.';
  }

  @override
  String txDayHas(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances',
      one: '1 séance',
    );
    return '$day compte déjà $_temp0.';
  }

  @override
  String get txStepOnScale =>
      'Monte sur ta balance RENPHO et restes-y jusqu\'à ce que la mesure s\'affiche.';

  @override
  String get txBpRange => 'Tension artérielle : minimum, maximum et moyenne';

  @override
  String get txDailyLoad => 'Charge du jour';

  @override
  String get txWeekHours => 'Heures cette semaine';

  @override
  String get txPrevWeekHours => 'Heures la semaine dernière';

  @override
  String get txWeekKm => 'Distance cette semaine (km)';

  @override
  String get txPrevWeekKm => 'Distance la semaine dernière (km)';

  @override
  String get txActiveRecovery => 'Récupération active';

  @override
  String txHistorySince(String date) {
    return 'Historique depuis le $date';
  }

  @override
  String get txBuildingBaseline => 'base en cours de constitution';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'Ma charge d\'entraînement cette semaine est de $current points$change, la semaine dernière elle était de $previous. $question, et quelles séances l\'ont causé ?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent % par rapport au même moment la semaine dernière';
  }

  @override
  String get tx5MinMax => '5 minutes à fond';

  @override
  String get tx5MinTitle => 'TEST MAX 5 MIN — ALLURE VO2MAX';

  @override
  String get txLowDrift =>
      'Une faible dérive indique que cet effort régulier est à ton seuil aérobie ou en dessous.';

  @override
  String get txLt2Pace => 'Allure LT2';

  @override
  String txDaysAvg(String days) {
    return 'moy. $days jours';
  }

  @override
  String txWholeNumber(String what) {
    return '$what : saisis un nombre entier.';
  }

  @override
  String get txRecent => 'Récent';

  @override
  String get txTrendAfterTwo =>
      'Une tendance apparaît après deux séances enregistrées avec cet exercice, ce matériel et ce type de charge.';

  @override
  String txSetsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries terminées',
      one: '1 série terminée',
    );
    return '$_temp0';
  }

  @override
  String txTopLoad(String load) {
    return 'max. $load';
  }

  @override
  String txWarmups(String count) {
    return '$count d\'échauffement';
  }

  @override
  String get txDetailsUnaffected =>
      'Les détails de la séance ci-dessus ne sont pas affectés.';

  @override
  String get txActivityUnaffected =>
      'L\'activité elle-même n\'est pas affectée.';

  @override
  String txReps(String reps) {
    return '$reps rép.';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps rép. connues ($count séries inconnues)';
  }

  @override
  String txTimedWork(String time) {
    return '$time de travail chronométré';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Repos moyen $time ($count enregistrés)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Comparé à « $plan », choisi après la séance.';
  }

  @override
  String get txASavedWorkout => 'une séance enregistrée';

  @override
  String get txAdded => 'Ajouté';

  @override
  String txPlanSummary(String exercises, String sets) {
    return '$exercises exercices · $sets séries de travail';
  }

  @override
  String txSetsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries ne sont pas enregistrées',
      one: '1 série n\'est pas enregistrée',
    );
    return '$_temp0. Cela reste ainsi ; terminer ne les marque pas comme faites.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return '$done séries sur $total enregistrées';
  }

  @override
  String txTarget(String value) {
    return 'objectif $value';
  }

  @override
  String txPerSide(String reps) {
    return '$reps/côté';
  }

  @override
  String txEach(String load) {
    return '$load chacun';
  }

  @override
  String txBetweenExercises(String time) {
    return '$time entre les exercices';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time entre les tours';
  }

  @override
  String txRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tours',
      one: '1 tour',
    );
    return '$_temp0';
  }

  @override
  String txLastTime(String result) {
    return 'La dernière fois : $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'plus de $weeks semaines';
  }

  @override
  String get txSignInCoros =>
      'Connecte-toi avec ton compte Coros pour synchroniser la VFC nocturne, la FC au repos, la VO₂max et les phases de sommeil.';

  @override
  String get txPairHiloIntro =>
      'Connecte ton bracelet Hilo / Aktiia en Bluetooth pour récupérer les données brutes de tension directement depuis le capteur.';

  @override
  String get txPairH10Intro =>
      'Utilise ta ceinture Polar H10 pour mesurer la VFC avant et après l\'entraînement, en plus de la VFC nocturne.';

  @override
  String get txPairRenphoIntro =>
      'Connecte ta balance RENPHO en Bluetooth pour récupérer le poids et la composition corporelle directement depuis la balance.';

  @override
  String get txSignInGarmin =>
      'Connecte-toi avec ton compte Garmin Connect pour importer la VFC, le sommeil et les activités.';

  @override
  String get txGarminMfa =>
      'Garmin exige une authentification à deux facteurs. Le code se trouve dans l\'app Garmin Connect ou dans tes e-mails.';

  @override
  String get txSignInSuunto =>
      'Connecte-toi avec ton compte Suunto pour synchroniser le sommeil, la récupération, la VFC et les activités.';

  @override
  String get txSignInHealth =>
      'Connecte Apple Santé pour synchroniser automatiquement le sommeil, la fréquence cardiaque, la VFC, les pas et la SpO₂.';

  @override
  String get txSignInPolar =>
      'Connecte-toi avec ton compte Polar Flow pour synchroniser les phases de sommeil, la VFC nocturne, la FC au repos et les entraînements.';

  @override
  String get txSignInRenpho =>
      'Connecte-toi avec ton compte Renpho pour importer le poids et la composition corporelle.';

  @override
  String get txSignInHilo =>
      'Connecte-toi avec ton compte Hilo pour importer les mesures continues de tension artérielle.';

  @override
  String get txSleepStages => 'Phases de sommeil';

  @override
  String get txSleepStagesList => 'Profond, REM, léger, éveil';

  @override
  String get txDailySteps => 'Nombre de pas par jour';

  @override
  String get txSpo2Breathing => 'SpO₂ et respiration';

  @override
  String get txSpo2BreathingSub => 'Oxygène sanguin et fréquence respiratoire';

  @override
  String get txBodyTemp => 'Température corporelle';

  @override
  String get txSkinTempDelta => 'Écart nocturne de température cutanée';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · $humidity % d\'humidité · vent $wind km/h. $surface · dénivelé $ascent m · altitude $altitude m.';
  }

  @override
  String get txGCarbs => 'g de glucides';

  @override
  String get txMgSodium => 'mg de sodium';

  @override
  String get txMgCaffeine => 'mg de caféine';

  @override
  String get txGProtein => 'g de protéines';

  @override
  String get txAllPhases => 'Toutes les phases';

  @override
  String txSavedPlan(String rate) {
    return 'plan enregistré $rate g/h';
  }

  @override
  String get txEditLabelValues => 'saisir les valeurs de l\'étiquette';

  @override
  String get txGelCarbs => 'Glucides de ton gel, g / portion';

  @override
  String get txBottleSize => 'Taille de la gourde, ml';

  @override
  String get txDrinkCarbs =>
      'Glucides de la boisson, g / gourde pleine (0 pour l\'eau)';

  @override
  String get txSweatRate =>
      'Sueur mesurée, ml/h dans des conditions comparables';

  @override
  String get txSweatSodium => 'Sodium mesuré dans la sueur, mg/l';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes minutes après la fin de la séance';
  }

  @override
  String get txHideDetails => 'Masquer les détails';

  @override
  String get txDetails => 'Détails';

  @override
  String txAssociation(String how) {
    return 'Association : $how';
  }

  @override
  String get txAssocAuto => 'trouvée automatiquement';

  @override
  String get txAssocByYou => 'définie par toi';

  @override
  String get txAssocOneSide => 'une seule mesure';

  @override
  String get txAssocUnclear => 'incertaine (séances qui se chevauchent)';

  @override
  String get txAssocNone => 'aucune';

  @override
  String get txNotAssigned => 'non associée';

  @override
  String txTimeAfter(String time) {
    return '+$time après';
  }

  @override
  String get txFromPlanSession => 'de ta séance prévue';

  @override
  String get tx14Days => '14 JOURS';

  @override
  String txReadingsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesures ajoutées',
      one: '1 mesure ajoutée',
    );
    return '$_temp0';
  }

  @override
  String txWrittenToHealth(String count) {
    return '$count envoyées à Apple Santé';
  }

  @override
  String txReadingsRange(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesures',
      one: '1 mesure',
    );
    return '$_temp0, du $from au $to';
  }

  @override
  String txNewStored(String added, String stored) {
    return '$added nouvelles, $stored déjà enregistrées';
  }

  @override
  String txSkippedImplausible(String count) {
    return '$count ignorées (invraisemblables)';
  }

  @override
  String get txWeekView => 'Vue semaine';

  @override
  String get txListView => 'Vue liste';

  @override
  String txSamples(String count) {
    return '$count échantillons';
  }

  @override
  String get recAutoLap => 'Tours automatiques';

  @override
  String recAutoLapHelp(String km) {
    return 'Un nouveau tour tous les $km km. Touche pour modifier.';
  }

  @override
  String get recAutoLapOff => 'Un nouveau tour après une distance fixe.';

  @override
  String get recSpoken => 'Annonces vocales';

  @override
  String get recSpokenRun =>
      'Temps, allure et fréquence cardiaque à chaque kilomètre, même téléphone verrouillé.';

  @override
  String get recSpokenRide =>
      'Temps, vitesse et fréquence cardiaque tous les 5 km, même téléphone verrouillé.';

  @override
  String sayKilometres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kilomètres',
      one: '1 kilomètre',
    );
    return '$_temp0';
  }

  @override
  String sayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '1 heure',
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
      other: '$count secondes',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String sayTime(String time) {
    return 'Temps : $time';
  }

  @override
  String sayLastKilometre(String time) {
    return 'Dernier kilomètre : $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return '$km derniers kilomètres : $speed kilomètres par heure';
  }

  @override
  String sayHeartRate(String bpm) {
    return 'Fréquence cardiaque : $bpm';
  }

  @override
  String sayMetres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mètres',
      one: '1 mètre',
    );
    return '$_temp0';
  }

  @override
  String sayHeartRateRange(String low, String high) {
    return 'Fréquence cardiaque de $low à $high';
  }

  @override
  String sayWattRange(String low, String high) {
    return '$low à $high watts';
  }

  @override
  String sayPaceRange(String low, String high) {
    return 'Allure de $low à $high';
  }

  @override
  String sayZone(String zone) {
    return 'Zone $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'Dans $seconds secondes : $step';
  }

  @override
  String get recSpokenPlan =>
      'Chaque étape avec son objectif, et chaque kilomètre.';

  @override
  String get recPlanWithout => 'Enregistrer sans le plan';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Exercice $exercise sur $total';
  }

  @override
  String gymGoal(String target) {
    return 'Objectif : $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Démarrer la série $set';
  }

  @override
  String gymSetDone(String set) {
    return 'Série $set terminée';
  }

  @override
  String gymWhatDone(String set) {
    return 'Série $set : qu\'as-tu fait ?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Passer la série $set';
  }

  @override
  String get gymClockWaits => 'Le chrono démarre avec ta première série';

  @override
  String get gymCorrectDuration => 'Corriger la durée';

  @override
  String gymCorrectDurationHint(String time) {
    return 'La séance s\'est terminée à $time. Cela ne change pas ; le début est décalé.';
  }

  @override
  String get gymMinutes => 'Minutes';

  @override
  String get gymMinutesRange => 'Saisis de 1 à 600 minutes.';

  @override
  String vo2maxWatch(String value) {
    return 'Montre $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia calcule cette valeur à partir de la fréquence cardiaque et de l’allure de $count courses régulières des quatre derniers mois. Plage probable : $low–$high. Fréquence cardiaque maximale utilisée : $hr bpm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia calcule cette valeur à partir de la fréquence cardiaque et de la puissance mesurée de $count sorties régulières des quatre derniers mois. Plage probable : $low–$high. Fréquence cardiaque maximale utilisée : $hr bpm.';
  }

  @override
  String get vo2maxFromWatch =>
      'Cette valeur vient de ta montre. Fjelia calcule la sienne dès qu’elle a cinq séances régulières avec fréquence cardiaque, et pour le vélo aussi avec capteur de puissance.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'D’après ton entraînement, $count séances',
      one: 'D’après ton entraînement, $count séance',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Probablement $low–$high bpm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'La fréquence cardiaque a dérivé de $drift % pendant cette course : elle était au-dessus de LT1. Le test demande une course avec moins de 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'Cette course était trop facile pour montrer LT1. D’après ton entraînement, il se situe à $low–$high bpm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'D’abord $devices au repos, puis le brassard : il comprime le bras et perturberait le signal.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP enregistre ton pouls : encore $seconds s. Reste immobile.';
  }

  @override
  String get bpMeasureCuffAfter =>
      'Le brassard vient ensuite. Ne le démarre pas encore.';

  @override
  String get bpMeasureCuffRunning =>
      'Le brassard mesure. Ne bouge pas, ne parle pas.';

  @override
  String get bpMeasureCuffFailed =>
      'Le brassard n’a donné aucune valeur. Allume-le, garde-le à proximité et réessaie.';

  @override
  String get bpMeasurePodConnecting => 'Connexion du pod…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms : pas de réponse à temps, la connexion était trop faible. Fjelia réessaiera à la prochaine synchronisation.';
  }
}
