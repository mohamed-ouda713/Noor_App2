import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

abstract final class AppTextTheme {
  static TextTheme light = TextTheme(
    headlineMedium: _style(28, FontWeight.w700, AppColors.ink),
    titleLarge: _style(22, FontWeight.w700, AppColors.ink),
    titleMedium: _style(18, FontWeight.w600, AppColors.ink),
    bodyLarge: _style(16, FontWeight.w400, AppColors.ink),
    bodyMedium: _style(14, FontWeight.w400, AppColors.muted),
    labelLarge: _style(14, FontWeight.w700, Colors.white),
  );

  static TextTheme dark = TextTheme(
    headlineMedium: _style(28, FontWeight.w700, AppColors.darkText),
    titleLarge: _style(22, FontWeight.w700, AppColors.darkText),
    titleMedium: _style(18, FontWeight.w600, AppColors.darkText),
    bodyLarge: _style(16, FontWeight.w400, AppColors.darkText),
    bodyMedium: _style(14, FontWeight.w400, const Color(0xFFBAC8C3)),
    labelLarge: _style(14, FontWeight.w700, Colors.white),
  );

  static TextStyle _style(double size, FontWeight weight, Color color) {
    return TextStyle(
      fontFamily: AppFonts.primary,
      fontFamilyFallback: const [AppFonts.fallback],
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.45,
    );
  }
}
