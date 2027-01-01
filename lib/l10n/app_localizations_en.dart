// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app => 'Istighfari';

  @override
  String get home => 'Home';

  @override
  String get calendar => 'Calendar';

  @override
  String get stats => 'Statistics';

  @override
  String get settings => 'Settings';

  @override
  String get today => 'Today\'s total';

  @override
  String get log => 'Log Istighfar';

  @override
  String get month => 'This month';

  @override
  String get active => 'Active days';

  @override
  String get recent => 'Recent activity';

  @override
  String get empty => 'No entries yet';

  @override
  String get amount => 'Amount';

  @override
  String get invalid => 'Enter 1 to 1,000,000';

  @override
  String get save => 'Save';

  @override
  String get failed => 'Could not save, try again';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Delete this entry?';

  @override
  String get goal => 'Daily goal (empty to disable)';

  @override
  String get soon => 'Coming in the next phase';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String ofGoal(int goal) {
    return 'of your daily goal ($goal)';
  }
}
