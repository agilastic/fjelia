import 'package:fjelia/providers/ownoop_provider.dart';
import 'package:flutter_test/flutter_test.dart';

/// The strap's stored chunks reach the views at most every 20 s during a
/// sync and once at its end: after each chunk every view reloaded, the
/// heart rate graph a day of per-second values, and the app lagged.
void main() {
  test('many chunks refresh the views once per period, and at the end',
      () async {
    var bumps = 0;
    final refresh = OwnoopStoredRefresh(
      () => bumps++,
      every: const Duration(milliseconds: 600),
    );
    // Twelve chunks 5 ms apart: within one period.
    for (var i = 0; i < 12; i++) {
      refresh.stored();
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(bumps, 0);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(bumps, 1, reason: 'one refresh for the whole period');
    refresh.stored();
    refresh.flush();
    expect(bumps, 2, reason: 'the end of the sync shows the rest at once');
    refresh.flush();
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(bumps, 2, reason: 'nothing pending, nothing more');
    expect(OwnoopStoredRefresh.defaultEvery, const Duration(seconds: 20));
  });
}
