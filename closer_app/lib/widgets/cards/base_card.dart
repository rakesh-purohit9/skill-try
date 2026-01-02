import 'package:flutter/material.dart';
import '../../core/theme/theme.dart';

/// Base card component with Closer styling.
/// Provides elevation, rounded corners, and optional tap handling.
class BaseCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool isSelected;
  final BorderRadius? borderRadius;

  const BaseCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.backgroundColor,
    this.isSelected = false,
    this.borderRadius,
  });

  @override
  State<BaseCard> createState() => _BaseCardState();
}

class _BaseCardState extends State<BaseCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isInteractive = widget.onTap != null;

    return MouseRegion(
      onEnter: isInteractive ? (_) => setState(() => _isHovered = true) : null,
      onExit: isInteractive ? (_) => setState(() => _isHovered = false) : null,
      child: GestureDetector(
        onTapDown: isInteractive
            ? (_) => setState(() => _isPressed = true)
            : null,
        onTapUp: isInteractive
            ? (_) => setState(() => _isPressed = false)
            : null,
        onTapCancel: isInteractive
            ? () => setState(() => _isPressed = false)
            : null,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered && !_isPressed ? -2.0 : 0.0),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? context.bgSecondary,
            borderRadius: widget.borderRadius ?? AppSpacing.borderRadiusLg,
            border: widget.isSelected
                ? Border.all(color: AppColors.primary500, width: 2)
                : null,
            boxShadow: _getShadow(),
          ),
          child: Padding(
            padding: widget.padding ?? AppSpacing.cardPadding,
            child: widget.child,
          ),
        ),
      ),
    );
  }

  List<BoxShadow> _getShadow() {
    if (widget.isSelected) return AppColors.shadowMd;
    if (_isPressed) return AppColors.shadowXs;
    if (_isHovered) return AppColors.shadowMd;
    return AppColors.shadowSm;
  }
}

/// Gradient card for hero sections like countdown.
class GradientCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Gradient? gradient;
  final BorderRadius? borderRadius;

  const GradientCard({
    super.key,
    required this.child,
    this.padding,
    this.gradient,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.countdownGradient,
        borderRadius: borderRadius ?? AppSpacing.borderRadiusXl,
        boxShadow: AppColors.shadowGlow,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSpacing.space6),
        child: child,
      ),
    );
  }
}

/// Card for date ideas with image on top.
class DateIdeaCard extends StatefulWidget {
  final String title;
  final String? imageUrl;
  final String category;
  final String duration;
  final int saveCount;
  final bool isSaved;
  final VoidCallback? onTap;
  final VoidCallback? onSave;

  const DateIdeaCard({
    super.key,
    required this.title,
    this.imageUrl,
    required this.category,
    required this.duration,
    required this.saveCount,
    this.isSaved = false,
    this.onTap,
    this.onSave,
  });

  @override
  State<DateIdeaCard> createState() => _DateIdeaCardState();
}

class _DateIdeaCardState extends State<DateIdeaCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _heartController;
  late Animation<double> _heartScale;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      duration: AppAnimations.slow,
      vsync: this,
    );
    _heartScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 0.9), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.15), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 55),
    ]).animate(CurvedAnimation(
      parent: _heartController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (!widget.isSaved) {
      _heartController.forward(from: 0);
    }
    widget.onSave?.call();
  }

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      onTap: widget.onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          Stack(
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.primary100,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppSpacing.radiusLg),
                  ),
                  image: widget.imageUrl != null
                      ? DecorationImage(
                          image: NetworkImage(widget.imageUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: widget.imageUrl == null
                    ? Center(
                        child: Icon(
                          Icons.favorite_outline,
                          size: 48,
                          color: AppColors.primary300,
                        ),
                      )
                    : null,
              ),
              // Category tag
              Positioned(
                top: AppSpacing.space3,
                left: AppSpacing.space3,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space3,
                    vertical: AppSpacing.space1,
                  ),
                  decoration: BoxDecoration(
                    color: context.bgSecondary.withValues(alpha: 0.9),
                    borderRadius: AppSpacing.borderRadiusFull,
                  ),
                  child: Text(
                    widget.category,
                    style: AppTypography.caption(color: context.textSecondary),
                  ),
                ),
              ),
              // Save button
              Positioned(
                top: AppSpacing.space3,
                right: AppSpacing.space3,
                child: GestureDetector(
                  onTap: _handleSave,
                  child: AnimatedBuilder(
                    animation: _heartScale,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _heartScale.value,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: context.bgSecondary.withValues(alpha: 0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.isSaved
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 20,
                            color: widget.isSaved
                                ? AppColors.secondary500
                                : context.textSecondary,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          // Content section
          Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: AppTypography.headingSm(color: context.textPrimary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.space2),
                Row(
                  children: [
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: context.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.space1),
                    Text(
                      widget.duration,
                      style: AppTypography.caption(color: context.textSecondary),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.favorite,
                      size: 14,
                      color: AppColors.secondary300,
                    ),
                    const SizedBox(width: AppSpacing.space1),
                    Text(
                      '${widget.saveCount}',
                      style: AppTypography.caption(color: context.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Card for calendar events.
class CalendarEventCard extends StatelessWidget {
  final String title;
  final String yourTime;
  final String theirTime;
  final EventStatus status;
  final VoidCallback? onTap;

  const CalendarEventCard({
    super.key,
    required this.title,
    required this.yourTime,
    required this.theirTime,
    this.status = EventStatus.pending,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space3,
      ),
      child: Row(
        children: [
          // Status dot
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: _getStatusColor(),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.space3),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.headingSm(color: context.textPrimary),
                ),
                const SizedBox(height: AppSpacing.space1),
                Row(
                  children: [
                    Text(
                      yourTime,
                      style: AppTypography.bodySm(color: context.textPrimary),
                    ),
                    Text(
                      ' · ',
                      style: AppTypography.bodySm(color: context.textTertiary),
                    ),
                    Text(
                      theirTime,
                      style: AppTypography.bodySm(color: context.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Chevron
          Icon(
            Icons.chevron_right,
            color: context.textTertiary,
          ),
        ],
      ),
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case EventStatus.confirmed:
        return AppColors.success;
      case EventStatus.pending:
        return AppColors.warning;
      case EventStatus.conflict:
        return AppColors.error;
    }
  }
}

enum EventStatus { confirmed, pending, conflict }

/// Card for bucket list items.
class BucketListItemCard extends StatelessWidget {
  final String title;
  final String category;
  final String addedBy;
  final bool isCompleted;
  final DateTime? completedAt;
  final VoidCallback? onToggle;
  final VoidCallback? onTap;

  const BucketListItemCard({
    super.key,
    required this.title,
    required this.category,
    required this.addedBy,
    this.isCompleted = false,
    this.completedAt,
    this.onToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space3,
      ),
      child: Row(
        children: [
          // Checkbox
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: AppAnimations.fast,
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.primary500 : Colors.transparent,
                borderRadius: AppSpacing.borderRadiusSm,
                border: Border.all(
                  color:
                      isCompleted ? AppColors.primary500 : context.textTertiary,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: AppSpacing.space3),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.headingSm(
                    color: isCompleted
                        ? context.textTertiary
                        : context.textPrimary,
                  ).copyWith(
                    decoration:
                        isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: AppSpacing.space1),
                if (isCompleted && completedAt != null)
                  Text(
                    'Completed ${_formatDate(completedAt!)}',
                    style: AppTypography.caption(color: context.textTertiary),
                  )
                else
                  Row(
                    children: [
                      Text(
                        category,
                        style: AppTypography.caption(color: context.textSecondary),
                      ),
                      Text(
                        ' · ',
                        style: AppTypography.caption(color: context.textTertiary),
                      ),
                      Text(
                        addedBy,
                        style: AppTypography.caption(color: context.textSecondary),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

/// Quick action card for dashboard.
class QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.space4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: AppSpacing.borderRadiusMd,
            ),
            child: Icon(
              icon,
              size: 24,
              color: AppColors.primary500,
            ),
          ),
          const SizedBox(height: AppSpacing.space2),
          Text(
            label,
            style: AppTypography.caption(color: context.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
