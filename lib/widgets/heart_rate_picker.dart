import 'dart:async';

import 'package:fjelia_core/models/training_device.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';
import '../services/ftms_device_service.dart';

/// How many devices the picker connects at once for their live pulse.
const heartRatePickerLive = 5;

/// Lets the user choose the heart-rate wearable for an activity (the H10,
/// the Ownoop strap, any Bluetooth heart-rate sensor), each with its live
/// pulse while the choice is open: [sensor] connects one. All are
/// disconnected again when it closes (the strap's realtime heart rate off).
Future<TrainingDevice?> chooseHeartRateDevice(
  BuildContext context, {
  required Future<List<TrainingDevice>> Function() scan,
  required IndoorHeartRateService Function() sensor,
  TrainingDevice? selected,
  String? note,
}) => showModalBottomSheet<TrainingDevice>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => HeartRatePicker(
    scan: scan,
    sensor: sensor,
    selected: selected,
    note: note,
  ),
);

class HeartRatePicker extends StatefulWidget {
  const HeartRatePicker({
    super.key,
    required this.scan,
    required this.sensor,
    this.selected,
    this.note,
  });
  final Future<List<TrainingDevice>> Function() scan;
  final IndoorHeartRateService Function() sensor;
  final TrainingDevice? selected;

  /// A line under the title, e.g. that the ECG needs the H10.
  final String? note;

  @override
  State<HeartRatePicker> createState() => _HeartRatePickerState();
}

class _HeartRatePickerState extends State<HeartRatePicker> {
  List<TrainingDevice>? devices;
  final bpm = <String, int>{};
  final failed = <String>{};
  final _sensors = <IndoorHeartRateService>[];
  final _subs = <StreamSubscription<Object?>>[];
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    List<TrainingDevice> found;
    try {
      found = await widget.scan();
    } catch (_) {
      found = const [];
    }
    if (_closed) return;
    setState(() => devices = found);
    for (final d in found.take(heartRatePickerLive)) {
      unawaited(_preview(d));
    }
  }

  Future<void> _preview(TrainingDevice d) async {
    final s = widget.sensor();
    _sensors.add(s);
    _subs.add(
      s.packets.listen(
        (p) {
          if (!_closed && mounted && p.bpm > 0) {
            setState(() => bpm[d.id] = p.bpm);
          }
        },
        onError: (Object _) {
          if (!_closed && mounted) setState(() => failed.add(d.id));
        },
      ),
    );
    try {
      await s.connect(d);
    } catch (_) {
      if (!_closed && mounted) setState(() => failed.add(d.id));
    }
  }

  @override
  void dispose() {
    _closed = true;
    for (final sub in _subs) {
      unawaited(sub.cancel());
    }
    for (final s in _sensors) {
      unawaited(s.dispose().catchError((Object _) {}));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final list = devices;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.manualChooseHr, style: theme.textTheme.titleMedium),
            if (widget.note case final note?)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(note, style: theme.textTheme.bodySmall),
              ),
            const SizedBox(height: 8),
            if (list == null)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 12),
                    Text(l.scanning),
                  ],
                ),
              )
            else if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l.noDevicesFoundTapTo),
              )
            else
              for (final d in list)
                ListTile(
                  key: ValueKey('hr-pick-${d.id}'),
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.favorite_rounded,
                    color: bpm.containsKey(d.id)
                        ? theme.colorScheme.error
                        : theme.disabledColor,
                  ),
                  title: Text(d.name),
                  subtitle: Text(
                    bpm[d.id] != null
                        ? l.hrPickerLive(bpm[d.id]!)
                        : failed.contains(d.id)
                        ? l.hrPickerNoSignal
                        : list.indexOf(d) < heartRatePickerLive
                        ? l.recordingConnecting
                        : '',
                    key: ValueKey('hr-pick-live-${d.id}'),
                  ),
                  trailing: widget.selected?.id == d.id
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.pop(context, d),
                ),
          ],
        ),
      ),
    );
  }
}
