import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/istighfar_store.dart';
import '../../features/Splash/splash_screen.dart';
import '../../features/OnBoarding/onboarding_screen.dart';
import '../../features/MainPages/main_shell_page.dart';
import '../../features/HomeDashboard/home_dashboard_screen.dart';
import '../../features/Calendar/calendar_screen.dart';
import '../../features/Statistics/statistics_screen.dart';
import '../../features/Settings/settings_screen.dart';
import '../../features/Istighfar/log_screen.dart';
import '../../features/Istighfar/counter_screen.dart';
import '../../features/Istighfar/day_details_screen.dart';
import '../../features/Settings/about_screen.dart';
import '../../features/Settings/data_screen.dart';
import '../../features/Settings/phrases_screen.dart';
import '../../features/Settings/reminders_screen.dart';
import 'app_routes.dart';
import 'home_data.dart';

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
          builder: (context, state) => SplashScreen(
            onDone: () async {
              final completed = await hasCompletedOnboarding();
              if (!context.mounted) return;
              context.go(completed ? AppRoutes.home : AppRoutes.onboarding);
            },
          ),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (context, state) => OnboardingScreen(
            onLanguage: onLanguage,
            onFinish: (dailyGoal) async {
              await onFinish(dailyGoal);
              if (!context.mounted) return;
              context.go(AppRoutes.home);
            },
          ),
        ),
        GoRoute(
          path: AppRoutes.logIstighfar,
          builder: (context, state) {
            final extra = state.extra;
            return LogScreen(
              entry: extra is Entry ? extra : null,
              date: extra is DateTime ? extra : null,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.counter,
          builder: (context, state) => const CounterScreen(),
        ),
        GoRoute(
          path: AppRoutes.dayDetails,
          builder: (context, state) =>
              DayDetailsScreen(day: state.pathParameters['date']!),
        ),
        GoRoute(
          path: AppRoutes.about,
          builder: (context, state) => const AboutScreen(),
        ),
        GoRoute(
          path: AppRoutes.phrases,
          builder: (context, state) => const PhrasesScreen(),
        ),
        GoRoute(
          path: AppRoutes.reminders,
          builder: (context, state) => const RemindersScreen(),
        ),
        GoRoute(
          path: AppRoutes.dataManagement,
          builder: (context, state) => const DataScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) =>
              MainShellPage(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  builder: (context, state) => ListenableBuilder(
                    listenable: IstighfarStore.instance,
                    builder: (context, _) => HomeDashboardScreen(data: homeData()),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.calendar,
                  builder: (context, state) => const CalendarScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.statistics,
                  builder: (context, state) => const StatisticsScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.settings,
                  builder: (context, state) => const SettingsScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
