import '../theme/fjelia_style.dart';

import 'dart:async';

import 'package:fjelia_core/utils/target_time.dart'
    show formatPace, formatTargetTime;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../db/database.dart' show TrainingSession;
import '../l10n/error_text.dart';
import '../l10n/formats.dart';
import '../l10n/l10n_ext.dart';
import 'heart_rate_picker.dart';
import '../screens/settings/fjelia_pro_sheet.dart';

import 'package:fjelia_core/models/gym_workout.dart';
import 'package:fjelia_core/services/activity_splits.dart';

import '../providers/ecg_provider.dart';
import '../providers/belt_speed_provider.dart';
import '../providers/fjelia_edition_provider.dart';
import '../providers/indoor_recording_provider.dart';
import '../providers/live_tracking_provider.dart';
import '../providers/polar_h10_provider.dart';
import '../providers/spoken_splits.dart';
import '../screens/strain/activity_detail_sheet.dart';
import '../screens/strength/planned_strength_start.dart';
import '../screens/strain/activity_share_menu.dart' show shareActivity;
import '../services/record_setup_store.dart';
import '../theme/activity_colors.dart';

import 'package:fjelia_core/utils/decimal.dart';

import 'app_widgets.dart';
import 'ecg_sheet.dart';
import 'activity_blood_pressure_card.dart';
import 'activity_splits_card.dart';
import 'indoor_recording_widgets.dart';
import 'live_publish.dart';
import 'planned_session_start.dart';
import 'rowing_recording_dashboard.dart';

/// The sports, outdoor first. Indoor sports record a Bluetooth (FTMS)
/// machine; a treadmill run also works without one.
const _sports = [
  'running',
  'walking',
  'cycling',
  'treadmill_running',
  'indoor_cycling',
  'rowing',
  'nordic_skiing',
  'elliptical',
  'stair_climbing',
];
const _machines = {
  'treadmill_running': {FtmsMachine.treadmill},
  'indoor_cycling': {FtmsMachine.bike},
  'rowing': {FtmsMachine.rower},
  // A Concept2 SkiErg reports through its PM5 like a rower.
  'nordic_skiing': {FtmsMachine.rower},
  'elliptical': {FtmsMachine.crossTrainer},
  'stair_climbing': {FtmsMachine.stairClimber, FtmsMachine.stepClimber},
};

/// The paused band, as bright as a traffic sign.
const _pausedColor = Color(0xFFFFC53D);

IconData _sportIcon(String sport) => switch (sport) {
  'walking' => Icons.directions_walk_rounded,
  'cycling' => Icons.directions_bike_rounded,
  'treadmill_running' => Icons.run_circle_outlined,
  'indoor_cycling' => Icons.pedal_bike_rounded,
  'rowing' => Icons.rowing_rounded,
  'nordic_skiing' => Icons.downhill_skiing_rounded,
  'elliptical' => Icons.fitness_center_rounded,
  'stair_climbing' => Icons.stairs_rounded,
  _ => Icons.directions_run_rounded,
};

/// The sport a planned session is recorded as: indoors on its machine,
/// outdoors with the phone.
String _sessionSport(TrainingSession s) => switch (activityKind(s.sport)) {
  ActivityKind.running when !s.indoor => 'running',
  ActivityKind.walking when !s.indoor => 'walking',
  ActivityKind.cycling when !s.indoor => 'cycling',
  ActivityKind.cycling => 'indoor_cycling',
  ActivityKind.rowing => 'rowing',
  _ when RegExp('nordic|ski', caseSensitive: false).hasMatch(s.sport) =>
    'nordic_skiing',
  _ => 'treadmill_running',
};

/// 00:00:18, like a stopwatch.
String _clock(int ms) {
  final s = ms ~/ 1000;
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(s ~/ 3600)}:${two(s ~/ 60 % 60)}:${two(s % 60)}';
}

/// One place to record any activity: outdoors with the phone, on a Bluetooth
/// machine, or a planned indoor session with its intervals. ECG, heart rate
/// and blood pressure work with all of them.
class ManualActivitySheet extends ConsumerStatefulWidget {
  const ManualActivitySheet({super.key, this.session, this.asPage = false});
  final TrainingSession? session;
  final bool asPage;
  @override
  ConsumerState<ManualActivitySheet> createState() => _ManualActivityState();
}

class _ManualActivityState extends ConsumerState<ManualActivitySheet> {
  TrainingDevice? chosen;
  TrainingDevice? chosenHr;

  /// The planned session recorded, given or chosen here.
  late TrainingSession? session = widget.session;
  late String type = widget.session == null
      ? 'running'
      : _sessionSport(widget.session!);
  bool busy = false, showMap = false, withBp = true, autoPause = false;
  bool spoken = false;

  /// A new lap after this distance; null: only by hand.
  int? autoLapKm;

  /// A rower and a SkiErg count in 500 m, not in kilometres.
  bool get byKilometre => type != 'rowing' && type != 'nordic_skiing';
  int? get autoLapMeters =>
      byKilometre && autoLapKm != null ? autoLapKm! * 1000 : null;

  /// ECG and heart rate as switched here; null: as the sport was last
  /// recorded, and only with a device for it. Without an H10 the ECG used to
  /// be on and the start blocked (24 Dec 2026).
  bool? ecgChoice, hrChoice;
  RecordSetups setups = (sport: null, bySport: const {});

  TrainingDevice? get h10 {
    final paired = ref.read(polarH10PairedProvider).valueOrNull;
    return chosen ??
        (paired == null
            ? null
            : TrainingDevice(id: paired.id, name: paired.name));
  }

  TrainingDevice? get hrDevice =>
      chosenHr ?? ref.read(indoorHeartRatePairedProvider).valueOrNull ?? h10;

  bool get withEcg =>
      ecgChoice ?? ((setups.bySport[type]?.ecg ?? true) && h10 != null);

  /// The ECG brings the heart rate along.
  bool get withHr =>
      withEcg ||
      (hrChoice ?? ((setups.bySport[type]?.hr ?? true) && hrDevice != null));

  /// A treadmill run's speed from the iPhone camera, and a run's live
  /// figure in km/h instead of pace (a tap on it switches).
  bool withCamera = false, showKmh = false;
  late bool withGps = !_machines.containsKey(type);
  late final IndoorRecorder recorder;
  @override
  void initState() {
    super.initState();
    recorder = ref.read(indoorRecorderProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_restore()));
  }

  /// The last recording's sport and setup; a planned session has its sport.
  Future<void> _restore() async {
    final last = await loadRecordSetups();
    if (!mounted) return;
    setState(() {
      setups = last;
      final sport = last.sport;
      if (session == null && _sports.contains(sport)) type = sport!;
      _useSetup();
    });
    // "Publish by default" switches live tracking on for an outdoor start.
    if (withGps &&
        ref.read(fjeliaEditionProvider).isPro &&
        liveTracking.isAvailable &&
        !ref.read(indoorRecorderProvider).active) {
      unawaited(publishByDefault(ref, label(context, type), sport: type));
    }
  }

  /// The sport as it was last recorded; one never recorded keeps what is
  /// switched now.
  void _useSetup() {
    final last = setups.bySport[type];
    withGps = !_machines.containsKey(type) && (last?.gps ?? true);
    // With the phone in a pocket its steps are only heard.
    if (_outdoorPlan) spoken = true;
    if (last == null) return;
    withBp = last.bp;
    autoPause = last.autoPause;
    autoLapKm = last.autoLapKm;
    spoken = last.spoken || _outdoorPlan;
    ecgChoice = hrChoice = null;
  }

  bool get _outdoorPlan => session != null && !_machines.containsKey(type);

  /// Records [planned], or with null without a plan.
  void choosePlan(TrainingSession? planned) => setState(() {
    session = planned;
    if (planned == null) {
      spoken = setups.bySport[type]?.spoken ?? false;
    } else {
      type = _sessionSport(planned);
      _useSetup();
    }
  });

  Future<void> chooseLap() async {
    final km = await showDialog<int>(
      context: context,
      builder: (d) => SimpleDialog(
        title: Text(d.l10n.recAutoLap),
        children: [
          for (final km in const [1, 2, 5, 10])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(d, km),
              child: Text(
                '$km km',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: km == autoLapKm
                      ? FontWeight.w800
                      : FontWeight.w400,
                ),
              ),
            ),
        ],
      ),
    );
    if (km != null && mounted) setState(() => autoLapKm = km);
  }

  /// Kept once a recording runs, so the next one starts the same way.
  void _remember() {
    final last = setups.bySport[type];
    setups = (
      sport: session == null ? type : setups.sport,
      bySport: {
        ...setups.bySport,
        type: RecordSetup(
          gps: withGps,
          ecg: ecgChoice ?? last?.ecg,
          hr: hrChoice ?? last?.hr,
          bp: withBp,
          autoPause: autoPause,
          autoLapKm: autoLapKm,
          // On by itself for a plan: no choice for the next run.
          spoken: session == null ? spoken : last?.spoken ?? false,
        ),
      },
    );
    unawaited(saveRecordSetups(setups));
  }

  /// Opens the activity just saved ([share]: its share menu). Deleted from
  /// its details meanwhile, there is nothing left to show.
  Future<void> _openSaved(String id, {bool share = false}) => run(() async {
    final activity = await ref.read(indoorActionsProvider).savedActivity(id);
    if (!mounted) return;
    if (activity == null) return recorder.newRecording();
    if (share) {
      await shareActivity(context, ref, activity);
    } else {
      await showAppSheet(context, ActivityDetailSheet(activity: activity));
    }
  });

  @override
  void dispose() {
    recorder.disconnectIdle();
    super.dispose();
  }

  Future<void> run(Future<void> Function() action) async {
    if (busy) return;
    setState(() => busy = true);
    await runUiAction(context, action);
    if (mounted) setState(() => busy = false);
  }

  String label(BuildContext context, String sport) => switch (sport) {
    'walking' => context.l10n.walking,
    'cycling' => context.l10n.cycling,
    'treadmill_running' => context.l10n.manualTreadmill,
    'indoor_cycling' => context.l10n.sportIndoorCycling,
    'rowing' => context.l10n.rowing,
    'nordic_skiing' => context.l10n.sportSkiErg,
    'elliptical' => context.l10n.sportElliptical,
    'stair_climbing' => context.l10n.sportStairClimber,
    _ => context.l10n.running,
  };

  Future<void> chooseH10() => run(() async {
    final devices = await ref.read(ecgActionsProvider).scan();
    if (!mounted) return;
    final device = await chooseTrainingDevice(
      context,
      devices,
      title: context.l10n.manualChooseH10,
      empty: context.l10n.noDevicesFoundTapTo,
    );
    if (device == null || !mounted) return;
    setState(() {
      chosen = device;
      ecgChoice = true;
    });
    await ref.read(ecgActionsProvider).remember(device);
  });

  /// Connects [device] for the chosen sport, or scans when it is null. A
  /// machine of another kind is let go again.
  Future<void> connectMachine([TrainingDevice? device]) => run(() async {
    if (device == null) {
      final found = await ref.read(indoorActionsProvider).scanEquipment();
      if (!mounted) return;
      device = await chooseTrainingDevice(
        context,
        found,
        title: type == 'treadmill_running'
            ? context.l10n.manualTreadmillConnect
            : context.l10n.indoorChooseEquipment,
        empty: context.l10n.indoorNoEquipment,
      );
      if (device == null) return;
    }
    final wanted = _machines[type]!;
    await recorder.connect(device!, preferred: wanted.first);
    final connected = ref.read(indoorRecorderProvider);
    if (connected.connected && !wanted.contains(connected.machine)) {
      await recorder.disconnectIdle();
      throw StateError(tr.manualWrongMachine);
    }
  });

  /// The heart-rate wearables (H10, Btwop strap, any sensor), each with its
  /// live pulse while choosing. Another device than the ECG's H10 switches
  /// the ECG off: it needs the H10.
  /// Not a running action: the choice is open, nothing spins behind it.
  Future<void> chooseHeartRate() async {
    if (busy) return;
    final device = await chooseHeartRateDevice(
      context,
      scan: ref.read(indoorActionsProvider).scanHeartRate,
      sensor: ref.read(indoorHeartRateFactoryProvider),
      selected: chosenHr,
      note: withEcg ? context.l10n.hrPickerEcgNote : null,
    );
    if (device == null || !mounted) return;
    setState(() {
      chosenHr = device;
      if (withEcg && !device.name.contains('H10')) ecgChoice = false;
      hrChoice = true;
    });
  }

  Future<void> chooseSport() async {
    final state = ref.read(indoorRecorderProvider);
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final sport in _sports)
                ChoiceChip(
                  label: Text(label(context, sport)),
                  selected: sport == type,
                  showCheckmark: false,
                  onSelected: (_) => Navigator.pop(sheet, sport),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked == null || !mounted) return;
    if (state.connected &&
        !(_machines[picked]?.contains(state.machine) ?? false)) {
      unawaited(recorder.disconnectIdle());
    }
    setState(() {
      type = picked;
      _useSetup();
    });
  }

  /// Finish: a manual activity without GPS asks for its distance first.
  Future<void> finish(IndoorCapture capture) => run(() async {
    await recorder.pause();
    if (capture.isManual && !capture.gpsEnabled) {
      if (!mounted) return;
      final meters = await _askDistance(context, capture.totals['d']);
      if (meters == null) return;
      recorder.manualDistance(meters.isNaN ? null : meters);
    }
    await recorder.finish();
  });

  Future<void> discard() => run(() async {
    final l = context.l10n;
    final sure = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        content: Text(l.manualDiscardNote),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l.recDiscard),
          ),
        ],
      ),
    );
    if (sure == true) await recorder.discard();
  });

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(indoorRecorderProvider);
    final capture = state.capture;
    final saved = capture != null && state.phase == IndoorPhase.saved;
    final live = capture != null && state.active;
    final waiting =
        busy ||
        state.phase == IndoorPhase.starting ||
        state.phase == IndoorPhase.connecting ||
        state.phase == IndoorPhase.saving;
    return SheetPage(
      asPage: widget.asPage,
      title: live || saved ? capture.name : context.l10n.manualRecordTitle,
      child: saved
          ? _savedView(context, state, capture)
          : live
          ? _liveView(context, state, capture, waiting)
          : _setupView(context, state, waiting),
    );
  }

  // ── Before the start ──────────────────────────────────────────────────

  Widget _setupView(
    BuildContext context,
    IndoorRecorderState state,
    bool waiting,
  ) {
    final l = context.l10n;
    final session = this.session;
    // Read by [h10] and [hrDevice].
    ref.watch(polarH10PairedProvider);
    ref.watch(indoorHeartRatePairedProvider);
    final pairedMachine = ref.watch(indoorPairedProvider).valueOrNull;
    final device = h10, hrDevice = this.hrDevice;
    final cycling = activityKind(type) == ActivityKind.cycling;
    final indoor = _machines.containsKey(type);
    final machineReady =
        indoor &&
        state.connected &&
        (_machines[type]?.contains(state.machine) ?? false);
    // Only a treadmill run works without its machine, and not for a plan.
    final needsMachine =
        indoor && (type != 'treadmill_running' || session != null);
    final canStart =
        !waiting &&
        !(withEcg && device == null) &&
        !(withHr && !withEcg && hrDevice == null) &&
        !(needsMachine && !machineReady);
    void start() => run(() async {
      if (machineReady) {
        if (withHr && !withEcg) await recorder.connectHeartRate(hrDevice!);
        await recorder.start(
          session: session,
          // Chosen before: a SkiErg on any PM5 firmware saves as skiing.
          activityType: type == 'nordic_skiing' ? type : null,
          ecgDevice: withEcg ? device : null,
          includeBloodPressure: withBp,
          autoLapMeters: autoLapMeters,
          spokenSplits: spoken && byKilometre,
        );
      } else {
        await recorder.startManual(
          type: type,
          name: label(context, type),
          session: session,
          ecgDevice: withEcg ? device : null,
          heartRateDevice: withHr && !withEcg ? hrDevice : null,
          recordGps: withGps,
          includeBloodPressure: withBp,
          autoPause: autoPause && withGps,
          autoLapMeters: autoLapMeters,
          spokenSplits: spoken && byKilometre,
          cameraSpeed:
              withCamera && type == 'treadmill_running' && session == null,
        );
      }
      if (mounted && ref.read(indoorRecorderProvider).active) _remember();
    });
    final pending = [
      ...?ref.watch(manualRecordingPendingProvider).valueOrNull,
      ...?ref.watch(indoorPendingProvider).valueOrNull,
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        if (session != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              session.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
          ),
        // The plan's strength workout has its own guided mode.
        if (session != null && widget.session == null)
          TextButton(
            key: const ValueKey('record-without-plan'),
            onPressed: waiting ? null : () => choosePlan(null),
            child: Text(l.recPlanWithout),
          ),
        // What the plan has for today; its strength workout has its own
        // guided mode.
        if (session == null && !widget.asPage && !waiting) ...[
          PlannedSessionStart(onChosen: choosePlan),
          const PlannedStrengthStart(),
        ],
        if (waiting) const LinearProgressIndicator(),
        if (state.error != null) _ErrorLine(state.error!),
        const SizedBox(height: 12),
        // Sport · Start · GPS or equipment, like a watch face.
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _RoundAction(
                key: const ValueKey('record-sport'),
                icon: _sportIcon(type),
                label: label(context, type),
                checked: true,
                onTap: waiting || session != null ? null : chooseSport,
              ),
            ),
            Expanded(
              child: _RoundAction(
                key: const ValueKey('record-start'),
                icon: Icons.play_arrow_rounded,
                label: l.recStart,
                primary: true,
                onTap: canStart ? start : null,
              ),
            ),
            Expanded(
              child: indoor
                  ? _RoundAction(
                      key: const ValueKey('record-machine-round'),
                      icon: machineReady
                          ? Icons.bluetooth_connected_rounded
                          : Icons.bluetooth_searching_rounded,
                      label: machineReady
                          ? state.device?.name ?? l.recMachine
                          : l.recMachine,
                      checked: machineReady,
                      onTap: waiting ? null : connectMachine,
                    )
                  : _RoundAction(
                      key: const ValueKey('record-gps-round'),
                      icon: withGps
                          ? Icons.gps_fixed_rounded
                          : Icons.gps_off_rounded,
                      label: l.recGps,
                      checked: withGps,
                      onTap: waiting
                          ? null
                          : () => setState(() => withGps = !withGps),
                    ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        _OptionsCard(
          children: [
            if (indoor) ...[
              _OptionRow(
                key: const ValueKey('record-machine'),
                icon: machineReady
                    ? Icons.bluetooth_connected_rounded
                    : Icons.bluetooth_rounded,
                title: machineReady
                    ? state.device?.name ?? l.indoorEquipment
                    : type == 'treadmill_running' && session == null
                    ? l.manualTreadmillConnect
                    : l.indoorChooseEquipment,
                subtitle: machineReady
                    ? l.connected
                    : type == 'treadmill_running' && session == null
                    ? l.manualTreadmillHelp
                    : l.manualEquipmentHelp,
                onTap: waiting ? null : connectMachine,
              ),
              if (!machineReady && pairedMachine != null)
                _OptionRow(
                  icon: Icons.history_rounded,
                  title: '${l.connect} ${pairedMachine.name}',
                  onTap: waiting ? null : () => connectMachine(pairedMachine),
                ),
              // Without a machine, the iPhone's LiDAR camera can measure
              // the belt; a tap places where on the belt it measures.
              if (type == 'treadmill_running' &&
                  session == null &&
                  !machineReady &&
                  ref.watch(beltSpeedAvailableProvider).valueOrNull == true)
                _OptionRow(
                  key: const ValueKey('record-camera'),
                  icon: Icons.videocam_rounded,
                  title: l.recCameraSpeed,
                  subtitle: l.recCameraSpeedHelp,
                  value: withCamera,
                  onChanged: waiting
                      ? null
                      : (v) => setState(() => withCamera = v),
                  onTap: waiting
                      ? null
                      : () => run(
                          () => ref.read(beltSpeedCameraProvider).setup(),
                        ),
                ),
            ],
            _OptionRow(
              key: const ValueKey('record-gps'),
              icon: Icons.route_rounded,
              title: l.recGps,
              subtitle: l.manualGpsHelp,
              value: withGps,
              onChanged: waiting || indoor
                  ? null
                  : (v) => setState(() => withGps = v),
            ),
            if (withGps && !indoor)
              _OptionRow(
                key: const ValueKey('record-autopause'),
                icon: Icons.traffic_rounded,
                title: l.recAutoPause,
                subtitle: l.recAutoPauseHelp,
                value: autoPause,
                onChanged: waiting
                    ? null
                    : (v) => setState(() => autoPause = v),
              ),
            // Both need a distance: from GPS, a machine or the camera.
            if (byKilometre && (withGps || machineReady || withCamera)) ...[
              _OptionRow(
                key: const ValueKey('record-autolap'),
                icon: Icons.flag_rounded,
                title: l.recAutoLap,
                subtitle: autoLapKm == null
                    ? l.recAutoLapOff
                    : l.recAutoLapHelp('$autoLapKm'),
                value: autoLapKm != null,
                onChanged: waiting
                    ? null
                    : (v) => setState(
                        () => autoLapKm = v ? (cycling ? 5 : 1) : null,
                      ),
                onTap: autoLapKm != null && !waiting ? chooseLap : null,
              ),
              _OptionRow(
                key: const ValueKey('record-spoken'),
                icon: Icons.record_voice_over_rounded,
                title: l.recSpoken,
                subtitle: session != null
                    ? l.recSpokenPlan
                    : cycling
                    ? l.recSpokenRide
                    : l.recSpokenRun,
                value: spoken,
                onChanged: waiting
                    ? null
                    : (v) {
                        setState(() => spoken = v);
                        if (v) ref.read(spokenSplitsProvider).example(type);
                      },
              ),
            ],
            // Live tracking reads the recording's GPS: outdoors only.
            if (withGps && !indoor) ?_liveRow(context, waiting),
            _OptionRow(
              key: const ValueKey('record-ecg'),
              icon: Icons.monitor_heart_rounded,
              title: l.recEcg,
              subtitle: withEcg
                  ? device?.name ?? l.manualChooseHelp
                  : l.manualRecordEcg,
              value: withEcg,
              onChanged: waiting
                  ? null
                  // On without an H10: choose one, else it stays off.
                  : (v) => v && device == null
                        ? chooseH10()
                        : setState(() {
                            ecgChoice = v;
                            if (v) hrChoice = true;
                          }),
              onTap: withEcg && !waiting ? chooseH10 : null,
            ),
            _OptionRow(
              key: const ValueKey('record-hr'),
              icon: Icons.favorite_rounded,
              title: l.recHeartRate,
              subtitle: withEcg
                  ? l.manualHrWithEcg
                  : withHr
                  ? hrDevice?.name ?? l.manualChooseHr
                  : null,
              value: withHr,
              onChanged: waiting || withEcg
                  ? null
                  : (v) => v && hrDevice == null
                        ? chooseHeartRate()
                        : setState(() => hrChoice = v),
              onTap: withHr && !waiting ? chooseHeartRate : null,
            ),
            _OptionRow(
              key: const ValueKey('record-bp'),
              icon: Icons.speed_rounded,
              title: l.recBloodPressure,
              subtitle: l.manualBpHelp,
              value: withBp,
              onChanged: waiting ? null : (v) => setState(() => withBp = v),
            ),
          ],
        ),
        if (machineReady &&
            state.machine == FtmsMachine.treadmill &&
            ftmsCompatibilityForName(state.device?.name ?? '') ==
                FtmsCompatibility.matrix)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              l.indoorMatrixReadOnly,
              style: TextStyle(color: muted, fontSize: 12),
            ),
          ),
        if (state.phase == IndoorPhase.starting)
          TextButton(
            onPressed: () => runUiAction(context, recorder.discard),
            child: Text(l.cancel),
          ),
        if (session == null && pending.isNotEmpty) ...[
          const SizedBox(height: 22),
          SectionLabel(l.indoorUnfinished),
          _OptionsCard(
            children: [
              for (final p in pending)
                _OptionRow(
                  icon: Icons.restore_rounded,
                  title: dayText(p.startedAt.toLocal()),
                  subtitle: l.resumeWorkout,
                  onTap: waiting
                      ? null
                      : () => run(() => recorder.restore(p.recordingId)),
                ),
            ],
          ),
        ],
        const SizedBox(height: 18),
        Text(
          l.manualRecordDescription,
          style: TextStyle(color: muted, fontSize: 12, height: 1.4),
        ),
      ],
    );
  }

  /// FjeliaPro: live tracking. Without Pro, while Pro is on offer, the row
  /// leads to the Pro sheet; otherwise there is none.
  Widget? _liveRow(BuildContext context, bool waiting) {
    final l = context.l10n;
    final edition = ref.watch(fjeliaEditionProvider);
    // Builds without the private package have no live tracking at all.
    if (!liveTracking.isAvailable) return null;
    if (!edition.isPro) {
      if (!edition.proOffered) return null;
      return _OptionRow(
        key: const ValueKey('record-live-pro'),
        icon: Icons.podcasts_rounded,
        title: '${l.livePublish} · Pro',
        subtitle: l.liveProTeaser,
        onTap: () => showAppSheet(context, const FjeliaProSheet()),
      );
    }
    final live = ref.watch(liveTrackerProvider);
    final request = live.request;
    return _OptionRow(
      key: const ValueKey('record-live'),
      icon: Icons.podcasts_rounded,
      title: l.livePublish,
      subtitle: request == null
          ? l.livePublishHelp
          : '${liveVisibilityLabel(context, request.visibility)} · ${request.name}',
      value: live.on,
      // The page is made at once; its link can go out before the start.
      trailing: live.url == null ? null : LiveShareButton(url: live.url!),
      onChanged: waiting
          ? null
          : (on) => runUiAction(
              context,
              () => on
                  ? openLivePublish(
                      context,
                      ref,
                      defaultName: label(context, type),
                      sport: type,
                    )
                  : ref.read(liveTrackerProvider.notifier).cancel(),
            ),
    );
  }

  // ── While recording ───────────────────────────────────────────────────

  Widget _liveView(
    BuildContext context,
    IndoorRecorderState state,
    IndoorCapture capture,
    bool waiting,
  ) {
    final l = context.l10n;
    final ecg = ref.watch(ecgRecorderProvider);
    // Paused by hand (with its own buttons), or standing still.
    final paused = state.phase == IndoorPhase.paused;
    final sport = capture.activityType;
    final kind = activityKind(sport);
    final rowing = kind == ActivityKind.rowing;
    final skiErg = sport == 'nordic_skiing';
    final strokeErg = rowing || skiErg;
    final speed = state.live['spd'];
    final power = state.live['w'];
    final distanceKm = capture.distanceMeters / 1000;
    final hasDistance = capture.totals['d'] != null || capture.gpsEnabled;
    // No machine reports a phone-recorded treadmill's incline: it is set here.
    final handIncline = capture.isManual && sport == 'treadmill_running';
    // The one figure that matters most for the sport, shown huge.
    final (String, String) primary = switch (kind) {
      ActivityKind.cycling when power != null => (
        '${power.round()}',
        l.recPowerW,
      ),
      ActivityKind.cycling => (
        speed == null ? '0' : (speed * 3.6).fixed(1),
        l.recSpeedKmh,
      ),
      ActivityKind.rowing || ActivityKind.other when skiErg => (
        paceText(speed, per: 500),
        l.recPace500,
      ),
      ActivityKind.rowing => (paceText(speed, per: 500), l.recPace500),
      ActivityKind.running || ActivityKind.walking when showKmh => (
        speed == null ? '0.0' : (speed * 3.6).fixed(1),
        l.recSpeedKmh,
      ),
      ActivityKind.running ||
      ActivityKind.walking => (paceText(speed), l.recPace),
      _ when power != null => ('${power.round()}', l.recPowerW),
      _ => (
        state.live['hr'] == null ? '--' : '${state.live['hr']!.round()}',
        l.recHeartRate,
      ),
    };
    final avgPace = distanceKm >= .01
        ? paceText(capture.distanceMeters / (capture.elapsedMs / 1000))
        : null;
    final stats = <(IconData, String, String, Color)>[
      if (state.live['hr'] != null && primary.$2 != l.recHeartRate)
        (
          Icons.favorite_rounded,
          '${state.live['hr']!.round()}',
          'bpm',
          const Color(0xFFFF5C7A),
        ),
      if (avgPace != null &&
          (kind == ActivityKind.running || kind == ActivityKind.walking))
        (Icons.timer_outlined, avgPace, l.recAvgPace, mint),
      if (state.live['cad'] != null)
        (
          Icons.autorenew_rounded,
          state.live['cad']!.fixed(0),
          l.recCadence,
          const Color(0xFF60A5FA),
        ),
      if (power != null && primary.$2 != l.recPowerW)
        (Icons.bolt_rounded, '${power.round()}', 'W', const Color(0xFFFFC53D)),
      if (state.live['incline'] != null && !handIncline)
        (
          Icons.trending_up_rounded,
          '${state.live['incline']!.fixed(1)}%',
          l.recordingIncline,
          const Color(0xFFA78BFA),
        ),
      if (capture.totals['kcal'] != null)
        (
          Icons.local_fire_department_rounded,
          capture.totals['kcal']!.round().toString(),
          'kcal',
          const Color(0xFFFF8A4C),
        ),
    ];
    // Not every second over a long route while the map is hidden.
    final route = [
      for (final p in showMap ? capture.route : const <Map<String, num>>[])
        if (p['lat'] != null && p['lng'] != null)
          LatLng(p['lat']!.toDouble(), p['lng']!.toDouble()),
    ];
    return Column(
      children: [
        if (!strokeErg)
          _ClockBand(
            paused: paused || state.autoPaused,
            time: _clock(capture.elapsedMs),
            status: state.autoPaused
                ? l.recAutoPaused
                : paused
                ? l.recordingPaused
                : state.camera != null
                ? switch (state.camera!) {
                    final c when c.measuring => l.recCameraMeasuring,
                    final c
                        when c.state == 'calibrating' ||
                            c.state == 'initializing' =>
                      l.recCameraFinding,
                    _ => l.recCameraLost,
                  }
                : capture.isManual
                ? l.recLive
                : state.reconnecting
                ? l.recordingReconnecting
                : state.connected
                ? '${capture.device.name} · ${l.connected}'
                : l.recordingInterrupted,
            warn:
                !paused &&
                (state.camera != null
                    ? !state.camera!.measuring
                    : !capture.isManual && !state.connected),
          ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                if (state.error != null) _ErrorLine(state.error!),
                // Outdoors the step at hand comes first.
                if (capture.isManual && capture.steps.isNotEmpty) ...[
                  IndoorIntervalCard(waiting: waiting),
                  const SizedBox(height: 12),
                ],
                if (strokeErg)
                  RowingRecordingDashboard(
                    key: ValueKey(capture.id),
                    state: state,
                    ecg: ecg,
                    skiErg: skiErg,
                    clock: _clock(capture.elapsedMs),
                    availableHeight: constraints.maxHeight,
                    onRestartEcg: waiting
                        ? null
                        : () => run(recorder.restartActivityEcg),
                  )
                else ...[
                  GestureDetector(
                    key: const ValueKey('record-primary-switch'),
                    behavior: HitTestBehavior.opaque,
                    // Pace or km/h for a run, a tap switches.
                    onTap:
                        kind == ActivityKind.running ||
                            kind == ActivityKind.walking
                        ? () => setState(() => showKmh = !showKmh)
                        : null,
                    child: _BigFigure(
                      value: primary.$1,
                      label: primary.$2,
                      size: 96,
                      key: const ValueKey('record-primary'),
                    ),
                  ),
                  if (hasDistance) ...[
                    const SizedBox(height: 8),
                    _BigFigure(
                      value: distanceKm.fixed(2),
                      label: l.recDistanceKm,
                      size: 64,
                    ),
                  ],
                  if (capture.gpsEnabled && capture.route.isEmpty)
                    Text(
                      l.manualGpsWaiting,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  if (stats.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final s in stats)
                          _StatPill(
                            icon: s.$1,
                            value: s.$2,
                            unit: s.$3,
                            color: s.$4,
                          ),
                      ],
                    ),
                  ],
                  if (!strokeErg) _LapLine(capture: capture),
                  if (handIncline) ...[
                    const SizedBox(height: 12),
                    _InclineControl(
                      incline: recorder.manualIncline,
                      onChanged: recorder.setIncline,
                    ),
                  ],
                ],
                if (capture.gpsEnabled) ...[
                  const SizedBox(height: 16),
                  Center(
                    child: FilterChip(
                      key: const ValueKey('record-map'),
                      avatar: const Icon(Icons.map_rounded, size: 18),
                      label: Text(l.recMap),
                      selected: showMap,
                      showCheckmark: false,
                      selectedColor: mint.withValues(alpha: .25),
                      shape: const StadiumBorder(),
                      onSelected: (v) => setState(() => showMap = v),
                    ),
                  ),
                  if (showMap && route.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _LiveRouteMap(route: route),
                  ],
                  const SizedBox(height: 8),
                  // A publication already running goes on even if Pro
                  // lapsed meanwhile; the athlete can still stop it.
                  if (liveTracking.isAvailable &&
                      (ref.watch(fjeliaEditionProvider).isPro ||
                          ref.watch(liveTrackerProvider).on))
                    LiveTrackingStrip(defaultName: capture.name),
                ],
                if (capture.heartRateDevice != null &&
                    capture.ecgDevice == null &&
                    state.phase == IndoorPhase.recording &&
                    !state.heartRateConnected)
                  _SensorWarning(
                    text: l.manualHrDisconnected,
                    action: l.manualReconnectHr,
                    onTap: waiting
                        ? null
                        : () => run(
                            () => recorder.connectHeartRate(
                              capture.heartRateDevice!,
                            ),
                          ),
                  ),
                if (capture.ecgDevice != null && !strokeErg) ...[
                  const SizedBox(height: 16),
                  _GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.monitor_heart_rounded,
                              color: Color(0xFFFF5C7A),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                capture.ecgDevice!.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              l.manualEcgSegments(
                                capture.ecgRecordingIds.length,
                              ),
                              style: TextStyle(color: muted, fontSize: 11),
                            ),
                          ],
                        ),
                        if (capture.ecgRecordingIds.contains(ecg.recordingId))
                          EcgWaveform(
                            chunks: ecg.preview,
                            hz: ecg.rate,
                            duration: ecg.durationMs / 1000,
                            live: ecg.active,
                          ),
                        if (state.phase == IndoorPhase.recording && !ecg.active)
                          _SensorWarning(
                            text: l.manualEcgInterrupted,
                            action: l.manualRestartEcg,
                            onTap: waiting
                                ? null
                                : () => run(recorder.restartActivityEcg),
                          ),
                      ],
                    ),
                  ),
                ],
                if (!capture.isManual &&
                    capture.heartRateDevice != null &&
                    capture.ecgDevice == null)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.indoorExternalHeartRate),
                    subtitle: Text(l.indoorEquipmentHeartRate),
                    value: state.preferExternal,
                    onChanged: waiting ? null : recorder.preferExternal,
                  ),
                if (!capture.isManual &&
                    capture.machine == FtmsMachine.treadmill &&
                    ftmsCompatibilityForName(capture.device.name) ==
                        FtmsCompatibility.matrix)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      l.indoorMatrixReadOnly,
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  ),
                const SizedBox(height: 12),
                if (!capture.isManual) IndoorIntervalCard(waiting: waiting),
                const IndoorControlCard(),
                if (capture.includeBloodPressure)
                  ActivityBloodPressureCard(capture: capture),
              ],
            ),
          ),
        ),
        // Big thumb buttons, like on a watch.
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: paused
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _PillButton(
                              key: const ValueKey('record-resume'),
                              icon: Icons.play_arrow_rounded,
                              label: l.recResume,
                              background: mint,
                              foreground: Colors.black,
                              onTap: waiting
                                  ? null
                                  : () => run(recorder.resume),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _PillButton(
                              key: const ValueKey('record-finish'),
                              icon: Icons.sports_score_rounded,
                              label: l.recFinish,
                              background: fjInk,
                              foreground: duo(0xFF000000, 0xFFFFFFFF),
                              onTap: waiting || capture.elapsedMs < 1000
                                  ? null
                                  : () => finish(capture),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: waiting ? null : discard,
                        child: Text(
                          l.recDiscard,
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      // A planned session has its intervals instead.
                      if (capture.steps.isEmpty) ...[
                        Expanded(
                          child: _PillButton(
                            key: const ValueKey('record-lap'),
                            icon: Icons.flag_rounded,
                            label: l.recLap,
                            background: panel,
                            foreground: fjInk,
                            onTap:
                                waiting || state.phase != IndoorPhase.recording
                                ? null
                                : () {
                                    HapticFeedback.mediumImpact();
                                    recorder.lap();
                                  },
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Expanded(
                        flex: 2,
                        child: _PillButton(
                          key: const ValueKey('record-pause'),
                          icon: Icons.pause_rounded,
                          label: l.indoorPause,
                          background: mint,
                          foreground: Colors.black,
                          onTap: waiting || state.phase != IndoorPhase.recording
                              ? null
                              : () => run(recorder.pause),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  // ── After saving ──────────────────────────────────────────────────────

  Widget _savedView(
    BuildContext context,
    IndoorRecorderState state,
    IndoorCapture capture,
  ) {
    final l = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Center(
          child: Container(
            width: 84,
            height: 84,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [mint, Color(0xFF38BDF8)],
              ),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.black,
              size: 48,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l.indoorSaved,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 20),
        _GlassCard(child: IndoorMetrics(state: state, saved: true)),
        ActivitySplitsView(
          splits: activitySplits(splitPointsOfRecording(capture.samples)),
          laps: capture.laps,
        ),
        const SizedBox(height: 12),
        if (capture.includeBloodPressure)
          ActivityBloodPressureCard(capture: capture),
        if (capture.ecgRecordingIds.isNotEmpty) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => showAppSheet(context, const EcgSheet()),
            icon: const Icon(Icons.monitor_heart_outlined),
            label: Text(l.ecgTitle),
          ),
        ],
        const SizedBox(height: 16),
        _PillButton(
          key: const ValueKey('record-open'),
          icon: Icons.insights_rounded,
          label: l.openActivity,
          background: mint,
          foreground: Colors.black,
          onTap: busy ? null : () => _openSaved(capture.id),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          key: const ValueKey('record-share'),
          style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
          onPressed: busy ? null : () => _openSaved(capture.id, share: true),
          icon: const Icon(Icons.ios_share_rounded),
          label: Text(l.shareWorkout),
        ),
        const SizedBox(height: 8),
        TextButton(onPressed: recorder.newRecording, child: Text(l.recNew)),
      ],
    );
  }
}

/// Asks for the final distance; NaN when none is given, null on cancel.
Future<double?> _askDistance(BuildContext context, double? current) async {
  final l = context.l10n;
  final controller = TextEditingController(
    text: current == null ? '' : (current / 1000).toString(),
  );
  var unit = GymDistanceUnit.kilometers;
  try {
    return await showDialog<double>(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (dialog, update) => AlertDialog(
          title: Text(l.recFinish),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(labelText: l.manualFinalDistance),
              ),
              DropdownButtonFormField<GymDistanceUnit>(
                initialValue: unit,
                decoration: InputDecoration(labelText: l.gymDistanceUnit),
                items: [
                  for (final u in GymDistanceUnit.values)
                    DropdownMenuItem(value: u, child: Text(u.label)),
                ],
                onChanged: (v) => update(() => unit = v!),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () {
                final text = controller.text.trim();
                final value = text.isEmpty ? null : parseDecimal(text);
                if (text.isNotEmpty && value == null) return;
                Navigator.pop(
                  dialog,
                  value == null ? double.nan : value * unit.metersPerUnit,
                );
              },
              child: Text(l.recFinish),
            ),
          ],
        ),
      ),
    );
  } finally {
    controller.dispose();
  }
}

class _ErrorLine extends StatelessWidget {
  const _ErrorLine(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(
      errorText(text),
      style: const TextStyle(color: Colors.orangeAccent),
    ),
  );
}

/// A round action with its name below, the start one big and bright.
class _RoundAction extends StatelessWidget {
  const _RoundAction({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.primary = false,
    this.checked = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool primary, checked;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final size = primary ? 104.0 : 72.0;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            SizedBox(
              height: 104,
              child: Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: enabled || !primary ? 1 : .35,
                      child: Container(
                        width: size,
                        height: size,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: primary
                              ? const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [mint, Color(0xFF38BDF8)],
                                )
                              : null,
                          color: primary ? null : mint.withValues(alpha: .14),
                          boxShadow: primary && enabled
                              ? [
                                  BoxShadow(
                                    color: mint.withValues(alpha: .35),
                                    blurRadius: 28,
                                  ),
                                ]
                              : null,
                        ),
                        child: Icon(
                          icon,
                          size: primary ? 56 : 32,
                          color: primary ? Colors.black : mint,
                        ),
                      ),
                    ),
                    if (checked)
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: mint,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: duo(0xFF111111, 0xFFF2F4F7),
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: primary ? 16 : 13,
                fontWeight: primary ? FontWeight.w800 : FontWeight.w600,
                color: primary ? mint : fjInk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionsCard extends StatelessWidget {
  const _OptionsCard({required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: duo(0xFF000000, 0xFFFFFFFF),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: duo(0x14FFFFFF, 0x1415171A)),
    ),
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0)
            Divider(height: 1, indent: 60, color: duo(0x1FFFFFFF, 0x1F15171A)),
          children[i],
        ],
      ],
    ),
  );
}

/// A row of the options card: icon, title, hint, and a switch or chevron.
class _OptionRow extends StatelessWidget {
  const _OptionRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.value,
    this.onChanged,
    this.onTap,
    this.trailing,
  });
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool? value;
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onTap;

  /// Before the switch, such as a share button.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap:
        onTap ??
        (value != null && onChanged != null ? () => onChanged!(!value!) : null),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Row(
        children: [
          Icon(icon, color: fjInk, size: 26),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
              ],
            ),
          ),
          ?trailing,
          if (value != null)
            Switch(value: value!, onChanged: onChanged, activeThumbColor: mint)
          else
            Icon(Icons.chevron_right_rounded, color: muted),
        ],
      ),
    ),
  );
}

/// The time on top; amber while paused.
class _ClockBand extends StatelessWidget {
  const _ClockBand({
    required this.paused,
    required this.time,
    required this.status,
    this.warn = false,
  });
  final bool paused, warn;
  final String time, status;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
    color: paused ? _pausedColor : Colors.transparent,
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!paused) ...[
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: warn ? Colors.orangeAccent : const Color(0xFFFF3B5C),
                ),
              ),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                status.toUpperCase(),
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: paused
                      ? Colors.black
                      : warn
                      ? Colors.orangeAccent
                      : muted,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          time,
          key: const ValueKey('record-clock'),
          style: TextStyle(
            fontSize: 44,
            fontWeight: FontWeight.w800,
            letterSpacing: -.5,
            color: paused ? Colors.black : fjInk,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    ),
  );
}

class _BigFigure extends StatelessWidget {
  const _BigFigure({
    super.key,
    required this.value,
    required this.label,
    required this.size,
  });
  final String value, label;
  final double size;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          value,
          style: TextStyle(
            fontSize: size,
            height: 1.05,
            color: fjInk,
            fontWeight: FontWeight.w900,
            letterSpacing: -2,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
      Text(
        label,
        style: TextStyle(
          color: muted,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    super.key,
    required this.icon,
    required this.value,
    required this.unit,
    required this.color,
  });
  final IconData icon;
  final String value, unit;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: color.withValues(alpha: .35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(width: 4),
        Text(unit, style: TextStyle(color: muted, fontSize: 12)),
      ],
    ),
  );
}

/// The treadmill's incline by hand: − and + by half a percent, a tap on the
/// figure to type it.
class _InclineControl extends StatelessWidget {
  const _InclineControl({required this.incline, required this.onChanged});
  final double? incline;
  final ValueChanged<double> onChanged;

  Future<void> _type(BuildContext context) async {
    final value = await showDialog<double>(
      context: context,
      builder: (_) => _InclineDialog(incline: incline),
    );
    if (value != null && value.isFinite) onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    final now = incline ?? 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton.filledTonal(
          key: const ValueKey('record-incline-down'),
          onPressed: () => onChanged(now - .5),
          icon: const Icon(Icons.remove_rounded),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          key: const ValueKey('record-incline'),
          onTap: () => _type(context),
          child: _StatPill(
            icon: Icons.trending_up_rounded,
            value: incline == null ? '–' : '${incline!.fixed(1)}%',
            unit: context.l10n.recordingIncline,
            color: const Color(0xFFA78BFA),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          key: const ValueKey('record-incline-up'),
          onPressed: () => onChanged(now + .5),
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}

/// The incline typed in; the field lives as long as the dialog does.
class _InclineDialog extends StatefulWidget {
  const _InclineDialog({required this.incline});
  final double? incline;

  @override
  State<_InclineDialog> createState() => _InclineDialogState();
}

class _InclineDialogState extends State<_InclineDialog> {
  late final controller = TextEditingController(
    text: widget.incline?.fixed(1) ?? '',
  );

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.recordingIncline),
      content: TextField(
        key: const ValueKey('record-incline-field'),
        controller: controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
          signed: true,
        ),
        decoration: const InputDecoration(suffixText: '%'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            double.tryParse(controller.text.replaceAll(',', '.')),
          ),
          child: Text(l.ok),
        ),
      ],
    );
  }
}

/// The running lap and the last full kilometre, once there is either.
class _LapLine extends StatefulWidget {
  const _LapLine({required this.capture});
  final IndoorCapture capture;
  @override
  State<_LapLine> createState() => _LapLineState();
}

class _LapLineState extends State<_LapLine> {
  /// The splits are worked out once a kilometre, not every second over all
  /// samples of a long run.
  int _km = 0;
  ActivitySplit? _last;

  ActivitySplit? get _lastKm {
    final capture = widget.capture;
    // From the samples: the distance runs up to a second ahead of them, and
    // the kilometre before would stay on show.
    final km = (capture.samples.lastOrNull?['d'] ?? 0) ~/ 1000;
    if (km != _km) {
      _km = km;
      _last = activitySplits(
        splitPointsOfRecording(capture.samples),
        minRest: double.infinity,
      ).lastOrNull;
    }
    return _last;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final laps = widget.capture.laps, km = _lastKm;
    if (laps.isEmpty && km == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: [
          if (km != null)
            _StatPill(
              icon: Icons.straighten_rounded,
              value: formatPace(km.secondsPerKm),
              unit: l.recLastKm,
              color: mint,
            ),
          if (laps.isNotEmpty)
            FittedBox(
              fit: BoxFit.scaleDown,
              child: _StatPill(
                key: const ValueKey('record-lap-now'),
                icon: Icons.flag_rounded,
                value:
                    '${formatTargetTime(laps.last.seconds.round())}'
                    '${laps.last.meters > 0 ? ' · ${(laps.last.meters / 1000).fixed(2)} km' : ''}',
                unit: '${l.recLap} ${laps.length}',
                color: const Color(0xFF38BDF8),
              ),
            ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: panel,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: duo(0x14FFFFFF, 0x1415171A)),
    ),
    child: child,
  );
}

class _SensorWarning extends StatelessWidget {
  const _SensorWarning({required this.text, required this.action, this.onTap});
  final String text, action;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      decoration: BoxDecoration(
        color: Colors.orangeAccent.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.link_off_rounded, color: Colors.orangeAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.orangeAccent),
            ),
          ),
          TextButton(onPressed: onTap, child: Text(action)),
        ],
      ),
    ),
  );
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    super.key,
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    this.onTap,
  });
  final IconData icon;
  final String label;
  final Color background, foreground;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 64,
    width: double.infinity,
    child: FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor: background.withValues(alpha: .35),
        shape: const StadiumBorder(),
        textStyle: Theme.of(context).textTheme.labelLarge
            ?.copyWith(fontSize: 18, fontWeight: FontWeight.w800),
      ),
      onPressed: onTap,
      icon: Icon(icon, size: 28),
      label: Text(label),
    ),
  );
}

/// The route so far, following the newest position. Shown on request: map
/// tiles cost data and battery.
class _LiveRouteMap extends StatefulWidget {
  const _LiveRouteMap({required this.route});
  final List<LatLng> route;
  @override
  State<_LiveRouteMap> createState() => _LiveRouteMapState();
}

class _LiveRouteMapState extends State<_LiveRouteMap> {
  final controller = MapController();
  bool ready = false;

  @override
  void didUpdateWidget(_LiveRouteMap old) {
    super.didUpdateWidget(old);
    if (ready && widget.route.isNotEmpty) {
      controller.move(widget.route.last, controller.camera.zoom);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: SizedBox(
      height: 240,
      child: FlutterMap(
        mapController: controller,
        options: MapOptions(
          initialCenter: widget.route.last,
          initialZoom: 16,
          onMapReady: () => ready = true,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'de.ebeling-hoppe.fjelia',
          ),
          PolylineLayer(
            polylines: [
              Polyline(points: widget.route, color: mint, strokeWidth: 5),
            ],
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: widget.route.last,
                width: 22,
                height: 22,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF38BDF8),
                    border: Border.all(color: fjInk, width: 3),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
