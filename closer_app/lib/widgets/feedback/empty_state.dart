import 'package:flutter/material.dart';
import '../../core/theme/theme.dart';
import '../buttons/primary_button.dart';

/// Empty state component for when there's no data.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String headline;
  final String body;
  final String? ctaLabel;
  final VoidCallback? onCtaTap;
  final Widget? customIllustration;

  const EmptyState({
    super.key,
    required this.icon,
    required this.headline,
    required this.body,
    this.ctaLabel,
    this.onCtaTap,
    this.customIllustration,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            customIllustration ??
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 48,
                    color: AppColors.primary300,
                  ),
                ),
            const SizedBox(height: AppSpacing.space6),
            Text(
              headline,
              style: AppTypography.headingMd(color: context.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.space2),
            Text(
              body,
              style: AppTypography.bodySm(color: context.textSecondary),
              textAlign: TextAlign.center,
            ),
            if (ctaLabel != null && onCtaTap != null) ...[
              const SizedBox(height: AppSpacing.space6),
              SizedBox(
                width: 200,
                child: PrimaryButton(
                  label: ctaLabel!,
                  onPressed: onCtaTap,
                  isFullWidth: false,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Preset empty states for common scenarios.
class EmptyStates {
  EmptyStates._();

  static EmptyState noUpcomingDates({VoidCallback? onSchedule}) => EmptyState(
        icon: Icons.calendar_today,
        headline: 'Your calendar is wide open',
        body: 'Plan something special together, even if you\'re apart.',
        ctaLabel: 'Schedule a Date',
        onCtaTap: onSchedule,
      );

  static EmptyState noCountdown({VoidCallback? onAddMeetup}) => EmptyState(
        icon: Icons.flight_takeoff,
        headline: 'When\'s the big day?',
        body: 'Set up your next IRL meetup and we\'ll count down together.',
        ctaLabel: 'Add Meetup',
        onCtaTap: onAddMeetup,
      );

  static EmptyState noBucketListItems({VoidCallback? onAdd}) => EmptyState(
        icon: Icons.star_outline,
        headline: 'What will you do together?',
        body: 'Start dreaming! Add your first shared goal.',
        ctaLabel: 'Add First Dream',
        onCtaTap: onAdd,
      );

  static EmptyState noSavedIdeas({VoidCallback? onExplore}) => EmptyState(
        icon: Icons.favorite_border,
        headline: 'Nothing saved yet',
        body: 'Browse date ideas and tap the heart to save your favorites.',
        ctaLabel: 'Explore Ideas',
        onCtaTap: onExplore,
      );

  static EmptyState noSearchResults({String? query}) => EmptyState(
        icon: Icons.search_off,
        headline: 'No matches found',
        body: query != null
            ? 'No results for "$query". Try different keywords.'
            : 'Try different keywords or browse categories instead.',
      );

  static EmptyState partnerNotConnected({VoidCallback? onShare}) => EmptyState(
        icon: Icons.person_add,
        headline: 'Waiting for your other half',
        body: 'Share your invite link to connect with your partner.',
        ctaLabel: 'Share Link',
        onCtaTap: onShare,
      );
}

/// Loading skeleton for shimmer effect.
class SkeletonLoader extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const SkeletonLoader({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  /// Create a text line skeleton
  factory SkeletonLoader.text({double width = 100, double height = 16}) {
    return SkeletonLoader(
      width: width,
      height: height,
      borderRadius: BorderRadius.circular(4),
    );
  }

  /// Create a circle skeleton (avatar)
  factory SkeletonLoader.circle({double size = 44}) {
    return SkeletonLoader(
      width: size,
      height: size,
      borderRadius: BorderRadius.circular(size / 2),
    );
  }

  /// Create a card skeleton
  factory SkeletonLoader.card({
    double width = double.infinity,
    double height = 100,
  }) {
    return SkeletonLoader(
      width: width,
      height: height,
      borderRadius: AppSpacing.borderRadiusLg,
    );
  }

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius ?? AppSpacing.borderRadiusSm,
            gradient: LinearGradient(
              begin: Alignment(_animation.value - 1, 0),
              end: Alignment(_animation.value + 1, 0),
              colors: [
                context.bgTertiary,
                context.bgTertiary.withValues(alpha: 0.5),
                context.bgTertiary,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }
}

/// Error state for when something goes wrong.
class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorState({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.paddingLg,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: context.semanticError,
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              'Something went wrong',
              style: AppTypography.headingMd(color: context.textPrimary),
            ),
            const SizedBox(height: AppSpacing.space2),
            Text(
              message,
              style: AppTypography.bodySm(color: context.textSecondary),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacing.space6),
              SecondaryButton(
                label: 'Try Again',
                onPressed: onRetry,
                isFullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
