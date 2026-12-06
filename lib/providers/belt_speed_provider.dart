import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/belt_speed_prototype.dart';

final beltSpeedPrototypeProvider = Provider(
  (ref) => const BeltSpeedPrototype(),
);

final beltSpeedAvailableProvider = FutureProvider(
  (ref) => ref.watch(beltSpeedPrototypeProvider).available(),
);
