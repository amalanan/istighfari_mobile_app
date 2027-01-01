import 'package:flutter/material.dart';

import '../storage/local_storage.dart';

/// Manages the app's selected theme mode.
///
/// Available modes:
/// - ThemeMode.system
/// - ThemeMode.light
/// - ThemeMode.dark
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController()
      : super(LocalStorage.instance.themeMode);

  /// Global instance initialized once in main().
  static late ThemeController instance;

  /// Updates the current theme and saves the selection locally.
  Future<void> setMode(ThemeMode mode) async {
    if (value == mode) return;

    // Update the UI immediately.
    value = mode;

    // Persist the selected theme.
    await LocalStorage.instance.setThemeMode(mode);
  }
}