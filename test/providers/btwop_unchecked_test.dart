import 'package:fjelia/providers/btwop_bp_provider.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart';
import 'package:fjelia_core/services/btwop_bp_fit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

BtwopBpFit _fit({required bool showable}) => BtwopBpFit(
  slot: 'A',
  estimates: [
    OfflineBpEstimate(
      BpRecording(
        id: 'w',
        start: DateTime(2026, 12, 16, 8),
        night: false,
        shape: null,
      ),
      const BpValue(121, 70),
    ),
  ],
  checks: const [],
  teacherPairs: 39,
  cuffPairs: 13,
  showable: showable,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  ProviderContainer container(BtwopBpFit? fit) {
    final c = ProviderContainer(
      overrides: [btwopBpFitProvider.overrideWith((ref) async => fit)],
    );
    addTearDown(c.dispose);
    return c;
  }

  test('the unchecked estimate shows only when asked for, and is kept '
      'asked for', () async {
    final c = container(_fit(showable: false));
    expect((await c.read(btwopUncheckedBpProvider.future)).estimates, isEmpty);
    await c.read(btwopUncheckedShownProvider.notifier).set(true);
    final shown = await c.read(btwopUncheckedBpProvider.future);
    expect(shown.estimates.single.value.systolic, 121);
    expect(
      (await SharedPreferences.getInstance()).getBool(BtwopUncheckedShown.key),
      isTrue,
    );
  });

  test('once the checks pass the checked series draws it; the unchecked '
      'one is empty', () async {
    final c = container(_fit(showable: true));
    await c.read(btwopUncheckedShownProvider.notifier).set(true);
    expect((await c.read(btwopUncheckedBpProvider.future)).estimates, isEmpty);
  });

  test('without a fit nothing', () async {
    final c = container(null);
    await c.read(btwopUncheckedShownProvider.notifier).set(true);
    expect((await c.read(btwopUncheckedBpProvider.future)).estimates, isEmpty);
  });
}
