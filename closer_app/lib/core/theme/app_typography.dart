import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Closer App Typography System
/// Uses Fraunces for display, Inter for body, JetBrains Mono for time displays.
class AppTypography {
  AppTypography._();

  // ============================================
  // FONT FAMILIES
  // ============================================
  static String get _displayFont => 'Fraunces';
  static TextStyle get _bodyFont => GoogleFonts.inter();
  static TextStyle get _monoFont => GoogleFonts.jetBrainsMono();

  // ============================================
  // DISPLAY STYLES (Headlines, Countdown)
  // ============================================
  static TextStyle displayXl({Color? color}) => TextStyle(
        fontFamily: _displayFont,
        fontSize: 48,
        height: 1.1,
        letterSpacing: -0.02 * 48,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle displayLg({Color? color}) => TextStyle(
        fontFamily: _displayFont,
        fontSize: 36,
        height: 1.2,
        letterSpacing: -0.01 * 36,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle displayMd({Color? color}) => TextStyle(
        fontFamily: _displayFont,
        fontSize: 28,
        height: 1.2,
        letterSpacing: -0.01 * 28,
        fontWeight: FontWeight.w500,
        color: color,
      );

  // ============================================
  // HEADING STYLES
  // ============================================
  static TextStyle headingLg({Color? color}) => _bodyFont.copyWith(
        fontSize: 24,
        height: 1.3,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle headingMd({Color? color}) => _bodyFont.copyWith(
        fontSize: 20,
        height: 1.3,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle headingSm({Color? color}) => _bodyFont.copyWith(
        fontSize: 18,
        height: 1.4,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // ============================================
  // BODY STYLES
  // ============================================
  static TextStyle bodyLg({Color? color}) => _bodyFont.copyWith(
        fontSize: 18,
        height: 1.6,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle bodyMd({Color? color}) => _bodyFont.copyWith(
        fontSize: 16,
        height: 1.5,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle bodySm({Color? color}) => _bodyFont.copyWith(
        fontSize: 14,
        height: 1.5,
        fontWeight: FontWeight.w400,
        color: color,
      );

  // ============================================
  // CAPTION & OVERLINE STYLES
  // ============================================
  static TextStyle caption({Color? color}) => _bodyFont.copyWith(
        fontSize: 12,
        height: 1.4,
        letterSpacing: 0.01 * 12,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle overline({Color? color}) => _bodyFont.copyWith(
        fontSize: 11,
        height: 1.4,
        letterSpacing: 0.1 * 11,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // ============================================
  // MONO STYLES (Time displays)
  // ============================================
  static TextStyle monoLg({Color? color}) => _monoFont.copyWith(
        fontSize: 48,
        height: 1.1,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle monoMd({Color? color}) => _monoFont.copyWith(
        fontSize: 24,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle monoSm({Color? color}) => _monoFont.copyWith(
        fontSize: 16,
        height: 1.3,
        fontWeight: FontWeight.w400,
        color: color,
      );

  // ============================================
  // BUTTON STYLES
  // ============================================
  static TextStyle buttonLg({Color? color}) => _bodyFont.copyWith(
        fontSize: 16,
        height: 1.2,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle buttonMd({Color? color}) => _bodyFont.copyWith(
        fontSize: 14,
        height: 1.2,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle buttonSm({Color? color}) => _bodyFont.copyWith(
        fontSize: 12,
        height: 1.2,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // ============================================
  // LINK STYLES
  // ============================================
  static TextStyle link({Color? color}) => _bodyFont.copyWith(
        fontSize: 14,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textLinkLight,
        decoration: TextDecoration.underline,
        decorationColor: color ?? AppColors.textLinkLight,
      );
}

/// Text theme builder for ThemeData
class AppTextTheme {
  static TextTheme get lightTextTheme => TextTheme(
        displayLarge: AppTypography.displayXl(color: AppColors.textPrimaryLight),
        displayMedium: AppTypography.displayLg(color: AppColors.textPrimaryLight),
        displaySmall: AppTypography.displayMd(color: AppColors.textPrimaryLight),
        headlineLarge: AppTypography.headingLg(color: AppColors.textPrimaryLight),
        headlineMedium: AppTypography.headingMd(color: AppColors.textPrimaryLight),
        headlineSmall: AppTypography.headingSm(color: AppColors.textPrimaryLight),
        titleLarge: AppTypography.headingMd(color: AppColors.textPrimaryLight),
        titleMedium: AppTypography.bodySm(color: AppColors.textSecondaryLight),
        titleSmall: AppTypography.caption(color: AppColors.textSecondaryLight),
        bodyLarge: AppTypography.bodyLg(color: AppColors.textPrimaryLight),
        bodyMedium: AppTypography.bodyMd(color: AppColors.textPrimaryLight),
        bodySmall: AppTypography.bodySm(color: AppColors.textSecondaryLight),
        labelLarge: AppTypography.buttonLg(color: AppColors.textPrimaryLight),
        labelMedium: AppTypography.buttonMd(color: AppColors.textPrimaryLight),
        labelSmall: AppTypography.caption(color: AppColors.textTertiaryLight),
      );

  static TextTheme get darkTextTheme => TextTheme(
        displayLarge: AppTypography.displayXl(color: AppColors.textPrimaryDark),
        displayMedium: AppTypography.displayLg(color: AppColors.textPrimaryDark),
        displaySmall: AppTypography.displayMd(color: AppColors.textPrimaryDark),
        headlineLarge: AppTypography.headingLg(color: AppColors.textPrimaryDark),
        headlineMedium: AppTypography.headingMd(color: AppColors.textPrimaryDark),
        headlineSmall: AppTypography.headingSm(color: AppColors.textPrimaryDark),
        titleLarge: AppTypography.headingMd(color: AppColors.textPrimaryDark),
        titleMedium: AppTypography.bodySm(color: AppColors.textSecondaryDark),
        titleSmall: AppTypography.caption(color: AppColors.textSecondaryDark),
        bodyLarge: AppTypography.bodyLg(color: AppColors.textPrimaryDark),
        bodyMedium: AppTypography.bodyMd(color: AppColors.textPrimaryDark),
        bodySmall: AppTypography.bodySm(color: AppColors.textSecondaryDark),
        labelLarge: AppTypography.buttonLg(color: AppColors.textPrimaryDark),
        labelMedium: AppTypography.buttonMd(color: AppColors.textPrimaryDark),
        labelSmall: AppTypography.caption(color: AppColors.textTertiaryDark),
      );
}
