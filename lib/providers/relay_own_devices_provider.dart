import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _key = 'sync_relay_own_devices';

/// Whether this person's training also goes to their own computer through
/// the relay while it is not on the same network (on unless turned off).
/// Read where the relay runs, also in the background.
Future<bool> relayOwnDevices() async =>
    (await SharedPreferences.getInstance()).getBool(_key) ?? true;

final relayOwnDevicesProvider =
    AsyncNotifierProvider<RelayOwnDevicesNotifier, bool>(
      RelayOwnDevicesNotifier.new,
    );

class RelayOwnDevicesNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() => relayOwnDevices();

  Future<void> set(bool value) async {
    await (await SharedPreferences.getInstance()).setBool(_key, value);
    state = AsyncData(value);
  }
}
