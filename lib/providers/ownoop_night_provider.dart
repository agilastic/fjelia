import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fjelia_core/services/ownoop_night_hrv.dart';

import '../services/ownoop_history_store.dart';
import 'day_data_provider.dart';

/// Retain per-source values even when a higher-priority source wins the summary.
/// Archive decoding runs in an isolate; sync refreshes only at transfer end.
final ownoopNightMetricsProvider = FutureProvider<List<OwnoopNight>>((
  ref,
) async {
  ref.watch(syncStatusListenerProvider);
  return readOwnoopNights(await ownoopHistoryDirectory());
});
