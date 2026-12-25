import 'dart:io';

import 'package:fjelia/services/load_log.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('load_log'));
  tearDown(() => dir.deleteSync(recursive: true));

  LoadLog make({int maxBytes = 1000000}) {
    var i = 0;
    return LoadLog(
      file: () async => File('${dir.path}/load_log.csv'),
      context: () => 'resumed rec:rowing',
      maxBytes: maxBytes,
      // Ten seconds apart, one second of processor time each, the third
      // four; twenty wake-ups each.
      read: () async {
        final n = i++;
        return (
          at: DateTime(2026, 1, 1, 12).add(Duration(seconds: 10 * n)),
          cpuSeconds: n + (n >= 3 ? 3.0 : 0.0),
          wakeups: 20 * n,
          memoryMb: 200,
          thermal: 'fair',
          battery: 80,
          charging: false,
        );
      },
    );
  }

  test('one line a minute: average, peak, wake-ups and what ran', () async {
    final log = make();
    for (var i = 0; i < 6; i++) {
      await log.sample();
    }
    final file = File('${dir.path}/load_log.csv');
    expect(file.existsSync(), isFalse);
    await log.sample();
    expect(file.readAsLinesSync(), [
      LoadLog.header,
      '2026-01-01T12:01:00;60;15.0;40;2;200;fair;80;0;resumed rec:rowing',
    ]);
  });

  test('a full file is kept once and a new one begun', () async {
    final log = make(maxBytes: 100);
    for (var i = 0; i < 13; i++) {
      await log.sample();
    }
    expect(File('${dir.path}/load_log.csv.old').existsSync(), isTrue);
    expect(File('${dir.path}/load_log.csv').readAsLinesSync(), hasLength(2));
  });
}
