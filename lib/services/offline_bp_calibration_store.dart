import 'dart:convert';

import 'package:fjelia_core/services/hilo/offline_bp_calibration.dart';
import 'package:fjelia_core/utils/log.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _calibrationsKey = 'offline_bp_calibrations_v1';
const _afterSeriesKey = 'offline_bp_calibrate_after_series_v1';
const _changeTestsKey = 'offline_bp_change_tests_v1';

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

  /// When the measurements of each change test started, oldest first: the
  /// archive keeps their readings like any other.
  Future<List<OfflineBpChangeMark>> changeMarks() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(
        _changeTestsKey,
      );
      if (raw == null) return const [];
      return [
        for (final j in jsonDecode(raw) as List)
          (
            rest: DateTime.parse((j as Map)['rest'] as String),
            raised: DateTime.parse(j['raised'] as String),
          ),
      ];
    } catch (e) {
      log('[OfflineBp] change tests unreadable: $e');
      return const [];
    }
  }

  Future<void> addChangeMark(OfflineBpChangeMark mark) async {
    final all = [...await changeMarks(), mark];
    await (await SharedPreferences.getInstance()).setString(
      _changeTestsKey,
      jsonEncode([
        for (final m in all)
          {
            'rest': m.rest.toUtc().toIso8601String(),
            'raised': m.raised.toUtc().toIso8601String(),
          },
      ]),
    );
  }
}

/// Whether [bp]'s candidate is made a calibration: there is none yet, a
/// 24 h measurement ended ([afterSeries]), the last one expired or a check
/// drifted. Calibrating is never asked for; a valid calibration is not
/// renewed sooner, as a level chased from round to round was worse.
bool offlineBpAutoCalibrate(
  OfflineBpCalibrationStatus? status,
  OfflineBpCalibration? candidate, {
  required bool afterSeries,
  required DateTime now,
}) {
  if (candidate == null || status == null) return false;
  if (afterSeries) return true;
  final current = status.current;
  return current == null || current.expiredAt(now) || status.drifted;
}
