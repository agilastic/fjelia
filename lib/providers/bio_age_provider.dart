import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fjelia_core/services/bio_age_service.dart';
import 'package:fjelia_core/services/bio_age_activity.dart';
import '../db/database.dart';
import 'database_provider.dart';
import 'day_data_provider.dart';
import 'user_profile_provider.dart';
import 'package:fjelia_core/utils/stats.dart';

/// Biological age from the latest wearable, scale, BP and lab data.
final bioAgeProvider = FutureProvider<BioAgeResult?>((ref) async {
  ref.watch(syncStatusListenerProvider);
  final profile = ref.watch(userProfileProvider).valueOrNull;
  if (profile == null) return null;
  return bioAgeAsOf(ref.read(databaseProvider), profile, DateTime.now());
});

/// How many years the biological age moved in the last four weeks: the
/// difference to its age gap ([BioAgeResult.deltaYears]) worked out from the
/// data as it stood then; negative is younger. Null without data then.
final bioAgeChangeProvider = FutureProvider<double?>((ref) async {
  final now = await ref.watch(bioAgeProvider.future);
  final profile = ref.watch(userProfileProvider).valueOrNull;
  if (now == null || profile == null) return null;
  final then = await bioAgeAsOf(
    ref.read(databaseProvider),
    profile,
    DateTime.now().subtract(bioAgeChangeSpan),
    requireData: true,
  );
  if (then == null) return null;
  return double.parse((now.deltaYears - then.deltaYears).toStringAsFixed(1));
});

/// How far back [bioAgeChangeProvider] compares.
const bioAgeChangeSpan = Duration(days: 28);

/// The biological age from the data as it stood at [asOf]: the readings of
/// the days up to it. With [requireData], null when none of the wearable,
/// scale or BP readings existed then (the person's profile alone is no
/// change).
Future<BioAgeResult?> bioAgeAsOf(
  AppDatabase db,
  UserProfile profile,
  DateTime asOf, {
  bool requireData = false,
}) async {
  final age = profile.age;
  if (age == null) return null;
  final rhr = median(
    (await db.getHrvRange(7, until: asOf))
        .where((h) => h.restingHeartRate != null)
        .map((h) => h.restingHeartRate!.toDouble())
        .toList(),
  );
  final systolic = median(
    (await db.getRecentBp(
      14,
      until: asOf,
    )).where((b) => b.systolic > 0).map((b) => b.systolic.toDouble()).toList(),
  );

  final scale = await db.getRenphoRange(90, until: asOf);
  final latestScale = scale.isEmpty ? null : scale.last;

  final grips = [
    for (final g in await db.getGripStrengthRange())
      if (!g.measuredAt.isAfter(asOf)) g,
  ];
  final latestGrip = grips.isEmpty ? null : grips.last;
  final gripKg = latestGrip == null
      ? null
      : [
          latestGrip.leftKg ?? 0.0,
          latestGrip.rightKg ?? 0.0,
        ].reduce((a, b) => a > b ? a : b);

  final wellness = await db.getWellnessRange(30, until: asOf);
  // The recorded endurance activities of the week too, from any source: a
  // watch's intensity minutes alone missed most of a week's training.
  final asOfDay = DateTime(asOf.year, asOf.month, asOf.day);
  final workouts = await db.activitiesWithoutSeries(
    from: asOfDay.subtract(const Duration(days: bioAgeActivityWindowDays)),
    before: asOfDay.add(const Duration(days: 1)),
  );
  final activity = BioAgeActivity.fromDays(
    [
      for (final day in wellness)
        BioAgeActivityDay(
          date: day.date,
          reportedMinutes: day.intensityMinutes,
          steps: day.steps,
        ),
      for (final a in workouts)
        if (bioAgeWorkoutMinutes(a.type, a.durationSeconds) case final m?)
          BioAgeActivityDay(date: a.startDate.toLocal(), workoutMinutes: m),
    ],
    today: asOf,
  );
  double? vo2max;
  for (final w in wellness.reversed) {
    if (w.vo2max != null) {
      vo2max = w.vo2max;
      break;
    }
  }

  var bmi = latestScale?.bmi;
  if (bmi == null && latestScale?.weight != null) {
    final h = (profile.heightCm ?? 175) / 100;
    bmi = latestScale!.weight! / (h * h);
  }

  if (requireData &&
      rhr == null &&
      systolic == null &&
      latestScale == null &&
      wellness.isEmpty) {
    return null;
  }
  return estimateBioAge(
    BioAgePerson(
      sex: profile.sex,
      age: age,
      vo2max: vo2max,
      gripKg: gripKg == null || gripKg <= 0 ? null : gripKg,
      bmi: bmi,
      visceralFat: latestScale?.visceralFat,
      activity: activity,
      restingHr: rhr,
      systolic: systolic,
      // Walking-time estimates inform the activity factor, not a second,
      // exercise-derived VO2max estimate.
      weeklyActivityMinutes: activity.reportedDays == 0
          ? null
          : activity.reportedMinutes,
      smoking: profile.smokingStatus,
      cigarettesPerDay: profile.cigarettesPerDay?.toDouble(),
      yearsSinceQuit: profile.yearsSinceQuit?.toDouble(),
      alcoholGramsPerWeek: profile.alcoholDrinksPerMonth == null
          ? null
          : profile.alcoholDrinksPerMonth! * 12 / 4.345,
      diabetes: profile.diabetesType ?? 'none',
      hba1c: profile.hba1cPercent,
      ldl: profile.ldlCholesterol,
      hdl: profile.hdlCholesterol,
      apob: profile.apoB,
      crp: profile.hsCrp,
      egfr: profile.eGfr,
    ),
  );
}
