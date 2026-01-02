import 'package:flutter/material.dart';

/// Closer App Animation System
/// Consistent motion tokens for durations and curves.
class AppAnimations {
  AppAnimations._();

  // ============================================
  // DURATIONS
  // ============================================
  static const Duration instant = Duration(milliseconds: 50);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
  static const Duration slower = Duration(milliseconds: 600);
  static const Duration countdown = Duration(seconds: 1);

  // ============================================
  // CURVES (EASINGS)
  // ============================================
  static const Curve easeDefault = Curves.easeInOut;
  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;

  /// Playful bounce for celebrations
  static const Curve easeBounce = Curves.elasticOut;

  /// Smooth deceleration
  static const Curve easeDecelerate = Curves.decelerate;

  /// Custom cubic for heartbeat effect
  static const Curve easeHeartbeat = Cubic(0.25, 0.46, 0.45, 0.94);

  /// Spring-like curve for natural movement
  static const Curve easeSpring = Curves.easeOutBack;

  // ============================================
  // ANIMATION HELPERS
  // ============================================

  /// Standard transition for most UI elements
  static Widget fadeSlideIn({
    required Widget child,
    required Animation<double> animation,
    Offset beginOffset = const Offset(0, 0.1),
  }) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: beginOffset,
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: easeOut,
        )),
        child: child,
      ),
    );
  }

  /// Scale animation for buttons and interactive elements
  static Widget scaleOnTap({
    required Widget child,
    required Animation<double> animation,
    double minScale = 0.95,
  }) {
    return ScaleTransition(
      scale: Tween<double>(
        begin: 1.0,
        end: minScale,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: easeDefault,
      )),
      child: child,
    );
  }
}

/// Animated container with standard transitions
class AnimatedAppContainer extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final EdgeInsetsGeometry? padding;
  final BoxDecoration? decoration;

  const AnimatedAppContainer({
    super.key,
    required this.child,
    this.duration = AppAnimations.normal,
    this.curve = AppAnimations.easeDefault,
    this.padding,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,
      curve: curve,
      padding: padding,
      decoration: decoration,
      child: child,
    );
  }
}

/// Staggered animation builder for lists
class StaggeredAnimationBuilder extends StatelessWidget {
  final int index;
  final int itemCount;
  final Animation<double> animation;
  final Widget child;
  final Duration staggerDelay;

  const StaggeredAnimationBuilder({
    super.key,
    required this.index,
    required this.itemCount,
    required this.animation,
    required this.child,
    this.staggerDelay = const Duration(milliseconds: 50),
  });

  @override
  Widget build(BuildContext context) {
    final startInterval = (index / itemCount) * 0.5;
    final endInterval = startInterval + 0.5;

    return FadeTransition(
      opacity: Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: animation,
          curve: Interval(startInterval, endInterval, curve: Curves.easeOut),
        ),
      ),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.2),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Interval(startInterval, endInterval, curve: Curves.easeOut),
          ),
        ),
        child: child,
      ),
    );
  }
}
