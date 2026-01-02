import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';
import '../../core/router/app_router.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/inputs/app_text_field.dart';
import '../../widgets/navigation/bottom_nav_bar.dart';

/// Partner connection screen for linking two users.
class PartnerConnectionScreen extends StatefulWidget {
  const PartnerConnectionScreen({super.key});

  @override
  State<PartnerConnectionScreen> createState() =>
      _PartnerConnectionScreenState();
}

class _PartnerConnectionScreenState extends State<PartnerConnectionScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _codeController = TextEditingController();
  final String _inviteCode = 'abc123xyz'; // Demo code
  bool _isConnecting = false;
  bool _isConnected = false;
  bool _hasCopied = false;
  String? _error;

  late AnimationController _connectionAnimController;
  late Animation<double> _connectionAnimation;

  @override
  void initState() {
    super.initState();
    _connectionAnimController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _connectionAnimation = CurvedAnimation(
      parent: _connectionAnimController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _connectionAnimController.dispose();
    super.dispose();
  }

  void _copyLink() {
    Clipboard.setData(ClipboardData(text: 'closer.app/join/$_inviteCode'));
    setState(() => _hasCopied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _hasCopied = false);
    });
  }

  void _shareLink() {
    // In real app, use share_plus package
    _copyLink();
  }

  Future<void> _joinWithCode() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Please enter a code');
      return;
    }

    setState(() {
      _isConnecting = true;
      _error = null;
    });

    // Simulate connection
    await Future.delayed(const Duration(seconds: 2));

    if (code.toLowerCase() == 'demo' || code.length >= 4) {
      setState(() => _isConnected = true);
      _connectionAnimController.forward();
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        AppRouter.completePartnerConnection();
        context.navigateTo(AppRoutes.home);
      }
    } else {
      setState(() {
        _isConnecting = false;
        _error = "Hmm, that code doesn't look right. Double-check with your partner?";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgPrimary,
      appBar: AppHeader(
        title: 'Connect Your Partner',
        showBackButton: true,
        onBackPressed: () => context.navigateTo(AppRoutes.onboarding),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.space8),

            // Connection visual
            _ConnectionVisual(
              isConnected: _isConnected,
              animation: _connectionAnimation,
            ),

            const SizedBox(height: AppSpacing.space10),

            // Invite section
            if (!_isConnected) ...[
              Text(
                'Share your invite link:',
                style: AppTypography.bodySm(color: context.textSecondary),
              ),
              const SizedBox(height: AppSpacing.space3),

              // Invite link display
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space4,
                  vertical: AppSpacing.space3,
                ),
                decoration: BoxDecoration(
                  color: context.bgSecondary,
                  borderRadius: AppSpacing.borderRadiusMd,
                  border: Border.all(color: context.textTertiary.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'closer.app/join/$_inviteCode',
                        style: AppTypography.bodyMd(color: context.textPrimary),
                      ),
                    ),
                    GestureDetector(
                      onTap: _copyLink,
                      child: AnimatedSwitcher(
                        duration: AppAnimations.fast,
                        child: _hasCopied
                            ? Row(
                                children: [
                                  Icon(
                                    Icons.check,
                                    size: 16,
                                    color: context.semanticSuccess,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Copied!',
                                    style: AppTypography.bodySm(
                                      color: context.semanticSuccess,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                'Copy',
                                style: AppTypography.bodySm(
                                  color: context.textLink,
                                ).copyWith(fontWeight: FontWeight.w600),
                              ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.space4),

              // Share button
              PrimaryButton(
                label: 'Share Link',
                leadingIcon: PhosphorIconsDuotone.share,
                onPressed: _shareLink,
              ),

              const SizedBox(height: AppSpacing.space8),

              // Divider
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                    ),
                    child: Text(
                      "Or enter partner's code",
                      style: AppTypography.bodySm(color: context.textSecondary),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: AppSpacing.space6),

              // Code input
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: _codeController,
                      hint: 'Enter code',
                      errorText: _error,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.space3),
                  SizedBox(
                    width: 80,
                    child: PrimaryButton(
                      label: 'Join',
                      isLoading: _isConnecting,
                      onPressed: _joinWithCode,
                      isFullWidth: true,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.space4),

              // Demo hint
              Container(
                padding: const EdgeInsets.all(AppSpacing.space3),
                decoration: BoxDecoration(
                  color: AppColors.info.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusMd,
                ),
                child: Row(
                  children: [
                    Icon(
                      PhosphorIconsDuotone.info,
                      size: 16,
                      color: context.semanticInfo,
                    ),
                    const SizedBox(width: AppSpacing.space2),
                    Expanded(
                      child: Text(
                        'Tip: Enter "demo" or any 4+ character code to try the app',
                        style: AppTypography.caption(color: context.semanticInfo),
                      ),
                    ),
                  ],
                ),
              ),
            ] else ...[
              // Connected state
              Container(
                padding: const EdgeInsets.all(AppSpacing.space4),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusLg,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: context.semanticSuccess,
                    ),
                    const SizedBox(width: AppSpacing.space2),
                    Text(
                      "You're connected! 💜",
                      style: AppTypography.headingSm(color: context.semanticSuccess),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Visual representation of two users connecting.
class _ConnectionVisual extends StatelessWidget {
  final bool isConnected;
  final Animation<double> animation;

  const _ConnectionVisual({
    required this.isConnected,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final overlap = 40 * animation.value;

        return SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Connection line
              if (!isConnected)
                CustomPaint(
                  size: const Size(200, 2),
                  painter: _DashedLinePainter(color: context.textTertiary),
                ),

              // User avatar (left)
              Positioned(
                left: 60 + overlap,
                child: _AvatarCircle(
                  label: 'You',
                  timezone: 'PST (UTC-8)',
                  time: '3:42 PM',
                  gradient: const LinearGradient(
                    colors: [AppColors.primary400, AppColors.primary600],
                  ),
                ),
              ),

              // Partner avatar (right)
              Positioned(
                right: 60 + overlap,
                child: AnimatedOpacity(
                  duration: AppAnimations.normal,
                  opacity: isConnected ? 1.0 : 0.5,
                  child: _AvatarCircle(
                    label: isConnected ? 'Partner' : 'Waiting...',
                    timezone: isConnected ? 'CET (UTC+1)' : '',
                    time: isConnected ? '12:42 AM' : '',
                    gradient: LinearGradient(
                      colors: isConnected
                          ? [AppColors.secondary400, AppColors.secondary600]
                          : [context.textTertiary, context.textTertiary],
                    ),
                    showPlaceholder: !isConnected,
                  ),
                ),
              ),

              // Connection heart (when connected)
              if (isConnected)
                AnimatedScale(
                  scale: animation.value,
                  duration: AppAnimations.slow,
                  curve: Curves.elasticOut,
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.space3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: AppColors.shadowLg,
                    ),
                    child: Icon(
                      Icons.favorite,
                      color: AppColors.secondary500,
                      size: 24,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  final String label;
  final String timezone;
  final String time;
  final Gradient gradient;
  final bool showPlaceholder;

  const _AvatarCircle({
    required this.label,
    required this.timezone,
    required this.time,
    required this.gradient,
    this.showPlaceholder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: gradient,
            boxShadow: AppColors.shadowMd,
          ),
          child: showPlaceholder
              ? Icon(
                  Icons.person_outline,
                  size: 40,
                  color: Colors.white.withValues(alpha: 0.5),
                )
              : Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.white,
                ),
        ),
        const SizedBox(height: AppSpacing.space2),
        Text(
          label,
          style: AppTypography.bodySm(color: context.textPrimary),
        ),
        if (timezone.isNotEmpty) ...[
          Text(
            timezone,
            style: AppTypography.caption(color: context.textSecondary),
          ),
          Text(
            time,
            style: AppTypography.monoSm(color: context.textPrimary),
          ),
        ],
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 4.0;
    var startX = 0.0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
