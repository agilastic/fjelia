import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart' show TrainingSession;
import '../services/workout_providers/workout_auto_send.dart';
import '../services/workout_providers/workout_providers.dart';
import 'auth_provider.dart';
import 'coros_provider.dart';
import 'polar_provider.dart';
import 'source_priority_provider.dart';
import 'suunto_provider.dart';
import 'user_profile_provider.dart';
import 'workout_providers_provider.dart';

/// The platforms the athlete has connected right now, in their order of
/// activity sources (Settings, Connections). With none connected it is Garmin
/// alone, where workouts always went. Read once, not watched: for actions that
/// must not wait on a provider that is being rebuilt.
Future<List<WorkoutProvider>> connectedProvidersNow(Ref ref) async {
  final Map<String, List<String>> priority = await ref
      .read(sourcePriorityProvider.future)
      .timeout(
        const Duration(seconds: 5),
        onTimeout: () => defaultSourcePriorities,
      );
  final providers = ref.read(workoutProvidersProvider);
  final connected = await providers.connected(priority['activity'] ?? const []);
  if (connected.isNotEmpty) return connected;
  final garmin = providers.byId('garmin');
  return garmin == null ? const [] : [garmin];
}

/// The same, for screens: read again when a connection or the athlete's
/// settings change.
final connectedProvidersProvider = FutureProvider<List<WorkoutProvider>>((
  ref,
) async {
  ref.watch(authProvider);
  ref.watch(corosConnectedProvider);
  ref.watch(polarConnectedProvider);
  ref.watch(polarFlowConnectedProvider);
  ref.watch(suuntoConnectedProvider);
  ref.watch(userProfileProvider);
  ref.watch(sourcePriorityProvider);
  return connectedProvidersNow(ref);
});

/// Whether planned workouts go onto the watch by themselves (off by
/// default; Settings → Connections).
final workoutAutoSendProvider =
    AsyncNotifierProvider<WorkoutAutoSendNotifier, bool>(
      WorkoutAutoSendNotifier.new,
    );

class WorkoutAutoSendNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() => WorkoutAutoSend.enabled();

  Future<void> set(bool value) async {
    await WorkoutAutoSend.set(value);
    state = AsyncData(value);
  }
}

/// The connected platforms that take a workout straight onto their calendar.
Future<List<WorkoutProvider>> _senders(List<WorkoutProvider> connected) async =>
    [
      for (final p in connected)
        if (await p.mode() == DeliveryMode.push && await p.readyToSend()) p,
    ];

/// The connected platforms Fjelia can send a workout to when asked.
final sendProvidersProvider = FutureProvider<List<WorkoutProvider>>(
  (ref) async => _senders(await ref.watch(connectedProvidersProvider.future)),
);

/// Where plans go by themselves, without being asked: the platforms that
/// take workouts, when the athlete switched automatic sending on; none
/// otherwise.
final pushProvidersProvider = FutureProvider<List<WorkoutProvider>>(
  (ref) async => await ref.watch(workoutAutoSendProvider.future)
      ? _senders(await ref.watch(connectedProvidersProvider.future))
      : const [],
);

/// Where a changed [s] goes: the platforms that send by themselves, and
/// every platform that has it already, so a watch never keeps an outdated
/// workout.
Future<List<WorkoutProvider>> updateTargets(Ref ref, TrainingSession s) async {
  final auto = await ref.read(pushProvidersProvider.future);
  return [
    ...auto,
    for (final p in await ref.read(workoutProvidersProvider).deliveredTo(s))
      if (!auto.contains(p) && await p.mode() == DeliveryMode.push) p,
  ];
}

/// How a workout reaches the watch platform.
enum WorkoutRoute {
  /// Fjelia sends it to the platform's calendar.
  push,

  /// Fjelia hands over the workout as text to enter by hand.
  share,
}

/// A platform and the way a workout gets to it.
typedef WorkoutTarget = ({WorkoutProvider provider, WorkoutRoute route});

/// One target per connected platform, so with Garmin and COROS both connected
/// both buttons are there. A platform that takes workouts is pushed to; for
/// every other, the workout is shared as text.
final workoutTargetsProvider = FutureProvider<List<WorkoutTarget>>((ref) async {
  final connected = await ref.watch(connectedProvidersProvider.future);
  return [
    for (final p in connected)
      (
        provider: p,
        route: await p.mode() == DeliveryMode.push
            ? WorkoutRoute.push
            : WorkoutRoute.share,
      ),
  ];
});
