import '../config/secrets.dart';

import 'dart:async' show TimeoutException;
import 'dart:io' show SocketException;
import 'dart:math';

import 'package:fjelia_core/models/heat_acclimation.dart';
import 'package:fjelia_core/utils/log.dart';

import 'bright_sky_client.dart';
import 'open_meteo_client.dart';

export 'package:fjelia_views/weather/open_meteo.dart' show GlobalWeatherClient;

import 'pirate_weather_client.dart';
import 'weather_cache.dart';
import 'weather_api_client.dart';

export 'package:fjelia_core/models/heat_acclimation.dart'
    show WeatherSnapshotData;

/// A weather provider with Open-Meteo-shaped hourly output.

/// Whether [error] says the phone had no network (no name lookup, no
/// connection), not that the weather service failed.
bool weatherOffline(Object error) {
  if (error is SocketException || error is TimeoutException) return true;
  final text = error.toString();
  return text.contains('SocketException') ||
      text.contains('Failed host lookup') ||
      text.contains('Network is unreachable');
}

/// Spreads requests over several free weather APIs. A provider that errors
/// is paused for 24 h (not when the phone is offline); Bright Sky (DWD) is preferred inside Germany.
class WeatherRouter extends GlobalWeatherClient {
  WeatherRouter({
    List<GlobalWeatherClient>? clients,
    WeatherCache? cache,
    DateTime Function()? now,
  }) : _cache = cache ?? WeatherCache(now: now),
       _now = now ?? DateTime.now,
       _clients =
           clients ??
           [
             BrightSkyClient(),
             OpenMeteoClient(),
             // Optional services: only with their keys in the build.
             if (Secrets.pirateWeatherKey.isNotEmpty) PirateWeatherClient(),
             if (Secrets.weatherApiKey.isNotEmpty) WeatherApiClient(),
           ];

  final List<GlobalWeatherClient> _clients;
  final WeatherCache _cache;
  final DateTime Function() _now;
  final Map<String, DateTime> _pausedUntil = {};

  @override
  String get serviceName => 'Weather';

  static bool _inGermany(double lat, double lng) =>
      lat >= 47.3 && lat <= 55.1 && lng >= 5.9 && lng <= 15.1;

  List<GlobalWeatherClient> _available(double lat, double lng) {
    final now = DateTime.now();
    bool notPaused(GlobalWeatherClient c) {
      final until = _pausedUntil[c.serviceName];
      return until == null || now.isAfter(until);
    }

    final regional = _clients
        .where(
          (c) => c is BrightSkyClient && notPaused(c) && _inGermany(lat, lng),
        )
        .toList();
    final global =
        _clients.where((c) => c is! BrightSkyClient && notPaused(c)).toList()
          ..shuffle(Random());
    return [...regional, ...global];
  }

  void _pause(GlobalWeatherClient c, Object error) {
    log('[Weather] ${c.serviceName} error: $error');
    // No network is not the service's fault: it is asked again next time.
    if (weatherOffline(error)) return;
    _pausedUntil[c.serviceName] = DateTime.now().add(const Duration(days: 1));
    log('[Weather] ${c.serviceName} paused for 24h after error');
  }

  @override
  Future<WeatherSnapshotData> fetchSnapshot({
    required double latitude,
    required double longitude,
    required DateTime at,
  }) async {
    for (final c in _available(latitude, longitude)) {
      try {
        log('[Weather] fetchSnapshot via ${c.serviceName}');
        return await c.fetchSnapshot(
          latitude: latitude,
          longitude: longitude,
          at: at,
        );
      } catch (e) {
        _pause(c, e);
      }
    }
    throw Exception('All weather services failed or paused');
  }

  /// [primary] wherever it has hours; [filler] only for the hours after its
  /// last one. Keeps DWD's measured and forecast hours and lets the longer
  /// global forecast complete the week.
  static OpenMeteoResult mergeForecasts(
    OpenMeteoResult primary,
    OpenMeteoResult filler,
  ) {
    if (primary.points.isEmpty) return filler;
    final last = primary.points
        .map((p) => p.time)
        .reduce((a, b) => a.isAfter(b) ? a : b);
    return OpenMeteoResult(
      points: [
        ...primary.points,
        ...filler.points.where((p) => p.time.isAfter(last)),
      ]..sort((a, b) => a.time.compareTo(b.time)),
      sunrise: {...filler.sunrise, ...primary.sunrise},
      sunset: {...filler.sunset, ...primary.sunset},
      fetchedAt: primary.fetchedAt,
      rawJson: primary.rawJson,
      source: primary.source,
      elevation: primary.elevation ?? filler.elevation,
    );
  }

  /// Kept for [weatherCacheTtl]. Today is the exception: its hours change
  /// through the day, so they are always asked for again and laid over the
  /// stored days.
  @override
  Future<OpenMeteoResult> fetchHourlyWeather({
    required double latitude,
    required double longitude,
    required DateTime start,
    required DateTime end,
    double? elevation,
  }) async {
    final key = WeatherCache.key(
      latitude: latitude,
      longitude: longitude,
      start: start,
      end: end,
      elevation: elevation,
    );
    final now = _now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final coversToday = start.isBefore(tomorrow) && !end.isBefore(today);
    final cached = await _cache.read(key);
    if (cached != null && !coversToday) {
      log('[Weather] fetchHourlyWeather from cache');
      return cached;
    }
    if (cached != null) {
      try {
        final fresh = await _fetchHourly(
          latitude: latitude,
          longitude: longitude,
          start: today,
          end: tomorrow,
          elevation: elevation,
        );
        bool isToday(OpenMeteoPoint p) =>
            !p.time.isBefore(today) && p.time.isBefore(tomorrow);
        log('[Weather] today fresh, other days from cache');
        return OpenMeteoResult(
          points: [
            ...cached.points.where((p) => !isToday(p)),
            ...fresh.points.where(isToday),
          ]..sort((a, b) => a.time.compareTo(b.time)),
          sunrise: {...cached.sunrise, ...fresh.sunrise},
          sunset: {...cached.sunset, ...fresh.sunset},
          fetchedAt: fresh.fetchedAt,
          rawJson: fresh.rawJson,
          source: cached.source,
          elevation: cached.elevation ?? fresh.elevation,
        );
      } catch (e) {
        // Today could not be asked for: the stored hours are better than
        // none.
        log('[Weather] today fetch failed, using cache: $e');
        return cached;
      }
    }
    final result = await _fetchHourly(
      latitude: latitude,
      longitude: longitude,
      start: start,
      end: end,
      elevation: elevation,
    );
    await _cache.write(key, result);
    return result;
  }

  Future<OpenMeteoResult> _fetchHourly({
    required double latitude,
    required double longitude,
    required DateTime start,
    required DateTime end,
    double? elevation,
  }) async {
    final candidates = _available(latitude, longitude);
    // In Germany a week ahead: DWD (Bright Sky) for every hour it covers,
    // measured for the hours already past and its own forecast after, which
    // catch drizzle the global models miss; Open-Meteo for the days beyond.
    final dwd = candidates.whereType<BrightSkyClient>().firstOrNull;
    final global = candidates.whereType<OpenMeteoClient>().firstOrNull;
    if (end.difference(start).inDays >= 7 && dwd != null && global != null) {
      Future<OpenMeteoResult?> load(GlobalWeatherClient c) async {
        try {
          log('[Weather] fetchHourlyWeather via ${c.serviceName}');
          return await c.fetchHourlyWeather(
            latitude: latitude,
            longitude: longitude,
            start: start,
            end: end,
            elevation: elevation,
          );
        } catch (e) {
          _pause(c, e);
          return null;
        }
      }

      final results = await Future.wait([load(dwd), load(global)]);
      final (fromDwd, fromGlobal) = (results[0], results[1]);
      if (fromDwd != null && fromGlobal != null) {
        return mergeForecasts(fromDwd, fromGlobal);
      }
      if (fromGlobal != null) return fromGlobal;
      if (fromDwd != null) return fromDwd;
    }
    if (end.difference(start).inDays >= 7) {
      candidates.sort(
        (a, b) => (a is OpenMeteoClient ? 0 : 1).compareTo(
          b is OpenMeteoClient ? 0 : 1,
        ),
      );
    }
    OpenMeteoResult? longest;
    for (final c in candidates) {
      try {
        log('[Weather] fetchHourlyWeather via ${c.serviceName}');
        final result = await c.fetchHourlyWeather(
          latitude: latitude,
          longitude: longitude,
          start: start,
          end: end,
          elevation: elevation,
        );
        if (end.difference(start).inDays < 7) return result;
        if (longest == null || result.points.length > longest.points.length) {
          longest = result;
        }
        final lastDay = DateTime(end.year, end.month, end.day);
        if (result.points.any((p) => !p.time.isBefore(lastDay))) return result;
      } catch (e) {
        _pause(c, e);
      }
    }
    if (longest != null) return longest;
    throw Exception('All weather services failed or paused');
  }

  Future<List<OpenMeteoResult>> forecastComparison({
    required double latitude,
    required double longitude,
    required DateTime start,
    required DateTime end,
    required String primarySource,
  }) async {
    final results = await Future.wait(
      _available(
        latitude,
        longitude,
      ).where((c) => c.serviceName != primarySource).map((client) async {
        try {
          final limitedEnd = client is WeatherApiClient
              ? DateTime(start.year, start.month, start.day + 2)
              : end;
          return await client
              .fetchHourlyWeather(
                latitude: latitude,
                longitude: longitude,
                start: start,
                end: limitedEnd,
              )
              .timeout(const Duration(seconds: 15));
        } catch (_) {
          return null;
        }
      }),
    );
    return results.whereType<OpenMeteoResult>().toList();
  }
}
