import 'dart:convert';

import 'package:fjelia_core/utils/log.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What an activity of one sport was last recorded with. [ecg] and [hr] are
/// null until the athlete chose: then they follow the paired devices.
class RecordSetup {
  const RecordSetup({
    this.gps = true,
    this.ecg,
    this.hr,
    this.bp = true,
    this.autoPause = false,
    this.autoLapKm,
    this.spoken = false,
  });

  RecordSetup.fromJson(Map<String, dynamic> j)
    : gps = j['gps'] as bool? ?? true,
      ecg = j['ecg'] as bool?,
      hr = j['hr'] as bool?,
      bp = j['bp'] as bool? ?? true,
      autoPause = j['auto_pause'] as bool? ?? false,
      autoLapKm = (j['auto_lap_km'] as num?)?.toInt(),
      spoken = j['spoken'] as bool? ?? false;

  final bool gps, bp, autoPause, spoken;

  /// Null: laps only by hand.
  final int? autoLapKm;
  final bool? ecg, hr;

  Map<String, dynamic> toJson() => {
    'gps': gps,
    'ecg': ecg,
    'hr': hr,
    'bp': bp,
    'auto_pause': autoPause,
    'auto_lap_km': autoLapKm,
    'spoken': spoken,
  };
}

/// The last recording's sport, and each sport's last setup.
typedef RecordSetups = ({String? sport, Map<String, RecordSetup> bySport});

const _key = 'record_setups_v1';

Future<RecordSetups> loadRecordSetups() async {
  try {
    final raw = (await SharedPreferences.getInstance()).getString(_key);
    if (raw != null) {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      return (
        sport: j['sport'] as String?,
        bySport: {
          for (final e in (j['sports'] as Map<String, dynamic>).entries)
            e.key: RecordSetup.fromJson(e.value as Map<String, dynamic>),
        },
      );
    }
  } catch (e) {
    log('[Record] last setup not readable: ${e.runtimeType}');
  }
  return (sport: null, bySport: const <String, RecordSetup>{});
}

/// Never stops a recording that just started: a failure is only logged.
Future<void> saveRecordSetups(RecordSetups setups) async {
  try {
    await (await SharedPreferences.getInstance()).setString(
      _key,
      jsonEncode({
        'sport': setups.sport,
        'sports': {
          for (final e in setups.bySport.entries) e.key: e.value.toJson(),
        },
      }),
    );
  } catch (e) {
    log('[Record] setup not kept: ${e.runtimeType}');
  }
}
