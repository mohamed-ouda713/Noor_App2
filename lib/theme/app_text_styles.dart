import 'package:flutter/material.dart';

import 'app_fonts.dart';

abstract final class AppTextStyles {
  // Display and large titles
  static const displayLarge = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 60,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const displayMedium = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const displaySmall = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.30,
  );

  // Headings and section titles
  static const headlineLarge = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.35,
  );
  static const headlineMedium = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.40,
  );
  static const headlineSmall = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.40,
  );

  // Body text
  static const bodyLarge = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.70,
  );
  static const bodyMedium = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.60,
  );
  static const bodySmall = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  // Labels, captions, and buttons
  static const labelLarge = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.30,
  );
  static const labelMedium = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.30,
  );

  static const labelSmall = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.30,
  );
  static const caption = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.30,
  );
  static const button = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.20,
  );

  // Comfortable Arabic content styles
  static const quran = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 24,
    fontWeight: FontWeight.w400,
    height: 1.95,
  );
  static const quranSmall = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 20,
    fontWeight: FontWeight.w400,
    height: 1.90,
  );
  static const adhkar = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.85,
  );

  static TextStyle withColor(TextStyle style, Color color) =>
      style.copyWith(color: color);
}
