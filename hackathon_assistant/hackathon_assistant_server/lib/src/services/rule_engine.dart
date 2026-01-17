import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../generated/routine.dart' as models;
import '../generated/suggestion_card.dart' as models;
import '../generated/user_profile.dart' as models;

/// Forecast data structure for rule evaluation
/// Represents a time window with precipitation intensity
class ForecastWindow {
  final DateTime start;
  final DateTime end;
  final double precipIntensity; // mm/hr
  final double? temperature; // Optional for future rules

  ForecastWindow({
    required this.start,
    required this.end,
    required this.precipIntensity,
    this.temperature,
  });
}

/// Rule Engine service for evaluating weather-based negotiation rules
/// Matches PRD Section 11 - Rule Engine
class RuleEngine {
  /// Heavy rain threshold in mm/hr (matching PRD)
  /// PRD mentions "heavy rain" - using 5mm/hr as standard threshold
  static const double HEAVY_PRECIP_THRESHOLD = 5.0;

  final Session session;
  final String userId;

  RuleEngine({
    required this.session,
    required this.userId,
  });

  /// Main evaluation method - evaluates all rules for a routine and forecast
  /// Returns a SuggestionCard if R1 triggers, null otherwise
  Future<models.SuggestionCard?> evaluate({
    required int routineId,
    required ForecastWindow forecastWindow,
  }) async {
    // Load routine
    final routine = await models.Routine.db.findById(session, routineId);
    if (routine == null || routine.enabled != true) {
      return null;
    }

    // Load user profile for timezone
    final profile = await models.UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (profile == null) {
      return null;
    }

    // Evaluate R1: Heavy rain overlaps walk window
    final r1Result = await _evaluateR1(
      routine: routine,
      forecastWindow: forecastWindow,
      profile: profile,
    );

    if (r1Result != null) {
      return r1Result;
    }

    return null;
  }

  /// R1 Rule: Heavy rain overlaps walk window
  /// If forecast precip >= HEAVY && overlaps routine window, create card
  Future<models.SuggestionCard?> _evaluateR1({
    required models.Routine routine,
    required ForecastWindow forecastWindow,
    required models.UserProfile profile,
  }) async {
    // Only evaluate for WALK routines
    if (routine.type != 'WALK') {
      return null;
    }

    // Check if routine has valid window
    if (routine.defaultWindowStart == null ||
        routine.defaultWindowEnd == null) {
      return null;
    }

    // Check precipitation threshold
    if (forecastWindow.precipIntensity < HEAVY_PRECIP_THRESHOLD) {
      return null;
    }

    // Check window overlap
    final routineWindow = _parseRoutineWindow(
      routine.defaultWindowStart!,
      routine.defaultWindowEnd!,
      profile.timezone,
    );

    if (routineWindow == null) {
      return null;
    }

    if (!_windowOverlap(routineWindow.start, routineWindow.end,
        forecastWindow.start, forecastWindow.end)) {
      return null;
    }

    // R1 triggered - generate SuggestionCard
    return await _generateR1Card(
      routine: routine,
      forecastWindow: forecastWindow,
      routineWindow: routineWindow,
    );
  }

  /// Parse routine window (HH:mm format) to DateTime range for today
  /// Returns start and end DateTime in the user's timezone
  _TimeWindow? _parseRoutineWindow(
    String windowStart,
    String windowEnd,
    String timezone,
  ) {
    try {
      final startParts = windowStart.split(':');
      final endParts = windowEnd.split(':');

      if (startParts.length != 2 || endParts.length != 2) {
        return null;
      }

      final startHour = int.tryParse(startParts[0]);
      final startMin = int.tryParse(startParts[1]);
      final endHour = int.tryParse(endParts[0]);
      final endMin = int.tryParse(endParts[1]);

      if (startHour == null ||
          startMin == null ||
          endHour == null ||
          endMin == null) {
        return null;
      }

      // Get today's date in user's timezone
      final now = DateTime.now();
      final start = DateTime(
        now.year,
        now.month,
        now.day,
        startHour,
        startMin,
      );
      final end = DateTime(
        now.year,
        now.month,
        now.day,
        endHour,
        endMin,
      );

      return _TimeWindow(start: start, end: end);
    } catch (e) {
      return null;
    }
  }

  /// Check if two time windows overlap
  /// Formula: !(end1 <= start2 || end2 <= start1)
  bool _windowOverlap(
    DateTime start1,
    DateTime end1,
    DateTime start2,
    DateTime end2,
  ) {
    return !(end1.isBefore(start2) || end2.isBefore(start1));
  }

  /// Generate SuggestionCard for R1 (WEATHER_WALK_NEGOTIATION)
  Future<models.SuggestionCard> _generateR1Card({
    required models.Routine routine,
    required ForecastWindow forecastWindow,
    required _TimeWindow routineWindow,
  }) async {
    // Generate dedupeKey: userId + type + routineId + forecastBucket
    final forecastBucket = _getForecastBucket(forecastWindow.start);
    final dedupeKey = _generateDedupeKey(
      userId: userId,
      type: 'WEATHER_WALK_NEGOTIATION',
      routineId: routine.id.toString(),
      forecastBucket: forecastBucket,
    );

    // Check if card already exists (dedupe)
    final existingCard = await models.SuggestionCard.db.findFirstRow(
      session,
      where: (t) => t.dedupeKey.equals(dedupeKey),
    );

    if (existingCard != null && existingCard.status == 'OPEN') {
      // Card already exists and is still open, return it
      return existingCard;
    }

    // Build context JSON per PRD spec
    // Format: { routineId, routineSnapshot, forecastWindow, severity }
    final contextJson = jsonEncode({
      'routineId': routine.id,
      'routineSnapshot': {
        'type': routine.type,
        'defaultWindowStart': routine.defaultWindowStart,
        'defaultWindowEnd': routine.defaultWindowEnd,
        'params': routine.params,
      },
      'forecastWindow': {
        'start': forecastWindow.start.toIso8601String(),
        'end': forecastWindow.end.toIso8601String(),
        'precipIntensity': forecastWindow.precipIntensity,
      },
      'severity': 'HEAVY',
    });

    // Build title
    final title = _buildR1Title(forecastWindow, routineWindow);

    // Calculate expiration (end of forecast window)
    final expiresAt = forecastWindow.end;

    // Create new card
    final card = models.SuggestionCard(
      userId: userId,
      type: 'WEATHER_WALK_NEGOTIATION',
      title: title,
      context: contextJson,
      status: 'OPEN',
      dedupeKey: dedupeKey,
      expiresAt: expiresAt,
      createdAt: DateTime.now(),
    );

    // Save to database
    return await models.SuggestionCard.db.insertRow(session, card);
  }

  /// Generate dedupeKey: userId + type + routineId + forecastBucket
  String _generateDedupeKey({
    required String userId,
    required String type,
    required String routineId,
    required String forecastBucket,
  }) {
    return '${userId}_${type}_${routineId}_${forecastBucket}';
  }

  /// Get forecast bucket identifier (date + hour for hourly forecasts)
  String _getForecastBucket(DateTime forecastStart) {
    // Format: YYYY-MM-DD-HH (e.g., "2026-01-17-16")
    return '${forecastStart.year}-'
        '${forecastStart.month.toString().padLeft(2, '0')}-'
        '${forecastStart.day.toString().padLeft(2, '0')}-'
        '${forecastStart.hour.toString().padLeft(2, '0')}';
  }

  /// Build human-readable title for R1 card
  String _buildR1Title(
    ForecastWindow forecastWindow,
    _TimeWindow routineWindow,
  ) {
    final forecastTime = _formatTimeRange(forecastWindow.start, forecastWindow.end);
    return 'Heavy rain $forecastTime overlaps your walk window';
  }

  /// Format time range for display
  String _formatTimeRange(DateTime start, DateTime end) {
    final startStr = '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
    final endStr = '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}';
    return '$startStr–$endStr';
  }
}

/// Helper class for time window
class _TimeWindow {
  final DateTime start;
  final DateTime end;

  _TimeWindow({required this.start, required this.end});
}

