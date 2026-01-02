import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';

/// Bottom navigation bar with Closer styling.
/// Uses Phosphor icons with duotone style.
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.bgSecondary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSpacing.bottomNavHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: PhosphorIconsDuotone.house,
                activeIcon: PhosphorIconsFill.house,
                label: 'Home',
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: PhosphorIconsDuotone.calendar,
                activeIcon: PhosphorIconsFill.calendar,
                label: 'Calendar',
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavItem(
                icon: PhosphorIconsDuotone.lightbulb,
                activeIcon: PhosphorIconsFill.lightbulb,
                label: 'Ideas',
                isActive: currentIndex == 2,
                onTap: () => onTap(2),
              ),
              _NavItem(
                icon: PhosphorIconsDuotone.star,
                activeIcon: PhosphorIconsFill.star,
                label: 'Dreams',
                isActive: currentIndex == 3,
                onTap: () => onTap(3),
              ),
              _NavItem(
                icon: PhosphorIconsDuotone.user,
                activeIcon: PhosphorIconsFill.user,
                label: 'Profile',
                isActive: currentIndex == 4,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: AppAnimations.fast,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space3,
                vertical: AppSpacing.space1,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primary500.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: AppSpacing.borderRadiusFull,
              ),
              child: AnimatedScale(
                scale: isActive ? 1.1 : 1.0,
                duration: AppAnimations.fast,
                child: Icon(
                  isActive ? activeIcon : icon,
                  size: 24,
                  color: isActive
                      ? AppColors.primary500
                      : context.textTertiary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space1),
            Text(
              label,
              style: AppTypography.caption(
                color: isActive
                    ? AppColors.primary500
                    : context.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom app bar with Closer styling.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final bool transparent;

  const AppHeader({
    super.key,
    this.title,
    this.titleWidget,
    this.showBackButton = false,
    this.onBackPressed,
    this.actions,
    this.transparent = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(AppSpacing.headerHeight);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: transparent ? Colors.transparent : context.bgPrimary,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: AppSpacing.headerHeight,
          child: Row(
            children: [
              if (showBackButton) ...[
                const SizedBox(width: AppSpacing.space2),
                IconButton(
                  onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
                  icon: Icon(
                    PhosphorIconsDuotone.arrowLeft,
                    color: context.textPrimary,
                  ),
                ),
              ] else
                const SizedBox(width: AppSpacing.space5),
              if (titleWidget != null)
                Expanded(child: titleWidget!)
              else if (title != null)
                Expanded(
                  child: Text(
                    title!,
                    style: AppTypography.headingMd(color: context.textPrimary),
                  ),
                )
              else
                const Expanded(child: SizedBox()),
              if (actions != null) ...actions!,
              const SizedBox(width: AppSpacing.space2),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tab bar for horizontal scrolling filters.
class AppTabBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const AppTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
        itemCount: tabs.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.space2),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: AppAnimations.fast,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space2,
              ),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary100 : Colors.transparent,
                borderRadius: AppSpacing.borderRadiusFull,
              ),
              child: Center(
                child: Text(
                  tabs[index],
                  style: AppTypography.bodySm(
                    color: isSelected
                        ? AppColors.primary700
                        : context.textSecondary,
                  ).copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
