import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';
import '../providers/serverpod_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository for profile-related API calls
class ProfileRepository {
  final Client client;

  ProfileRepository(this.client);

  /// Sets up user profile via POST /profile/setup
  /// Matches PRD Section 14.1
  Future<ProfileSetupResponse> setupProfile(ProfileSetupRequest request) async {
    try {
      return await client.profile.setup(request);
    } catch (e) {
      throw Exception('Failed to setup profile: $e');
    }
  }
}

/// Provider for ProfileRepository
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final client = ref.watch(serverpodClientProvider);
  return ProfileRepository(client);
});

