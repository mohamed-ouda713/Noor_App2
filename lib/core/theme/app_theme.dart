import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_text_styles.dart' as base_text_styles;
import 'app_text_styles.dart';

abstract final class AppThemeColors {
  static const Color darkSurface = Color(0xFF252820);
  static const Color primaryDark = darkSurface;
  static const Color bronzeAccent = Color(0xFF756333);
  static const Color primary700 = bronzeAccent;
  static const Color goldAccent = Color(0xFFC7B47D);
  static const Color primaryColor = goldAccent;
  static const Color pureBlack = Color(0xFF000000);
  static const Color pureWhite = Color(0xFFFFFFFF);

  static const Color scaffoldBackgroundColor = Color(0xFFF4F1E9);
  static const Color surfaceWarm = Color(0xFFEAE6DC);
  static const Color surfaceSoft = Color(0xFFF3F0E8);
  static const Color borderSand = Color(0xFFDDD7C9);

  static const Color textSecondary = Color(0xFF66655F);
  static const Color slateMuted = Color(0xFF6B7280);
  static const Color textMuted = Color(0xFF85847D);

  static const Color successGreen = Color(0xFF2E7D5B);

  static const Color glowWarm = Color(0xFFEFE9DA);
  static const Color sheenSoft = Color(0xFFFAF8F2);

  static final Color surfaceWarm60 = surfaceWarm.withValues(alpha: 0.60);
  static final Color goldAccent75 = goldAccent.withValues(alpha: 0.75);
  static final Color goldAccent50 = goldAccent.withValues(alpha: 0.50);
  static final Color goldAccent40 = goldAccent.withValues(alpha: 0.40);
  static final Color goldAccent25 = goldAccent.withValues(alpha: 0.25);
  static final Color goldAccent20 = goldAccent.withValues(alpha: 0.20);
  static final Color successGreen10 = successGreen.withValues(alpha: 0.10);
  static final Color pureWhite01 = pureWhite.withValues(alpha: 0.01);
}

abstract final class AppThemeGradients {
  static final RadialGradient radialGlow = RadialGradient(
    center: Alignment.center,
    radius: 0.7071,
    colors: [
      AppThemeColors.goldAccent20,
      AppThemeColors.glowWarm.withValues(alpha: 0.58),
      AppThemeColors.glowWarm.withValues(alpha: 0),
    ],
    stops: const [0, 0.68, 1],
  );

  static const LinearGradient linearSheen = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    transform: GradientRotation(145 * 3.141592653589793 / 180),
    colors: [
      AppThemeColors.pureWhite,
      AppThemeColors.sheenSoft,
      AppThemeColors.glowWarm,
    ],
    stops: [0, 0.55, 1],
  );
}

final class AppTheme {
  AppTheme._();

  static const Color scaffoldBackgroundColor =
      AppThemeColors.scaffoldBackgroundColor;
  static const Color darkSurface = AppThemeColors.darkSurface;
  static const Color goldAccent = AppThemeColors.goldAccent;
  static const Color textSecondary = AppThemeColors.textSecondary;
  static const Color slateMuted = AppThemeColors.slateMuted;
  static const Color pureWhite = AppThemeColors.pureWhite;
  static const Color pureBlack = AppThemeColors.pureBlack;

  static String fontFamily = GoogleFonts.cairo().fontFamily ?? 'Cairo';
  static const List<String> fontFamilyFallback = [
    'Tajawal',
    'Noto Naskh Arabic',
    'sans-serif',
  ];

  static ThemeData lightTheme(BuildContext context) => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: scaffoldBackgroundColor,
    primaryColor: AppThemeColors.goldAccent,
    colorScheme: const ColorScheme.light(
      primary: AppThemeColors.goldAccent,
      onPrimary: AppThemeColors.darkSurface,
      secondary: AppThemeColors.bronzeAccent,
      onSecondary: AppThemeColors.pureWhite,
      surface: scaffoldBackgroundColor,
      onSurface: AppThemeColors.darkSurface,
    ),
    fontFamily: fontFamily,
    appBarTheme: const AppBarTheme(
      backgroundColor: scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    cardTheme: const CardThemeData(
      color: scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
    ),
    textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme)
        .copyWith(
          displayLarge: _textStyle(
            base_text_styles.AppTextStyles.displayLarge,
            AppThemeColors.darkSurface,
          ),
          displayMedium: _textStyle(
            base_text_styles.AppTextStyles.displayMedium,
            AppThemeColors.darkSurface,
          ),
          displaySmall: _textStyle(
            base_text_styles.AppTextStyles.displaySmall,
            AppThemeColors.darkSurface,
          ),
          headlineLarge: _textStyle(
            base_text_styles.AppTextStyles.headlineLarge,
            AppThemeColors.darkSurface,
          ),
          headlineMedium: _textStyle(
            base_text_styles.AppTextStyles.headlineMedium,
            AppThemeColors.darkSurface,
          ),
          headlineSmall: _textStyle(
            base_text_styles.AppTextStyles.headlineSmall,
            AppThemeColors.darkSurface,
          ),
          titleLarge: _textStyle(
            base_text_styles.AppTextStyles.headlineSmall,
            AppThemeColors.darkSurface,
          ),
          titleMedium: _textStyle(
            base_text_styles.AppTextStyles.headlineSmall,
            AppThemeColors.darkSurface,
          ),
          titleSmall: _textStyle(
            base_text_styles.AppTextStyles.labelMedium,
            AppThemeColors.darkSurface,
          ),
          bodyLarge: _textStyle(
            base_text_styles.AppTextStyles.bodyLarge,
            AppThemeColors.darkSurface,
          ),
          bodyMedium: _textStyle(
            base_text_styles.AppTextStyles.bodyMedium,
            AppThemeColors.darkSurface,
          ),
          bodySmall: _textStyle(
            base_text_styles.AppTextStyles.bodySmall,
            AppThemeColors.textSecondary,
          ),
          labelLarge: _textStyle(
            base_text_styles.AppTextStyles.labelLarge,
            AppThemeColors.darkSurface,
          ),
          labelMedium: _textStyle(
            base_text_styles.AppTextStyles.labelMedium,
            AppThemeColors.textSecondary,
          ),
          labelSmall: _textStyle(
            base_text_styles.AppTextStyles.labelSmall,
            AppThemeColors.textSecondary,
          ),
        )
        .apply(fontFamily: fontFamily, fontFamilyFallback: fontFamilyFallback),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppThemeColors.goldAccent,
      selectionColor: AppThemeColors.goldAccent25,
      selectionHandleColor: AppThemeColors.goldAccent75,
    ),
  );

  static TextStyle _textStyle(TextStyle style, Color color) =>
      AppTextStyles.withColor(style, color).copyWith(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
      );
}
