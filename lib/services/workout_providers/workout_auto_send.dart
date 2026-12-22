import 'package:shared_preferences/shared_preferences.dart';

/// Whether planned workouts go onto the watch platforms by themselves (a new
/// plan, sessions synced from the computer). Off by default (17 Dec 2026):
/// Garmin and COROS were sent the whole plan without being asked, the
/// others never. Off, a workout goes up when the athlete sends it; one that
/// is already on a watch is still brought up to date when it changes.
class WorkoutAutoSend {
  const WorkoutAutoSend._();

  static const key = 'workout_auto_send_v1';

  static Future<bool> enabled() async {
    try {
      return (await SharedPreferences.getInstance()).getBool(key) ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> set(bool value) async =>
      (await SharedPreferences.getInstance()).setBool(key, value);
}
