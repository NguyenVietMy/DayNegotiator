import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:http/http.dart' as http;
import 'rule_engine.dart';

/// Weather cache service with demo override support
/// Caches forecasts for 30 minutes
/// Checks demo override first, then API
/// Uses in-memory storage for demo overrides and forecast cache
class WeatherCache {
  final Session session;
  static const int cacheTTLMinutes = 30;

  // In-memory storage for demo overrides (key: userId, value: override data)
  static final Map<String, Map<String, String>> _demoOverrides = {};

  // In-memory storage for forecast cache (key: location, value: {data, timestamp})
  static final Map<String, Map<String, dynamic>> _forecastCache = {};

  WeatherCache({required this.session});

  /// Get forecast for a location
  /// Checks demo override first, then cache, then would call API (not implemented yet)
  /// Returns list of ForecastWindow objects
  Future<List<ForecastWindow>> getForecast({
    required String userId,
    required double lat,
    required double lng,
  }) async {
    // Step 1: Check demo override first
    final override = await _getDemoOverride(userId);
    if (override != null) {
      session.log('WeatherCache: Using demo override for user $userId');
      return override;
    }

    // Step 2: Check cache
    final cacheKey = _getCacheKey(lat, lng);
    final cached = _forecastCache[cacheKey];
    if (cached != null) {
      final timestamp = cached['timestamp'] as DateTime;
      final age = DateTime.now().difference(timestamp);
      if (age.inMinutes < cacheTTLMinutes) {
        try {
          final forecast = _parseForecastFromJson(cached['data'] as String);
          session.log('WeatherCache: Using cached forecast for $lat,$lng');
          return forecast;
        } catch (e) {
          session.log(
            'WeatherCache: Error parsing cached forecast: $e',
            level: LogLevel.warning,
          );
          // Remove invalid cache entry
          _forecastCache.remove(cacheKey);
        }
      } else {
        // Cache expired, remove it
        _forecastCache.remove(cacheKey);
      }
    }

    // Step 3: Fetch from API
    try {
      final forecast = await _fetchFromAPI(lat, lng);
      if (forecast.isNotEmpty) {
        final forecastJson = _serializeForecastToJson(forecast);
        _forecastCache[cacheKey] = {
          'data': forecastJson,
          'timestamp': DateTime.now(),
        };
        session.log('WeatherCache: Fetched forecast from API for $lat,$lng');
        return forecast;
      }
    } catch (e, stackTrace) {
      session.log(
        'WeatherCache: Error fetching from API: $e',
        level: LogLevel.warning,
      );
      session.log('Stack trace: $stackTrace', level: LogLevel.warning);
      // Return empty list on error (fallback behavior)
    }

    return [];
  }

  /// Get demo override for a user
  Future<List<ForecastWindow>?> _getDemoOverride(String userId) async {
    final override = _demoOverrides[userId];
    if (override == null) {
      return null;
    }

    // Parse override data
    try {
      final precip = override['precip'] ?? 'HEAVY';
      final startStr = override['start']!;
      final endStr = override['end']!;

      final start = DateTime.parse(startStr);
      final end = DateTime.parse(endStr);

      // Convert precip string to mm/hr
      double precipIntensity = 0.0;
      if (precip == 'HEAVY') {
        precipIntensity = 6.0; // Above threshold
      } else if (precip == 'MODERATE') {
        precipIntensity = 3.0;
      } else if (precip == 'LIGHT') {
        precipIntensity = 1.0;
      }

      return [
        ForecastWindow(
          start: start,
          end: end,
          precipIntensity: precipIntensity,
        ),
      ];
    } catch (e) {
      session.log(
        'WeatherCache: Error parsing demo override: $e',
        level: LogLevel.warning,
      );
      return null;
    }
  }

  /// Set demo override for a user
  Future<void> setDemoOverride({
    required String userId,
    required String precip,
    required DateTime start,
    required DateTime end,
  }) async {
    _demoOverrides[userId] = {
      'precip': precip,
      'start': start.toIso8601String(),
      'end': end.toIso8601String(),
    };
    session.log('WeatherCache: Set demo override for user $userId');
  }

  /// Remove demo override for a user
  Future<void> removeDemoOverride(String userId) async {
    _demoOverrides.remove(userId);
    session.log('WeatherCache: Removed demo override for user $userId');
  }

  /// Generate cache key for location
  String _getCacheKey(double lat, double lng) {
    // Round to 2 decimal places for cache key (approx 1km precision)
    final latRounded = lat.toStringAsFixed(2);
    final lngRounded = lng.toStringAsFixed(2);
    return 'weather_forecast_${latRounded}_${lngRounded}';
  }

  /// Parse forecast from JSON string
  List<ForecastWindow> _parseForecastFromJson(String jsonStr) {
    final json = jsonDecode(jsonStr) as List;
    return json
        .map((item) => ForecastWindow(
              start: DateTime.parse(item['start'] as String),
              end: DateTime.parse(item['end'] as String),
              precipIntensity: (item['precipIntensity'] as num).toDouble(),
              temperature: item['temperature'] != null
                  ? (item['temperature'] as num).toDouble()
                  : null,
            ))
        .toList();
  }

  /// Serialize forecast to JSON string for caching
  String _serializeForecastToJson(List<ForecastWindow> forecast) {
    final json = forecast
        .map((window) => {
              'start': window.start.toIso8601String(),
              'end': window.end.toIso8601String(),
              'precipIntensity': window.precipIntensity,
              if (window.temperature != null) 'temperature': window.temperature,
            })
        .toList();
    return jsonEncode(json);
  }

  /// Fetch forecast from Open-Meteo API
  /// Open-Meteo is free, no API key required
  /// Returns hourly forecast for next 48 hours
  Future<List<ForecastWindow>> _fetchFromAPI(double lat, double lng) async {
    try {
      // Open-Meteo API endpoint for hourly forecast
      // We request precipitation and temperature
      final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?'
        'latitude=$lat&'
        'longitude=$lng&'
        'hourly=precipitation&'
        'hourly=temperature_2m&'
        'timezone=auto&'
        'forecast_days=2', // Get 48 hours of forecast
      );

      session.log('WeatherCache: Fetching from Open-Meteo API: $url');

      final response = await http.get(url).timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Weather API request timeout');
            },
          );

      if (response.statusCode != 200) {
        throw Exception(
          'Weather API returned status ${response.statusCode}: ${response.body}',
        );
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final hourly = json['hourly'] as Map<String, dynamic>?;

      if (hourly == null) {
        throw Exception('Weather API response missing hourly data');
      }

      final times = hourly['time'] as List<dynamic>?;
      final precipitations = hourly['precipitation'] as List<dynamic>?;
      final temperatures = hourly['temperature_2m'] as List<dynamic>?;

      if (times == null || precipitations == null) {
        throw Exception('Weather API response missing required fields');
      }

      // Convert to ForecastWindow objects (hourly windows)
      final windows = <ForecastWindow>[];
      for (var i = 0; i < times.length; i++) {
        final timeStr = times[i] as String;
        final start = DateTime.parse(timeStr);
        // Each window is 1 hour
        final end = start.add(const Duration(hours: 1));

        // Precipitation is in mm, convert to mm/hr (already in correct units)
        final precip = (precipitations[i] as num?)?.toDouble() ?? 0.0;

        // Temperature in Celsius
        final temp = temperatures != null && i < temperatures.length
            ? (temperatures[i] as num?)?.toDouble()
            : null;

        windows.add(
          ForecastWindow(
            start: start,
            end: end,
            precipIntensity: precip,
            temperature: temp,
          ),
        );
      }

      session.log(
        'WeatherCache: Fetched ${windows.length} hourly forecast windows',
      );

      return windows;
    } catch (e, stackTrace) {
      session.log(
        'WeatherCache: Error fetching from Open-Meteo API: $e',
        level: LogLevel.error,
      );
      session.log('Stack trace: $stackTrace', level: LogLevel.error);
      rethrow;
    }
  }
}

