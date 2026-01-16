import 'dart:io';
import 'package:hackathon_assistant_client/hackathon_assistant_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:go_router/go_router.dart';

import 'core/routes/router.dart';
import 'core/providers/serverpod_client_provider.dart';

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app. The client is generated from your server code
/// and is set up to connect to a Serverpod running on a local server on
/// the default port. You will need to modify this to connect to staging or
/// production servers.
late final Client client;

late String serverUrl;
late final GoRouter appRouter;

/// Gets the server URL, handling platform-specific requirements
Future<String> _getServerUrl() async {
  // Check if SERVER_URL is provided via dart-define
  const envServerUrl = String.fromEnvironment('SERVER_URL');
  if (envServerUrl.isNotEmpty) {
    return envServerUrl;
  }

  // For Android emulator, use 10.0.2.2 instead of localhost
  // For iOS simulator, localhost works fine
  // For physical devices, you need to use your computer's IP address
  String host = 'localhost';
  if (Platform.isAndroid) {
    // Check if running on emulator (this is a simple check)
    // In production, you might want more sophisticated detection
    host = '10.0.2.2'; // Android emulator special IP for host machine
  }

  return 'http://$host:8080';
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Get server URL with platform-specific handling
  serverUrl = await _getServerUrl();

  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  client.auth.initialize();

  // Create router after client is initialized
  appRouter = createAppRouter();

  runApp(
    ProviderScope(
      overrides: [
        serverpodClientProvider.overrideWithValue(client),
        serverUrlProvider.overrideWith((ref) => serverUrl),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DayNegotiator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
