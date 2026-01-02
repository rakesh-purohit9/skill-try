import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

/// Main theme configuration for the Closer app.
/// Provides both light and dark themes following the design specification.
class AppTheme {
  AppTheme._();

  // ============================================
  // LIGHT THEME
  // ============================================
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: _lightColorScheme,
        textTheme: AppTextTheme.lightTextTheme,
        scaffoldBackgroundColor: AppColors.bgPrimaryLight,
        appBarTheme: _lightAppBarTheme,
        bottomNavigationBarTheme: _lightBottomNavTheme,
        cardTheme: _lightCardTheme,
        elevatedButtonTheme: _elevatedButtonTheme,
        outlinedButtonTheme: _outlinedButtonTheme,
        textButtonTheme: _textButtonTheme,
        inputDecorationTheme: _lightInputTheme,
        floatingActionButtonTheme: _fabTheme,
        switchTheme: _switchTheme,
        checkboxTheme: _checkboxTheme,
        dividerTheme: _lightDividerTheme,
        bottomSheetTheme: _lightBottomSheetTheme,
        dialogTheme: _dialogTheme,
        snackBarTheme: _snackBarTheme,
        progressIndicatorTheme: _progressTheme,
      );

  // ============================================
  // DARK THEME
  // ============================================
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: _darkColorScheme,
        textTheme: AppTextTheme.darkTextTheme,
        scaffoldBackgroundColor: AppColors.bgPrimaryDark,
        appBarTheme: _darkAppBarTheme,
        bottomNavigationBarTheme: _darkBottomNavTheme,
        cardTheme: _darkCardTheme,
        elevatedButtonTheme: _elevatedButtonTheme,
        outlinedButtonTheme: _outlinedButtonTheme,
        textButtonTheme: _textButtonTheme,
        inputDecorationTheme: _darkInputTheme,
        floatingActionButtonTheme: _fabTheme,
        switchTheme: _switchTheme,
        checkboxTheme: _checkboxTheme,
        dividerTheme: _darkDividerTheme,
        bottomSheetTheme: _darkBottomSheetTheme,
        dialogTheme: _dialogTheme,
        snackBarTheme: _snackBarTheme,
        progressIndicatorTheme: _progressTheme,
      );

  // ============================================
  // COLOR SCHEMES
  // ============================================
  static ColorScheme get _lightColorScheme => ColorScheme.light(
        primary: AppColors.primary500,
        primaryContainer: AppColors.primary100,
        secondary: AppColors.secondary500,
        secondaryContainer: AppColors.secondary100,
        tertiary: AppColors.accent500,
        tertiaryContainer: AppColors.accent100,
        surface: AppColors.bgSecondaryLight,
        error: AppColors.error,
        errorContainer: AppColors.secondary50,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.textPrimaryLight,
        onError: Colors.white,
        outline: AppColors.textTertiaryLight,
        shadow: AppColors.primary500.withValues(alpha: 0.1),
      );

  static ColorScheme get _darkColorScheme => ColorScheme.dark(
        primary: AppColors.primary400,
        primaryContainer: AppColors.primary800,
        secondary: AppColors.secondary400,
        secondaryContainer: AppColors.secondary800,
        tertiary: AppColors.accent500,
        tertiaryContainer: AppColors.accent700,
        surface: AppColors.bgSecondaryDark,
        error: AppColors.errorDark,
        errorContainer: AppColors.secondary900,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.textPrimaryDark,
        onError: Colors.white,
        outline: AppColors.textTertiaryDark,
        shadow: Colors.black.withValues(alpha: 0.3),
      );

  // ============================================
  // APP BAR THEMES
  // ============================================
  static AppBarTheme get _lightAppBarTheme => AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: AppColors.bgPrimaryLight,
        foregroundColor: AppColors.textPrimaryLight,
        centerTitle: false,
        titleTextStyle: AppTypography.headingMd(color: AppColors.textPrimaryLight),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      );

  static AppBarTheme get _darkAppBarTheme => AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: AppColors.bgPrimaryDark,
        foregroundColor: AppColors.textPrimaryDark,
        centerTitle: false,
        titleTextStyle: AppTypography.headingMd(color: AppColors.textPrimaryDark),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      );

  // ============================================
  // BOTTOM NAVIGATION THEMES
  // ============================================
  static BottomNavigationBarThemeData get _lightBottomNavTheme =>
      BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.bgSecondaryLight,
        selectedItemColor: AppColors.primary500,
        unselectedItemColor: AppColors.textTertiaryLight,
        selectedLabelStyle: AppTypography.caption(),
        unselectedLabelStyle: AppTypography.caption(),
        elevation: 8,
      );

  static BottomNavigationBarThemeData get _darkBottomNavTheme =>
      BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.bgSecondaryDark,
        selectedItemColor: AppColors.primary400,
        unselectedItemColor: AppColors.textTertiaryDark,
        selectedLabelStyle: AppTypography.caption(),
        unselectedLabelStyle: AppTypography.caption(),
        elevation: 8,
      );

  // ============================================
  // CARD THEMES
  // ============================================
  static CardTheme get _lightCardTheme => CardTheme(
        elevation: 0,
        color: AppColors.bgSecondaryLight,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusLg,
        ),
        margin: EdgeInsets.zero,
      );

  static CardTheme get _darkCardTheme => CardTheme(
        elevation: 0,
        color: AppColors.bgSecondaryDark,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusLg,
        ),
        margin: EdgeInsets.zero,
      );

  // ============================================
  // BUTTON THEMES
  // ============================================
  static ElevatedButtonThemeData get _elevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: AppColors.primary500,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.bgTertiaryLight,
          disabledForegroundColor: AppColors.textTertiaryLight,
          padding: AppSpacing.buttonPaddingLg,
          minimumSize: const Size(0, AppSpacing.buttonHeightMd),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusFull,
          ),
          textStyle: AppTypography.buttonLg(),
        ),
      );

  static OutlinedButtonThemeData get _outlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary600,
          disabledForegroundColor: AppColors.textTertiaryLight,
          padding: AppSpacing.buttonPaddingLg,
          minimumSize: const Size(0, AppSpacing.buttonHeightMd),
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusFull,
          ),
          side: const BorderSide(color: AppColors.primary300, width: 2),
          textStyle: AppTypography.buttonLg(),
        ),
      );

  static TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary600,
          disabledForegroundColor: AppColors.textTertiaryLight,
          padding: AppSpacing.buttonPaddingSm,
          textStyle: AppTypography.buttonMd(),
        ),
      );

  // ============================================
  // INPUT THEMES
  // ============================================
  static InputDecorationTheme get _lightInputTheme => InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgTertiaryLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space3,
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: BorderSide(
            color: AppColors.textTertiaryLight,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: BorderSide(
            color: AppColors.textTertiaryLight,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: const BorderSide(
            color: AppColors.primary500,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 2,
          ),
        ),
        labelStyle: AppTypography.bodySm(color: AppColors.textSecondaryLight),
        hintStyle: AppTypography.bodyMd(color: AppColors.textTertiaryLight),
        errorStyle: AppTypography.caption(color: AppColors.error),
      );

  static InputDecorationTheme get _darkInputTheme => InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgTertiaryDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space3,
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: BorderSide(
            color: AppColors.textTertiaryDark,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: BorderSide(
            color: AppColors.textTertiaryDark,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: const BorderSide(
            color: AppColors.primary400,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: BorderSide(
            color: AppColors.errorDark,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.borderRadiusMd,
          borderSide: BorderSide(
            color: AppColors.errorDark,
            width: 2,
          ),
        ),
        labelStyle: AppTypography.bodySm(color: AppColors.textSecondaryDark),
        hintStyle: AppTypography.bodyMd(color: AppColors.textTertiaryDark),
        errorStyle: AppTypography.caption(color: AppColors.errorDark),
      );

  // ============================================
  // FAB THEME
  // ============================================
  static FloatingActionButtonThemeData get _fabTheme =>
      FloatingActionButtonThemeData(
        elevation: 4,
        highlightElevation: 8,
        backgroundColor: AppColors.primary500,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusFull,
        ),
      );

  // ============================================
  // SWITCH THEME
  // ============================================
  static SwitchThemeData get _switchTheme => SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return AppColors.textTertiaryLight;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary500;
          }
          return AppColors.bgTertiaryLight;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      );

  // ============================================
  // CHECKBOX THEME
  // ============================================
  static CheckboxThemeData get _checkboxTheme => CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary500;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        side: BorderSide(color: AppColors.textTertiaryLight, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusSm,
        ),
      );

  // ============================================
  // DIVIDER THEMES
  // ============================================
  static DividerThemeData get _lightDividerTheme => DividerThemeData(
        color: AppColors.textTertiaryLight.withValues(alpha: 0.3),
        thickness: 1,
        space: 1,
      );

  static DividerThemeData get _darkDividerTheme => DividerThemeData(
        color: AppColors.textTertiaryDark.withValues(alpha: 0.3),
        thickness: 1,
        space: 1,
      );

  // ============================================
  // BOTTOM SHEET THEMES
  // ============================================
  static BottomSheetThemeData get _lightBottomSheetTheme => BottomSheetThemeData(
        backgroundColor: AppColors.bgSecondaryLight,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusXl),
          ),
        ),
        dragHandleColor: AppColors.textTertiaryLight,
        dragHandleSize: const Size(40, 4),
      );

  static BottomSheetThemeData get _darkBottomSheetTheme => BottomSheetThemeData(
        backgroundColor: AppColors.bgSecondaryDark,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusXl),
          ),
        ),
        dragHandleColor: AppColors.textTertiaryDark,
        dragHandleSize: const Size(40, 4),
      );

  // ============================================
  // DIALOG THEME
  // ============================================
  static DialogTheme get _dialogTheme => DialogTheme(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusXl,
        ),
        titleTextStyle: AppTypography.headingLg(),
        contentTextStyle: AppTypography.bodyMd(),
      );

  // ============================================
  // SNACKBAR THEME
  // ============================================
  static SnackBarThemeData get _snackBarTheme => SnackBarThemeData(
        backgroundColor: AppColors.bgInverseLight,
        contentTextStyle: AppTypography.bodyMd(color: AppColors.textInverseLight),
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.borderRadiusLg,
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 4,
      );

  // ============================================
  // PROGRESS INDICATOR THEME
  // ============================================
  static ProgressIndicatorThemeData get _progressTheme =>
      const ProgressIndicatorThemeData(
        color: AppColors.primary500,
        linearTrackColor: AppColors.primary100,
        circularTrackColor: AppColors.primary100,
      );
}
