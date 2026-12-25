import 'dart:async';

import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:flutter/widgets.dart' show AppLifecycleListener;

import 'package:fjelia_core/utils/log.dart';
import 'package:fjelia_data/series_pack.dart' show onSeriesUnpacked;

/// Developer builds only: logs when the UI's isolate was blocked, so a
/// stutter can be matched with the log lines around it ("[Stall]"), and
/// every 10 s which readers unpacked activity series on it, by time
/// ("[Unpack]"): the reading code, from the async stack.
class StallWatch {
  StallWatch._();

  static AppLifecycleListener? _lifecycle;
  static final _timers = <Timer>[];

  static const tick = Duration(milliseconds: 50);
  static const limit = Duration(milliseconds: 150);

  static final _byCaller = <String, (int, Duration)>{};

  static void start() {
    if (_lifecycle != null) return;
    // Frames over 16.7 ms, per second: where the time went, the UI's
    // build or the GPU's raster ("[Frames]"); a scroll that lags with an
    // idle UI isolate is the raster's.
    var frames = 0, slow = 0, worstBuild = 0, worstRaster = 0;
    SchedulerBinding.instance.addTimingsCallback((timings) {
      for (final t in timings) {
        frames++;
        final build = t.buildDuration.inMilliseconds;
        final raster = t.rasterDuration.inMilliseconds;
        if (t.totalSpan.inMicroseconds > 16700) slow++;
        if (build > worstBuild) worstBuild = build;
        if (raster > worstRaster) worstRaster = raster;
      }
    });
    void perSecond(Timer _) {
      if (slow > 0) {
        log(
          '[Frames] $slow of $frames slow, worst build $worstBuild ms, '
          'raster $worstRaster ms',
        );
      }
      frames = slow = worstBuild = worstRaster = 0;
    }

    onSeriesUnpacked = (took) {
      final caller = _callerOf(StackTrace.current);
      final (n, sum) = _byCaller[caller] ?? (0, Duration.zero);
      _byCaller[caller] = (n + 1, sum + took);
    };
    void perTenSeconds(Timer _) {
      if (_byCaller.isEmpty) return;
      final top = _byCaller.entries.toList()
        ..sort((a, b) => b.value.$2.compareTo(a.value.$2));
      for (final e in top.take(6)) {
        log(
          '[Unpack] ${e.value.$2.inMilliseconds} ms, ${e.value.$1} rows: '
          '${e.key}',
        );
      }
      _byCaller.clear();
    }

    // Only in front: a recording keeps the app running with the phone locked
    // for hours, and twenty wake-ups a second would count as its own use of
    // the battery.
    void watch() {
      if (_timers.isNotEmpty) return;
      final clock = Stopwatch()..start();
      var last = clock.elapsed;
      _timers.addAll([
        Timer.periodic(tick, (_) {
          final now = clock.elapsed;
          final late = now - last - tick;
          last = now;
          if (late >= limit) {
            log('[Stall] UI blocked ${late.inMilliseconds} ms');
          }
        }),
        Timer.periodic(const Duration(seconds: 1), perSecond),
        Timer.periodic(const Duration(seconds: 10), perTenSeconds),
      ]);
    }

    void rest() {
      for (final t in _timers) {
        t.cancel();
      }
      _timers.clear();
    }

    _lifecycle = AppLifecycleListener(onShow: watch, onHide: rest);
    watch();
  }

  /// The first frames of app code (not the database's own) in [trace].
  static String _callerOf(StackTrace trace) {
    final frames = [
      for (final line in trace.toString().split('\n'))
        if ((line.contains('package:fjelia') ||
                line.contains('package:fjelia_views') ||
                line.contains('package:fjelia_core')) &&
            !line.contains('fjelia_data/') &&
            !line.contains('stall_watch.dart'))
          line
              .replaceFirst(RegExp(r'^#\d+\s+'), '')
              .replaceAll(RegExp(r'package:[a-z_]+/'), '')
              .trim(),
    ];
    return frames.isEmpty ? '(unknown)' : frames.take(3).join(' <- ');
  }
}
