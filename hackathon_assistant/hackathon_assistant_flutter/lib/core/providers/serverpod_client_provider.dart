import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';

/// Provider for the Serverpod client
final serverpodClientProvider = Provider<Client>((ref) {
  throw UnimplementedError('Serverpod client must be initialized in main.dart');
});

/// Provider for the server URL
final serverUrlProvider = Provider<String>((ref) {
  throw UnimplementedError('Server URL must be initialized in main.dart');
});

