import 'package:fjelia_views/fjelia_views.dart' show PowerCurve, loadPowerCurve;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database_provider.dart';
import 'day_data_provider.dart';

/// The best ride power per duration, this year and last: the same curve as
/// the computer's Analysis (fjelia_views).
final powerCurveProvider = FutureProvider<PowerCurve>((ref) {
  ref.watch(syncStatusListenerProvider);
  return loadPowerCurve(ref.watch(databaseProvider));
});
