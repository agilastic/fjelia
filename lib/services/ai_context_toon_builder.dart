import 'dart:math' as math;

import 'package:fjelia_core/services/ai_context_toon.dart' show AiContextToon;
import 'package:fjelia_views/coach/ai_context_builder.dart';

import '../db/database.dart';
import '../models/workout_nutrition.dart';
import '../providers/hr_zone_trends_provider.dart' show hrZoneTrends;
import 'fjelia_edition.dart';
import 'nutrition_service.dart';
import 'open_meteo_client.dart';

export 'package:fjelia_views/coach/ai_context_builder.dart';

/// The phone's FjeliaAI context: the shared builder (fjelia_views, the same
/// on the Mac) with the nutrition engine's fuelling plans and, with
/// FjeliaPro, the heart-rate zone trends.
class AiContextToonBuilder extends AiContextBuilder {
  AiContextToonBuilder(
    super.db, {
    super.now,
    super.bodyFrame,
    super.trainingWindows,
    super.casualGoal,
    super.openProposal,
  }) : super(
         fuel: (sessions) => _fuel(db, sessions),
         zoneTrends: fjeliaEdition.isPro ? hrZoneTrends : null,
       );

  /// Fjelia's own fuelling plan per session, from the nutrition engine (a
  /// saved or edited strategy first): the coach explains it, it does not
  /// work out its own. Gels:no where they are no option, e.g. in the water.
  static Future<Map<String, String>> _fuel(
    AppDatabase db,
    List<TrainingSession> sessions,
  ) async {
    final service = NutritionService(db);
    final prefs = await service.preferences();
    final out = <String, String>{};
    for (final s in sessions.take(14)) {
      final workout = NutritionWorkout(
        key: 'plan:${s.id}',
        title: s.title,
        sport: s.sport,
        date: s.sessionDate,
        minutes: s.plannedDurationMin.toDouble(),
        zone: s.primaryZone,
        indoor: s.indoor,
      );
      final plan =
          await service.savedPlan(workout.key) ??
          planNutrition(
            workout,
            prefs,
            s.indoor
                ? const NutritionConditions(surface: 'Indoor')
                : swimDiscipline(workout, const NutritionConditions()) == 'pool'
                ? const NutritionConditions(surface: 'Pool')
                : const NutritionConditions(),
          );
      out[s.id] =
          ',Fuel:CarbsGh:${AiContextToon.number(plan.carbs)},FluidMlH:${AiContextToon.number(plan.fluid)},'
          'Gels:${plan.gelsPractical ? plan.gels : 'no'}'
          '${swimDiscipline(plan.workout, plan.conditions) == null ? '' : ',Swim:${swimDiscipline(plan.workout, plan.conditions)},Feeds:${plan.conditions.feeds}'}';
    }
    return out;
  }


  static String? buildWeatherSummary(
    OpenMeteoResult? weather, {
    DateTime? now,
  }) {
    if (weather == null) return null;
    final time = now ?? DateTime.now();
    final points = weather.points
        .where((p) => AiContextToon.day(p.time) == AiContextToon.day(time))
        .toList();
    if (points.isEmpty) return null;
    final current = points.where((p) => p.time.hour == time.hour).firstOrNull;
    final min = points.map((p) => p.temperatureC).reduce(math.min);
    final max = points.map((p) => p.temperatureC).reduce(math.max);
    final humidity =
        points.fold(0.0, (s, p) => s + p.humidityPct) / points.length;
    final rainChance = points
        .map((p) => p.precipitationProbability ?? 0)
        .reduce(math.max);
    final rain = points.fold(0.0, (s, p) => s + p.precipitationMm);
    final temp = current?.temperatureC;
    final wind = current?.windSpeedKmh;
    final chill = temp != null && wind != null && temp <= 10 && wind > 5
        ? 13.12 +
              0.6215 * temp -
              11.37 * math.pow(wind, 0.16) +
              0.3965 * temp * math.pow(wind, 0.16)
        : null;
    final wetBulb = current == null
        ? null
        : OpenMeteoClient.wetBulbC(current.temperatureC, current.humidityPct);
    return '[Weather:Today:TempNow:${AiContextToon.number(temp)}°C,TempMin:${AiContextToon.number(min)}°C,'
        'TempMax:${AiContextToon.number(max)}°C,AvgHumidity:${humidity.toStringAsFixed(0)}%,'
        'WindKmh:${AiContextToon.number(wind)},WindChill:${AiContextToon.number(chill)}°C,RainChance:$rainChance%,'
        'RainMm:${AiContextToon.number(rain)},WetBulb:${AiContextToon.number(wetBulb)}°C]';
  }
}
