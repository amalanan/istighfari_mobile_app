
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/Splash/splash_screen.dart';
import '../../features/OnBoarding/onboarding_screen.dart';

import '../../features/MainPages/main_shell_page.dart';
import '../../features/HomeDashboard/home_dashboard_screen.dart';
import '../../features/Calendar/calendar_screen.dart';
import '../../features/Statistics/statistics_screen.dart';
import '../../features/Settings/settings_screen.dart';

import 'app_routes.dart';

abstract final class AppRouter {
  static GoRouter createRouter({
    required Future<bool> Function() hasCompletedOnboarding,
    required ValueChanged<String> onLanguage,
    required Future<void> Function(int? dailyGoal) onFinish,
  }) {
    return GoRouter(
      initialLocation: AppRoutes.splash,

      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) {
            return SplashScreen(
              onDone: () async {
                final completed =
                await hasCompletedOnboarding();

                if (!context.mounted) return;

                context.go(
                  completed
                      ? AppRoutes.home
                      : AppRoutes.onboarding,
                );
              },
            );
          },
        ),

        GoRoute(
          path: AppRoutes.onboarding,
          builder: (context, state) {
            return OnboardingScreen(
              onLanguage: onLanguage,
              onFinish: (dailyGoal) async {
                await onFinish(dailyGoal);

                if (!context.mounted) return;

                context.go(AppRoutes.home);
              },
            );
          },
        ),

        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return MainShellPage(
              navigationShell: navigationShell,
            );
          },

          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  builder: (context, state) =>
                  const HomeDashboardScreen(),
                ),
              ],
            ),

            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.calendar,
                  builder: (context, state) =>
                  const CalendarScreen(),
                ),
              ],
            ),

            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.statistics,
                  builder: (context, state) =>
                  const StatisticsScreen(),
                ),
              ],
            ),

            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.settings,
                  builder: (context, state) =>
                  const SettingsScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
