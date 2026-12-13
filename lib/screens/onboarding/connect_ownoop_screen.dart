import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/ownoop_pulse_schedule_provider.dart';
import '../../providers/ownoop_provider.dart';
import '../../widgets/app_widgets.dart';
import 'onboarding_widgets.dart';

const ownoopConnectionLabel = 'Ownoop';

class ConnectOwnoopScreen extends ConsumerStatefulWidget {
  const ConnectOwnoopScreen({super.key});
  @override
  ConsumerState<ConnectOwnoopScreen> createState() =>
      _ConnectOwnoopScreenState();
}

class _ConnectOwnoopScreenState extends ConsumerState<ConnectOwnoopScreen> {
  List<OwnoopDevice> devices = [];
  bool working = false, failed = false, scanned = false;

  /// A second-hand strap: let it forget its history instead of importing it.
  bool clearOnPair = false, cleared = false;

  Future<void> run(Future<void> Function() action) async {
    setState(() {
      working = true;
      failed = false;
    });
    try {
      await action();
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => working = false);
    }
  }

  Future<void> scan() => run(() async {
    final found = await ref.read(ownoopActionsProvider).scan();
    if (mounted) {
      setState(() {
        devices = found;
        scanned = true;
      });
    }
  });

  Future<void> sync(OwnoopDevice device) {
    cleared = false;
    return run(() => ref.read(ownoopActionsProvider).sync(device));
  }

  Future<void> clear(OwnoopDevice device) {
    cleared = true;
    return run(() => ref.read(ownoopActionsProvider).clearStrap(device));
  }

  Future<void> confirmClear(OwnoopDevice device) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.ownoopClearStrapConfirm),
        content: Text(l10n.ownoopClearStrapHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.clear),
          ),
        ],
      ),
    );
    if (ok == true && mounted) await clear(device);
  }

  /// Up to which date and time the data on this phone came from someone
  /// else; then deletes it after asking.
  Future<void> deleteOlder() async {
    final l10n = context.l10n;
    final now = DateTime.now();
    final day = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: now,
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
    );
    if (time == null || !mounted) return;
    final cutoff = DateTime(
      day.year,
      day.month,
      day.day,
      time.hour,
      time.minute,
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.ownoopDeleteOlderConfirm(
            DateFormat.yMMMd().add_jm().format(cutoff),
          ),
        ),
        content: Text(l10n.ownoopDeleteOlderHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    var removed = 0;
    await run(() async {
      removed = await ref.read(ownoopActionsProvider).deleteBefore(cutoff);
    });
    if (mounted && !failed) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.ownoopDeletedOlder(removed))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final paired = ref.watch(ownoopPairedProvider).valueOrNull;
    final state =
        ref.watch(ownoopStateProvider).valueOrNull ?? const OwnoopSyncState();
    final lastSync = ref.watch(ownoopLastSyncProvider).valueOrNull;
    final busy = working || state.busy;
    final live =
        state.phase == OwnoopPhase.connecting ||
        state.phase == OwnoopPhase.syncing;
    return SheetPage(
      asPage: true,
      title: ownoopConnectionLabel,
      child: ListView(
        padding: const EdgeInsets.all(28),
        children: [
          OnboardingDeviceHeader(
            icon: Icons.bluetooth_rounded,
            color: mint,
            title: ownoopConnectionLabel,
            subtitle: paired == null ? l10n.ownoopBleIntro : '',
          ),
          if (paired == null) ...[
            const SizedBox(height: 12),
            Text(l10n.ownoopPairingHint, style: TextStyle(color: muted)),
            const SizedBox(height: 16),
            _WhoopWarning(
              title: l10n.ownoopWhoopWarnTitle,
              body: l10n.ownoopWhoopWarnBody,
              firmware: l10n.ownoopWhoopWarnFirmware,
            ),
          ],
          const SizedBox(height: 20),
          if (paired != null) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.bluetooth_connected, color: mint),
              title: Text(paired.displayName),
              subtitle: Text(
                paired.family == DeviceFamily.ownoop4
                    ? 'Ownoop 4.0'
                    : 'Ownoop 5.0 / MG',
              ),
              trailing: TextButton(
                onPressed: busy
                    ? null
                    : () => run(() => ref.read(ownoopActionsProvider).forget()),
                child: Text(l10n.forget),
              ),
            ),
            if (lastSync != null)
              Text(
                l10n.ownoopLastSync(
                  DateFormat.yMMMd().add_jm().format(lastSync.toLocal()),
                ),
              ),
            // The strap's pulse wave in short windows, day and night: what
            // its blood pressure learns from and is shown with.
            Builder(
              builder: (context) {
                final pulse = ref.watch(ownoopPulseProvider);
                return SwitchListTile(
                  key: const ValueKey('ownoop-247'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.bpOwnoop247),
                  subtitle: Text(
                    pulse.active
                        ? l10n.bpOwnoop247Next(
                            TimeOfDay.fromDateTime(pulse.next!).format(context),
                          )
                        : l10n.bpOwnoop247Hint,
                  ),
                  value: pulse.active,
                  onChanged: (on) => on
                      ? ref.read(ownoopPulseProvider.notifier).start()
                      : ref.read(ownoopPulseProvider.notifier).stop(),
                );
              },
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: busy ? null : () => sync(paired),
              icon: const Icon(Icons.sync),
              label: Text(l10n.ownoopSyncNow),
            ),
            TextButton.icon(
              onPressed: busy ? null : () => confirmClear(paired),
              icon: const Icon(Icons.delete_sweep_outlined),
              label: Text(l10n.ownoopClearStrap),
            ),
            TextButton.icon(
              onPressed: busy ? null : deleteOlder,
              icon: const Icon(Icons.history_toggle_off),
              label: Text(l10n.ownoopDeleteOlder),
            ),
          ],
          if (state.busy) ...[
            const SizedBox(height: 16),
            const LinearProgressIndicator(),
            const SizedBox(height: 8),
          ],
          if (state.phase != OwnoopPhase.idle)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(switch (state.phase) {
                OwnoopPhase.scanning => l10n.ownoopScanning,
                OwnoopPhase.connecting => l10n.ownoopConnecting,
                OwnoopPhase.syncing =>
                  cleared
                      ? l10n.ownoopClearProgress(state.frames)
                      : l10n.ownoopSyncProgress(state.frames, state.samples),
                OwnoopPhase.complete =>
                  cleared
                      ? l10n.ownoopClearComplete(state.frames)
                      : l10n.ownoopSyncComplete(state.frames, state.samples),
                OwnoopPhase.failed => l10n.ownoopSyncError,
                OwnoopPhase.idle => '',
              }),
            ),
          if (live && state.heartRate != null)
            Text(
              '${state.heartRate} bpm',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          if (state.battery != null) Text(l10n.ownoopBattery(state.battery!)),
          if (live && state.rrMs.isNotEmpty)
            Text('RR · ${state.rrMs.map((r) => r.round()).join(' / ')} ms'),
          if (state.busy)
            TextButton(
              onPressed: () => ref.read(ownoopActionsProvider).cancel(),
              child: Text(l10n.cancel),
            ),
          if (failed && state.phase != OwnoopPhase.failed)
            Text(
              l10n.ownoopSyncError,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: busy ? null : scan,
            icon: const Icon(Icons.bluetooth_searching),
            label: Text(l10n.ownoopScan),
          ),
          if (scanned && devices.isEmpty) Text(l10n.ownoopNoDevices),
          if (devices.isNotEmpty)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: clearOnPair,
              onChanged: busy
                  ? null
                  : (value) => setState(() => clearOnPair = value),
              title: Text(l10n.ownoopClearOnPair),
              subtitle: Text(l10n.ownoopClearStrapHint),
            ),
          for (final device in devices)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(device.displayName),
              subtitle: Text('${device.rssi} dBm'),
              trailing: const Icon(Icons.chevron_right),
              onTap: busy
                  ? null
                  : () => clearOnPair ? clear(device) : sync(device),
            ),
        ],
      ),
    );
  }
}

/// A bordered caution card shown while pairing: do not reconnect the strap to
/// the official WHOOP app, which can push firmware that blocks offline access.
class _WhoopWarning extends StatelessWidget {
  const _WhoopWarning({
    required this.title,
    required this.body,
    required this.firmware,
  });
  final String title, body, firmware;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFB5651D);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        border: Border.all(color: accent, width: 1.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, color: accent),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(body, style: const TextStyle(height: 1.4)),
          const SizedBox(height: 12),
          Text(
            firmware,
            style: TextStyle(color: muted, height: 1.4, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
