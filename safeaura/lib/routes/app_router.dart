// lib/routes/app_router.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/app_provider.dart';

import '../screens/splash/splash_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';

import '../screens/home/main_shell.dart';
import '../screens/home/home_screen.dart';

import '../screens/sos/sos_screen.dart';
import '../screens/sos/shake_test_screen.dart';
import '../screens/map/map_screen.dart';
import '../screens/alerts/alerts_screen.dart';

import '../screens/profile/profile_screen.dart';
import '../screens/home/contacts_screen.dart';
import '../screens/profile/settings_screen.dart';

// ================================================================
// APP ROUTES
// ================================================================

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  static const String login = '/login';
  static const String register = '/register';

  static const String main = '/main';
  static const String home = '/main/home';
  static const String sos = '/main/sos';
  static const String map = '/main/map';
  static const String alerts = '/main/alerts';
  static const String profile = '/main/profile';

  static const String contacts = '/contacts';
  static const String settings = '/settings';

  // Shake Detection Test
  static const String shakeTest = '/shake-test';
}

// ================================================================
// CREATE ROUTER
// ================================================================

GoRouter createRouter(AuthProvider auth) {
  return GoRouter(
    initialLocation: AppRoutes.splash,

    refreshListenable: auth,

    redirect: (context, state) {
      final location = state.matchedLocation;

      final isLoggedIn = auth.isLoggedIn;
      final hasSeenOnboarding = auth.hasSeenOnboarding;

      // ----------------------------------------------------------
      // SPLASH
      // ----------------------------------------------------------

      if (location == AppRoutes.splash) {
        return null;
      }

      // ----------------------------------------------------------
      // ONBOARDING
      // ----------------------------------------------------------

      if (!hasSeenOnboarding) {
        if (location == AppRoutes.onboarding) {
          return null;
        }

        return AppRoutes.onboarding;
      }

      // ----------------------------------------------------------
      // LOGIN / REGISTER
      // ----------------------------------------------------------

      if (!isLoggedIn) {
        if (location == AppRoutes.login ||
            location == AppRoutes.register) {
          return null;
        }

        return AppRoutes.login;
      }

      // ----------------------------------------------------------
      // ALREADY LOGGED IN
      // ----------------------------------------------------------

      if (isLoggedIn &&
          (location == AppRoutes.login ||
              location == AppRoutes.register)) {
        return AppRoutes.main;
      }

      return null;
    },

    // ============================================================
    // ROUTES
    // ============================================================

    routes: [
      // ----------------------------------------------------------
      // SPLASH
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) {
          return _fade(
            const SplashScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // ONBOARDING
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) {
          return _fade(
            const OnboardingScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // LOGIN
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) {
          return _slide(
            const LoginScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // REGISTER
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) {
          return _slide(
            const RegisterScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // CONTACTS
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.contacts,
        pageBuilder: (context, state) {
          return _slide(
            const ContactsScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // SETTINGS
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.settings,
        pageBuilder: (context, state) {
          return _slide(
            const SettingsScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // SHAKE DETECTION TEST
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.shakeTest,
        pageBuilder: (context, state) {
          return _slide(
            const ShakeTestScreen(),
          );
        },
      ),

      // ----------------------------------------------------------
      // MAIN SHELL
      // ----------------------------------------------------------

      ShellRoute(
        builder: (context, state, child) {
          return MainShell(
            child: child,
          );
        },

        routes: [
          // HOME

          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) {
              return _noTransition(
                const HomeScreen(),
              );
            },
          ),

          // SOS

          GoRoute(
            path: AppRoutes.sos,
            pageBuilder: (context, state) {
              return _noTransition(
                const SosScreen(),
              );
            },
          ),

          // MAP

          GoRoute(
            path: AppRoutes.map,
            pageBuilder: (context, state) {
              return _noTransition(
                const MapScreen(),
              );
            },
          ),

          // ALERTS

          GoRoute(
            path: AppRoutes.alerts,
            pageBuilder: (context, state) {
              return _noTransition(
                const AlertsScreen(),
              );
            },
          ),

          // PROFILE

          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) {
              return _noTransition(
                const ProfileScreen(),
              );
            },
          ),
        ],
      ),

      // ----------------------------------------------------------
      // MAIN → HOME
      // ----------------------------------------------------------

      GoRoute(
        path: AppRoutes.main,
        redirect: (context, state) {
          return AppRoutes.home;
        },
      ),
    ],
  );
}

// ================================================================
// FADE TRANSITION
// ================================================================

Page _fade(Widget child) {
  return CustomTransitionPage(
    child: child,
    transitionsBuilder: (
      context,
      animation,
      secondaryAnimation,
      child,
    ) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  );
}

// ================================================================
// SLIDE TRANSITION
// ================================================================

Page _slide(Widget child) {
  return CustomTransitionPage(
    child: child,
    transitionsBuilder: (
      context,
      animation,
      secondaryAnimation,
      child,
    ) {
      final slideAnimation = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        ),
      );

      return SlideTransition(
        position: slideAnimation,
        child: child,
      );
    },
  );
}

// ================================================================
// NO TRANSITION
// ================================================================

Page _noTransition(Widget child) {
  return NoTransitionPage(
    child: child,
  );
}