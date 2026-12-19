import 'package:flutter/material.dart';

import '../../theme/app_fonts.dart';
import 'app_theme.dart';

final class AppTextStyles {
  AppTextStyles._();

  static final String _fontFamily = AppTheme.fontFamily;

  static const displayLarge = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 32,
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
    height: 1.3,
  );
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
    height: 1.4,
  );
  static const headlineSmall = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  static const bodyMedium = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );
  static const labelLarge = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );
  static const labelMedium = TextStyle(
    fontFamily: AppFonts.primary,
    fontFamilyFallback: [AppFonts.fallback],
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  static TextStyle withColor(TextStyle style, Color color) =>
      style.copyWith(color: color);

  static TextStyle heading(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 24,
    fontWeight: fontWeight ?? FontWeight.w700,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle bodyText(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight ?? FontWeight.w400,
    textHeight: textHeight ?? 1.5,
    color: color ?? AppTheme.textSecondary,
  );

  static TextStyle titleMedium(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 16,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle bodyLarge(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 16,
    fontWeight: fontWeight ?? FontWeight.w400,
    textHeight: textHeight ?? 1.7,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle bodySmall(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 12,
    fontWeight: fontWeight ?? FontWeight.w400,
    textHeight: textHeight ?? 1.5,
    color: color ?? AppTheme.textSecondary,
  );

  static TextStyle labelSmall(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 11,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.slateMuted,
  );

  static TextStyle regularTitle14(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight ?? FontWeight.w400,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle regularTitle12(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 12,
    fontWeight: fontWeight ?? FontWeight.w400,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle mediumTitle16(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 16,
    fontWeight: fontWeight ?? FontWeight.w500,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle mediumTitle13(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 13,
    fontWeight: fontWeight ?? FontWeight.w500,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle mediumBody14(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight ?? FontWeight.w500,
    textHeight: textHeight ?? 1.5,
    color: color ?? AppTheme.textSecondary,
  );

  static TextStyle mediumTitle12(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 12,
    fontWeight: fontWeight ?? FontWeight.w500,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle mediumBody11(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 11,
    fontWeight: fontWeight ?? FontWeight.w500,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.slateMuted,
  );

  static TextStyle mediumTitle10(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 10,
    fontWeight: fontWeight ?? FontWeight.w500,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold28(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 28,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold25(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 25,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold22(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 22,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.35,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold20(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 20,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold18(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 18,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold17(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 17,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold16(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 16,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold15(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 15,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold14(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 14,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold13(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 13,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold12(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 12,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold11(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 11,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold10(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 10,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle semiBold9(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 9,
    fontWeight: fontWeight ?? FontWeight.w600,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle bold12(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 12,
    fontWeight: fontWeight ?? FontWeight.w700,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.pureBlack,
  );

  static TextStyle extraBold15(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 15,
    fontWeight: fontWeight ?? FontWeight.w800,
    textHeight: textHeight ?? 1.4,
    color: color ?? AppTheme.goldAccent,
  );

  static TextStyle extraBold24(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 24,
    fontWeight: fontWeight ?? FontWeight.w800,
    textHeight: textHeight ?? 1.3,
    color: color ?? AppTheme.darkSurface,
  );

  static TextStyle extraBold56(
    BuildContext context, {
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? textHeight,
  }) => _style(
    context,
    fontSize: fontSize ?? 56,
    fontWeight: fontWeight ?? FontWeight.w800,
    textHeight: textHeight ?? 1.15,
    color: color ?? AppTheme.pureWhite,
  );

  static double getResponsiveFontSize(
    BuildContext context, {
    required double fontSize,
  }) {
    final scaleFactor = getScaleFactor(context);
    final responsiveFontSize = fontSize * scaleFactor;
    final lowerLimit = fontSize * 0.8;
    final upperLimit = fontSize * 1.2;
    return responsiveFontSize.clamp(lowerLimit, upperLimit).toDouble();
  }

  static double getScaleFactor(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < 600) return width / 400;
    if (width < 900) return width / 700;
    return width / 1000;
  }

  static TextStyle _style(
    BuildContext context, {
    required double fontSize,
    required FontWeight fontWeight,
    required double textHeight,
    required Color color,
  }) => TextStyle(
    fontFamily: _fontFamily,
    fontFamilyFallback: AppTheme.fontFamilyFallback,
    fontSize: getResponsiveFontSize(context, fontSize: fontSize),
    fontWeight: fontWeight,
    height: textHeight,
    color: color,
  );
}
