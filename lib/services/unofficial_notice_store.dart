import 'package:shared_preferences/shared_preferences.dart';

/// Which unofficial connections the athlete has been told about: each is
/// confirmed once, before its first sign-in or pairing (22 Dec 2026).
class UnofficialNoticeStore {
  const UnofficialNoticeStore();

  static String keyOf(String service) => 'unofficial_notice_v1_$service';

  Future<bool> confirmed(String service) async =>
      (await SharedPreferences.getInstance()).getBool(keyOf(service)) ?? false;

  Future<void> confirm(String service) async =>
      (await SharedPreferences.getInstance()).setBool(keyOf(service), true);
}
