import 'dart:async';

import 'package:fjelia_core/utils/log.dart';

/// Developer builds only: logs when the UI's isolate was blocked, so a
/// stutter can be matched with the log lines around it ("[Stall]").
/// A timer that should fire every [tick] and came [limit] or more late
/// means nothing else could run meanwhile, frames included.
class StallWatch {
  StallWatch._();

  static Timer? _timer;

  static const tick = Duration(milliseconds: 50);
  static const limit = Duration(milliseconds: 150);

  static void start() {
    if (_timer != null) return;
    final clock = Stopwatch()..start();
    var last = clock.elapsed;
    _timer = Timer.periodic(tick, (_) {
      final now = clock.elapsed;
      final late = now - last - tick;
      last = now;
      if (late >= limit) log('[Stall] UI blocked ${late.inMilliseconds} ms');
    });
  }
}
