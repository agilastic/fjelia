/// Stub of the optional service package (no Aktiia / Hilo / Free AI access).
library;

import 'dart:async';

import 'package:fjelia_service_api/fjelia_service_api.dart';
import 'package:flutter/foundation.dart' show ValueNotifier;

/// Whether this build contains the real service implementation.
const hasServicePackage = false;

/// Public builds contain no shared Free AI credential.
/// Official builds obtain their build-time value from the private package.
const freeAiApiKey = '';

/// Garmin activity notifications need the private package: always
/// unsupported here. Same API as the real package.
typedef GarminPushState = ({String reason, int? code, DateTime? lastEventAt});

final garminPushState = ValueNotifier<GarminPushState>((
  reason: 'unsupported',
  code: null,
  lastEventAt: null,
));

/// Unused in public builds.
Future<void> Function()? garminPushProRefresh;

AktiiaClient createAktiiaClient({
  void Function(String ownerKey, List<Map<String, dynamic>> results)?
  onMeasurements,
}) => _UnavailableAktiiaClient();

HiloBleService createHiloBleService({
  Future<bool> Function()? onUploadComplete,
  void Function(Map<String, dynamic>)? onCaptureEvent,
  Future<int> Function(String sessionId, String transfer)? archivedFrames,
}) => _UnavailableHiloBleService();

SuuntoRequestSigner createSuuntoSigner() => _UnavailableSuuntoSigner();

/// Public builds never read ECGs medically.
EcgClinicalRules createEcgClinicalRules() => const _NoEcgClinicalRules();

class _NoEcgClinicalRules implements EcgClinicalRules {
  const _NoEcgClinicalRules();

  @override
  bool get isAvailable => false;

  @override
  String get rules => '';

  @override
  String get shortRules => '';

  @override
  EcgClinicalReading? read(EcgSignal signal) => null;
}

/// Public builds never write FjeliaPro analyses.
ProAnalysisPrompts createProAnalysisPrompts() => const _NoProAnalysisPrompts();

class _NoProAnalysisPrompts implements ProAnalysisPrompts {
  const _NoProAnalysisPrompts();

  @override
  bool get isAvailable => false;

  @override
  String instructions(ProAnalysisKind kind) => '';

  @override
  String get morningRevision => '';

  @override
  String get dayMessage => '';
}

/// Public builds have no FjeliaPro live tracking.
LiveTracking createLiveTracking() => const _NoLiveTracking();

class _NoLiveTracking implements LiveTracking {
  const _NoLiveTracking();

  @override
  bool get isAvailable => false;

  @override
  LiveSchedule schedule({
    required String sport,
    List<(double, double)> route = const [],
  }) => throw UnsupportedError('Live tracking needs FjeliaPro');

  @override
  LiveBatch batch(
    List<Map<String, num>> route, {
    int? after,
    List<PrivacyZone> zones = const [],
    List<num?>? lastSent,
    int max = 5000,
  }) => const LiveBatch([], null);

  @override
  LiveTrackingClient client(LiveHttp http, {Uri? base}) =>
      throw UnsupportedError('Live tracking needs FjeliaPro');
}

/// Public builds have no FjeliaPro heart-rate zone trends.
HrZoneTrends createHrZoneTrends() => const _NoHrZoneTrends();

class _NoHrZoneTrends implements HrZoneTrends {
  const _NoHrZoneTrends();

  @override
  bool get isAvailable => false;

  @override
  List<HrZonePeriod> periods(
    List<HrZoneWorkout> workouts, {
    required DateTime from,
    required DateTime to,
    required HrZoneGrouping grouping,
    String? sport,
    bool mondayFirst = true,
  }) => const [];

  @override
  HrZoneComparison compare28(
    List<HrZoneWorkout> workouts, {
    required DateTime today,
    String? sport,
  }) => HrZoneComparison(
    previousStart: today,
    recentStart: today,
    end: today,
    previous: HrZoneTotals.empty,
    recent: HrZoneTotals.empty,
    observations: const [HrZoneObservation.insufficientData],
  );

  @override
  HrZonePlanComparison planVsActual(
    List<PlannedZoneSession> planned,
    List<HrZoneWorkout> workouts, {
    required DateTime from,
    required DateTime to,
    String? sport,
  }) => const HrZonePlanComparison(
    planned: [0, 0, 0, 0, 0],
    actual: HrZoneTotals.empty,
    sessions: 0,
    comparableSessions: 0,
    missedSessions: 0,
    gaps: {},
    deviations: [],
  );

  @override
  List<String> coachContext(
    List<HrZoneWorkout> workouts,
    List<PlannedZoneSession> planned, {
    required DateTime today,
  }) => const [];
}

/// Public builds are always the free edition and never offer FjeliaPro.
FjeliaEdition createFjeliaEdition() => const _FreeEdition();

class _FreeEdition implements FjeliaEdition {
  const _FreeEdition();

  @override
  bool get proOffered => false;

  @override
  bool get isPro => false;
}

const _message = 'Aktiia / Hilo is not available in this build.';

class _UnavailableSuuntoSigner implements SuuntoRequestSigner {
  @override
  bool get isAvailable => false;

  @override
  String totp(String salt) =>
      throw StateError('Suunto is not available in this build.');
}

class _UnavailableAktiiaClient implements AktiiaClient {
  @override
  Future<bool> get isLoggedIn async => false;

  @override
  Future<void> login(String email, String password) =>
      Future.error(AktiiaApiException(_message));

  @override
  Future<void> logout() async {}

  @override
  Future<List<BloodPressureMeasurement>> getMeasurements(
    DateTime from,
    DateTime to, {
    int page = 0,
  }) async => const [];

  @override
  Future<DailyBpSummary> getDailyBp(DateTime date) =>
      Future.error(AktiiaApiException(_message));
}

class _UnavailableHiloBleService implements HiloBleService {
  final _controller = StreamController<HiloSyncState>.broadcast();

  @override
  HiloSyncState get state => const HiloSyncState();

  @override
  Stream<HiloSyncState> get stateStream => _controller.stream;

  @override
  Future<String?> getPairedMac() async => null;

  @override
  Future<String?> getPairedName() async => null;

  @override
  Future<String?> getCuffMac() async => null;

  @override
  Future<String?> getCuffName() async => null;

  @override
  Future<void> pairDevice(String mac, String name) async {}

  @override
  Future<void> pairCuff(String mac, String name) async {}

  @override
  Future<void> unpairDevice() async {}

  @override
  Future<void> unpairCuff() async {}

  @override
  Future<List<HiloFoundDevice>> scanForDevices() async => const [];

  @override
  Future<void> triggerSync() async {}

  @override
  Future<({int diastolic, int heartRate, int systolic})>
  triggerCuffMeasurement() => Future.error(StateError(_message));

  @override
  void dispose() => unawaited(_controller.close());
}
