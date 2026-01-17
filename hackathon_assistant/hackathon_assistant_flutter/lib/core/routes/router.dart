import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/today_feed/today_feed_screen.dart';
import '../../features/plan/plan_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../screens/sign_in_screen.dart';
import '../../main.dart';
import '../widgets/main_shell.dart';

/// App router configuration using GoRouter
/// Listens to authentication state changes and redirects accordingly
/// Must be called after client is initialized in main()
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/today-feed',
    refreshListenable: client.auth.authInfoListenable,
    redirect: (context, state) {
      final isAuthenticated = client.auth.isAuthenticated;
      final isSignInRoute = state.matchedLocation == '/sign-in';

      // If not authenticated and not on sign-in page, redirect to sign-in
      if (!isAuthenticated && !isSignInRoute) {
        return '/sign-in';
      }

      // If authenticated and on sign-in page, redirect to today-feed
      if (isAuthenticated && isSignInRoute) {
        return '/today-feed';
      }

      // Allow navigation to other routes if authenticated
      return null;
    },
    routes: [
      GoRoute(
        path: '/sign-in',
        name: 'sign-in',
        builder: (context, state) => const SignInScreen(child: SizedBox()),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      // Shell route for main app screens with bottom navigation
      ShellRoute(
        builder: (context, state, child) {
          return MainShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/today-feed',
            name: 'today-feed',
            builder: (context, state) => const TodayFeedScreen(),
          ),
          GoRoute(
            path: '/plan',
            name: 'plan',
            builder: (context, state) => const PlanScreen(),
          ),
          GoRoute(
            path: '/settings',
            name: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
}

