// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get freeAi => 'Free AI';

  @override
  String get freeAiUsageTracking =>
      'Para que Free AI siga disponible de forma fiable para todo el mundo, enviamos un identificador aleatorio de instalación. Nos ayuda a detectar usos inusuales y bloquear solicitudes abusivas. El identificador no contiene tu nombre ni datos de tu cuenta.';

  @override
  String freeAiDescription(String host) {
    return 'IA gratuita en la nube para el chat y los resúmenes a través de $host. No necesitas una cuenta ni una clave API propias. Tras tu confirmación, los mensajes y un resumen de salud y entrenamiento se envían a este servicio.';
  }

  @override
  String get freeAiUnavailable =>
      'Free AI no está disponible en esta versión. Elige otro proveedor.';

  @override
  String shareBriefingContextWithName(String name) {
    return 'Se enviará un resumen de tus datos de salud y entrenamiento a $name. Este consentimiento único también se aplica a futuros proveedores de IA en la nube que elijas para los informes.';
  }

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get settings => 'Ajustes';

  @override
  String get profile => 'Perfil';

  @override
  String get training => 'Entrenamiento';

  @override
  String get weatherLocation => 'Tiempo y ubicación';

  @override
  String get display => 'Pantalla';

  @override
  String get connections => 'Conexiones';

  @override
  String get aiAndMore => 'IA y más';

  @override
  String get system => 'Sistema';

  @override
  String get runSetupAgain => 'Repetir la configuración';

  @override
  String get runSetupAgainSubtitle =>
      'Cuentas, objetivo de carrera y plan de entrenamiento';

  @override
  String get back => 'Atrás';

  @override
  String get close => 'Cerrar';

  @override
  String get dataExport => 'Exportar datos';

  @override
  String get dataExportSubtitle =>
      'Exportación CSV, copia de seguridad y restauración';

  @override
  String get developer => 'Desarrollador';

  @override
  String get developerSubtitle => 'Modo de depuración, diagnóstico';

  @override
  String get debug => 'Depuración';

  @override
  String get debugMode => 'Modo de depuración';

  @override
  String get debugModeSubtitle => 'Muestra la pestaña DEBUG';

  @override
  String get support => 'Soporte';

  @override
  String get reportBug => 'Informar de un error';

  @override
  String get aiCoach => 'FjeliaAI';

  @override
  String get enableAiCoach => 'Activar FjeliaAI';

  @override
  String get onDeviceAiOrCloud => 'IA en el dispositivo o proveedor en la nube';

  @override
  String get provider => 'Proveedor';

  @override
  String get model => 'Modelo';

  @override
  String get chatAndAiBriefingsUse =>
      'El chat y los resúmenes con IA usan Apple Intelligence en este dispositivo. No hace falta clave API. Si el modelo no está disponible, los resúmenes muestran un texto sin IA.';

  @override
  String get briefing => 'Resumen';

  @override
  String get useAppleIntelligenceForBriefings =>
      'Usar Apple Intelligence para los resúmenes';

  @override
  String get useOnDeviceAiFor =>
      'Usar la IA del dispositivo para los resúmenes y mantener el proveedor elegido para el chat.';

  @override
  String get healthDataSharing => 'Compartir datos de salud';

  @override
  String get askOncePerChatSession => 'Preguntar una vez por sesión de chat';

  @override
  String get otherwiseAskBeforeEveryCloud =>
      'Si no, preguntar antes de cada mensaje a la nube';

  @override
  String get reportABug => 'Informar de un error';

  @override
  String get weatherData => 'Datos meteorológicos';

  @override
  String get openSourceLibraries => 'Bibliotecas de código abierto';

  @override
  String get license => 'Licencia';

  @override
  String get licenses => 'Licencias';

  @override
  String get apiKey => 'Clave API';

  @override
  String get saveApiKey => 'Guardar clave API';

  @override
  String get feedbackBugReport => 'Comentarios e informe de error';

  @override
  String get reportSentThankYou => 'Informe enviado. ¡Gracias!';

  @override
  String get weReadEveryMessageIf =>
      'Leemos todos los mensajes. Si dejaste tu correo, es posible que recibas una respuesta.';

  @override
  String get done => 'Hecho';

  @override
  String get shareAnIdeaSuggestAn =>
      'Comparte una idea, sugiere una mejora o cuéntanos qué pasó y qué esperabas.';

  @override
  String get whatHappenedAndWhatDid => '¿Qué pasó y qué esperabas?';

  @override
  String get pleaseLeaveOutPasswordsApi =>
      'Por favor, no incluyas contraseñas, claves API ni datos de salud personales.';

  @override
  String get includeDiagnostics => 'Incluir diagnósticos';

  @override
  String get optionalLogsMayContainAccount =>
      'Opcional. Los registros pueden contener datos de la cuenta o de salud. Revísalos abajo antes de enviar.';

  @override
  String get diagnosticsPreview => 'VISTA PREVIA DE DIAGNÓSTICOS';

  @override
  String get sendingSharesYourEmailSubject =>
      'Al enviar se comparten tu correo, el asunto, el mensaje y los diagnósticos seleccionados con el soporte de Fjelia en www.fjelia.com.';

  @override
  String get copyReport => 'Copiar informe';

  @override
  String get shareReport => 'Compartir informe';

  @override
  String get appleHealth => 'Apple Salud';

  @override
  String get connectedServices => 'Servicios conectados';

  @override
  String get hiloBloodPressureBle => 'Hilo presión arterial (BLE)';

  @override
  String get writeHeartDataToApple => 'Escribir datos cardíacos en Apple Salud';

  @override
  String get writeWeightDataToApple => 'Escribir datos de peso en Apple Salud';

  @override
  String get renphoScaleBle => 'Báscula Renpho (BLE)';

  @override
  String get polarH10HrvStrapBle => 'Polar H10 (banda VFC, BLE)';

  @override
  String get dataSourcePriority => 'Prioridad de las fuentes de datos';

  @override
  String get whenMultipleSourcesProvideThe =>
      'Cuando varias fuentes aportan la misma métrica, gana la que está más arriba. Arrastra para reordenar.';

  @override
  String get resetToDefault => 'Restablecer valores predeterminados';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get healthPage => 'Página de salud';

  @override
  String get loadPage => 'Página de carga';

  @override
  String get healthMonitor => 'Monitor de salud';

  @override
  String get hrZones => 'Zonas de FC';

  @override
  String get t30MinTtAvailableSync =>
      'TT de 30 min disponible: sincroniza las zonas de FC';

  @override
  String lt2Lt2BpmAt(Object lt2, Object at) {
    return 'LT2 $lt2 bpm · $at';
  }

  @override
  String get syncLabel => 'SINCRONIZAR';

  @override
  String get autoadjust => 'AJUSTE AUTOMÁTICO';

  @override
  String zoneI(Object i) {
    return 'Zona $i';
  }

  @override
  String get hrZones2 => 'ZONAS DE FC';

  @override
  String ageRound(Object round) {
    return 'edad $round';
  }

  @override
  String get basics => 'Datos básicos';

  @override
  String get updateWaistMonthlyUsedFor =>
      'ⓘ Actualiza la cintura cada mes: se usa para estimar la grasa visceral.';

  @override
  String get alcohol => 'Alcohol';

  @override
  String get t1Drink033L =>
      '1 bebida ≈ 0,33 l de cerveza / 0,2 l de vino / 4 cl de licor';

  @override
  String get clinicalLabsOptional => 'Análisis clínicos (opcional)';

  @override
  String get glycemic => 'Glucemia';

  @override
  String get optimalForLongevity48 =>
      'Óptimo para la longevidad: 4,8–5,4 % · Prediabetes: 5,7–6,4 %';

  @override
  String get lipids => 'Lípidos';

  @override
  String get apobReplacesLdlWhenBoth =>
      'La ApoB sustituye al LDL cuando se introducen ambos.';

  @override
  String get inflammationKidney => 'Inflamación y riñón';

  @override
  String get changesAreSavedAutomatically =>
      'Los cambios se guardan automáticamente';

  @override
  String get optionalTotalClimbingForThis =>
      'Desnivel total opcional para esta carrera.';

  @override
  String get moreAboutThisEvent => 'Más información sobre este evento';

  @override
  String distanceOfDistancekmKm(Object distanceKm) {
    return '¿Distancia de $distanceKm km?';
  }

  @override
  String keepDistancekmKm(Object distanceKm) {
    return 'Mantener $distanceKm km';
  }

  @override
  String useLikelyKm(Object likely) {
    return 'Usar $likely km';
  }

  @override
  String get thisBackupContainsNoCalendar =>
      'Esta copia de seguridad no contiene actividades del calendario.';

  @override
  String get activities => 'Actividades';

  @override
  String get exportActivitiesCsv => 'Exportar actividades a CSV';

  @override
  String get backupRestore => 'Copia de seguridad y restauración';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get restoreFromBackup => 'Restaurar desde copia de seguridad';

  @override
  String get backupRestoredRestartTheApp =>
      'Copia restaurada. Reinicia la app para recargar todos los ajustes.';

  @override
  String get raceGoals => 'Objetivos de carrera';

  @override
  String get casualGoalTitle => 'Sin carrera';

  @override
  String get casualGoalHint =>
      '¿No tienes carrera? Fjelia planifica igualmente, según tu nivel. Sin entrenamiento previo, empieza con una sesión suave de 25 minutos.';

  @override
  String get casualFun => 'Diversión';

  @override
  String get casualFunHint =>
      'Sesiones suaves en tus deportes, por el gusto de moverte.';

  @override
  String get casualFitness => 'Forma física';

  @override
  String get casualFitnessHint =>
      'Progresa con calma, con una sesión exigente a la semana.';

  @override
  String get casualNone => 'Ninguno';

  @override
  String get casualGoalAfterRace =>
      'Se aplica cuando no hay ningún objetivo de carrera.';

  @override
  String get yourActivities => 'Tus actividades';

  @override
  String get usedByAiCoachAnd =>
      'Lo usan FjeliaAI y el plan de entrenamiento. Los deportes del plan se marcan con ✦.';

  @override
  String get calendarWeekStart => 'Inicio de semana del calendario';

  @override
  String get trainingSecGoals => 'Objetivos y deportes';

  @override
  String get trainingSecGoalsHint => 'Objetivos de carrera y tus deportes';

  @override
  String get trainingSecSchedule => 'Semana y horarios';

  @override
  String get trainingSecScheduleHint =>
      'Inicio de semana, días de descanso y fuerza, horarios, horas';

  @override
  String get trainingSecDetails => 'Fuerza y nutrición';

  @override
  String get trainingSecDetailsHint => 'Unidad de peso y avituallamiento';

  @override
  String get trainingSecReminders => 'Recordatorios y calor';

  @override
  String get trainingSecRemindersHint =>
      'Sesiones perdidas y aclimatación al calor';

  @override
  String get trainingSecPlanHint =>
      'Regenera o borra las sesiones planificadas';

  @override
  String get planDefaultView => 'Vista predeterminada del plan';

  @override
  String get weeklySchedule => 'Horario semanal';

  @override
  String trainingdaysperweekTrainingDaysTapTo(int trainingDaysPerWeek) {
    String _temp0 = intl.Intl.pluralLogic(
      trainingDaysPerWeek,
      locale: localeName,
      other: '$trainingDaysPerWeek días de entrenamiento',
      one: '$trainingDaysPerWeek día de entrenamiento',
    );
    return '$_temp0 · toca para alternar Entrenamiento / Descanso / Fuerza';
  }

  @override
  String get updatePlanToThisSchedule => 'Actualizar el plan a este horario';

  @override
  String get updateStrengthSessions => 'Actualizar las sesiones de fuerza';

  @override
  String get sessionsPerDay => 'Sesiones por día';

  @override
  String get canYouFitTwoWorkouts =>
      '¿Puedes hacer dos entrenamientos en un día?';

  @override
  String get strengthLoadUnit => 'Unidad de carga de fuerza';

  @override
  String get weightsThemselvesAreSetIn =>
      'Los pesos se fijan en cada entrenamiento y se recuerdan a partir de tu historial.';

  @override
  String get hoursAvailableWeek => 'Horas disponibles / semana';

  @override
  String hoursperweekHWeek(Object hoursPerWeek) {
    return '$hoursPerWeek h / semana';
  }

  @override
  String hoursperweekH(Object hoursPerWeek) {
    return '$hoursPerWeek h';
  }

  @override
  String get heatAcclimation => 'Aclimatación al calor';

  @override
  String get showHeatAcclimation => 'Mostrar aclimatación al calor';

  @override
  String get weatherEvaluatedAgainstAConfigurable =>
      'El tiempo se evalúa para una ubicación configurable.';

  @override
  String get trainingPlan => 'Plan de entrenamiento';

  @override
  String get regenerateReplacesFutureSessionsAnd =>
      'Regenerar sustituye las sesiones futuras y reconstruye el plan desde hoy con los ajustes actuales.';

  @override
  String valueUpcomingWorkoutsGenerated(int value) {
    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: '$value entrenamientos próximos generados',
      one: '$value entrenamiento próximo generado',
    );
    return '$_temp0';
  }

  @override
  String get generationFailedCheckYourRace =>
      'Error al generar. Revisa tu objetivo de carrera e inténtalo de nuevo.';

  @override
  String get deleteAllWorkouts => 'Eliminar todos los entrenamientos';

  @override
  String get changesAreSavedAutomatically2 =>
      '✓ Los cambios se guardan automáticamente';

  @override
  String countUpcomingWorkoutsGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrenamientos próximos generados',
      one: '$count entrenamiento próximo generado',
    );
    return '$_temp0';
  }

  @override
  String get importRaceGoalsFromGarmin =>
      'Importar objetivos de carrera desde Garmin';

  @override
  String get addRaceGoal => 'Añadir objetivo de carrera';

  @override
  String priorityTouppercase(Object toUpperCase) {
    return 'Prioridad $toUpperCase';
  }

  @override
  String get goalsAreSharedWithAi =>
      'Los objetivos se comparten con FjeliaAI. La prioridad A, B o C decide cómo pondera el plan tus carreras entre sí.';

  @override
  String get deletingWorkouts => 'Eliminando entrenamientos';

  @override
  String get cityOrTown => 'Ciudad o pueblo';

  @override
  String get eGHannoverOrPalma => 'p. ej. Hannover o Palma';

  @override
  String get noCitiesFoundTryA =>
      'No se encontraron ciudades. Prueba con un pueblo cercano.';

  @override
  String get chooseTheLocationForThe =>
      'Elige la ubicación para la previsión del plan, el radar y la aclimatación al calor. El tiempo funciona aunque la aclimatación esté desactivada.';

  @override
  String get none => 'Ninguna';

  @override
  String get disableLocalWeatherAndLocation =>
      'Desactivar el tiempo local y las solicitudes de ubicación';

  @override
  String get currentLocation => 'Ubicación actual';

  @override
  String get followYourDeviceLocation => 'Seguir la ubicación del dispositivo';

  @override
  String get fixedLocation => 'Ubicación fija';

  @override
  String get chooseACityOrEnter => 'Elige una ciudad o introduce coordenadas';

  @override
  String get chooseCity => 'Elegir ciudad';

  @override
  String get coordinates => 'Coordenadas';

  @override
  String get latitude => 'Latitud';

  @override
  String get longitude => 'Longitud';

  @override
  String get saveLocation => 'Guardar ubicación';

  @override
  String get refreshCurrentLocation => 'Actualizar ubicación actual';

  @override
  String get citySearchOpenMeteoGeonames =>
      'Búsqueda de ciudades: Open-Meteo / GeoNames';

  @override
  String get cityNamesOpenstreetmap => 'Nombres de ciudades: © OpenStreetMap';

  @override
  String get energy => 'ENERGÍA';

  @override
  String get currentEnergy => 'ENERGÍA ACTUAL';

  @override
  String get dailyTimeline => 'LÍNEA DE TIEMPO DIARIA';

  @override
  String valueValue2(Object value, Object value2) {
    return '$value → $value2';
  }

  @override
  String get energy2 => 'Energía';

  @override
  String get noData => 'Sin datos';

  @override
  String get bloodPressureInsights => 'ANÁLISIS DE PRESIÓN ARTERIAL';

  @override
  String get sys => ' Sis';

  @override
  String get diaMmhg => ' Dia · mmHg';

  @override
  String get previousBloodPressurePeriod =>
      'Periodo de presión arterial anterior';

  @override
  String get nextBloodPressurePeriod => 'Periodo de presión arterial siguiente';

  @override
  String get nightDipping => 'Descenso nocturno';

  @override
  String get noMeasurementsInThisPeriod => 'Sin mediciones en este periodo';

  @override
  String get fullscreenBloodPressureChart =>
      'Gráfico de presión arterial a pantalla completa';

  @override
  String get barsMinMaxLineDots =>
      'Barras: mín–máx · puntos: media · toca para ver detalles';

  @override
  String get noMeasurements => 'Sin mediciones';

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
      other: '$length mediciones',
      one: '$length medición',
    );
    return '$_temp0 · media / mín–máx';
  }

  @override
  String bloodPressureTouppercaseMmhg(Object toUpperCase) {
    return 'PRESIÓN ARTERIAL · $toUpperCase · mmHg';
  }

  @override
  String get closeFullscreenBloodPressureChart =>
      'Cerrar el gráfico de presión arterial a pantalla completa';

  @override
  String get chooseScale => 'Elegir báscula';

  @override
  String get noScalesFoundStepOn =>
      'No se encontró ninguna báscula. Súbete a la báscula e inténtalo de nuevo.';

  @override
  String nameRssiDbm(Object name, Object rssi) {
    return '$name · $rssi dBm';
  }

  @override
  String get renphoSaved => 'RENPHO guardada:';

  @override
  String get renphoScaleBle2 => 'Báscula RENPHO (BLE)';

  @override
  String get changeMeasurementType => 'Cambiar tipo de medición';

  @override
  String get addMeasurement => 'Añadir medición';

  @override
  String get whatAreYouMeasuring => '¿Qué estás midiendo?';

  @override
  String get chooseAnotherMeasurement => 'Elegir otra medición';

  @override
  String get saveMeasurement => 'Guardar medición';

  @override
  String get skip => 'Omitir';

  @override
  String get connectHiloService => 'Conectar el servicio Hilo';

  @override
  String get connectHilo => 'Conectar Hilo';

  @override
  String get connectCoros => 'Conectar Coros';

  @override
  String get europe => 'Europa';

  @override
  String get unitedStates => 'Estados Unidos';

  @override
  String get asia => 'Asia';

  @override
  String get bluetoothBloodPressure => 'Bluetooth · presión arterial';

  @override
  String get onbBpMonitorTile => 'Bluetooth · Omron, estándar, manguito Hilo';

  @override
  String get onbIndoorTile => 'Bluetooth · Concept2, remos, bicis';

  @override
  String get cloudCuffData => 'Nube · datos del brazalete';

  @override
  String get apiSync => 'Sincronización por API';

  @override
  String get bluetoothHrvStrap => 'Bluetooth · banda VFC';

  @override
  String get accesslinkApi => 'AccessLink API';

  @override
  String get systemHealthData => 'Datos de salud del sistema';

  @override
  String get cloudScaleHistory => 'Nube · historial de la báscula';

  @override
  String get bluetoothWeightBody => 'Bluetooth · peso y cuerpo';

  @override
  String get connectYourDevices => 'Conecta tus dispositivos';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get connectGarmin => 'Conectar Garmin';

  @override
  String get connectAppleHealth => 'Conectar Apple Salud';

  @override
  String get dataSynced => 'DATOS SINCRONIZADOS';

  @override
  String get pairHiloPod => 'Vincular Hilo Pod';

  @override
  String get chooseStrap => 'Elegir la banda';

  @override
  String namePaired(Object name) {
    return '$name vinculado.';
  }

  @override
  String get pairPolarH10 => 'Vincular Polar H10';

  @override
  String get forget => 'Olvidar';

  @override
  String get sendWorkoutToPolar => 'Enviar entrenamiento a Polar';

  @override
  String get connectPolar => 'Conectar Polar';

  @override
  String get signInWithPolarFlow => 'Iniciar sesión con Polar Flow';

  @override
  String get syncsSleepStagesHrvResting =>
      'Sincroniza fases del sueño · VFC · FC en reposo · entrenamientos · pasos';

  @override
  String savedForV(Object v) {
    return 'Guardado para $v';
  }

  @override
  String get remove => 'Quitar';

  @override
  String get polarEMail => 'Correo de Polar';

  @override
  String get polarPassword => 'Contraseña de Polar';

  @override
  String get pairRenphoScale => 'Vincular báscula RENPHO';

  @override
  String get connectRenpho => 'Conectar Renpho';

  @override
  String get connectSuunto => 'Conectar Suunto';

  @override
  String smsSentToTrim(Object trim) {
    return 'SMS enviado a $trim';
  }

  @override
  String get resendSms => 'Reenviar SMS';

  @override
  String get retryLoadingPreferences => 'Reintentar cargar las preferencias';

  @override
  String weeklyTrainingTimeTostringasfixedH(Object toStringAsFixed) {
    return 'TIEMPO DE ENTRENAMIENTO SEMANAL · $toStringAsFixed h';
  }

  @override
  String get tapADayToCycle =>
      'Toca un día para alternar Entrenamiento / Descanso / Fuerza.';

  @override
  String get wipeAllData => 'Borrar todos los datos';

  @override
  String get wipeAllDataSubtitle =>
      'Todo lo que hay en este dispositivo, como tras una instalación nueva';

  @override
  String get wipeTitle => '¿Borrar todos los datos?';

  @override
  String get wipeMessage =>
      'Esto borra todo lo que Fjelia guarda en este dispositivo: actividades, planes, valores de salud, fotos y vídeos, ajustes e inicios de sesión. No se puede deshacer. Haz antes una copia de seguridad si quieres conservar tus datos.';

  @override
  String get wipeMakeBackup => 'Hacer copia de seguridad';

  @override
  String get wipeContinue => 'Continuar';

  @override
  String get wipeSureTitle => '¿Seguro que quieres borrarlo todo?';

  @override
  String get wipeSureMessage =>
      'Después, Fjelia se inicia como tras una instalación nueva. Apple Health y los servicios conectados conservan sus propios datos; los modelos de IA descargados se mantienen.';

  @override
  String get wipeConfirm => 'Borrar todo';

  @override
  String get wipeRunning => 'Borrando todos los datos…';

  @override
  String get wipeRecordingActive => 'Detén primero la grabación.';

  @override
  String hrZoneConflictTitle(String sport) {
    return '$sport: dos juegos de zonas distintos';
  }

  @override
  String get hrZoneConflictBody =>
      'Fjelia guardaba tus zonas en dos sitios y no coinciden. ¿Cuáles son las correctas? Tu elección se aplica desde el inicio de las zonas actuales.';

  @override
  String get hrZoneConflictHistory => 'Historial de zonas';

  @override
  String get hrZoneConflictSettings => 'Ajustes anteriores';

  @override
  String get hrZoneConflictEstimate => 'Estimación (Karvonen)';

  @override
  String get hrZoneConflictCheck => 'Revisa tus zonas';

  @override
  String hrZonesMeasuredWith(String date) {
    return 'Medido con las zonas del $date';
  }

  @override
  String get hrZonesMeasuredWithFirst => 'Medido con tus primeras zonas';

  @override
  String get zoneSourceManual => 'fijadas por ti';

  @override
  String get zoneSourceDevice => 'de tu reloj';

  @override
  String get zoneSourceLt1 => 'prueba LT1';

  @override
  String get zoneSourceLt2 => 'prueba LT2';

  @override
  String get zoneSourceLt2Bike => 'umbral de ciclismo';

  @override
  String get zoneSourceDerived => 'de tus zonas de carrera';

  @override
  String get zoneSourceEstimate => 'estimación (Karvonen)';

  @override
  String get zoneSourceResolved => 'tu elección';

  @override
  String get zoneSourceInitial => 'primeras zonas';

  @override
  String hrZoneFarFromEstimate(String sport, String zones) {
    return '$sport: tus zonas están a más de 10 ppm de la estimación ($zones). ¿Las revisas?';
  }

  @override
  String get hrZoneCyclingAboveRunning =>
      'Tus zonas de ciclismo están por encima de las de carrera. Suelen ser unos 5 ppm más bajas. ¿Las revisas?';

  @override
  String get hrZoneUseEstimate => 'Usar la estimación';

  @override
  String get zoneChangeStart => 'Cambiar fecha de inicio';

  @override
  String get hrZoneNoticeTitle => 'Tus zonas de FC han cambiado';

  @override
  String hrZoneNoticeLine(String sport, String source, String changes) {
    return '$sport ($source): $changes';
  }

  @override
  String hrZoneNoticeFrom(String zone, String bpm) {
    return '$zone desde $bpm';
  }

  @override
  String get hrZoneNoticeChannel => 'Zonas de FC';

  @override
  String get hrZoneNoticeSetting => 'Avisarme cuando cambien mis zonas';

  @override
  String get hrZoneNoticeSettingHint =>
      'Cuando tu reloj cambia tus zonas de FC. Como mucho una vez al día.';

  @override
  String hrZonesNewSince(String sport, String date) {
    return '$sport: zonas de FC nuevas desde el $date';
  }

  @override
  String get doubleDayOk => 'Día doble ok';

  @override
  String get doubleDayNeedsHours =>
      'Los días dobles necesitan al menos 5 h a la semana.';

  @override
  String get birthYearOptional => 'Año de nacimiento (opcional)';

  @override
  String get addAnother => 'Añadir otro';

  @override
  String get knowYourBodyTrainSmarter => 'Conoce tu cuerpo.\nEntrena mejor.';

  @override
  String get allYourHealthDevicesOne =>
      'Todos tus dispositivos de salud. Una sola vista inteligente.';

  @override
  String get areYouReadyToTrain => '¿Estás listo para entrenar hoy?';

  @override
  String get hrvRecoveryScoreRestingHr =>
      'VFC · Puntuación de recuperación · FC en reposo';

  @override
  String get didYouActuallyRecoverLast => '¿Te recuperaste de verdad anoche?';

  @override
  String get sleepStagesDeepSleepSpo =>
      'Fases del sueño · Sueño profundo · SpO₂';

  @override
  String get isYourBloodPressureUnder =>
      '¿Tu presión arterial está bajo control?';

  @override
  String get continuousBpNightDippingTrends =>
      'Presión continua · Descenso nocturno · Tendencias';

  @override
  String get howHardDidYouPush => '¿Cuánto te has exigido esta semana?';

  @override
  String get trainingLoadTrimpStrainScore =>
      'Carga de entrenamiento · TRIMP · Puntuación de esfuerzo';

  @override
  String get isYourBodyCompositionImproving =>
      '¿Mejora tu composición corporal?';

  @override
  String get weightBodyFatMuscleMass => 'Peso · Grasa corporal · Masa muscular';

  @override
  String get getStarted => 'Empezar';

  @override
  String get yourDataStaysOnYour => 'Tus datos. Tú eliges qué compartir.';

  @override
  String get bodyScale => 'Báscula corporal';

  @override
  String get bodyComposition => 'Composición corporal';

  @override
  String get sleep => 'SUEÑO';

  @override
  String get sleepPerformance => 'RENDIMIENTO DEL SUEÑO';

  @override
  String get sleepHistory => 'Historial de sueño';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String lessLabel(Object label) {
    return 'Menos $label';
  }

  @override
  String moreLabel(Object label) {
    return 'Más $label';
  }

  @override
  String get gymMode => 'Modo gimnasio';

  @override
  String get finishWorkout => 'Terminar entrenamiento';

  @override
  String get workoutActions => 'Acciones del entrenamiento';

  @override
  String get discardWorkout => 'Descartar entrenamiento';

  @override
  String get allSetsRecorded => 'Todas las series registradas';

  @override
  String get reviewSets => 'Revisar series';

  @override
  String get rest => 'DESCANSO';

  @override
  String plannedResttarget(Object restTarget) {
    return 'Previsto $restTarget';
  }

  @override
  String get seconds => 'Segundos';

  @override
  String get everySetIsSavedAs =>
      'Cada serie se guarda sobre la marcha. Puedes cerrar esta pantalla cuando quieras y retomar desde el entrenamiento planificado.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get unofficialTitle => 'Conexión no oficial';

  @override
  String unofficialAccountBody(String service) {
    return '$service no está ofrecido ni respaldado por su fabricante: Fjelia inicia sesión como lo hace la app del fabricante. Puede dejar de funcionar en cualquier momento y su uso puede contradecir las condiciones de uso de $service. Úsala solo con tu propia cuenta. Tus datos de acceso se quedan en este dispositivo.';
  }

  @override
  String unofficialBluetoothBody(String service) {
    return 'Fjelia lee $service directamente por Bluetooth, sin la app, la cuenta ni los servidores del fabricante. No está ofrecido ni respaldado por el fabricante. Puede dejar de funcionar en cualquier momento y su uso puede contradecir las condiciones del fabricante. Úsalo solo con tu propio dispositivo.';
  }

  @override
  String get unofficialAccept => 'Entendido';

  @override
  String get apply => 'Aplicar';

  @override
  String get effortScale => 'Escala de esfuerzo';

  @override
  String get setType => 'Tipo de serie';

  @override
  String get reps => 'Repeticiones';

  @override
  String get range => 'Rango';

  @override
  String get time => 'Tiempo';

  @override
  String get t45Or100 => '45 o 1:00';

  @override
  String get blankWhenNotSet => 'En blanco si no se define';

  @override
  String get redBand => 'Banda roja';

  @override
  String get t90Or130 => '90 o 1:30';

  @override
  String get blankWhenUnknown => 'En blanco si se desconoce';

  @override
  String get usePlannedLoad => 'Usar la carga planificada';

  @override
  String get blankWhenNotMeasured => 'En blanco si no se mide';

  @override
  String get exercise => 'Ejercicio';

  @override
  String get changingTheLoadConventionStarts =>
      'Cambiar la convención de carga inicia un historial separado para este ejercicio.';

  @override
  String get barbellMachine => 'Barra, máquina…';

  @override
  String get load => 'Carga';

  @override
  String get loadRefersTo => 'La carga se refiere a';

  @override
  String get t2ForAPair => '2 para un par';

  @override
  String get repetitions => 'Repeticiones';

  @override
  String get availablePlatesOrDumbbells => 'Discos o mancuernas disponibles';

  @override
  String get rememberForThisEquipment => 'Recordar para este equipo';

  @override
  String get findOrNameAnExercise => 'Busca o nombra un ejercicio';

  @override
  String createTrim(Object trim) {
    return 'Crear «$trim»';
  }

  @override
  String get customExercise => 'Ejercicio personalizado';

  @override
  String get smallestLoadStep => 'Incremento de carga mínimo';

  @override
  String whatRemoved(Object what) {
    return '$what eliminado';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get retry => 'Reintentar';

  @override
  String get performance => 'Rendimiento';

  @override
  String get addExercise => 'Añadir ejercicio';

  @override
  String get finishLog => 'Finalizar registro';

  @override
  String get keepAsDraft => 'Mantener como borrador';

  @override
  String actionsForName(Object name) {
    return 'Acciones para $name';
  }

  @override
  String get editExercise => 'Editar ejercicio';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get addSet => 'Añadir serie';

  @override
  String get removeLastSet => 'Quitar la última serie';

  @override
  String get saveAsTemplate => 'Guardar como plantilla';

  @override
  String savedTitleAsATemplate(Object title) {
    return '«$title» guardado como plantilla. Este entrenamiento no cambia hasta que lo guardes.';
  }

  @override
  String nameSetN(Object name, Object n) {
    return '$name · Serie $n';
  }

  @override
  String nameAllWorkingSets(Object name) {
    return '$name · Todas las series de trabajo';
  }

  @override
  String labelRest(Object label) {
    return 'Descanso $label';
  }

  @override
  String get secondsOrMSs => 'Segundos o m:ss';

  @override
  String get applyToAllSets => 'Aplicar a todas las series';

  @override
  String get duplicate => 'Duplicar';

  @override
  String get supersetWithNext => 'Superserie con la siguiente';

  @override
  String get circuitWithNext => 'Circuito con la siguiente';

  @override
  String actionsForSetN(Object n) {
    return 'Acciones para la serie $n';
  }

  @override
  String get editSet => 'Editar serie';

  @override
  String get duplicateSet => 'Duplicar serie';

  @override
  String get removeSet => 'Quitar serie';

  @override
  String labelActions(Object label) {
    return 'Acciones de $label';
  }

  @override
  String get editRests => 'Editar descansos';

  @override
  String get ungroup => 'Desagrupar';

  @override
  String get editExercises => 'Editar ejercicios';

  @override
  String get unsavedChanges => 'Cambios sin guardar';

  @override
  String couldNotSaveError(Object error) {
    return 'No se pudo guardar: $error';
  }

  @override
  String get history => 'Historial';

  @override
  String get exercises => 'Ejercicios';

  @override
  String get noExercisesArePlannedFor =>
      'Aún no hay ejercicios planificados para este entrenamiento. Las notas de arriba lo describen.';

  @override
  String get addExercises => 'Añadir ejercicios';

  @override
  String get fromTheBuiltInTemplate =>
      'De la plantilla integrada. Las cargas las fijas tú; el historial aparece cuando registres un entrenamiento.';

  @override
  String get shareExerciseList => 'Compartir lista de ejercicios';

  @override
  String get noSavedStrengthTemplatesYet =>
      'Aún no hay plantillas de fuerza guardadas. Guarda una desde un entrenamiento planificado.';

  @override
  String get compareWith => 'Comparar con';

  @override
  String estimated1rmUnit(Object unit) {
    return '1RM estimado $unit';
  }

  @override
  String get plannedNotRecorded => 'Planificado, no registrado';

  @override
  String get notes => 'Notas';

  @override
  String get editPerformance => 'Editar rendimiento';

  @override
  String get compareWithASavedWorkout =>
      'Comparar con un entrenamiento guardado';

  @override
  String get sessions => 'Sesiones';

  @override
  String get radarUnavailableRetry => 'Radar no disponible · Reintentar';

  @override
  String get radar => 'Radar';

  @override
  String get weatherDataByRainviewer => 'Datos meteorológicos de RainViewer';

  @override
  String get openstreetmapContributors => '© colaboradores de OpenStreetMap';

  @override
  String get weather => 'Tiempo';

  @override
  String get weatherUnavailableRetry => 'Tiempo no disponible · Reintentar';

  @override
  String get chooseAFixedLocationIn =>
      'Elige una ubicación fija en los ajustes de Tiempo y ubicación, o permite el acceso a la ubicación para el tiempo local.';

  @override
  String get locationSettings => 'Ajustes de ubicación';

  @override
  String get retryLocation => 'Reintentar ubicación';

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
    return 'Bulbo húmedo $toStringAsFixed°C';
  }

  @override
  String get previousForecastDay => 'Día de previsión anterior';

  @override
  String get nextForecastDay => 'Día de previsión siguiente';

  @override
  String daysDayForecast(Object days) {
    return 'Previsión a $days días';
  }

  @override
  String thisProviderCurrentlySuppliesDays(Object days, Object days2) {
    return 'Este proveedor ofrece actualmente $days de $days2 días de previsión.';
  }

  @override
  String get now => 'Ahora';

  @override
  String get sunriseSunset => 'Amanecer / atardecer';

  @override
  String keyKey2(Object key, Object key2) {
    return '☀ $key   ☾ $key2';
  }

  @override
  String get use => 'Usar';

  @override
  String get exerciseDetailsWereNotProvided =>
      'Esta fuente de actividad no proporcionó detalles de los ejercicios.';

  @override
  String get logFromPlan => 'Registrar desde el plan';

  @override
  String get addExerciseDetails => 'Añadir detalles de ejercicios';

  @override
  String get loadSuggestion => 'Sugerencia de carga';

  @override
  String get applyToThisWorkout => 'Aplicar a este entrenamiento';

  @override
  String get keepCurrentLoad => 'Mantener la carga actual';

  @override
  String get setLoadStep => 'Definir incremento de carga';

  @override
  String get viewSupportingSets => 'Ver series de apoyo';

  @override
  String get supportingSets => 'Series de apoyo';

  @override
  String get noRecordedSessionsYet => 'Aún no hay sesiones registradas.';

  @override
  String nameDemonstrationCue(Object name, Object cue) {
    return 'Demostración de $name. $cue';
  }

  @override
  String get noScalesFoundStepOn2 =>
      'No se encontró ninguna báscula. Súbete a la báscula e inténtalo de nuevo.';

  @override
  String get scalePaired => 'Báscula vinculada';

  @override
  String get ok => 'OK';

  @override
  String get pairedReadyToMeasure => '✓ Vinculado: listo para medir';

  @override
  String get chooseHiloCuff => 'Elegir el brazalete Hilo';

  @override
  String get noCuffFoundWakeYour =>
      'No se encontró ningún brazalete. Activa tu brazalete y vuelve a buscar.';

  @override
  String get hiloCuffAktiiaC => 'Brazalete Hilo (AKTIIA C…)';

  @override
  String get onDemandBloodPressureVia =>
      'Presión arterial bajo demanda por BLE';

  @override
  String get selectHiloPodWristband => 'Seleccionar Hilo Pod (pulsera)';

  @override
  String get rescan => 'Buscar de nuevo';

  @override
  String get noDevicesFoundTapTo =>
      'No se encontraron dispositivos. Toca ↻ para buscar de nuevo.';

  @override
  String get polarH10SpotHrv => 'Polar H10 · VFC puntual';

  @override
  String get aSeparateHrvReadingBefore =>
      'Una medición de VFC aparte antes o después de entrenar. Estas mediciones no sustituyen la VFC nocturna de Garmin ni cambian tu puntuación de preparación.';

  @override
  String get wearTheStrapWithMoist =>
      'Colócate la banda con los electrodos humedecidos. Quédate quieto y respira con normalidad. Usa la misma postura y duración para comparar. Tras entrenar, anota cuánto descansaste antes.';

  @override
  String get measurement => 'Medición';

  @override
  String get posture => 'Postura';

  @override
  String get recordingLengthPlus1Min =>
      'Duración de la grabación · más 1 min de estabilización';

  @override
  String get t2Minutes => '2 minutos';

  @override
  String get t5Minutes => '5 minutos';

  @override
  String get minutesSinceTrainingEndedOptional =>
      'Minutos desde que terminó el entrenamiento (opcional)';

  @override
  String get sessionOrNotesOptional => 'Sesión o notas (opcional)';

  @override
  String connectName(Object name) {
    return 'Conectar $name';
  }

  @override
  String get findPolarH10 => 'Buscar Polar H10';

  @override
  String signalRssiDbm(Object rssi) {
    return 'Señal $rssi dBm';
  }

  @override
  String connectedName(Object name) {
    return 'Conectado: $name';
  }

  @override
  String get waitingForHeartRateAnd =>
      'Esperando frecuencia cardíaca e intervalos RR. Comprueba el contacto de la banda.';

  @override
  String get startMeasurement => 'Iniciar medición';

  @override
  String get cancelMeasurement => 'Cancelar medición';

  @override
  String get spotHrvRmssd => 'VFC puntual · RMSSD';

  @override
  String acceptedLengthUsableIntervalsTostringasfixed(
    Object accepted,
    Object length,
    Object toStringAsFixed,
  ) {
    return '$accepted/$length intervalos utilizables · $toStringAsFixed % de cobertura';
  }

  @override
  String lnrmssdLnrmssdRawRmssdRawrmssdms(Object lnRmssd, Object rawRmssdMs) {
    return 'lnRMSSD: $lnRmssd · RMSSD sin procesar: $rawRmssdMs ms';
  }

  @override
  String get signalQualityIsTooLow =>
      'La calidad de la señal es demasiado baja para guardar. Repite la medición con buen contacto de la banda. Se requiere al menos un 95 % de intervalos utilizables y un 90 % de cobertura.';

  @override
  String get savedToSpotHrvHistory =>
      'Guardado en el historial de VFC puntual.';

  @override
  String get newMeasurement => 'Nueva medición';

  @override
  String get signalScreeningExcludesPoorContact =>
      'El filtrado de señal excluye mal contacto, RR fuera de 250–2500 ms e intervalos a más del 25 % de la mediana local. Los huecos no se rellenan. No es una prueba médica ni una puntuación de preparación independiente.';

  @override
  String historyLabelLabel2DurationMin(
    Object label,
    Object label2,
    Object duration,
  ) {
    return 'Historial · $label · $label2 · $duration min';
  }

  @override
  String get onlyReadingsWithTheSame =>
      'Solo se muestran juntas las mediciones con el mismo contexto, postura y duración.';

  @override
  String get noMatchingMeasurementsYet => 'Aún no hay mediciones coincidentes.';

  @override
  String tostringasfixedMsRmssdTostringasfixed2Bpm(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return '$toStringAsFixed ms RMSSD · $toStringAsFixed2 bpm';
  }

  @override
  String get exportRrIntervalsCsv => 'Exportar intervalos RR (CSV)';

  @override
  String get deleteMeasurement => 'Eliminar medición';

  @override
  String get remindMeToMeasureHrv =>
      'Recordarme medir la VFC después de entrenar';

  @override
  String get appleHealthIsNoLonger => 'Apple Salud ya no está disponible';

  @override
  String get later => 'Más tarde';

  @override
  String get reconnect => 'Reconectar';

  @override
  String get gripStrength => 'Fuerza de agarre';

  @override
  String get leftKg => 'Izquierda (kg)';

  @override
  String get rightKg => 'Derecha (kg)';

  @override
  String lLeftkgRRightkgKg(Object leftKg, Object rightKg) {
    return 'I $leftKg · D $rightKg kg';
  }

  @override
  String get notificationsAreOffYouCan =>
      'Las notificaciones están desactivadas. Aun así puedes medir desde tu entrenamiento.';

  @override
  String get noRemindersFrom2200 => 'Sin recordatorios de 22:00 a 07:00';

  @override
  String get aReminderThatWouldFall =>
      'Un recordatorio que cayera en este horario se omite, no se pasa a la mañana.';

  @override
  String get remindersArriveQuietlyInThe =>
      'Los recordatorios llegan en silencio a la lista de notificaciones.';

  @override
  String get noForecastForThisDay => 'Sin previsión para este día';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String source(Object source) {
    return '● $source';
  }

  @override
  String get temperatureC => '● Temperatura °C';

  @override
  String get rainMm => '▥ Lluvia mm';

  @override
  String get uvIndex => '— Índice UV';

  @override
  String get closeFullscreenWeatherChart =>
      'Cerrar el gráfico del tiempo a pantalla completa';

  @override
  String get sleepStages => 'FASES DEL SUEÑO';

  @override
  String get noStageTimelineForThis =>
      'Sin línea de tiempo de fases para esta noche.';

  @override
  String round3(Object round) {
    return '$round%';
  }

  @override
  String get examplesOnlyCheckAndEnter =>
      'Solo ejemplos: comprueba e introduce los valores de la etiqueta del producto por ración. Deja en blanco los nutrientes desconocidos; introduce 0 solo si el valor es conocido.';

  @override
  String get nutritionStrategy => 'Estrategia de nutrición';

  @override
  String get noPreWorkoutNutritionStrategy =>
      'No se guardó ninguna estrategia de nutrición previa al entrenamiento.';

  @override
  String carbsGCarbsHFluid(Object carbs, Object fluid, Object sodium) {
    return '$carbs g de carbohidratos/h · $fluid ml/h · $sodium mg de sodio/h';
  }

  @override
  String get forecastUpdatedReviewOrRecalculate =>
      'Previsión actualizada: revisa o recalcula la estrategia guardada.';

  @override
  String strategySavedSavedat(Object savedAt) {
    return 'Estrategia guardada $savedAt';
  }

  @override
  String duringTotalTotalcarbsGCarbs(
    Object totalCarbs,
    Object totalFluid,
    Object totalSodium,
  ) {
    return 'Total durante: $totalCarbs g de carbohidratos · $totalFluid ml · $totalSodium mg de sodio';
  }

  @override
  String every20MinAboutCarbs(Object carbs, Object fluid) {
    return 'Cada 20 min: unos $carbs g de carbohidratos y $fluid ml.';
  }

  @override
  String get packQuantitiesIncludeFullContainers =>
      'Las cantidades a llevar incluyen envases completos; no es necesario consumirlo todo.';

  @override
  String get workoutChangedReviewOrRecalculate =>
      'Entrenamiento modificado: revisa o recalcula la estrategia guardada.';

  @override
  String get conditionsAndFeedingPlan => 'Condiciones y plan de alimentación';

  @override
  String get editStrategy => 'Editar estrategia';

  @override
  String get recalculate => 'Recalcular';

  @override
  String get actualNutrition => 'Nutrición real';

  @override
  String get someProductValuesAreUnknown =>
      'Algunos valores de productos se desconocen; los totales están incompletos.';

  @override
  String get logFoodAndFluids => 'Registrar comida y líquidos';

  @override
  String get recordWhatYouActuallyHad =>
      'Anota lo que realmente tomaste. La ingesta planificada no se copia a este registro.';

  @override
  String get elapsedMinutesIncludingStopsOptional =>
      'Minutos transcurridos, incluidas las paradas (opcional)';

  @override
  String recordedDurationActivityMin(Object activity) {
    return 'Duración registrada: $activity min';
  }

  @override
  String get compareWithSavedStrategy => 'Comparar con la estrategia guardada';

  @override
  String get useMatchedSessionIfAvailable =>
      'Usar la sesión coincidente si está disponible';

  @override
  String get noPlanComparison => 'Sin comparación con el plan';

  @override
  String titleDate(Object title, Object date) {
    return '$title · $date';
  }

  @override
  String get linkedStrategyUnavailable => 'Estrategia vinculada no disponible';

  @override
  String quantityName(Object quantity, Object name) {
    return '$quantity × $name';
  }

  @override
  String get removeIntake => 'Quitar ingesta';

  @override
  String get addFoodOrDrink => 'Añadir comida o bebida';

  @override
  String get iHadNoIntake => 'No tomé nada';

  @override
  String get giGutComfort => 'Comodidad digestiva';

  @override
  String get whatWorkedSymptomsAccessProblems =>
      'Qué funcionó / síntomas / problemas de acceso';

  @override
  String get saveDraft => 'Guardar borrador';

  @override
  String get skipLoggingThisActivity => 'Omitir el registro de esta actividad';

  @override
  String get nutritionAndFluids => 'Nutrición e hidratación';

  @override
  String get productsToleranceAndMeasuredSweat =>
      'Productos, tolerancia y pérdidas de sudor medidas';

  @override
  String get postWorkoutIntakeReminder =>
      'Recordatorio de ingesta tras el entrenamiento';

  @override
  String get onceAfterARecentEndurance =>
      'Una vez tras un entrenamiento de resistencia reciente; horas de silencio 22:00–08:00.';

  @override
  String get addHiloBpReport => 'Añadir informe de presión Hilo';

  @override
  String get readingPdfReportsIsOnly =>
      'La lectura de informes PDF solo está disponible en iOS y macOS.';

  @override
  String get chooseAnotherReport => 'Elegir otro informe';

  @override
  String get biologicalAge => 'Edad biológica';

  @override
  String voMaxVo2maxMlKg(Object vo2max, Object vo2Class) {
    return 'VO₂max $vo2max ml/kg/min · $vo2Class';
  }

  @override
  String get factorContributions => 'Contribución de los factores';

  @override
  String estimatedRangeRoundRound2Years(Object round, Object round2) {
    return 'Rango estimado: $round–$round2 años. Una estimación del modelo, no un diagnóstico médico.';
  }

  @override
  String get noEnergyMeasurementsForThis =>
      'Sin mediciones de energía para este día';

  @override
  String get scanningStepOnTheScale =>
      'Buscando… súbete a la báscula cuando estés listo.';

  @override
  String waistWaistCmUpdateMonthly(Object waist) {
    return 'Cintura: $waist cm – actualiza cada mes en Perfil';
  }

  @override
  String get measuring => 'Midiendo…';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get systolic => 'Sistólica';

  @override
  String get diastolic => 'Diastólica';

  @override
  String get heartRate => 'Frecuencia cardíaca';

  @override
  String get weight => 'Peso';

  @override
  String get bodyFat => 'Grasa corporal';

  @override
  String get duration => 'Duración';

  @override
  String get deep => 'Profundo';

  @override
  String get spo => 'SpO₂';

  @override
  String get activityName => 'Nombre de la actividad';

  @override
  String get sport => 'Deporte';

  @override
  String get distance => 'Distancia';

  @override
  String get saved => 'Guardado';

  @override
  String get connectionFailedCheckYourInternet =>
      'Error de conexión. Revisa tu conexión a internet.';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordTooShort => 'Contraseña demasiado corta';

  @override
  String get loginFailedCheckYourEmail =>
      'Error al iniciar sesión. Revisa tu correo y contraseña.';

  @override
  String get connectionFailedCheckYourCredentials =>
      'Error de conexión. Revisa tus credenciales y tu conexión a internet.';

  @override
  String get region => 'Región';

  @override
  String get hiloPod => 'Hilo Pod';

  @override
  String get hiloAccount => 'Cuenta de Hilo';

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
  String get renphoAccount => 'Cuenta de Renpho';

  @override
  String get garminConnectEmail => 'Correo de Garmin Connect';

  @override
  String get verifyMfaCode => 'Verificar código MFA';

  @override
  String get verificationCode => 'Código de verificación';

  @override
  String errorE(Object e) {
    return 'Error: $e';
  }

  @override
  String get noHiloPodFoundMake =>
      'No se encontró ningún Hilo Pod. Asegúrate de que esté cargado y cerca.';

  @override
  String scanFailedE(Object e) {
    return 'Error en la búsqueda: $e';
  }

  @override
  String get hiloPod2 => 'Hilo Pod';

  @override
  String get scanForPod => 'Buscar el pod';

  @override
  String get scanForPolarH10 => 'Buscar Polar H10';

  @override
  String get couldNotReachPolarCheck =>
      'No se pudo conectar con Polar. Revisa tu conexión.';

  @override
  String get signInAndSendWorkout => 'Iniciar sesión y enviar entrenamiento';

  @override
  String get scanForScale => 'Buscar la báscula';

  @override
  String get passwordRequired => 'Contraseña obligatoria';

  @override
  String get enterYourPhoneNumberWith =>
      'Introduce tu número de teléfono (con prefijo del país, p. ej. +34…) y tu correo de Suunto.';

  @override
  String get enterThePinFromThe => 'Introduce el PIN del SMS.';

  @override
  String get incorrectPinPleaseTryAgain =>
      'PIN incorrecto. Inténtalo de nuevo.';

  @override
  String get phoneNumber => 'Número de teléfono';

  @override
  String get suuntoAccountEmail => 'Correo de la cuenta de Suunto';

  @override
  String get enterPinFromSms => 'Introducir el PIN del SMS';

  @override
  String get verifyConnect => 'Verificar y conectar';

  @override
  String get sendSmsCode => 'Enviar código por SMS';

  @override
  String couldNotSavePreferencesE(Object e) {
    return 'No se pudieron guardar las preferencias: $e';
  }

  @override
  String get mon => 'Lun';

  @override
  String get tue => 'Mar';

  @override
  String get wed => 'Mié';

  @override
  String get thu => 'Jue';

  @override
  String get fri => 'Vie';

  @override
  String get sat => 'Sáb';

  @override
  String get sun => 'Dom';

  @override
  String get male => 'Hombre';

  @override
  String get female => 'Mujer';

  @override
  String get other => 'Otro';

  @override
  String get running => 'Carrera';

  @override
  String get trailRunning => 'Trail running';

  @override
  String get cycling => 'Ciclismo';

  @override
  String get swimming => 'Natación';

  @override
  String get triathlon => 'Triatlón';

  @override
  String get hiking => 'Senderismo';

  @override
  String get rowing => 'Remo';

  @override
  String get buildMyPlan => 'Crear mi plan';

  @override
  String get keepAConsistentBedtimeAnd =>
      'Mantén horarios constantes para acostarte y despertarte y apoyar tu rutina de sueño.';

  @override
  String get thisWorkoutHasNoSets => 'Este entrenamiento no tiene series.';

  @override
  String loadName(Object name) {
    return 'Carga ($name)';
  }

  @override
  String get setLabel => 'Serie';

  @override
  String get lowestReps => 'Repeticiones mínimas';

  @override
  String get highestReps => 'Repeticiones máximas';

  @override
  String get repsPerSide => 'Repeticiones por lado';

  @override
  String get fromReps => 'Desde (rep.)';

  @override
  String get toReps => 'Hasta (rep.)';

  @override
  String get addedLoad => 'Carga añadida';

  @override
  String get assistance => 'Asistencia';

  @override
  String get tempoOptional => 'Ritmo (opcional)';

  @override
  String get notesOptional => 'Notas (opcional)';

  @override
  String get enterTheRepetitionsDone =>
      'Introduce las repeticiones realizadas.';

  @override
  String plannedUnit(Object unit) {
    return 'Previsto $unit';
  }

  @override
  String get repsDone => 'Repeticiones realizadas';

  @override
  String get resistance => 'Resistencia';

  @override
  String get implementsLabel => 'Implementos';

  @override
  String get name => 'Nombre';

  @override
  String get instructionsOptional => 'Instrucciones (opcional)';

  @override
  String get remember => 'Recordar';

  @override
  String get notSavedYet => 'Aún sin guardar';

  @override
  String get saving => 'Guardando…';

  @override
  String get couldNotSave => 'No se pudo guardar';

  @override
  String get plannedValuesAreHintsNot =>
      'Los valores planificados son orientativos, no resultados. Toca una serie para registrarla.';

  @override
  String get completedAsPlanned => 'Completado según lo planificado';

  @override
  String get save => 'Guardar';

  @override
  String get nameTheTemplate => 'Pon nombre a la plantilla.';

  @override
  String setN(Object n) {
    return 'Serie $n';
  }

  @override
  String get changesApplyToThisWorkout =>
      'Los cambios se aplican solo a este entrenamiento. Los entrenamientos completados y otras sesiones no cambian.';

  @override
  String get saveForThisWorkout => 'Guardar para este entrenamiento';

  @override
  String knownForKnownOfOf(Object known, Object of) {
    return 'Conocido en $known de $of series con carga';
  }

  @override
  String get sessionEstimate => 'Estimación de la sesión';

  @override
  String get calculatedRange => 'Rango calculado';

  @override
  String get timedWork => 'Trabajo cronometrado';

  @override
  String get strengthTraining => 'Entrenamiento de fuerza';

  @override
  String get theExercisesCouldNotBe => 'No se pudieron cargar los ejercicios.';

  @override
  String get resumeWorkout => 'Reanudar entrenamiento';

  @override
  String get strengthWorkout => 'Entrenamiento de fuerza';

  @override
  String get untitledTemplate => 'Plantilla sin título';

  @override
  String get theRecordedExercisesCouldNot =>
      'No se pudieron cargar los ejercicios registrados.';

  @override
  String get exercisesPerformed => 'Ejercicios realizados';

  @override
  String get comparedWithThePlanAs =>
      'Comparado con el plan tal como estaba al empezar el registro.';

  @override
  String topWorkingLoadName(Object name) {
    return 'Carga de trabajo máxima ($name)';
  }

  @override
  String get estimated1rmMiddleOfRange => '1RM estimado, mitad del rango';

  @override
  String get noLoggedSessionsYet => 'Aún no hay sesiones registradas.';

  @override
  String get noRadarFramesAvailable => 'No hay imágenes de radar disponibles';

  @override
  String get playRadar => 'Reproducir radar';

  @override
  String get pauseRadar => 'Pausar radar';

  @override
  String get high => 'Alto';

  @override
  String get clear => 'Despejado';

  @override
  String get bodyweight => 'Peso corporal';

  @override
  String get resistance2 => 'Resistencia —';

  @override
  String assistUnit(Object unit) {
    return 'Asistencia $unit';
  }

  @override
  String get reps2 => 'Rep. —';

  @override
  String get notRecorded => 'No registrado';

  @override
  String get skipped => 'Omitido';

  @override
  String get health => 'Salud';

  @override
  String get manual => 'Manual';

  @override
  String expandName(Object name) {
    return 'Expandir $name';
  }

  @override
  String get open => 'Abrir';

  @override
  String get noScalePaired => 'Ninguna báscula vinculada';

  @override
  String get paired => 'Vinculado';

  @override
  String get change => 'Cambiar';

  @override
  String get noCuffPaired => 'Ningún brazalete vinculado';

  @override
  String get noPolarH10FoundWear =>
      'No se encontró ningún Polar H10. Colócate la banda, humedece los electrodos y comprueba que otra app no esté usando ambas conexiones Bluetooth.';

  @override
  String get enterMinutesSinceTrainingEnded =>
      'Introduce los minutos desde que terminó el entrenamiento, de 0 a 1440.';

  @override
  String get timingFollowsYourWorkout => 'El momento sigue a tu entrenamiento.';

  @override
  String get recordingStayStill => 'Grabando · quédate quieto';

  @override
  String get meanHrBpm => 'FC media · bpm';

  @override
  String get pairAPolarH10First => 'Vincula primero un Polar H10.';

  @override
  String get around30MinutesAfterTraining =>
      'Unos 30 minutos después de entrenar, cuando el entrenamiento está disponible a tiempo.';

  @override
  String get reminderDiagnostics => 'Diagnóstico de recordatorios';

  @override
  String get forecast => 'Previsión';

  @override
  String forecastRange(int count) {
    return 'Área sombreada: rango de $count previsiones';
  }

  @override
  String get enterAName => 'Introduce un nombre';

  @override
  String get enterAValidAmount => 'Introduce una cantidad válida';

  @override
  String get enterAPositiveAmount => 'Introduce una cantidad positiva';

  @override
  String get maximum120GH => 'Máximo 120 g/h';

  @override
  String get carbohydrateTargetGH => 'Objetivo de carbohidratos g/h';

  @override
  String get fluidTargetMlH => 'Objetivo de líquidos ml/h';

  @override
  String get sodiumTargetMgHNot => 'Objetivo de sodio mg/h (no sal)';

  @override
  String get surfaceFeedingAccess => 'Superficie / acceso a avituallamiento';

  @override
  String get expectedAscentM => 'Desnivel previsto m';

  @override
  String get expectedAltitudeM => 'Altitud prevista m';

  @override
  String get humidity => 'Humedad %';

  @override
  String get windKmH => 'Viento km/h';

  @override
  String get dayForecast => 'Previsión del día';

  @override
  String get enteredConditions => 'Condiciones introducidas';

  @override
  String get productFoodName => 'Nombre del producto / alimento';

  @override
  String get servingsQuantity => 'Raciones / cantidad';

  @override
  String get when => 'Cuándo';

  @override
  String get carbohydrateGServing => 'Carbohidratos g / ración';

  @override
  String get fluidMlServing => 'Líquido ml / ración';

  @override
  String get caffeineMgServing => 'Cafeína mg / ración';

  @override
  String get proteinGServing => 'Proteínas g / ración';

  @override
  String get gel => 'Gel';

  @override
  String get water => 'Agua';

  @override
  String get sportsDrink => 'Bebida deportiva';

  @override
  String get bar => 'Barrita';

  @override
  String get finishIntakeLog => 'Finalizar registro de ingesta';

  @override
  String get importing => 'Importando…';

  @override
  String importNewreadings(Object newReadings) {
    return 'Importar $newReadings';
  }

  @override
  String get reading => 'Leyendo…';

  @override
  String get chooseReportPdf => 'Elegir informe (PDF)';

  @override
  String get yourTrainingHistoryIsReady =>
      'Tu historial de entrenamiento está listo';

  @override
  String get importingYourTrainingHistory =>
      'Importando tu historial de entrenamiento';

  @override
  String get stopImport => 'Detener importación';

  @override
  String get dismiss => 'Descartar';

  @override
  String get openai => 'OpenAI';

  @override
  String get appleIntelligence => 'Apple Intelligence';

  @override
  String get nonAiBriefing => 'Resumen sin IA';

  @override
  String get noBriefing => 'Sin resumen';

  @override
  String get ruleBasedSummaryFromYour =>
      'Resumen basado en reglas con tus datos de salud, sin llamadas a API';

  @override
  String get hideTheBriefingCard => 'Ocultar la tarjeta de resumen';

  @override
  String get flutter => 'Flutter';

  @override
  String get stateManagement => 'Gestión de estado';

  @override
  String get bluetoothLe => 'Bluetooth LE';

  @override
  String get interactiveMaps => 'Mapas interactivos';

  @override
  String get chartsGraphs => 'Gráficos y diagramas';

  @override
  String get secureCredentialStorage => 'Almacenamiento seguro de credenciales';

  @override
  String get markdownRendering => 'Renderizado de Markdown';

  @override
  String get appleOnDeviceAi => 'IA de Apple en el dispositivo';

  @override
  String get cryptography => 'Criptografía';

  @override
  String get appleHealthHealthConnect => 'Apple Salud y Health Connect';

  @override
  String get runtimePermissions => 'Permisos en tiempo de ejecución';

  @override
  String get shareExport => 'Compartir y exportar';

  @override
  String get openUrls => 'Abrir URL';

  @override
  String get internationalisation => 'Internacionalización';

  @override
  String get utilities => 'Utilidades';

  @override
  String get icons => 'Iconos';

  @override
  String get fjelia => 'Fjelia';

  @override
  String get fjeliaFeedback => 'Comentarios sobre Fjelia';

  @override
  String get couldNotSendTheReport =>
      'No se pudo enviar el informe. Tu texto sigue aquí. Inténtalo de nuevo.';

  @override
  String get yourEmail => 'Tu correo electrónico';

  @override
  String get enterAValidEmailAddress =>
      'Introduce una dirección de correo válida.';

  @override
  String get subject => 'Asunto';

  @override
  String get sending => 'Enviando…';

  @override
  String get sendReport => 'Enviar informe';

  @override
  String get sleepRecovery => 'Sueño y recuperación';

  @override
  String get activitiesTraining => 'Actividades y entrenamiento';

  @override
  String get bodyWellness => 'Cuerpo y bienestar';

  @override
  String get hilo => 'Hilo';

  @override
  String get hiloBle => 'Hilo BLE';

  @override
  String get garminApi => 'Garmin (API)';

  @override
  String get renphoScale => 'Báscula Renpho';

  @override
  String get connected => 'Conectado';

  @override
  String get notConnected => 'No conectado';

  @override
  String get manage => 'Gestionar';

  @override
  String get connect => 'Conectar';

  @override
  String get habits => 'Hábitos';

  @override
  String get smokingAlcohol => 'Tabaco, alcohol';

  @override
  String get clinicalLab => 'Análisis clínicos';

  @override
  String get hba1cLipidsKidney => 'HbA1c, lípidos, riñón';

  @override
  String get sex => 'Sexo';

  @override
  String get smoking => 'Tabaquismo';

  @override
  String get never => 'Nunca';

  @override
  String get former => 'Anterior';

  @override
  String get current => 'Actual';

  @override
  String get hba1c => 'HbA1c';

  @override
  String get diabetes => 'Diabetes';

  @override
  String get prediabetes => 'Prediabetes';

  @override
  String get type1 => 'Tipo 1';

  @override
  String get type2 => 'Tipo 2';

  @override
  String get apob => 'ApoB';

  @override
  String get optionalPlansAndPaceGuides =>
      'Opcional. Los planes y las guías de ritmo lo usan; el desnivel de arriba también influye en el entrenamiento.';

  @override
  String get addRaceGoal2 => 'Añadir objetivo de carrera';

  @override
  String get editRaceGoal => 'Editar objetivo de carrera';

  @override
  String get trailRunning2 => 'Trail running';

  @override
  String get roadCycling => 'Ciclismo de carretera';

  @override
  String get gravel => 'Gravel';

  @override
  String get indoorRowing => 'Remo indoor';

  @override
  String get selectDate => 'Seleccionar fecha';

  @override
  String get committed => 'Confirmado';

  @override
  String get flexible => 'Flexible';

  @override
  String get notGoing => 'No voy';

  @override
  String get notSaid => 'Sin indicar';

  @override
  String get finish => 'Tiempo final';

  @override
  String get saveGoal => 'Guardar objetivo';

  @override
  String get exportAllRecordedWorkoutsAs =>
      'Exportar todos los entrenamientos registrados como hoja de cálculo.';

  @override
  String get backupsIncludeYourHealthData =>
      'Las copias de seguridad incluyen tus datos de salud, planes de entrenamiento y ajustes del perfil. Las credenciales de acceso se excluyen. Restaurar sustituye los datos locales.';

  @override
  String get trail => 'Trail';

  @override
  String get inlineSkating => 'Patinaje en línea';

  @override
  String get nordicClassic => 'Esquí nórdico clásico';

  @override
  String get skateSkiing => 'Esquí de skating';

  @override
  String get strength => 'Fuerza';

  @override
  String get walking => 'Caminar';

  @override
  String get yoga => 'Yoga';

  @override
  String get skiing => 'Esquí';

  @override
  String get climbing => 'Escalada';

  @override
  String get monday => 'Lunes';

  @override
  String get sunday => 'Domingo';

  @override
  String get month => 'Mes';

  @override
  String get week => 'Semana';

  @override
  String get list => 'Lista';

  @override
  String get train => 'Entrenar';

  @override
  String get restDay => 'Descanso';

  @override
  String get kilogramsKg => 'Kilogramos (kg)';

  @override
  String get poundsLb => 'Libras (lb)';

  @override
  String get regenerateWorkouts => 'Regenerar entrenamientos';

  @override
  String get starting => 'Iniciando';

  @override
  String get allPlannedWorkoutsDeleted =>
      'Se eliminaron todos los entrenamientos planificados.';

  @override
  String get searching => 'Buscando…';

  @override
  String get searchCity => 'Buscar ciudad';

  @override
  String get fixedLocationSavedWeatherWill =>
      'Ubicación fija guardada. El tiempo se actualizará.';

  @override
  String get locationDisabledThePlanWeather =>
      'Ubicación desactivada. La tarjeta del tiempo del plan está oculta.';

  @override
  String locationSetToName(Object name) {
    return 'Ubicación establecida en $name';
  }

  @override
  String get notEnoughDaytimeAndNighttime =>
      'No hay suficientes mediciones diurnas y nocturnas';

  @override
  String get onlyTheWeightWasReceived =>
      'Solo se recibió el peso. Para la grasa corporal, el músculo y el resto de valores, quédate descalzo sobre los electrodos metálicos hasta que la báscula termine.';

  @override
  String get addYourWaistInProfile =>
      'Añade tu cintura en Perfil para la grasa visceral.';

  @override
  String get manualActivity => 'Actividad manual';

  @override
  String get theseCredentialsAreStoredEncrypted =>
      'Estas credenciales se guardan cifradas en tu dispositivo (llavero de iOS / Android Keystore). Nunca se envían a ningún servidor que no sea Hilo.';

  @override
  String get corosCredentialsAreStoredEncrypted =>
      'Las credenciales de Coros se guardan cifradas en tu dispositivo. Fjelia lee los datos directamente de la API en la nube de Coros, la misma que usa la app web Coros Training Hub.';

  @override
  String get connectAnyCombinationYouCan =>
      'Conecta cualquier combinación: siempre podrás añadir más después en Ajustes.';

  @override
  String get garminCredentialsAreStoredEncrypted =>
      'Las credenciales de Garmin se guardan cifradas en tu dispositivo. Fjelia usa la API no oficial de Garmin Connect, el mismo enfoque que muchas apps de la comunidad.';

  @override
  String get enterTheVerificationCode => 'Introduce el código de verificación';

  @override
  String get appleHealthDataAccess =>
      'Fjelia lee tus datos de salud de Apple Salud. Con tu permiso, también puede escribir datos sincronizados en Apple Salud. Gestiona el acceso en los ajustes de tu dispositivo.';

  @override
  String get scanAgain => 'Buscar de nuevo';

  @override
  String get wearTheHiloBandDuring =>
      'Lleva la pulsera Hilo durante el sueño para un registro continuo de la presión arterial. Los datos se sincronizan automáticamente cada mañana al abrir la app.';

  @override
  String get noPolarH10FoundWear2 =>
      'No se encontró ningún Polar H10. Colócate la banda con los electrodos húmedos y asegúrate de que ninguna otra app (o reloj) esté conectada; luego busca de nuevo.';

  @override
  String get wearTheStrapWithMoist2 =>
      'Colócate la banda con los electrodos húmedos antes de buscar. Mide después con + → Medición de VFC con Polar H10; los resultados aparecen junto a tu VFC nocturna.';

  @override
  String get signedInPlannedWorkoutsCan =>
      'Sesión iniciada. Ya se pueden enviar entrenamientos planificados a Polar. Las sesiones anteriores se importan con la próxima sincronización completa del historial.';

  @override
  String get saveYourPolarFlowLogin =>
      'Guarda tu inicio de sesión de Polar Flow para enviar entrenamientos planificados e importar sesiones de más de 30 días. Se queda en el llavero de este dispositivo y solo se envía a Polar. Envía un entrenamiento desde su hoja del planificador y luego sincroniza Polar Flow con tu reloj. Comprueba que tus zonas de frecuencia cardíaca de Polar coincidan con las de Fjelia.';

  @override
  String get signInToSendThis =>
      'Inicia sesión para enviar este entrenamiento a tu calendario de Polar Flow. Tu inicio de sesión se queda en el llavero de este dispositivo y solo se envía a Polar. Tras enviarlo, sincroniza Polar Flow con tu reloj.';

  @override
  String get checkAndSave => 'Comprobar y guardar';

  @override
  String get noScaleFoundStepOn =>
      'No se encontró ninguna báscula. Súbete a la báscula para despertarla y vuelve a buscar.';

  @override
  String get stepOnTheScaleBefore =>
      'Súbete a la báscula antes de buscar para despertarla. Después usa + → Báscula RENPHO para medir.';

  @override
  String get renphoCredentialsAreStoredEncrypted =>
      'Las credenciales de Renpho se guardan cifradas en tu dispositivo. Fjelia se comunica directamente con la API en la nube de Renpho.';

  @override
  String get couldNotSendSmsCheck =>
      'No se pudo enviar el SMS. Revisa tu número de teléfono y tu conexión a internet.';

  @override
  String get theEmailIsUsedFor =>
      'El correo se usa para firmar las solicitudes de forma segura y no se envía a los servidores de Suunto.';

  @override
  String get suuntoUsesSmsVerificationSame =>
      'Suunto usa verificación por SMS (igual que la app de Suunto). Se enviará un PIN de un solo uso a tu teléfono. Tus credenciales se guardan cifradas solo en el dispositivo.';

  @override
  String get tellUsAboutYourRace =>
      'Cuéntanos sobre tu carrera y tu horario. Fjelia crea tu plan ahora y deduce tu nivel de tus actividades pasadas (Garmin, Suunto, Polar, COROS, Apple Salud) cuando se descarguen.';

  @override
  String get noAccountConnectedSoFjelia =>
      'No hay ninguna cuenta conectada, así que Fjelia no tiene historial del que aprender. Conecta Garmin, Suunto, Polar, COROS o Apple Salud y decidirá tu entrenamiento real.';

  @override
  String get yourPastActivitiesAreStill =>
      'Tus actividades pasadas aún se están importando. Puedes crear tu plan ahora: se afinará automáticamente cuando termine la importación.';

  @override
  String get buildingYourPlan => 'Creando tu plan…';

  @override
  String get saveContinue => 'Guardar y continuar';

  @override
  String get addYourMainPriorityA =>
      'Añade tu carrera principal (prioridad A). El plan se periodiza hacia ella: base, desarrollo, pico y puesta a punto.';

  @override
  String get noMeasurementsYet => 'Aún no hay mediciones';

  @override
  String get date => 'Fecha';

  @override
  String deepSleepIsBelowOptimal(Object round) {
    return 'El sueño profundo está por debajo del óptimo ($round %). Evita el alcohol y las comidas copiosas 3 h antes de acostarte.';
  }

  @override
  String get finishWithSetsOpen => '¿Terminar con series abiertas?';

  @override
  String get completeThePlannedWorkout =>
      '¿Completar el entrenamiento planificado?';

  @override
  String get marksThePlannedSessionAs =>
      'Marca la sesión planificada como hecha con este entrenamiento.';

  @override
  String get discardThisWorkout => '¿Descartar este entrenamiento?';

  @override
  String get removesTheWorkoutAndEvery =>
      'Elimina el entrenamiento y cada serie registrada en él.';

  @override
  String assistanceName(Object name) {
    return 'Asistencia ($name)';
  }

  @override
  String get enterSecondsOrMSs => 'Introduce segundos o m:ss.';

  @override
  String get enterTheLoadAsA => 'Introduce la carga como número.';

  @override
  String get loadCannotBeNegative => 'La carga no puede ser negativa.';

  @override
  String get enterTheEffortValue => 'Introduce el valor de esfuerzo.';

  @override
  String get nameTheExercise => 'Pon nombre al ejercicio.';

  @override
  String get atLeastOneImplement => 'Al menos un implemento.';

  @override
  String get anIncrementMustBePositive => 'Un incremento debe ser positivo.';

  @override
  String get enterAPositiveStep => 'Introduce un incremento positivo.';

  @override
  String get repsInReserve => 'Repeticiones en reserva';

  @override
  String get loadPerImplement => 'Carga por implemento';

  @override
  String get restAfterThisSet => 'Descanso tras esta serie';

  @override
  String get enterHowLongTheSet => 'Introduce cuánto duró la serie.';

  @override
  String get repsDonePerSide => 'Repeticiones hechas por lado';

  @override
  String plannedRepminRepmax(Object repMin, Object repMax) {
    return 'Previsto $repMin–$repMax';
  }

  @override
  String get restTakenBeforeTheNext =>
      'Descanso tomado antes de la siguiente serie';

  @override
  String get equipment => 'Equipo';

  @override
  String get implementsUsedTogether => 'Implementos usados juntos';

  @override
  String get smallestLoadStepOptional =>
      'Incremento de carga mínimo (opcional)';

  @override
  String get theSmallestChangeYourPlates =>
      'El cambio más pequeño que permiten tus discos, mancuernas o máquina, recordado para este equipo.';

  @override
  String get loadStep => 'Incremento de carga';

  @override
  String get finishWithIncompleteData => '¿Terminar con datos incompletos?';

  @override
  String get leaveWithoutSaving => '¿Salir sin guardar?';

  @override
  String get theLastChangeCouldNot => 'No se pudo guardar el último cambio.';

  @override
  String get comparedWithAPlanChosen =>
      'Comparado con un plan elegido después del entrenamiento. Los valores planificados son orientativos, no resultados.';

  @override
  String get lastSet => 'Última serie';

  @override
  String get templateName => 'Nombre de la plantilla';

  @override
  String get betweenExercises => 'Entre ejercicios';

  @override
  String get betweenRounds => 'Entre rondas';

  @override
  String get discardChanges => '¿Descartar los cambios?';

  @override
  String get yourEditsToThisWorkout =>
      'Tus cambios en este entrenamiento no están guardados.';

  @override
  String get estimatedDuration => 'Duración estimada';

  @override
  String get workingSets => 'Series de trabajo';

  @override
  String get estimatedExternalVolume => 'Volumen externo estimado';

  @override
  String loadRaisedFromUnitTo(Object unit, Object unit2, Object ruleVersion) {
    return 'Carga aumentada de $unit a $unit2 tras tu revisión (regla v$ruleVersion).';
  }

  @override
  String get thePlannedWorkoutHasNo =>
      'El entrenamiento planificado no tiene ejercicios que registrar.';

  @override
  String get completedSets => 'Series completadas';

  @override
  String get knownExternalVolume => 'Volumen externo conocido';

  @override
  String get updateStrengthSessions2 => '¿Actualizar las sesiones de fuerza?';

  @override
  String get upcomingSessionsArePlannedAgain =>
      'Las próximas sesiones se planifican de nuevo desde hoy: la fuerza sigue tus objetivos de carrera cada día de fuerza, con sesiones variadas. Los entrenamientos completados y omitidos se conservan; los ejercicios que cambiaste en una próxima sesión de fuerza se sustituyen.';

  @override
  String get thisSessionUsesAnEarlier =>
      'Esta sesión usa una plantilla de fuerza anterior. Los planes actualizados varían la fuerza según la fase y el objetivo de carrera y usan cada día de fuerza.';

  @override
  String get estimated1rmUsesEpleyAnd =>
      'El 1RM estimado usa Epley y Brzycki en series de trabajo completadas de 1–10 repeticiones con carga conocida y se muestra como el rango entre ambos. Es una estimación, no un máximo comprobado.';

  @override
  String get localWeather => 'Tiempo local';

  @override
  String get today => 'Hoy';

  @override
  String get low => 'Bajo';

  @override
  String get moderate => 'Moderado';

  @override
  String get overcast => 'Nublado';

  @override
  String get partlyCloudy => 'Parcialmente nublado';

  @override
  String collapseName(Object name) {
    return 'Contraer $name';
  }

  @override
  String get variableLoads => 'Cargas variables';

  @override
  String
  ruleVstrengthprogressionruleversionTheLastStrengthprogressionminsessions(
    Object strengthProgressionRuleVersion,
    Object strengthProgressionMinSessions,
    Object reason,
  ) {
    return 'Regla v$strengthProgressionRuleVersion: las últimas $strengthProgressionMinSessions sesiones comparables, cada serie en el tope de su objetivo de repeticiones, con esfuerzo registrado y no más duro de lo previsto. $reason';
  }

  @override
  String get stepOnYourScaleBefore => 'Súbete a la báscula antes de buscar';

  @override
  String get scanning => 'Buscando…';

  @override
  String get pair => 'Vincular';

  @override
  String get selectYourAktiiaPWristband =>
      'Selecciona tu pulsera AKTIIA P…. Colócala en el cargador para despertarla si no aparece.';

  @override
  String get measurementInterruptedWhileTheApp =>
      'Medición interrumpida mientras la app estaba en segundo plano. Repítela.';

  @override
  String get noRecentRrDataWith =>
      'Sin datos RR recientes con buen contacto. Revisa la banda y repite la medición.';

  @override
  String get settlingStayStill => 'Estabilizando · quédate quieto';

  @override
  String get deleteSpotHrvMeasurement =>
      '¿Eliminar la medición de VFC puntual?';

  @override
  String get thisRemovesTheRecordingAnd =>
      'Esto elimina la grabación y sus intervalos RR sin procesar.';

  @override
  String get appleHealthStoppedAnsweringSo =>
      'Apple Salud dejó de responder, así que Fjelia lo desconectó y ya no lee ni escribe datos de salud.\n\nPermite de nuevo a Fjelia en Ajustes → Salud → Acceso a datos y dispositivos → Fjelia y vuelve a conectar Apple Salud.';

  @override
  String get thisRemovesTheSelectedGrip =>
      'Esto elimina la medición de fuerza de agarre seleccionada.';

  @override
  String get hideReminderDiagnostics => 'Ocultar diagnóstico de recordatorios';

  @override
  String get loading => 'Cargando…';

  @override
  String get touchTheChartForDetails => 'Toca el gráfico para ver detalles';

  @override
  String get indoor => 'Interior';

  @override
  String get road => 'Carretera';

  @override
  String get technical => 'Técnico';

  @override
  String get snow => 'Nieve';

  @override
  String get pool => 'Piscina';

  @override
  String get openWater => 'Aguas abiertas';

  @override
  String get ambientTemperatureC => 'Temperatura ambiente °C';

  @override
  String carryAboutGelsGelsGelcarbs(
    Object gels,
    Object gelCarbs,
    Object bottles,
    Object bottleMl,
    Object drinkCarbs,
  ) {
    return 'Lleva unos $gels geles ($gelCarbs g de carbohidratos cada uno) + $bottles × botellas de $bottleMl ml. $drinkCarbs g de carbohidratos proceden del polvo de bebida.';
  }

  @override
  String get intakeNotRecorded => 'Ingesta no registrada';

  @override
  String get loggingDeclinedIntakeUnknown =>
      'Registro rechazado: ingesta desconocida';

  @override
  String get confirmedNoIntake => 'Confirmado: sin ingesta';

  @override
  String get draft => 'Borrador · ';

  @override
  String get actualIntakePerServing => 'Ingesta real · por ración';

  @override
  String get minuteIntoWorkoutDuringOnly =>
      'Minuto del entrenamiento (solo durante, opcional)';

  @override
  String get sodiumMgServingNotSalt => 'Sodio mg / ración (no sal)';

  @override
  String get comfortable => 'Cómodo';

  @override
  String get mildSymptoms => 'Síntomas leves';

  @override
  String get moderateSymptoms => 'Síntomas moderados';

  @override
  String get severeSymptoms => 'Síntomas graves';

  @override
  String get personalNutritionSettings => 'Ajustes personales de nutrición';

  @override
  String get practisedCarbohydrateToleranceGH =>
      'Tolerancia a carbohidratos entrenada g/h (hasta 120)';

  @override
  String get exportTheMonthlyReportAs =>
      'Exporta el informe mensual como PDF en la app de Hilo y elígelo aquí. Solo se importan las mediciones; el nombre, el correo y los datos corporales del informe se ignoran.';

  @override
  String get nothingNewAllReadingsWere =>
      'Nada nuevo: todas las mediciones ya estaban guardadas.';

  @override
  String get historyImportIncomplete => 'Importación del historial incompleta';

  @override
  String get youCanKeepUsingFjelia =>
      'Puedes seguir usando Fjelia, pero mantenla abierta: iOS pausa la importación cuando la app está en segundo plano y continúa la próxima vez que la abras. Tu plan se calibra al terminar la importación.';

  @override
  String get addYourBirthYearIn =>
      'Añade tu año de nacimiento en Ajustes → Perfil para ver tu estimación.';

  @override
  String get fitnessAge => 'Edad de forma';

  @override
  String get estLifespan => 'Esperanza de vida est.';

  @override
  String get delta => 'Diferencia';

  @override
  String couldNotOpenKey(Object key) {
    return 'No se pudo abrir $key';
  }

  @override
  String get appleIntelligenceIsNotAvailable =>
      'Apple Intelligence no está disponible en este dispositivo. Usa Free AI o elige otro proveedor.';

  @override
  String get personalisedMorningLunchAfternoonEvening =>
      'Resumen personalizado de mañana, mediodía, tarde y noche';

  @override
  String get enterASubject => 'Introduce un asunto.';

  @override
  String get message => 'Mensaje';

  @override
  String get enterAMessageOfAt =>
      'Introduce un mensaje de al menos 10 caracteres.';

  @override
  String get garminConnect => 'Garmin Connect';

  @override
  String get hiloBloodPressure => 'Hilo (presión arterial)';

  @override
  String get renphoBodyScale => 'Renpho (báscula corporal)';

  @override
  String get hiloPodCuff => 'Hilo Pod / brazalete';

  @override
  String disconnectLabel(Object label) {
    return '¿Desconectar $label?';
  }

  @override
  String get yourSavedMeasurementsWillRemain =>
      'Tus mediciones guardadas permanecerán en este dispositivo.';

  @override
  String get notEnoughRecentHeartRate =>
      'No hay suficientes datos recientes de frecuencia cardíaca para ajustar las zonas.';

  @override
  String get aerobicBase => 'Base aeróbica';

  @override
  String get tempo => 'Tempo';

  @override
  String get lactateThreshold => 'Umbral de lactato';

  @override
  String get birthYearHeightWaist => 'Año de nacimiento, altura, cintura';

  @override
  String get enterAValidValue => 'Introduce un valor válido';

  @override
  String get birthYear => 'Año de nacimiento';

  @override
  String get height => 'Altura';

  @override
  String get waist => 'Cintura';

  @override
  String get yearsSinceQuit => 'Años desde que lo dejaste';

  @override
  String get cigarettesPerDay => 'Cigarrillos al día';

  @override
  String get standardDrinksPerMonth => 'Bebidas estándar al mes';

  @override
  String get enterAValidNumber => 'Introduce un número válido';

  @override
  String get enterARaceName => 'Introduce el nombre de la carrera';

  @override
  String get useHMmOrH =>
      'Usa h:mm o h:mm:ss, un tiempo que realmente podrías correr';

  @override
  String get flexibleThePlanMayDrop =>
      'Flexible: el plan puede descartar este evento si choca con uno más importante.';

  @override
  String get selectARaceDate => 'Selecciona una fecha de carrera';

  @override
  String thatIsTenTimesOr(Object likely) {
    return 'Es diez veces (o una décima parte de) los $likely km habituales. ¿Usar $likely km en su lugar?';
  }

  @override
  String get addGoal => 'Añadir objetivo';

  @override
  String get restoreFailed => 'Error al restaurar';

  @override
  String get replaceLocalData => '¿Reemplazar los datos locales?';

  @override
  String get restoringThisBackupReplacesAll =>
      'Restaurar esta copia de seguridad sustituye todos los registros locales de salud y entrenamiento. Se conservan las credenciales de acceso existentes.';

  @override
  String get openingBackupZip => 'Abriendo el ZIP de la copia de seguridad';

  @override
  String get addAFutureRaceGoal =>
      'Añade primero un objetivo de carrera futuro.';

  @override
  String get deleteAllWorkouts2 => '¿Eliminar todos los entrenamientos?';

  @override
  String get thisDeletesPlannedWorkoutsOn =>
      'Esto elimina los entrenamientos planificados en este teléfono y en la plataforma de tu reloj conectado. Las actividades completadas se conservan.';

  @override
  String get regenerateWorkouts2 => '¿Regenerar los entrenamientos?';

  @override
  String get noRaceGoalsYetAdd =>
      'Aún no hay objetivos de carrera. Añade uno o sincroniza desde Garmin.';

  @override
  String get deleteRaceGoal => '¿Eliminar el objetivo de carrera?';

  @override
  String deletingFailedFailure(Object failure) {
    return 'Error al eliminar: $failure';
  }

  @override
  String allPlannedWorkoutsDeletedRemoved(Object removed) {
    return 'Se eliminaron todos los entrenamientos planificados. Eliminados de tus plataformas: $removed.';
  }

  @override
  String usingCurrentLocationTostringasfixedTostringasfixed2(
    Object toStringAsFixed,
    Object toStringAsFixed2,
  ) {
    return 'Usando la ubicación actual: $toStringAsFixed, $toStringAsFixed2';
  }

  @override
  String get typeSleep => 'Sueño';

  @override
  String get typeBloodPressure => 'Presión arterial';

  @override
  String get addHiloBpReportPdf => 'Añadir informe de presión Hilo (PDF)';

  @override
  String get hiloCuffBle => 'Brazalete Hilo (BLE)';

  @override
  String get typeSpo2 => 'SpO₂ / pulsioxímetro';

  @override
  String get typeWeightScale => 'Báscula de peso';

  @override
  String get polarH10HrvMeasurement => 'Medición de VFC con Polar H10';

  @override
  String samplingWouldStartMinutes(Object minutes) {
    return 'El muestreo empezaría unos $minutes min después de terminar el entrenamiento.';
  }

  @override
  String samplingStartedMinutes(Object minutes) {
    return 'El muestreo empezó $minutes min después de terminar el entrenamiento.';
  }

  @override
  String get unknown => 'Desconocido';

  @override
  String get before => 'Antes';

  @override
  String get during => 'Durante';

  @override
  String get after => 'Después';

  @override
  String get enumWarmUp => 'Calentamiento';

  @override
  String get enumWorking => 'De trabajo';

  @override
  String get enumBackOff => 'Back-off';

  @override
  String get enumTechnique => 'Técnica';

  @override
  String get enumExternalLoad => 'Carga externa';

  @override
  String get enumBandResistance => 'Banda / resistencia';

  @override
  String get enumTotalLoad => 'Carga total';

  @override
  String get enumPerImplement => 'Por implemento';

  @override
  String get enumOneImplement => 'Un implemento';

  @override
  String get enumBothSides => 'Ambos lados';

  @override
  String get enumAlternatingTotalReps => 'Alterno, repeticiones totales';

  @override
  String get enumPartial => 'Parcial';

  @override
  String get enumFailed => 'Fallida';

  @override
  String get enumStraightSets => 'Series tradicionales';

  @override
  String get enumSuperset => 'Superserie';

  @override
  String get enumCircuit => 'Circuito';

  @override
  String get enumRir => 'RIR';

  @override
  String get enumRpe110 => 'RPE 1–10';

  @override
  String get enumBeforeTraining => 'Antes del entrenamiento';

  @override
  String get enumAfterTraining => 'Después del entrenamiento';

  @override
  String get enumResting => 'En reposo';

  @override
  String get enumSeated => 'Sentado';

  @override
  String get enumLyingDown => 'Tumbado';

  @override
  String get duringRoutineGelsAreNot =>
      'Durante: no hacen falta geles de rutina en esta sesión corta/fácil. Bebe según la sed.';

  @override
  String get duringSpreadCarbohydrateAndDrinks =>
      'Durante: reparte los carbohidratos y las bebidas en tomas pequeñas y regulares. Cuenta los carbohidratos de la bebida en el mismo total que geles y comida.';

  @override
  String get fluidIsAnEditableStarting =>
      'Los líquidos son una estimación inicial editable, no una cuota. Guíate por la sed, la ingesta habitual y las pérdidas de sudor medidas; no fuerces más agua.';

  @override
  String get afterHaveCarbohydrateAndA =>
      'Después: toma carbohidratos y una comida con proteínas. Prioriza la recuperación y la rehidratación si hay otra sesión pronto.';

  @override
  String get swimmingPlaceALabelledBottle =>
      'Natación: deja una botella etiquetada en el borde de la piscina y aprovecha las pausas entre series para beber o alimentarte. Las condiciones de la piscina pueden diferir del tiempo exterior.';

  @override
  String get runningCarryAccessibleGelsFlasks =>
      'Carrera: lleva geles/flasks accesibles o planifica el avituallamiento en los puestos; practica los mismos productos y tiempos antes de competir.';

  @override
  String get servingSizesAndToleranceMust =>
      'Los tamaños de ración y la tolerancia deben ser positivos.';

  @override
  String get enterFiniteNonNegativeMeasurements =>
      'Introduce mediciones finitas y no negativas.';

  @override
  String get targetsMustBeFiniteAnd =>
      'Los objetivos deben ser finitos y no negativos.';

  @override
  String get conditionsMustBeFiniteOr =>
      'Las condiciones deben ser finitas o desconocidas.';

  @override
  String get humidityMustBeBetween0 => 'La humedad debe estar entre 0 y 100 %.';

  @override
  String get noIntakeCannotIncludeFood =>
      '«Sin ingesta» no puede incluir comida ni bebidas.';

  @override
  String get addAnItemOrConfirm =>
      'Añade un elemento o confirma que no tomaste nada.';

  @override
  String get eachIntakeNeedsAProduct =>
      'Cada ingesta necesita un producto y un momento válido.';

  @override
  String get quantityMustBePositive => 'La cantidad debe ser positiva.';

  @override
  String get thisActivityNoLongerExists => 'Esta actividad ya no existe.';

  @override
  String get practisedCarbohydrateToleranceMustNot =>
      'La tolerancia a carbohidratos entrenada no debe superar 120 g/h.';

  @override
  String get measuredSweatRateMustBe =>
      'La tasa de sudoración medida debe ser positiva o dejarse desconocida.';

  @override
  String get increasePractisedToleranceInNutrition =>
      'Aumenta la tolerancia entrenada en los ajustes de nutrición antes de elegir un objetivo mayor.';

  @override
  String get fluidTargetExceedsYourMeasured =>
      'El objetivo de líquidos supera tu tasa de sudoración medida. Revisa la medición o el objetivo.';

  @override
  String get elapsedWorkoutTimeMustBe =>
      'El tiempo de entrenamiento transcurrido debe ser positivo o dejarse en blanco.';

  @override
  String get intakeAmountsMustBeFinite =>
      'Las cantidades de ingesta deben ser finitas y no negativas.';

  @override
  String get selectedStrategyUnavailableChooseAnother =>
      'La estrategia seleccionada no está disponible. Elige otra estrategia o ninguna comparación.';

  @override
  String get recordYourWorkoutNutrition =>
      'Registra tu nutrición del entrenamiento';

  @override
  String get addTheFoodAndFluids =>
      'Añade la comida y los líquidos que realmente tomaste en el historial de la actividad.';

  @override
  String get logIntake => 'Registrar ingesta';

  @override
  String nutritionReminderTitle(String name) {
    return 'Nueva actividad: $name';
  }

  @override
  String get nutritionReminderBody => 'Añade lo que has comido y bebido.';

  @override
  String get nutritionReminderHrvHint =>
      'Aún no has medido tu VFC tras el entrenamiento.';

  @override
  String get in30Minutes => 'En 30 minutos';

  @override
  String get loadSuggestionsCoverStraightSets =>
      'Las sugerencias de carga solo se aplican a series tradicionales con repeticiones.';

  @override
  String needsStrengthprogressionminsessionsRecordedSessionsOf(
    Object strengthProgressionMinSessions,
  ) {
    return 'Necesita $strengthProgressionMinSessions sesiones registradas de este ejercicio.';
  }

  @override
  String get recentHistoryIsTooOld =>
      'El historial reciente es demasiado antiguo para una sugerencia.';

  @override
  String get theLastSessionDidNot =>
      'La última sesión no usó una única carga conocida.';

  @override
  String get theLoadChangedBetweenThe =>
      'La carga cambió entre las sesiones recientes.';

  @override
  String get notEverySetReachedThe =>
      'No todas las series alcanzaron el tope de su objetivo de repeticiones.';

  @override
  String get recordEffortRirOrRpe =>
      'Registra el esfuerzo (RIR o RPE) en la última serie para recibir sugerencias.';

  @override
  String get recentSetsWereHarderThan =>
      'Las series recientes fueron más duras de lo previsto.';

  @override
  String get thisWorkoutAlreadyHasIts =>
      'Este entrenamiento ya tiene su propia carga; se queda como está.';

  @override
  String get yourRecentSetsMetThe =>
      'Tus series recientes cumplieron la regla de progresión. Define el incremento de carga más pequeño de este equipo para revisar una carga.';

  @override
  String get thisWorkoutNoLongerExists => 'Este entrenamiento ya no existe.';

  @override
  String thisStrengthPlanCannotBe(Object message) {
    return 'Este plan de fuerza no se puede leer ($message).';
  }

  @override
  String get thisStrengthPlanCannotBe2 =>
      'Este plan de fuerza no se puede leer.';

  @override
  String get addAtLeastOneExercise => 'Añade al menos un ejercicio.';

  @override
  String get thisWorkoutWasChangedElsewhere =>
      'Este entrenamiento se cambió en otro lugar. Tus cambios se conservan; recarga para ver la versión más reciente.';

  @override
  String get thePlanThisWorkoutIs =>
      'El plan con el que se compara este entrenamiento no se puede leer.';

  @override
  String get thisLogWasChangedElsewhere =>
      'Este registro se cambió en otro lugar. Tus entradas se conservan; recarga para ver la versión más reciente.';

  @override
  String get thisZipIsNotA =>
      'Este ZIP no es una copia de seguridad de Fjelia compatible.';

  @override
  String get theBackupDatabaseIsDamaged =>
      'La base de datos de la copia de seguridad está dañada.';

  @override
  String get invalidBackupData => 'Datos de copia de seguridad no válidos.';

  @override
  String get backupTablesDoNotMatch =>
      'Las tablas de la copia de seguridad no coinciden.';

  @override
  String get invalidBackupColumns =>
      'Columnas de copia de seguridad no válidas.';

  @override
  String get migratingOriginalAppBackup =>
      'Migrando la copia de seguridad de la app original';

  @override
  String get theOriginalBackupIsMissing =>
      'Faltan tablas necesarias en la copia de seguridad original.';

  @override
  String get backupFormatOrDatabaseVersion =>
      'El formato de la copia de seguridad o la versión de la base de datos no coincide.';

  @override
  String get restoringRecords => 'Restaurando registros';

  @override
  String get restoringSettings => 'Restaurando ajustes';

  @override
  String get restoreComplete => 'Restauración completada';

  @override
  String get effortMustBeANumber => 'El esfuerzo debe ser un número.';

  @override
  String get theDurationEstimateMustBe =>
      'La estimación de duración debe ser positiva.';

  @override
  String get restCannotBeNegative => 'El descanso no puede ser negativo.';

  @override
  String get enterTheRepetitionsDoneThe =>
      'Introduce las repeticiones realizadas; el plan tiene un rango.';

  @override
  String get enterTheLoadThePlan =>
      'Introduce la carga; el plan no tiene ninguna.';

  @override
  String get enterTheResistanceThePlan =>
      'Introduce la resistencia; el plan no tiene ninguna.';

  @override
  String get poorSensorContact => 'Mal contacto del sensor';

  @override
  String get moreThan25FromLocal => 'A más del 25 % de la mediana local';

  @override
  String get workoutNutrition => 'Nutrición del entrenamiento';

  @override
  String get postWorkoutFoodAndFluid =>
      'Recordatorio del registro de comida y líquidos tras el entrenamiento';

  @override
  String get postTrainingHrvMeasurementReminder =>
      'Recordatorio de medición de VFC tras el entrenamiento';

  @override
  String get rirRunsFrom0To => 'RIR va de 0 a 10+.';

  @override
  String get rpeRunsFrom1To => 'RPE va de 1 a 10.';

  @override
  String get repetitionsCannotBeNegative =>
      'Las repeticiones no pueden ser negativas.';

  @override
  String get timedWorkMustBeLonger =>
      'El trabajo cronometrado debe durar más de cero segundos.';

  @override
  String get chooseRepetitionsOrTimedWork =>
      'Elige repeticiones o trabajo cronometrado, no ambos.';

  @override
  String get loadMustBeAFinite =>
      'La carga debe ser un número finito y no negativo.';

  @override
  String get durationCannotBeNegative => 'La duración no puede ser negativa.';

  @override
  String get hrTimeline => 'Línea de tiempo de FC';

  @override
  String get dayTrainingLoad => 'Carga de entrenamiento diaria';

  @override
  String get weekdayComparison => 'Comparación por día de la semana';

  @override
  String get weeklyTrainingLoad => 'Carga de entrenamiento semanal';

  @override
  String get zonePolarization => 'Polarización de zonas';

  @override
  String get elevationOverview => 'Resumen de desnivel';

  @override
  String get trainingMonitor => 'Monitor de entrenamiento';

  @override
  String get formAtlCtlTsb => 'Forma ATL / CTL / TSB';

  @override
  String get trainingPlanProgress => 'Progreso del plan de entrenamiento';

  @override
  String get rhrSleep => 'FC en reposo (sueño)';

  @override
  String get hrvSleep => 'VFC (sueño)';

  @override
  String get spo2Sleep => 'SpO₂ (sueño)';

  @override
  String get respRate => 'Frecuencia respiratoria';

  @override
  String get stress => 'Estrés';

  @override
  String get skinTemp => 'Temperatura de la piel';

  @override
  String get steps => 'Pasos';

  @override
  String get tonightsSleep => 'Necesidad de sueño';

  @override
  String get activityLog => 'Registro de actividad';

  @override
  String get activityLog2 => 'Registro de actividad';

  @override
  String get history2 => 'HISTORIAL';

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
  String get heatAcclimation2 => 'ACLIMATACIÓN AL CALOR';

  @override
  String score(Object score) {
    return '$score%';
  }

  @override
  String get elevation => 'DESNIVEL';

  @override
  String get t12WeekHistory => 'HISTORIAL DE 12 SEMANAS';

  @override
  String get zonePolarization2 => 'POLARIZACIÓN DE ZONAS';

  @override
  String get t5WeekHistory => 'HISTORIAL DE 5 SEMANAS';

  @override
  String get easy => 'FÁCIL %';

  @override
  String withzonesOfRecordedActivitiesWith(Object withZones, Object recorded) {
    return '$withZones de $recorded actividades con datos de zonas de FC';
  }

  @override
  String fromsamplesReconstructedFromRecordedHr(Object fromSamples) {
    return '$fromSamples reconstruidas a partir de las muestras de FC registradas';
  }

  @override
  String get easyZ12ModerateZ3 => 'Fácil: Z1–2 · Moderado: Z3 · Duro: Z4–5';

  @override
  String get activitiesWithoutHrZoneData =>
      'Las actividades sin datos de zonas de FC se excluyen de los porcentajes.';

  @override
  String avgAverageUnit(Object average, Object unit) {
    return 'PROM $average $unit';
  }

  @override
  String get weekdayComparison2 => 'COMPARACIÓN POR DÍA DE LA SEMANA';

  @override
  String get trainingPlanProgress2 => 'PROGRESO DEL PLAN DE ENTRENAMIENTO';

  @override
  String weekCurrentweekDurationinweeks(
    Object currentWeek,
    Object durationInWeeks,
  ) {
    return 'Semana $currentWeek / $durationInWeeks';
  }

  @override
  String get t30MinTimeTrialLt2 => 'CONTRARRELOJ DE 30 MIN – LT2';

  @override
  String get run30MinutesAtThe =>
      'Corre 30 minutos al máximo esfuerzo que puedas sostener: controlado, sin esprintar. Entra progresivamente en el esfuerzo; no salgas demasiado rápido. El ritmo y la FC medios de los últimos 20 minutos son tu LT2.';

  @override
  String get recordAsANormalOutdoor =>
      'Regístralo como una carrera normal al aire libre. Inicia tu reloj, anota la hora y corre 30 min a ritmo de competición.';

  @override
  String get t50MinTotalFlatCourse =>
      '~50 min en total · recorrido llano · no después de un entrenamiento duro';

  @override
  String get doNotStartTooFast =>
      'No salgas demasiado rápido. Busca parciales regulares.';

  @override
  String get theAppAveragesHrAnd =>
      'La app promedia la FC y el ritmo de los últimos 20 minutos de la prueba, tras el calentamiento y los primeros 10 minutos. Selecciona la actividad registrada en Calcular.';

  @override
  String get lt2Pace => 'RITMO LT2';

  @override
  String get activityRunningEnoughTimeFor =>
      'Actividad (carrera, tiempo suficiente para calentamiento + 30 min, con FC)';

  @override
  String get selectTheTtActivity => 'Selecciona la actividad de la prueba';

  @override
  String nameStartdate(Object name, Object startDate) {
    return '$name · $startDate';
  }

  @override
  String get warmUpBeforeTt => 'Calentamiento antes de la prueba';

  @override
  String roundMin(Object round) {
    return '$round min';
  }

  @override
  String get clearResults => 'Borrar resultados';

  @override
  String get heartRate2 => 'FRECUENCIA CARDÍACA';

  @override
  String get paceSecKmLowerIs => 'Ritmo (s/km – menor es más rápido)';

  @override
  String get thresholdsFitnessTests => 'Umbrales y pruebas de forma';

  @override
  String get lt1 => 'LT1';

  @override
  String get lt2 => 'LT2';

  @override
  String get voPace => 'Ritmo VO₂';

  @override
  String get ftp => 'FTP';

  @override
  String get setFtpManually => 'Definir FTP manualmente';

  @override
  String get calculateFromAnActivity => 'Calcular a partir de una actividad';

  @override
  String get setFtp => 'Definir FTP';

  @override
  String get ftpWatts => 'FTP (vatios)';

  @override
  String get ftpCyclingThresholdPower => 'FTP – POTENCIA UMBRAL EN CICLISMO';

  @override
  String get ftpHistory => 'HISTORIAL DE FTP';

  @override
  String get updateFromActivity => 'ACTUALIZAR DESDE ACTIVIDAD';

  @override
  String get tapAnActivityFtpBest =>
      'Toca una actividad – FTP = mejor potencia de 20 min × 0,95';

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
      'Ninguna salida con 20 minutos de muestras de potencia continuas.';

  @override
  String get enterFtpManually => 'Introducir FTP manualmente';

  @override
  String get selectTheTestActivity => 'Selecciona la actividad de la prueba';

  @override
  String get formAtlCtlTsb2 => 'FORMA · ATL / CTL / TSB';

  @override
  String get closeTrainingFormFullscreen =>
      'Cerrar la forma de entrenamiento a pantalla completa';

  @override
  String get expandTrainingForm => 'Ampliar la forma de entrenamiento';

  @override
  String get calculatedFromTheFirstAvailable =>
      'Calculado desde el primer registro de carga disponible. Los días sin carga registrada cuentan como cero; el entrenamiento anterior se desconoce.';

  @override
  String get trainingMonitor2 => 'MONITOR DE ENTRENAMIENTO';

  @override
  String get cyclingPowerZones => 'ZONAS DE POTENCIA EN CICLISMO';

  @override
  String get weeklyTrainingLoad2 => 'CARGA DE ENTRENAMIENTO SEMANAL';

  @override
  String get prevWeek => 'SEM. ANT.';

  @override
  String get bySport => 'POR DEPORTE';

  @override
  String get noActivitiesThisWeek => 'Sin actividades esta semana';

  @override
  String garminWorkoutScheduleddate(Object scheduledDate) {
    return 'Entrenamiento Garmin · $scheduledDate';
  }

  @override
  String get yourNote => 'Tu nota';

  @override
  String get askAiCoach => 'Preguntar a FjeliaAI';

  @override
  String get aiSettings => 'Ajustes de IA';

  @override
  String get askYourCoach => 'Pregunta a FjeliaAI…';

  @override
  String get sendMessage => 'Enviar mensaje';

  @override
  String get sendFeedbackOrReportA =>
      'Enviar comentarios o informar de un error';

  @override
  String get addMeasurement2 => 'Añadir medición';

  @override
  String get syncLabel2 => 'Sincronizar';

  @override
  String get syncToday => 'Sincronizar hoy';

  @override
  String get fullSync1Year => 'Sincronización completa · 1 año';

  @override
  String get fullSyncComplete => 'Sincronización completa · Completada';

  @override
  String get syncingYourData => 'Sincronizando tus datos…';

  @override
  String lLeftkgRRightkgKg2(Object leftKg, Object rightKg) {
    return 'I $leftKg  D $rightKg kg';
  }

  @override
  String weightKgFatBodyfatMuscle(
    Object weight,
    Object bodyFat,
    Object muscleMass,
  ) {
    return '$weight kg · Grasa $bodyFat % · Músculo $muscleMass kg';
  }

  @override
  String titleSportTolowercase(Object title, Object sport, Object toLowerCase) {
    return '$title, $sport, $toLowerCase';
  }

  @override
  String get weatherUnavailableTapToRetry =>
      'Tiempo no disponible · Toca para reintentar';

  @override
  String get weatherSetYourLocation => 'Tiempo · Define tu ubicación';

  @override
  String get t7DayForecast => 'PREVISIÓN A 7 DÍAS';

  @override
  String get minMax => 'mín/máx';

  @override
  String get rainMm2 => 'lluvia mm';

  @override
  String get uvMax => 'UV máx.';

  @override
  String get kmH => 'km/h';

  @override
  String alt(Object alt) {
    return '→ $alt';
  }

  @override
  String raceGoalsLength(Object length) {
    return 'Objetivos de carrera · $length';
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
  String get weeks2 => 'semanas';

  @override
  String get upcoming => 'PRÓXIMOS';

  @override
  String lengthMoreDays(Object length) {
    return '+ $length días más';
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
      '○ Planificado   ● Completado   ✕ Omitido';

  @override
  String get heartRate3 => 'Frecuencia cardíaca';

  @override
  String get watts => 'Vatios';

  @override
  String theStepsAddUpTo(Object total, Object plannedDurationMin) {
    return 'Los pasos suman $total; el plan cuenta $plannedDurationMin min.';
  }

  @override
  String get typicalSplitForThisKind =>
      'Reparto típico para este tipo de sesión; no hay pasos para calcularlo.';

  @override
  String labelGetsEachExerciseWith(Object label) {
    return '$label recibe cada ejercicio con sus series, repeticiones y cargas. Los rangos de repeticiones, el esfuerzo y el tempo se quedan en Fjelia.';
  }

  @override
  String get markAsRest => 'Marcar como descanso';

  @override
  String get changeSport => 'Cambiar deporte';

  @override
  String get replacementSport => 'Deporte de sustitución';

  @override
  String get replacementLoadNote =>
      'Se mantienen la duración, las zonas de frecuencia cardíaca previstas y el objetivo de carga. Los objetivos de ritmo y potencia se adaptan al nuevo deporte.';

  @override
  String replacementCalendarNote(String platforms) {
    return 'El entrenamiento original se eliminará de estos calendarios de entrenamiento: $platforms.';
  }

  @override
  String get applySportChange => 'Planificar entrenamiento de sustitución';

  @override
  String get restoreWorkout => 'Restaurar entrenamiento';

  @override
  String get skipThisWorkout => '¿Omitir este entrenamiento?';

  @override
  String get previousWeek => 'Semana anterior';

  @override
  String get backToThisWeek => 'Volver a esta semana';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get nextWeek => 'Semana siguiente';

  @override
  String get today2 => 'HOY';

  @override
  String get route => 'RUTA';

  @override
  String get feedback => 'Comentarios';

  @override
  String get plannedWorkout => 'Entrenamiento planificado';

  @override
  String get delete => 'Eliminar';

  @override
  String get chatAi => 'Chat con IA';

  @override
  String get trainingLoad => 'Carga de entrenamiento';

  @override
  String get dayTrainingLoad2 => 'CARGA DE ENTRENAMIENTO DIARIA';

  @override
  String get trimp => ' TRIMP';

  @override
  String scorebeforeScoreafter(Object scoreBefore, Object scoreAfter) {
    return '$scoreBefore → $scoreAfter';
  }

  @override
  String get temperatureOverTime => 'TEMPERATURA A LO LARGO DEL TIEMPO';

  @override
  String roundh(Object round) {
    return '${round}h';
  }

  @override
  String get timeInHrZones => 'Tiempo en zonas de FC';

  @override
  String get route2 => 'Ruta';

  @override
  String get start => 'Salida';

  @override
  String get gpx => 'GPX';

  @override
  String touppercasesubstringBriefing(Object toUpperCase, Object substring) {
    return 'Resumen de $toUpperCase$substring';
  }

  @override
  String get chatWithAiAboutThis => 'Chatear con la IA sobre este resumen';

  @override
  String get whyThisRecommendation => '¿Por qué esta recomendación?';

  @override
  String titleDateLabel(Object title, Object date, Object label) {
    return '$title, $date, $label';
  }

  @override
  String get previousDay => 'Día anterior';

  @override
  String get nextDay => 'Día siguiente';

  @override
  String get updating => 'Actualizando';

  @override
  String get resting => 'EN REPOSO';

  @override
  String get noTimedReadings => 'Sin lecturas con hora';

  @override
  String get avg => 'PROM';

  @override
  String get peak => 'PICO';

  @override
  String tolocalRoundmin(Object toLocal, Object round) {
    return '$toLocal · ${round}min';
  }

  @override
  String avgheartrateBpmAvg(Object avgHeartRate) {
    return '$avgHeartRate bpm prom.';
  }

  @override
  String get timeWeightedAverageOverRecorded =>
      'Promedio ponderado por tiempo de los periodos registrados. Los huecos sin lecturas se excluyen.';

  @override
  String get previousHeartRatePeriod =>
      'Periodo de frecuencia cardíaca anterior';

  @override
  String get nextHeartRatePeriod => 'Periodo de frecuencia cardíaca siguiente';

  @override
  String get avgHr => 'FC prom.';

  @override
  String get restingHr => 'FC en reposo';

  @override
  String get both => 'Ambos';

  @override
  String averagelabelFixedMs(Object averageLabel, Object fixed) {
    return '$averageLabel $fixed ms';
  }

  @override
  String get measureWithPolarH10 => 'Medir con Polar H10';

  @override
  String get ms => 'ms';

  @override
  String get noWorkoutInThisPeriod =>
      'Ningún entrenamiento de este periodo tiene un par antes/después comparable.';

  @override
  String textEachWorkoutCountsOnce(Object text) {
    return '$text. Cada entrenamiento cuenta una vez; esto describe tus pares, no los puntúa.';
  }

  @override
  String get workoutFinished => '¿Entrenamiento terminado?';

  @override
  String get yourWorkoutIsNotIn =>
      'Tu entrenamiento aún no está en Fjelia. Si terminó, indica cuándo y el recordatorio podrá seguir su final real. Si no, aparecerá cuando tu reloj se sincronice.';

  @override
  String get workoutFinished2 => 'Entrenamiento terminado';

  @override
  String get theWorkoutMustStartAfter =>
      'El entrenamiento debe empezar después de la medición y terminar después de su inicio, no en el futuro.';

  @override
  String daysDAvg(Object days) {
    return '$days D prom.';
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
  String get previousPeriod => 'Periodo anterior';

  @override
  String get nextPeriod => 'Periodo siguiente';

  @override
  String get overnightHrvReflectsRecoveryCompare =>
      'La VFC nocturna refleja la recuperación. Compara tus lecturas con tu propia línea base a lo largo del tiempo.';

  @override
  String get moveThisWorkout => 'MOVER ESTE ENTRENAMIENTO';

  @override
  String get pickDate => 'Elegir fecha';

  @override
  String movedFromMovedfrom(Object movedFrom) {
    return 'Movido desde $movedFrom';
  }

  @override
  String get hrvAroundThisWorkout => 'VFC en torno a este entrenamiento';

  @override
  String get measureAfterTraining => 'Medir después del entrenamiento';

  @override
  String get measureAgain => 'Medir de nuevo';

  @override
  String get explainWithAi => 'Explicar con IA';

  @override
  String beforeEndedPregapAheadOf(Object preGap) {
    return 'Antes terminó $preGap antes del inicio.';
  }

  @override
  String lengthFurtherMeasurementSAfter(Object length) {
    return '$length medición(es) adicional(es) tras este entrenamiento se conservan como observaciones extra.';
  }

  @override
  String get noHrvMeasurementRecordedAround =>
      'Sin medición de VFC registrada en torno a este entrenamiento.';

  @override
  String get measureHrv => 'Medir VFC';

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
      'Una descripción de este par, no una puntuación del entrenamiento.';

  @override
  String notEnoughComparableWorkoutsYet(Object eligible, Object need) {
    return 'Aún no hay suficientes entrenamientos comparables, $eligible de $need.';
  }

  @override
  String notEnoughComparableWorkoutsYet2(Object eligible, Object need) {
    return 'Aún no hay suficientes entrenamientos comparables ($eligible de $need).';
  }

  @override
  String yourEligibleSimilarWorkoutsTolocal(
    Object eligible,
    Object toLocal,
    Object toLocal2,
  ) {
    return 'Tus $eligible entrenamientos similares · $toLocal–$toLocal2';
  }

  @override
  String middleHalfQ1msToQ3ms(
    Object q1Ms,
    Object q3Ms,
    Object medianMs,
    Object delta,
  ) {
    return 'Mitad central de $q1Ms a $q3Ms ms · mediana $medianMs ms · este entrenamiento $delta ms';
  }

  @override
  String rpeI(Object i) {
    return 'RPE $i';
  }

  @override
  String get easy2 => 'fácil';

  @override
  String get allOut => 'A tope';

  @override
  String workoutProfileDescription(Object description) {
    return 'Perfil del entrenamiento: $description';
  }

  @override
  String get noActivitiesInThisPeriod => 'Sin actividades en este periodo';

  @override
  String get enableHeatAcclimationInTraining =>
      'Activa la aclimatación al calor en los ajustes de entrenamiento.';

  @override
  String get noElevationThisWeek => 'Sin desnivel esta semana';

  @override
  String get noActivitiesSynced => 'Sin actividades sincronizadas';

  @override
  String get noHrZoneData => 'Sin datos de zonas de FC';

  @override
  String get easyJogGetHrElevated => 'Trote suave: sube la FC, piernas sueltas';

  @override
  String get fastestSustainablePaceLikeA =>
      'Ritmo sostenible más rápido: como una carrera de 30 min';

  @override
  String get walkCardiacRecovery => 'Caminar: recuperación cardíaca';

  @override
  String get selectTheTtActivityFirst =>
      'Selecciona primero la actividad de la prueba.';

  @override
  String get calculating => 'Calculando…';

  @override
  String get calculateLt2 => 'Calcular LT2';

  @override
  String get enterFtpBetween30And => 'Introduce una FTP entre 30 y 1000 W.';

  @override
  String get aerobicThreshold => 'Umbral aeróbico';

  @override
  String get functionalThresholdPower => 'Potencia umbral funcional';

  @override
  String get estimated => 'Estimado';

  @override
  String get afterWarmingUpRunFive =>
      'Tras calentar, corre cinco minutos a tu máximo esfuerzo sostenible. Registra la carrera con datos de velocidad o distancia.';

  @override
  String get recordAtLeast40Minutes =>
      'Registra al menos 40 minutos de carrera constante a esfuerzo constante. La prueba compara la frecuencia cardíaca en cada mitad para estimar la deriva aeróbica.';

  @override
  String get theFastestFiveMinuteWindow =>
      'La ventana de cinco minutos más rápida da tu ritmo de VO2max.';

  @override
  String get noResultYet => 'Aún sin resultado';

  @override
  String get calculateVo2maxPace => 'Calcular ritmo de VO2max';

  @override
  String get calculateLt1 => 'Calcular LT1';

  @override
  String get loading2 => 'Cargando';

  @override
  String get unavailable => 'No disponible';

  @override
  String get noTrainingHistory => 'Sin historial de entrenamiento';

  @override
  String get fitnessCtl => 'Forma física (CTL)';

  @override
  String get fatigueAtl => 'Fatiga (ATL)';

  @override
  String get formTsb => 'Frescura (TSB)';

  @override
  String get noHistory => 'Sin historial';

  @override
  String get fresh => 'Fresco';

  @override
  String get optimal => 'Óptimo';

  @override
  String get neutral => 'Neutral';

  @override
  String get tired => 'Cansado';

  @override
  String get veryFatigued => 'Muy fatigado';

  @override
  String get garminRunningVo2max => 'VO2max carrera Garmin';

  @override
  String get garminCyclingVo2max => 'VO2max ciclismo Garmin';

  @override
  String get aerobicThreshold2 => 'Umbral aeróbico';

  @override
  String driftDriftAt(Object drift, Object at) {
    return 'Deriva $drift % · $at';
  }

  @override
  String get activityHours => 'Horas de actividad';

  @override
  String get activityKm => 'Km de actividad';

  @override
  String get tap5MinuteMaxTest => 'Toca · prueba máxima de 5 min';

  @override
  String get setFtpToCalculatePower =>
      'Define la FTP para calcular las zonas de potencia';

  @override
  String get cyclingPowerZones2 => 'Zonas de potencia en ciclismo';

  @override
  String get setFtpToCalculatePower2 =>
      'Define la FTP para calcular las zonas de potencia.';

  @override
  String get endurance => 'Resistencia';

  @override
  String get threshold => 'Umbral';

  @override
  String get anaerobic => 'Anaeróbico';

  @override
  String get whatExplainsThisRise => '¿Qué explica este aumento?';

  @override
  String get whatExplainsThisDrop => 'Qué explica esta bajada';

  @override
  String get whatExplainsThisRise2 => 'Qué explica este aumento';

  @override
  String get editsAreKeptInFjelia =>
      'Los cambios se guardan en Fjelia como copia local para esta fecha. El entrenamiento en Garmin no cambia.';

  @override
  String get howDoIExecuteThis => '¿Cómo ejecuto este entrenamiento?';

  @override
  String shareHealthContextWithName(Object name) {
    return '¿Compartir el contexto de salud con $name?';
  }

  @override
  String get yourMessageAndAHealth =>
      'Tu mensaje y un resumen de salud/entrenamiento se enviarán a este proveedor de IA en la nube. Los nombres y el GPS se excluyen del resumen generado.';

  @override
  String get couldNotGetAReply =>
      'No se pudo obtener una respuesta. Revisa tus ajustes de IA e inténtalo de nuevo.';

  @override
  String get askAboutYourRecoveryTraining =>
      'Pregunta sobre tu recuperación, tu entrenamiento o el plan de hoy.';

  @override
  String get noSyncYet => 'Aún sin sincronizar';

  @override
  String lastSyncLastContext(Object last, Object context) {
    return 'Última sincronización: $last $context';
  }

  @override
  String get seasonWithTradeOffs => 'Temporada: con concesiones';

  @override
  String get seasonNeedsYourDecision => 'Temporada: necesita tu decisión';

  @override
  String get seasonCannotBeCombined => 'Temporada: no se puede combinar';

  @override
  String get seasonProvisional => 'Temporada: provisional';

  @override
  String get season => 'Temporada';

  @override
  String get allGoalsFit => 'Todos los objetivos encajan.';

  @override
  String goalTargetfinishsecondsgoal(Object targetFinishSeconds, Object goal) {
    return 'Objetivo $targetFinishSeconds$goal';
  }

  @override
  String estEstimateestimate2(Object estimate, Object estimate2) {
    return 'Est. $estimate$estimate2';
  }

  @override
  String doneDoneby(Object doneBy) {
    return 'Hecho · $doneBy';
  }

  @override
  String garminWorkoutWorkout(Object workout) {
    return 'Entrenamiento Garmin · $workout';
  }

  @override
  String get moveAnyway => '¿Mover de todos modos?';

  @override
  String get wattsNeedYourFtpSet =>
      'Los vatios necesitan tu FTP: defínela en Carga, Umbrales.';

  @override
  String get mainTargetInWattsFrom =>
      'Objetivo principal en vatios según tu FTP, la frecuencia cardíaca como guía.';

  @override
  String get mainTargetHeartRateWatts =>
      'Objetivo principal: frecuencia cardíaca; los vatios no están definidos en el reloj.';

  @override
  String get taperPhase => 'Fase de puesta a punto';

  @override
  String get recoverySession => 'Sesión de recuperación';

  @override
  String get closeToYourEvent => 'Cerca de tu evento';

  @override
  String get noWorkoutStructureAvailable =>
      'No hay estructura de entrenamiento disponible.';

  @override
  String get aerobic => 'Aeróbico';

  @override
  String get pushAgainToUpdateYour =>
      'Envía de nuevo para actualizar el calendario de tu reloj.';

  @override
  String workoutSentToLabel(Object label) {
    return 'Entrenamiento enviado a $label';
  }

  @override
  String get updating2 => 'Actualizando…';

  @override
  String pushToLabel(Object label) {
    return 'Enviar a $label';
  }

  @override
  String shareExerciseListForLabel(Object label) {
    return 'Compartir lista de ejercicios para $label';
  }

  @override
  String shareWorkoutForLabel(Object label) {
    return 'Compartir entrenamiento para $label';
  }

  @override
  String get whyNothingIsAddedTo =>
      '¿Por qué? No se añade nada para completarlo.';

  @override
  String get workout => 'Entrenamiento';

  @override
  String get recordedActivityLinkedToThis =>
      'Actividad registrada vinculada a este entrenamiento';

  @override
  String get matchedToTheRecordedWorkout =>
      'Emparejado con el inicio del entrenamiento registrado';

  @override
  String get matchedByWorkoutNameSport =>
      'Emparejado por nombre del entrenamiento, deporte y fecha';

  @override
  String get matchedBySportDateAnd =>
      'Emparejado por deporte, fecha y duración';

  @override
  String planPlannedminutesMin(Object plannedMinutes) {
    return 'Plan $plannedMinutes min';
  }

  @override
  String get maxHr => 'FC máx.';

  @override
  String get trainingLoad2 => 'Carga de entrenamiento';

  @override
  String get active => 'Activo';

  @override
  String get avgPace => 'Ritmo medio';

  @override
  String get avgSpeed => 'Velocidad media';

  @override
  String get avgPower => 'Potencia media';

  @override
  String get elevation2 => 'Desnivel';

  @override
  String get altitude => 'Altitud';

  @override
  String get explainMyHrvBeforeAnd =>
      'Explica mi VFC antes y después de este entrenamiento. ¿Qué es comparable, qué no y qué sigue siendo desconocido?';

  @override
  String get deleteActivity => '¿Eliminar la actividad?';

  @override
  String get removeThisActivityFromThe =>
      '¿Eliminar esta actividad? Seguirá eliminada aunque tus dispositivos vuelvan a sincronizar. Puedes restaurarla en Ajustes, en Eliminadas recientemente.';

  @override
  String get howDidThisSessionGo =>
      '¿Cómo fue esta sesión y qué significa para mis próximos días?';

  @override
  String currentFixedFixed2(Object fixed, Object fixed2) {
    return 'Actual $fixed, $fixed2';
  }

  @override
  String get setUpInTrainingSettings =>
      'Configúralo en los ajustes de entrenamiento';

  @override
  String get couldNotLoadHeatData =>
      'No se pudieron cargar los datos de calor – toca para ver detalles';

  @override
  String get loadingHeatHistory => 'Cargando historial de calor…';

  @override
  String get noHeatDataYet => 'Aún sin datos de calor';

  @override
  String optimalLowHigh(Object low, Object high) {
    return 'Óptimo $low–$high';
  }

  @override
  String optimalLowHighTrimp(Object low, Object high) {
    return 'Óptimo: $low–$high TRIMP';
  }

  @override
  String get targetUnavailableSyncTrainingHistory =>
      'Objetivo no disponible: sincroniza el historial de entrenamiento';

  @override
  String get workoutQualifiedForHeatAccumulation =>
      'El entrenamiento contó para la acumulación de calor.';

  @override
  String get workoutDidNotAddHeat =>
      'El entrenamiento no añadió acumulación de calor.';

  @override
  String get performanceTime => 'Rendimiento / Tiempo';

  @override
  String get performanceDistance => 'Rendimiento / Distancia';

  @override
  String get noRecordedRoute => 'Sin ruta registrada';

  @override
  String get zoomIn => 'Acercar';

  @override
  String get zoomOut => 'Alejar';

  @override
  String get fitRoute => 'Ajustar la ruta';

  @override
  String get fullscreenMap => 'Mapa a pantalla completa';

  @override
  String get openstreetmapContributors2 => 'colaboradores de OpenStreetMap';

  @override
  String get appleIntelligenceIsUnavailableShowing =>
      'Apple Intelligence no está disponible. Se muestra un resumen sin IA.';

  @override
  String get generateAiBriefing => '¿Generar el resumen con IA?';

  @override
  String get retryAiBriefing => 'Reintentar resumen con IA';

  @override
  String get generateBriefing => 'Generar resumen';

  @override
  String discussThisBriefingWithMe(Object text) {
    return 'Comenta este resumen conmigo y sugiere la mejor siguiente acción.\n\n$text';
  }

  @override
  String whyThisRecommendationWhichOf(Object text) {
    return '¿Por qué esta recomendación? ¿Qué cifras mías y qué lagunas en los datos la motivaron y qué la cambiaría?\n\n$text';
  }

  @override
  String get avg2 => 'Prom.';

  @override
  String get peak2 => 'Pico';

  @override
  String get notEnoughContinuousReadingsFor =>
      'No hay suficientes lecturas continuas para un promedio.';

  @override
  String recordedCoverageInhourshInminutesminTime(
    Object inHours,
    Object inMinutes,
  ) {
    return 'Cobertura registrada: $inHours h $inMinutes min · promedio ponderado por tiempo';
  }

  @override
  String get lying => 'Tumbado';

  @override
  String get noHrvReadingsInThis => 'Sin lecturas de VFC en este periodo';

  @override
  String get overnightHrvComesFromYour =>
      'La VFC nocturna viene de tu reloj y las lecturas puntuales del Polar H10 (RMSSD). Los métodos difieren: compara tendencias, no valores aislados.';

  @override
  String get noReadings => 'Sin lecturas';

  @override
  String get whenDidTheWorkoutStart => '¿Cuándo empezó el entrenamiento?';

  @override
  String get whenDidItEnd => '¿Cuándo terminó?';

  @override
  String get last3Months => 'Últimos 3 meses';

  @override
  String get lastYear => 'Último año';

  @override
  String lastDaysDays(Object days) {
    return 'Últimos $days días';
  }

  @override
  String get monthView => 'Vista mensual';

  @override
  String get syncing => 'Sincronizando';

  @override
  String get trendUnavailable => 'Tendencia no disponible';

  @override
  String get stable => 'Estable';

  @override
  String get increasing => 'En aumento';

  @override
  String get decreasing => 'En descenso';

  @override
  String get unclear => 'Poco claro';

  @override
  String get notComparable => 'No comparable';

  @override
  String get waitingForAfter => 'Esperando el después';

  @override
  String get afterOnly => 'Solo después';

  @override
  String get waitingForTheActualWorkout =>
      'Esperando el final real del entrenamiento.';

  @override
  String reminderAroundTolocal(Object toLocal) {
    return 'Recordatorio hacia las $toLocal';
  }

  @override
  String get reminderIsDueMeasureWhen =>
      'El recordatorio ha llegado. Mide cuando estés listo.';

  @override
  String get thisReminderIsNoLonger =>
      'Este recordatorio ya no está vigente. Abre el entrenamiento para ver tus mediciones.';

  @override
  String beforeFixedMilliseconds(Object fixed) {
    return 'Antes $fixed milisegundos. ';
  }

  @override
  String afterFixedMilliseconds(Object fixed) {
    return 'Después $fixed milisegundos';
  }

  @override
  String changeDeltamsMillisecondsDeltapercentPercent(
    Object deltaMs,
    Object deltaPercent,
  ) {
    return 'Cambio de $deltaMs milisegundos, $deltaPercent por ciento.';
  }

  @override
  String get noPreTrainingMeasurementRecorded =>
      'Sin medición previa al entrenamiento registrada.';

  @override
  String get notMeasuredYet => 'Aún sin medir';

  @override
  String leftOutOfTheComparison(Object excludedTotal, Object c) {
    return 'Excluidos de la comparación: $excludedTotal entrenamientos ($c).';
  }

  @override
  String get notFromThisWorkout => 'No de este entrenamiento';

  @override
  String get useAsBefore => 'Usar como antes';

  @override
  String get useAsAfter => 'Usar como después';

  @override
  String get beforeNotMeasured => 'Antes · sin medir';

  @override
  String beforeTolocal(Object toLocal) {
    return 'Antes · $toLocal';
  }

  @override
  String workoutWorkouttext(Object workoutText) {
    return 'Entrenamiento · $workoutText';
  }

  @override
  String get afterNotMeasuredYet => 'Después · aún sin medir';

  @override
  String afterTolocal(Object toLocal) {
    return 'Después · $toLocal';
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
    return 'Tus entrenamientos similares ($eligible, $toLocal–$toLocal2): mediana $medianMs ms, mitad central de $q1Ms a $q3Ms ms.';
  }

  @override
  String get howHardDidItFeel => '¿Cómo de duro fue? (RPE)';

  @override
  String get loadMetric => 'Carga';

  @override
  String get clearAction => 'Borrar';

  @override
  String get routeFinish => 'Meta';

  @override
  String get month2 => 'MES';

  @override
  String get week2 => 'SEMANA';

  @override
  String get quarter => 'TRIMESTRE';

  @override
  String get year => 'AÑO';

  @override
  String get easy3 => 'FÁCIL';

  @override
  String get mod => 'MOD.';

  @override
  String get hard => 'DURO';

  @override
  String get protocol => 'PROTOCOLO';

  @override
  String get calculate => 'CALCULAR';

  @override
  String get warmUp => 'CALENTAMIENTO';

  @override
  String get coolDown => 'VUELTA A LA CALMA';

  @override
  String get ftpCycling => 'FTP ciclismo';

  @override
  String ftpFtpwattsWWattsperkgW(Object ftpWatts, Object wattsPerKg) {
    return 'FTP $ftpWatts W · $wattsPerKg W/kg';
  }

  @override
  String get thisWeekSoFar => 'ESTA SEMANA · HASTA AHORA';

  @override
  String get duration2 => 'DURACIÓN';

  @override
  String get distance2 => 'DISTANCIA';

  @override
  String get sport2 => 'DEPORTE';

  @override
  String get repeatSets => 'SERIES REPETIDAS';

  @override
  String get aboutThisWorkout => 'ACERCA DE ESTE ENTRENAMIENTO';

  @override
  String get workoutStructure => 'ESTRUCTURA DEL ENTRENAMIENTO';

  @override
  String get health2 => 'SALUD';

  @override
  String get high2 => 'ALTO';

  @override
  String get elevated => 'ELEVADO';

  @override
  String get normal => 'NORMAL';

  @override
  String get tomorrow => 'MAÑANA';

  @override
  String get skipped2 => 'OMITIDO';

  @override
  String get weeklyPlan => 'PLAN SEMANAL';

  @override
  String get activityLog3 => 'REGISTRO DE ACTIVIDAD';

  @override
  String skippedTouppercase(Object toUpperCase) {
    return 'OMITIDO · $toUpperCase';
  }

  @override
  String get primaryZone => 'ZONA PRINCIPAL';

  @override
  String get coachingCues => 'CONSEJOS DEL ENTRENADOR';

  @override
  String get targets => 'OBJETIVOS';

  @override
  String get adaptation => 'ADAPTACIÓN';

  @override
  String get done2 => 'HECHO';

  @override
  String get notRecorded2 => 'NO REGISTRADO';

  @override
  String get planned => 'PLANIFICADO';

  @override
  String get extra => 'EXTRA';

  @override
  String get optimal2 => 'ÓPTIMO';

  @override
  String get qualified => 'CALIFICADO';

  @override
  String get temp => 'TEMP.';

  @override
  String get humidity2 => 'HUMEDAD';

  @override
  String get pressure => 'PRESIÓN';

  @override
  String get wetBulb => 'BULBO HÚMEDO';

  @override
  String get paceMinKm => 'Ritmo (min/km)';

  @override
  String get speedKmH => 'Velocidad (km/h)';

  @override
  String get elevationM => 'Desnivel (m)';

  @override
  String get powerW => 'POTENCIA (W)';

  @override
  String get performanceTime2 => 'RENDIMIENTO / TIEMPO';

  @override
  String get performanceDistance2 => 'RENDIMIENTO / DISTANCIA';

  @override
  String get load2 => 'CARGA';

  @override
  String get day2 => 'DÍA';

  @override
  String get allTime => 'TODO EL TIEMPO';

  @override
  String get hrvAroundThisWorkout2 => 'VFC en torno a este entrenamiento. ';

  @override
  String get lowReserve => 'RESERVA BAJA';

  @override
  String get goodReserve => 'BUENA RESERVA';

  @override
  String latestReadingAtTolocal(Object toLocal) {
    return 'Última lectura a las $toLocal';
  }

  @override
  String get weeklyAvg => 'PROM. SEMANAL';

  @override
  String get monthlyAvg => 'PROM. MENSUAL';

  @override
  String get systolic2 => 'SISTÓLICA';

  @override
  String get diastolic2 => 'DIASTÓLICA';

  @override
  String get hourlyVariation => 'VARIACIÓN HORARIA';

  @override
  String get dailyVariation => 'VARIACIÓN DIARIA';

  @override
  String get sys2 => 'SIS';

  @override
  String get dia => 'DIA';

  @override
  String get bluetoothDevices => 'DISPOSITIVOS BLUETOOTH';

  @override
  String get accountsServices => 'CUENTAS Y SERVICIOS';

  @override
  String get flowLoginOptional => 'INICIO DE SESIÓN DE FLOW (OPCIONAL)';

  @override
  String get polarFlowLogin => 'INICIO DE SESIÓN DE POLAR FLOW';

  @override
  String get raceGoal => 'OBJETIVO DE CARRERA';

  @override
  String get experienceLevel => 'NIVEL DE EXPERIENCIA';

  @override
  String get weeklySchedule2 => 'HORARIO SEMANAL';

  @override
  String get sessionsPerDay2 => 'SESIONES POR DÍA';

  @override
  String get aboutYou => 'SOBRE TI';

  @override
  String get yourActivities2 => 'TUS ACTIVIDADES';

  @override
  String latestReadingAtTimestamp(Object timestamp) {
    return 'Última lectura a las $timestamp';
  }

  @override
  String get poorSleep => 'SUEÑO DEFICIENTE';

  @override
  String get fairSleep => 'SUEÑO REGULAR';

  @override
  String get goodSleep => 'BUEN SUEÑO';

  @override
  String get hoursOfSleep => 'HORAS DE SUEÑO';

  @override
  String get sleepNeeded => 'SUEÑO NECESARIO';

  @override
  String get deepSleep => 'SUEÑO PROFUNDO';

  @override
  String get sleepRem => 'SUEÑO REM';

  @override
  String get sleepEfficiency => 'EFICIENCIA';

  @override
  String get sleepFellAsleep => 'DORMIDO A LAS';

  @override
  String get sleepWokeUp => 'DESPERTAR';

  @override
  String get exercises2 => 'EJERCICIOS';

  @override
  String get strengthSummary => 'RESUMEN DE FUERZA';

  @override
  String get strengthDraft => 'FUERZA · BORRADOR';

  @override
  String get strengthFinishedWithGaps => 'FUERZA · TERMINADO CON HUECOS';

  @override
  String get strength2 => 'FUERZA';

  @override
  String get wind => 'VIENTO';

  @override
  String get sun2 => 'SOL';

  @override
  String get cloud => 'NUBES';

  @override
  String dataSourceUpdatedFetchedat(Object source, Object fetchedAt) {
    return 'Datos: $source · Actualizado $fetchedAt';
  }

  @override
  String get coros2 => 'COROS';

  @override
  String get rmssdMs => 'RMSSD · ms';

  @override
  String get sdnnMs => 'SDNN · ms';

  @override
  String get now2 => 'AHORA';

  @override
  String get awake => 'DESPIERTO';

  @override
  String get light => 'LIGERO';

  @override
  String get deep2 => 'PROFUNDO';

  @override
  String get sqliteOrm => 'SQLite ORM';

  @override
  String get httpClients => 'Clientes HTTP';

  @override
  String get gpsLocation => 'Ubicación GPS';

  @override
  String get hdlCholesterol => 'Colesterol HDL';

  @override
  String get ldlCholesterol => 'Colesterol LDL';

  @override
  String get raceName => 'NOMBRE DE LA CARRERA';

  @override
  String get mtb => 'MTB';

  @override
  String get distanceKm => 'Distancia (km)';

  @override
  String get priority => 'PRIORIDAD';

  @override
  String get elevationGainM => 'Desnivel positivo (m)';

  @override
  String get targetTime => 'TIEMPO OBJETIVO';

  @override
  String get raceDate => 'FECHA DE LA CARRERA';

  @override
  String get participation => 'PARTICIPACIÓN';

  @override
  String get whatIWantFromIt => 'LO QUE QUIERO CONSEGUIR';

  @override
  String periodTimeline(Object period) {
    return '$period · EVOLUCIÓN';
  }

  @override
  String get tabPlan => 'PLAN';

  @override
  String get tabLoad => 'CARGA';

  @override
  String get tabCoach => 'COACH';

  @override
  String get hrDriftTestLt1 => 'PRUEBA DE DERIVA DE FC – LT1';

  @override
  String get asSentByGarmin => 'TAL COMO LO ENVIÓ GARMIN';

  @override
  String get noData2 => 'SIN DATOS';

  @override
  String get noTarget => 'SIN OBJETIVO';

  @override
  String get noHeatLoad => 'SIN CARGA DE CALOR';

  @override
  String get hrBpm => 'FC (ppm)';

  @override
  String get aiBriefingUnavailableShowingA =>
      'Resumen con IA no disponible. Se muestra un resumen sin IA.';

  @override
  String get uvIndex2 => 'ÍNDICE UV';

  @override
  String get aiBriefing => 'Resumen con IA';

  @override
  String get uiFrameworkByGoogle => 'Framework de interfaz de Google';

  @override
  String get unableToLoadData => 'No se pudieron cargar los datos';

  @override
  String briefingSummary(Object recovery, Object sleep, Object load) {
    return 'Recuperación $recovery / 100. Sueño $sleep / 100. La carga de entrenamiento de hoy es de $load TRIMP.';
  }

  @override
  String get morningBriefing => 'Resumen de la mañana';

  @override
  String get lunchBriefing => 'Resumen del mediodía';

  @override
  String get afternoonBriefing => 'Resumen de la tarde';

  @override
  String get eveningBriefing => 'Resumen de la noche';

  @override
  String get appleUnusableAnswer =>
      'Apple Intelligence no pudo dar una respuesta utilizable: se repitió o repitió tus datos. Reformula la pregunta o elige otro proveedor de IA en los ajustes.';

  @override
  String get appleCouldNotAnswer =>
      'Apple Intelligence no pudo responder. Inténtalo de nuevo.';

  @override
  String get appleNotAvailableOnDevice =>
      'Apple Intelligence no está disponible en este dispositivo.';

  @override
  String get appleLanguageRejected =>
      'Apple Intelligence rechazó el idioma de la solicitud. Prueba con una pregunta corta en inglés. Revisa también los ajustes de idioma del iPhone y de Siri.';

  @override
  String get appleRequestTooLarge =>
      'Apple Intelligence no pudo procesar esta solicitud. Prueba con una pregunta más corta.';

  @override
  String get messageTooLongForApple =>
      'Este mensaje es demasiado largo para Apple Intelligence. Acórtalo y envíalo de nuevo.';

  @override
  String get vo2maxRunning => 'VO₂max carrera';

  @override
  String get vo2maxCycling => 'VO₂max ciclismo';

  @override
  String get vo2maxPaceLabel => 'Ritmo VO₂max';

  @override
  String get lt1Threshold => 'Umbral LT1';

  @override
  String get lt2Threshold => 'Umbral LT2';

  @override
  String hoursPreviousWeek(Object value) {
    return '$value h la semana anterior';
  }

  @override
  String kmPreviousWeek(Object value) {
    return '$value km la semana anterior';
  }

  @override
  String get thirtyMinuteTimeTrial => 'Contrarreloj de 30 minutos';

  @override
  String thirtyMinTtDate(Object date) {
    return 'TT 30 min · $date';
  }

  @override
  String get yesterday2 => 'AYER';

  @override
  String get briefHeadGreen => 'Estás bien recuperado.';

  @override
  String get briefHeadYellow => 'Llevas algo de carga encima.';

  @override
  String get briefHeadRed => 'Estás claramente sobrecargado.';

  @override
  String briefMain(Object reasons) {
    return 'Motivos principales: $reasons.';
  }

  @override
  String get briefAllClear =>
      'Ninguno de tus valores muestra señales de alerta.';

  @override
  String get briefAdviceGreen => 'Entrena como estaba previsto.';

  @override
  String get briefAdviceYellow => 'Mantén tu plan pero sin añadir intensidad.';

  @override
  String get briefAdviceRed => 'Primero la recuperación: día suave o descanso.';

  @override
  String get briefProposalShorter =>
      'Fjelia propone hacer las sesiones de hoy más cortas y suaves; echa un vistazo a la propuesta.';

  @override
  String get briefProposalRest =>
      'Fjelia propone saltarte una sesión hoy; echa un vistazo a la propuesta.';

  @override
  String get briefProposalReplan =>
      'Fjelia propone rehacer tu plan de entrenamiento; echa un vistazo a la propuesta.';

  @override
  String get briefReasonHrvLow => 'VFC del sueño baja';

  @override
  String get briefReasonHrvHigh => 'VFC del sueño alta';

  @override
  String get briefReasonRhrUp => 'FC en reposo elevada';

  @override
  String get briefReasonRhrDown => 'FC en reposo baja';

  @override
  String get briefReasonSleepShort => 'poco sueño';

  @override
  String get briefReasonSleepGood => 'necesidad de sueño cubierta';

  @override
  String get briefReasonEnergyLow => 'poca energía';

  @override
  String get briefReasonEnergyHigh => 'buena energía';

  @override
  String get briefReasonStressHigh => 'estrés alto';

  @override
  String get briefReasonRespHigh => 'frecuencia respiratoria elevada';

  @override
  String get briefReasonSpo2Low => 'oxígeno en sangre bajo';

  @override
  String get briefReasonSkinTempOff => 'temperatura de la piel inusual';

  @override
  String get briefReasonFormTired => 'fatiga de entrenamiento acumulada';

  @override
  String get briefReasonFormVeryTired => 'fatiga de entrenamiento muy alta';

  @override
  String get briefReasonFormFresh => 'fresco y descansado';

  @override
  String get briefTrainingHrvUp =>
      'Tu VFC subió tras el entrenamiento, buena señal.';

  @override
  String get briefTrainingHrvDown =>
      'Tu VFC bajó tras el entrenamiento, señal menos buena.';

  @override
  String get reminderNeedsNotifications =>
      'El recordatorio necesita notificaciones. Permítelas para Fjelia en los ajustes del sistema y vuelve a activarlo.';

  @override
  String get whatDidYouHave => '¿Qué tomaste?';

  @override
  String get intakeSomething => 'Tomé algo';

  @override
  String get intakeNothing => 'Nada';

  @override
  String get totalIntake => 'Ingesta total';

  @override
  String get carbsLabel => 'Carbohidratos';

  @override
  String get fluidLabel => 'Líquido';

  @override
  String get sodiumLabel => 'Sodio';

  @override
  String get caffeineLabel => 'Cafeína';

  @override
  String get detailsOptional => 'Detalles (opcional)';

  @override
  String atMinute(Object minute) {
    return 'minuto $minute';
  }

  @override
  String get nothingAddedYet =>
      'Aún no has añadido nada. Añade lo que comiste o bebiste, o elige «Nada».';

  @override
  String get followFocusWeek => '¿En qué debería centrarme esta semana?';

  @override
  String get followRecoveryTrend => '¿Cómo evoluciona mi recuperación?';

  @override
  String get followLoadTooHigh =>
      '¿Mi carga de entrenamiento es demasiado alta?';

  @override
  String get followImproveSleep => '¿Qué mejoraría mi sueño?';

  @override
  String get followIntervalsFeel => '¿Cómo deberían sentirse los intervalos?';

  @override
  String get followTiredToday => '¿Y si hoy me siento cansado?';

  @override
  String get followEatBefore => '¿Qué debería comer antes?';

  @override
  String get followAdjustToday => '¿Debería ajustarlo hoy?';

  @override
  String get followNextDays => '¿Qué significa para mis próximos días?';

  @override
  String get followCompareSimilar => '¿Cómo se compara con sesiones similares?';

  @override
  String get followRecover => '¿Qué debería hacer para recuperarme?';

  @override
  String get followIntensityRight => '¿Fue correcta la intensidad?';

  @override
  String get statusPlanned => 'Planificado';

  @override
  String get statusAdapted => 'Adaptado';

  @override
  String get statusCompleted => 'Completado';

  @override
  String get statusRest => 'Descanso';

  @override
  String loadValue(Object value) {
    return 'Carga $value';
  }

  @override
  String get actIntensityEasy => 'Fue una sesión aeróbica suave.';

  @override
  String get actIntensityModerate => 'Fue una sesión moderada.';

  @override
  String get actIntensityHard => 'Fue una sesión intensa.';

  @override
  String get actIntensityUnknown => 'La sesión está registrada.';

  @override
  String get actLenLonger => 'Fue más larga que tus sesiones similares.';

  @override
  String get actLenShorter => 'Fue más corta que tus sesiones similares.';

  @override
  String get actLoadHigher => 'La carga fue mayor de lo habitual.';

  @override
  String get actLoadLower => 'La carga fue menor de lo habitual.';

  @override
  String get actLoadSame => 'La carga fue aproximadamente la habitual.';

  @override
  String get actHrLower =>
      'Tu FC fue más baja de lo habitual, se sintió más fácil.';

  @override
  String get actHrHigher =>
      'Tu FC fue más alta de lo habitual, se sintió más duro.';

  @override
  String get actAdviceUnknown =>
      'Planifica tus próximos días según cómo te sientas.';

  @override
  String briefOutlookRest(Object days) {
    return 'Con unos $days días suaves tu forma vuelve al rango óptimo.';
  }

  @override
  String briefOrderTwo(
    Object first,
    Object firstWhen,
    Object second,
    Object secondWhen,
  ) {
    return 'Primero $first ($firstWhen), después $second ($secondWhen).';
  }

  @override
  String briefOrderTwoNoTimes(Object first, Object second) {
    return 'Primero $first, después $second, a ser posible con unas horas de diferencia.';
  }

  @override
  String get briefOutlookLongRest =>
      'Tu forma necesita más que unos pocos días suaves para recuperarse.';

  @override
  String get briefOutlookPlanTired =>
      'Si sigues el plan, tu forma seguirá baja los próximos días.';

  @override
  String get localQwen => 'Qwen3.5 · local';

  @override
  String get localModelDescription =>
      'Qwen3.5 opcional, MLX de 4 bits. Descárgalo una vez y usa el chat y los resúmenes en este dispositivo sin clave API. Tus datos de salud permanecen en este dispositivo.';

  @override
  String localModelSizeMb(Object megabytes) {
    return 'Descarga de $megabytes MB · se necesita memoria adicional durante el uso.';
  }

  @override
  String get localModelDownload => 'Descargar modelo';

  @override
  String get localModelResumeDownload => 'Reanudar descarga';

  @override
  String localModelDownloading(Object downloaded, Object total) {
    return '$downloaded / $total MB';
  }

  @override
  String get localModelInstalled => 'Descargado · disponible sin conexión';

  @override
  String get localModelRemove => 'Eliminar modelo';

  @override
  String get localModelUnsupported =>
      'Este modelo MLX requiere un iPhone con iOS 17 o posterior y un chip A14 o más reciente. Los dispositivos anteriores no son compatibles.';

  @override
  String get localModelMemoryUnsupported =>
      'Este dispositivo no tiene memoria suficiente para ejecutar el modelo local.';

  @override
  String get localModelDownloadFailed =>
      'Error en la descarga. Inténtalo de nuevo; se conservan los archivos completos.';

  @override
  String get localModelDownloadFirst =>
      'Descarga primero Qwen en Ajustes → IA y más.';

  @override
  String get localModelContextTooLong =>
      'Esta conversación es demasiado larga para el modelo local. Inicia un chat nuevo o acorta la pregunta.';

  @override
  String get localModelBusy =>
      'El modelo local está respondiendo a otra solicitud. Inténtalo de nuevo en un momento.';

  @override
  String get localModelInterrupted =>
      'Se interrumpió la generación local. Mantén Fjelia abierta e inténtalo de nuevo.';

  @override
  String get localModelCouldNotAnswer =>
      'El modelo local no pudo responder. Revisa el modelo en Ajustes → IA y más e inténtalo de nuevo.';

  @override
  String get localModelBriefingUnavailable =>
      'Resumen de IA local no disponible. Se muestra el resumen de la app.';

  @override
  String get localModelInfo => 'Detalles del modelo y licencia';

  @override
  String localModelRamGb(int gigabytes) {
    return 'Requiere al menos $gigabytes GB de RAM.';
  }

  @override
  String get localModelIPhone18 =>
      'El modelo 4B está disponible en iPhone 18 y posteriores.';

  @override
  String briefPlannedTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoy hay $count sesiones de entrenamiento planificadas.',
      one: 'Hoy hay 1 sesión de entrenamiento planificada.',
    );
    return '$_temp0';
  }

  @override
  String get coachDataFallback =>
      'La respuesta del modelo contradice los datos. Este es el resumen de Fjelia:';

  @override
  String get coachSevenDayAverage => 'media de 7 días';

  @override
  String coachSleepNeedAndShortfall(String need, String shortfall) {
    return 'Sueño necesario: $need h; déficit: $shortfall h.';
  }

  @override
  String coachCurrentForm(String value) {
    return 'Forma actual (TSB): $value puntos.';
  }

  @override
  String get aiOnboardingStep => 'Paso 2 de 3';

  @override
  String get aiOnboardingTitle => 'FjeliaAI.\nA tu manera.';

  @override
  String get aiOnboardingSubtitle =>
      'Convierte tus datos de salud en consejos para entrenar y recuperarte mejor.';

  @override
  String get aiOnboardingChoose => 'CONFIGURA FJELIAAI';

  @override
  String get aiOnboardingFreeDetail => 'Gratis · Sin cuenta de IA';

  @override
  String get aiOnboardingFreeBody =>
      'IA en la nube para entrenamiento y recuperación.';

  @override
  String get aiOnboardingRecommended => 'Recomendado';

  @override
  String get aiOnboardingOnDevice => 'En tu dispositivo';

  @override
  String get aiOnboardingLocalBody =>
      'Tus solicitudes de IA permanecen en este dispositivo.';

  @override
  String get aiOnboardingUnavailable => 'No disponible por ahora';

  @override
  String get aiOnboardingMore => 'Más modelos de IA';

  @override
  String get aiOnboardingMoreBody =>
      'Qwen local o tu propio proveedor en la nube';

  @override
  String get aiOnboardingConsent =>
      'Consultas a la nube solo con tu confirmación.';

  @override
  String get aiOnboardingError =>
      'No se pudo guardar o cargar tu elección de IA. Inténtalo de nuevo.';

  @override
  String get aiOnboardingWithout => 'Continuar sin IA';

  @override
  String get aiOnboardingConfigure => 'Configurar modelo';

  @override
  String aiOnboardingContinue(String provider) {
    return 'Continuar con $provider';
  }

  @override
  String get aiOnboardingChangeLater =>
      'Puedes cambiarlo cuando quieras en los ajustes.';

  @override
  String get creditsAndLicenses => 'Licencias y agradecimientos';

  @override
  String get bioAgeActivity => 'Actividad';

  @override
  String get bioAgeActivityBasis => 'Datos de actividad · últimos 7 días';

  @override
  String bioAgeActivityReported(String minutes) {
    return '$minutes minutos de resistencia (reloj y actividades)';
  }

  @override
  String bioAgeActivitySteps(String minutes) {
    return '≈ $minutes minutos de marcha estimados a partir de los pasos';
  }

  @override
  String bioAgeActivityCoverage(int days) {
    return 'Datos de $days de 7 días';
  }

  @override
  String get bioAgeActivityEstimateNotice =>
      'Supuesto: 100 pasos ≈ 1 minuto de marcha. El total diario de pasos no revela el ritmo ni la intensidad. Los minutos registrados tienen prioridad cada día; los pasos de ese día no se vuelven a contar.';

  @override
  String get bioAgeActivityIncomplete =>
      'Faltan datos de actividad. La contribución de la actividad en años solo se calcula cuando hay datos de los 7 días.';

  @override
  String get bioAgeActivityEstimatedLabel =>
      'La actividad incluye tiempo de marcha estimado.';

  @override
  String get bioAgeActivityUnknownLabel => 'Datos de actividad incompletos';

  @override
  String get mixTitle => 'Preparar una bebida';

  @override
  String get mixMyBottle => 'Preparar mi bidón';

  @override
  String get mixRecipes => 'Recetas';

  @override
  String get mixIngredients => 'Ingredientes';

  @override
  String get mixAddIngredient => 'Añadir ingrediente';

  @override
  String get mixBottle => 'Bidón';

  @override
  String get mixFilledWithWater => 'rellenado con agua';

  @override
  String mixPerBottle(String ml) {
    return 'por bidón de $ml ml';
  }

  @override
  String get mixStrength => 'Concentración';

  @override
  String get mixRatio => 'Glucosa : fructosa';

  @override
  String get mixGlucose => 'Glucosa';

  @override
  String get mixFructose => 'Fructosa';

  @override
  String get mixGlucoseOnly => 'Solo glucosa';

  @override
  String get mixGentle => 'Suave para el estómago – hasta el 8 %.';

  @override
  String get mixStrong => 'Concentrada – solo con un intestino entrenado.';

  @override
  String get mixTooStrong => 'Muy concentrada – añade agua.';

  @override
  String get mixNoFructoseHint =>
      'Solo glucosa: por encima de unos 60 g de carbohidratos por hora, añade fructosa (azúcar) – en torno a 2:1 se absorbe mejor.';

  @override
  String get mixFructoseHeavyHint =>
      'Más fructosa que glucosa puede sentar mal al estómago – añade maltodextrina o dextrosa.';

  @override
  String get mixSpoonNote =>
      'Las cucharas varían. Pesa tu cuchara una vez o usa gramos para valores exactos.';

  @override
  String get mixTooMuchLiquid =>
      'El zumo y la cola ya superan lo que cabe en el bidón – aumenta el tamaño del bidón.';

  @override
  String get mixAddToIntake => 'Añadir a la ingesta';

  @override
  String get mixUseAsBottle => 'Usar como mi bidón';

  @override
  String get mixDefaultName => 'Mezcla de bebida';

  @override
  String get mixEmpty => 'Elige una receta o añade un ingrediente.';

  @override
  String get mixRemove => 'Quitar';

  @override
  String mixRowGrams(String grams) {
    return '≈ $grams g';
  }

  @override
  String mixBottleSaved(String carbs, String ml) {
    return 'Guardado como tu bidón: $carbs g de carbohidratos por $ml ml.';
  }

  @override
  String get mixMaltodextrin => 'Maltodextrina';

  @override
  String get mixSugar => 'Azúcar';

  @override
  String get mixDextrose => 'Dextrosa';

  @override
  String get mixHoney => 'Miel';

  @override
  String get mixSalt => 'Sal';

  @override
  String get mixOrangeJuice => 'Zumo de naranja';

  @override
  String get mixAppleJuice => 'Zumo de manzana';

  @override
  String get mixCola => 'Cola';

  @override
  String get unitTspLevel => 'cucharadita rasa';

  @override
  String get unitTspHeaped => 'cucharadita colmada';

  @override
  String get unitTbspLevel => 'cucharada rasa';

  @override
  String get unitTbspHeaped => 'cucharada colmada';

  @override
  String get unitPinch => 'pizca';

  @override
  String get unitTsp => 'cucharadita';

  @override
  String get unitTbsp => 'cucharada';

  @override
  String get mixRecipeMaltoSugar => 'Malto + azúcar 2:1';

  @override
  String get mixRecipeJuice => 'Zumo con agua';

  @override
  String get mixRecipeJuicePlus => 'Zumo con agua + malto';

  @override
  String get mixRecipeCola => 'Cola con agua';

  @override
  String get missedWorkoutTitle => 'Aún en tu plan de hoy';

  @override
  String missedWorkoutBody(String workouts) {
    return '$workouts. ¿Aún hoy, moverlo u omitirlo?';
  }

  @override
  String get stillToday => 'Aún hoy';

  @override
  String get moveWorkoutAction => 'Mover…';

  @override
  String get missedWorkoutChannel => 'Entrenamientos perdidos';

  @override
  String get missedWorkoutChannelDescription =>
      'Recordatorio nocturno de entrenamientos planificados aún pendientes';

  @override
  String get missedWorkoutReminder => 'Recordatorio de entrenamiento pendiente';

  @override
  String get missedWorkoutReminderSubtitle =>
      'Por la noche, si un entrenamiento planificado sigue pendiente';

  @override
  String get moveWithinDays => 'Mover dentro de';

  @override
  String daysN(int count) {
    return '$count días';
  }

  @override
  String get notificationsAreOff =>
      'Las notificaciones de Fjelia están desactivadas. Permítelas para recibir este recordatorio.';

  @override
  String get openNotificationSettings => 'Abrir ajustes de notificaciones';

  @override
  String get allowNotifications => 'Permitir notificaciones';

  @override
  String get openWorkoutToday => 'Pendiente hoy';

  @override
  String get checkingForWorkout => 'Buscando tu entrenamiento…';

  @override
  String get alreadyDone => 'Ya hecho ✓';

  @override
  String get alreadyDoneBody =>
      'Tu entrenamiento se ha registrado. No queda nada pendiente hoy.';

  @override
  String get dropIt => 'Omitirlo';

  @override
  String askCoachSends(String provider) {
    return 'Envía tu resumen de entrenamiento a $provider.';
  }

  @override
  String get coachThinking => 'FjeliaAI está pensando…';

  @override
  String get coachCouldNotAnswer =>
      'FjeliaAI no pudo responder. La sugerencia de arriba sigue siendo válida.';

  @override
  String get whySkip => '¿Por qué omitirlo?';

  @override
  String get skipReasonIllness => 'Enfermedad';

  @override
  String get skipReasonInjury => 'Lesión o dolor';

  @override
  String get skipReasonFatigue => 'Cansancio';

  @override
  String get skipReasonNoTime => 'Sin tiempo';

  @override
  String get skipReasonTravel => 'Viaje';

  @override
  String get skipReasonConditions => 'Condiciones';

  @override
  String get skipReasonMyChoice => 'Decisión mía';

  @override
  String get onbReminderTitle => 'Mantén el rumbo';

  @override
  String get onbReminderSubtitle =>
      'Si por la noche un entrenamiento planificado sigue pendiente, Fjelia te lo recuerda una vez para que aún lo hagas, lo muevas o lo omitas.';

  @override
  String get onbExampleWorkout => 'Rodaje suave (45 min)';

  @override
  String get onbReminderToggle => 'Recordatorio nocturno';

  @override
  String get onbReminderTime => 'Recordármelo a las';

  @override
  String get onbReminderFootnote =>
      'Puedes cambiarlo cuando quieras en Ajustes → Entrenamiento.';

  @override
  String get nowLabel => 'ahora';

  @override
  String get coachSuggests => 'FjeliaAI propone';

  @override
  String get suggestionLabel => 'Sugerencia';

  @override
  String get askCoachShort => 'Preguntar a FjeliaAI';

  @override
  String get otherDay => 'Otro día';

  @override
  String get skipEllipsis => 'Omitir…';

  @override
  String get pickADay => 'Toca un día arriba';

  @override
  String get dayDoesNotFit => 'Ese día no encaja en el plan.';

  @override
  String get planUpdated => 'Plan actualizado';

  @override
  String get missedTodayTag => 'perdido hoy';

  @override
  String summaryMove(String day) {
    return 'Muévelo al $day.';
  }

  @override
  String summaryMoveIndoor(String day) {
    return 'Muévelo al $day, bajo techo: se prevé lluvia.';
  }

  @override
  String get summaryDropEasy =>
      'Omítelo: no merece la pena recuperar una sesión suave.';

  @override
  String summaryDropNoDay(int days) {
    return 'Omítelo: ningún día encaja en los próximos $days días.';
  }

  @override
  String get tagIndoor => 'bajo techo';

  @override
  String get tagEasier => 'más suave';

  @override
  String get tagRecovery => 'recuperación';

  @override
  String summaryMoveEasier(String day) {
    return 'Muévelo al $day, algo más suave: está junto a un día duro.';
  }

  @override
  String get briefRestDayToday => 'Hoy es un día de descanso planificado.';

  @override
  String briefAwayToday(String kind) {
    return 'Registrado para hoy: $kind, sin entrenamiento.';
  }

  @override
  String briefAwayTomorrow(String kind) {
    return 'Registrado para mañana: $kind, sin entrenamiento.';
  }

  @override
  String get briefRestDayTomorrow => 'Mañana es un día de descanso previsto.';

  @override
  String briefBackFrom(String kind) {
    return 'Primera semana tras: $kind. Suave y corto.';
  }

  @override
  String get restDayPlannedNote => 'La recuperación forma parte de tu plan.';

  @override
  String get restDayTitle => 'Día de descanso';

  @override
  String get importActivityFile => 'Importar archivo de actividad';

  @override
  String get activityFileImportHint =>
      'Archivos FIT, GPX o TCX (también en ZIP, como los exporta Garmin Connect) de un ciclocomputador, Zwift, Strava u otra app. También puedes compartir un archivo con Fjelia desde la app Archivos o el menú Compartir.';

  @override
  String get chooseActivityFiles => 'Elegir archivos';

  @override
  String get chooseOtherFiles => 'Elegir otros archivos';

  @override
  String get activityFileUnreadable => 'No es un archivo de actividad legible';

  @override
  String get activityFileAlreadyImported => 'Ya importado';

  @override
  String activityFileAlreadyFrom(String source) {
    return 'Ya está en Fjelia desde $source';
  }

  @override
  String importActivities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importar $count actividades',
      one: 'Importar $count actividad',
    );
    return '$_temp0';
  }

  @override
  String activitiesImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actividades importadas.',
      one: '$count actividad importada.',
    );
    return '$_temp0';
  }

  @override
  String get activityFileSource => 'Archivo';

  @override
  String get dfaAlpha1Title => 'Umbral aeróbico (DFA α1)';

  @override
  String get dfaHrvt1 => 'Umbral aeróbico (HRVT1)';

  @override
  String get dfaHrvt2 => 'Umbral anaeróbico (HRVT2)';

  @override
  String dfaEasyShare(String percent) {
    return '$percent % de la sesión por debajo de tu umbral aeróbico (α1 ≥ 0,75).';
  }

  @override
  String get dfaNoThreshold =>
      'La sesión no cruzó claramente ningún umbral. Una prueba en rampa, o una sesión que progresa de suave a duro, da una estimación.';

  @override
  String get dfaNoProgression =>
      'Sin estimación de umbral: no es una progresión. Los umbrales solo salen de sesiones que van de suave a duro, p. ej. 10 min de calentamiento y luego algo más rápido cada 3 min.';

  @override
  String dfaBeats(int beats, String artifacts) {
    return '$beats latidos · $artifacts % de artefactos';
  }

  @override
  String get dfaArtifactsHigh =>
      'Muchos artefactos: comprueba que la banda de pecho esté bien ajustada y los electrodos húmedos.';

  @override
  String get dfaExplainer =>
      'A partir de los datos latido a latido de una banda de pecho. α1 cerca de 1 es suave, 0,75 marca el umbral aeróbico y 0,5 el anaeróbico. Una estimación, no una prueba de laboratorio.';

  @override
  String get thresholdOrderNote =>
      'Fjelia determina por sí misma LT1 y LT2 a partir de tu entrenamiento y compara todas las fuentes: primero tu entrenamiento y las pruebas de la app, luego tu reloj, luego DFA α1 de varias sesiones, y después el perfil de Polar y las fórmulas. Nada cambia hasta que lo apliques.';

  @override
  String thresholdInUse(String value) {
    return 'En uso: $value';
  }

  @override
  String thresholdProposal(String value, String source) {
    return 'Propuesta: $value de $source';
  }

  @override
  String get keepCurrent => 'Mantener';

  @override
  String get lt2Cycling => 'LT2 · Ciclismo';

  @override
  String get thresholdSourceTt => 'Contrarreloj de 30 minutos';

  @override
  String get thresholdSourceDrift => 'Prueba de deriva de FC';

  @override
  String get thresholdSourceDfaRamp => 'Prueba escalonada DFA α1';

  @override
  String get rampTestsSetting => 'Prueba escalonada en el plan';

  @override
  String get rampTestsSettingHint =>
      'Cada 4 semanas aprox., al final de una semana de recuperación: umbrales a partir de DFA α1. Solo con banda pectoral.';

  @override
  String thresholdSourceDfa(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DFA α1, $count sesiones',
      one: 'DFA α1, $count sesión',
    );
    return '$_temp0';
  }

  @override
  String get thresholdSourceEftp => 'eFTP de salidas en bici';

  @override
  String get thresholdSourcePolarProfile => 'Perfil de Polar';

  @override
  String get thresholdFormulaLt2 => 'LT2 − 30 ppm';

  @override
  String get thresholdFormulaMaxHr => '77 % de la FC máx.';

  @override
  String get thresholdStale => 'de hace más de 6 meses';

  @override
  String get thresholdsCoachLocked =>
      'Tu entrenador gestiona tus umbrales, así que no se pueden cambiar aquí.';

  @override
  String get mediaTitle => 'Fotos y vídeos';

  @override
  String get mediaAdd => 'Añadir';

  @override
  String get mediaFromLibrary => 'Elegir de la fototeca';

  @override
  String get mediaTakePhoto => 'Hacer foto';

  @override
  String get mediaRecordVideo => 'Grabar vídeo';

  @override
  String mediaAdding(int done, int total) {
    return 'Añadiendo $done de $total…';
  }

  @override
  String get mediaMoveEarlier => 'Mover antes';

  @override
  String get mediaMoveLater => 'Mover después';

  @override
  String get mediaDeleteTitle => '¿Eliminar de Fjelia?';

  @override
  String get mediaDeleteMessage =>
      'La foto o el vídeo se quita de Fjelia. El original sigue en tu fototeca.';

  @override
  String get mediaAddFailed => 'Algunos archivos no se pudieron añadir.';

  @override
  String get mediaHint =>
      'Toca para ver, mantén pulsado para mover o eliminar.';

  @override
  String get mediaShareCard => 'Compartir como tarjeta';

  @override
  String get mediaShareCardHint =>
      'Arrastra el panel o la ruta para moverlos. Pellizca y arrastra la foto para encuadrarla; toca dos veces para restablecerla.';

  @override
  String get shareGymPhoto => 'Foto del gimnasio';

  @override
  String get shareWithoutPhoto => 'Sin foto';

  @override
  String get shareStyleGlass => 'Cristal';

  @override
  String get shareStylePoster => 'Póster';

  @override
  String get shareStyleMinimal => 'Minimal';

  @override
  String get shareStyleNeon => 'Neón';

  @override
  String get shareStyleSticker => 'Sticker';

  @override
  String get shareStyleReceipt => 'Ticket';

  @override
  String get shareStyleKpop => 'K-pop';

  @override
  String get shareStylePixel => 'Píxel';

  @override
  String get shareStyleRobot => 'Robot';

  @override
  String get shareStyleScifi => 'Ciencia ficción';

  @override
  String get shareStyleCard => 'Carta coleccionable';

  @override
  String get shareStyleComic => 'Cómic';

  @override
  String get shareStyleOutdoor => 'Outdoor';

  @override
  String get shareStyleHolo => 'Carta holo';

  @override
  String get shareStyleHoloFull => 'Carta full art';

  @override
  String nowcastRainSoon(int minutes) {
    return 'Lluvia en unos $minutes min';
  }

  @override
  String nowcastRainingStops(int minutes) {
    return 'Está lloviendo · seco en unos $minutes min';
  }

  @override
  String nowcastRainingOn(int minutes) {
    return 'Está lloviendo, al menos $minutes min más';
  }

  @override
  String nowcastDry(int minutes) {
    return 'Seco durante los próximos $minutes min';
  }

  @override
  String get sunAndMoon => 'Sol y luna';

  @override
  String get moonNew => 'Luna nueva';

  @override
  String get moonWaxingCrescent => 'Luna creciente';

  @override
  String get moonFirstQuarter => 'Cuarto creciente';

  @override
  String get moonWaxingGibbous => 'Gibosa creciente';

  @override
  String get moonFull => 'Luna llena';

  @override
  String get moonWaningGibbous => 'Gibosa menguante';

  @override
  String get moonLastQuarter => 'Cuarto menguante';

  @override
  String get moonWaningCrescent => 'Luna menguante';

  @override
  String moonLit(int percent) {
    return '$percent % iluminada';
  }

  @override
  String daylightLength(int hours, int minutes) {
    return '$hours h $minutes min de luz';
  }

  @override
  String h10Battery(int level) {
    return 'Batería $level %';
  }

  @override
  String get h10BatteryUnknown => 'Batería aún no leída';

  @override
  String h10BatteryChecked(String date) {
    return 'Comprobada $date';
  }

  @override
  String get h10BatteryLowHint => 'Baja: cambia pronto la pila CR2025.';

  @override
  String get h10BatteryCheck => 'Comprobar batería';

  @override
  String get h10BatteryUnreachable =>
      'El H10 no ha respondido. Póntelo (o humedece los contactos) y vuelve a intentarlo.';

  @override
  String get shareRaceCalendar => 'Compartir calendario de carreras';

  @override
  String get raceSeasonTitle => 'Mi temporada de carreras';

  @override
  String get raceShareStylePoster => 'Póster';

  @override
  String get raceShareStyleTickets => 'Entradas';

  @override
  String get raceShareStyleTimeline => 'Cronología neón';

  @override
  String get raceShareStyleMagazine => 'Revista';

  @override
  String get raceShareShowTarget => 'Mostrar tiempos objetivo';

  @override
  String get bpOptimal => 'ÓPTIMA';

  @override
  String get bpHighNormal => 'NORMAL-ALTA';

  @override
  String get bpLow => 'BAJA';

  @override
  String get bpLowHint => 'Tensión baja: solo importa si te mareas.';

  @override
  String get waistCircumference => 'Perímetro de cintura';

  @override
  String get hipOptional => 'Cadera (opcional)';

  @override
  String get waistToHeightRatio => 'Índice cintura-altura';

  @override
  String get waistToHipRatio => 'Índice cintura-cadera';

  @override
  String get waistRiskLow => 'Muy delgado';

  @override
  String get waistRiskHealthy => 'Saludable';

  @override
  String get waistRiskIncreased => 'Riesgo aumentado';

  @override
  String get waistRiskHigh => 'Riesgo alto';

  @override
  String get waistHowToMeasure =>
      'Mide por la mañana, de pie, tras exhalar: la cintura a medio camino entre la última costilla y la cresta ilíaca, la cadera en su punto más ancho.';

  @override
  String get waistNeedsHeight => 'Añade tu altura en Ajustes → Perfil.';

  @override
  String get waistNeedsHip => 'Mide tu cadera una vez para el WHR.';

  @override
  String get waistSyncsProfile =>
      'La medición más reciente es también tu cintura en los ajustes.';

  @override
  String get waistChange30d => '30 días';

  @override
  String get waistChange90d => '90 días';

  @override
  String get waistChange1y => '1 año';

  @override
  String get waistDeleteText =>
      'Esto elimina la medición de cintura seleccionada.';

  @override
  String waistAndHip(String waist, String hip) {
    return '$waist cm · cadera $hip cm';
  }

  @override
  String hipValue(String hip) {
    return 'Cadera $hip cm';
  }

  @override
  String get whtrTargetHint =>
      'Mantén la cintura por debajo de la mitad de tu altura.';

  @override
  String get noWaistYet => 'Aún no hay cintura medida.';

  @override
  String get enterValidWaist => 'Introduce cintura y cadera entre 20 y 300 cm.';

  @override
  String get waistFromProfile => 'De tu perfil, sin fecha';

  @override
  String get phaseBase => 'BASE';

  @override
  String get phaseBuild => 'DESARROLLO';

  @override
  String get phasePeak => 'PICO';

  @override
  String get phaseTaper => 'AFINAMIENTO';

  @override
  String get phaseRecovery => 'RECUPERACIÓN';

  @override
  String get phaseRace => 'CARRERA';

  @override
  String get sessionTypeKey => 'CLAVE';

  @override
  String get sessionTypeLong => 'LARGO';

  @override
  String get sessionTypeRecovery => 'RECUPERACIÓN';

  @override
  String get sessionTypeAssessment => 'TEST';

  @override
  String get sessionTypeEndurance => 'RESISTENCIA';

  @override
  String get sessionTypeStrength => 'FUERZA';

  @override
  String get sessionTypeYoga => 'YOGA';

  @override
  String get sessionStatusCompleted => 'COMPLETADO';

  @override
  String get sessionStatusAdapted => 'ADAPTADO';

  @override
  String get stepWarmUp => 'Calentamiento';

  @override
  String get stepCoolDown => 'Vuelta a la calma';

  @override
  String get stepRecovery => 'Recuperación';

  @override
  String get stepRest => 'Descanso';

  @override
  String get stepInterval => 'Intervalo';

  @override
  String get stepWorkout => 'Entreno';

  @override
  String stepRepeat(int n) {
    return '$n× repetir';
  }

  @override
  String get stepOpenEnded => 'Sin final';

  @override
  String stepSeconds(int n) {
    return '$n s';
  }

  @override
  String get objectiveOptionalVariety =>
      'Variedad opcional elegida en los ajustes';

  @override
  String get objectiveStrengthSupport => 'Fuerza para apoyar tu entrenamiento';

  @override
  String get objectiveRecoveryCore =>
      'Core y estabilidad en la semana de recuperación';

  @override
  String objectiveIntervals(String goal) {
    return 'Intervalos para $goal';
  }

  @override
  String objectiveSteady(String sport, String goal) {
    return '$sport: sesión de calidad constante para $goal';
  }

  @override
  String objectiveEasyRecovery(String sport, String goal) {
    return '$sport suave: recuperación en torno a $goal';
  }

  @override
  String objectiveEasyEndurance(String sport, String goal) {
    return '$sport: resistencia suave para $goal';
  }

  @override
  String objectiveLong(String sport, String goal) {
    return '$sport: sesión larga para $goal';
  }

  @override
  String unmetWeekMinutes(int minutes, String sport, String goal) {
    return 'La semana tiene $minutes min, muy poco para una sesión larga ($sport) para $goal.';
  }

  @override
  String unmetWeekHours(String hours, String what) {
    return 'La semana tiene $hours h, muy poco para: $what.';
  }

  @override
  String unmetTrainingDays(String what) {
    return 'No hay suficientes días de entrenamiento para: $what.';
  }

  @override
  String get altMoveOneEvent => 'Mover uno de los eventos';

  @override
  String get altMarkOneCancelled => 'Marcar uno como cancelado';

  @override
  String altMakePriorityB(String goal) {
    return 'Poner $goal con prioridad B';
  }

  @override
  String altSkipGoal(String goal) {
    return 'Saltar $goal';
  }

  @override
  String altTreatAsTraining(String goal) {
    return 'Tomar $goal como carrera de entrenamiento';
  }

  @override
  String altControlledEffort(String goal) {
    return 'Hacer $goal con un esfuerzo controlado';
  }

  @override
  String conflictSameDay(String a, String b) {
    return '$a y $b son el mismo día. Solo se puede competir en una.';
  }

  @override
  String conflictBothPriorityA(String a, String b, int gap, int more) {
    return '$a y $b tienen ambos prioridad A y están a $gap días. La recuperación tras el primero y la puesta a punto para el segundo necesitan $more días más.';
  }

  @override
  String conflictFlexibleOverlap(
    String a,
    String b,
    int gap,
    int overlap,
    String skip,
  ) {
    return '$a y $b están a $gap días y se solapan $overlap días. $skip está marcado como flexible: descartarlo liberaría las semanas antes del otro evento.';
  }

  @override
  String conflictRecoveryOverlap(String a, String b, int gap, int overlap) {
    return '$a y $b están a $gap días: la recuperación tras el primero se solapa $overlap días con la puesta a punto para el segundo. La preparación de menor prioridad se limita para proteger la otra.';
  }

  @override
  String conflictTightSpacing(String a, String b, int gap, int spare) {
    return '$a y $b están a $gap días. Recuperación y puesta a punto caben con $spare días de margen: cualquier contratiempo no deja espacio.';
  }

  @override
  String seasonShortened(int n, int of) {
    return 'En $n de $of semanas el tiempo semanal no alcanza para todas las sesiones largas de cada objetivo, así que se acortan juntas.';
  }

  @override
  String seasonAlternating(int n) {
    return 'En $n semanas no caben todas las sesiones largas; los deportes se turnan.';
  }

  @override
  String seasonLongAway(int n) {
    return 'En $n semanas una sesión larga de más de dos horas y media no está en su día habitual, por tus días de descanso y las demás sesiones.';
  }

  @override
  String seasonMovedOntoEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n sesiones que moviste caen en un día de evento o en el descanso previo. El plan las deja donde las pusiste.',
      one: '1 sesión que moviste cae en un día de evento o en el descanso previo. El plan la deja donde la pusiste.',
    );
    return '$_temp0';
  }

  @override
  String seasonNoRoom(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Se quitaron $n sesiones porque los entrenos elegidos duraban más que el tiempo que quedaba en la semana.',
      one: 'Se quitó 1 sesión porque el entreno elegido duraba más que el tiempo que quedaba en la semana.',
    );
    return '$_temp0';
  }

  @override
  String seasonMovedHardNearEvent(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n sesiones duras que moviste caen en los días suaves tras un evento. El plan las deja donde las pusiste.',
      one: '1 sesión dura que moviste cae en los días suaves tras un evento. El plan la deja donde la pusiste.',
    );
    return '$_temp0';
  }

  @override
  String get seasonEventWeeks =>
      'En las semanas de evento, el evento cuenta como entrenamiento, así que el resto de la semana es más ligero.';

  @override
  String seasonUnmet(int n, String detail) {
    return 'En $n semanas los días de entrenamiento no contienen todas las sesiones protegidas: $detail';
  }

  @override
  String seasonNoHistory(String sport, String priority) {
    return 'No hay entrenamiento reciente ($sport) en tu historial, así que el plan para el objetivo $priority es provisional.';
  }

  @override
  String get zoneRecovery => 'Recuperación';

  @override
  String workoutSentKeptInFjelia(String provider, String items) {
    return 'Enviado a $provider. Solo en Fjelia: $items.';
  }

  @override
  String paceGuideRange(String low, String high) {
    return 'Guía de ritmo de $low a $high';
  }

  @override
  String get paceGuideFromGoal => ', estimado a partir de tu objetivo';

  @override
  String paceGuideGoalFlat(String pace) {
    return ' · ritmo objetivo en llano $pace';
  }

  @override
  String get paceGuideHeartRateDecides => 'Decide la frecuencia cardíaca.';

  @override
  String get moveKeyRestDay => 'día de descanso';

  @override
  String get moveKeyEvent => 'evento';

  @override
  String get moveKeyEasyOnly => 'solo suave';

  @override
  String get moveKeyHasSession => 'tiene sesión';

  @override
  String get calendarCompleted => 'Completado';

  @override
  String get calendarPlanned => 'Planificado';

  @override
  String get recentlyDeleted => 'Eliminadas recientemente';

  @override
  String get recentlyDeletedExplain =>
      'Las actividades eliminadas siguen eliminadas, también cuando tus dispositivos vuelven a sincronizar. Restaura una para recuperarla; su fuente vuelve a enviar la ruta y las curvas si aún las tiene.';

  @override
  String get noDeletedActivities => 'No hay actividades eliminadas.';

  @override
  String activityDeleted(String name) {
    return '$name eliminada';
  }

  @override
  String activityRestored(String name) {
    return '$name restaurada';
  }

  @override
  String activityRestoredSummaryOnly(String name) {
    return '$name restaurada con sus totales; su fuente ya no envía la ruta ni las curvas.';
  }

  @override
  String deletedOn(String date) {
    return 'eliminada el $date';
  }

  @override
  String get restore => 'Restaurar';

  @override
  String get coachWhyThisToday => '¿Por qué este entreno hoy?';

  @override
  String get coachHowDidItGo => '¿Qué tal fue esta sesión?';

  @override
  String get coachWhyRestDay => '¿Por qué es un día de descanso?';

  @override
  String get coachWhatInstead => '¿Qué debería hacer en su lugar?';

  @override
  String get newChat => 'Nuevo chat';

  @override
  String weekOfPlanned(String duration) {
    return 'de $duration planificados';
  }

  @override
  String get weekDoneNothingPlanned => 'hecho · sin entrenos planificados';

  @override
  String sessionDropped(String reason, String duration) {
    return '$reason · $duration descartados';
  }

  @override
  String get importTitle => 'Importar';

  @override
  String get stravaArchive => 'Archivo de Strava';

  @override
  String get stravaArchiveZip => 'Archivo de Strava (ZIP)';

  @override
  String get stravaArchiveSubtitle =>
      'Todo tu historial de Strava con rutas y fotos';

  @override
  String get stravaIntro =>
      'Trae todo tu historial de Strava a Fjelia: actividades con ruta, frecuencia cardiaca y potencia, y sus fotos.';

  @override
  String get stravaHowTo =>
      'En strava.com: Ajustes → Mi cuenta → Descargar o eliminar tu cuenta → Solicitar tu archivo. Strava te envía un ZIP por correo; elígelo aquí tal cual, sin descomprimirlo.';

  @override
  String get stravaChooseZip => 'Elegir ZIP';

  @override
  String get stravaReading => 'Leyendo el archivo…';

  @override
  String get stravaNotArchive =>
      'Este ZIP no es un archivo de cuenta de Strava: falta activities.csv.';

  @override
  String stravaFound(int count) {
    return '$count actividades encontradas';
  }

  @override
  String stravaWithFiles(int count) {
    return '$count con grabación (ruta y curvas)';
  }

  @override
  String stravaPhotos(int photos, int videos) {
    return '$photos fotos, $videos vídeos';
  }

  @override
  String stravaAlready(int count) {
    return '$count duplicados, ya en Fjelia o dobles en Strava: solo se añaden las fotos que faltan';
  }

  @override
  String stravaDeletedSkip(int count) {
    return '$count eliminadas antes, omitidas';
  }

  @override
  String stravaNew(int count) {
    return '$count nuevas';
  }

  @override
  String stravaStorage(int mb) {
    return 'unos $mb MB para fotos y vídeos';
  }

  @override
  String get stravaPrivacy =>
      'Todo se lee en este dispositivo. No se sube nada y no hace falta iniciar sesión en Strava.';

  @override
  String stravaImportButton(int count) {
    return 'Importar $count actividades';
  }

  @override
  String get stravaImporting => 'Importando el archivo de Strava';

  @override
  String stravaProgressActivities(String done, String total) {
    return 'Actividades: $done / $total';
  }

  @override
  String stravaImportedCount(int count) {
    return '$count actividades importadas';
  }

  @override
  String stravaProgressPhotos(int count) {
    return 'Fotos: $count importadas';
  }

  @override
  String stravaProgressDuplicates(int count) {
    return 'Duplicados: $count omitidos';
  }

  @override
  String stravaProgressDeleted(int count) {
    return 'Eliminadas antes: $count omitidas';
  }

  @override
  String stravaProgressErrors(int count) {
    return 'Errores: $count';
  }

  @override
  String get stravaKeepOpen =>
      'Puedes usar la app mientras tanto. Mantén Fjelia abierta hasta que termine la importación.';

  @override
  String get stravaComplete => 'Importación de Strava completada';

  @override
  String get stravaPartial => 'Importación de Strava incompleta';

  @override
  String get stravaCancelled => 'Importación de Strava cancelada';

  @override
  String get stravaShowErrors => 'Mostrar errores';

  @override
  String get stravaAgainHint =>
      'Volver a importar el mismo archivo solo añade lo que aún falta.';

  @override
  String get renameActivity => 'Renombrar actividad';

  @override
  String get activityTitleLabel => 'Título';

  @override
  String get activityTitleKept =>
      'Tu título se mantiene cuando la actividad vuelve a sincronizarse. Solo cambia en Fjelia, no en la plataforma de origen.';

  @override
  String originalTitle(String name) {
    return 'Original: $name';
  }

  @override
  String get useOriginalTitle => 'Usar el título original';

  @override
  String get loadOlderActivities => 'Cargar actividades anteriores';

  @override
  String get noOlderActivities => 'No hay actividades anteriores';

  @override
  String get maxSpeed => 'Velocidad máx.';

  @override
  String get caloriesLabel => 'Calorías';

  @override
  String get activityDescription => 'Descripción';

  @override
  String get nightCurves => 'Curvas de la noche';

  @override
  String get noPhaseTimeline =>
      'Este reloj no indica cuándo ocurrió cada fase del sueño, solo los totales de arriba. Estos son la VFC y el estrés que midió durante la noche.';

  @override
  String get stagesEstimated =>
      'Estimado por Fjelia a partir de la VFC y el estrés que tu reloj COROS midió durante la noche. Los totales de las fases son los de COROS; cuándo ocurrió cada fase es una aproximación.';

  @override
  String get nightCurvesBasis =>
      'La VFC y el estrés medidos durante la noche. La estimación de fases de arriba se basa en ellos.';

  @override
  String get swimShort =>
      'Normalmente basta con agua. No hacen falta geles: una comida normal antes y después cubre esta sesión.';

  @override
  String get swimPoolLong =>
      'Toma una bebida con carbohidratos en las pausas largas entre series, sobre todo si la sesión es intensa. En la piscina no hacen falta geles.';

  @override
  String get swimOpenFeeds =>
      'Planifica carbohidratos y líquidos en torno a los avituallamientos disponibles (barco, kayak, orilla). No dependas de lo que no puedas alcanzar con seguridad nadando.';

  @override
  String get swimOpenUnsupported =>
      'Sin asistencia no hay avituallamiento: come bien antes, ajusta la distancia a lo que eso cubre y reponte justo después.';

  @override
  String get swimOpenFeedsUnknown =>
      'Aguas abiertas: indica en «Editar estrategia» si hay avituallamiento (con o sin asistencia).';

  @override
  String get swimFluidPool =>
      'Hidratarse también cuenta en la piscina: en el agua se suda menos que en tierra, pero no nada. Deja una botella marcada en el borde y bebe en las pausas.';

  @override
  String get swimFluidOpen =>
      'La previsión no da la temperatura del agua y el agua fría reduce la sed: bebe antes de salir, en cada avituallamiento y justo después.';

  @override
  String get swimBeforeAfter =>
      'Antes: una comida habitual rica en carbohidratos 1–4 h antes. Después: unos 1 g de carbohidratos por kg con 20–25 g de proteína; si te has pesado, bebe unos 1,5 l por kg perdido, con algo de sodio.';

  @override
  String get swimNoDuration =>
      'Sin duración prevista: agua en el borde basta para la mayoría de sesiones; bebida con carbohidratos solo a partir de 90 minutos.';

  @override
  String swimCarryPool(String bottles, String bottleMl, String drinkCarbs) {
    return 'Sin geles. Botella en el borde: $bottles × $bottleMl ml; $drinkCarbs g de carbohidratos vienen de la bebida.';
  }

  @override
  String swimCarryOpen(String bottles, String bottleMl, String drinkCarbs) {
    return 'Sin geles mientras nadas. En los avituallamientos: $bottles × $bottleMl ml; $drinkCarbs g de carbohidratos vienen de la bebida.';
  }

  @override
  String swimPerBreak(String carbs, String fluid) {
    return 'Cada 20 minutos, en una pausa o avituallamiento: unos $carbs g de carbohidratos y $fluid ml.';
  }

  @override
  String get feedsLabel => 'Avituallamiento (aguas abiertas)';

  @override
  String get feedsSupported => 'Con asistencia (barco, kayak, orilla)';

  @override
  String get feedsUnsupported => 'Sin asistencia';

  @override
  String get feedsUnknown => 'Desconocido';

  @override
  String get ecgTitle => 'ECG';

  @override
  String get ecgChooseDevice => 'Elegir Polar H10';

  @override
  String get ecgStart => 'Grabar ECG';

  @override
  String get ecgStopSave => 'Detener y guardar';

  @override
  String get ecgImport => 'Importar archivo ECG';

  @override
  String get ecgHistory => 'Historial de ECG';

  @override
  String get ecgWaveform => 'Señal';

  @override
  String get ecgReport => 'Informe';

  @override
  String get ecgExportCsv => 'Exportar señal (CSV)';

  @override
  String get ecgExportMetadata => 'Exportar metadatos de ECG';

  @override
  String get ecgExportOriginal => 'Compartir archivo original';

  @override
  String get ecgRecording => 'Grabando ECG';

  @override
  String get ecgRecordingDate => 'Fecha y hora de grabación';

  @override
  String get ecgLinkedWorkout => 'Entrenamiento vinculado';

  @override
  String get ecgIndependent => 'Sin entrenamiento vinculado';

  @override
  String get ecgNoRecordings => 'Todavía no hay grabaciones de ECG.';

  @override
  String ecgSamples(int count) {
    return '$count muestras';
  }

  @override
  String ecgSignalGaps(int count) {
    return '$count interrupciones de señal';
  }

  @override
  String get ecgDeleteConfirm =>
      '¿Eliminar permanentemente esta grabación y su archivo original?';

  @override
  String get ecgDescription =>
      'Graba con Polar H10, importa señales CSV o guarda informes PDF.';

  @override
  String get ecgPrivacy =>
      'Se guarda en este dispositivo y se incluye en tus copias de seguridad. Las señales sin procesar no se envían a FjeliaAI.';

  @override
  String get ecgLimitations =>
      'Para grabación y revisión personal. Aquí no se han validado la VFC del ECG ni la calidad de señal; no se calculan diagnósticos ni puntuaciones de recuperación.';

  @override
  String get ecgImportLimitations =>
      'Los PDF de Garmin y Apple Watch son informes. Las señales requieren columnas CSV time_seconds (o time_ms) y ecg_uv (o ecg_mv).';

  @override
  String get ecgReportOnly =>
      'Solo informe. No hay muestras de señal disponibles. Comparte el archivo original para verlo.';

  @override
  String get indoorTitle => 'Entrenamiento en interior';

  @override
  String get indoorEquipment => 'Equipo de entrenamiento';

  @override
  String get indoorChooseEquipment => 'Elegir equipo';

  @override
  String get indoorChooseHeartRate => 'Elegir sensor de pulso';

  @override
  String get indoorStart => 'Iniciar grabación';

  @override
  String get indoorPause => 'Pausar grabación';

  @override
  String get indoorFinish => 'Finalizar y guardar';

  @override
  String get indoorSaved => 'Guardado en el historial';

  @override
  String get indoorExportFit => 'Compartir actividad FIT';

  @override
  String get indoorUnfinished => 'Grabaciones sin terminar';

  @override
  String get indoorReviewResume => 'Revisar o reanudar';

  @override
  String get indoorDiscard => 'Descartar grabación';

  @override
  String get indoorDiscardConfirm =>
      '¿Descartar permanentemente esta grabación sin terminar?';

  @override
  String get indoorExternalHeartRate => 'Usar sensor de pulso externo';

  @override
  String get indoorEquipmentHeartRate =>
      'Desactivado: usar el pulso del equipo';

  @override
  String get indoorCurrentInterval => 'Intervalo actual';

  @override
  String get indoorNextInterval => 'Siguiente intervalo';

  @override
  String get indoorPlanComplete => 'Intervalos planificados completados';

  @override
  String get indoorAuthorizeControl => 'Permitir control del equipo';

  @override
  String get indoorManualOverride => 'Usar control manual';

  @override
  String get indoorAutoPower =>
      'Seguir automáticamente la potencia de los intervalos';

  @override
  String get indoorApplyTarget => 'Aplicar objetivo';

  @override
  String get indoorDescription =>
      'Conecta un equipo Bluetooth FTMS y graba un entrenamiento en interior.';

  @override
  String get indoorKeepOpen =>
      'La grabación continúa en otra app o con la pantalla bloqueada. Pausa detiene los datos; usa los controles de la máquina para pausarla.';

  @override
  String get indoorFitHint =>
      'Guarda el archivo FIT o ábrelo en una app compatible desde el menú de compartir.';

  @override
  String get indoorNoEquipment =>
      'No se encontró equipo FTMS. Activa el equipo y su conexión Bluetooth.';

  @override
  String get indoorControlPrompt =>
      '¿Permitir que Fjelia cambie objetivos para esta sesión? Mantente cerca de los controles. Puedes volver al control manual cuando quieras.';

  @override
  String get indoorTreadmillSafety =>
      'Coloca la llave de seguridad y mantente cerca de los controles. Confirma solo cambios pequeños, hasta 0,5 km/h o 1% de inclinación. Usa el equipo para cambios mayores.';

  @override
  String get recordingTime => 'Tiempo de grabación';

  @override
  String get recordingSpeed => 'Velocidad';

  @override
  String get recordingPower => 'Potencia';

  @override
  String get recordingCadence => 'Cadencia / paladas';

  @override
  String get recordingIncline => 'Inclinación';

  @override
  String get recordingResistance => 'Resistencia';

  @override
  String get recordingSource => 'Origen';

  @override
  String get recordingNext => 'Siguiente paso';

  @override
  String get recordingConnecting => 'Conectando';

  @override
  String get recordingReconnecting => 'Reconectando';

  @override
  String get recordingInterrupted => 'Interrumpida';

  @override
  String get recordingPaused => 'En pausa';

  @override
  String get indoorMatrixReadOnly =>
      'Solo grabación en cintas Matrix. Ajusta velocidad e inclinación en la consola; el control remoto no está verificado para este modelo.';

  @override
  String ecgCoverage(String value) {
    return '$value% de muestras capturadas';
  }

  @override
  String get recordingBeforeRestore =>
      'Finaliza la grabación antes de restaurar una copia de seguridad.';

  @override
  String get gymTitle => 'Cintas del gimnasio';

  @override
  String get gymDescription =>
      'Graba con el teléfono, importa sesiones xID o escanea el resumen de la consola.';

  @override
  String get gymDirectConnection => 'Conexión directa';

  @override
  String get gymConsoleSupport =>
      'La conexión depende de la consola. Las consolas Matrix antiguas pueden ofrecer xID en lugar de datos Bluetooth en directo.';

  @override
  String get gymFindEquipment => 'Buscar equipos';

  @override
  String get gymLiveAvailable =>
      'Esta consola puede enviar datos directamente a Fjelia.';

  @override
  String get gymLiveUnavailable =>
      'No se encontraron datos en directo compatibles. Importa sesiones xID o guarda un resumen de la consola.';

  @override
  String get gymSpeedOnly =>
      'Hay velocidad y cadencia disponibles. Esta conexión no ofrece inclinación ni control remoto.';

  @override
  String get gymUseMachine => 'Usar este equipo';

  @override
  String get gymConnectionReport => 'Informe de conexión';

  @override
  String get gymShareReport => 'Compartir informe de conexión';

  @override
  String get gymXid => 'Matrix xID';

  @override
  String get gymXidDescription =>
      'Importa sesiones de cinta guardadas por la red xID de tu gimnasio.';

  @override
  String get gymPortal => 'Portal Netpulse del gimnasio';

  @override
  String get gymPortalHelp =>
      'Introduce la dirección del portal Netpulse facilitada por tu gimnasio.';

  @override
  String get gymPasscode => 'Código xID';

  @override
  String get gymSessionHelp =>
      'Tu sesión se guarda de forma segura. Tu código no se almacena.';

  @override
  String get gymAutoSync => 'Sincronizar sesiones xID automáticamente';

  @override
  String gymLastDays(int days) {
    return 'Últimos $days días';
  }

  @override
  String get gymLoadWorkouts => 'Cargar sesiones';

  @override
  String get gymNoWorkouts =>
      'No se encontraron sesiones de cinta en este período.';

  @override
  String gymSkipped(int count) {
    return 'Se omitieron $count sesiones ilegibles.';
  }

  @override
  String gymImported(int count, int duplicates) {
    return '$count sesiones importadas; $duplicates duplicados omitidos.';
  }

  @override
  String get gymSummary => 'Resumen de la cinta';

  @override
  String get gymSummaryDescription =>
      'Fotografía la pantalla final de la consola y revisa los valores antes de guardar.';

  @override
  String get gymTakePhoto => 'Tomar foto';

  @override
  String get gymChoosePhoto => 'Elegir foto';

  @override
  String get gymReview =>
      'Comprueba unidades, hora de inicio y valores. Las fotos se leen en el teléfono. Solo se guarda el resumen.';

  @override
  String get gymStartTime => 'Inicio de la sesión';

  @override
  String get gymDurationHelp =>
      'Introduce mm:ss o hh:mm:ss, por ejemplo 30:00.';

  @override
  String get gymDistanceUnit => 'Unidad de distancia';

  @override
  String get gymCalories => 'Calorías';

  @override
  String get manualRecordTitle => 'Grabar actividad';

  @override
  String get manualRecordDescription =>
      'Graba una actividad con GPS, ECG y frecuencia cardiaca opcionales. La grabación continúa al cambiar de app o bloquear la pantalla, hasta pulsar Pausa o Detener.';

  @override
  String get manualTreadmill => 'Carrera en cinta';

  @override
  String get manualChooseH10 => 'Elegir Polar H10';

  @override
  String get manualRecordEcg => 'Grabar ECG con Polar H10';

  @override
  String get manualChooseHelp =>
      'Elige un Polar H10 para grabar ECG y frecuencia cardiaca.';

  @override
  String manualEcgSegments(int count) {
    return 'Segmentos ECG vinculados: $count';
  }

  @override
  String get manualEcgInterrupted =>
      'ECG detenido. El cronómetro de la actividad sigue en marcha.';

  @override
  String get manualRestartEcg => 'Reiniciar grabación ECG';

  @override
  String get manualFinalDistance => 'Distancia final (opcional)';

  @override
  String get manualDiscardNote =>
      '¿Descartar esta actividad? Las grabaciones ECG permanecen en el historial ECG.';

  @override
  String get manualRecordHeartRate => 'Grabar frecuencia cardiaca';

  @override
  String get manualChooseHr => 'Elegir sensor cardiaco';

  @override
  String get manualHrWithEcg => 'Usa la misma conexión H10 que el ECG.';

  @override
  String get manualRecordGps => 'Grabar ruta GPS y distancia';

  @override
  String get manualGpsHelp =>
      'Para actividades al aire libre. Permite la ubicación precisa para grabar con la pantalla apagada.';

  @override
  String get manualGpsWaiting => 'Esperando una posición GPS precisa';

  @override
  String manualGpsAccuracy(int meters) {
    return 'Precisión GPS: $meters m';
  }

  @override
  String get manualRecordBp => 'Incluir mediciones de presión arterial';

  @override
  String get manualBpHelp =>
      'Muestra las mediciones de Hilo, Aktiia y Health tomadas durante la grabación, incluso tras sincronizaciones posteriores.';

  @override
  String get manualBpUnavailable =>
      'No se pudieron cargar las mediciones de presión arterial.';

  @override
  String get manualBpEmpty =>
      'Sin mediciones de presión arterial durante esta grabación.';

  @override
  String get manualHrDisconnected => 'Sensor cardiaco desconectado.';

  @override
  String get manualReconnectHr => 'Reconectar sensor cardiaco';

  @override
  String get manualBackgroundNotification =>
      'La grabación continúa con la pantalla apagada';

  @override
  String get ecgAskCoach => 'Comentarlo con FjeliaAI';

  @override
  String get ecgCoachWarningTitle => 'No es consejo médico';

  @override
  String get ecgCoachWarningBody =>
      'FjeliaAI no es un médico y no puede hacer un diagnóstico. Un ECG de banda pectoral tiene una sola derivación: no puede descartar un infarto ni otras enfermedades del corazón, y el análisis puede ser erróneo.\n\nDolor u opresión en el pecho, falta de aire, dolor en el brazo, la mandíbula o la espalda, sudor frío o desmayo: llama ahora al 112. No esperes la respuesta de la IA.\n\nLos valores analizados y 10 segundos de la señal en bruto van al modelo de IA elegido en los ajustes de IA.';

  @override
  String get ecgCoachUnderstood => 'Entendido';

  @override
  String get ecgCoachBanner =>
      'No es consejo médico. La IA no es un médico y no puede descartar un infarto. Emergencia: llama al 112.';

  @override
  String get ecgCoachCardTitle => 'Preanálisis del ECG';

  @override
  String get statusMeasured => 'Medido';

  @override
  String get ecgQuestionOverview => '¿Qué muestra mi ECG?';

  @override
  String get ecgQuestionRhythm => '¿Es regular mi ritmo cardíaco?';

  @override
  String get ecgQuestionDoctor => '¿Debería verlo un médico?';

  @override
  String get ecgFollowSymptoms => '¿Con qué síntomas debería ir al médico?';

  @override
  String get ecgFollowRiskFactors => '¿Qué cambian mis factores de riesgo?';

  @override
  String get ecgFollowTraining => '¿Puedo entrenar con normalidad?';

  @override
  String get ecgFollowBetterRecording => '¿Cómo grabo un ECG mejor?';

  @override
  String get manualTreadmillConnect =>
      'Conectar cinta de correr (Bluetooth, opcional)';

  @override
  String get manualTreadmillHelp =>
      'La velocidad, la distancia y la inclinación vienen entonces de la cinta. Sin conexión, introduce la distancia al final.';

  @override
  String get sportIndoorCycling => 'Ciclismo en interior';

  @override
  String get sportElliptical => 'Elíptica';

  @override
  String get sportStairClimber => 'Escaladora';

  @override
  String get manualWrongMachine =>
      'Este equipo no corresponde al deporte elegido.';

  @override
  String get manualEquipmentHelp =>
      'Conecta un equipo Bluetooth (FTMS). La velocidad, la potencia, la cadencia y la distancia vienen del equipo.';

  @override
  String get plusTitle => 'Registrar';

  @override
  String get plusStartWorkout => 'Empezar entreno';

  @override
  String get plusStartWorkoutHint =>
      'En directo con GPS, cinta o bici indoor · ECG y pulso';

  @override
  String get plusGroupTraining => 'Entrenamiento';

  @override
  String get plusGroupHeart => 'Corazón y circulación';

  @override
  String get plusGroupBody => 'Cuerpo';

  @override
  String get plusGroupRecovery => 'Recuperación';

  @override
  String get plusLogWorkout => 'Añadir entreno';

  @override
  String get plusLogWorkoutHint => 'Una sesión pasada, a mano';

  @override
  String get plusImport => 'Importar';

  @override
  String get plusImportHint => 'Strava, FIT, GPX, cinta del gimnasio';

  @override
  String get plusEcg => 'Grabar ECG';

  @override
  String get plusEcgHint => 'Polar H10 o archivo ECG';

  @override
  String get plusHrv => 'Check de VFC';

  @override
  String get plusHrvHint => 'Medición corta con Polar H10';

  @override
  String get plusBpMeasure => 'Medir con el manguito Hilo';

  @override
  String get plusBpMeasureHint => 'Conecta el manguito Hilo por Bluetooth';

  @override
  String get plusBpLog => 'Anotar tensión';

  @override
  String get plusBpLogHint => 'Escribe una medición';

  @override
  String get plusBpReport => 'Informe Hilo';

  @override
  String get plusBpReportHint => 'Importar el PDF';

  @override
  String get plusSpo2 => 'SpO₂ y pulso';

  @override
  String get plusSpo2Hint => 'Desde un pulsioxímetro';

  @override
  String get plusWeigh => 'Pesarse';

  @override
  String get plusWeighHint => 'Báscula RENPHO por Bluetooth';

  @override
  String get plusWeightLog => 'Anotar peso';

  @override
  String get plusWeightLogHint => 'Peso, grasa, IMC';

  @override
  String get plusWaist => 'Cintura';

  @override
  String get plusWaistHint => 'Perímetro y ratios';

  @override
  String get plusGrip => 'Fuerza de agarre';

  @override
  String get plusGripHint => 'Valor del dinamómetro';

  @override
  String get plusSleep => 'Anotar sueño';

  @override
  String get plusSleepHint => 'Duración, profundo y REM';

  @override
  String get recPace => 'Ritmo (min/km)';

  @override
  String get recAvgPace => 'Ritmo medio';

  @override
  String get recPace500 => 'Ritmo (min/500 m)';

  @override
  String get recSpeedKmh => 'Velocidad (km/h)';

  @override
  String get recPowerW => 'Potencia (W)';

  @override
  String get recDistanceKm => 'Distancia (km)';

  @override
  String get recHeartRate => 'Pulso';

  @override
  String get recMap => 'Mapa';

  @override
  String get recStart => 'Iniciar';

  @override
  String get recResume => 'Reanudar';

  @override
  String get recFinish => 'Terminar';

  @override
  String get recDiscard => 'Descartar';

  @override
  String get recLive => 'Grabando';

  @override
  String get recNew => 'Nueva actividad';

  @override
  String get recCadence => 'Cadencia';

  @override
  String get recMachine => 'Equipo';

  @override
  String get recGps => 'GPS';

  @override
  String get recEcg => 'ECG';

  @override
  String get recBloodPressure => 'Tensión';

  @override
  String get recBannerOpen => 'Toca para abrir';

  @override
  String get bpActivityHint =>
      'Los manguitos a menudo no miden en movimiento. Las mediciones de antes o después de la actividad no aparecen aquí.';

  @override
  String objectiveKeyLong(String sport, String goal) {
    return '$sport: sesión larga clave para $goal';
  }

  @override
  String seasonKeyRides(int n) {
    return 'En $n semanas una sesión larga clave avanza hacia la mitad de la prueba, una vez por bloque y nunca junto a otra prueba.';
  }

  @override
  String seasonEventAsLong(int n) {
    return 'En $n semanas otra prueba es la sesión larga para un objetivo mayor.';
  }

  @override
  String objectiveThreshold(String sport, String goal) {
    return '$sport en umbral para $goal';
  }

  @override
  String objectiveHills(String sport, String goal) {
    return '$sport en cuesta para $goal';
  }

  @override
  String objectiveOpeners(String goal) {
    return 'Activación corta para $goal';
  }

  @override
  String get planAdjustedTitle => 'Plan ajustado automáticamente';

  @override
  String planAdjSwap(String session, String day, String from) {
    return '$session: hecha el $day en lugar del $from.';
  }

  @override
  String planAdjSubstitute(String activity, String session, String from) {
    return '$activity cuenta como $session del $from.';
  }

  @override
  String planAdjStrengthCredit(String activity, String session) {
    return '$activity cubre la fuerza de piernas de $session.';
  }

  @override
  String planAdjMoved(String session, String day) {
    return '$session pasa al $day, que quedó libre.';
  }

  @override
  String planAdjMovedEasy(String session, String day, String activity) {
    return '$session pasa al $day, más suave: tus piernas se recuperan de $activity.';
  }

  @override
  String get planAdjUndone => 'Cambio deshecho.';

  @override
  String get shortSessionTitle => 'Más corto de lo previsto: ¿por qué?';

  @override
  String shortSessionLine(String session, int done, int planned) {
    return '$session: $done de $planned min';
  }

  @override
  String get shortReasonTime => 'Sin tiempo';

  @override
  String get shortReasonWeather => 'Tiempo';

  @override
  String get shortReasonFatigue => 'Cansado';

  @override
  String get shortReasonPain => 'Dolor';

  @override
  String get shortReasonOther => 'Otro';

  @override
  String get styleTitle => 'Estilo';

  @override
  String get styleAuto => 'Automático';

  @override
  String get styleAutoHint =>
      'Sigue a tu teléfono: LightFjelia de día, DarkFjelia de noche.';

  @override
  String get connectMyWhoosh => 'Conectar MyWhoosh';

  @override
  String get myWhooshSubtitle =>
      'Inicia sesión con tu cuenta de MyWhoosh para traer tus rodajes indoor con potencia, cadencia y frecuencia cardíaca.';

  @override
  String get myWhooshCredentialsInfo =>
      'Las credenciales de MyWhoosh se guardan cifradas en tu dispositivo. Fjelia lee tus rodajes directamente de MyWhoosh, a través de la interfaz de la app de MyWhoosh. Fjelia no está afiliada a MyWhoosh.';

  @override
  String get myWhooshTile => 'Rodajes indoor';

  @override
  String get myWhooshSignedInElsewhere =>
      'MyWhoosh solo permite una sesión por cuenta y has iniciado sesión en otro dispositivo. Cierra MyWhoosh allí (cierra sesión si hace falta) y vuelve a intentarlo.';

  @override
  String syncSignInAgain(String platform) {
    return '$platform: vuelve a iniciar sesión en Ajustes → Conexiones.';
  }

  @override
  String syncPlatformFailed(String platform) {
    return '$platform: no se pudo cargar nada. Fjelia lo intentará de nuevo en la próxima sincronización.';
  }

  @override
  String get recAutoPause => 'Pausa automática';

  @override
  String get recAutoPauseHelp =>
      'Detiene el tiempo mientras estás parado, por ejemplo en un semáforo.';

  @override
  String get recAutoPaused => 'En pausa automática';

  @override
  String get recLap => 'Vuelta';

  @override
  String get recLastKm => 'Último km';

  @override
  String get splitsTitle => 'Parciales';

  @override
  String get lapsTitle => 'Vueltas';

  @override
  String get errOffline =>
      'Sin conexión. Comprueba Internet e inténtalo de nuevo.';

  @override
  String get errSignInAgain =>
      'Tu inicio de sesión ya no es válido. Vuelve a iniciar sesión en Ajustes → Conexiones.';

  @override
  String get errWrongLogin =>
      'El usuario o la contraseña no es correcta. Comprueba ambos.';

  @override
  String get errLoginBlocked =>
      'Demasiados intentos de inicio de sesión. Inténtalo de nuevo en 30 minutos.';

  @override
  String get errWrongCode =>
      'El código no ha funcionado. Introduce de nuevo el más reciente.';

  @override
  String get errService =>
      'El servicio no ha podido hacerlo ahora. Inténtalo más tarde.';

  @override
  String get errBluetoothOff =>
      'El Bluetooth está apagado o no permitido. Actívalo y permítelo para Fjelia.';

  @override
  String get errScanBusy =>
      'Ya hay otra búsqueda Bluetooth en curso. Inténtalo en un momento.';

  @override
  String get errOtherRecording =>
      'Termina primero la otra grabación o medición.';

  @override
  String get errKeepOpen =>
      'Mantén Fjelia abierta hasta que empiece la grabación.';

  @override
  String get errSensorLost =>
      'El sensor ha perdido la conexión. Conéctalo de nuevo y repite.';

  @override
  String get errSensorUnsupported =>
      'Este dispositivo no ofrece los datos necesarios.';

  @override
  String get errMachineReconnecting =>
      'Conexión perdida. Fjelia se está reconectando; el tiempo sigue.';

  @override
  String get errMachineLost =>
      'Vuelve a conectar la máquina, o termina y guarda lo que hay.';

  @override
  String get errMachineRefused =>
      'La máquina no lo ha aceptado. Usa sus propios controles.';

  @override
  String get errLocationOff =>
      'La ubicación está desactivada o no permitida. Permítela en los ajustes o graba sin GPS.';

  @override
  String get errGpsGone =>
      'Sin GPS ahora mismo. El tiempo y los sensores siguen.';

  @override
  String get errCheckValues => 'Comprueba los valores introducidos.';

  @override
  String get errGone => 'Esta entrada ya no existe.';

  @override
  String get errNotInBuild =>
      'Esto no está disponible en esta versión de Fjelia.';

  @override
  String get errFile => 'No se ha podido leer este archivo.';

  @override
  String get errMatchEquipment =>
      'Conecta un equipo adecuado para el deporte previsto.';

  @override
  String get errNotSaved =>
      'No se ha podido guardar. Pausa e inténtalo de nuevo.';

  @override
  String get errAi => 'Fjelia AI no ha podido responder. Inténtalo más tarde.';

  @override
  String get errMonitor =>
      'El tensiómetro no ha enviado nada. Reinicia la transferencia o el emparejamiento y mantenlo cerca.';

  @override
  String get errUnknown => 'Algo ha salido mal. Inténtalo de nuevo.';

  @override
  String get histConnecting => 'Conectando con tus cuentas…';

  @override
  String histLoading(String name) {
    return '$name: cargando actividades y datos de salud…';
  }

  @override
  String histDone(String name) {
    return '$name: actividades y datos de salud cargados';
  }

  @override
  String histOlder(String name) {
    return '$name: cargando sesiones anteriores…';
  }

  @override
  String get histZones => 'Aplicando las zonas de frecuencia cardíaca…';

  @override
  String get histPlan => 'Ajustando tu plan de entrenamiento…';

  @override
  String get histStopped =>
      'La importación del historial se ha detenido. Puedes reiniciarla con el botón de sincronización.';

  @override
  String get openActivity => 'Abrir actividad';

  @override
  String get shareWorkout => 'Compartir entrenamiento';

  @override
  String get shareFitFile => 'Compartir como archivo FIT';

  @override
  String get shareFitFileHint =>
      'Para Strava, COROS, TrainingPeaks y otras apps';

  @override
  String get sendToGarmin => 'Enviar a Garmin Connect';

  @override
  String get sendToGarminHint => 'Sube el entrenamiento a tu cuenta de Garmin';

  @override
  String get sentToGarmin => 'Enviado a Garmin Connect';

  @override
  String get alreadyOnGarmin => 'Este entrenamiento ya está en Garmin Connect';

  @override
  String get missedWorkoutPastTitle => 'Entrenamiento perdido';

  @override
  String get leaveIt => 'Dejarlo así';

  @override
  String get reviewChange => 'Ver';

  @override
  String get keepPlan => 'Mantener el plan';

  @override
  String get missedYesterdayTitle => 'Perdido ayer';

  @override
  String get proposalReplanTitle => '¿Recalcular tu plan?';

  @override
  String get proposalRestTitle => '¿Hoy mejor descanso?';

  @override
  String get proposalRecoveryTitle => '¿Hoy solo suave?';

  @override
  String get proposalEasierTitle => '¿Hoy algo más suave?';

  @override
  String get proposalReplanBody =>
      'La carga o la VFC apuntan a un plan recalculado.';

  @override
  String get proposalCardTitle => 'Sugerencia para hoy';

  @override
  String get replanMissed => 'Reprogramar';

  @override
  String get askBeforePlanChanges => 'Preguntar antes de cambiar el plan';

  @override
  String get askBeforePlanChangesHint =>
      'La preparación y las tendencias proponen cambios, tú decides. Desactivado: Fjelia ajusta el plan sola.';

  @override
  String missedOnDayTitle(String day) {
    return 'Perdido el $day';
  }

  @override
  String missedPastBody(String names) {
    return '$names. ¿Mover u omitir?';
  }

  @override
  String proposalDropsLine(String title) {
    return '$title se cancela';
  }

  @override
  String proposalChangeLine(String from, String to) {
    return '$from → $to';
  }

  @override
  String get proposalAnswered => 'Ya respondido, no queda nada por decidir.';

  @override
  String get ecgTrainingWarningTitle => 'Solo para entrenar';

  @override
  String get ecgTrainingWarningBody =>
      'Fjelia no interpreta los ECG desde el punto de vista médico. FjeliaAI solo explica la frecuencia cardíaca, la VFC y la calidad de la señal para tu entrenamiento. No dice nada sobre enfermedades cardíacas ni trastornos del ritmo: para eso, exporta la grabación y enséñasela a un médico.\n\nDolor u opresión en el pecho, falta de aire, dolor en el brazo, la mandíbula o la espalda, sudor frío o desmayo: llama ahora al 112.\n\nLa frecuencia cardíaca, la VFC y la calidad de la señal se envían al modelo de IA elegido en los ajustes de IA.';

  @override
  String get ecgQuestionTraining => '¿Qué dice mi ECG para el entrenamiento?';

  @override
  String get ecgFollowHrv => '¿Qué dice la VFC de mi recuperación?';

  @override
  String get ecgFollowHeartRate => '¿Cómo evolucionó mi frecuencia cardíaca?';

  @override
  String get bioLeanMuchYounger => 'Mucho más joven';

  @override
  String get bioLeanYounger => 'Más joven';

  @override
  String get bioLeanEven => 'Justo en la media';

  @override
  String get bioLeanOlder => 'Algo de margen';

  @override
  String get bioLeanMuchOlder => 'Mucho margen';

  @override
  String get fitnessSameAsAge => 'En forma como tu edad';

  @override
  String get lifespanBandTitle => 'Tu horizonte de vida';

  @override
  String get lifespanBandNote =>
      'Un rango de la estadística para personas con valores parecidos, no una predicción para ti.';

  @override
  String get factorHelps => 'Te ayuda';

  @override
  String get factorSlows => 'Te frena';

  @override
  String get bioFactorBloodPressure => 'Presión arterial';

  @override
  String get bioFactorVisceralFat => 'Grasa visceral';

  @override
  String get bioFactorLipids => 'Lípidos en sangre';

  @override
  String get bioFactorInflammation => 'Inflamación (PCR)';

  @override
  String get bioFactorKidney => 'Función renal';

  @override
  String get bioAgeModelNote =>
      'La edad de forma compara tu VO₂máx con normas por edad. El horizonte de vida sale de un modelo basado en estudios: ni afirmación médica ni predicción personal.';

  @override
  String fitnessYoungerBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años más joven que tu edad',
      one: '1 año más joven que tu edad',
    );
    return '$_temp0';
  }

  @override
  String fitnessOlderBy(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años por encima de tu edad',
      one: '1 año por encima de tu edad',
    );
    return '$_temp0';
  }

  @override
  String lifespanBandYears(int low, int high) {
    return '$low–$high';
  }

  @override
  String todayAge(int age) {
    return 'Hoy $age';
  }

  @override
  String get vo2ClassBelowAvg => 'por debajo de la media';

  @override
  String get vo2ClassAverage => 'en la media';

  @override
  String get vo2ClassAboveAvg => 'por encima de la media';

  @override
  String get vo2ClassGood => 'bueno';

  @override
  String get vo2ClassExcellent => 'excelente';

  @override
  String get vo2ClassElite => 'élite';

  @override
  String get fjeliaProHint =>
      'FjeliaPro te ofrece información y análisis más detallados.';

  @override
  String get rowingStrokeRate => 'Paladas / min';

  @override
  String rowingStrokeAverage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ø $count paladas',
      one: 'Ø 1 palada',
    );
    return '$_temp0';
  }

  @override
  String get rowingTapToSwitch => 'Toca para cambiar';

  @override
  String get copyAnswer => 'Copiar respuesta';

  @override
  String get answerCopied => 'Copiado ✨';

  @override
  String get coachMemories => 'Tarjetas de memoria';

  @override
  String get coachMemoriesIntro =>
      'Cuéntale a FjeliaAI lo que siempre debe saber. Tus tarjetas van en cada chat.';

  @override
  String get coachMemoryNew => 'Nueva tarjeta';

  @override
  String get coachMemoryTitle => 'Título';

  @override
  String get coachMemoryTitleHint => 'p. ej. Rodilla izquierda';

  @override
  String get coachMemoryBody => '¿Qué debe saber FjeliaAI?';

  @override
  String get coachMemoryBodyHint =>
      'p. ej. Correr cuesta abajo me duele desde la primavera. Cuesta arriba, bien.';

  @override
  String get coachMemoryEmpty => 'Aún no hay tarjetas. Crea la primera 🔥';

  @override
  String get coachMemoryDeleteQuestion => '¿Eliminar esta tarjeta?';

  @override
  String coachMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas en la memoria de FjeliaAI',
      one: '1 tarjeta en la memoria de FjeliaAI',
      zero: 'Sin tarjetas',
    );
    return '$_temp0';
  }

  @override
  String get sportSkiErg => 'SkiErg (esquí de fondo indoor)';

  @override
  String get weatherRain => 'LLUVIA';

  @override
  String weatherLowHigh(int low, int high) {
    return 'Mín. $low° · Máx. $high°';
  }

  @override
  String get weatherDayPeak => 'Pico del día';

  @override
  String get weatherDayTotal => 'Total del día';

  @override
  String get proTagline => 'FjeliaAI. A nivel pro.';

  @override
  String get proBenefitCoach =>
      'FjeliaAI con el modelo Pro: más rápido, más completo, cuota propia';

  @override
  String get proBenefitMemory =>
      'Tarjetas de memoria: lo que FjeliaAI debe saber siempre';

  @override
  String get proBenefitEcg => 'Análisis detallado del ECG';

  @override
  String get proBenefitCopy => 'Copia respuestas con un toque';

  @override
  String get proMonthly => 'Mensual';

  @override
  String get proYearly => 'Anual';

  @override
  String proPerMonth(String price) {
    return '$price / mes';
  }

  @override
  String proPerYear(String price) {
    return '$price / año';
  }

  @override
  String get proBestValue => 'MEJOR PRECIO';

  @override
  String get proSubscribe => 'Obtener FjeliaPro';

  @override
  String get proRestore => 'Restaurar compras';

  @override
  String get proManage => 'Gestionar suscripción';

  @override
  String proActiveUntil(String date) {
    return 'Pro activo hasta el $date';
  }

  @override
  String get proAutoRenew =>
      'La suscripción se renueva automáticamente salvo que la canceles al menos 24 horas antes del final del periodo en los ajustes de tu cuenta de Apple. El pago se carga en tu cuenta de Apple.';

  @override
  String get proTerms => 'Condiciones de uso';

  @override
  String get proPrivacy => 'Privacidad';

  @override
  String get proProblemStore => 'El App Store no completó la compra.';

  @override
  String get proProblemService =>
      'Tu compra está, pero aún no se pudo verificar. Fjelia lo intentará de nuevo en el próximo inicio.';

  @override
  String get proProblemNothing =>
      'No hay ninguna suscripción de FjeliaPro para restaurar.';

  @override
  String get proProblemNotActive => 'Esta suscripción ha finalizado.';

  @override
  String get proUnavailable =>
      'Ahora no se pueden cargar las suscripciones. Inténtalo más tarde.';

  @override
  String get proWelcome => 'Bienvenido a FjeliaPro 🔥';

  @override
  String get proUsesFjeliaAi =>
      'El modelo Pro responde cuando en los ajustes de IA está elegido «Fjelia AI».';

  @override
  String get proToolsTitle => 'Análisis Pro';

  @override
  String get proPlanCheck => 'Revisión del plan de hoy';

  @override
  String get proPlanCheckHint => '¿Encaja el plan de hoy con tu recuperación?';

  @override
  String get proWeekReview => 'Resumen semanal';

  @override
  String get weeklyReviewPushTitle => 'Tu semana en resumen';

  @override
  String get weeklyReviewPushBody =>
      'La semana ha terminado. Toca para ver cómo fue.';

  @override
  String get weeklyReviewReadyTitle => 'Tu resumen semanal está listo';

  @override
  String get weeklyReviewReadyBody => 'Toca para leer cómo fue tu semana.';

  @override
  String get weeklyReviewChannel => 'Resumen semanal';

  @override
  String get weeklyReviewAuto => 'Resumen semanal automático';

  @override
  String get weeklyReviewAutoHint =>
      'Al inicio de cada semana (00:00) un aviso, y Fjelia AI Pro escribe el resumen de la semana pasada en cuanto la app se ejecuta. Para ello, tu contexto de entrenamiento se envía a Fjelia AI Pro.';

  @override
  String get weekDiaryTitle => 'Resúmenes semanales';

  @override
  String get weekDiaryOpen => 'Resúmenes anteriores';

  @override
  String get weekDiaryEmpty =>
      'Aún no hay resúmenes. Fjelia escribe el primero al inicio de la próxima semana, o puedes crearlo ahora.';

  @override
  String weekDiaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String weekDiaryWeek(int week) {
    return 'Semana $week';
  }

  @override
  String get weekDiaryHours => 'Horas';

  @override
  String get proWeekReviewHint =>
      'Qué funcionó y qué cambiar la próxima semana';

  @override
  String get proRacePlan => 'Plan de carrera';

  @override
  String proRacePlanHint(String race) {
    return '$race: tapering, ritmo, avituallamiento';
  }

  @override
  String get proSeason => 'Análisis de temporada';

  @override
  String get proSeasonHint => 'Objetivos, fases y riesgos de tu temporada';

  @override
  String get proAnalysisCreate => 'Crear análisis';

  @override
  String get proAnalysisRedo => 'Crear de nuevo';

  @override
  String proAnalysisFrom(String time) {
    return 'Creado $time';
  }

  @override
  String get proAnalysisWorking => 'El modelo grande está analizando…';

  @override
  String get proAnalysisFailed =>
      'El análisis no ha funcionado. Inténtalo de nuevo.';

  @override
  String get proBenefitPlanCheck =>
      'Propuesta matinal y revisión del plan: FjeliaAI adapta el entrenamiento del día';

  @override
  String get proBenefitReview => 'Resumen semanal y análisis de temporada';

  @override
  String get proBenefitRacePlan =>
      'Plan de carrera: tapering, ritmo, avituallamiento';

  @override
  String get statsTitle => 'Estadísticas';

  @override
  String get statsLast4Weeks => 'Últimas 4 semanas · por semana';

  @override
  String get statsElevation => 'Desnivel';

  @override
  String get statsAllTimeTotals => 'Total';

  @override
  String get statsBestEfforts => 'Mejores marcas';

  @override
  String get statsLongest => 'Más larga';

  @override
  String get statsMostElevation => 'Más desnivel';

  @override
  String get statsNone => 'Aún no hay actividades.';

  @override
  String get proBenefitStats =>
      'Estadísticas: mejores marcas, este año y las últimas 4 semanas';

  @override
  String get statsFourWeeks => '4 semanas';

  @override
  String get statsTickerWeek => 'por semana, últimas 4 semanas';

  @override
  String statsTickerYear(String year) {
    return 'en $year';
  }

  @override
  String statsTickerBest(String distance) {
    return 'Mejor $distance';
  }

  @override
  String get statsPerWeekShort => '/ semana';

  @override
  String get gripLeft => 'Izquierda';

  @override
  String get gripRight => 'Derecha';

  @override
  String get muscleShort => 'Músculo';

  @override
  String vsYesterday(String arrow) {
    return '$arrow vs. ayer';
  }

  @override
  String get proposalProCoach => 'FjeliaAI escribe el aviso de la mañana';

  @override
  String get proposalProCoachHint =>
      'FjeliaPro: la preparación, el plan y el contexto de salud de hoy se envían a Fjelia AI Pro, que redacta la propuesta poco después de la sincronización matinal.';

  @override
  String get proCoachAskTitle =>
      '¿FjeliaAI redacta la notificación de la mañana?';

  @override
  String get proCoachAskBody =>
      'Cuando el control de forma sugiere cambiar el entrenamiento del día, FjeliaPro puede redactar la notificación de la mañana. Para ello, Fjelia envía las sesiones del día y del día siguiente, el resto de la semana, tus ajustes de entrenamiento, la previsión del tiempo, los objetivos de competición sin nombre y el resumen de salud a Fjelia AI Pro (Mistral en la UE, OpenAI como alternativa), sin preguntar cada vez.\n\nSin esto, las propuestas se crean en tu dispositivo con reglas fijas. Puedes cambiarlo cuando quieras en Ajustes → Entrenamiento.';

  @override
  String get proCoachAskAllow => 'Permitir';

  @override
  String get proCoachAskDeny => 'Mantener en el dispositivo';

  @override
  String get heatShort => 'Calor';

  @override
  String get coachRevisionLabel => 'Propuesta de FjeliaAI';

  @override
  String get revisionBefore => 'Antes';

  @override
  String get revisionAfter => 'Después';

  @override
  String get revisionSwapped => 'Intercambiado';

  @override
  String get revisionRestDay => 'Día de descanso';

  @override
  String get revisionDropped => 'omitido';

  @override
  String get revisionAccept => 'Aceptar';

  @override
  String revisionSets(String sets, String reps) {
    return '$sets × $reps';
  }

  @override
  String get testMorningProposal => 'Probar propuesta matinal';

  @override
  String get testMorningProposalHint =>
      'Ejecuta ahora el control matinal con preparación amarilla; el aviso llega en 5 segundos.';

  @override
  String get proposalRulesEasier =>
      'La recuperación aún no es completa: las sesiones de hoy serán más cortas y suaves, su objetivo se mantiene.';

  @override
  String get proposalRulesRecovery =>
      'Señales claras de fatiga: hoy solo suave o descanso.';

  @override
  String get proposalCoachUnavailable =>
      'No se pudo contactar con FjeliaAI; esta es la propuesta según las reglas.';

  @override
  String get revisionKeep => 'Se queda como estaba';

  @override
  String get revisionAlternative => 'Alternativa';

  @override
  String get revisionTakeAlternative => 'Aceptar esto en su lugar';

  @override
  String proposalForDay(String day) {
    return 'Propuesta para $day';
  }

  @override
  String get proposalDayTomorrow => 'mañana';

  @override
  String get feelingQuestion => '¿Cómo te sientes hoy?';

  @override
  String get feelingGood => 'Bien';

  @override
  String get feelingTired => 'Cansado';

  @override
  String get feelingSore => 'Agujetas';

  @override
  String get feelingIll => 'Enfermo';

  @override
  String get feelingShort => 'Poco tiempo';

  @override
  String get feelingAsking => 'FjeliaAI lo vuelve a pensar…';

  @override
  String get proSwitchTitle => '¿Cambiar a ProAI?';

  @override
  String proSwitchBody(String provider) {
    return 'Tu suscripción FjeliaPro está activa. ¿Quieres que FjeliaAI use ProAI a partir de ahora en lugar de $provider?';
  }

  @override
  String get proAiRouting =>
      'FjeliaAI y las propuestas diarias usan ProAI; el plan de carrera y el análisis de temporada usan solos el modelo mayor ProAI-deep.';

  @override
  String proActiveUntilShort(String date) {
    return 'Activa hasta el $date';
  }

  @override
  String shortSessionNote(int done, int planned) {
    return 'Más corto de lo previsto ($done de $planned min)';
  }

  @override
  String get noteForCoach => 'Nota para el coach (opcional)';

  @override
  String get activityNote => 'Nota';

  @override
  String get activityNoteAdd => 'Añade una nota para el coach';

  @override
  String get plusOmronBle => 'Buscar tensiómetros BLE';

  @override
  String get plusOmronBleHint =>
      'Busca tensiómetros Bluetooth estándar y perfiles Omron compatibles.';

  @override
  String get bpMonitorsTitle => 'Tensiómetros Bluetooth';

  @override
  String get bpMonitorsNone =>
      'Aún no hay ningún aparato guardado. Añade tu manguito Hilo, Omron o tensiómetro Bluetooth estándar.';

  @override
  String get bpMonitorAdd => 'Añadir aparato';

  @override
  String get bpMonitorKindMemory => 'Omron o estándar';

  @override
  String get bpMonitorKindHiloCuff => 'Manguito Hilo';

  @override
  String get bpMonitorKindOmron => 'Omron o tensiómetro Bluetooth';

  @override
  String get bpMonitorLive => 'Mide cuando lo pides';

  @override
  String get bpMonitorMemory => 'Lee las mediciones guardadas';

  @override
  String get bpMonitorModel => 'Modelo del aparato';

  @override
  String get bpMonitorStandard => 'Tensiómetro Bluetooth estándar';

  @override
  String get bpMonitorFound => 'Aparato encontrado';

  @override
  String get bpMonitorSearch => 'Buscar aparatos';

  @override
  String get bpMonitorNoneFound =>
      'No se encontró ningún aparato. Activa el Bluetooth y despierta el tensiómetro.';

  @override
  String get bpMonitorChoose => '¿Con qué aparato mides?';

  @override
  String get plusBpBle => 'Presión arterial por Bluetooth';

  @override
  String get plusBpBleHint =>
      'Mide con tu aparato guardado o recupera sus mediciones';

  @override
  String get sleepEcgTitle => 'Record sleep';

  @override
  String get sleepEcgHint => 'ECG and movement with Polar H10';

  @override
  String get sleepEcgDescription =>
      'Registra simultáneamente el ECG a 130 Hz y el movimiento en tres ejes a 25 Hz. Lleva el Polar H10 y mantén el iPhone dentro del alcance del Bluetooth. La estimación de las fases del sueño es opcional y se ejecuta por separado; no se calcula la frecuencia respiratoria ni se generan hallazgos médicos.';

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
      'Datos brutos del ECG y el movimiento registrados durante la noche. Puedes iniciar por separado una estimación experimental de las fases del sueño. No se calcula la frecuencia respiratoria ni se generan hallazgos médicos.';

  @override
  String get sleepEcgExportRaw => 'Export raw ECG + movement CSVs';

  @override
  String get sleepEcgStagesTitle => 'Fases del sueño estimadas';

  @override
  String get sleepEcgStagesButton => 'Estimar fases del sueño';

  @override
  String get sleepEcgStagesAgain => 'Volver a estimar';

  @override
  String get sleepEcgStagesDisclaimer =>
      'Estimación experimental a partir del ECG del Polar H10 con un modelo de investigación que solo usa ECG. N1 y N2 se agrupan como sueño ligero. No es una polisomnografía ni una medición médica.';

  @override
  String get sleepEcgStagesWorking => 'Estimando las fases del sueño…';

  @override
  String get sleepEcgStagesFailed =>
      'No se pudieron estimar las fases del sueño. Comprueba que la grabación esté completa e inténtalo de nuevo.';

  @override
  String get replacementPreviewTitle => 'Revisar entrenamiento de sustitución';

  @override
  String replacementGoalLoad(String objective, int load) {
    return 'Objetivo: $objective · carga prevista $load';
  }

  @override
  String replacementHistoryEstimate(
    int count,
    int sampleCount,
    int averageCount,
  ) {
    return 'Estimado a partir de $count entrenamientos recientes en este deporte: $sampleCount con datos de frecuencia cardíaca asignados a tus zonas, $averageCount solo con la frecuencia cardíaca media.';
  }

  @override
  String replacementLimitedHistoryEstimate(int count) {
    return 'Entrenamientos recientes aprovechables en este deporte: $count. Son muy pocos para tu historial personal, así que Fjelia usa una estimación prudente para el deporte.';
  }

  @override
  String get replacementFallbackEstimate =>
      'No hay suficientes datos de entrenamiento recientes para este deporte. La duración es una estimación prudente.';

  @override
  String get replacementEstimateDisclaimer =>
      'La duración estima una carga cardiovascular similar. La técnica, el esfuerzo muscular y la carga mecánica pueden seguir siendo distintos.';

  @override
  String get replacementRestSuggestion =>
      'Descansar podría ser la mejor opción para tu plan de entrenamiento actual.';

  @override
  String get replacementObjectiveRecovery => 'Recuperación';

  @override
  String get replacementObjectiveBase => 'Resistencia de base';

  @override
  String get replacementObjectiveTempo => 'Tempo';

  @override
  String get replacementObjectiveThreshold => 'Umbral';

  @override
  String get replacementObjectiveVo2 => 'VO₂máx';

  @override
  String get replacementObjectiveLong => 'Resistencia larga';

  @override
  String get replacementWarningNoHistory =>
      'No hay suficiente historial de carga reciente para este deporte.';

  @override
  String replacementWarningLimitedHistory(int count) {
    return 'Entrenamientos recientes aprovechables en este deporte: $count de los 5 necesarios. La duración es una estimación prudente.';
  }

  @override
  String get replacementWarningStructureMinimum =>
      'Los intervalos de esfuerzo y recuperación se mantienen como estaban planificados, por eso la sustitución es más larga que la duración estimada.';

  @override
  String get replacementWarningRunningStructure =>
      'Los intervalos superarían el límite de carrera. En su lugar, Fjelia propone una carrera suave dentro del límite.';

  @override
  String get replacementWarningRunningCap =>
      'El volumen de carrera se ha limitado con prudencia para reducir el estrés mecánico.';

  @override
  String get replacementWarningLong =>
      'Las sesiones largas no se pueden sustituir del todo por otro deporte. Revisa la duración o elige descansar.';

  @override
  String get replacementWarningRace =>
      'Este entrenamiento tiene prioridad de competición; puede que no se conserve su beneficio específico del deporte.';

  @override
  String get replacementWarningSwim =>
      'Se conserva parte del estímulo aeróbico, pero no la técnica de natación ni las exigencias musculares específicas.';

  @override
  String get replacementWarningStrength =>
      'Los entrenamientos de fuerza y de resistencia no son equivalentes y no pueden conservar el mismo efecto de entrenamiento.';

  @override
  String get replacementWarningNearby =>
      'Hay otro entrenamiento intenso en un plazo de 72 horas. Revisa la recuperación y la separación entre sesiones.';

  @override
  String get replacementWarningWeekly =>
      'Este entrenamiento supone una gran parte de la carga de entrenamiento prevista esta semana.';

  @override
  String get replacementWarningLowRecovery =>
      'Tu última puntuación de recuperación guardada es baja. Plantéate reducir la intensidad o descansar.';

  @override
  String get replacementWarningRecentVolume =>
      'Tu carga de entrenamiento de los últimos siete días es claramente mayor que la de los siete días anteriores.';

  @override
  String replacementPartial(int minutes) {
    return 'Para una carga similar harían falta unos $minutes min. Este reemplazo cubre solo una parte del entrenamiento original.';
  }

  @override
  String replacementWarningTargetHistory(int minutes) {
    return 'Tu sesión más larga en este deporte en los últimos 60 días duró $minutes min, así que el reemplazo es como mucho un 10 % más largo: tus músculos aún no están acostumbrados a más en este deporte.';
  }

  @override
  String get replacementWarningNoTargetHistory =>
      'No has practicado este deporte en los últimos 60 días, así que el reemplazo dura como mucho 60 min.';

  @override
  String get replacementWarningTargetHistoryStructure =>
      'Los intervalos no caben en ese límite. Fjelia propone en su lugar una sesión suave dentro del límite.';

  @override
  String replacementOnlyShorter(int minutes) {
    return 'Solo $minutes min';
  }

  @override
  String get replacementTrainingGoal => 'OBJETIVO DE ENTRENAMIENTO';

  @override
  String get replacementPreviewWarnings => 'NOTAS DEL PLAN';

  @override
  String get skipReasonReplaced => 'Sustituido por otro deporte';

  @override
  String get skipReasonRestInstead => 'Descanso en lugar de sustitución';

  @override
  String replacesWorkout(String title) {
    return 'Sustituye a: $title';
  }

  @override
  String replacedByWorkout(String title) {
    return 'Sustituido por: $title';
  }

  @override
  String get adaptationReadiness => 'Ajustado a tu forma del día.';

  @override
  String get adaptationMorningCheck =>
      'Ajustado por la revisión del plan de la mañana.';

  @override
  String get corosPushNote =>
      'Después de enviarlo, sincroniza COROS con tu reloj. Un entrenamiento cambiado o movido sustituye al anterior en el Training Hub.';

  @override
  String get polarPushNote =>
      'Usa las zonas de frecuencia cardíaca de tu perfil deportivo de Polar; comprueba que coincidan con Fjelia. Un entrenamiento: 16:00. Dos entrenamientos: 09:00 y 18:00. Después de enviarlo, sincroniza Polar Flow con tu reloj.';

  @override
  String skipAlsoRemovedFrom(String platforms) {
    return 'También se quita de tu calendario en $platforms. No se añade nada para recuperarlo.';
  }

  @override
  String strengthShareNote(String provider) {
    return '$provider no recibe ejercicios de fuerza de Fjelia. Comparte la lista e introdúcela en la app de $provider.';
  }

  @override
  String get sharedAsText => 'Compartido como texto.';

  @override
  String get bpPeriodDay => 'Día';

  @override
  String get bpTodaysReading => 'MEDICIÓN DE HOY';

  @override
  String get metricHrvSleep => 'VFC sueño';

  @override
  String get metricRhrSleep => 'FC reposo sueño';

  @override
  String get metricSpo2Sleep => 'SpO2 sueño';

  @override
  String get metricRespRate => 'Frec. respiratoria';

  @override
  String get metricSkinTemp => 'Temp. de la piel';

  @override
  String get metricTonightSleep => 'Necesidad de sueño';

  @override
  String get metricMuscleMass => 'Masa muscular';

  @override
  String get metricBmi => 'IMC';

  @override
  String get metricBodyWater => 'Agua corporal';

  @override
  String get metricProtein => 'Proteína';

  @override
  String get metricVisceralFat => 'Grasa visceral';

  @override
  String get metricBmr => 'Metabolismo basal';

  @override
  String get metricBoneMass => 'Masa ósea';

  @override
  String get metricHintLower => 'Más bajo es mejor';

  @override
  String get metricHintHigher => 'Más alto es mejor';

  @override
  String get metricHintUsual => 'Dentro de tu rango habitual es mejor';

  @override
  String get metricHintSteps => 'Avanza hacia tu objetivo diario de pasos';

  @override
  String get metricHintSleep => 'Apunta a tu duración de sueño recomendada';

  @override
  String metricPeriodDays(int days) {
    return '$days días';
  }

  @override
  String metricAvgShort(int days) {
    return 'Media $days d';
  }

  @override
  String metricAvgLegend(int days) {
    return 'Media $days días';
  }

  @override
  String get metricAverage => 'Media';

  @override
  String get metricRecommended => 'para esta noche';

  @override
  String get metricStepGoal => '/ 10.000 pasos';

  @override
  String get unitSteps => 'pasos';

  @override
  String get briefingReadMore => 'leer más';

  @override
  String get briefingShowLess => 'ver menos';

  @override
  String get hrvSeriesSleep => 'Sueño';

  @override
  String get hrvSeriesBefore => 'Antes del entrenamiento';

  @override
  String get hrvSeriesAfter => 'Después del entrenamiento';

  @override
  String get hrvSeriesResting => 'En reposo';

  @override
  String hrvReadingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mediciones',
      one: '1 medición',
    );
    return '$_temp0';
  }

  @override
  String hrvReadingsMixed(int count) {
    return 'Mediciones: $count · posiciones mezcladas';
  }

  @override
  String hrvPairSummary(int pairs, String ms, String pct) {
    return 'Pares de entrenamientos comparables: $pairs · cambio mediano $ms ms ($pct %)';
  }

  @override
  String get hrvOlderReading => 'medición antigua, calidad no registrada';

  @override
  String hrvEndedBefore(String time) {
    return 'terminó $time antes del entrenamiento';
  }

  @override
  String hrvAfterWorkout(String time) {
    return '$time después del entrenamiento';
  }

  @override
  String get hrvExtraAfter => 'medición extra después del entrenamiento';

  @override
  String get hrvNotAssigned => 'sin asignar a un entrenamiento';

  @override
  String get metricBaseline7 => 'BASE 7 D';

  @override
  String get sportVirtualRide => 'Ciclismo virtual';

  @override
  String get sportVirtualRun => 'Carrera virtual';

  @override
  String get sportMountainBike => 'Bicicleta de montaña';

  @override
  String get activitySportKept =>
      'Solo cambia en Fjelia y se mantiene cuando la actividad se vuelve a sincronizar. La carga, las zonas y las estadísticas usan el nuevo deporte.';

  @override
  String get useOriginalSport => 'Usar el deporte original';

  @override
  String get markNotDone => 'No hecho';

  @override
  String get markDoneTitle => 'Marcar como hecho';

  @override
  String get markDoneWhich => '¿Con qué actividad?';

  @override
  String get markDoneWithoutActivity => 'Sin actividad';

  @override
  String get plusAbsence => 'Ausencia';

  @override
  String get plusAbsenceHint => 'Enfermedad, vacaciones, pretemporada';

  @override
  String get absenceIllness => 'Enfermo';

  @override
  String get absenceInjury => 'Lesionado';

  @override
  String get absenceVacation => 'Vacaciones';

  @override
  String get absenceOffseason => 'Fuera de temporada';

  @override
  String get absencePeriod => 'Elegir fechas';

  @override
  String get absenceNote => 'Nota (opcional)';

  @override
  String get absenceExplain =>
      'Las sesiones previstas en este periodo se cancelan y el plan se rehace a su alrededor. Tras una enfermedad o lesión, la primera semana de vuelta es suave y corta.';

  @override
  String get absenceSave => 'Registrar ausencia';

  @override
  String get absenceEntered => 'Registradas';

  @override
  String get absenceRemove => 'Eliminar ausencia';

  @override
  String get trainingWindowsTitle => 'Horarios de entrenamiento';

  @override
  String get trainingWindowsHint =>
      'Marca cuándo puedes entrenar. Los días sin franja pasan a ser de descanso, ninguna sesión dura más que la franja más larga del día y el recordatorio llega una hora antes de que acabe la última franja.';

  @override
  String get trainingWindowsPaint => 'Puedo entrenar';

  @override
  String get trainingWindowsErase => 'Sin tiempo';

  @override
  String get trainingWindowsNotSet =>
      'Sin definir: el plan usa tus días de descanso';

  @override
  String get trainingWindowsClear => 'Borrar todo';

  @override
  String get windowPresetMorning => 'Antes del trabajo';

  @override
  String get windowPresetLunch => 'Pausa de comida';

  @override
  String get windowPresetEvening => 'Tarde';

  @override
  String get windowPresetWeekend => 'Fin de semana';

  @override
  String get missedWorkoutWindowsNote =>
      'Con horarios definidos, el recordatorio llega una hora antes de que acabe la última franja; esta hora es para los días sin franja.';

  @override
  String moveIntoAbsence(String kind) {
    return 'Ese día cae en tu ausencia ($kind). Elige otro día.';
  }

  @override
  String get absenceOpenEnd => 'Fin aún sin saber';

  @override
  String get absenceOpenEndHint =>
      'Fjelia deja libres los días uno a uno hasta que digas que vuelves a estar bien.';

  @override
  String absenceSince(String date) {
    return 'Desde $date';
  }

  @override
  String get absenceFitAgain => 'Otra vez en forma';

  @override
  String absenceOpenCard(String date, int days) {
    return 'Desde $date (día $days). Las sesiones siguen canceladas día a día; cuando vuelvas a estar bien, la primera semana es suave.';
  }

  @override
  String get ownKeys => 'Claves propias';

  @override
  String get ownKeysIntro =>
      'Fjelia CE usa tus propias claves para estos servicios. Se quedan en este teléfono y solo se envían al servicio correspondiente.';

  @override
  String get ownKeysGet => 'Obtener clave';

  @override
  String get ownKeysSaved => 'Guardada. Guarda un campo vacío para eliminarla.';

  @override
  String ownKeysPolarHint(String url) {
    return 'Crea un cliente de AccessLink e indica $url como URL de redirección. Después introduce aquí su ID de cliente y su secreto; el inicio de sesión con tu cuenta Polar se hace en Conexiones.';
  }

  @override
  String get ownKeysWeatherHint =>
      'Opcional: otra fuente meteorológica además de Open-Meteo y Bright Sky.';

  @override
  String ownKeysAiHint(String section) {
    return 'Las claves de IA se introducen en $section.';
  }

  @override
  String get aiOnboardingMoreBodyCloud =>
      'Tu propio proveedor en la nube con clave API';

  @override
  String get raceLibraryWhichDistance => '¿Qué distancia?';

  @override
  String raceLibraryFilledFrom(String source) {
    return 'Rellenado desde la biblioteca de carreras ($source). Consulta la web del organizador antes de inscribirte.';
  }

  @override
  String get hrZoneTrendsTitle =>
      'Evolución de las zonas de frecuencia cardiaca';

  @override
  String get hrZoneTrendsHint =>
      'Tiempo en Z1–Z5 por semanas y meses, frente a tu plan';

  @override
  String hrZoneWindowDays(int count) {
    return '$count días';
  }

  @override
  String hrZoneWindowMonths(int count) {
    return '$count meses';
  }

  @override
  String get hrZoneUnitTime => 'Tiempo';

  @override
  String get hrZoneUnitShare => 'Proporción';

  @override
  String get hrZoneAllSports => 'Todos los deportes';

  @override
  String get hrZoneOtherSports => 'Otros deportes';

  @override
  String get hrZoneNoHr => 'Sin frecuencia cardiaca';

  @override
  String hrZoneDetail(String hr, String total, int coverage) {
    return '$hr con frecuencia cardiaca de $total de entrenamiento ($coverage %)';
  }

  @override
  String hrZoneWorkouts(int count) {
    return 'Sesiones: $count';
  }

  @override
  String get hrZonePartial => 'Periodo incompleto';

  @override
  String get hrZoneMixedSports =>
      'Todos los deportes juntos: los límites de zona difieren según el deporte.';

  @override
  String get hrZoneHistoricalNote =>
      'Cada sesión conserva las zonas vigentes cuando se registró.';

  @override
  String get hrZoneEmpty =>
      'No hay sesiones con frecuencia cardiaca en este periodo.';

  @override
  String get hrZoneTapHint => 'Toca una barra para ver los tiempos exactos.';

  @override
  String get hrZoneCompareTitle => 'Últimos 28 días frente a los 28 anteriores';

  @override
  String get hrZoneTrainingTime => 'Tiempo de entrenamiento';

  @override
  String get hrZoneCoverageLabel => 'Cobertura de frecuencia cardiaca';

  @override
  String get hrZonePerZone => 'Por zona';

  @override
  String get hrZoneObservationsNote =>
      'Observaciones, no valoraciones: lo que significan depende de tu objetivo, fase y recuperación.';

  @override
  String get hrZoneObsInsufficient =>
      'Muy poco tiempo con frecuencia cardiaca en uno de los dos periodos para comparar.';

  @override
  String hrZoneObsVolumeUp(int pct) {
    return 'El tiempo de entrenamiento subió un $pct %.';
  }

  @override
  String hrZoneObsVolumeDown(int pct) {
    return 'El tiempo de entrenamiento bajó un $pct %.';
  }

  @override
  String get hrZoneObsVolumeSteady =>
      'El tiempo de entrenamiento se mantuvo similar.';

  @override
  String get hrZoneObsHardUpVolumeUp =>
      'El tiempo en Z4+Z5 subió mientras el tiempo total también subió.';

  @override
  String get hrZoneObsHardUpVolumeDown =>
      'El tiempo en Z4+Z5 subió mientras el tiempo total bajó.';

  @override
  String get hrZoneObsHardUpVolumeSteady =>
      'El tiempo en Z4+Z5 subió con un tiempo de entrenamiento similar.';

  @override
  String get hrZoneObsHardDown => 'El tiempo en Z4+Z5 bajó.';

  @override
  String get hrZoneObsEasyShareUp =>
      'El tiempo suave (Z1+Z2) es una parte mayor del tiempo con frecuencia cardiaca.';

  @override
  String get hrZoneObsEasyShareDown =>
      'El tiempo suave (Z1+Z2) es una parte menor del tiempo con frecuencia cardiaca.';

  @override
  String get hrZoneObsMiddleUp => 'El tiempo en Z3 subió.';

  @override
  String get hrZoneObsMiddleDown => 'El tiempo en Z3 bajó.';

  @override
  String get hrZoneObsCoverage =>
      'La cobertura de frecuencia cardiaca difiere entre los periodos: parte de un cambio puede deberse a datos que faltan.';

  @override
  String get hrZonePlanTitle => 'Planificado y registrado';

  @override
  String get hrZoneThisWeek => 'Esta semana';

  @override
  String get hrZoneLastWeek => 'Semana pasada';

  @override
  String get hrZonePlanned => 'Planificado';

  @override
  String get hrZoneRecorded => 'Registrado';

  @override
  String hrZonePlanCoverage(int comparable, int total) {
    return 'Comparables: $comparable de $total sesiones planificadas';
  }

  @override
  String hrZonePlanMissed(int count) {
    return 'Omitidas: $count (fuera del tiempo planificado)';
  }

  @override
  String hrZoneGapPower(int count) {
    return 'Planificadas por potencia: $count';
  }

  @override
  String hrZoneGapPace(int count) {
    return 'Planificadas por ritmo: $count';
  }

  @override
  String hrZoneGapNoHr(int count) {
    return 'Sin objetivos de frecuencia cardiaca: $count';
  }

  @override
  String get hrZonePlanNone =>
      'No hay sesiones planificadas comparables esta semana.';

  @override
  String get hrZoneDeviation => 'Diferencia notable';

  @override
  String get hrZonePlanNote =>
      'Solo se comparan sesiones planificadas en zonas de frecuencia cardiaca; el tiempo registrado procede de los mismos deportes.';

  @override
  String get hrZoneBoundsTitle => 'Zonas usadas';

  @override
  String get hrZoneHistoryTitle => 'Límites de zona a lo largo del tiempo';

  @override
  String hrZoneSince(String date) {
    return 'desde el $date';
  }

  @override
  String get hrZoneFromStart => 'desde el principio';

  @override
  String polarizationEasyShare(int percent) {
    return '$percent % suave';
  }

  @override
  String polarizationZoneTime(String time) {
    return '$time con frecuencia cardíaca';
  }

  @override
  String elevationThisWeek(String meters) {
    return '$meters m esta semana';
  }

  @override
  String get myZones => 'Mis zonas';

  @override
  String get myZonesHeartRate => 'Frecuencia cardíaca';

  @override
  String get myZonesPower => 'Potencia';

  @override
  String get exerciseAbout => 'Info';

  @override
  String get exerciseMuscles => 'Músculos';

  @override
  String get exerciseNoMuscleData =>
      'No hay datos de músculos para tus propios ejercicios.';

  @override
  String get musclePrimary => 'Principales';

  @override
  String get muscleSecondary => 'Secundarios';

  @override
  String get muscleQuads => 'Cuádriceps';

  @override
  String get muscleHamstrings => 'Isquiotibiales';

  @override
  String get muscleGlutes => 'Glúteos';

  @override
  String get muscleCalves => 'Gemelos';

  @override
  String get muscleAdductors => 'Aductores';

  @override
  String get muscleCore => 'Core';

  @override
  String get muscleObliques => 'Oblicuos';

  @override
  String get muscleLowerBack => 'Zona lumbar';

  @override
  String get muscleLats => 'Dorsales';

  @override
  String get muscleUpperBack => 'Espalda alta';

  @override
  String get muscleChest => 'Pecho';

  @override
  String get muscleShoulders => 'Hombros';

  @override
  String get muscleTriceps => 'Tríceps';

  @override
  String get muscleBiceps => 'Bíceps';

  @override
  String get muscleForearms => 'Antebrazos';

  @override
  String get pinnedNote => 'Nota fijada';

  @override
  String get pinnedNoteHint =>
      'Aparece cada vez que haces este ejercicio, en cada entreno.';

  @override
  String get searchYoutube => 'Buscar en YouTube';

  @override
  String get searchYoutubeHint =>
      'Abre YouTube con el nombre del ejercicio. Nada más sale de la app.';

  @override
  String get exerciseVideos => 'Vídeos';

  @override
  String get exerciseVideosHint =>
      'Encontrados en YouTube solo con el nombre del ejercicio. Toca uno para verlo.';

  @override
  String get workoutNote => 'Nota del entreno';

  @override
  String get exerciseNoteToday => 'Nota de hoy';

  @override
  String get routineNote => 'Nota de la rutina';

  @override
  String get routineNoteHint =>
      'Aparece en modo gimnasio cada vez que empiezas este entreno.';

  @override
  String get quickStartEmpty =>
      'Aún no hay ejercicios. Añade cada uno al empezarlo.';

  @override
  String get plusQuickStrength => 'Fuerza libre';

  @override
  String get plusQuickStrengthHint => 'Modo gimnasio sin plan';

  @override
  String get reflectionTitle => 'Reflexión';

  @override
  String get reflectionPrompt => '¿Cómo fue? Unas palabras ayudan al coach.';

  @override
  String get reflectionFeltStrong => 'Me sentí fuerte';

  @override
  String get reflectionLegsHeavy => 'Piernas pesadas';

  @override
  String get reflectionTired => 'Cansado';

  @override
  String get reflectionSleptBadly => 'Dormí mal';

  @override
  String get reflectionPain => 'Algo dolía';

  @override
  String get reflectionHeat => 'Demasiado calor';

  @override
  String get metricNoReading => 'Sin dato';

  @override
  String metricGapTitle(String date) {
    return 'Sin dato para el $date';
  }

  @override
  String get metricGapNight =>
      'No llegó nada de esta noche. Lleva el reloj o el anillo por la noche y sincroniza: la noche aparece cuando una fuente la envía.';

  @override
  String get metricGapDay =>
      'Aún no llegó nada de este día. Sincroniza para traerlo; estos valores vienen del reloj durante el día.';

  @override
  String metricGapLast(String value, String date) {
    return 'Último dato: $value el $date.';
  }

  @override
  String sleepGapTitle(String date) {
    return 'No hay sueño registrado para el $date';
  }

  @override
  String get coachMessage => 'Mensaje de FjeliaAI';

  @override
  String coachDayTitle(String date) {
    return '$date · Resumen';
  }

  @override
  String get coachDayEmpty => 'FjeliaAI no dejó ningún briefing para este día.';

  @override
  String get coachDayKept =>
      'Los briefings se guardan 400 días en este dispositivo.';

  @override
  String coachDayOverview(int count) {
    return 'Resumen del día ($count)';
  }

  @override
  String get coachDayMessages => 'Mensajes de FjeliaAI durante el día';

  @override
  String get coachDayMessagesHint =>
      'FjeliaPro: cuando tu estrés sube claramente o tu energía baja, los valores de hoy y el resumen de salud van a Fjelia AI Pro, que deja un mensaje breve en Inicio. Como máximo 3 al día, sin notificaciones.';

  @override
  String get proBriefing => 'FjeliaAI escribe el resumen';

  @override
  String get proBriefingHint =>
      'FjeliaPro: Fjelia AI Pro (el modelo pequeño) escribe tus resúmenes en lugar de Apple Intelligence. La preparación, el plan y el resumen de salud se envían a Fjelia AI Pro (Mistral en la UE, OpenAI como alternativa). Si no responde, Apple Intelligence lo escribe como hasta ahora.';

  @override
  String get homeSky => 'Cielo del tiempo en Inicio';

  @override
  String get homeSkyHint =>
      'Un cielo suave en la parte superior de Inicio que sigue el tiempo de hoy y la hora del día.';

  @override
  String get syncComputers => 'Ordenadores';

  @override
  String get syncComputersSubtitle => 'Sincroniza con Fjelia en un Mac o PC';

  @override
  String get syncComputersFooter =>
      'Tu ordenador recibe una copia de tus actividades, planes y datos de salud por la red local y, si lo permites abajo, por internet.';

  @override
  String get syncOverInternet => 'Sincronizar por internet';

  @override
  String get syncOverInternetHint =>
      'Cuando tu ordenador no está en la misma red, tu entrenamiento le llega por el relé de Fjelia, cifrado de extremo a extremo. Las fotos y los vídeos esperan a la red local.';

  @override
  String get syncViaInternet =>
      'No está en la misma red: tu entrenamiento le llega por internet.';

  @override
  String syncRelaySending(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Enviando por internet… $countString cambios enviados';
  }

  @override
  String syncRelaySent(String when, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Último envío por internet $when · $countString cambios';
  }

  @override
  String get syncPairComputer => 'Enlazar con un ordenador';

  @override
  String get syncScanHint =>
      'En tu ordenador, abre Fjelia y elige Enlazar teléfono. Luego escanea el código que aparece.';

  @override
  String get syncNotAPairingCode => 'Esto no es un código de enlace de Fjelia.';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncUnpair => 'Desenlazar';

  @override
  String syncUnpairTitle(String name) {
    return '¿Desenlazar $name?';
  }

  @override
  String syncUnpairMessage(String name) {
    return '$name conserva los datos que ya tiene, pero no recibirá más cambios de este teléfono.';
  }

  @override
  String syncInProgress(int count) {
    return 'Sincronizando… $count cambios enviados';
  }

  @override
  String syncDone(int count) {
    return 'Al día · $count cambios enviados';
  }

  @override
  String get syncUnreachable =>
      'No se puede conectar con el ordenador. Comprueba que Fjelia esté abierto en él y que ambos dispositivos estén en la misma red.';

  @override
  String get syncCodeExpired =>
      'Este código ya no es válido. Muestra un código nuevo en el ordenador.';

  @override
  String get syncUpdateBoth =>
      'Actualiza Fjelia en ambos dispositivos y vuelve a sincronizar.';

  @override
  String get syncPairAgain =>
      'El ordenador ya no reconoce este teléfono. Vuelve a enlazarlo.';

  @override
  String get syncNoComputers => 'Aún no hay ningún ordenador enlazado.';

  @override
  String syncDoneBoth(int sent, int received) {
    return 'Al día · $sent enviados, $received recibidos';
  }

  @override
  String get thresholdSourceLab => 'Prueba de laboratorio';

  @override
  String get gearTitle => 'Material';

  @override
  String get gearEmpty =>
      'Añade tus zapatillas y bicis para ver cuánto llevan y cuándo cambiarlas.';

  @override
  String get gearAdd => 'Añadir material';

  @override
  String get gearEdit => 'Editar material';

  @override
  String get gearKindShoes => 'Zapatillas';

  @override
  String get gearKindBike => 'Bici';

  @override
  String get gearKindOther => 'Otro';

  @override
  String get gearName => 'Nombre';

  @override
  String get gearBrand => 'Marca';

  @override
  String get gearStartKm => 'Distancia antes de Fjelia (km)';

  @override
  String get gearRetireAt => 'Cambiar a los (km)';

  @override
  String get gearDefault =>
      'Contar cada carrera o salida para este, salvo que se elija otro';

  @override
  String get gearRetire => 'Retirar';

  @override
  String get gearUseAgain => 'Volver a usar';

  @override
  String get gearRetired => 'Retirado';

  @override
  String gearLeft(int km, int limit) {
    return 'Quedan $km km de $limit';
  }

  @override
  String gearDue(int limit) {
    return 'Hora de cambiarlo: más de $limit km';
  }

  @override
  String gearActivities(int count) {
    return '$count actividades';
  }

  @override
  String get gearNone => 'Ninguno';

  @override
  String get diaryTitle => 'Diario';

  @override
  String get diaryEmpty =>
      'Las notas de actividades, sesiones y cómo te sentiste aparecen aquí, en un solo lugar.';

  @override
  String get diarySearch => 'Buscar notas';

  @override
  String get diaryKindActivity => 'Nota de actividad';

  @override
  String get diaryKindSession => 'Nota de sesión';

  @override
  String get diaryKindFeeling => 'Cómo te sentiste';

  @override
  String get diaryKindCoach => 'Nota para el entrenador';

  @override
  String get diaryKindAbsence => 'Tiempo fuera';

  @override
  String get diaryKindEcg => 'Nota de ECG';

  @override
  String diaryEffort(int n) {
    return 'Esfuerzo $n de 10';
  }

  @override
  String get diaryNoResults => 'Ninguna nota lo contiene.';

  @override
  String get labTitle => 'Pruebas de laboratorio';

  @override
  String get labEmpty =>
      'Introduce una prueba de lactato por escalones para hallar tus umbrales aeróbico y anaeróbico.';

  @override
  String get labEnter => 'Introducir una prueba';

  @override
  String get labBike => 'Bici';

  @override
  String get labRun => 'Carrera';

  @override
  String get labPower => 'Potencia (W)';

  @override
  String get labPace => 'Ritmo (min:s por km)';

  @override
  String get labHr => 'Frecuencia cardiaca';

  @override
  String get labLactate => 'Lactato (mmol/l)';

  @override
  String get labAddStep => 'Añadir escalón';

  @override
  String get labSave => 'Guardar prueba';

  @override
  String get labLt1 => 'Umbral aeróbico (LT1)';

  @override
  String get labLt2 => 'Umbral anaeróbico (LT2)';

  @override
  String get labUse => 'Usar como umbrales';

  @override
  String get labUsed => 'Guardado en tus umbrales.';

  @override
  String get labDelete => 'Eliminar prueba';

  @override
  String get labTooFew => 'Se necesitan al menos tres escalones.';

  @override
  String get labExplain =>
      'LT1 es donde el lactato sube por primera vez 0,5 mmol/l sobre el reposo; LT2, donde empieza a subir con fuerza. El entrenamiento suave queda por debajo de LT1.';

  @override
  String syncProgress(int sent, int total) {
    return 'Sincronizando… $sent de $total';
  }

  @override
  String syncLastAt(String when) {
    return 'Última sincronización $when';
  }

  @override
  String get courseTitle => 'Recorrido';

  @override
  String get courseAdd => 'Añadir el recorrido';

  @override
  String get courseAddHint =>
      'Muchas carreras tienen su recorrido en la biblioteca de carreras, con avituallamientos y cortes. Si no, añade el GPX de la organización.';

  @override
  String get courseFromLibrary => 'Buscar en la biblioteca de carreras';

  @override
  String get courseFromFile => 'Abrir archivo GPX';

  @override
  String get courseNoLibraryCourse => 'Sin recorrido en la biblioteca';

  @override
  String get courseNotFetched =>
      'No se pudo obtener el recorrido de la organización. Inténtalo de nuevo o añade tú el archivo GPX.';

  @override
  String get courseUnreadable => 'Este archivo no contiene ningún recorrido.';

  @override
  String get courseNoElevation =>
      'Este recorrido no tiene altitudes, así que no se pueden mostrar sus subidas. Prueba el archivo de la organización.';

  @override
  String get courseDistance => 'Distancia';

  @override
  String get courseClimb => 'Subida';

  @override
  String get courseDescent => 'Bajada';

  @override
  String get courseEffort => 'Esfuerzo';

  @override
  String get courseEffortNote => 'km + subida / 100 (ITRA)';

  @override
  String get courseSteep => 'Tramos empinados';

  @override
  String get courseSteepNote => 'el 5 % más empinado de 100 m';

  @override
  String get courseHighest => 'Punto más alto';

  @override
  String get courseClimbs => 'Subidas';

  @override
  String courseClimbsCount(int count) {
    return '$count de 50 m o más';
  }

  @override
  String get courseNoClimbs => 'Ninguna subida de 50 m o más';

  @override
  String get courseGradients => 'Pendientes';

  @override
  String get courseBandSteepDown => 'Bajada fuerte';

  @override
  String get courseBandDown => 'Bajada';

  @override
  String get courseBandGentlyDown => 'Bajada suave';

  @override
  String get courseBandFlat => 'Llano';

  @override
  String get courseBandGentlyUp => 'Subida suave';

  @override
  String get courseBandUp => 'Subida';

  @override
  String get courseBandSteepUp => 'Subida fuerte';

  @override
  String get coursePlan => 'Tu carrera';

  @override
  String get coursePlanFrom =>
      'De tus carreras en cuesta de los últimos seis meses';

  @override
  String get coursePlanNeedsRuns =>
      'Registra algunas carreras con altitud en cuesta: tu tiempo en este recorrido se calcula a partir de ellas.';

  @override
  String get courseFinish => 'Meta';

  @override
  String get courseArrival => 'Llegada';

  @override
  String get courseSetStart => 'Fijar salida';

  @override
  String courseStartAt(String time) {
    return 'Salida $time';
  }

  @override
  String get courseLegTo => 'Hasta';

  @override
  String get courseLeg => 'Tramo';

  @override
  String get courseTotal => 'Total';

  @override
  String get courseCutoff => 'Corte';

  @override
  String courseAhead(String time) {
    return '$time de margen';
  }

  @override
  String courseLate(String time) {
    return '$time tarde';
  }

  @override
  String get coursePlanNote =>
      'Tiempo en movimiento a tu ritmo en cada pendiente, ralentizado por la longitud de la carrera, la oscuridad y el calor que indicas, con tus paradas en los avituallamientos.';

  @override
  String get coursePace => 'Tu ritmo en cuesta';

  @override
  String coursePaceNote(String pace) {
    return 'Ritmo ajustado a la pendiente $pace · las pendientes con menos de 2 km usan la fórmula de Minetti';
  }

  @override
  String get courseProTeaser =>
      'Tu tiempo final, el tiempo en cada control y el margen a cada corte, a partir de tus propias carreras en cuesta.';

  @override
  String get courseCheckpoints => 'Controles';

  @override
  String get courseCheckpointAdd => 'Añadir control';

  @override
  String get courseCheckpointName => 'Nombre';

  @override
  String get courseCutoffAfterStart => 'Corte (h:mm tras la salida)';

  @override
  String get courseSetStartFirst =>
      'Fija la hora de salida para introducir cortes.';

  @override
  String get courseReplace => 'Sustituir recorrido';

  @override
  String get courseRemove => 'Quitar recorrido';

  @override
  String get courseSearchLibrary => 'Nombre de la carrera o población';

  @override
  String get courseNoRaceFound =>
      'No se encontró ninguna carrera. Prueba la población o añade tú el archivo GPX.';

  @override
  String courseAidStations(int count) {
    return '$count avituallamientos';
  }

  @override
  String courseRun(String km) {
    return '$km km corridos';
  }

  @override
  String get courseRaceDay => 'Día de carrera';

  @override
  String get courseHigh => 'Máxima prevista (°C)';

  @override
  String get courseHighNote =>
      'Por encima de 15 °C cada grado ralentiza las horas de luz un 0,55 % (0,34–0,77 %, Wegelin y Hoffman 2011).';

  @override
  String get courseNight => 'Más lento a oscuras';

  @override
  String get courseNightNote =>
      'Tu propia estimación: cuánto más lento corres con frontal.';

  @override
  String get courseStop => 'Minutos en cada avituallamiento';

  @override
  String courseInDark(String time) {
    return '$time a oscuras';
  }

  @override
  String courseFuelPerHour(int carbs, int fluid, int sodium) {
    return '$carbs g de carbohidratos, $fluid ml, $sodium mg de sodio por hora';
  }

  @override
  String courseLegFuel(int carbs, String litres) {
    return '$carbs g · $litres l';
  }

  @override
  String get courseReadiness => '¿Listo para este recorrido?';

  @override
  String get courseReadinessNote =>
      'Tus carreras de las últimas ocho semanas junto a lo que pide el recorrido.';

  @override
  String get courseLongestRun => 'Carrera más larga';

  @override
  String get courseWeekClimb => 'Más desnivel en una semana';

  @override
  String get courseBiggestClimb => 'Mayor subida de una vez';

  @override
  String get courseBiggestDescent => 'Mayor bajada de una vez';

  @override
  String courseVersus(String you, String course) {
    return '$you · recorrido $course';
  }

  @override
  String get courseResult => 'Previsto y corrido';

  @override
  String get courseResultNote =>
      'Cada control a la misma parte de la distancia del reloj que del recorrido.';

  @override
  String courseFaster(String time) {
    return '$time más rápido';
  }

  @override
  String courseSlower(String time) {
    return '$time más lento';
  }

  @override
  String get crewCard => 'Ficha para el equipo';

  @override
  String get crewCheckpoint => 'Control';

  @override
  String get crewUpDown => 'Subida / bajada';

  @override
  String get crewDue => 'Previsto';

  @override
  String get crewHandOver => 'Entregar para el siguiente tramo';

  @override
  String crewStart(String time) {
    return 'Salida $time';
  }

  @override
  String crewFinishRange(String time, String from, String to) {
    return 'Meta $time ($from–$to)';
  }

  @override
  String crewFuel(int carbs, String litres, int sodium) {
    return '$carbs g de carbohidratos · $litres l · $sodium mg de sodio';
  }

  @override
  String get crewFooter =>
      'Planificado con Fjelia a partir de mis carreras en cuesta.';

  @override
  String get messagesTitle => 'Mensajes';

  @override
  String get messagesEmpty =>
      'Tú y tu entrenador os conocéis cuando este teléfono se sincroniza cerca del ordenador del entrenador. Después podéis escribiros desde cualquier lugar.';

  @override
  String get messagesNoThreads => 'Aún no hay mensajes.';

  @override
  String messagesWriteTo(String name) {
    return 'Escribir a $name';
  }

  @override
  String get messagesYourName => 'Tu nombre';

  @override
  String get messagesYourNameHelp =>
      'El nombre que ven tu entrenador y tu grupo.';

  @override
  String get messagesHint => 'Mensaje';

  @override
  String get messagesSend => 'Enviar';

  @override
  String get messagesWaiting => 'pendiente de enviar';

  @override
  String get messagesLeaveGroup => 'Salir del grupo';

  @override
  String get messagesGone => 'Ya no estás en este grupo.';

  @override
  String get messagesYou => 'Tú';

  @override
  String messagesStarted(String who, String title) {
    return '$who creó «$title»';
  }

  @override
  String messagesAdded(String who, String names) {
    return '$who añadió a $names';
  }

  @override
  String messagesRemoved(String who, String names) {
    return '$who quitó a $names';
  }

  @override
  String messagesLeft(String who) {
    return '$who salió del grupo';
  }

  @override
  String messagesRenamed(String who, String title) {
    return '$who cambió el nombre del grupo a «$title»';
  }

  @override
  String get messagesPrivacy =>
      'Cifrado en este teléfono para cada dispositivo de la conversación. El servidor de Fjelia solo reenvía los mensajes y no puede leerlos.';

  @override
  String get messagesRecovery => 'Código de recuperación';

  @override
  String get messagesRecoveryMake => 'Crear un nuevo código de recuperación';

  @override
  String get messagesRecoveryHelp =>
      'Si pierdes este teléfono, uno nuevo continúa como tú con este código: tu entrenador, tus grupos, tus próximos mensajes. Un código nuevo anula el anterior.';

  @override
  String get messagesRecoveryShown =>
      'Apunta este código o guárdalo en tu gestor de contraseñas. Solo se muestra ahora.';

  @override
  String get messagesRecoveryUnreachable =>
      'Sin conexión con el servidor de Fjelia. Inténtalo más tarde.';

  @override
  String get messagesRestore => 'Tengo un código de recuperación';

  @override
  String get messagesRestoreHint => 'Código de recuperación';

  @override
  String get messagesRestoreWrong =>
      'Este código no se encontró o no coincide.';

  @override
  String get messagesCopy => 'Copiar';

  @override
  String get messagesDone => 'Hecho';

  @override
  String get coachingTitle => 'Coaching';

  @override
  String get coachingSubtitle => 'Tu entrenador y lo que ve';

  @override
  String get coachingNone =>
      'Aún no tienes entrenador. Cuando uno te invite, abre su enlace aquí.';

  @override
  String get coachingJoin => 'Unirse a un entrenador';

  @override
  String get coachingJoinHelp =>
      'Pega el enlace de invitación que te envió tu entrenador.';

  @override
  String get coachingNotInvite => 'No es una invitación de coaching de Fjelia.';

  @override
  String get coachingOwnInvite => 'Esta invitación es tuya.';

  @override
  String get coachingCoachUnknown =>
      'Aún no se conocen los dispositivos de este entrenador. Pídele que abra Fjelia y vuelve a intentarlo.';

  @override
  String get coachingUnreachable =>
      'No se puede conectar con el servidor de Fjelia. Inténtalo de nuevo cuando tengas conexión.';

  @override
  String coachingConsentTitle(String name) {
    return '¿Entrenar con $name?';
  }

  @override
  String coachingConsentIntro(String name) {
    return '$name te ha invitado. Elige qué puede ver $name. Puedes cambiarlo o terminar el coaching cuando quieras.';
  }

  @override
  String coachingConsentHealth(String name) {
    return 'Salud, ECG y nutrición son datos de salud: solo llegan a $name si los activas.';
  }

  @override
  String coachingConsentPrivacy(String name) {
    return 'Cifrado en este teléfono para los dispositivos de $name. El servidor de Fjelia solo lo transmite y no puede leerlo.';
  }

  @override
  String coachingConsentCode(String name) {
    return 'La pantalla de $name muestra este código. Léeselo, en persona o por teléfono:';
  }

  @override
  String get coachingConsentShare => 'Compartir y enviar';

  @override
  String get coachingCancel => 'Cancelar';

  @override
  String get coachingContinue => 'Continuar';

  @override
  String coachingReadCode(String name, String code) {
    return 'Lee este código a $name: $code. Cuando $name acepte, verá lo que elegiste.';
  }

  @override
  String coachingWaiting(String name) {
    return 'Esperando a que $name acepte';
  }

  @override
  String coachingSince(String date) {
    return 'Entrenando desde el $date';
  }

  @override
  String coachingEnded(String date) {
    return 'Terminado el $date';
  }

  @override
  String coachingShares(String name) {
    return 'Lo que ve $name';
  }

  @override
  String get coachingEnd => 'Terminar coaching';

  @override
  String coachingEndConfirm(String name) {
    return '¿Terminar el coaching con $name?';
  }

  @override
  String coachingEndBody(String name) {
    return 'Ya no llegará nada nuevo a $name. Lo que ya recibió se queda con $name.';
  }

  @override
  String get coachingEndAction => 'Terminar';

  @override
  String get coachingScopePlan => 'Plan';

  @override
  String get coachingScopeActivities => 'Actividades';

  @override
  String get coachingScopeHealth => 'Salud';

  @override
  String get coachingScopeEcg => 'ECG';

  @override
  String get coachingScopeNutrition => 'Nutrición';

  @override
  String get coachingScopeAiCoach => 'Notas de FjeliaAI';

  @override
  String get coachingScopeMedia => 'Fotos y archivos';

  @override
  String get messagesChoosePhoto => 'Elegir foto';

  @override
  String get messagesRemovePhoto => 'Quitar foto';

  @override
  String get messagesRelayProblem =>
      'El servidor de Fjelia no puede pasar mensajes ahora mismo. Esperan en este teléfono y salen solos en cuanto pueda.';

  @override
  String get sessionComments => 'Comentarios con tu entrenador';

  @override
  String get sessionCommentHint => 'Escribe a tu entrenador sobre esta sesión';

  @override
  String coachingConsentAssistant(String name) {
    return '$name es entrenador asistente: ve lo que compartes y puede comentar, pero no cambia tu plan.';
  }

  @override
  String get tabFjeliaAi => 'FJELIA AI';

  @override
  String get messagesShare => 'Compartir';

  @override
  String get messagesSavePhoto => 'Guardar en Fotos';

  @override
  String get messagesPhotoSaved => 'Guardada en Fotos.';

  @override
  String get messagesPhotoNotSaved =>
      'No guardada. Fjelia puede necesitar permiso para añadir fotos (Ajustes › Fjelia › Fotos).';

  @override
  String coachingAi(String name) {
    return 'Dejar que FjeliaAI lo analice para $name';
  }

  @override
  String coachingAiHelp(String name) {
    return 'Tus datos compartidos van entonces a un proveedor de IA a través de Fjelia, solo cuando $name pregunta a FjeliaAI por ti. Desactivado hasta que lo actives.';
  }

  @override
  String coachPlanChangedTitle(String name) {
    return '$name ha cambiado tu plan';
  }

  @override
  String coachPlanAdded(String title, String day) {
    return 'Añadido: $title, $day';
  }

  @override
  String coachPlanMoved(String title, String from, String to) {
    return 'Movido: $title, $from → $to';
  }

  @override
  String coachPlanChanged(String title, String day) {
    return 'Cambiado: $title, $day';
  }

  @override
  String coachPlanRemoved(String title, String day) {
    return 'Quitado: $title, $day';
  }

  @override
  String get coachPlanGotIt => 'Entendido';

  @override
  String get coachPlanReply => 'Responder';

  @override
  String get notificationChannelMessages => 'Mensajes';

  @override
  String get relayNotificationPhoto => 'Foto';

  @override
  String get coachingRecoveryNudgeTitle => 'Guarda un código de recuperación';

  @override
  String get coachingRecoveryNudge =>
      'Si pierdes este teléfono, el código lleva tus vínculos de entrenamiento y conversaciones a uno nuevo. Nadie más puede restaurarlos por ti.';

  @override
  String get coachingNothingSent => 'Nada enviado todavía';

  @override
  String coachingLastSent(String when) {
    return 'Último envío $when';
  }

  @override
  String coachingSharingChanged(String day) {
    return 'Compartido cambiado el $day';
  }

  @override
  String get findCoachAsk => 'Pedir entrenamiento';

  @override
  String get findCoachReport => 'Denunciar';

  @override
  String get findCoachReported => 'Gracias, alguien de Fjelia lo revisará.';

  @override
  String get messagesTakePhoto => 'Hacer una foto';

  @override
  String get findCoachQualifications => 'Licencias y titulaciones';

  @override
  String get findCoachQualificationsNote =>
      'Según las indica el entrenador; Fjelia no las comprueba.';

  @override
  String get directoryOrder =>
      'Orden: primero los entrenadores que aceptan atletas, luego mezclados de nuevo cada día. Nadie paga por su puesto.';

  @override
  String get coachingMyCoaches => 'Mis entrenadores';

  @override
  String get askSend => 'Enviar solicitud';

  @override
  String askNoteHint(String name) {
    return 'Unas palabras para $name: tu objetivo, tu experiencia (opcional)';
  }

  @override
  String get askSentTitle => 'Solicitud enviada';

  @override
  String askSentBody(String name) {
    return '$name ya tiene tu solicitud. Recibirás un mensaje en cuanto $name acepte; mientras tanto aparece en Mis entrenadores.';
  }

  @override
  String get payPaypal => 'PayPal';

  @override
  String get payCard => 'Tarjeta';

  @override
  String get payTransfer => 'Transferencia';

  @override
  String get payInvoice => 'Factura';

  @override
  String get payOther => 'Otro';

  @override
  String coachPayment(String methods) {
    return 'Pago: $methods';
  }

  @override
  String get safePayTitle => 'Paga con seguridad';

  @override
  String get safePayBody =>
      'Fjelia no gestiona dinero: pagas a tu entrenador directamente. Paga mes a mes, nunca grandes sumas por adelantado, y elige un pago con protección al comprador (PayPal bienes y servicios, tarjeta).';

  @override
  String get verifiedBadge => 'Verificado por Fjelia';

  @override
  String coachingMayChange(String name) {
    return 'Lo que $name puede cambiar';
  }

  @override
  String get coachingWritePlan => 'Sesiones, carreras, ausencias';

  @override
  String get coachingWriteActivities => 'Título, deporte, registros de fuerza';

  @override
  String get coachingWriteHealth => 'Zonas de frecuencia cardiaca y umbrales';

  @override
  String get addCoach => 'Añadir a tu entrenador';

  @override
  String get addCoachTile => 'Con el código de tu entrenador';

  @override
  String get addCoachHelp =>
      'Tu entrenador te da su código de entrenador. Introdúcelo para ver quién es y pedirle que te entrene.';

  @override
  String get addCoachCode => 'Código de entrenador';

  @override
  String get addCoachFind => 'Buscar entrenador';

  @override
  String get addCoachNotFound =>
      'Ningún entrenador tiene este código. Compruébalo con tu entrenador.';

  @override
  String get addCoachUnreachable =>
      'No se puede conectar con Fjelia ahora. Inténtalo más tarde.';

  @override
  String get addCoachForCoaches =>
      '¿Eres entrenador? Fjelia para Mac te da tu código de entrenador.';

  @override
  String get inviteCoachTitle => '¿Tu entrenador aún no está en Fjelia?';

  @override
  String get inviteCoach => 'Invitar a tu entrenador';

  @override
  String inviteCoachText(String link) {
    return 'Entreno con Fjelia y me gustaría que me entrenaras con ella. Para mí es gratis, Fjelia no se queda nada de tus honorarios y ves mis datos de entrenamiento directamente. Así funciona: $link';
  }

  @override
  String coachingEndForget(String name) {
    return 'Pedir también a $name que borre mis datos';
  }

  @override
  String get bestPowerRide => 'Mejor potencia, bici';

  @override
  String bestPowerYears(String year, String last) {
    return '$year frente a $last';
  }

  @override
  String criticalPowerLine(String cp, String wPrime) {
    return 'Potencia crítica $cp W · W′ $wPrime kJ este año';
  }

  @override
  String get addCoachOwnCode =>
      'Es tu propio código de entrenador. Dáselo a tus atletas.';

  @override
  String get btwopBleConnection => 'Conexión Bluetooth directa';

  @override
  String get btwopConnectionTitle =>
      'Importación Bluetooth para pulseras WHOOP (no oficial)';

  @override
  String get btwopBleIntro =>
      'Sincroniza el historial de sensores directamente desde tu pulsera WHOOP. No necesitas cuenta WHOOP ni internet.';

  @override
  String get btwopPairingHint =>
      'Desconecta primero la app WHOOP y otros dispositivos. Pon la pulsera en modo de emparejamiento y mantenla cerca. Si falla, revisa el permiso de Bluetooth y los emparejamientos antiguos en los ajustes del teléfono.';

  @override
  String btwopLastSync(String date) {
    return 'Última sincronización completada: $date';
  }

  @override
  String get btwopDeepData => 'Activar datos adicionales de WHOOP 5';

  @override
  String get btwopDeepDataHint =>
      'En la próxima sincronización, guarda ajustes de sensores persistentes en la pulsera. Desactivar esta opción no deshace cambios anteriores.';

  @override
  String get btwopSyncNow => 'Sincronizar ahora';

  @override
  String get btwopScanning => 'Buscando WHOOP…';

  @override
  String get btwopConnecting => 'Conectando y emparejando…';

  @override
  String btwopSyncProgress(int frames, int samples) {
    return 'Guardando historial. Paquetes: $frames; muestras de pulso: $samples.';
  }

  @override
  String btwopSyncComplete(int frames, int samples) {
    return 'Transferencia finalizada. Paquetes guardados: $frames; muestras de pulso: $samples.';
  }

  @override
  String get btwopSyncError =>
      'La sincronización no terminó. Revisa Bluetooth, ponte la pulsera, cierra WHOOP y reinténtalo. Los bloques guardados se conservan; el historial no confirmado se vuelve a solicitar.';

  @override
  String btwopBattery(int percent) {
    return 'Batería: $percent%';
  }

  @override
  String get btwopScan => 'Buscar WHOOP';

  @override
  String get btwopDataLimits =>
      'Se muestra el pulso en directo y el historial reconocido aparece en su gráfico. Todos los paquetes, incluidos intervalos RR y sensores sin procesar, se guardan localmente para su futura lectura. Aún no se calculan fases de sueño, SpO₂ ni recuperación. El historial sin procesar permanece en este dispositivo.';

  @override
  String get btwopNoDevices =>
      'No se encontró WHOOP. Activa el modo de emparejamiento e inténtalo de nuevo.';

  @override
  String get sleepReference => 'REFERENCIA DE SUEÑO';

  @override
  String get sleepDeviceEstimate => 'ESTIMACIÓN DEL DISPOSITIVO';

  @override
  String sleepReferenceHistory(int nights) {
    return 'Comparación automática de $nights noches anteriores; no es una necesidad personal de sueño medida.';
  }

  @override
  String get sleepReferenceDefault =>
      'Referencia de 8 h mientras haya menos de 14 noches registradas.';

  @override
  String get sleepReferenceCaution =>
      'Una noche más larga no demuestra una recuperación completa tras dormir poco repetidamente.';

  @override
  String get sleepOwnModel => 'Orientación del sueño Fjelia';

  @override
  String get sleepModelMissingTime =>
      'Falta el inicio del sueño; se usa la referencia histórica.';

  @override
  String get sleepModelSparse =>
      'Muy poco historial comparable; se usa la referencia.';

  @override
  String get sleepModelIncomplete =>
      'El historial de sueño/vigilia tiene lagunas; se usa la referencia histórica.';

  @override
  String get sleepModelAdjusted =>
      'Ajuste experimental a partir de tu historial de sueño/vigilia.';

  @override
  String sleepModelTime(String time) {
    return 'Comparación para el sueño que comienza a $time.';
  }

  @override
  String sleepModelRange(String lower, String upper) {
    return 'Intervalo del modelo: $lower–$upper.';
  }

  @override
  String sleepModelCoverage(int percent) {
    return 'Cobertura de sueño/vigilia en las 24 h anteriores: $percent %.';
  }

  @override
  String sleepModelCalibration(int nights) {
    return 'Noches aptas para calibración: $nights.';
  }

  @override
  String get sleepModelUncalibrated =>
      'La calibración personal está incompleta; el modelo usa su estado de referencia.';

  @override
  String get sleepModelSourceChanged =>
      'Un cambio de fuente interrumpió la calibración personal.';

  @override
  String get sleepModelLimited => 'La estimación alcanzó el límite del modelo.';

  @override
  String sleepModelShortNights(int short, int count) {
    return '$short de $count noches registradas en los últimos 7 días estuvieron por debajo de la referencia.';
  }

  @override
  String sleepModelDeviceComparison(String duration) {
    return 'Estimación del dispositivo: $duration.';
  }

  @override
  String get hiloArchiveDescription =>
      'Archivo de investigación de tramas BLE de Hilo y resultados de presión arterial y pulso del fabricante. Una grabación puede abarcar varias tramas. Los resultados permanecen sin asignar hasta vincularlos explícitamente. El cálculo local de presión arterial aún no está disponible.';

  @override
  String get hiloArchiveExportJson => 'Exportar archivo completo (JSON)';

  @override
  String get hiloArchiveExportMarkdown =>
      'Exportar tabla HEX / presión / pulso (Markdown)';

  @override
  String get hiloArchiveImportJson => 'Importar archivo o anotaciones (JSON)';

  @override
  String get hiloArchiveBackupHint =>
      'Esta base de investigación independiente no se incluye en la copia habitual ni en la sincronización de dispositivos. Guarda la exportación JSON completa como copia de seguridad. Los errores de almacenamiento aparecen aquí; la sincronización de Hilo continúa sin cambios.';

  @override
  String get chestStrapReminderTitle => 'Ponte la banda pectoral';

  @override
  String get chestStrapReminderBody =>
      'El plan de hoy incluye un entrenamiento DFA α1. Usa la banda pectoral para registrar intervalos RR; los sensores ópticos de muñeca no proporcionan los datos necesarios.';

  @override
  String get hiloCalibrationTitle => 'Medición de presión (sin conexión)';

  @override
  String get hiloMeasureNowTitle => 'Medir la presión arterial';

  @override
  String get hiloMeasureNowSubtitle =>
      'Elige el manguito y los wearables; tres rondas con un minuto de separación, se queda en este teléfono';

  @override
  String get hiloMeasureReady => 'Listo para medir.';

  @override
  String hiloMeasureRound(int round, int count) {
    return 'Medición $round de $count';
  }

  @override
  String hiloMeasurePause(int seconds) {
    return 'Siguiente medición en $seconds s. Quédate quieto, brazo relajado.';
  }

  @override
  String hiloMeasureAverage(int systolic, int diastolic) {
    return 'Media $systolic/$diastolic mmHg';
  }

  @override
  String hiloBusyRetry(int seconds) {
    return 'Hilo está ocupado, probablemente sincronizando. Nuevo intento en $seconds s.';
  }

  @override
  String get hiloDevicesTitle => 'Dispositivos';

  @override
  String get hiloDevicePod => 'Pod';

  @override
  String get hiloDeviceCuff => 'Manguito';

  @override
  String get hiloDeviceNotPaired => 'No vinculado';

  @override
  String get hiloDevicesRole =>
      'El pod registra la onda del pulso y el manguito mide la presión. Juntos fijan el nivel de la estimación sin conexión.';

  @override
  String get hiloCalibrationSubtitle =>
      'Pod y manguito juntos, se guarda en este teléfono';

  @override
  String get hiloCalibrationRequired =>
      'Primero vincula el pod y el manguito en Conexiones.';

  @override
  String get hiloCalibrationReady => 'Listo para calibrar';

  @override
  String get hiloCalibrationPreparing => 'Conectando el pod y el manguito…';

  @override
  String get hiloCalibrationQuality => 'Comprobando la señal del pod…';

  @override
  String hiloCalibrationCountdown(int seconds) {
    return 'Próxima medición en $seconds s';
  }

  @override
  String hiloCalibrationRound(int round) {
    return 'Medición $round de 3';
  }

  @override
  String get hiloCalibrationUploading =>
      'Enviando las mediciones emparejadas a Hilo…';

  @override
  String get hiloCalibrationSuccess => 'Hilo ha aceptado la calibración.';

  @override
  String get hiloCalibrationAttention =>
      'Hilo solicita otro paso. Abre la app Hilo para ver las instrucciones.';

  @override
  String get hiloCalibrationStopped => 'Medición detenida.';

  @override
  String get hiloCalibrationUnavailable =>
      'La calibración no está disponible en esta versión.';

  @override
  String get hiloCalibrationUnsupportedCuff =>
      'El manguito devolvió un formato de medición no compatible. Calibra con la app Hilo.';

  @override
  String get hiloCalibrationBusy =>
      'Ya hay una operación de Hilo en curso. Espera a que termine.';

  @override
  String get hiloCalibrationSignal =>
      'Se detectó movimiento o una señal débil. Revisa el ajuste, permanece quieto e inténtalo de nuevo.';

  @override
  String get hiloCalibrationError =>
      'La medición ha fallado. Comprueba el Bluetooth y los dispositivos e inténtalo de nuevo.';

  @override
  String get hiloResearchTitle => 'Medición de presión de 24 h (sin conexión)';

  @override
  String hiloResearchCount(int count) {
    return 'Guardadas en este teléfono: $count';
  }

  @override
  String get hiloResearchMeasure => 'Medir ahora';

  @override
  String get hiloResearchSaved => 'Guardada en este teléfono.';

  @override
  String get hiloResearchSeries =>
      'Automática: una medición cada hora durante 24 horas. Sigue con la pantalla bloqueada o en otra app: mientras dura, Fjelia mantiene abierta una sesión de ubicación aproximada (indicador azul; no se usa ninguna posición). Deja el teléfono cerca del pod y el manguito, mejor cargando.';

  @override
  String hiloResearchSeriesActive(String time) {
    return 'Mide cada hora hasta $time';
  }

  @override
  String get hiloResearchSeriesStart => 'Iniciar calibración de 24 h';

  @override
  String get hiloResearchSeriesStop => 'Detener medición';

  @override
  String hiloResearchNext(String time) {
    return 'Próxima medición: $time';
  }

  @override
  String hiloResearchProgress(int done, int blocks) {
    return '$done pares buenos, $blocks de 8 bloques de tres horas cubiertos';
  }

  @override
  String get hiloResearchSubtitle =>
      'Pod y manguito cada hora durante 24 horas, se guarda en este teléfono';

  @override
  String hiloAutoNextIn(String time) {
    return 'Próxima medición en $time';
  }

  @override
  String get hiloAutoOff => 'No está en marcha. Iníciala abajo.';

  @override
  String hiloStepRecording(int seconds) {
    return 'El pod registra tu pulso: quedan $seconds s. No te muevas.';
  }

  @override
  String hiloStepCountdown(int round, int seconds) {
    return 'La medición $round de 3 empieza en $seconds s. Siéntate quieto, brazo relajado.';
  }

  @override
  String hiloStepCountdownSingle(int seconds) {
    return 'La medición empieza en $seconds s. Siéntate quieto, brazo relajado.';
  }

  @override
  String hiloStepMeasuring(int seconds) {
    return 'El manguito se infla mientras el pod mide: quedan unos $seconds s. No te muevas ni hables.';
  }

  @override
  String get hiloStepFinishing => 'Casi listo: el manguito se desinfla…';

  @override
  String get bluetoothDevicesTitle => 'Dispositivos Bluetooth';

  @override
  String get bpCuffLegend => 'Lectura del manguito';

  @override
  String bpCuffAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lecturas',
      one: '$count lectura',
    );
    return 'Manguito $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get briefingSourceOnDevice => 'En el dispositivo';

  @override
  String get briefingSourceRules => 'Reglas de Fjelia';

  @override
  String get sleepStagesNotMeasured =>
      'Este dispositivo registra cuándo duermes, no tus fases del sueño.';

  @override
  String get hrvByDeviceTitle => 'VFC del sueño por dispositivo';

  @override
  String get hrvByDeviceNote =>
      'Cada dispositivo mide la VFC a su manera, así que cada línea solo se compara consigo misma. El valor de la pulsera se estima a partir del pulso en la muñeca.';

  @override
  String hrvNightCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches',
      one: '1 noche',
    );
    return '$_temp0';
  }

  @override
  String get bpOfflineLegend => 'Estimación sin conexión';

  @override
  String bpOfflineAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '$count registro',
    );
    return 'Sin conexión $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get bpHiloReferenceLegend => 'Hilo (referencia)';

  @override
  String bpHiloReferenceAverage(int systolic, int diastolic, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mediciones',
      one: '$count medición',
    );
    return 'Hilo $systolic/$diastolic mmHg · $_temp0';
  }

  @override
  String get recCameraSpeed => 'Velocidad con la cámara del iPhone';

  @override
  String get recCameraSpeedHelp =>
      'Experimental: el teléfono en la consola, la cámara hacia la cinta. Toca para elegir dónde mide.';

  @override
  String get recCameraMeasuring => 'La cámara mide';

  @override
  String get recCameraFinding => 'Cámara: buscando la cinta';

  @override
  String get recCameraLost => 'Cámara: la cinta no se ve';

  @override
  String get offlineBpCalibrationTitle => 'Calibración sin conexión';

  @override
  String get offlineBpCalibrate => 'Calibrar';

  @override
  String get offlineBpCheckPushTitle => 'Control de la presión arterial';

  @override
  String get offlineBpCheckPushBody =>
      'Mide una vez con el manguito y el pod para comprobar la calibración sin conexión.';

  @override
  String get offlineBpCalibratePushTitle => 'Calibración sin conexión caducada';

  @override
  String get offlineBpCalibratePushBody =>
      'Tres mediciones con el manguito y el pod, o una medición de 24 h, la vuelven a calibrar.';

  @override
  String get bpNotWornLegend => 'No llevado';

  @override
  String get bpNoPulseLegend => 'Llevado, sin pulso';

  @override
  String bpNightDippingPercent(String percent) {
    return '$percent % más baja por la noche';
  }

  @override
  String strengthLastTime(String date, String result) {
    return 'La última vez ($date): $result';
  }

  @override
  String get strengthRestOverTitle => 'Se acabó el descanso';

  @override
  String strengthRestOverBody(String next) {
    return 'Siguiente: $next';
  }

  @override
  String get strengthRestNotify => 'Avísame cuando acabe el descanso';

  @override
  String strengthRestTarget(String time) {
    return 'Objetivo $time';
  }

  @override
  String get strengthRestLess => '15 s menos';

  @override
  String get strengthRestMore => '15 s más';

  @override
  String strengthRecordNew(String records) {
    return 'Nuevo récord personal: $records';
  }

  @override
  String get strengthRecordHeaviest => 'mayor peso';

  @override
  String get strengthRecordOneRm => 'mejor 1RM estimado';

  @override
  String get strengthRecordVolume => 'mejor volumen de serie';

  @override
  String strengthRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count récords personales',
      one: '1 récord personal',
    );
    return '$_temp0';
  }

  @override
  String get zwiftExport => 'Exportar para Zwift, Incyclist, MyWhoosh (.zwo)';

  @override
  String get zwiftExportNote =>
      'Un archivo para importar en la app del rodillo; potencia como fracción de tu FTP.';

  @override
  String get ecgZoomIn => 'Acercar';

  @override
  String get ecgZoomOut => 'Alejar';

  @override
  String get courseWeatherTitle => 'Tiempo a lo largo del recorrido';

  @override
  String get courseWeatherNone =>
      'Aún no hay previsión para el día de la carrera: llega unas dos semanas antes.';

  @override
  String courseWeatherHeadwind(int kmh) {
    return 'viento en contra $kmh km/h';
  }

  @override
  String courseWeatherTailwind(int kmh) {
    return 'viento a favor $kmh km/h';
  }

  @override
  String courseWeatherCrosswind(int kmh) {
    return 'viento lateral $kmh km/h';
  }

  @override
  String get courseWeatherDark => 'de noche';

  @override
  String get bpNow => 'ahora';

  @override
  String get bpTileRange => 'Rango';

  @override
  String get bpTileNight => 'Noche';

  @override
  String get bpSourceOffline => 'sin conexión';

  @override
  String bpPulse(int bpm) {
    return 'pulso $bpm';
  }

  @override
  String get garminPushActive => 'Avisos de actividad activos';

  @override
  String garminPushLastActivity(String when) {
    return 'última actividad recibida $when';
  }

  @override
  String get garminPushSettingUp => 'Avisos de actividad: configurando…';

  @override
  String get garminPushWaiting =>
      'Avisos de actividad: esperando la próxima sincronización con Garmin';

  @override
  String get garminPushNeedsPro =>
      'Los avisos de actividad requieren FjeliaPro';

  @override
  String garminPushRefused(int code) {
    return 'Avisos de actividad: el servidor lo rechazó ($code), se reintentará';
  }

  @override
  String get garminPushNoLogin =>
      'Avisos de actividad: falta el inicio de sesión en Garmin, vuelve a iniciar sesión';

  @override
  String get garminPushOtherAccount =>
      'Avisos de actividad: otra cuenta de Garmin, se vuelve a configurar';

  @override
  String get garminPushUnsupported =>
      'Avisos de actividad: no disponibles en esta versión';

  @override
  String get livePublish => 'Publicar actividad en directo';

  @override
  String get livePublishHelp =>
      'Desactivado: no se envía nada. Activado: te siguen en un mapa en races.fjelia.com.';

  @override
  String get livePublishNote =>
      'Tu posición y tu recorrido se envían cada 300 m, como mínimo cada 5 minutos, y al instante al empezar, pausar y terminar. Sin conexión esperan en el teléfono. La frecuencia cardíaca y otros datos de salud nunca se envían.';

  @override
  String get liveTitle => 'Actividad en directo';

  @override
  String get liveRaceToday => 'Carrera de hoy';

  @override
  String get liveWithRoute => 'con recorrido';

  @override
  String get liveOwnActivity => 'Actividad propia';

  @override
  String get liveName => 'Nombre de la actividad';

  @override
  String get liveDescription => 'Descripción (opcional)';

  @override
  String get livePlannedKm => 'Distancia prevista en km (opcional)';

  @override
  String get liveExpectedFinish => 'Llegada prevista (opcional)';

  @override
  String get liveAddGpx => 'Añadir una ruta GPX (opcional)';

  @override
  String liveGpxAdded(String km) {
    return 'Ruta: $km km';
  }

  @override
  String get liveGpxUnreadable => 'Este archivo no contiene ninguna ruta.';

  @override
  String get liveVisibility => 'Quién puede verla';

  @override
  String get liveVisibilityPublic => 'Pública';

  @override
  String get liveVisibilityUnlisted => 'Solo con enlace';

  @override
  String get liveVisibilityPrivate => 'Privada';

  @override
  String get liveVisibilityPublicHelp =>
      'Con su enlace, en las páginas de carrera y en la lista de carreras en directo';

  @override
  String get liveVisibilityUnlistedHelp => 'Solo quien tenga el enlace';

  @override
  String get liveVisibilityPrivateHelp => 'Solo tú; el enlace no muestra nada';

  @override
  String get liveStart => 'Publicar';

  @override
  String get liveConsentTitle => '¿Publicar tu ubicación?';

  @override
  String get liveConsentBody =>
      'Mientras grabas, Fjelia envía tu posición y tu recorrido a races.fjelia.com, con tu nombre visible y tu foto. La frecuencia cardíaca y otros datos de salud nunca se envían. Tú decides quién la ve y puedes detenerla, ocultarla o borrarla en cualquier momento. No hace falta cuenta.';

  @override
  String get liveConsentAgree => 'Acepto';

  @override
  String get liveDisplayName => 'Nombre visible';

  @override
  String get liveStatusWaiting => 'Empieza con la grabación';

  @override
  String get liveStatusSending => 'Enviando…';

  @override
  String liveStatusSynced(String time) {
    return 'Enviado a las $time';
  }

  @override
  String liveNextSync(String time) {
    return 'siguiente hacia las $time';
  }

  @override
  String get liveStatusOffline =>
      'Sin conexión. Se guarda en el teléfono y se envía más tarde.';

  @override
  String liveStatusFailed(String error) {
    return 'No enviado: $error';
  }

  @override
  String get liveShare => 'Compartir enlace';

  @override
  String get liveStop => 'Dejar de publicar';

  @override
  String get liveStopConfirm =>
      'La página desaparece al instante para todos. Tu grabación continúa.';

  @override
  String get liveProfileTitle => 'Perfil de seguimiento en directo';

  @override
  String get liveAvatarChoose => 'Elegir foto';

  @override
  String get liveAvatarRemove => 'Quitar foto';

  @override
  String get liveAvatarHelp =>
      'Sin foto se muestran tus iniciales. Las fotos se reducen y pierden sus datos de ubicación y cámara.';

  @override
  String get liveTrackColor => 'Color del recorrido';

  @override
  String get liveColorAuto => 'Automático';

  @override
  String get liveDefaults => 'Predeterminado';

  @override
  String get liveDefaultOn => 'Publicar por defecto';

  @override
  String get liveDefaultOnHelp =>
      'El interruptor está activado al iniciar una grabación al aire libre.';

  @override
  String get liveDefaultVisibility => 'Visibilidad';

  @override
  String get livePrivacy => 'Privacidad';

  @override
  String get liveHideEnds => 'Ocultar salida y llegada';

  @override
  String get liveHideEndsOff => 'Visibles';

  @override
  String liveMetres(int m) {
    return '$m m';
  }

  @override
  String get liveRetention => 'Conservar actividades';

  @override
  String liveRetainDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get liveRetainForever => 'Hasta que las borre';

  @override
  String get liveZones => 'Zonas de privacidad';

  @override
  String get liveZonesHelp => 'Nada dentro de una zona se envía nunca.';

  @override
  String get liveZoneAddHere => 'Añadir una zona alrededor de mi ubicación';

  @override
  String liveZoneRadius(int m, String place) {
    return '$m m alrededor de $place';
  }

  @override
  String get liveNoLocation => 'Tu ubicación no está disponible.';

  @override
  String get liveOpenList => 'Abrir carreras en directo';

  @override
  String get liveDeleteAll => 'Borrar todos los datos en directo';

  @override
  String get liveDeleteAllConfirm =>
      '¿Borrar de races.fjelia.com tu perfil en directo, tu foto y todas las actividades y recorridos publicados?';

  @override
  String get liveDeleted => 'Borrado';

  @override
  String get liveProfileNote =>
      'No hace falta cuenta de Fjelia. El perfil en races.fjelia.com se crea con tu primera publicación; solo este teléfono puede cambiarlo o borrarlo.';

  @override
  String get proBenefitLive =>
      'Seguimiento en directo: te siguen en un mapa durante la carrera';

  @override
  String get liveProTeaser =>
      'Con FjeliaPro, otros siguen tu carrera o tu ruta en directo en un mapa en races.fjelia.com.';

  @override
  String get btwopClearStrap => 'Borrar el historial de la pulsera';

  @override
  String get btwopClearStrapHint =>
      'Para una pulsera de segunda mano: Fjelia lee una vez el historial guardado y lo confirma sin conservar nada, así la pulsera lo borra. Mantén la pulsera cerca hasta que termine.';

  @override
  String get btwopClearStrapConfirm =>
      '¿Borrar el historial de la pulsera? No se puede recuperar.';

  @override
  String get btwopClearOnPair =>
      'Descartar el historial anterior de la pulsera al emparejar';

  @override
  String btwopClearComplete(int frames) {
    return 'Historial de la pulsera borrado; $frames paquetes de datos descartados.';
  }

  @override
  String btwopClearProgress(int frames) {
    return 'Borrando el historial de la pulsera; no se guarda nada. Paquetes de datos descartados: $frames.';
  }

  @override
  String get btwopDeleteOlder =>
      'Eliminar datos anteriores de la pulsera en este teléfono…';

  @override
  String get btwopDeleteOlderHint =>
      'Para datos que trajo una pulsera de segunda mano: quita su frecuencia cardiaca anterior a este momento de tus gráficos y su historial en bruto de este teléfono. Los datos de otros dispositivos se mantienen.';

  @override
  String btwopDeleteOlderConfirm(String time) {
    return '¿Eliminar los datos de la pulsera anteriores al $time?';
  }

  @override
  String btwopDeletedOlder(int count) {
    return 'Eliminados: $count valores de frecuencia cardiaca.';
  }

  @override
  String get bpBtwopLegend => 'WHOOP (investigación)';

  @override
  String get bpBtwopUncheckedShow => 'Mostrar estimación no verificada';

  @override
  String get bpBtwopUncheckedNote =>
      'Solo investigación: no se guarda, no aparece en el resumen ni en el estado, no se envía al Mac.';

  @override
  String get bpBtwopUncheckedLegend => 'WHOOP (no verificado)';

  @override
  String get rhrByDeviceTitle =>
      'Frecuencia cardíaca en reposo del sueño por dispositivo';

  @override
  String get rhrByDeviceNote =>
      'Cada dispositivo mide la frecuencia cardíaca en reposo a su manera, por lo que cada línea solo se compara consigo misma.';

  @override
  String get noRhrReadingsInThis =>
      'Sin frecuencia cardíaca en reposo en este periodo';

  @override
  String get btwopWhoopWarnTitle =>
      'Usuarios de WHOOP: no vuelvas a conectar con la app de WHOOP';

  @override
  String get btwopWhoopWarnBody =>
      'Si usas OpenStrap u otra app de código abierto, o podrías cambiarte más adelante, no vuelvas a conectar tu pulsera a la app oficial de WHOOP. Puede instalar actualizaciones de firmware automáticamente. Desinstala o desactiva la app de WHOOP para que no actualice tu pulsera.';

  @override
  String get btwopWhoopWarnFirmware =>
      'Informes sobre el firmware de WHOOP 5.0 / MG 50.43.1.0 y 50.43.2.0 describen un acceso a datos bloqueado. El Bluetooth aún puede conectarse. OpenStrap no puede emitir el token de membresía firmado por WHOOP que desbloquea las pulseras afectadas. Se está trabajando en una solución, pero aún no hay ninguna.';

  @override
  String get otherCuffMeasureNow => 'Mide ahora con tu manguito';

  @override
  String get otherCuffEnter => 'Introduce el valor del manguito';

  @override
  String get otherCuffSave => 'Guardar valor';

  @override
  String get otherCuffOptical => 'Datos ópticos (gasta batería)';

  @override
  String get bpMeasureCuff => 'Manguito';

  @override
  String get bpMeasureCuffHilo => 'Manguito Hilo';

  @override
  String get bpMeasureCuffOther => 'Otro (introduce el valor)';

  @override
  String get bpMeasureAlong => 'Miden a la vez';

  @override
  String get bpMeasureCuffNone => 'Ninguno';

  @override
  String bpMeasureWith(String device) {
    return 'Mide ahora con $device';
  }

  @override
  String bpMeasureFetch(String device) {
    return 'Obtener el valor de $device';
  }

  @override
  String get bpMeasureFetchNone =>
      'Aún no hay un valor nuevo en el aparato. Mide y vuelve a intentarlo.';

  @override
  String get bpBtwopTitle => 'Calibración de WHOOP';

  @override
  String get bpBtwopWaiting => 'Esperando los datos de la pulsera…';

  @override
  String get bpBtwopDone =>
      'Calibrada y comprobada: se muestra la presión de la pulsera.';

  @override
  String get bpBtwopFlat =>
      'Calibrada, pero la estimación aún no varía. Ayudan mediciones de otros días.';

  @override
  String bpBtwopSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count mediciones más con manguito y banda, cada una en un día distinto',
      one: '1 medición más con manguito y banda, en un día aún no medido',
    );
    return '$_temp0';
  }

  @override
  String bpBtwopTeacher(int have, int need) {
    return 'Pares de Hilo: $have de $need. Llegan solos cuando el pod y la pulsera miden a la vez.';
  }

  @override
  String get bpBtwop247 => 'WHOOP a todas horas';

  @override
  String get bpBtwop247Hint =>
      'Cada 30 min de día, cada 60 min de noche, 2 min cada vez; un pod Hilo vinculado mide a la vez.';

  @override
  String bpBtwop247Next(String time) {
    return 'Activado: próximo intervalo a las $time';
  }

  @override
  String get bpBtwopPreparing => 'Activando los datos ópticos de la pulsera…';

  @override
  String bpBtwopScore(String estimate, int count, String baseline) {
    return 'De media $estimate mmHg de diferencia en $count comprobaciones; la media del manguito sola: $baseline mmHg.';
  }

  @override
  String get bpBtwopNotBetter =>
      'Comprobada, pero aún no más cerca del manguito que su media sola, así que no se muestra. Más mediciones ayudan.';

  @override
  String hrPickerLive(int bpm) {
    return '$bpm ppm';
  }

  @override
  String get hrPickerNoSignal => 'Sin pulso';

  @override
  String get hrPickerEcgNote =>
      'El ECG necesita el H10: otro dispositivo apaga el ECG.';

  @override
  String get backupMediaTitle => '¿Incluir fotos y vídeos?';

  @override
  String backupMediaMessage(String size) {
    return 'Tus fotos y vídeos ocupan $size. Sin ellos la copia es mucho más pequeña. Restaurada en este teléfono, se conservan; en un teléfono nuevo faltan.';
  }

  @override
  String get backupWithMedia => 'Con fotos y vídeos';

  @override
  String get backupWithoutMedia => 'Sin fotos ni vídeos';

  @override
  String bioAgeYoungerThan(String years) {
    return '$years años más joven que tu edad';
  }

  @override
  String bioAgeOlderThan(String years) {
    return '$years años por encima de tu edad';
  }

  @override
  String get bioAgeSameAsAge => 'Como tu edad';

  @override
  String bioAgeRange(String low, String high) {
    return 'Rango $low–$high años';
  }

  @override
  String bioAgeChange4Weeks(String change) {
    return '$change años en 4 semanas';
  }

  @override
  String fitnessAgeLine(String age) {
    return 'Edad física según el VO₂max: $age';
  }

  @override
  String bioAgeYoungerShort(String years) {
    return '$years años más joven';
  }

  @override
  String bioAgeOlderShort(String years) {
    return '$years años mayor';
  }

  @override
  String get calendarAge => 'Edad cronológica';

  @override
  String get ageYearsUnit => 'años';

  @override
  String proposalMoveLine(String title, String day) {
    return '$title → $day';
  }

  @override
  String proposalSwapInLine(String title) {
    return 'Hoy en su lugar: $title';
  }

  @override
  String get revisionMoved => 'Movido';

  @override
  String get bpCuffShort => 'Manguito';

  @override
  String loadWeekN(String week) {
    return 'Semana $week';
  }

  @override
  String loadWeekDay(String week, String day) {
    return 'Semana $week, día $day de 7';
  }

  @override
  String loadNothingYet(String where) {
    return '$where: aún no hay actividad registrada.';
  }

  @override
  String loadTotal(String where, String amount) {
    return '$where: $amount.';
  }

  @override
  String loadSoFar(String amount) {
    return '$amount hasta ahora';
  }

  @override
  String loadSameSameDays(String where, String amount) {
    return '$where: $amount, similar a los mismos días de la semana pasada.';
  }

  @override
  String loadSameWeekBefore(String where, String amount) {
    return '$where: $amount, similar a la semana anterior.';
  }

  @override
  String loadAboveSameDays(String where, String amount, String percent) {
    return '$where: $amount, un $percent más que los mismos días de la semana pasada.';
  }

  @override
  String loadAboveWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, un $percent más que la semana anterior.';
  }

  @override
  String loadBelowSameDays(String where, String amount, String percent) {
    return '$where: $amount, un $percent menos que los mismos días de la semana pasada.';
  }

  @override
  String loadBelowWeekBefore(String where, String amount, String percent) {
    return '$where: $amount, un $percent menos que la semana anterior.';
  }

  @override
  String get loadPoints => 'pts';

  @override
  String loadRemainingToMax(String amount) {
    return '$amount hasta el máximo recomendado';
  }

  @override
  String loadAboveMax(String amount) {
    return '$amount por encima del máximo recomendado';
  }

  @override
  String get loadLimitLegend => 'límite del 10 %';

  @override
  String get loadThisWeekSoFar => 'esta semana (hasta ahora)';

  @override
  String get loadSelectedWeek => 'semana elegida';

  @override
  String get loadSoFarParen => '(hasta ahora)';

  @override
  String get a11yRising => 'en aumento';

  @override
  String get a11yFalling => 'en descenso';

  @override
  String get a11ySteady => 'estable';

  @override
  String get a11yOpenDetails => 'Abre los detalles';

  @override
  String get briefingLocal => 'Local';

  @override
  String get briefingLocalHint =>
      'En este dispositivo: nada sale del teléfono, sin tokens.';

  @override
  String get briefingCloud => 'Nube';

  @override
  String get briefingCloudHint =>
      'Lo escribe Fjelia AI (el modelo Pro con FjeliaPro). Se le envían preparación, plan y resumen de salud; si no responde, lo escribe el dispositivo.';

  @override
  String get workoutsToWatch => 'Entrenamientos al reloj';

  @override
  String get workoutAutoSend => 'Enviar el plan automáticamente';

  @override
  String workoutAutoSendHint(String names) {
    return 'Las sesiones nuevas y sincronizadas van solas a $names. Desactivado: envías un entrenamiento cuando quieras; el que ya está en el reloj se sigue actualizando si cambia.';
  }

  @override
  String get workoutSendWeek => 'Enviar ahora los próximos 7 días';

  @override
  String workoutSendWeekDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrenamientos enviados',
      one: '1 entrenamiento enviado',
      zero: 'Nada nuevo que enviar',
    );
    return '$_temp0';
  }

  @override
  String get blIllness =>
      'La temperatura de la piel, la frecuencia cardíaca en reposo y la frecuencia respiratoria han subido a la vez.';

  @override
  String get blOne => 'Un valor está fuera de tu rango normal.';

  @override
  String get blOneClearly =>
      'Un valor está claramente fuera de tu rango normal.';

  @override
  String get blTwo => 'Dos valores están fuera de tu rango normal.';

  @override
  String get blTwoClearly =>
      'Dos valores están claramente fuera de tu rango normal.';

  @override
  String get blCombination => 'Dos valores se desvían ligeramente a la vez.';

  @override
  String get blTrend =>
      'Desde hace una semana un valor se aleja de tu rango normal.';

  @override
  String get blTrendTwo =>
      'Desde hace una semana dos valores se alejan de tu rango normal.';

  @override
  String get blMissed => 'La sesión prevista hoy no se ha hecho.';

  @override
  String get blHarder => 'Hoy ha sido claramente más duro de lo previsto.';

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
    return '$marker $value $unit (normalmente $usual)';
  }

  @override
  String blMarkerWeek(String marker, String value, String unit, String usual) {
    return '$marker media de 7 días $value $unit (normalmente $usual)';
  }

  @override
  String blPlanned(String sessions) {
    return 'Previsto: $sessions.';
  }

  @override
  String blDone(String sessions) {
    return 'Hecho: $sessions.';
  }

  @override
  String blToday(String sessions) {
    return 'Hoy: $sessions';
  }

  @override
  String get blTodayRest => 'Hoy: día de descanso en el plan';

  @override
  String get blTodayNothing => 'Hoy: nada más previsto';

  @override
  String blTodayAway(String kind) {
    return 'Hoy: $kind, sin entrenamiento';
  }

  @override
  String blTodaySwap(String done, String planned) {
    return 'Hoy: $done en lugar de $planned';
  }

  @override
  String blTodayDone(String sessions) {
    return 'Hoy: $sessions hecho';
  }

  @override
  String blTomorrow(String sessions) {
    return 'Mañana: $sessions';
  }

  @override
  String get blTomorrowRest => 'Mañana: día de descanso';

  @override
  String get blTomorrowNothing => 'Mañana: nada previsto';

  @override
  String blTomorrowAway(String kind) {
    return 'Mañana: $kind, sin entrenamiento';
  }

  @override
  String get blHrv => 'VFC';

  @override
  String get blRhr => 'Frecuencia cardíaca en reposo';

  @override
  String get blSleep => 'Sueño';

  @override
  String get blResp => 'Frecuencia respiratoria';

  @override
  String get blSkinTemp => 'Temperatura de la piel';

  @override
  String get blSpo2 => 'Oxígeno en sangre';

  @override
  String get blStress => 'Estrés de ayer';

  @override
  String get blSystolic => 'Presión arterial';

  @override
  String get blTipIllness =>
      'Descansa bien, bebe lo suficiente y vigila si aparece dolor de garganta o fiebre.';

  @override
  String blTipBedEarlier(String minutes) {
    return 'Esta noche acuéstate unos $minutes min antes.';
  }

  @override
  String get blTipRefuel =>
      'Come hidratos de carbono y proteínas en las próximas horas.';

  @override
  String get blTipNoCatchUp => 'No hace falta recuperar la sesión.';

  @override
  String get blTipSleepRoutine => 'Acuéstate a tu hora habitual.';

  @override
  String get blTipListenToBody => 'Presta atención hoy a cómo te sientes.';

  @override
  String get blTipCalmDay =>
      'Planifica pausas hoy y come y bebe lo suficiente.';

  @override
  String txAvgSpeed(String speed) {
    return '$speed km/h de media';
  }

  @override
  String txAvgPace(String pace) {
    return '$pace de media';
  }

  @override
  String txAvgPaceFlat(String pace, String flat) {
    return '$pace de media, $flat en llano';
  }

  @override
  String txExample(String value) {
    return 'p. ej. $value';
  }

  @override
  String txExampleOptional(String value) {
    return 'p. ej. $value (opcional)';
  }

  @override
  String get txGoalATime => 'Un tiempo';

  @override
  String txRestored(String activities, String sessions, String workouts) {
    return '$activities actividades · $sessions sesiones previstas · $workouts entrenamientos programados';
  }

  @override
  String get txSingleSession => '1 — Una sesión';

  @override
  String get txDoubleDay => '2 — Día doble posible';

  @override
  String txLast12Weeks(String average, String peak) {
    return 'Tus últimas 12 semanas: $average h de media, semana más cargada $peak h.';
  }

  @override
  String txFarAbove(String hours) {
    return '$hours h está muy por encima; el plan parte de lo que haces y se quedará por debajo.';
  }

  @override
  String get txGenerating => 'Generando entrenamientos…';

  @override
  String get txRebuildSchedule =>
      '¿Reemplazar los entrenamientos futuros y rehacerlos con tu horario actual?';

  @override
  String txRebuildGoal(String goal) {
    return '¿Reemplazar los entrenamientos futuros y rehacerlos para $goal con tu horario actual?';
  }

  @override
  String txRebuildGoals(String goal, String count) {
    return '¿Reemplazar los entrenamientos futuros y rehacerlos para $goal y tus otros objetivos ($count) con tu horario actual?';
  }

  @override
  String get txRecoveryEasy => 'Recuperación / Suave';

  @override
  String get txDeleteChatQ => '¿Eliminar el chat?';

  @override
  String get txDeleteChatBody =>
      'Este chat y sus mensajes se eliminarán solo en este dispositivo.';

  @override
  String get txDeleteChat => 'Eliminar chat';

  @override
  String get txArchiveChat => 'Archivar chat';

  @override
  String get txRestoreChat => 'Restaurar chat';

  @override
  String get txArchive => 'Archivo';

  @override
  String txGoalFaster(String percent) {
    return 'objetivo $percent % más rápido';
  }

  @override
  String txDayBelongsTo(String day, String event) {
    return '$day está reservado para $event. Elige otro día.';
  }

  @override
  String txDayIsRest(String day) {
    return '$day es día de descanso en tu plan.';
  }

  @override
  String txDayHas(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
    );
    return '$day ya tiene $_temp0.';
  }

  @override
  String get txStepOnScale =>
      'Súbete a tu báscula RENPHO y quédate hasta que aparezca el valor.';

  @override
  String get txBpRange => 'Presión arterial: mínimo, máximo y media';

  @override
  String get txDailyLoad => 'Carga diaria';

  @override
  String get txWeekHours => 'Horas esta semana';

  @override
  String get txPrevWeekHours => 'Horas la semana pasada';

  @override
  String get txWeekKm => 'Distancia esta semana (km)';

  @override
  String get txPrevWeekKm => 'Distancia la semana pasada (km)';

  @override
  String get txActiveRecovery => 'Recuperación activa';

  @override
  String txHistorySince(String date) {
    return 'Historial desde $date';
  }

  @override
  String get txBuildingBaseline => 'creando la base';

  @override
  String txLoadPrompt(
    String current,
    String change,
    String previous,
    String question,
  ) {
    return 'Mi carga de entrenamiento esta semana es de $current puntos$change, la semana pasada fue de $previous. $question, y qué sesiones lo han causado?';
  }

  @override
  String txSamePoint(String percent) {
    return '$percent % frente al mismo momento de la semana pasada';
  }

  @override
  String get tx5MinMax => '5 minutos al máximo';

  @override
  String get tx5MinTitle => 'TEST MÁX. 5 MIN — RITMO VO2MAX';

  @override
  String get txLowDrift =>
      'Una deriva baja indica que este esfuerzo constante está en tu umbral aeróbico o por debajo.';

  @override
  String get txLt2Pace => 'Ritmo LT2';

  @override
  String txDaysAvg(String days) {
    return 'media de $days días';
  }

  @override
  String txWholeNumber(String what) {
    return '$what: introduce un número entero.';
  }

  @override
  String get txRecent => 'Reciente';

  @override
  String get txTrendAfterTwo =>
      'La tendencia aparece tras dos sesiones registradas con este ejercicio, equipo y tipo de carga.';

  @override
  String txSetsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series completadas',
      one: '1 serie completada',
    );
    return '$_temp0';
  }

  @override
  String txTopLoad(String load) {
    return 'máx. $load';
  }

  @override
  String txWarmups(String count) {
    return '$count de calentamiento';
  }

  @override
  String get txDetailsUnaffected =>
      'Los detalles del entrenamiento de arriba no se ven afectados.';

  @override
  String get txActivityUnaffected => 'La actividad en sí no se ve afectada.';

  @override
  String txReps(String reps) {
    return '$reps rep.';
  }

  @override
  String txRepsKnown(String reps, String count) {
    return '$reps rep. conocidas ($count series desconocidas)';
  }

  @override
  String txTimedWork(String time) {
    return '$time de trabajo por tiempo';
  }

  @override
  String txAvgRest(String time, String count) {
    return 'Descanso medio $time ($count registrados)';
  }

  @override
  String txComparedWith(String plan) {
    return 'Comparado con «$plan», elegido después del entrenamiento.';
  }

  @override
  String get txASavedWorkout => 'un entrenamiento guardado';

  @override
  String get txAdded => 'Añadido';

  @override
  String txPlanSummary(String exercises, String sets) {
    return '$exercises ejercicios · $sets series de trabajo';
  }

  @override
  String txSetsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series no están registradas',
      one: '1 serie no está registrada',
    );
    return '$_temp0. Seguirán así; terminar no las marca como hechas.';
  }

  @override
  String txSetsRecorded(String done, String total) {
    return '$done de $total series registradas';
  }

  @override
  String txTarget(String value) {
    return 'objetivo $value';
  }

  @override
  String txPerSide(String reps) {
    return '$reps/lado';
  }

  @override
  String txEach(String load) {
    return '$load cada uno';
  }

  @override
  String txBetweenExercises(String time) {
    return '$time entre ejercicios';
  }

  @override
  String txBetweenRounds(String time) {
    return '$time entre rondas';
  }

  @override
  String txRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rondas',
      one: '1 ronda',
    );
    return '$_temp0';
  }

  @override
  String txLastTime(String result) {
    return 'Última vez: $result';
  }

  @override
  String txOlderThan(String weeks) {
    return 'hace más de $weeks semanas';
  }

  @override
  String get txSignInCoros =>
      'Inicia sesión con tu cuenta de Coros para sincronizar la VFC nocturna, la FC en reposo, el VO₂max y las fases del sueño.';

  @override
  String get txPairHiloIntro =>
      'Conecta tu pulsera Hilo / Aktiia por Bluetooth para sincronizar los datos de presión sin procesar directamente del pod.';

  @override
  String get txPairH10Intro =>
      'Usa tu banda Polar H10 para medir la VFC antes y después de entrenar, además de la VFC nocturna.';

  @override
  String get txPairRenphoIntro =>
      'Conecta tu báscula RENPHO por Bluetooth para obtener el peso y la composición corporal directamente de ella.';

  @override
  String get txSignInGarmin =>
      'Inicia sesión con tu cuenta de Garmin Connect para importar la VFC, el sueño y las actividades.';

  @override
  String get txGarminMfa =>
      'Garmin exige autenticación en dos pasos. Encontrarás el código en la app Garmin Connect o en tu correo.';

  @override
  String get txSignInSuunto =>
      'Inicia sesión con tu cuenta de Suunto para sincronizar el sueño, la recuperación, la VFC y las actividades.';

  @override
  String get txSignInHealth =>
      'Conecta Apple Salud para sincronizar automáticamente el sueño, la frecuencia cardíaca, la VFC, los pasos y la SpO₂.';

  @override
  String get txSignInPolar =>
      'Inicia sesión con tu cuenta de Polar Flow para sincronizar las fases del sueño, la VFC nocturna, la FC en reposo y los entrenamientos.';

  @override
  String get txSignInRenpho =>
      'Inicia sesión con tu cuenta de Renpho para importar el peso y la composición corporal.';

  @override
  String get txSignInHilo =>
      'Inicia sesión con tu cuenta de Hilo para importar los datos continuos de presión arterial.';

  @override
  String get txSleepStages => 'Fases del sueño';

  @override
  String get txSleepStagesList => 'Profundo, REM, ligero, despierto';

  @override
  String get txDailySteps => 'Pasos al día';

  @override
  String get txSpo2Breathing => 'SpO₂ y respiración';

  @override
  String get txSpo2BreathingSub =>
      'Oxígeno en sangre y frecuencia respiratoria';

  @override
  String get txBodyTemp => 'Temperatura corporal';

  @override
  String get txSkinTempDelta =>
      'Variación nocturna de la temperatura de la piel';

  @override
  String txConditions(
    String temperature,
    String humidity,
    String wind,
    String surface,
    String ascent,
    String altitude,
  ) {
    return '$temperature °C · humedad $humidity % · viento $wind km/h. $surface · desnivel $ascent m · altitud $altitude m.';
  }

  @override
  String get txGCarbs => 'g de carbohidratos';

  @override
  String get txMgSodium => 'mg de sodio';

  @override
  String get txMgCaffeine => 'mg de cafeína';

  @override
  String get txGProtein => 'g de proteínas';

  @override
  String get txAllPhases => 'Todas las fases';

  @override
  String txSavedPlan(String rate) {
    return 'plan guardado $rate g/h';
  }

  @override
  String get txEditLabelValues => 'introduce los valores de la etiqueta';

  @override
  String get txGelCarbs => 'Carbohidratos de tu gel, g / porción';

  @override
  String get txBottleSize => 'Tamaño del bidón, ml';

  @override
  String get txDrinkCarbs =>
      'Carbohidratos de la bebida, g / bidón lleno (0 si es agua)';

  @override
  String get txSweatRate => 'Sudor medido, ml/h en condiciones comparables';

  @override
  String get txSweatSodium => 'Sodio medido en el sudor, mg/l';

  @override
  String txMinutesAfterEnd(String minutes) {
    return '$minutes minutos después de terminar el entrenamiento';
  }

  @override
  String get txHideDetails => 'Ocultar detalles';

  @override
  String get txDetails => 'Detalles';

  @override
  String txAssociation(String how) {
    return 'Asociación: $how';
  }

  @override
  String get txAssocAuto => 'encontrada automáticamente';

  @override
  String get txAssocByYou => 'elegida por ti';

  @override
  String get txAssocOneSide => 'solo una medición';

  @override
  String get txAssocUnclear => 'poco clara (entrenamientos solapados)';

  @override
  String get txAssocNone => 'ninguna';

  @override
  String get txNotAssigned => 'sin asignar';

  @override
  String txTimeAfter(String time) {
    return '+$time después';
  }

  @override
  String get txFromPlanSession => 'de tu sesión prevista';

  @override
  String get tx14Days => '14 DÍAS';

  @override
  String txReadingsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mediciones añadidas',
      one: '1 medición añadida',
    );
    return '$_temp0';
  }

  @override
  String txWrittenToHealth(String count) {
    return '$count guardadas en Apple Salud';
  }

  @override
  String txReadingsRange(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mediciones',
      one: '1 medición',
    );
    return '$_temp0, del $from al $to';
  }

  @override
  String txNewStored(String added, String stored) {
    return '$added nuevas, $stored ya guardadas';
  }

  @override
  String txSkippedImplausible(String count) {
    return '$count omitidas (no plausibles)';
  }

  @override
  String get txWeekView => 'Vista de semana';

  @override
  String get txListView => 'Vista de lista';

  @override
  String txSamples(String count) {
    return '$count muestras';
  }

  @override
  String get recAutoLap => 'Vueltas automáticas';

  @override
  String recAutoLapHelp(String km) {
    return 'Una vuelta nueva cada $km km. Toca para cambiar.';
  }

  @override
  String get recAutoLapOff => 'Una vuelta nueva tras una distancia fija.';

  @override
  String get recSpoken => 'Avisos de voz';

  @override
  String get recSpokenRun =>
      'Tiempo, ritmo y frecuencia cardíaca en cada kilómetro, también con el móvil bloqueado.';

  @override
  String get recSpokenRide =>
      'Tiempo, velocidad y frecuencia cardíaca cada 5 km, también con el móvil bloqueado.';

  @override
  String sayKilometres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kilómetros',
      one: '1 kilómetro',
    );
    return '$_temp0';
  }

  @override
  String sayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String sayMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String saySeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String sayTime(String time) {
    return 'Tiempo: $time';
  }

  @override
  String sayLastKilometre(String time) {
    return 'Último kilómetro: $time';
  }

  @override
  String saySpeed(String km, String speed) {
    return 'Últimos $km kilómetros: $speed kilómetros por hora';
  }

  @override
  String sayHeartRate(String bpm) {
    return 'Frecuencia cardíaca: $bpm';
  }

  @override
  String sayMetres(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metros',
      one: '1 metro',
    );
    return '$_temp0';
  }

  @override
  String sayHeartRateRange(String low, String high) {
    return 'Frecuencia cardíaca de $low a $high';
  }

  @override
  String sayWattRange(String low, String high) {
    return 'de $low a $high vatios';
  }

  @override
  String sayPaceRange(String low, String high) {
    return 'Ritmo de $low a $high';
  }

  @override
  String sayZone(String zone) {
    return 'Zona $zone';
  }

  @override
  String sayStepSoon(String seconds, String step) {
    return 'En $seconds segundos: $step';
  }

  @override
  String get recSpokenPlan => 'Cada paso con su objetivo y cada kilómetro.';

  @override
  String get recPlanWithout => 'Grabar sin el plan';

  @override
  String gymExerciseOf(String exercise, String total) {
    return 'Ejercicio $exercise de $total';
  }

  @override
  String gymGoal(String target) {
    return 'Objetivo: $target';
  }

  @override
  String gymStartSet(String set) {
    return 'Empezar serie $set';
  }

  @override
  String gymSetDone(String set) {
    return 'Serie $set hecha';
  }

  @override
  String gymWhatDone(String set) {
    return 'Serie $set: ¿qué has hecho?';
  }

  @override
  String gymSkipSet(String set) {
    return 'Omitir serie $set';
  }

  @override
  String get gymClockWaits => 'El tiempo empieza con tu primera serie';

  @override
  String get gymCorrectDuration => 'Corregir duración';

  @override
  String gymCorrectDurationHint(String time) {
    return 'El entrenamiento terminó a las $time. Eso no cambia; se mueve el inicio.';
  }

  @override
  String get gymMinutes => 'Minutos';

  @override
  String get gymMinutesRange => 'Introduce de 1 a 600 minutos.';

  @override
  String vo2maxWatch(String value) {
    return 'Reloj $value';
  }

  @override
  String vo2maxOwnRuns(String count, String low, String high, String hr) {
    return 'Fjelia calcula este valor con el pulso y la velocidad de $count carreras a ritmo constante de los últimos cuatro meses. Rango probable: $low–$high. Pulso máximo utilizado: $hr ppm.';
  }

  @override
  String vo2maxOwnRides(String count, String low, String high, String hr) {
    return 'Fjelia calcula este valor con el pulso y la potencia medida de $count salidas a ritmo constante de los últimos cuatro meses. Rango probable: $low–$high. Pulso máximo utilizado: $hr ppm.';
  }

  @override
  String get vo2maxFromWatch =>
      'Este valor viene de tu reloj. Fjelia calcula el suyo cuando tiene cinco sesiones a ritmo constante con pulso, y en bici también con medidor de potencia.';

  @override
  String thresholdSourceTraining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De tu entrenamiento, $count sesiones',
      one: 'De tu entrenamiento, $count sesión',
    );
    return '$_temp0';
  }

  @override
  String thresholdLikelyRange(String low, String high) {
    return 'Probablemente $low–$high ppm';
  }

  @override
  String lt1DriftAbove(String drift) {
    return 'En esta carrera el pulso derivó un $drift %: estaba por encima de LT1. La prueba necesita una carrera con menos del 5 %.';
  }

  @override
  String lt1DriftBelow(String low, String high) {
    return 'Esta carrera fue demasiado suave para mostrar LT1. Según tu entrenamiento está en $low–$high ppm.';
  }

  @override
  String bpMeasureOrder(String devices) {
    return 'Primero $devices en reposo, luego el manguito: comprime el brazo y alteraría la señal.';
  }

  @override
  String bpMeasureStrapQuiet(String seconds) {
    return 'WHOOP registra tu pulso: quedan $seconds s. No te muevas.';
  }

  @override
  String get bpMeasureCuffAfter =>
      'El manguito viene después, no lo inicies todavía.';

  @override
  String get bpMeasureCuffRunning =>
      'El manguito está midiendo. No te muevas ni hables.';

  @override
  String get bpMeasureCuffFailed =>
      'El manguito no dio ningún valor. Enciéndelo, mantenlo cerca e inténtalo de nuevo.';

  @override
  String get bpMeasurePodConnecting => 'Conectando el pod…';

  @override
  String syncWeakConnection(String platforms) {
    return '$platforms: sin respuesta a tiempo, la conexión era demasiado débil. Fjelia lo intentará de nuevo en la próxima sincronización.';
  }
}
