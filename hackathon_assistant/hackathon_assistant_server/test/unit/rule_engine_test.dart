import 'dart:convert';
import 'package:test/test.dart';
import 'package:serverpod/serverpod.dart';
import '../../lib/src/services/rule_engine.dart';
import '../integration/test_tools/serverpod_test_tools.dart';
import '../../lib/src/generated/protocol.dart';
import '../../lib/src/generated/routine.dart' as models;
import '../../lib/src/generated/user_profile.dart' as models;
import '../../lib/src/generated/suggestion_card.dart' as models;

void main() {
  withServerpod('RuleEngine R1 Tests', (sessionBuilder, endpoints) {
    group('R1 Rule: Heavy rain overlaps walk window', () {
      late String testUserId;
      late int testRoutineId;
      late models.UserProfile testProfile;

      setUp(() async {
        // Create test user profile
        testUserId = 'test_user_${DateTime.now().millisecondsSinceEpoch}';
        testProfile = models.UserProfile(
          userId: testUserId,
          timezone: 'America/New_York',
          wakeTime: '07:00',
          sleepTime: '23:00',
          weekendModeEnabled: false,
          nightQuietEnabled: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await models.UserProfile.db.insertRow(sessionBuilder(), testProfile);

        // Create test walk routine
        final routine = models.Routine(
          userId: testUserId,
          type: 'WALK',
          defaultWindowStart: '16:30',
          defaultWindowEnd: '18:00',
          params: '{"distanceKm": 3.0}',
          enabled: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        final insertedRoutine =
            await models.Routine.db.insertRow(sessionBuilder(), routine);
        testRoutineId = insertedRoutine.id!;
      });

      tearDown(() async {
        final session = sessionBuilder();
        // Clean up test data
        await models.SuggestionCard.db.deleteWhere(
          session,
          where: (t) => t.userId.equals(testUserId),
        );
        await models.Routine.db.deleteWhere(
          session,
          where: (t) => t.userId.equals(testUserId),
        );
        await models.UserProfile.db.deleteWhere(
          session,
          where: (t) => t.userId.equals(testUserId),
        );
      });

      test('R1 triggers when heavy rain overlaps walk window', () async {
        final session = sessionBuilder();
        final engine = RuleEngine(session: session, userId: testUserId);

        // Create forecast with heavy rain (6mm/hr) overlapping routine window
        final now = DateTime.now();
        final forecastWindow = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 16, 0), // 4:00 PM
          end: DateTime(now.year, now.month, now.day, 17, 30), // 5:30 PM
          precipIntensity: 6.0, // Heavy rain (> 5mm/hr)
        );

        final card = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow,
        );

        expect(card, isNotNull);
        expect(card!.type, equals('WEATHER_WALK_NEGOTIATION'));
        expect(card.status, equals('OPEN'));
        expect(card.userId, equals(testUserId));
        expect(card.title, contains('Heavy rain'));
        expect(card.dedupeKey, isNotNull);
        expect(card.context, isNotNull);

        // Verify context JSON structure
        final context = card.context!;
        expect(context, contains('routineId'));
        expect(context, contains('forecastWindow'));
        expect(context, contains('severity'));
      });

      test('R1 does not trigger when precipitation is below threshold', () async {
        final session = sessionBuilder();
        final engine = RuleEngine(session: session, userId: testUserId);

        // Create forecast with light rain (2mm/hr) - below threshold
        final now = DateTime.now();
        final forecastWindow = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 16, 0),
          end: DateTime(now.year, now.month, now.day, 17, 30),
          precipIntensity: 2.0, // Light rain (< 5mm/hr)
        );

        final card = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow,
        );

        expect(card, isNull);
      });

      test('R1 does not trigger when forecast does not overlap routine window',
          () async {
        final session = sessionBuilder();
        final engine = RuleEngine(session: session, userId: testUserId);

        // Create forecast with heavy rain but outside routine window
        final now = DateTime.now();
        final forecastWindow = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 14, 0), // 2:00 PM
          end: DateTime(now.year, now.month, now.day, 15, 0), // 3:00 PM
          precipIntensity: 6.0, // Heavy rain
        );

        final card = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow,
        );

        expect(card, isNull);
      });

      test('R1 does not trigger for non-WALK routines', () async {
        final session = sessionBuilder();
        
        // Create HYDRATE routine
        final hydrateRoutine = models.Routine(
          userId: testUserId,
          type: 'HYDRATE',
          defaultWindowStart: '16:30',
          defaultWindowEnd: '18:00',
          enabled: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        final insertedRoutine =
            await models.Routine.db.insertRow(session, hydrateRoutine);

        final engine = RuleEngine(session: session, userId: testUserId);

        final now = DateTime.now();
        final forecastWindow = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 16, 0),
          end: DateTime(now.year, now.month, now.day, 17, 30),
          precipIntensity: 6.0,
        );

        final card = await engine.evaluate(
          routineId: insertedRoutine.id!,
          forecastWindow: forecastWindow,
        );

        expect(card, isNull);

        // Cleanup
        await models.Routine.db.deleteRow(session, insertedRoutine);
      });

      test('DedupeKey generation creates unique keys', () async {
        final session = sessionBuilder();
        final engine = RuleEngine(session: session, userId: testUserId);

        final now = DateTime.now();
        final forecastWindow1 = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 16, 0),
          end: DateTime(now.year, now.month, now.day, 17, 30),
          precipIntensity: 6.0,
        );

        // First evaluation
        final card1 = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow1,
        );

        expect(card1, isNotNull);

        // Second evaluation with same forecast should return existing card
        final card2 = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow1,
        );

        expect(card2, isNotNull);
        expect(card2!.id, equals(card1!.id)); // Same card
        expect(card2.dedupeKey, equals(card1.dedupeKey));
      });

      test('DedupeKey differs for different forecast buckets', () async {
        final session = sessionBuilder();
        final engine = RuleEngine(session: session, userId: testUserId);

        final now = DateTime.now();
        
        // First forecast window (hour 16)
        final forecastWindow1 = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 16, 0),
          end: DateTime(now.year, now.month, now.day, 17, 0),
          precipIntensity: 6.0,
        );

        // Second forecast window (hour 17) - different bucket
        final forecastWindow2 = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 17, 0),
          end: DateTime(now.year, now.month, now.day, 18, 0),
          precipIntensity: 6.0,
        );

        final card1 = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow1,
        );

        final card2 = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow2,
        );

        expect(card1, isNotNull);
        expect(card2, isNotNull);
        expect(card1!.dedupeKey, isNot(equals(card2!.dedupeKey)));
      });

      test('Card context JSON matches PRD structure', () async {
        final session = sessionBuilder();
        final engine = RuleEngine(session: session, userId: testUserId);

        final now = DateTime.now();
        final forecastWindow = ForecastWindow(
          start: DateTime(now.year, now.month, now.day, 16, 0),
          end: DateTime(now.year, now.month, now.day, 17, 30),
          precipIntensity: 6.0,
        );

        final card = await engine.evaluate(
          routineId: testRoutineId,
          forecastWindow: forecastWindow,
        );

        expect(card, isNotNull);
        expect(card!.context, isNotNull);

        // Parse and verify context JSON structure
        final contextMap = jsonDecode(card.context!);
        expect(contextMap, isA<Map<String, dynamic>>());
        expect(contextMap['routineId'], equals(testRoutineId));
        expect(contextMap['routineSnapshot'], isA<Map>());
        expect(contextMap['forecastWindow'], isA<Map>());
        expect(contextMap['severity'], equals('HEAVY'));

        // Verify routineSnapshot structure
        final routineSnapshot = contextMap['routineSnapshot'] as Map;
        expect(routineSnapshot['type'], equals('WALK'));
        expect(routineSnapshot['defaultWindowStart'], equals('16:30'));
        expect(routineSnapshot['defaultWindowEnd'], equals('18:00'));

        // Verify forecastWindow structure
        final forecastWindowData = contextMap['forecastWindow'] as Map;
        expect(forecastWindowData['precipIntensity'], equals(6.0));
        expect(forecastWindowData['start'], isA<String>());
        expect(forecastWindowData['end'], isA<String>());
      });
    });
  });
}

