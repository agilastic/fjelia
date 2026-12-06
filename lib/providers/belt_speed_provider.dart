import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/belt_speed_camera.dart';

final beltSpeedCameraProvider = Provider((ref) => const BeltSpeedCamera());

final beltSpeedAvailableProvider = FutureProvider(
  (ref) => ref.watch(beltSpeedCameraProvider).available(),
);
