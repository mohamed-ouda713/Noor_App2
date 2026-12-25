import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_colors.dart';

import 'app_fonts.dart';

abstract final class AppTextStyles {
  // Display and large titles
  static const displayLarge = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const displayMedium = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const displaySmall = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.30,
  );

  // Headings and section titles
  static const headlineLarge = TextStyle(
    color: AppColors.darkBackground,
    fontFamily: AppFonts.fallback,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.35,
  );
  static const headlineMedium = TextStyle(
    color: AppColors.darkBackground,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.40,
  );
  static const headlineSmall = TextStyle(
    color: AppColors.darkBackground,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.40,
  );

  // Body text
  static const bodyLarge = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.70,
  );
  static const bodyMedium = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.60,
  );
  static const bodySmall = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  // Labels, captions, and buttons
  static const labelLarge = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.30,
  );
  static const labelMedium = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.30,
  );
  static const labelSmall = TextStyle(
    color: Color(0xFF757575),
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.30,
  );
  static const caption = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.30,
  );
  static const button = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.20,
  );

  // Comfortable Arabic content styles
  static const quran = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 24,
    fontWeight: FontWeight.w400,
    height: 1.95,
  );
  static const quranSmall = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 20,
    fontWeight: FontWeight.w400,
    height: 1.90,
  );
  static const adhkar = TextStyle(
    color: Colors.black,
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.85,
  );

  // Home screen
  static const homeAppBarTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: Colors.black,
    fontFamily: AppFonts.amiri,
  );
  static const homeAppBarSubtitle = TextStyle(
    fontSize: 14,
    color: AppColors.ink,
    fontFamily: AppFonts.cairo,
  );
  static const hijriDate = TextStyle(
    color: AppColors.darkBackground,
    fontFamily: AppFonts.amiri,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.35,
  );
  static const gregorianDate = TextStyle(
    color: Color(0xFF757575),
    fontFamily: AppFonts.amiri,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.30,
  );
  static const quranCompanion = TextStyle(
    color: Color(0xFF77744D),
    fontSize: 16,
  );
  static const dailyWirdTitle = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    color: Color(0xFF22251F),
    fontFamily: AppFonts.amiri,
  );
  static const dailyWirdProgress = TextStyle(
    color: AppColors.darkBackground,
    fontFamily: AppFonts.amiri,
    fontWeight: FontWeight.w700,
  );
  static const surahTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.darkBackground,
    fontFamily: AppFonts.amiri,
  );
  static const surahPageCount = TextStyle(
    fontSize: 15,
    color: AppColors.subtitleColor,
  );
  static const dailyGoal = TextStyle(
    color: AppColors.subtitleColor,
    fontSize: 14,
  );
  static const continueReadingButton = TextStyle(fontSize: 17);
  static const nextPrayerTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.darkBackground,
    fontFamily: AppFonts.cairo,
  );
  static const prayerCountdown = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.iconColor,
    fontFamily: AppFonts.cairo,
  );
  static const activePrayerName = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.accent,
  );
  static const inactivePrayerName = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: Color(0xFF7D786F),
  );
  static const prayerTime = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.darkBackground,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const quickActionLabel = TextStyle(
    color: Colors.black,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.cairo,
  );
  static const dailyInspirationTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.titleColor,
    fontFamily: AppFonts.amiri,
    height: 1.3,
  );
  static const dailyInspirationSubtitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitleColor,
    fontFamily: AppFonts.cairo,
    height: 1.45,
  );
  static const inspirationInput = TextStyle(
    fontSize: 16,
    color: AppColors.titleColor,
  );
  static const inspirationHint = TextStyle(
    color: AppColors.hintColor,
    fontSize: 16,
  );

  static TextStyle withColor(TextStyle style, Color color) =>
      style.copyWith(color: color);
}
