import 'package:flutter/material.dart' hide Text;

import '../l10n/text.dart';

extension ContextX on BuildContext {
  // Theme
  ThemeData get theme => Theme.of(this);

  // Typography
  TextTheme get text => Theme.of(this).textTheme;

  // Semantic colors
  ColorScheme get colors => Theme.of(this).colorScheme;

  // Theme mode
  bool get isDark => theme.brightness == Brightness.dark;

  // Secondary text
  Color get mutedText => colors.onSurfaceVariant;

  // Default card background
  Color get cardColor => colors.surfaceContainerLow;

  // Borders and dividers
  Color get borderColor => colors.outlineVariant;

  // Main screen background
  Color get backgroundColor => colors.surface;

  // Elevated card background
  Color get elevatedCardColor => colors.surfaceContainerLowest;

  // Primary brand color
  Color get primaryColor => colors.primary;

  // Show snackbar
  void showSnack(String message) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }
}