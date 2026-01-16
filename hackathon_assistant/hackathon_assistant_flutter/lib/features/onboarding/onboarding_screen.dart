import 'package:flutter/material.dart';

/// Onboarding screen for initial user setup
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Onboarding'),
      ),
      body: const Center(
        child: Text('Onboarding Screen - To be implemented'),
      ),
    );
  }
}

