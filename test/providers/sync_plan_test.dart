import 'package:fjelia/providers/sync_provider.dart';
import 'package:flutter_test/flutter_test.dart';

/// A sync without a network (flight mode) does not stop: only what needs a
/// network is left out.
void main() {
  test('offline, the devices, Apple Health and the phone go on', () {
    final p = syncPlan(online: false, hiloPaired: true);
    expect(p.onlineServices, isFalse);
    expect(p.historyDownload, isFalse);
    expect(p.aktiiaCloud, isFalse);
    expect(p.hiloBluetooth, isTrue);
    expect(p.appleHealth, isTrue);
    expect(p.onPhone, isTrue);
  });

  test('online, everything runs; the cloud only without the bracelet', () {
    final paired = syncPlan(online: true, hiloPaired: true);
    expect(paired.onlineServices, isTrue);
    expect(paired.hiloBluetooth, isTrue);
    expect(paired.aktiiaCloud, isFalse);
    final cloud = syncPlan(online: true, hiloPaired: false);
    expect(cloud.aktiiaCloud, isTrue);
    expect(cloud.hiloBluetooth, isFalse);
  });

  test('offline without the bracelet, nothing of Hilo is tried', () {
    final p = syncPlan(online: false, hiloPaired: false);
    expect(p.hiloBluetooth, isFalse);
    expect(p.aktiiaCloud, isFalse);
    expect(p.appleHealth, isTrue);
  });
}
