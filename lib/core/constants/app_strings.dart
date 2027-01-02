import '../l10n/app_locale.dart';

/// English texts of the app. Each one is also the KEY of its Arabic pair in
/// core/l10n/translations_ar.dart (the Text widget translates it when needed).
abstract final class AppStrings {

  // Common
  static const appName = 'Istighfari';
  static const tagline = 'A calm space to record your daily Istighfar, without pressure';
  static const offlinePrivate = 'Works offline • Fully private';
  static const next = 'Next';
  static const skip = 'Skip';
  static const back = 'Back';
  static const getStarted = 'Get Started';
  static const save = 'Save';
  static const cancel = 'Cancel';
  static const edit = 'Edit';
  static const delete = 'Delete';
  static const reset = 'Reset';
  static const retry = 'Retry';

  // Onboarding
  static const welcomeTitle = 'Welcome to Istighfari';
  static const welcomeBody = 'Record your Istighfar and keep going calmly, away from comparison and pressure.';
  static const chooseLanguage = 'Choose language';
  static const trackingTitle = 'Record your Istighfar with ease';
  static const trackingBody = 'Use your fingers, a Misbaha or a digital counter, then note the number in seconds.';
  static const anyNumber = 'Any number, at any time';
  static const goalsTitle = 'Optional goals, no stress';
  static const goalsBody = 'No forced streaks or worrying alerts. Set a gentle goal, or turn goals off at any time.';
  static const gentleGoal = 'A gentle daily goal';
  static const optional = 'Optional';
  static const completelyOptional = 'Completely optional';
  static const noStreaks = 'No streaks or pressure';
  static const changeAnytime = 'Change or stop any time';
  static const noGoal = 'No goal';

  // Navigation
  static const navHome = 'Home';
  static const navCalendar = 'Calendar';
  static const navStatistics = 'Statistics';
  static const navSettings = 'Settings';

  // Home
  static const welcome = 'Welcome';
  static const homeSubtitle = 'Let us keep seeking forgiveness';
  static const todayTotal = 'Today\'s total';
  static const monthTotal = 'Monthly total';
  static const activeDays = 'Active days';
  static const recentActivity = 'Recent activity';
  static const today = 'Today';
  static const noEntries = 'No entries yet';

  // Log
  static const logIstighfar = 'Log Istighfar';
  static const howMany = 'How many times did you seek forgiveness today?';
  static const date = 'Date';
  static const phrase = 'Phrase (optional)';
  static const invalidAmount = 'Enter a number from 1 to 1,000,000';
  static const saved = 'Saved';
  static const saveFailed = 'Could not save, please try again';

  // Calendar and statistics
  static const dayDetails = 'Day details';
  static const entries = 'Entries';
  static const istighfar = 'Istighfar';
  static const deleteEntryTitle = 'Delete this entry?';
  static const week = 'Week';
  static const month = 'Month';
  static const bestDay = 'Best day';
  static const dailyAverage = 'Daily average';
  static const goalCompletion = 'Goal completion';
  static const noData = 'No data for this period';

  // Settings
  static const language = 'Language';
  static const appearance = 'Appearance';
  static const themeSystem = 'System';
  static const themeLight = 'Light';
  static const themeDark = 'Dark';
  static const dailyGoal = 'Daily goal';
  static const monthlyGoal = 'Monthly goal';
  static const phrases = 'Istighfar phrases';
  static const addPhrase = 'Add phrase';
  static const defaultPhrase = 'Default phrase';
  static const reminders = 'Optional reminders';
  static const addReminder = 'Add reminder';
  static const permissionDenied = 'Notifications are not allowed';
  static const dataManagement = 'Data management';
  static const exportData = 'Export my data';
  static const importData = 'Import data';
  static const deleteAll = 'Delete all data';
  static const deleteAllBody = 'All entries will be removed permanently.';
  static const about = 'About';
  static const privacyPolicy = 'Privacy Policy';

  // Counter
  static const counter = 'Digital counter';
  static const saveSession = 'Save session';
  static const resetTitle = 'Reset the counter?';

  // Errors
  static const errorTitle = 'Something went wrong';

  // Home extras
  static const yesterday = 'Yesterday';
  static const viewAll = 'View all';
  static const counterSubtitle = 'A quick counter for live sessions';

  static const noPhrase = 'No phrase';
  static const orCounter = 'Or use the digital counter';
  static const tapToCount = 'Tap inside the circle to count';
  static const dayTotalCaption = 'Total Istighfar on this day';
  static const addForDay = 'Add Istighfar for this day';

  static const total = 'Total';
  static const highest = 'Highest';
  static const darkMode = 'Dark mode';
  static const goalsSection = 'Goals (optional)';
  static const aboutBody = 'A calm personal app to record your daily Istighfar, whether you count on your fingers, a Misbaha or the digital counter.';
  static const privacyBody = 'Works fully offline. It collects no personal data and has no ads or tracking.';

  static const archived = 'Archived';
  static const copied = 'Backup copied. Paste it somewhere safe.';
  static const importHint = 'Paste your backup here';
  static const importFailed = 'This backup is not valid';
  static const reminderBody = 'A gentle moment for Istighfar';
  static const enableReminders = 'Enable gentle reminders';

  // Texts with values
  static String ofDailyGoal(int goal) => switch (AppLocale.languageCode) {
    'ar' => 'من هدفك اليومي الاختياري ($goal)',
    'tr' => 'isteğe bağlı günlük hedefin: $goal',
    _ => 'of your optional daily goal ($goal)',
  };

  static String istighfarCount(int n) => switch (AppLocale.languageCode) {
    'ar' => '$n استغفار',
    'tr' => '$n istiğfar',
    _ => '$n Istighfar',
  };

  static String versionLabel(String v) => switch (AppLocale.languageCode) {
    'ar' => 'الإصدار $v',
    'tr' => 'Sürüm $v',
    _ => 'Version $v',
  };
}
