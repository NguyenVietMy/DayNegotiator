import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../main.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_onAuthStateChanged);
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthStateChanged);
    super.dispose();
  }

  void _onAuthStateChanged() {
    if (client.auth.isAuthenticated && mounted) {
      // Navigate to onboarding after successful authentication
      context.go('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SignInWidget(
            client: client,
            onAuthenticated: () {
              // Navigation will be handled by _onAuthStateChanged listener
            },
          ),
        ),
      ),
    );
  }
}
