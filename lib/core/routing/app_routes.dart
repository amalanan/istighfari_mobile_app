abstract final class AppRoutes {
  // =========================
  // App Entry
  // =========================

  static const splash = '/';
  static const onboarding = '/onboarding';

  // =========================
  // Main Navigation Tabs
  // =========================

  static const home = '/home';
  static const calendar = '/calendar';
  static const statistics = '/statistics';
  static const settings = '/settings';

  // =========================
  // Istighfar
  // =========================

  static const logIstighfar = '/log-istighfar';
  static const counter = '/counter';

  // =========================
  // Calendar & History
  // =========================

  static const dayDetails = '/calendar/day/:date';

  static String dayDetailsFor(String date) {
    return '/calendar/day/$date';
  }

  // =========================
  // Settings Subpages
  // =========================

  static const phrases = '/settings/phrases';
  static const reminders = '/settings/reminders';
  static const dataManagement = '/settings/data';

  // =========================
  // Other
  // =========================

  static const about = '/about';
}