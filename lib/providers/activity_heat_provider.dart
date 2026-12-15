import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fjelia_views/fjelia_views.dart';

import 'database_provider.dart';

/// The weather of an activity, as fjelia_views' loadActivityWeather finds
/// it: the same as on the computer.
final activityHeatDetailsProvider =
    FutureProvider.family<ActivityWeather, String>(
      (ref, id) => loadActivityWeather(ref.watch(databaseProvider), id),
    );
