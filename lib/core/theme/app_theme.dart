import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);

  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.brandSage,
      brightness: brightness,
    ).copyWith(
      // Primary
      primary: isDark
          ? AppColors.darkPrimary
          : AppColors.lightPrimary,

      onPrimary: isDark
          ? AppColors.darkOnPrimary
          : AppColors.lightOnPrimary,

      primaryContainer: isDark
          ? AppColors.darkPrimaryContainer
          : AppColors.lightPrimaryContainer,

      onPrimaryContainer: isDark
          ? AppColors.darkOnPrimaryContainer
          : AppColors.lightOnPrimaryContainer,

      // Secondary
      secondary: isDark
          ? AppColors.darkSecondary
          : AppColors.lightSecondary,

      onSecondary: isDark
          ? AppColors.darkOnSecondary
          : AppColors.lightOnSecondary,

      secondaryContainer: isDark
          ? AppColors.darkSecondaryContainer
          : AppColors.lightSecondaryContainer,

      onSecondaryContainer: isDark
          ? AppColors.darkOnSecondaryContainer
          : AppColors.lightOnSecondaryContainer,

      // Error
      error: isDark
          ? AppColors.darkError
          : AppColors.lightError,

      onError: isDark
          ? AppColors.darkOnError
          : AppColors.lightOnError,

      errorContainer: isDark
          ? AppColors.darkErrorContainer
          : AppColors.lightErrorContainer,

      onErrorContainer: isDark
          ? AppColors.darkOnErrorContainer
          : AppColors.lightOnErrorContainer,

      // Surfaces
      surface: isDark
          ? AppColors.darkBackground
          : AppColors.warmCream,

      onSurface: isDark
          ? AppColors.darkText
          : AppColors.lightText,

      surfaceContainerLowest: isDark
          ? AppColors.darkSurfaceContainerLowest
          : AppColors.white,

      surfaceContainerLow: isDark
          ? AppColors.darkSurfaceContainerLow
          : AppColors.lightSurfaceContainerLow,

      surfaceContainer: isDark
          ? AppColors.darkSurfaceContainer
          : AppColors.lightSurfaceContainer,

      surfaceContainerHigh: isDark
          ? AppColors.darkSurfaceContainerHigh
          : AppColors.lightSurfaceContainerHigh,

      // Variants and outlines
      onSurfaceVariant: isDark
          ? AppColors.darkOnSurfaceVariant
          : AppColors.lightOnSurfaceVariant,

      outline: isDark
          ? AppColors.darkOutline
          : AppColors.lightOutline,

      outlineVariant: isDark
          ? AppColors.darkOutlineVariant
          : AppColors.lightOutlineVariant,

      // Additional semantic colors
      surfaceTint: isDark
          ? AppColors.darkPrimary
          : AppColors.lightPrimary,
    );

    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamily,
      fontFamilyFallback: AppTextStyles.fontFamilyFallback,
      colorScheme: scheme,
    );

    final textTheme = AppTextStyles.build(
      base.textTheme,
      scheme.onSurface,
    );

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
    );

    OutlineInputBorder outline(
        Color color, [
          double width = 1,
        ]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        borderSide: BorderSide(
          color: color,
          width: width,
        ),
      );
    }

    return base.copyWith(
      colorScheme: scheme,

      // Background
      scaffoldBackgroundColor: scheme.surface,

      // Typography
      textTheme: textTheme,

      // App Bar
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: scheme.onSurface,
        ),
      ),

      // Elevated Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size.fromHeight(
            AppSizes.buttonHeight,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.gutterXl,
            vertical: AppSizes.gutterLg,
          ),
          elevation: 0,
          shape: shape,
          textStyle: textTheme.labelLarge?.copyWith(
            color: scheme.onPrimary,
          ),
        ),
      ),

      // Outlined Buttons
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          backgroundColor: scheme.surfaceContainerLow,
          minimumSize: const Size.fromHeight(
            AppSizes.buttonHeight,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.gutterXl,
            vertical: AppSizes.gutterLg,
          ),
          shape: shape,
          side: BorderSide(
            color: scheme.outlineVariant,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),

      // Text Buttons
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          ),
        ),
      ),

      // Switches
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return scheme.onPrimary;
          }

          return scheme.surface;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return scheme.primary;
          }

          return scheme.surfaceContainerHigh;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }

          return scheme.outlineVariant;
        }),
      ),

      // Sliders
      sliderTheme: SliderThemeData(
        trackHeight: 4,
        activeTrackColor: scheme.primary,
        inactiveTrackColor: scheme.surfaceContainerHigh,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withAlpha(30),
        thumbShape: const RoundSliderThumbShape(
          enabledThumbRadius: 10,
        ),
        overlayShape: const RoundSliderOverlayShape(
          overlayRadius: 18,
        ),
        tickMarkShape: SliderTickMarkShape.noTickMark,
      ),

      // Checkboxes
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return scheme.primary;
          }

          return Colors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(
          scheme.onPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        side: BorderSide(
          color: scheme.outline,
          width: 1.5,
        ),
      ),

      // Input Fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,

        fillColor: scheme.surfaceContainerLowest,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.gutterLg,
          vertical: AppSizes.gutterLg,
        ),

        hintStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),

        labelStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),

        floatingLabelStyle: textTheme.labelMedium?.copyWith(
          color: scheme.primary,
        ),

        border: outline(scheme.outlineVariant),

        enabledBorder: outline(scheme.outlineVariant),

        focusedBorder: outline(
          scheme.primary,
          1.5,
        ),

        errorBorder: outline(scheme.error),

        focusedErrorBorder: outline(
          scheme.error,
          1.5,
        ),
      ),

      // Dividers
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // Bottom Navigation
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: scheme.surface,
        selectedItemColor: scheme.primary,
        unselectedItemColor: scheme.onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: textTheme.labelSmall,
        unselectedLabelStyle: textTheme.labelSmall,
      ),

      // Snackbars
      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        disabledActionTextColor: scheme.onInverseSurface.withAlpha(128),
        behavior: SnackBarBehavior.floating,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        ),
      ),

      // Icons
      iconTheme: IconThemeData(
        color: scheme.onSurfaceVariant,
        size: AppSizes.iconMd,
      ),

      // Progress Indicators
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHigh,
        circularTrackColor: scheme.surfaceContainerHigh,
      ),
    );
  }
}