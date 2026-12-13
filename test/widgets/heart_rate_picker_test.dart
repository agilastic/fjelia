import 'dart:async';

import 'package:fjelia/l10n/app_localizations.dart';
import 'package:fjelia/services/ftms_device_service.dart';
import 'package:fjelia/widgets/heart_rate_picker.dart';
import 'package:fjelia_core/models/spot_hrv.dart' show H10HeartRatePacket;
import 'package:fjelia_core/models/training_device.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Sensor implements IndoorHeartRateService {
  _Sensor(this.beats);
  final Map<String, int> beats;
  final _c = StreamController<H10HeartRatePacket>.broadcast();
  static final disposed = <String>[];
  String? id;
  @override
  Stream<H10HeartRatePacket> get packets => _c.stream;
  @override
  Future<void> connect(TrainingDevice device) async {
    id = device.id;
    final bpm = beats[device.id];
    if (bpm == null) throw StateError('no signal');
    scheduleMicrotask(() => _c.add(H10HeartRatePacket(bpm, const [], true)));
  }

  @override
  Future<void> dispose() async {
    disposed.add(id ?? '?');
    await _c.close();
  }
}

/// Choosing the heart-rate wearable for an activity: each shows its live
/// pulse while the choice is open; closing disconnects them all.
void main() {
  const h10 = TrainingDevice(id: 'h10', name: 'Polar H10 1C4BC83B');
  const strap = TrainingDevice(id: 'ownoop:s', name: 'Ownoop 5.0');
  const other = TrainingDevice(id: 'x', name: 'Other HR');

  Future<TrainingDevice?> open(WidgetTester tester) async {
    _Sensor.disposed.clear();
    TrainingDevice? picked;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => picked = await chooseHeartRateDevice(
              context,
              scan: () async => [strap, h10, other],
              sensor: () => _Sensor({'ownoop:s': 71, 'h10': 64}),
              selected: h10,
            ),
            child: const Text('pick'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('pick'));
    await tester.pumpAndSettle();
    return picked;
  }

  testWidgets('each wearable shows its live pulse; one without says so', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('Ownoop 5.0'), findsOneWidget);
    expect(find.text('71 bpm'), findsOneWidget);
    expect(find.text('64 bpm'), findsOneWidget);
    expect(find.text('No pulse'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('hr-pick-h10')),
        matching: find.byIcon(Icons.check_rounded),
      ),
      findsOneWidget,
      reason: 'the chosen one is marked',
    );
  });

  testWidgets('choosing returns the device and disconnects all previews', (
    tester,
  ) async {
    TrainingDevice? picked;
    _Sensor.disposed.clear();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => picked = await chooseHeartRateDevice(
              context,
              scan: () async => [strap, h10, other],
              sensor: () => _Sensor({'ownoop:s': 71, 'h10': 64}),
            ),
            child: const Text('pick'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('pick'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('hr-pick-ownoop:s')));
    await tester.pumpAndSettle();
    expect(picked?.id, 'ownoop:s');
    expect(_Sensor.disposed.toSet(), {'ownoop:s', 'h10', 'x'});
  });
}
