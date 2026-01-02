import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/theme.dart';
import '../cards/base_card.dart';

/// Countdown widget showing time until next meetup.
/// Features animated number transitions and celebration on completion.
class CountdownWidget extends StatefulWidget {
  final DateTime targetDate;
  final String eventName;
  final String eventDetails;
  final VoidCallback? onTap;
  final VoidCallback? onCountdownComplete;

  const CountdownWidget({
    super.key,
    required this.targetDate,
    required this.eventName,
    required this.eventDetails,
    this.onTap,
    this.onCountdownComplete,
  });

  @override
  State<CountdownWidget> createState() => _CountdownWidgetState();
}

class _CountdownWidgetState extends State<CountdownWidget>
    with TickerProviderStateMixin {
  Timer? _timer;
  Duration _remaining = Duration.zero;
  bool _isComplete = false;

  // Animation controllers for number flip
  late AnimationController _secondsController;
  late AnimationController _celebrationController;

  @override
  void initState() {
    super.initState();
    _secondsController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _celebrationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _updateRemaining();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _secondsController.dispose();
    _celebrationController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateRemaining();
    });
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final remaining = widget.targetDate.difference(now);

    if (remaining.isNegative && !_isComplete) {
      setState(() {
        _isComplete = true;
        _remaining = Duration.zero;
      });
      _celebrationController.forward();
      widget.onCountdownComplete?.call();
    } else if (!remaining.isNegative) {
      // Trigger animation on second change
      if (_remaining.inSeconds != remaining.inSeconds) {
        _secondsController.forward(from: 0);
      }
      setState(() {
        _remaining = remaining;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isComplete) {
      return _buildCompletedState();
    }

    return GestureDetector(
      onTap: widget.onTap,
      child: GradientCard(
        child: Column(
          children: [
            Text(
              'NEXT TIME TOGETHER',
              style: AppTypography.overline(
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: AppSpacing.space4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _CountdownSegment(
                  value: _remaining.inDays,
                  label: 'days',
                  animation: _secondsController,
                ),
                _CountdownDivider(),
                _CountdownSegment(
                  value: _remaining.inHours.remainder(24),
                  label: 'hrs',
                  animation: _secondsController,
                ),
                _CountdownDivider(),
                _CountdownSegment(
                  value: _remaining.inMinutes.remainder(60),
                  label: 'min',
                  animation: _secondsController,
                ),
                _CountdownDivider(),
                _CountdownSegment(
                  value: _remaining.inSeconds.remainder(60),
                  label: 'sec',
                  animation: _secondsController,
                  animate: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.eventName,
                  style: AppTypography.headingSm(color: Colors.white),
                ),
                Text(
                  ' · ',
                  style: AppTypography.bodyMd(
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                Text(
                  widget.eventDetails,
                  style: AppTypography.bodyMd(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedState() {
    return GradientCard(
      child: AnimatedBuilder(
        animation: _celebrationController,
        builder: (context, child) {
          return Column(
            children: [
              // Celebration animation
              AnimatedScale(
                scale: 1 + (_celebrationController.value * 0.1),
                duration: AppAnimations.slow,
                child: Text(
                  '🎉',
                  style: TextStyle(fontSize: 48),
                ),
              ),
              const SizedBox(height: AppSpacing.space4),
              Text(
                "You're Together!",
                style: AppTypography.displayMd(color: Colors.white),
              ),
              const SizedBox(height: AppSpacing.space2),
              Text(
                'Hope you have an amazing time!',
                style: AppTypography.bodyMd(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CountdownSegment extends StatelessWidget {
  final int value;
  final String label;
  final Animation<double> animation;
  final bool animate;

  const _CountdownSegment({
    required this.value,
    required this.label,
    required this.animation,
    this.animate = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Column(
        children: [
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              return Transform(
                alignment: Alignment.center,
                transform: animate
                    ? Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateX(animation.value * 0.1)
                    : Matrix4.identity(),
                child: child,
              );
            },
            child: Text(
              value.toString().padLeft(2, '0'),
              style: AppTypography.monoLg(color: Colors.white),
            ),
          ),
          const SizedBox(height: AppSpacing.space1),
          Text(
            label,
            style: AppTypography.overline(
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountdownDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        ':',
        style: AppTypography.monoLg(
          color: Colors.white.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}

/// Progress bar with Closer styling.
class AppProgressBar extends StatelessWidget {
  final double value;
  final String? label;
  final bool showPercentage;

  const AppProgressBar({
    super.key,
    required this.value,
    this.label,
    this.showPercentage = true,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (value * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null || showPercentage)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.space2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (label != null)
                  Text(
                    label!,
                    style: AppTypography.bodySm(color: context.textSecondary),
                  ),
                if (showPercentage)
                  Text(
                    '$percentage%',
                    style: AppTypography.bodySm(color: context.textSecondary),
                  ),
              ],
            ),
          ),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: AppColors.primary100,
            borderRadius: AppSpacing.borderRadiusFull,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  AnimatedContainer(
                    duration: AppAnimations.slow,
                    width: constraints.maxWidth * value.clamp(0.0, 1.0),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: AppSpacing.borderRadiusFull,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Toast notification.
class AppToast {
  static void show(
    BuildContext context, {
    required String message,
    IconData? icon,
    Duration duration = const Duration(seconds: 4),
    VoidCallback? action,
    String? actionLabel,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: AppSpacing.space3),
            ],
            Expanded(
              child: Text(message),
            ),
          ],
        ),
        duration: duration,
        action: action != null && actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                onPressed: action,
              )
            : null,
      ),
    );
  }

  static void success(BuildContext context, String message) {
    show(context, message: message, icon: Icons.check_circle);
  }

  static void error(BuildContext context, String message) {
    show(
      context,
      message: message,
      icon: Icons.error,
      duration: const Duration(seconds: 6),
    );
  }

  static void info(BuildContext context, String message) {
    show(context, message: message, icon: Icons.info);
  }
}
