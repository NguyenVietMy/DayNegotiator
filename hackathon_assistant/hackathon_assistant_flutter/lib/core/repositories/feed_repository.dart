import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';
import '../providers/serverpod_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository for feed-related API calls
class FeedRepository {
  final Client client;

  FeedRepository(this.client);

  /// Fetches today's feed of suggestion cards via GET /today/feed
  /// Matches PRD Section 14.2
  Future<List<SuggestionCard>> getTodayFeed({String? date}) async {
    try {
      // Note: This assumes a 'feed' endpoint exists on the client
      // If not yet implemented, this will need to be added to the server
      // For now, we'll use a direct HTTP call as a workaround
      // TODO: Add feed endpoint to server and update this to use client.feed.getTodayFeed(date)
      
      // Temporary: Return empty list until endpoint is implemented
      // Once endpoint exists, replace with:
      // return await client.feed.getTodayFeed(date: date);
      return [];
    } catch (e) {
      throw Exception('Failed to fetch today feed: $e');
    }
  }

  /// Acts on a suggestion card via POST /suggestions/{id}/act
  /// Matches PRD Section 14.3
  Future<void> actOnSuggestion({
    required int suggestionId,
    required String actionType,
    Map<String, dynamic>? payload,
  }) async {
    try {
      // Note: This assumes a 'suggestions' endpoint exists on the client
      // If not yet implemented, this will need to be added to the server
      // TODO: Add suggestions endpoint to server and update this to use client.suggestions.act(...)
      
      // Temporary: Throw unimplemented until endpoint is ready
      throw UnimplementedError('Suggestion action endpoint not yet implemented');
    } catch (e) {
      throw Exception('Failed to act on suggestion: $e');
    }
  }
}

/// Provider for FeedRepository
final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  final client = ref.watch(serverpodClientProvider);
  return FeedRepository(client);
});

