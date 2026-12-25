import '../../config/build_features.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/connection_actions_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/auth_provider.dart';
import '../../providers/source_priority_provider.dart';

import 'package:fjelia_core/services/data_providers.dart';

import '../../providers/health_connect_provider.dart';
import '../../providers/hilo_sync_provider.dart';
import '../../providers/coros_provider.dart';
import '../../providers/suunto_provider.dart';
import '../../providers/mywhoosh_provider.dart';
import '../../providers/polar_h10_provider.dart';
import '../../providers/polar_provider.dart';
import '../../providers/planner_providers.dart'
    show trainingPlanServiceProvider;
import '../../providers/workout_destination_provider.dart'
    show sendProvidersProvider, workoutAutoSendProvider;
import '../../widgets/app_widgets.dart';
import '../../widgets/connection_card.dart';
import '../../widgets/garmin_push_status.dart';
import '../../widgets/info_panel.dart';
import '../../widgets/scale_pairing_tile.dart';
import '../../widgets/bp_monitors.dart' show BpConnectionTiles;
import '../onboarding/connect_aktiia_screen.dart';
import '../onboarding/connect_garmin_screen.dart';
import '../onboarding/connect_health_screen.dart';
import '../onboarding/connect_hilo_ble_screen.dart';
import '../onboarding/connect_renpho_screen.dart';
import '../onboarding/connect_coros_screen.dart';
import '../onboarding/connect_suunto_screen.dart';
import '../onboarding/connect_mywhoosh_screen.dart';
import '../onboarding/connect_polar_h10_screen.dart';
import '../onboarding/connect_polar_screen.dart';
import '../../providers/indoor_recording_provider.dart';
import '../../widgets/manual_activity_sheet.dart';
import '../../widgets/gym_treadmill_sheet.dart';
import '../../providers/gym_treadmill_provider.dart';
import '../../providers/btwop_provider.dart';
import '../onboarding/connect_btwop_screen.dart';
import 'computers_page.dart';
import '../../providers/nearby_sync_provider.dart';

/// The connections in groups: other devices and Apple Health here, the
/// services, the Bluetooth devices and the order of the data sources each
/// on a page of their own.
class ConnectionsTab extends ConsumerWidget {
  const ConnectionsTab({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SheetPage(
      title: context.l10n.connections,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MenuEntry(
            key: const ValueKey('connections-services'),
            icon: Icons.cloud_outlined,
            title: context.l10n.connectedServices,
            page: const ConnectedServicesPage(),
          ),
          _MenuEntry(
            key: const ValueKey('connections-bluetooth'),
            icon: Icons.bluetooth,
            title: context.l10n.bluetoothDevicesTitle,
            page: const BluetoothDevicesPage(),
          ),
          _MenuEntry(
            key: const ValueKey('connections-priority'),
            icon: Icons.low_priority,
            title: context.l10n.dataSourcePriority,
            page: const SourcePriorityPage(),
          ),
          const _WorkoutAutoSend(),
          const SizedBox(height: 12),
          ConnectionCard(
            label: context.l10n.syncComputers,
            detail: context.l10n.syncComputersSubtitle,
            connected:
                ref.watch(syncPeersProvider).valueOrNull?.isNotEmpty ?? false,
            screen: const ComputersPage(),
          ),
          if (systemHealthAvailable) ...[
            SectionLabel(context.l10n.appleHealth),
            ConnectionCard(
              label: context.l10n.appleHealth,
              connected:
                  ref.watch(healthConnectPermissionProvider).valueOrNull ??
                  false,
              screen: const ConnectHealthScreen(fromOnboarding: true),
            ),
          ],
        ],
      ),
    );
  }
}

class _MenuEntry extends StatelessWidget {
  const _MenuEntry({
    super.key,
    required this.icon,
    required this.title,
    required this.page,
  });
  final IconData icon;
  final String title;
  final Widget page;
  @override
  Widget build(BuildContext context) => SectionCard(
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: mint),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => page)),
    ),
  );
}

/// Accounts Fjelia syncs with, each with its own sign-in.
class ConnectedServicesPage extends ConsumerWidget {
  const ConnectedServicesPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    return SheetPage(
      asPage: true,
      title: context.l10n.connectedServices,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final e in <(ConnectionType, String, bool, Widget)>[
            (
              ConnectionType.polar,
              context.l10n.polar,
              ref.watch(polarConnectedProvider).valueOrNull ?? false,
              const ConnectPolarScreen(fromOnboarding: true),
            ),
            (
              ConnectionType.garmin,
              context.l10n.garminConnect,
              auth.garminConnected,
              const ConnectGarminScreen(fromOnboarding: true),
            ),
            // Hilo, Suunto and the Renpho cloud need the private service
            // package or app key: not in Fjelia CE.
            if (!communityEdition)
              (
                ConnectionType.bloodPressure,
                context.l10n.hiloBloodPressure,
                auth.aktiiaConnected,
                const ConnectAktiiaScreen(fromOnboarding: true),
              ),
            if (!communityEdition)
              (
                ConnectionType.bodyScale,
                context.l10n.renphoBodyScale,
                auth.renphoConnected,
                const ConnectRenphoScreen(fromOnboarding: true),
              ),
            (
              ConnectionType.coros,
              context.l10n.coros,
              ref.watch(corosConnectedProvider).valueOrNull ?? false,
              const ConnectCorosScreen(fromOnboarding: true),
            ),
            if (!communityEdition)
              (
                ConnectionType.suunto,
                context.l10n.suunto,
                ref.watch(suuntoConnectedProvider).valueOrNull ?? false,
                const ConnectSuuntoScreen(fromOnboarding: true),
              ),
            (
              ConnectionType.myWhoosh,
              'MyWhoosh',
              ref.watch(myWhooshConnectedProvider).valueOrNull ?? false,
              const ConnectMyWhooshScreen(),
            ),
          ]) ...[
            ConnectionCard(
              label: e.$2,
              connected: e.$3,
              screen: e.$4,
              disconnect: () =>
                  ref.read(connectionActionsProvider).disconnect(e.$1),
            ),
            if (e.$1 == ConnectionType.garmin && e.$3)
              const GarminPushStatusLine(),
            // The offline blood-pressure calibration lives where the readings
            // are taken (the + menu's manual entry and the blood-pressure
            // screen), not here.
            if (e.$1 == ConnectionType.coros)
              ConnectionCard(
                label: context.l10n.gymTitle,
                connected:
                    ref.watch(matrixXidSessionProvider).valueOrNull != null,
                screen: const GymTreadmillSheet(asPage: true),
                disconnect: () =>
                    ref.read(gymTreadmillActionsProvider).disconnect(),
              ),
          ],
        ],
      ),
    );
  }
}

/// Devices Fjelia talks to itself over Bluetooth.
class BluetoothDevicesPage extends ConsumerWidget {
  const BluetoothDevicesPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => SheetPage(
    asPage: true,
    title: context.l10n.bluetoothDevicesTitle,
    child: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Blood pressure over Bluetooth: the Hilo pod, the Hilo cuff and
        // each Omron or standard monitor, one entry each.
        SectionLabel(context.l10n.bpMonitorsTitle),
        if (!communityEdition)
          ConnectionCard(
            label: 'Hilo Pod',
            connected: ref.watch(hiloBleConnectedProvider).valueOrNull ?? false,
            screen: const ConnectHiloBleScreen(fromOnboarding: true),
          ),
        const BpConnectionTiles(),
        SectionLabel(context.l10n.renphoScaleBle),
        const ScalePairingTile(),
        SectionLabel(context.l10n.polarH10HrvStrapBle),
        ConnectionCard(
          label:
              ref.watch(polarH10PairedProvider).valueOrNull?.name ??
              context.l10n.polarH10,
          connected: ref.watch(polarH10PairedProvider).valueOrNull != null,
          screen: const ConnectPolarH10Screen(fromOnboarding: true),
          disconnect: () => ref.read(polarH10ActionsProvider).unpair(),
        ),
        // Paired with the phone directly, no account: its history over
        // Bluetooth.
        const SectionLabel('WHOOP (Bluetooth)'),
        ConnectionCard(
          label:
              ref.watch(btwopPairedProvider).valueOrNull?.displayName ??
              context.l10n.btwopConnectionTitle,
          connected: ref.watch(btwopPairedProvider).valueOrNull != null,
          screen: const ConnectBtwopScreen(),
          disconnect: () => ref.read(btwopActionsProvider).forget(),
        ),
        SectionLabel(context.l10n.indoorTitle),
        ConnectionCard(
          label:
              ref.watch(indoorPairedProvider).valueOrNull?.name ??
              context.l10n.indoorEquipment,
          connected: ref.watch(indoorPairedProvider).valueOrNull != null,
          screen: const ManualActivitySheet(asPage: true),
          disconnect: () => ref.read(indoorActionsProvider).forgetEquipment(),
        ),
      ],
    ),
  );
}

/// Which source wins when several provide the same data.
class SourcePriorityPage extends ConsumerWidget {
  const SourcePriorityPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SheetPage(
      asPage: true,
      title: context.l10n.dataSourcePriority,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            context.l10n.whenMultipleSourcesProvideThe,
            style: TextStyle(color: muted, fontSize: 11),
          ),
          ref
              .watch(sourcePriorityProvider)
              .when(
                loading: () => LinearProgressIndicator(),
                error: (e, _) => DataError(e),
                data: (groups) {
                  // Only providers with data here; all of them before any
                  // data exists, so the order can be set up front.
                  final withData =
                      ref.watch(providersWithDataProvider).valueOrNull ??
                      const <String>{};
                  List<String> shownOf(SourceGroup g) => [
                    for (final s in groups[g.name]!)
                      if (withData.isEmpty ||
                          withData.contains(canonicalProviderKey(s)))
                        s,
                  ];
                  return Column(
                    children: [
                      for (final group in SourceGroup.values)
                        if (shownOf(group) case final shown
                            when shown.length > 1) ...[
                          SectionLabel(switch (group) {
                            SourceGroup.sleep => context.l10n.sleepRecovery,
                            SourceGroup.activity =>
                              context.l10n.activitiesTraining,
                            SourceGroup.body => context.l10n.bodyWellness,
                          }),
                          ReorderableListView.builder(
                            key: ValueKey('priority-${group.name}'),
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: shown.length,
                            onReorderItem: (a, b) =>
                                runUiAction(context, () async {
                                  await ref
                                      .read(sourcePriorityProvider.notifier)
                                      .reorderShown(group, shown, a, b);
                                }),
                            itemBuilder: (c, i) {
                              final source = shown[i];
                              return Card(
                                key: ValueKey('${group.name}-$source'),
                                margin: EdgeInsets.only(bottom: 6),
                                child: ListTile(
                                  dense: true,
                                  leading: Text('${i + 1}'),
                                  title: Text(
                                    source == 'renpho'
                                        ? context.l10n.renphoScale
                                        : providerListName(source),
                                  ),
                                  trailing: ReorderableDragStartListener(
                                    index: i,
                                    child: const Icon(
                                      Icons.drag_handle,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                    ],
                  );
                },
              ),
          TextButton(
            onPressed: () => runUiAction(
              context,
              () => ref.read(sourcePriorityProvider.notifier).reset(),
            ),
            child: Text(context.l10n.resetToDefault),
          ),
        ],
      ),
    );
  }
}

/// Whether the plan goes onto the watch by itself (off by default), and
/// the coming week sent on request (17 Dec 2026). Shown with a platform
/// connected that takes workouts (Garmin, COROS).
class _WorkoutAutoSend extends ConsumerWidget {
  const _WorkoutAutoSend();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final senders = ref.watch(sendProvidersProvider).valueOrNull ?? const [];
    if (senders.isEmpty) return const SizedBox.shrink();
    final l = context.l10n;
    final names = senders.map((p) => p.label).join(', ');
    final auto = ref.watch(workoutAutoSendProvider).valueOrNull ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(l.workoutsToWatch),
        SwitchListTile(
          key: const ValueKey('workout-auto-send'),
          contentPadding: EdgeInsets.zero,
          title: Text(l.workoutAutoSend),
          subtitle: Text(
            l.workoutAutoSendHint(names),
            style: TextStyle(fontSize: 12, color: muted),
          ),
          value: auto,
          onChanged: (v) => runUiAction(
            context,
            () => ref.read(workoutAutoSendProvider.notifier).set(v),
          ),
        ),
        if (!auto)
          ListTile(
            key: const ValueKey('workout-send-week'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.watch_outlined),
            title: Text(l.workoutSendWeek),
            trailing: Icon(Icons.chevron_right, size: 20, color: muted),
            onTap: () => runUiAction(context, () async {
              final now = DateTime.now();
              final sent = await ref
                  .read(trainingPlanServiceProvider)
                  .deliverPlan(
                    'self',
                    to: senders,
                    until: DateTime(now.year, now.month, now.day + 7),
                  );
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                InfoPanel(content: Text(l.workoutSendWeekDone(sent))),
              );
            }),
          ),
      ],
    );
  }
}
