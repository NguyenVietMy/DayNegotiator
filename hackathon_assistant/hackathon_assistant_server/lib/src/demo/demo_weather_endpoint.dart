import 'package:serverpod/serverpod.dart';
import '../services/weather_cache.dart';

/// Demo weather override endpoint
/// Allows setting fake weather data for testing/demo purposes
/// Matches PRD Section 13.2 - Demo Weather Mode
class DemoWeatherEndpoint extends Endpoint {
  /// Require authentication for this endpoint
  @override
  bool get requireLogin => true;

  /// POST /demo/weatherOverride
  /// Sets a demo weather override for the authenticated user
  /// Request: { "precip": "HEAVY", "start": "2026-01-17T16:00:00Z", "end": "2026-01-17T18:00:00Z" }
  Future<void> setWeatherOverride(
    Session session,
    String precip,
    DateTime start,
    DateTime end,
  ) async {
    // Get authenticated user ID
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('User must be authenticated');
    }

    final userId = authInfo.userIdentifier;

    // Validate precip value
    if (precip != 'HEAVY' && precip != 'MODERATE' && precip != 'LIGHT' && precip != 'NONE') {
      throw Exception('Invalid precip value. Must be HEAVY, MODERATE, LIGHT, or NONE');
    }

    // Validate time window
    if (start.isAfter(end) || start.isAtSameMomentAs(end)) {
      throw Exception('Start time must be before end time');
    }

    // Set override
    final weatherCache = WeatherCache(session: session);
    await weatherCache.setDemoOverride(
      userId: userId,
      precip: precip,
      start: start,
      end: end,
    );

    session.log('DemoWeatherEndpoint: Set override for user $userId');
  }

  /// DELETE /demo/weatherOverride
  /// Removes the demo weather override for the authenticated user
  Future<void> removeWeatherOverride(Session session) async {
    // Get authenticated user ID
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('User must be authenticated');
    }

    final userId = authInfo.userIdentifier;

    // Remove override
    final weatherCache = WeatherCache(session: session);
    await weatherCache.removeDemoOverride(userId);

    session.log('DemoWeatherEndpoint: Removed override for user $userId');
  }
}

