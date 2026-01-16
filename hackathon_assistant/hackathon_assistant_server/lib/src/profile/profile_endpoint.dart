import '../generated/protocol.dart' hide UserProfile;
import '../generated/user_profile.dart' as models;
import 'package:serverpod/serverpod.dart';

/// Profile endpoint for user profile management
class ProfileEndpoint extends Endpoint {
  /// Require authentication for this endpoint
  @override
  bool get requireLogin => true;

  /// Sets up user profile with timezone, location, routines, and preferences
  /// Matches PRD Section 14.1 POST /profile/setup
  Future<ProfileSetupResponse> setup(
    Session session,
    ProfileSetupRequest request,
  ) async {
    // Get authenticated user ID from Serverpod auth system
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('User must be authenticated');
    }

    // Get user identifier - convert to string for userId field
    final userIdString = authInfo.userIdentifier;

    // Validate timezone
    if (request.timezone.isEmpty) {
      throw Exception('Timezone is required');
    }

    // Validate time window if provided
    if (request.wakeTime != null &&
        request.sleepTime != null &&
        request.wakeTime!.isNotEmpty &&
        request.sleepTime!.isNotEmpty) {
      // Parse times (HH:mm format)
      final wakeParts = request.wakeTime!.split(':');
      final sleepParts = request.sleepTime!.split(':');
      
      if (wakeParts.length != 2 || sleepParts.length != 2) {
        throw Exception('Invalid time format. Use HH:mm');
      }

      final wakeHour = int.tryParse(wakeParts[0]);
      final wakeMin = int.tryParse(wakeParts[1]);
      final sleepHour = int.tryParse(sleepParts[0]);
      final sleepMin = int.tryParse(sleepParts[1]);

      if (wakeHour == null ||
          wakeMin == null ||
          sleepHour == null ||
          sleepMin == null) {
        throw Exception('Invalid time format. Use HH:mm');
      }

      // Note: For sleep/wake times, we don't validate start < end
      // because sleep time might be after midnight (e.g., 23:30 to 07:30)
    }

    // Validate routine window if provided
    if (request.routine != null &&
        request.routine!.windowStart != null &&
        request.routine!.windowEnd != null) {
      final startParts = request.routine!.windowStart!.split(':');
      final endParts = request.routine!.windowEnd!.split(':');

      if (startParts.length != 2 || endParts.length != 2) {
        throw Exception('Invalid time window format. Use HH:mm');
      }

      final startHour = int.tryParse(startParts[0]);
      final startMin = int.tryParse(startParts[1]);
      final endHour = int.tryParse(endParts[0]);
      final endMin = int.tryParse(endParts[1]);

      if (startHour == null ||
          startMin == null ||
          endHour == null ||
          endMin == null) {
        throw Exception('Invalid time window format. Use HH:mm');
      }

      // Validate start < end (for routine window)
      final startMinutes = startHour * 60 + startMin;
      final endMinutes = endHour * 60 + endMin;

      if (startMinutes >= endMinutes) {
        throw Exception('Time window start must be before end');
      }

      // Validate walk distance if provided
      if (request.routine!.type == 'WALK' &&
          request.routine!.walkDistanceKm != null) {
        if (request.routine!.walkDistanceKm! < 0 ||
            request.routine!.walkDistanceKm! > 50) {
          throw Exception('Walk distance must be between 0 and 50 km');
        }
      }
    }

    // Validate location if provided
    if (request.location != null) {
      if (request.location!.lat < -90 ||
          request.location!.lat > 90 ||
          request.location!.lng < -180 ||
          request.location!.lng > 180) {
        throw Exception('Location coordinates out of bounds');
      }
    }

    // Check if profile already exists
    final existingProfile = await models.UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userIdString),
    );

    models.UserProfile profile;
    if (existingProfile != null) {
      // Update existing profile
      profile = existingProfile.copyWith(
        timezone: request.timezone,
        wakeTime: request.wakeTime ?? existingProfile.wakeTime,
        sleepTime: request.sleepTime ?? existingProfile.sleepTime,
        weekendModeEnabled: request.weekendModeEnabled ?? existingProfile.weekendModeEnabled,
        nightQuietEnabled: request.nightQuietEnabled ?? existingProfile.nightQuietEnabled,
        weekendDelayStartTime: request.weekendDelayStartTime ?? existingProfile.weekendDelayStartTime,
        quietHoursStart: request.quietHoursStart ?? existingProfile.quietHoursStart,
        quietHoursEnd: request.quietHoursEnd ?? existingProfile.quietHoursEnd,
        locationLat: request.location?.lat ?? existingProfile.locationLat,
        locationLng: request.location?.lng ?? existingProfile.locationLng,
        locationCity: request.location?.city ?? existingProfile.locationCity,
        updatedAt: DateTime.now(),
      );
      await models.UserProfile.db.updateRow(session, profile);
    } else {
      // Create new profile
      profile = models.UserProfile(
        userId: userIdString,
        timezone: request.timezone,
        wakeTime: request.wakeTime,
        sleepTime: request.sleepTime,
        weekendModeEnabled: request.weekendModeEnabled ?? false,
        nightQuietEnabled: request.nightQuietEnabled ?? false,
        weekendDelayStartTime: request.weekendDelayStartTime,
        quietHoursStart: request.quietHoursStart,
        quietHoursEnd: request.quietHoursEnd,
        locationLat: request.location?.lat,
        locationLng: request.location?.lng,
        locationCity: request.location?.city,
        demoModeEnabled: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await models.UserProfile.db.insertRow(session, profile);
    }

    // Create routine if provided
    if (request.routine != null) {
      // Check if routine already exists for this user
      final existingRoutine = await Routine.db.findFirstRow(
        session,
        where: (t) =>
            t.userId.equals(userIdString) &
            t.type.equals(request.routine!.type),
      );

      // Build params JSON string
      String? paramsJson;
      if (request.routine!.type == 'WALK' &&
          request.routine!.walkDistanceKm != null) {
        paramsJson = '{"distanceKm": ${request.routine!.walkDistanceKm}}';
      }

      if (existingRoutine != null) {
        // Update existing routine
        final routine = existingRoutine.copyWith(
          defaultWindowStart: request.routine!.windowStart,
          defaultWindowEnd: request.routine!.windowEnd,
          params: paramsJson,
          enabled: true,
          updatedAt: DateTime.now(),
        );
        await Routine.db.updateRow(session, routine);
      } else {
        // Create new routine
        final routine = Routine(
          userId: userIdString,
          type: request.routine!.type,
          defaultWindowStart: request.routine!.windowStart,
          defaultWindowEnd: request.routine!.windowEnd,
          params: paramsJson,
          enabled: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await Routine.db.insertRow(session, routine);
      }
    }

    return ProfileSetupResponse(profileId: profile.id);
  }
}

