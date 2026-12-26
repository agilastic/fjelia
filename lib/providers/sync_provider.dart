import 'trained_fitness_provider.dart';
import 'chest_strap_reminder_provider.dart';
import '../config/build_features.dart';
import 'pro_analysis_provider.dart' show weeklyReviewSchedulerProvider;
import '../services/auto_plan_pause.dart';
import 'weather_radar_provider.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../services/ai_context_toon_builder.dart';
import '../l10n/error_text.dart';
import '../l10n/l10n_ext.dart' show tr;
import '../services/briefing_consent.dart';
import '../services/health_connect_service.dart' show HealthAccess;
import '../services/online_check.dart';
import '../services/platform_problem.dart';
import '../services/sync_network.dart';
import '../services/sync_service.dart';
import '../services/workout_background.dart';
import '../services/widget_data_service.dart';

import 'package:fjelia_core/utils/log.dart';

import 'ai_coach_provider.dart';
import 'auth_provider.dart';
import 'coros_provider.dart';
import '../db/database.dart' show TrainingPlan;
import 'coach_day_message_provider.dart';
import 'database_provider.dart';
import 'day_data_provider.dart';
import 'health_connect_provider.dart';
import 'gym_treadmill_provider.dart';
import 'heat_acclimation_provider.dart';
import 'hilo_sync_provider.dart';

import 'package:fjelia_service_api/fjelia_service_api.dart' show HiloSyncStatus;

import 'btwop_provider.dart';
import 'hr_zone_sync_provider.dart';
import '../services/hr_zone_history.dart';
import 'hrv_reminder_provider.dart';
import 'messages_provider.dart';
import 'missed_workout_provider.dart';
import 'nearby_sync_provider.dart';
import '../services/vitals_retention.dart';
import 'nutrition_provider.dart';
import 'strength_provider.dart';
import 'planner_providers.dart';
import 'polar_provider.dart';
import 'readiness_provider.dart';
import 'source_priority_provider.dart';
import 'workout_destination_provider.dart';
import 'suunto_provider.dart';
import 'mywhoosh_provider.dart';
import 'plan_proposal_provider.dart';
import 'short_session_provider.dart';
import 'user_profile_provider.dart';
import 'workout_generation_provider.dart';

const _storage = FlutterSecureStorage();
const _matchRepairKey = 'session_match_repair_v1';
const _raceDistanceRepairKey = 'race_distance_repair_v1';
const _activityLinkKey = 'session_activity_links_v1';

final syncServiceProvider = Provider<SyncService>(
  (ref) => SyncService(
    ref.watch(aktiiaClientProvider),
    ref.watch(garminClientProvider),
    ref.watch(renphoClientProvider),
    ref.watch(databaseProvider),
    ref.watch(heatAcclimationServiceProvider),
  ),
);

final syncProvider = StateNotifierProvider<SyncNotifier, SyncState>(
  (ref) => SyncNotifier(ref, ref.watch(syncServiceProvider)),
);

final historicSyncProvider =
    StateNotifierProvider<HistoricSyncNotifier, HistoricSyncState>(
      (ref) => HistoricSyncNotifier(ref, ref.watch(syncServiceProvider)),
    );

/// Which parts of a sync run. Without a network (flight mode) only what
/// needs one is left out: the online services (Garmin, Renpho, Polar,
/// Suunto, COROS, MyWhoosh, Matrix, the Aktiia cloud) and the history
/// download. The Bluetooth devices, Apple Health (on the phone) and all that
/// is worked out on the phone run as usual.
typedef SyncPlan = ({
  bool onlineServices,
  bool appleHealth,
  bool hiloBluetooth,
  bool aktiiaCloud,
  bool historyDownload,
  bool onPhone,
});

SyncPlan syncPlan({required bool online, required bool hiloPaired}) => (
  onlineServices: online,
  appleHealth: true,
  hiloBluetooth: hiloPaired,
  aktiiaCloud: online && !hiloPaired,
  historyDownload: online,
  onPhone: true,
);

/// Starts the history import (a year of activities from every connected
/// platform). Onboarding calls it once the accounts are connected, so the
/// import runs while the plan questions are answered. A no-op while an
/// import is already running.
final historyImportStarterProvider = Provider<Future<void> Function()>(
  (ref) =>
      () => ref.read(historicSyncProvider.notifier).start(force: true),
);

/// Set when a plan was generated before any history was downloaded; the
/// first historic sync then rebuilds it once.
const _planNeedsHistoryKey = 'plan_needs_history_v1';

/// A full-year import has completed (an older 60-day import does not count,
/// so existing installs get the year of history once).
Future<bool> _historyDownloaded() async =>
    await _storage.read(key: HistoricSyncNotifier._yearKey) != null;

/// The automatic import is attempted at most three times a day, so a failing
/// import (offline, Garmin limits) is not restarted at every sync, while one
/// cut short by iOS (app in the background) resumes at the next launch.
Future<bool> _importAttemptedToday() async {
  final now = DateTime.now();
  final today = '${now.year}-${now.month}-${now.day}';
  final raw = await _storage.read(key: HistoricSyncNotifier._attemptKey) ?? '';
  final parts = raw.split('|');
  final count = parts.length == 2 && parts[0] == today
      ? int.tryParse(parts[1]) ?? 0
      : 0;
  if (count >= 3) return true;
  await _storage.write(
    key: HistoricSyncNotifier._attemptKey,
    value: '$today|${count + 1}',
  );
  return false;
}

/// Builds the plan right away (onboarding "Build My Plan"). Without
/// downloaded history it is marked for recalibration after the first
/// historic sync. Returns the number of planned sessions, or null when
/// there is no priority-A race goal.
final buildPlanNowProvider = Provider<Future<int?> Function()>(
  (ref) => () async {
    final goal = await ref.read(raceGoalServiceProvider).getPrimaryGoal();
    final casual = (await ref.read(userProfileProvider.future)).casualGoal;
    if (goal == null && casual == null) return null;
    final count = await ref.read(workoutGenerationProvider.notifier).generate();
    if (count != null && !await _historyDownloaded()) {
      await _storage.write(key: _planNeedsHistoryKey, value: '1');
    }
    return count;
  },
);

/// Whether a plan without a race needs building on: nothing planned from
/// today on, or less than a week of it left.
Future<bool> _casualPlanRunsShort(Ref ref, TrainingPlan plan) async {
  final db = ref.read(databaseProvider);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final ahead =
      await (db.select(db.trainingSessions)
            ..where(
              (t) =>
                  t.planId.equals(plan.id) &
                  t.sessionDate.isBiggerOrEqualValue(today) &
                  (t.status.equals('planned') | t.status.equals('adapted')),
            )
            ..limit(1))
          .getSingleOrNull();
  return ahead == null || plan.endDate.difference(today).inDays < 7;
}

/// Generates a plan for the primary race goal when none is active yet.
///
/// The daily sync waits for the first historic sync, so the plan is
/// calibrated on past activities. After the historic sync ([afterHistory])
/// a plan built without history (e.g. from onboarding) is rebuilt once.
Future<void> _autoGeneratePlanIfNeeded(
  Ref ref, {
  bool afterHistory = false,
}) async {
  if (await AutoPlanPause.isPaused) {
    log('[Sync] auto-plan is off: the athlete deleted all workouts');
    return;
  }
  final db = ref.read(databaseProvider);
  final needsHistory = await _storage.read(key: _planNeedsHistoryKey) != null;
  final active =
      await (db.select(db.trainingPlans)
            ..where(
              (t) => t.athleteId.equals('self') & t.status.equals('active'),
            )
            ..limit(1))
          .getSingleOrNull();
  final goal = await ref.read(raceGoalServiceProvider).getPrimaryGoal();
  final profile = ref.read(userProfileProvider).valueOrNull;
  final casual = goal == null ? profile?.casualGoal : null;
  // A plan without a race runs four weeks ahead: it is built on when it
  // runs short, and after the first session of a new athlete is done. That
  // needs no history import: the plan learns from what was just done.
  final casualDue =
      active != null &&
      casual != null &&
      active.raceGoalId == null &&
      await _casualPlanRunsShort(ref, active);
  if (!casualDue && !afterHistory && !await _historyDownloaded()) {
    log('[Sync] auto-plan waits for the historic sync');
    return;
  }
  if (active != null && !(afterHistory && needsHistory) && !casualDue) return;
  if (goal == null && casual == null) return;
  if (active != null && !casualDue) {
    log('[Sync] recalibrating plan with downloaded history');
  }
  final days = profile?.trainingDaysPerWeek ?? 5;
  log(
    '[Sync] auto-generating plan for ${goal?.name ?? 'no race ($casual)'}, '
    '$days days/week',
  );
  final plans = ref.read(trainingPlanServiceProvider);
  final generated = await ref
      .read(workoutGenerationProvider.notifier)
      .generate();
  if (generated == null) return;
  await _storage.delete(key: _planNeedsHistoryKey);
  ref.invalidate(upcomingSessionsProvider);
  // Only the platforms Fjelia can send to get the plan by themselves; for
  // the others the athlete shares a workout when they want it.
  final pushers = await ref.read(pushProvidersProvider.future);
  if (pushers.isEmpty) {
    log('[Sync] plan generated — workouts go to a watch on request');
    return;
  }
  final names = pushers.map((p) => p.label).join(', ');
  log('[Sync] plan generated — pushing to $names');
  try {
    await plans.deliverPlan('self', to: pushers);
    log('[Sync] pushed plan workouts to $names');
  } catch (e) {
    log('[Sync] push failed: $e');
  }
}

// ---------------------------------------------------------------------------
// Daily sync
// ---------------------------------------------------------------------------

/// Waits until nothing is busy: [busy] must stay false for a full [settle]
/// period and still be false when that period ends, because a sync can be
/// about to start. Gives up after [timeout] and lets the caller carry on.
Future<void> waitUntilIdle(
  bool Function() busy, {
  bool Function()? stillWanted,
  Duration settle = const Duration(seconds: 1),
  Duration poll = const Duration(milliseconds: 500),
  Duration timeout = const Duration(minutes: 5),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (stillWanted != null && !stillWanted()) return;
    if (busy()) {
      await Future<void>.delayed(poll);
      continue;
    }
    await Future<void>.delayed(settle);
    if (stillWanted != null && !stillWanted()) return;
    if (!busy()) return;
  }
}

/// Waits until no sync is running, so work that reads the synced data (the AI
/// briefing) starts on complete data.
Future<void> waitForSyncToSettle(
  Ref ref, {
  bool Function()? stillWanted,
  Duration timeout = const Duration(minutes: 5),
}) => waitUntilIdle(
  () {
    try {
      return ref.read(syncProvider).status == SyncStatus.syncing ||
          ref.read(historicSyncProvider).running;
    } catch (_) {
      return false;
    }
  },
  stillWanted: stillWanted,
  timeout: timeout,
);

enum SyncStatus { idle, syncing, done, error }

class SyncState {
  const SyncState({
    this.status = SyncStatus.idle,
    this.lastSync,
    this.errorMessage,
    this.progress = 0,
    this.garminAuthError = false,
    this.aktiiaAuthError = false,
    this.renphoAuthError = false,
    this.polarAuthError = false,
    this.suuntoAuthError = false,
    this.corosAuthError = false,
    this.myWhooshAuthError = false,
  });

  final SyncStatus status;
  final DateTime? lastSync;
  final String? errorMessage;

  /// 0–100 while syncing.
  final int progress;
  final bool garminAuthError;
  final bool aktiiaAuthError;
  final bool renphoAuthError;
  final bool polarAuthError;
  final bool suuntoAuthError;
  final bool corosAuthError;
  final bool myWhooshAuthError;

  bool get hasAuthError =>
      garminAuthError ||
      aktiiaAuthError ||
      renphoAuthError ||
      polarAuthError ||
      suuntoAuthError ||
      corosAuthError ||
      myWhooshAuthError;

  SyncState copyWith({
    SyncStatus? status,
    DateTime? lastSync,
    int? progress,
    String? errorMessage,
    bool clearError = false,
    bool? garminAuthError,
    bool? aktiiaAuthError,
    bool? renphoAuthError,
    bool? polarAuthError,
    bool? suuntoAuthError,
    bool? corosAuthError,
    bool? myWhooshAuthError,
  }) => SyncState(
    status: status ?? this.status,
    lastSync: lastSync ?? this.lastSync,
    progress: progress ?? this.progress,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    garminAuthError: garminAuthError ?? this.garminAuthError,
    aktiiaAuthError: aktiiaAuthError ?? this.aktiiaAuthError,
    renphoAuthError: renphoAuthError ?? this.renphoAuthError,
    polarAuthError: polarAuthError ?? this.polarAuthError,
    suuntoAuthError: suuntoAuthError ?? this.suuntoAuthError,
    corosAuthError: corosAuthError ?? this.corosAuthError,
    myWhooshAuthError: myWhooshAuthError ?? this.myWhooshAuthError,
  );
}

Future<void> _refreshTrainedFitness(Ref ref) async {
  try {
    if (await ref.read(trainedFitnessRefreshProvider)()) {
      ref.read(syncStatusListenerProvider.notifier).update((v) => v + 1);
    }
  } catch (e) {
    log('[Sync] fitness not worked out: ${e.runtimeType}');
  }
}

class SyncNotifier extends StateNotifier<SyncState> {
  SyncNotifier(this._ref, this._service) : super(const SyncState());

  final Ref _ref;
  final SyncService _service;
  bool _aktiiaRefreshing = false;
  bool _syncQueued = false;

  void _bump(StateProvider<int> p) =>
      _ref.read(p.notifier).update((v) => v + 1);

  Future<void> sync({bool queueIfBusy = false}) async {
    if (state.status == SyncStatus.syncing) {
      if (queueIfBusy) {
        _syncQueued = true;
        log('[Sync] already syncing — queued one follow-up sync');
      } else {
        log('[Sync] already syncing — skipped');
      }
      return;
    }
    log('[Sync] starting');
    state = state.copyWith(
      status: SyncStatus.syncing,
      progress: 0,
      clearError: true,
    );
    try {
      final network = SyncNetwork();
      await network.run(() => _doSync(network));
    } catch (e) {
      log('[Sync] EXCEPTION — $e');
      _bump(syncStatusListenerProvider);
      state = state.copyWith(
        status: SyncStatus.error,
        errorMessage: errorText(e),
      );
    }
    if (_syncQueued && mounted) {
      _syncQueued = false;
      await sync();
    }
  }

  void cancelSync() {
    if (state.status == SyncStatus.syncing) {
      state = state.copyWith(status: SyncStatus.idle, progress: 0);
    }
  }

  Future<void> _doSync(SyncNetwork network) async {
    // Strap history is local and can take longer than the API sync. Its own
    // progress and errors stay visible in Connections, including while offline.
    unawaited(
      _ref.read(btwopActionsProvider).syncSaved().catchError((Object _) {
        log('[Sync] WHOOP BLE sync did not complete; retry in Connections');
      }),
    );
    // Without a network (flight mode) only what needs one is skipped: the
    // Bluetooth devices, Apple Health and everything worked out on the phone
    // go on as usual.
    final online = await hasInternet();
    log('[Sync] internet: $online');
    network.online = online;
    // From here to the end of the platforms below.
    network.startBudget();
    final hilo = activeHiloBleService;
    final plan = syncPlan(
      online: online,
      hiloPaired: hilo != null && await hilo.getPairedMac() != null,
    );
    final today = DateTime.now();
    var result = SyncResult();
    if (plan.onlineServices) {
      log('[Sync] online — fetching all APIs');
      result = await _service.syncDay(today);
      log('[Sync] API done — garmin=${result.garmin} renpho=${result.renpho}');
      _handleAuthErrors(result, unreachable: network.unreachable);
    } else {
      log('[Sync] offline — skipping the online services, devices go on');
    }
    state = state.copyWith(progress: 40);
    _bump(syncStatusListenerProvider);

    final sleepPriority = await priorityForGroup(SourceGroup.sleep);

    // What the athlete has to know about a platform joins the errors shown.
    void tell(String? problem) {
      if (problem != null) result.errors.add(problem);
    }

    // The keychain of a locked phone is no failure of the platform.
    void failed(String platform, Object e) {
      log('[Sync] $platform error: $e');
      if (e is! PlatformException) {
        tell(platformProblem(tr, platform, error: '$e'));
      }
    }

    Future<void> polar() async {
      final s = _ref.read(polarServiceProvider);
      try {
        // Inside: with the phone locked the keychain may refuse, which
        // must cost this platform only, not the whole sync.
        if (!await s.isConnected) return;
        final r = await s.sync(days: 7);
        if (network.unreachable.contains('Polar')) r.authError = false;
        tell(polarProblem(tr, r));
      } catch (e) {
        failed('Polar', e);
      }
      // Keeps this iPhone registered for "new Polar workout" pushes.
      unawaited(_ref.read(polarPushServiceProvider).register());
    }

    Future<void> suunto() async {
      final s = _ref.read(suuntoServiceProvider);
      try {
        if (!await s.isConnected) {
          tell(platformProblem(tr, 'Suunto', signIn: await s.expiredLately));
          return;
        }
        final r = await s.sync(days: 7);
        tell(suuntoProblem(tr, r));
      } catch (e) {
        failed('Suunto', e);
      }
    }

    Future<void> myWhoosh() async {
      final s = _ref.read(myWhooshServiceProvider);
      try {
        if (!await s.isConnected) return;
        final r = await s.sync(days: 7);
        if (network.unreachable.contains('MyWhoosh')) r.authError = false;
        state = state.copyWith(myWhooshAuthError: r.authError);
        tell(myWhooshProblem(tr, r));
      } catch (e) {
        failed('MyWhoosh', e);
      }
    }

    Future<void> coros() async {
      final s = _ref.read(corosServiceProvider);
      try {
        if (!await s.isConnected && !await s.healthConnected) return;
        final r = await s.sync(days: 7);
        if (network.unreachable.contains('COROS')) r.authError = false;
        tell(corosProblem(tr, r));
      } catch (e) {
        failed('COROS', e);
      }
    }

    Future<void> health() async {
      // Hidden on Android: there would only be a permission prompt that fails.
      if (!systemHealthAvailable) return;
      try {
        final hc = _ref.read(healthConnectServiceProvider);
        final permission = _ref.read(healthConnectPermissionProvider.notifier);
        // Once access counts as revoked, ask again only after the user
        // reconnected it; every read would otherwise wait for a timeout.
        if (await permission.isRevoked()) {
          log('[Sync] Apple Health disconnected — skipping');
          return;
        }
        var granted =
            _ref.read(healthConnectPermissionProvider).valueOrNull ?? false;
        if (!granted) {
          granted = await hc.requestPermissions();
          if (granted) await permission.markGranted();
        }
        if (!granted) return;
        // Check that Health answers at all before the long reads. If it does
        // not, the connection counts as lost: disconnect it, tell the user
        // once and skip Health until it is connected again.
        if (await hc.probeAccess() != HealthAccess.ok) {
          log('[Sync] Apple Health not responding — disconnecting it');
          await permission.markRevoked();
          _ref.read(healthAccessLostProvider.notifier).state = true;
          return;
        }
        // Lets Apple Health wake the app for a new workout from now on.
        unawaited(setHealthBackgroundDelivery(true));
        log('[Sync] Health Connect sync starting');
        await hc.sync(7, sleepPriority);
        log('[Sync] Health Connect sync done');
        await hc.writeBack(
          _ref.read(hiloWriteHealthProvider),
          _ref.read(renphoWriteHealthProvider),
        );
      } catch (e) {
        log('[Sync] Health Connect sync error: $e');
      }
    }

    Future<void> matrix() async {
      try {
        await _ref.read(gymTreadmillActionsProvider).sync();
      } catch (_) {
        // The connection sheet shows a sanitized error and offers sign-in.
        log('[Sync] Matrix xID sync did not complete');
      }
    }

    await Future.wait([
      // Online services only with a network; Apple Health is on the phone.
      if (plan.onlineServices) ...[
        polar(),
        suunto(),
        coros(),
        myWhoosh(),
        matrix(),
      ],
      if (plan.appleHealth) health(),
    ]);
    network.endBudget();
    state = state.copyWith(progress: 70);
    // A workout Apple Health delivered in the background comes again from its
    // own platform now; the platform's copy stays, the reminder follows it.
    try {
      final removed = await _ref.read(databaseProvider).deduplicateActivities();
      if (removed > 0) log('[Sync] merged $removed Apple Health copies');
    } catch (e) {
      log('[Sync] activity dedup error: $e');
    }

    if (plan.hiloBluetooth) {
      // Bluetooth: also without a network. A sync ending in `done` has its
      // blood pressure estimated by afterHiloSync (hilo_sync_provider.dart,
      // the flow is described there); any other end (another sync holds the
      // bracelet, another isolate's lock, an error) here, as the archive
      // may hold recordings not estimated yet.
      unawaited(
        hilo!.triggerSync().whenComplete(() async {
          if (hilo.state.status == HiloSyncStatus.done) return;
          log(
            '[Sync] bracelet sync ended ${hilo.state.status.name}: '
            'blood pressure from the archive',
          );
          await estimateBpAfterSync(_ref);
        }),
      );
    } else if (plan.aktiiaCloud) {
      await _syncAktiiaDirect();
    }

    try {
      await _service.recalculateEnergie(today);
    } catch (e) {
      log('[Sync] Energie recalc error: $e');
    }
    _bump(syncStatusListenerProvider);
    _bump(fullSyncListenerProvider);
    _ref.invalidate(heatTodayStateProvider);
    _ref.invalidate(heatHourlyWeatherProvider);
    _ref.invalidate(weatherRadarProvider);
    _ref.invalidate(heatForecastProvider);

    try {
      await _ref.read(hrZoneSyncProvider)();
      await _ref.read(zoneRecalculationProvider)();
      await _ref.read(hrZoneNoticeProvider)();
    } catch (e) {
      log('[Sync] HR zone sync error: $e');
    }
    try {
      await _ref.read(morningAdaptationProvider.notifier).runIfNeeded();
      await _ref.read(planProposalLifecycleProvider).morning();
    } catch (e) {
      log('[Sync] readiness adaptation error: $e');
    }
    await _scoreRecentWorkouts();
    // A session that came out clearly shorter: ask why, a few minutes on.
    unawaited(
      _ref.read(shortSessionReminderProvider).reconcile().catchError((
        Object e,
      ) {
        log('[ShortSession] $e');
        return 0;
      }),
    );
    // The plan below reads it.
    await _refreshTrainedFitness(_ref);
    await _reconcilePlan();
    try {
      await _autoGeneratePlanIfNeeded(_ref);
    } catch (e) {
      log('[Sync] auto-plan error: $e');
    }
    // Check the final plan after completion matching and regeneration.
    try {
      await _ref.read(chestStrapReminderProvider).scheduleIfPlannedForToday();
    } catch (e) {
      log('[Sync] chest-strap reminder error: $e');
    }
    // First run: download the training history in the background; the plan
    // is generated (or recalibrated) when it completes.
    try {
      if (plan.historyDownload &&
          !await _historyDownloaded() &&
          !await _importAttemptedToday()) {
        log('[Sync] no year of history yet — starting historic sync');
        unawaited(_ref.read(historicSyncProvider.notifier).start(force: true));
      }
    } catch (e) {
      log('[Sync] history check later: $e');
    }
    _finish(result, silent: network.silent);
  }

  /// Places workouts done on another day than planned, or in place of a
  /// later session, and brings the watch in line.
  Future<void> _reconcilePlan() async {
    try {
      final profile = _ref.read(userProfileProvider).valueOrNull;
      final changes = await _ref
          .read(planReconcilerProvider)
          .reconcile(maxPerDay: profile?.maxSessionsPerDay ?? 1);
      await _ref.read(applyPlanChangesProvider)(changes);
    } catch (e) {
      log('[Sync] plan reconcile error: $e');
    }
  }

  /// Scores the last week's completed workouts against planned sessions.
  Future<void> _scoreRecentWorkouts() async {
    // A gym-mode workout the watch recorded too becomes one session first,
    // so the imported copy is not scored as a second one.
    try {
      final merged = await _ref
          .read(strengthRepositoryProvider)
          .reconcileLiveSessions();
      if (merged > 0) log('[Sync] gym-mode workouts merged: $merged');
      final early = await _ref
          .read(strengthRepositoryProvider)
          .settleEarlySessions();
      if (early > 0) log('[Sync] strength done early, plan settled: $early');
    } catch (e) {
      log('[Sync] gym-mode merge error: $e');
    }
    try {
      final scorer = _ref.read(postWorkoutScorerProvider);
      final db = _ref.read(databaseProvider);
      // Once: undo completions that the earlier matching put on the wrong
      // day or sport, and score those workouts again.
      if (await _storage.read(key: _matchRepairKey) == null) {
        final reset = await scorer.repairMatches();
        await _storage.write(key: _matchRepairKey, value: '1');
        log('[Sync] session matching repaired: $reset sessions reset');
      }
      if (await _storage.read(key: _activityLinkKey) == null) {
        final linked = await scorer.linkExistingCompletions();
        await _storage.write(key: _activityLinkKey, value: '1');
        log('[Sync] completions linked to their activity: $linked');
      }
      if (await _storage.read(key: _raceDistanceRepairKey) == null) {
        final fixed = await _ref
            .read(raceGoalServiceProvider)
            .repairImplausibleDistances();
        await _storage.write(key: _raceDistanceRepairKey, value: '1');
        log('[Sync] race goal distances repaired: $fixed');
      }
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final from = today.subtract(const Duration(days: 7));
      final to = today.add(const Duration(days: 1));
      final activities = await db.activitiesWithoutSeries(
        from: from,
        before: to,
      );
      final scored = (await db.select(db.sessionActuals).get())
          .map((a) => a.sessionId)
          .toSet();
      for (final a in activities) {
        try {
          await scorer.scoreIfUnscored(a, alreadyScored: scored);
        } catch (e) {
          log('[Sync] scorer error for activity ${a.activityId}: $e');
        }
      }
      await scorer.closePastSessions();
    } catch (e) {
      log('[Sync] post-workout scorer error: $e');
    }
  }

  Future<void> _syncAktiiaDirect() async {
    try {
      log('[Sync] Aktiia direct fetch (no BLE upload)');
      final result = await _service
          .syncAktiiaDay(DateTime.now())
          .timeout(const Duration(seconds: 40));
      log('[Sync] Aktiia direct done — bp=${result.bp}');
      _handleAuthErrors(result);
      _bump(syncStatusListenerProvider);
    } catch (e) {
      log('[Sync] Aktiia direct fetch error: $e');
    }
  }

  /// Called by the Hilo service once a bracelet upload reached Aktiia.
  /// Returns true when new readings arrived.
  Future<bool> refreshAktiiaAfterBleUpload() async {
    if (_aktiiaRefreshing) {
      log('[Sync] Aktiia BLE refresh already in progress — skipping');
      return false;
    }
    if (!await hasInternet()) {
      log('[Sync] offline — skipping Aktiia refresh after BLE upload');
      return false;
    }
    _aktiiaRefreshing = true;
    try {
      log('[Sync] Aktiia refresh after BLE upload starting');
      final result = await _service.syncAktiiaDay(DateTime.now());
      if (result.hasErrors) {
        log('[Sync] Aktiia refresh errors — ${result.errors.join(', ')}');
        _handleAuthErrors(result);
      }
      log('[Sync] Aktiia refresh done — bp=${result.bp}');
      _bump(syncStatusListenerProvider);
      return result.bp > 0;
    } finally {
      _aktiiaRefreshing = false;
    }
  }

  /// Signs out where a service refused the login. Not for the [unreachable]
  /// ones: there a renewal may only have stayed without an answer.
  void _handleAuthErrors(
    SyncResult result, {
    Set<String> unreachable = const {},
  }) {
    final auth = _ref.read(authProvider.notifier);
    if (unreachable.contains('Garmin')) result.garminAuthError = false;
    if (unreachable.contains('Renpho')) result.renphoAuthError = false;
    if (result.garminAuthError) {
      log('[Sync] Garmin auth error detected — marking disconnected');
      auth.markGarminDisconnected();
    }
    if (result.aktiiaAuthError) {
      log('[Sync] Aktiia auth error detected — marking disconnected');
      auth.markAktiiaDisconnected();
    }
    if (result.renphoAuthError) {
      log('[Sync] Renpho auth error detected — marking disconnected');
      auth.markRenphoDisconnected();
    }
  }

  void _finish(SyncResult result, {Set<String> silent = const {}}) {
    if (!mounted) return;
    state = state.copyWith(status: SyncStatus.idle, progress: 100);
    unawaited(
      WidgetDataService(_ref.read(databaseProvider)).push().catchError((_) {}),
    );
    // Imported or corrected workouts can change which HRV readings belong to
    // them, also when no planned session matches. Never blocks the sync.
    unawaited(_ref.read(hrvReminderActionsProvider).reconcile());
    unawaited(
      _ref.read(nutritionReminderProvider).reconcile().catchError((Object e) {
        log('[Nutrition] reminder reconciliation: $e');
      }),
    );
    // Heart rate and blood pressure older than two days keep one value per
    // 15 minutes. Never blocks the sync.
    unawaited(
      VitalsRetentionService(_ref.read(databaseProvider))
          .run()
          .catchError((Object e) {
            log('[Retention] $e');
            return (bpRemoved: 0, hrRemoved: 0);
          }),
    );
    // The week's training is in: last week's review, if a new week began.
    unawaited(_ref.read(weeklyReviewSchedulerProvider).runIfDue());
    // A workout that arrived with the sync takes tonight's reminder back.
    unawaited(
      _ref.read(missedWorkoutReminderProvider).reconcile().catchError((
        Object e,
      ) {
        log('[MissedWorkout] reminder reconciliation: $e');
      }),
    );
    // Something to ask about: told a few minutes later when the app is
    // already in the background.
    unawaited(_ref.read(planProposalLifecycleProvider).afterSync());
    // What came in goes on to the athlete's coaches (summaries).
    unawaited(_ref.read(messagesProvider.notifier).relay(data: true));
    // Imported exercise sets may have arrived with the activities.
    invalidateStrength(_ref.invalidate);
    // Check the actual briefing context after every sync. Import counts are too
    // coarse: a sync can import irrelevant rows or change inputs without those
    // counters, while identical context should never trigger a new AI request.
    unawaited(_prewarmBriefingAfterSync());
    // The paired computers get what this sync brought in.
    unawaited(_ref.read(nearbySyncProvider.notifier).syncAfterOtherSyncs());
    // Each problem once, in words: Garmin's calls all fail together.
    final lines = syncErrorLines(tr, result.errors, silent: silent);
    final failed = lines.isNotEmpty;
    state = state.copyWith(
      status: failed ? SyncStatus.error : SyncStatus.done,
      lastSync: DateTime.now(),
      progress: 100,
      errorMessage: failed ? lines.join('\n') : null,
      clearError: !failed,
      garminAuthError: result.garminAuthError,
      aktiiaAuthError: result.aktiiaAuthError,
      renphoAuthError: result.renphoAuthError,
    );
  }

  Future<void> _prewarmBriefingAfterSync() async {
    await waitForSyncToSettle(_ref, stillWanted: () => mounted);
    if (mounted) await _prewarmBriefing();
    // FjeliaPro: a message when stress or energy changed during the day.
    if (mounted) await _ref.read(coachDayMessageRunnerProvider).run();
  }

  /// Builds a local briefing or a cloud briefing previously consented to.
  Future<void> _prewarmBriefing() async {
    final settings = _ref.read(aiCoachSettingsProvider).valueOrNull;
    if (settings == null || !settings.readyForBriefing) return;
    final cloudConsent = await BriefingConsent.given(settings);
    if (!settings.onDeviceAvailable && !cloudConsent) return;
    final hour = DateTime.now().hour;
    final period = hour < 11
        ? AiBriefingPeriod.morning
        : hour < 14
        ? AiBriefingPeriod.lunch
        : hour < 18
        ? AiBriefingPeriod.afternoon
        : AiBriefingPeriod.evening;
    final today = DateTime.now();
    final monitor = _ref
        .read(
          trainingMonitorProvider(DateTime(today.year, today.month, today.day)),
        )
        .valueOrNull;
    final weather = AiContextToonBuilder.buildWeatherSummary(
      _ref.read(heatHourlyWeatherProvider).valueOrNull,
    );
    final profile = _ref.read(userProfileProvider).valueOrNull;
    await _ref
        .read(aiBriefingProvider(period).notifier)
        .load(
          settings,
          monitor: monitor == null
              ? null
              : AiContextTrainingMonitor(
                  ctl: monitor.ctl,
                  atl: monitor.atl,
                  tsb: monitor.tsb,
                  dailyLoad: monitor.dayLoad,
                  optMin: monitor.optimalLow,
                  optMax: monitor.optimalHigh,
                  curWeekH: monitor.weekHours,
                  prevWeekH: monitor.previousWeekHours,
                  curWeekKm: monitor.weekKm,
                  prevWeekKm: monitor.previousWeekKm,
                  vo2maxRun: monitor.vo2max,
                  vo2maxCycle: monitor.vo2maxCycling,
                ),
          raceGoals: profile?.raceGoals ?? '',
          weatherSummary: weather,
          checkDataChanges: true,
          cloudConsent: cloudConsent,
        );
    log('[Sync] AI briefing pre-warm triggered (${period.name})');
  }
}

// ---------------------------------------------------------------------------
// Historic backfill
// ---------------------------------------------------------------------------

/// A finished step of the import, and whether it went well.
typedef HistoryStep = ({String text, bool ok});

class HistoricSyncState {
  const HistoricSyncState({
    this.running = false,
    this.progress,
    this.total,
    this.phase,
    this.completed = const [],
    this.done = false,
    this.failed = false,
  });

  final bool running;
  final int? progress;
  final int? total;

  /// What is being downloaded or computed right now.
  final String? phase;

  /// Finished steps, shown as a checklist.
  final List<HistoryStep> completed;

  /// The run finished; the summary stays visible until dismissed.
  final bool done;
  final bool failed;

  HistoricSyncState copyWith({
    int? progress,
    int? total,
    String? phase,
    List<HistoryStep>? completed,
  }) => HistoricSyncState(
    running: running,
    progress: progress ?? this.progress,
    total: total ?? this.total,
    phase: phase ?? this.phase,
    completed: completed ?? this.completed,
  );
}

/// Once a day (or on demand): backfill [days] of history from every source,
/// then seed thresholds, templates and an auto-generated plan.
class HistoricSyncNotifier extends StateNotifier<HistoricSyncState> {
  HistoricSyncNotifier(this._ref, this._service)
    : super(const HistoricSyncState()) {
    _restoreLastSyncDay();
  }

  final Ref _ref;
  final SyncService _service;
  DateTime? _lastSyncDay;
  bool _cancelled = false;
  bool _garminRanThisSession = false;

  static const _lastKey = 'historic_sync_last_date_v1';
  static const _yearKey = 'historic_sync_year_done_v1';
  static const _attemptKey = 'historic_sync_attempt_day_v1';
  static const _hcBackfillKey = 'hc_backfill_done_v1';

  Future<void> _restoreLastSyncDay() async {
    final raw = await _storage.read(key: _lastKey);
    final ms = raw == null ? null : int.tryParse(raw);
    if (ms == null) return;
    final d = DateTime.fromMillisecondsSinceEpoch(ms);
    _lastSyncDay = DateTime(d.year, d.month, d.day);
  }

  void cancel() {
    log('[HistoricSync] cancelled by user');
    _cancelled = true;
    state = const HistoricSyncState();
  }

  /// Hides the finished summary.
  void dismiss() {
    if (!state.running) state = const HistoricSyncState();
  }

  void _phase(String phase, {int? progress, int? total}) {
    if (!mounted || _cancelled) return;
    state = HistoricSyncState(
      running: true,
      phase: phase,
      progress: progress,
      total: total,
      completed: state.completed,
    );
  }

  void _completed(String text, {bool ok = true}) {
    if (!mounted || _cancelled) return;
    state = state.copyWith(
      completed: [...state.completed, (text: text, ok: ok)],
    );
  }

  /// Downloads history: a year of activities by default (365), with
  /// details and wellness for the last 90 days.
  Future<void> start({int days = 365, bool force = false}) async {
    if (state.running) return;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (!force && _lastSyncDay == today) {
      final hrv = await _ref.read(databaseProvider).getHrvRange(30);
      if (hrv.isNotEmpty) {
        log('[HistoricSync] already ran today — skipped');
        return;
      }
      log('[HistoricSync] DB appears empty after reinstall — forcing re-run');
    } else if (force) {
      log('[HistoricSync] manual force — bypassing date guard');
    }
    if (!await hasInternet()) {
      log('[HistoricSync] offline — skipped');
      return;
    }

    final auth = _ref.read(authProvider);
    _cancelled = false;
    state = HistoricSyncState(running: true, phase: tr.histConnecting);
    log(
      '[HistoricSync] starting — aktiia=${auth.aktiiaConnected} '
      'garmin=${auth.garminConnected} days=$days',
    );

    try {
      void progress(int done, int total) => _phase(
        '${tr.histLoading('Garmin')} $done/$total',
        progress: done,
        total: total,
      );

      bool isCancelled() => _cancelled;

      final futures = <Future<SyncResult>>[];
      if (auth.aktiiaConnected) {
        futures.add(
          _service.syncAktiiaHistoric(
            math.min(days, 90),
            onProgress: auth.garminConnected
                ? null
                : (d, t) => _phase(
                    '${tr.histLoading('Aktiia')} $d/$t',
                    progress: d,
                    total: t,
                  ),
            isCancelled: isCancelled,
          ),
        );
      }
      if (auth.garminConnected) {
        _garminRanThisSession = true;
        futures.add(
          _service.syncGarminHistoric(
            days,
            onProgress: progress,
            onStatus: (_) => _phase(tr.histLoading('Garmin')),
            isCancelled: isCancelled,
          ),
        );
      }
      final results = await Future.wait(futures);
      final garmin = results.fold<int>(0, (s, r) => s + r.garmin);
      final bp = results.fold<int>(0, (s, r) => s + r.bp);
      final activities = results.fold<int>(0, (s, r) => s + r.activities);
      if (auth.garminConnected) {
        _completed('${tr.histDone('Garmin')} ($activities)');
      }
      if (auth.aktiiaConnected) {
        _completed('${tr.histDone('Aktiia')} ($bp)');
      }

      _phase(tr.histLoading('Apple Health'));
      final sleepPriority = await priorityForGroup(SourceGroup.sleep);
      await _syncHealth(sleepPriority);

      Future<void> integration(
        String name,
        Future<bool> connected,
        // Returns what went wrong, null when all is well.
        Future<String?> Function() run,
      ) async {
        if (!await connected) return;
        log('[HistoricSync] $name ${days}d sync');
        _phase(tr.histLoading(name));
        try {
          final problem = await run();
          _completed(problem ?? tr.histDone(name), ok: problem == null);
        } catch (e) {
          log('[HistoricSync] $name error: $e');
          _completed(tr.syncPlatformFailed(name), ok: false);
        }
      }

      final polar = _ref.read(polarServiceProvider);
      final suunto = _ref.read(suuntoServiceProvider);
      final coros = _ref.read(corosServiceProvider);
      final myWhoosh = _ref.read(myWhooshServiceProvider);
      await Future.wait([
        integration('Polar', polar.isConnected, () async {
          final problem = polarProblem(tr, await polar.sync(days: days));
          // AccessLink only reaches back 30 days; an optional Flow login reads
          // the older sessions during this one-time history import.
          if (!await polar.hasFlowLogin) return problem;
          _phase(tr.histOlder('Polar Flow'));
          try {
            final n = await polar.importFlowHistory(
              days: days,
              onProgress: (_) => _phase(tr.histOlder('Polar Flow')),
            );
            _completed('${tr.histDone('Polar Flow')} ($n)');
          } catch (e) {
            log('[HistoricSync] Polar Flow error: $e');
            _completed(tr.syncPlatformFailed('Polar Flow'), ok: false);
          }
          return problem;
        }),
        integration(
          'Suunto',
          suunto.isConnected,
          () async => suuntoProblem(tr, await suunto.sync(days: days)),
        ),
        integration(
          'COROS',
          coros.isConnected,
          () async => corosProblem(tr, await coros.sync(days: days)),
        ),
        integration(
          'MyWhoosh',
          myWhoosh.isConnected,
          () async => myWhooshProblem(tr, await myWhoosh.sync(days: days)),
        ),
      ]);
      log('[HistoricSync] done — garmin=$garmin bp=$bp');

      _lastSyncDay = today;
      await _storage.write(
        key: _lastKey,
        value: today.millisecondsSinceEpoch.toString(),
      );
      await Future<void>.delayed(Duration.zero);

      _phase(tr.histZones);
      try {
        await _ref.read(hrZoneSyncProvider)();
        await _ref.read(zoneRecalculationProvider)();
      } catch (e) {
        log('[HistoricSync] HR zone sync error: $e');
      }
      try {
        await _ref
            .read(athleteThresholdsServiceProvider)
            .seedFromExistingData();
        // The zone history keeps the thresholds' copy of the zones.
        await HrZoneHistory(_ref.read(databaseProvider)).mirror();
      } catch (e) {
        log('[HistoricSync] threshold seed error: $e');
      }
      try {
        await _ref.read(workoutTemplateLibraryProvider).seedIfEmpty();
      } catch (e) {
        log('[HistoricSync] template seed error: $e');
      }
      _phase(tr.histPlan);
      await _refreshTrainedFitness(_ref);
      try {
        await _autoGeneratePlanIfNeeded(_ref, afterHistory: true);
      } catch (e) {
        log('[HistoricSync] auto-plan error: $e');
      }
      if (days >= 365) await _storage.write(key: _yearKey, value: '1');

      _ref.read(syncStatusListenerProvider.notifier).update((v) => v + 1);
      _ref.read(fullSyncListenerProvider.notifier).update((v) => v + 1);
      _ref.invalidate(heatTodayStateProvider);
      _ref.invalidate(heatForecastProvider);
    } catch (e) {
      log('[HistoricSync] ERROR — $e');
      if (mounted) {
        state = HistoricSyncState(
          done: true,
          failed: true,
          phase: tr.histStopped,
          completed: state.completed,
        );
      }
      rethrow;
    }
    if (mounted && !_cancelled) {
      state = HistoricSyncState(done: true, completed: state.completed);
    }
  }

  /// 60-day Health backfill once, then 14-day top-ups. Deferred while a
  /// Garmin backfill ran this session to keep the first launch responsive.
  Future<void> _syncHealth(List<String> sleepPriority) async {
    if (!systemHealthAvailable) return;
    try {
      final hc = _ref.read(healthConnectServiceProvider);
      var granted =
          _ref.read(healthConnectPermissionProvider).valueOrNull ?? false;
      if (!granted) {
        granted = await hc.requestPermissions();
        if (granted) {
          await _ref
              .read(healthConnectPermissionProvider.notifier)
              .markGranted();
        }
      }
      if (!granted) {
        await _storage.delete(key: _hcBackfillKey);
        return;
      }
      final backfillDone = await _storage.read(key: _hcBackfillKey) != null;
      if (!backfillDone && _garminRanThisSession) {
        log(
          '[HistoricSync] Health Connect 60d backfill deferred '
          '(Garmin ran this session)',
        );
      }
      final backfill = !backfillDone && !_garminRanThisSession;
      final days = backfill ? 60 : 14;
      log('[HistoricSync] Health Connect ${days}d sync (backfill=$backfill)');
      await hc.sync(days, sleepPriority);
      if (backfill) await _storage.write(key: _hcBackfillKey, value: '1');
      await hc.writeBack(
        _ref.read(hiloWriteHealthProvider),
        _ref.read(renphoWriteHealthProvider),
      );
    } catch (e) {
      log('[HistoricSync] Health Connect error: $e');
    }
  }
}

/// Whether any account or Apple Health is connected, i.e. there is (or soon
/// will be) real training history for the plan to learn from.
final hasHistorySourceProvider = Provider<bool>((ref) {
  bool on(AsyncValue<bool> v) => v.valueOrNull ?? false;
  return ref.watch(authProvider).garminConnected ||
      ref.watch(matrixXidSessionProvider).valueOrNull != null ||
      on(ref.watch(corosConnectedProvider)) ||
      on(ref.watch(suuntoConnectedProvider)) ||
      on(ref.watch(myWhooshConnectedProvider)) ||
      on(ref.watch(polarConnectedProvider)) ||
      on(ref.watch(healthConnectPermissionProvider));
});
