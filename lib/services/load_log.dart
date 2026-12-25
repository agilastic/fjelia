import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/services.dart';

/// What the app cost since it started, as iOS counts it.
typedef LoadSample = ({
  DateTime at,

  /// Processor time used, and how often the app woke the processor.
  double cpuSeconds,
  int wakeups,
  int memoryMb,

  /// `nominal`, `fair`, `serious` or `critical`: how warm the phone is.
  String thermal,

  /// In percent; null when iOS does not say.
  int? battery,
  bool charging,
});

/// A record of the app's own load, to find out afterwards why the phone got
/// warm or the battery went down: measured every ten seconds, one line a
/// minute in a file on the phone (`load_log.csv`). It holds no health data
/// and is never sent. While iOS suspends the app nothing runs, and the next
/// line covers the gap.
class LoadLog {
  LoadLog({
    required this.file,
    required this.context,
    Future<LoadSample?> Function()? read,
    this.maxBytes = 1000 * 1000,
  }) : _read = read ?? _native;

  final Future<File> Function() file;

  /// What the app is doing, e.g. `resumed rec:rowing bg:activity`.
  final String Function() context;
  final Future<LoadSample?> Function() _read;

  /// Beyond this the file starts anew; the one before is kept (`.old`).
  final int maxBytes;

  static const every = Duration(seconds: 10);
  static const perLine = 6;
  static const header =
      'time;seconds;cpu_avg;cpu_max;wakeups_per_s;memory_mb;thermal;'
      'battery;charging;context';

  static const _channel = MethodChannel('fjelia/load');

  Timer? _timer;
  LoadSample? _lineStart, _last;
  double _max = 0;
  int _count = 0;
  bool _busy = false;

  void start() {
    _timer ??= Timer.periodic(every, (_) => unawaited(sample()));
    unawaited(sample());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  static Future<LoadSample?> _native() async {
    final Map<Object?, Object?>? m;
    try {
      m = await _channel.invokeMethod<Map<Object?, Object?>>('read');
    } on MissingPluginException {
      return null;
    }
    if (m == null) return null;
    final battery = (m['battery'] as num?)?.toDouble() ?? -1;
    return (
      at: DateTime.now(),
      cpuSeconds: (m['cpu'] as num).toDouble(),
      wakeups: (m['wakeups'] as num).toInt(),
      memoryMb: ((m['memory'] as num) / 1e6).round(),
      thermal: m['thermal'] as String,
      battery: battery < 0 ? null : (battery * 100).round(),
      charging: m['charging'] as bool,
    );
  }

  static double _percent(LoadSample from, LoadSample to) {
    final ms = to.at.difference(from.at).inMilliseconds;
    return ms <= 0 ? 0 : (to.cpuSeconds - from.cpuSeconds) / ms * 100000;
  }

  /// One measurement; every [perLine]th writes the line. A failure is only
  /// logged: nothing depends on it.
  Future<void> sample() async {
    if (_busy) return;
    _busy = true;
    try {
      final now = await _read();
      if (now == null) return stop();
      final start = _lineStart, last = _last;
      _last = now;
      if (start == null || last == null) {
        _lineStart = now;
        return;
      }
      _max = math.max(_max, _percent(last, now));
      if (++_count < perLine) return;
      final seconds = now.at.difference(start.at).inMilliseconds / 1000;
      final average = _percent(start, now);
      final wakeups = seconds <= 0
          ? 0
          : (now.wakeups - start.wakeups) / seconds;
      final what = context();
      final line = [
        now.at.toIso8601String().substring(0, 19),
        seconds.round(),
        average.toStringAsFixed(1),
        _max.toStringAsFixed(0),
        wakeups.toStringAsFixed(0),
        now.memoryMb,
        now.thermal,
        now.battery ?? '',
        now.charging ? 1 : 0,
        what,
      ].join(';');
      if (average >= 50 ||
          const {'serious', 'critical'}.contains(now.thermal)) {
        log(
          '[Load] cpu ${average.round()} % (max ${_max.round()}), '
          '${now.memoryMb} MB, ${now.thermal}, $what',
        );
      }
      _lineStart = now;
      _count = 0;
      _max = 0;
      await _write(line);
    } catch (e) {
      log('[Load] not recorded: ${e.runtimeType}');
    } finally {
      _busy = false;
    }
  }

  Future<void> _write(String line) async {
    final f = await file();
    var fresh = !await f.exists();
    if (!fresh && await f.length() > maxBytes) {
      await f.rename('${f.path}.old');
      fresh = true;
    }
    await f.parent.create(recursive: true);
    await f.writeAsString(
      '${fresh ? '$header\n' : ''}$line\n',
      mode: FileMode.append,
    );
  }
}
