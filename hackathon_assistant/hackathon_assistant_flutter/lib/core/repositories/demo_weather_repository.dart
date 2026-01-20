import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';
import '../providers/serverpod_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository for demo weather override API calls
class DemoWeatherRepository {
  final Client client;

  DemoWeatherRepository(this.client);

  /// Sets demo weather override via POST /demoWeather/setWeatherOverride
  Future<void> setWeatherOverride({
    required String precip,
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      await client.demoWeather.setWeatherOverride(
        precip,
        start,
        end,
      );
    } catch (e) {
      throw Exception('Failed to set weather override: $e');
    }
  }

  /// Removes demo weather override via DELETE /demoWeather/removeWeatherOverride
  Future<void> removeWeatherOverride() async {
    try {
      await client.demoWeather.removeWeatherOverride();
    } catch (e) {
      throw Exception('Failed to remove weather override: $e');
    }
  }
}

/// Provider for DemoWeatherRepository
final demoWeatherRepositoryProvider =
    Provider<DemoWeatherRepository>((ref) {
  final client = ref.watch(serverpodClientProvider);
  return DemoWeatherRepository(client);
});

