import 'package:serverpod/serverpod.dart';
import '../generated/user_profile.dart' as models;
import '../generated/routine.dart' as models;
import '../generated/suggestion_card.dart' as models;
import '../generated/future_calls.dart';
import '../services/rule_engine.dart';
import '../services/weather_cache.dart';

/// Scheduled job that evaluates weather forecasts and generates suggestion cards
/// Runs every 60 minutes, processes all users with locations
/// Matches PRD Section 13.1 - Scheduled job
class ForecastEvaluationJob extends FutureCall {
  @override
  Future<void> invoke(Session session, SerializableModel? object) async {
    session.log('ForecastEvaluationJob: Starting evaluation');

    try {
      // Step 1: Expire old cards
      await _expireOldCards(session);

      // Step 2: Get all users with location
      // Note: We filter in memory since Serverpod doesn't have isNotNull() for nullable columns
      final allUsers = await models.UserProfile.db.find(session);
      final usersWithLocation = allUsers
          .where((u) => u.locationLat != null && u.locationLng != null)
          .toList();

      if (usersWithLocation.isEmpty) {
        session.log('ForecastEvaluationJob: No users with location found');
        return;
      }

      session.log(
        'ForecastEvaluationJob: Processing ${usersWithLocation.length} users',
      );

      // Step 3: Batch users if >10
      const batchSize = 10;
      final batches = <List<models.UserProfile>>[];
      for (var i = 0; i < usersWithLocation.length; i += batchSize) {
        batches.add(
          usersWithLocation.sublist(
            i,
            i + batchSize > usersWithLocation.length
                ? usersWithLocation.length
                : i + batchSize,
          ),
        );
      }

      // Step 4: Process each batch
      for (var batchIndex = 0; batchIndex < batches.length; batchIndex++) {
        final batch = batches[batchIndex];
        session.log(
          'ForecastEvaluationJob: Processing batch ${batchIndex + 1}/${batches.length}',
        );

        for (final user in batch) {
          try {
            await _processUser(session, user);
          } catch (e, stackTrace) {
            session.log(
              'ForecastEvaluationJob: Error processing user ${user.userId}: $e',
              level: LogLevel.error,
            );
            session.log('Stack trace: $stackTrace', level: LogLevel.error);
            // Continue with next user
          }
        }
      }

      session.log('ForecastEvaluationJob: Completed successfully');

      // Reschedule for next run (60 minutes from now)
      await _rescheduleJob(session);
    } catch (e, stackTrace) {
      session.log(
        'ForecastEvaluationJob: Fatal error: $e',
        level: LogLevel.error,
      );
      session.log('Stack trace: $stackTrace', level: LogLevel.error);

      // Reschedule even on error to keep the job running
      await _rescheduleJob(session);
    }
  }

  /// Expire old suggestion cards
  Future<void> _expireOldCards(Session session) async {
    final now = DateTime.now();
    
    // Get all OPEN cards with expiration times
    final openCards = await models.SuggestionCard.db.find(
      session,
      where: (t) => t.status.equals('OPEN'),
    );
    
    // Filter and update cards that have expired
    final expiredCards = openCards
        .where((card) =>
            card.expiresAt != null && card.expiresAt!.isBefore(now))
        .toList();
    
    if (expiredCards.isNotEmpty) {
      // Update each expired card
      for (final card in expiredCards) {
        await models.SuggestionCard.db.updateRow(
          session,
          card.copyWith(status: 'EXPIRED'),
        );
      }
    }

    session.log(
      'ForecastEvaluationJob: Expired ${expiredCards.length} old cards',
    );
  }

  /// Process a single user: fetch forecast, evaluate rules, create cards
  Future<void> _processUser(
    Session session,
    models.UserProfile user,
  ) async {
    if (user.locationLat == null || user.locationLng == null) {
      return;
    }

    // Get weather cache service
    final weatherCache = WeatherCache(session: session);

    // Fetch forecast (checks demo override first, then API, uses cache)
    final forecasts = await weatherCache.getForecast(
      userId: user.userId,
      lat: user.locationLat!,
      lng: user.locationLng!,
    );

    if (forecasts.isEmpty) {
      session.log(
        'ForecastEvaluationJob: No forecast data for user ${user.userId}',
      );
      return;
    }

    // Load enabled routines for this user
    final routines = await models.Routine.db.find(
      session,
      where: (t) =>
          t.userId.equals(user.userId) &
          t.enabled.equals(true),
    );

    if (routines.isEmpty) {
      session.log(
        'ForecastEvaluationJob: No enabled routines for user ${user.userId}',
      );
      return;
    }

    // Process each routine with each forecast window
    final engine = RuleEngine(session: session, userId: user.userId);

    for (final routine in routines) {
      for (final forecast in forecasts) {
        try {
          // Evaluate rules for this routine + forecast combination
          final card = await engine.evaluate(
            routineId: routine.id!,
            forecastWindow: forecast,
          );

          if (card != null) {
            session.log(
              'ForecastEvaluationJob: Created card ${card.id} for user ${user.userId}, routine ${routine.id}',
            );
          }
        } catch (e) {
          session.log(
            'ForecastEvaluationJob: Error evaluating routine ${routine.id}: $e',
            level: LogLevel.warning,
          );
          // Continue with next forecast
        }
      }
    }
  }

  /// Reschedule the job to run again in 60 minutes
  Future<void> _rescheduleJob(Session session) async {
    try {
      await session.serverpod.futureCalls.callWithDelay(
        const Duration(minutes: 60),
        identifier: 'ForecastEvaluationJob',
      ).forecastEvaluationJob.invoke(null);
      session.log('ForecastEvaluationJob: Rescheduled for next run in 60 minutes');
    } catch (e) {
      session.log(
        'ForecastEvaluationJob: Failed to reschedule: $e',
        level: LogLevel.error,
      );
    }
  }
}

