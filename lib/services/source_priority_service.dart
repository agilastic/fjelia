import 'dart:async';
import 'dart:convert';

import 'package:fjelia_core/services/source_priority.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:fjelia_core/services/source_priority.dart';

const _storage = FlutterSecureStorage();
const _key = 'source_priority_v3';

/// A copy of the order that can be read while the phone is locked: the
/// keychain entry cannot, and the strap's around-the-clock syncs run then.
const sourcePriorityCopyKey = 'source_priority_copy';

/// Saved priority list for [group] (defaults if never customised). Locked,
/// the copy of the last unlocked read stands in.
Future<List<String>> priorityForGroup(SourceGroup group) async {
  final raw = await _savedPriorities();
  if (raw != null) {
    final saved = jsonDecode(raw) as Map<String, dynamic>;
    final list = (saved[group.name] as List?)?.cast<String>();
    if (list != null && list.isNotEmpty) return list;
  }
  return defaultSourcePriorities[group.name]!;
}

Future<String?> _savedPriorities() async {
  final String? raw;
  try {
    raw = await _storage.read(key: _key);
  } on PlatformException catch (e) {
    log('[Priority] keychain not readable (${e.code}): the copy stands in');
    return _copy();
  }
  // Only for later: a read never waits for the copy or fails with it.
  unawaited(_keepCopy(raw));
  return raw;
}

Future<String?> _copy() async {
  try {
    return (await SharedPreferences.getInstance()).getString(
      sourcePriorityCopyKey,
    );
  } catch (e) {
    log('[Priority] copy not readable: ${e.runtimeType}');
    return null;
  }
}

Future<void> _keepCopy(String? raw) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    if (raw == prefs.getString(sourcePriorityCopyKey)) return;
    raw == null
        ? await prefs.remove(sourcePriorityCopyKey)
        : await prefs.setString(sourcePriorityCopyKey, raw);
  } catch (e) {
    log('[Priority] copy not kept: ${e.runtimeType}');
  }
}
