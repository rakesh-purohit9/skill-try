import 'package:flutter/material.dart';

/// Closer App Spacing System
/// Consistent spacing tokens for margins, padding, and gaps.
class AppSpacing {
  AppSpacing._();

  // ============================================
  // SPACING SCALE
  // ============================================
  static const double space0 = 0;
  static const double space1 = 4;
  static const double space2 = 8;
  static const double space3 = 12;
  static const double space4 = 16;
  static const double space5 = 20;
  static const double space6 = 24;
  static const double space8 = 32;
  static const double space10 = 40;
  static const double space12 = 48;
  static const double space16 = 64;
  static const double space20 = 80;

  // ============================================
  // BORDER RADIUS
  // ============================================
  static const double radiusNone = 0;
  static const double radiusSm = 6;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radius2xl = 32;
  static const double radiusFull = 9999;

  // Border radius presets
  static BorderRadius get borderRadiusSm => BorderRadius.circular(radiusSm);
  static BorderRadius get borderRadiusMd => BorderRadius.circular(radiusMd);
  static BorderRadius get borderRadiusLg => BorderRadius.circular(radiusLg);
  static BorderRadius get borderRadiusXl => BorderRadius.circular(radiusXl);
  static BorderRadius get borderRadius2xl => BorderRadius.circular(radius2xl);
  static BorderRadius get borderRadiusFull => BorderRadius.circular(radiusFull);

  // ============================================
  // COMMON PADDING PRESETS
  // ============================================
  static EdgeInsets get paddingXs => const EdgeInsets.all(space1);
  static EdgeInsets get paddingSm => const EdgeInsets.all(space2);
  static EdgeInsets get paddingMd => const EdgeInsets.all(space4);
  static EdgeInsets get paddingLg => const EdgeInsets.all(space6);
  static EdgeInsets get paddingXl => const EdgeInsets.all(space8);

  // Horizontal padding
  static EdgeInsets get paddingHorizontalSm =>
      const EdgeInsets.symmetric(horizontal: space2);
  static EdgeInsets get paddingHorizontalMd =>
      const EdgeInsets.symmetric(horizontal: space4);
  static EdgeInsets get paddingHorizontalLg =>
      const EdgeInsets.symmetric(horizontal: space6);

  // Vertical padding
  static EdgeInsets get paddingVerticalSm =>
      const EdgeInsets.symmetric(vertical: space2);
  static EdgeInsets get paddingVerticalMd =>
      const EdgeInsets.symmetric(vertical: space4);
  static EdgeInsets get paddingVerticalLg =>
      const EdgeInsets.symmetric(vertical: space6);

  // Screen padding (horizontal margins)
  static EdgeInsets get screenPadding =>
      const EdgeInsets.symmetric(horizontal: space5);

  // Card internal padding
  static EdgeInsets get cardPadding => const EdgeInsets.all(space5);

  // Button padding
  static EdgeInsets get buttonPaddingLg =>
      const EdgeInsets.symmetric(horizontal: space6, vertical: space3);
  static EdgeInsets get buttonPaddingMd =>
      const EdgeInsets.symmetric(horizontal: space5, vertical: space3);
  static EdgeInsets get buttonPaddingSm =>
      const EdgeInsets.symmetric(horizontal: space4, vertical: space2);

  // ============================================
  // COMMON SIZES
  // ============================================
  static const double iconSizeSm = 16;
  static const double iconSizeMd = 24;
  static const double iconSizeLg = 32;
  static const double iconSizeXl = 48;

  static const double avatarSizeSm = 32;
  static const double avatarSizeMd = 44;
  static const double avatarSizeLg = 56;
  static const double avatarSizeXl = 80;

  static const double buttonHeightSm = 32;
  static const double buttonHeightMd = 44;
  static const double buttonHeightLg = 56;

  static const double touchTargetMin = 44;

  static const double bottomNavHeight = 64;
  static const double headerHeight = 56;

  // ============================================
  // Z-INDEX (for stacking order reference)
  // ============================================
  static const int zBase = 0;
  static const int zRaised = 10;
  static const int zDropdown = 100;
  static const int zSticky = 200;
  static const int zOverlay = 300;
  static const int zModal = 400;
  static const int zPopover = 500;
  static const int zToast = 600;
  static const int zTooltip = 700;
}
