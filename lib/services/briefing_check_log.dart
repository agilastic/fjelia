import 'dart:convert';
import 'dart:io';

import 'package:fjelia_core/services/briefing_check.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:path_provider/path_provider.dart';

/// The briefing check's results of the last 30 days, for the Debug tab: each
/// marker with its value, normal range and status, the triggers, the
/// decision and the facts a model got. Kept on the device only; a result
/// equal to the one before it for the same period is not kept again.
class BriefingCheckLog {
  BriefingCheckLog({Future<Directory> Function()? directory})
    : _directory = directory ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _directory;

  static const days = 30;

  Future<File> _file() async =>
      File('${(await _directory()).path}/briefing_checks_v1.json');

  /// Newest first.
  Future<List<Map<String, Object?>>> entries() async {
    try {
      final f = await _file();
      if (!await f.exists()) return const [];
      final list = jsonDecode(await f.readAsString()) as List;
      return [
        for (final e in list.reversed) (e as Map).cast<String, Object?>(),
      ];
    } catch (e) {
      log('[BriefingCheck] log unreadable: $e');
      return const [];
    }
  }

  Future<void> record(
    String period,
    BriefingCheck check,
    ({bool show, String verdict}) decision,
    BriefingFacts? facts,
  ) async {
    try {
      final f = await _file();
      final list = await f.exists()
          ? (jsonDecode(await f.readAsString()) as List)
                .cast<Map<String, Object?>>()
          : <Map<String, Object?>>[];
      final entry = <String, Object?>{
        'at': check.at.toIso8601String(),
        'period': period,
        'show': decision.show,
        'verdict': decision.verdict,
        'facts': facts?.toLine(),
        'check': check.toJson()..remove('at'),
      };
      String same(Map<String, Object?> e) => jsonEncode({...e}..remove('at'));
      final last = list.lastWhere(
        (e) => e['period'] == period,
        orElse: () => const {},
      );
      final day = check.at.toIso8601String().substring(0, 10);
      final lastDay = (last['at'] as String?)?.substring(0, 10);
      if (last.isNotEmpty && lastDay == day && same(last) == same(entry)) {
        return;
      }
      final cutoff = check.at.subtract(const Duration(days: days));
      list
        ..removeWhere(
          (e) =>
              DateTime.tryParse(e['at'] as String? ?? '')?.isBefore(cutoff) ??
              true,
        )
        ..add(entry);
      await f.writeAsString(jsonEncode(list));
    } catch (e) {
      log('[BriefingCheck] log not written: $e');
    }
  }
}
