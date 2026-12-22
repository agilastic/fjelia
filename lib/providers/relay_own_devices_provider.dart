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

const _sentAtKey = 'sync_relay_own_sent_ms';
const _sentCountKey = 'sync_relay_own_sent_count';

/// Syncing with the own computer through the relay: how many changes are
/// going now, and when the last ones went.
class RelayOwnProgress {
  const RelayOwnProgress({this.sending, this.lastAt, this.lastCount = 0});

  /// Changes sent so far in the run under way; null when none is.
  final int? sending;
  final DateTime? lastAt;
  final int lastCount;
}

/// That [count] changes went to the own computer through the relay at
/// [at]: kept, so the app shows it after a background run too.
Future<void> recordRelayOwnSent(int count, DateTime at) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(_sentAtKey, at.millisecondsSinceEpoch);
  await prefs.setInt(_sentCountKey, count);
}

final relayOwnProgressProvider =
    NotifierProvider<RelayOwnProgressNotifier, RelayOwnProgress>(
      RelayOwnProgressNotifier.new,
    );

class RelayOwnProgressNotifier extends Notifier<RelayOwnProgress> {
  @override
  RelayOwnProgress build() {
    _load();
    return const RelayOwnProgress();
  }

  Future<void> _load() async {
    final SharedPreferences prefs;
    try {
      prefs = await SharedPreferences.getInstance();
    } on Object {
      return; // nothing kept to show
    }
    final at = prefs.getInt(_sentAtKey);
    if (at == null || state.sending != null || state.lastAt != null) return;
    state = RelayOwnProgress(
      lastAt: DateTime.fromMillisecondsSinceEpoch(at),
      lastCount: prefs.getInt(_sentCountKey) ?? 0,
    );
  }

  /// [sent] changes went so far in this run.
  void sending(int sent) => state = RelayOwnProgress(
    sending: sent,
    lastAt: state.lastAt,
    lastCount: state.lastCount,
  );

  /// The run ended: what went, if anything, is the last sent.
  Future<void> done() async {
    final sent = state.sending;
    if (sent == null) return;
    if (sent == 0) {
      state = RelayOwnProgress(
        lastAt: state.lastAt,
        lastCount: state.lastCount,
      );
      return;
    }
    final at = DateTime.now();
    state = RelayOwnProgress(lastAt: at, lastCount: sent);
    await recordRelayOwnSent(sent, at);
  }
}
