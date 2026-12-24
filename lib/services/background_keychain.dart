import 'dart:io' show Platform;

import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The keychain for what is needed with the phone locked: live tracking's
/// token, the relay's keys, the platforms' tokens. The plugin's default
/// entries can be read only while the phone is unlocked, so every send and
/// sync behind the lock screen failed (24 Dec 2026). These are readable after
/// the first unlock since the phone was switched on.
///
/// An entry saved before moves here with its first read while unlocked.
/// Locked, that read throws, as before: it must never look like "no entry",
/// or a new identity would be made in place of the stored one.
class BackgroundKeychain {
  const BackgroundKeychain();

  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
    mOptions: MacOsOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  /// Where the entries were. Asked too: [_storage] does not find those an
  /// older version of the plugin wrote.
  static const _before = FlutterSecureStorage();

  static bool get _moves => Platform.isIOS || Platform.isMacOS;

  static String _mark(String key) => '$key.after_first_unlock';
  static String _copy(String key) => '$key.moving';

  /// The keys known to be moved.
  static final _moved = <String>{};

  /// As after an app start.
  @visibleForTesting
  static void restart() => _moved.clear();

  /// One thing at a time per key: a move must not write an old value over a
  /// token renewed meanwhile.
  static final _queue = <String, Future<void>>{};

  static Future<T> _inTurn<T>(String key, Future<T> Function() action) {
    final running = _queue[key];
    final result = running == null ? action() : running.then((_) => action());
    late final Future<void> done;
    void finished() {
      if (identical(_queue[key], done)) _queue.remove(key);
    }

    done = result.then<void>(
      (_) => finished(),
      onError: (Object _) => finished(),
    );
    _queue[key] = done;
    return result;
  }

  Future<String?> read({required String key}) => _inTurn(key, () async {
    if (!_moves || _moved.contains(key)) return _storage.read(key: key);
    final value =
        await _storage.read(key: key) ??
        await _before.read(key: key) ??
        // A move cut short.
        await _storage.read(key: _copy(key));
    if (value != null) await _move(key, value);
    return value;
  });

  Future<void> write({required String key, required String? value}) {
    if (value == null) return delete(key: key);
    return _inTurn(key, () async {
      if (!_moves || _moved.contains(key)) {
        return _storage.write(key: key, value: value);
      }
      await _replace(key, value);
    });
  }

  Future<void> delete({required String key}) => _inTurn(key, () async {
    await _storage.delete(key: key);
    if (_moves) await _storage.delete(key: _copy(key));
  });

  /// Moves an entry just read; a failure leaves it for the next read.
  static Future<void> _move(String key, String value) async {
    try {
      if (await _storage.read(key: _mark(key)) != null) {
        _moved.add(key);
        return;
      }
      await _replace(key, value);
    } catch (e) {
      log('[Keychain] $key moves later: ${e.runtimeType}');
    }
  }

  /// The old entry has to go before the new one can be written; the copy
  /// holds the value in between.
  static Future<void> _replace(String key, String value) async {
    await _storage.write(key: _copy(key), value: value);
    await _storage.delete(key: key);
    await _storage.write(key: key, value: value);
    await _storage.write(key: _mark(key), value: '1');
    _moved.add(key);
    await _storage.delete(key: _copy(key));
  }
}
