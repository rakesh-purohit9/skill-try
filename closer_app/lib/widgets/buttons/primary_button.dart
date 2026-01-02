import 'package:flutter/material.dart';
import '../../core/theme/theme.dart';

/// Primary gradient button with Closer styling.
/// Full-width pill-shaped button with gradient background.
class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppAnimations.fast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() => _isPressed = true);
      _controller.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.isLoading ? null : widget.onPressed,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          width: widget.isFullWidth ? double.infinity : null,
          height: AppSpacing.buttonHeightMd,
          decoration: BoxDecoration(
            gradient: isDisabled ? null : AppColors.primaryGradient,
            color: isDisabled ? AppColors.bgTertiaryLight : null,
            borderRadius: AppSpacing.borderRadiusFull,
            boxShadow: isDisabled
                ? null
                : (_isPressed ? AppColors.shadowXs : AppColors.shadowSm),
          ),
          child: Material(
            color: Colors.transparent,
            child: Padding(
              padding: AppSpacing.buttonPaddingLg,
              child: Row(
                mainAxisSize:
                    widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.leadingIcon != null && !widget.isLoading) ...[
                    Icon(
                      widget.leadingIcon,
                      size: AppSpacing.iconSizeMd,
                      color: isDisabled
                          ? AppColors.textTertiaryLight
                          : Colors.white,
                    ),
                    const SizedBox(width: AppSpacing.space2),
                  ],
                  if (widget.isLoading)
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isDisabled
                              ? AppColors.textTertiaryLight
                              : Colors.white,
                        ),
                      ),
                    )
                  else
                    Text(
                      widget.label,
                      style: AppTypography.buttonLg(
                        color: isDisabled
                            ? AppColors.textTertiaryLight
                            : Colors.white,
                      ),
                    ),
                  if (widget.trailingIcon != null && !widget.isLoading) ...[
                    const SizedBox(width: AppSpacing.space2),
                    Icon(
                      widget.trailingIcon,
                      size: AppSpacing.iconSizeMd,
                      color: isDisabled
                          ? AppColors.textTertiaryLight
                          : Colors.white,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Secondary outlined button with Closer styling.
class SecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? leadingIcon;

  const SecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.leadingIcon,
  });

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.isLoading ? null : widget.onPressed,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          width: widget.isFullWidth ? double.infinity : null,
          height: AppSpacing.buttonHeightMd,
          decoration: BoxDecoration(
            color: _isHovered && !isDisabled
                ? AppColors.primary50
                : Colors.transparent,
            borderRadius: AppSpacing.borderRadiusFull,
            border: Border.all(
              color: isDisabled
                  ? AppColors.textTertiaryLight
                  : (_isHovered ? AppColors.primary400 : AppColors.primary300),
              width: 2,
            ),
          ),
          child: Padding(
            padding: AppSpacing.buttonPaddingLg,
            child: Row(
              mainAxisSize:
                  widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.leadingIcon != null && !widget.isLoading) ...[
                  Icon(
                    widget.leadingIcon,
                    size: AppSpacing.iconSizeMd,
                    color: isDisabled
                        ? AppColors.textTertiaryLight
                        : AppColors.primary600,
                  ),
                  const SizedBox(width: AppSpacing.space2),
                ],
                if (widget.isLoading)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isDisabled
                            ? AppColors.textTertiaryLight
                            : AppColors.primary600,
                      ),
                    ),
                  )
                else
                  Text(
                    widget.label,
                    style: AppTypography.buttonLg(
                      color: isDisabled
                          ? AppColors.textTertiaryLight
                          : AppColors.primary600,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Icon button with Closer styling.
class AppIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final AppIconButtonSize size;
  final Color? backgroundColor;
  final Color? iconColor;
  final String? tooltip;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = AppIconButtonSize.medium,
    this.backgroundColor,
    this.iconColor,
    this.tooltip,
  });

  @override
  State<AppIconButton> createState() => _AppIconButtonState();
}

enum AppIconButtonSize { small, medium, large }

class _AppIconButtonState extends State<AppIconButton> {
  bool _isHovered = false;

  double get _size {
    switch (widget.size) {
      case AppIconButtonSize.small:
        return 32;
      case AppIconButtonSize.medium:
        return 44;
      case AppIconButtonSize.large:
        return 56;
    }
  }

  double get _iconSize {
    switch (widget.size) {
      case AppIconButtonSize.small:
        return 16;
      case AppIconButtonSize.medium:
        return 24;
      case AppIconButtonSize.large:
        return 28;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    final bgColor = widget.backgroundColor ??
        (_isHovered ? AppColors.primary50 : context.bgSecondary);
    final fgColor = widget.iconColor ??
        (_isHovered ? AppColors.primary500 : context.textSecondary);

    Widget button = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            color: isDisabled ? context.bgTertiary : bgColor,
            borderRadius: AppSpacing.borderRadiusFull,
            boxShadow: isDisabled ? null : AppColors.shadowXs,
          ),
          child: Center(
            child: Icon(
              widget.icon,
              size: _iconSize,
              color: isDisabled ? context.textTertiary : fgColor,
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip != null) {
      button = Tooltip(
        message: widget.tooltip!,
        child: button,
      );
    }

    return button;
  }
}

/// Floating Action Button with gradient styling.
class AppFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  const AppFloatingActionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    Widget fab = GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: AppSpacing.borderRadiusFull,
          boxShadow: AppColors.shadowLg,
        ),
        child: Center(
          child: Icon(
            icon,
            size: 24,
            color: Colors.white,
          ),
        ),
      ),
    );

    if (tooltip != null) {
      fab = Tooltip(
        message: tooltip!,
        child: fab,
      );
    }

    return fab;
  }
}

/// Text link button
class TextLinkButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;

  const TextLinkButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  State<TextLinkButton> createState() => _TextLinkButtonState();
}

class _TextLinkButtonState extends State<TextLinkButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: Text(
          widget.text,
          style: AppTypography.bodySm(
            color: context.textLink,
          ).copyWith(
            decoration:
                _isHovered ? TextDecoration.underline : TextDecoration.none,
            decorationColor: context.textLink,
          ),
        ),
      ),
    );
  }
}
