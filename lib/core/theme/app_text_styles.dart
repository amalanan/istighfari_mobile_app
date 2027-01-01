import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const String fontFamily = 'Poppins';

  static const List<String> fontFamilyFallback = [
    'Tajawal',
  ];

  static const String arabicFontFamily = 'Tajawal';
  static const String englishFontFamily = 'Poppins';

  static TextStyle _style({
    required double fontSize,
    required FontWeight fontWeight,
    required double lineHeight,
    required Color color,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: lineHeight / fontSize,
      letterSpacing: letterSpacing,
      color: color,
      fontFeatures: const [
        FontFeature.tabularFigures(),
      ],
    );
  }

  static TextTheme build(TextTheme base, Color color) {
    return base.copyWith(
      // Display
      displayLarge: _style(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        lineHeight: 38,
        letterSpacing: -0.25,
        color: color,
      ),

      displayMedium: _style(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        lineHeight: 36,
        color: color,
      ),

      displaySmall: _style(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        lineHeight: 32,
        color: color,
      ),

      // Headlines
      headlineLarge: _style(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        lineHeight: 36,
        color: color,
      ),

      headlineMedium: _style(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        lineHeight: 30,
        color: color,
      ),

      headlineSmall: _style(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        lineHeight: 28,
        color: color,
      ),

      // Titles
      titleLarge: _style(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        lineHeight: 26,
        color: color,
      ),

      titleMedium: _style(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        lineHeight: 24,
        color: color,
      ),

      titleSmall: _style(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        lineHeight: 20,
        color: color,
      ),

      // Body
      bodyLarge: _style(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        lineHeight: 24,
        color: color,
      ),

      bodyMedium: _style(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        lineHeight: 21,
        color: color,
      ),

      bodySmall: _style(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        lineHeight: 18,
        color: color,
      ),

      // Labels
      labelLarge: _style(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        lineHeight: 20,
        color: color,
      ),

      labelMedium: _style(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        lineHeight: 18,
        color: color,
      ),

      labelSmall: _style(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        lineHeight: 14,
        color: color,
      ),
    );
  }
}