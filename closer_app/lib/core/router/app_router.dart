import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/partner_connection_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/calendar/calendar_screen.dart';
import '../../features/ideas/ideas_screen.dart';
import '../../features/bucket_list/bucket_list_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../shell/main_shell.dart';

/// App route paths.
class AppRoutes {
  AppRoutes._();

  static const String onboarding = '/onboarding';
  static const String partnerConnection = '/partner-connection';
  static const String home = '/';
  static const String calendar = '/calendar';
  static const String ideas = '/ideas';
  static const String bucketList = '/dreams';
  static const String profile = '/profile';
  static const String addDate = '/add-date';
  static const String dateDetail = '/date/:id';
  static const String ideaDetail = '/idea/:id';
}

/// Global navigation key.
final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

/// App router configuration using GoRouter.
class AppRouter {
  AppRouter._();

  // Track if user is onboarded (in real app, this would come from state management)
  static bool isOnboarded = false;
  static bool isPartnerConnected = false;

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isOnboardingRoute = state.matchedLocation == AppRoutes.onboarding;
      final isPartnerRoute = state.matchedLocation == AppRoutes.partnerConnection;

      // If not onboarded, redirect to onboarding
      if (!isOnboarded && !isOnboardingRoute && !isPartnerRoute) {
        return AppRoutes.onboarding;
      }

      // If onboarded but partner not connected
      if (isOnboarded && !isPartnerConnected && !isPartnerRoute && !isOnboardingRoute) {
        return AppRoutes.partnerConnection;
      }

      // If onboarded and trying to access onboarding
      if (isOnboarded && isPartnerConnected && (isOnboardingRoute || isPartnerRoute)) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      // Onboarding routes (outside shell)
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OnboardingScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: AppRoutes.partnerConnection,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const PartnerConnectionScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            );
          },
        ),
      ),

      // Main app shell with bottom navigation
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.calendar,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CalendarScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.ideas,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: IdeasScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.bucketList,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: BucketListScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),
    ],
  );

  /// Mark user as onboarded and refresh router.
  static void completeOnboarding() {
    isOnboarded = true;
    router.refresh();
  }

  /// Mark partner as connected and refresh router.
  static void completePartnerConnection() {
    isPartnerConnected = true;
    router.refresh();
  }

  /// Reset for logout.
  static void logout() {
    isOnboarded = false;
    isPartnerConnected = false;
    router.go(AppRoutes.onboarding);
  }
}

/// Extension for easier navigation.
extension NavigationExtension on BuildContext {
  void navigateTo(String route) => GoRouter.of(this).go(route);
  void pushTo(String route) => GoRouter.of(this).push(route);
  void popRoute() => GoRouter.of(this).pop();
}
