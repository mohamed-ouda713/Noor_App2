import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTextTheme {
  static final light = TextTheme(
    displayLarge: AppTextStyles.withColor(
      AppTextStyles.displayLarge,
      AppColors.ink,
    ),
    displayMedium: AppTextStyles.withColor(
      AppTextStyles.displayMedium,
      AppColors.ink,
    ),
    displaySmall: AppTextStyles.withColor(
      AppTextStyles.displaySmall,
      AppColors.ink,
    ),
    headlineLarge: AppTextStyles.withColor(
      AppTextStyles.headlineLarge,
      AppColors.ink,
    ),
    headlineMedium: AppTextStyles.withColor(
      AppTextStyles.headlineMedium,
      AppColors.ink,
    ),
    headlineSmall: AppTextStyles.withColor(
      AppTextStyles.headlineSmall,
      AppColors.ink,
    ),
    titleLarge: AppTextStyles.withColor(
      AppTextStyles.headlineSmall,
      AppColors.ink,
    ),
    titleMedium: AppTextStyles.withColor(
      AppTextStyles.headlineSmall,
      AppColors.ink,
    ),
    titleSmall: AppTextStyles.withColor(
      AppTextStyles.labelMedium,
      AppColors.ink,
    ),
    bodyLarge: AppTextStyles.withColor(AppTextStyles.bodyLarge, AppColors.ink),
    bodyMedium: AppTextStyles.withColor(
      AppTextStyles.bodyMedium,
      AppColors.ink,
    ),
    bodySmall: AppTextStyles.withColor(
      AppTextStyles.bodySmall,
      AppColors.muted,
    ),
    labelLarge: AppTextStyles.withColor(
      AppTextStyles.labelLarge,
      AppColors.ink,
    ),
    labelMedium: AppTextStyles.withColor(
      AppTextStyles.labelMedium,
      AppColors.muted,
    ),
    labelSmall: AppTextStyles.withColor(
      AppTextStyles.labelSmall,
      AppColors.muted,
    ),
  );

  static final dark = TextTheme(
    displayLarge: AppTextStyles.withColor(
      AppTextStyles.displayLarge,
      AppColors.darkText,
    ),
    displayMedium: AppTextStyles.withColor(
      AppTextStyles.displayMedium,
      AppColors.darkText,
    ),
    displaySmall: AppTextStyles.withColor(
      AppTextStyles.displaySmall,
      AppColors.darkText,
    ),
    headlineLarge: AppTextStyles.withColor(
      AppTextStyles.headlineLarge,
      AppColors.darkText,
    ),
    headlineMedium: AppTextStyles.withColor(
      AppTextStyles.headlineMedium,
      AppColors.darkText,
    ),
    headlineSmall: AppTextStyles.withColor(
      AppTextStyles.headlineSmall,
      AppColors.darkText,
    ),
    titleLarge: AppTextStyles.withColor(
      AppTextStyles.headlineSmall,
      AppColors.darkText,
    ),
    titleMedium: AppTextStyles.withColor(
      AppTextStyles.headlineSmall,
      AppColors.darkText,
    ),
    titleSmall: AppTextStyles.withColor(
      AppTextStyles.labelMedium,
      AppColors.darkText,
    ),
    bodyLarge: AppTextStyles.withColor(
      AppTextStyles.bodyLarge,
      AppColors.darkText,
    ),
    bodyMedium: AppTextStyles.withColor(
      AppTextStyles.bodyMedium,
      AppColors.darkText,
    ),
    bodySmall: AppTextStyles.withColor(
      AppTextStyles.bodySmall,
      const Color(0xFFBAC8C3),
    ),
    labelLarge: AppTextStyles.withColor(
      AppTextStyles.labelLarge,
      AppColors.darkText,
    ),
    labelMedium: AppTextStyles.withColor(
      AppTextStyles.labelMedium,
      const Color(0xFFBAC8C3),
    ),
    labelSmall: AppTextStyles.withColor(
      AppTextStyles.labelSmall,
      const Color(0xFFBAC8C3),
    ),
  );
}
