import 'dart:convert';

import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _calibrationsKey = 'offline_bp_calibrations_v1';
const _afterSeriesKey = 'offline_bp_calibrate_after_series_v1';

/// The offline calibrations, kept on this phone: each a frozen model
/// ([OfflineBpCalibration]), oldest first. Estimates after a calibration
/// come from it, so the list only grows.
class OfflineBpCalibrationStore {
  const OfflineBpCalibrationStore();

  Future<List<OfflineBpCalibration>> load() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(
        _calibrationsKey,
      );
      if (raw == null) return const [];
      return [
        for (final j in jsonDecode(raw) as List)
          OfflineBpCalibration.fromJson((j as Map).cast<String, dynamic>()),
      ]..sort((a, b) => a.at.compareTo(b.at));
    } catch (e) {
      log('[OfflineBp] calibrations unreadable: $e');
      return const [];
    }
  }

  Future<void> add(OfflineBpCalibration calibration) async {
    final all = [
      for (final c in await load())
        if (c.at != calibration.at) c,
      calibration,
    ]..sort((a, b) => a.at.compareTo(b.at));
    await (await SharedPreferences.getInstance()).setString(
      _calibrationsKey,
      jsonEncode([for (final c in all) c.toJson()]),
    );
    log(
      '[OfflineBp] calibrated at ${calibration.at.toIso8601String()} '
      'from ${calibration.rounds} rounds',
    );
  }

  /// A finished 24 h measurement is a calibration: made as soon as its
  /// rounds are in the archive.
  Future<bool> calibrateAfterSeries() async =>
      (await SharedPreferences.getInstance()).getBool(_afterSeriesKey) ?? false;

  Future<void> setCalibrateAfterSeries(bool on) async {
    final prefs = await SharedPreferences.getInstance();
    on
        ? await prefs.setBool(_afterSeriesKey, true)
        : await prefs.remove(_afterSeriesKey);
  }
}

/// Whether [bp]'s candidate is made a calibration without asking: after a
/// 24 h measurement ([afterSeries]), or when the last one expired or a
/// check drifted. The first calibration otherwise waits for the person.
bool offlineBpAutoCalibrate(
  OfflineBpCalibrationStatus? status,
  OfflineBpCalibration? candidate, {
  required bool afterSeries,
  required DateTime now,
}) {
  if (candidate == null || status == null) return false;
  if (afterSeries) return true;
  final current = status.current;
  return current != null && (current.expiredAt(now) || status.drifted);
}
