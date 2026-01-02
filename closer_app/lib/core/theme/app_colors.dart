import 'package:flutter/material.dart';

/// Closer App Color System
/// Based on the design specification with Dusk Purple primary,
/// Sunset Coral secondary, and Golden Hour accent palettes.
class AppColors {
  AppColors._();

  // ============================================
  // PRIMARY PALETTE (Dusk Purple)
  // ============================================
  static const Color primary50 = Color(0xFFF5F3FF);
  static const Color primary100 = Color(0xFFEDE9FE);
  static const Color primary200 = Color(0xFFDDD6FE);
  static const Color primary300 = Color(0xFFC4B5FD);
  static const Color primary400 = Color(0xFFA78BFA);
  static const Color primary500 = Color(0xFF8B5CF6);
  static const Color primary600 = Color(0xFF7C3AED);
  static const Color primary700 = Color(0xFF6D28D9);
  static const Color primary800 = Color(0xFF5B21B6);
  static const Color primary900 = Color(0xFF4C1D95);

  // ============================================
  // SECONDARY PALETTE (Sunset Coral)
  // ============================================
  static const Color secondary50 = Color(0xFFFFF5F5);
  static const Color secondary100 = Color(0xFFFED7D7);
  static const Color secondary200 = Color(0xFFFEB2B2);
  static const Color secondary300 = Color(0xFFFC8181);
  static const Color secondary400 = Color(0xFFF56565);
  static const Color secondary500 = Color(0xFFE53E3E);
  static const Color secondary600 = Color(0xFFC53030);
  static const Color secondary700 = Color(0xFF9B2C2C);
  static const Color secondary800 = Color(0xFF822727);
  static const Color secondary900 = Color(0xFF63171B);

  // ============================================
  // ACCENT PALETTE (Golden Hour)
  // ============================================
  static const Color accent100 = Color(0xFFFEFCE8);
  static const Color accent300 = Color(0xFFFDE047);
  static const Color accent500 = Color(0xFFEAB308);
  static const Color accent700 = Color(0xFFA16207);

  // ============================================
  // SEMANTIC COLORS
  // ============================================
  static const Color success = Color(0xFF10B981);
  static const Color successDark = Color(0xFF34D399);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFFF87171);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoDark = Color(0xFF60A5FA);

  // ============================================
  // LIGHT MODE SURFACES
  // ============================================
  static const Color bgPrimaryLight = Color(0xFFFFFBF7);
  static const Color bgSecondaryLight = Color(0xFFFFFFFF);
  static const Color bgTertiaryLight = Color(0xFFF9F5F2);
  static const Color bgInverseLight = Color(0xFF1A1625);

  // ============================================
  // DARK MODE SURFACES
  // ============================================
  static const Color bgPrimaryDark = Color(0xFF1A1625);
  static const Color bgSecondaryDark = Color(0xFF231E2E);
  static const Color bgTertiaryDark = Color(0xFF2D2640);
  static const Color bgInverseDark = Color(0xFFFFFBF7);

  // ============================================
  // LIGHT MODE TEXT
  // ============================================
  static const Color textPrimaryLight = Color(0xFF1F1635);
  static const Color textSecondaryLight = Color(0xFF6B5B7A);
  static const Color textTertiaryLight = Color(0xFF9F8FB5);
  static const Color textInverseLight = Color(0xFFFFFBF7);
  static const Color textLinkLight = Color(0xFF7C3AED);

  // ============================================
  // DARK MODE TEXT
  // ============================================
  static const Color textPrimaryDark = Color(0xFFF5F3FF);
  static const Color textSecondaryDark = Color(0xFFA78BFA);
  static const Color textTertiaryDark = Color(0xFF7C6B99);
  static const Color textInverseDark = Color(0xFF1F1635);
  static const Color textLinkDark = Color(0xFFA78BFA);

  // ============================================
  // GRADIENTS
  // ============================================
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary500, secondary500],
  );

  static const LinearGradient primaryGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary700, Color(0xFFBE185D)],
  );

  static const LinearGradient countdownGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary500, Color(0xFFEC4899)],
  );

  // ============================================
  // SHADOWS (for reference - use BoxShadow)
  // ============================================
  static const Color shadowColor = Color(0x0D8B5CF6);

  static List<BoxShadow> get shadowXs => [
        BoxShadow(
          offset: const Offset(0, 1),
          blurRadius: 2,
          color: primary500.withValues(alpha: 0.05),
        ),
      ];

  static List<BoxShadow> get shadowSm => [
        BoxShadow(
          offset: const Offset(0, 2),
          blurRadius: 8,
          color: primary500.withValues(alpha: 0.08),
        ),
      ];

  static List<BoxShadow> get shadowMd => [
        BoxShadow(
          offset: const Offset(0, 4),
          blurRadius: 16,
          color: primary500.withValues(alpha: 0.12),
        ),
      ];

  static List<BoxShadow> get shadowLg => [
        BoxShadow(
          offset: const Offset(0, 8),
          blurRadius: 24,
          color: primary500.withValues(alpha: 0.16),
        ),
      ];

  static List<BoxShadow> get shadowXl => [
        BoxShadow(
          offset: const Offset(0, 16),
          blurRadius: 48,
          color: primary500.withValues(alpha: 0.20),
        ),
      ];

  static List<BoxShadow> get shadowGlow => [
        BoxShadow(
          offset: Offset.zero,
          blurRadius: 24,
          color: primary500.withValues(alpha: 0.30),
        ),
      ];
}

/// Extension for easy color scheme access
extension AppColorsExtension on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get bgPrimary =>
      isDarkMode ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
  Color get bgSecondary =>
      isDarkMode ? AppColors.bgSecondaryDark : AppColors.bgSecondaryLight;
  Color get bgTertiary =>
      isDarkMode ? AppColors.bgTertiaryDark : AppColors.bgTertiaryLight;
  Color get bgInverse =>
      isDarkMode ? AppColors.bgInverseDark : AppColors.bgInverseLight;

  Color get textPrimary =>
      isDarkMode ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
  Color get textSecondary =>
      isDarkMode ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
  Color get textTertiary =>
      isDarkMode ? AppColors.textTertiaryDark : AppColors.textTertiaryLight;
  Color get textInverse =>
      isDarkMode ? AppColors.textInverseDark : AppColors.textInverseLight;
  Color get textLink =>
      isDarkMode ? AppColors.textLinkDark : AppColors.textLinkLight;

  Color get semanticSuccess =>
      isDarkMode ? AppColors.successDark : AppColors.success;
  Color get semanticWarning =>
      isDarkMode ? AppColors.warningDark : AppColors.warning;
  Color get semanticError =>
      isDarkMode ? AppColors.errorDark : AppColors.error;
  Color get semanticInfo => isDarkMode ? AppColors.infoDark : AppColors.info;
}
