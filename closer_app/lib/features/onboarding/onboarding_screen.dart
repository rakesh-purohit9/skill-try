import 'package:flutter/material.dart';
import '../../core/theme/theme.dart';
import '../../core/router/app_router.dart';
import '../../widgets/buttons/primary_button.dart';

/// Onboarding carousel screen introducing the app.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = [
    _OnboardingPage(
      icon: Icons.favorite,
      headline: 'Distance is just a number',
      body: 'Plan dates across timezones, countdown to your next meetup, and dream together.',
    ),
    _OnboardingPage(
      icon: Icons.calendar_today,
      headline: 'Stay in sync',
      body: 'See both your timezones at a glance. Never miss a date because of confusing time math.',
    ),
    _OnboardingPage(
      icon: Icons.lightbulb_outline,
      headline: 'Never run out of ideas',
      body: 'Discover virtual date ideas from movie nights to online escape rooms.',
    ),
    _OnboardingPage(
      icon: Icons.star_outline,
      headline: 'Dream together',
      body: 'Build your shared bucket list and celebrate every milestone together.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() => _currentPage = page);
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: AppAnimations.normal,
        curve: AppAnimations.easeDefault,
      );
    } else {
      _getStarted();
    }
  }

  void _getStarted() {
    AppRouter.completeOnboarding();
    context.navigateTo(AppRoutes.partnerConnection);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgPrimary,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.space4),
                child: TextButton(
                  onPressed: _getStarted,
                  child: Text(
                    'Skip',
                    style: AppTypography.bodySm(color: context.textSecondary),
                  ),
                ),
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _OnboardingPageContent(page: _pages[index]);
                },
              ),
            ),

            // Page indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.space6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (index) => _PageIndicatorDot(
                    isActive: index == _currentPage,
                  ),
                ),
              ),
            ),

            // CTA Button
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.space5,
                0,
                AppSpacing.space5,
                AppSpacing.space4,
              ),
              child: PrimaryButton(
                label: _currentPage == _pages.length - 1
                    ? 'Get Started'
                    : 'Continue',
                onPressed: _nextPage,
              ),
            ),

            // Login link
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.space6),
              child: GestureDetector(
                onTap: _getStarted, // In real app, navigate to login
                child: RichText(
                  text: TextSpan(
                    style: AppTypography.bodySm(color: context.textSecondary),
                    children: [
                      const TextSpan(text: 'Already have an account? '),
                      TextSpan(
                        text: 'Log in',
                        style: TextStyle(
                          color: context.textLink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage {
  final IconData icon;
  final String headline;
  final String body;

  const _OnboardingPage({
    required this.icon,
    required this.headline,
    required this.body,
  });
}

class _OnboardingPageContent extends StatelessWidget {
  final _OnboardingPage page;

  const _OnboardingPageContent({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration placeholder (gradient circles)
          _OnboardingIllustration(icon: page.icon),
          const SizedBox(height: AppSpacing.space10),

          // Headline
          Text(
            page.headline,
            style: AppTypography.displayMd(color: context.textPrimary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.space4),

          // Body
          Text(
            page.body,
            style: AppTypography.bodyMd(color: context.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Gradient circle illustration representing connection.
class _OnboardingIllustration extends StatelessWidget {
  final IconData icon;

  const _OnboardingIllustration({required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Left circle (you)
          Positioned(
            left: 40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary400,
                    AppColors.primary600,
                  ],
                ),
                boxShadow: AppColors.shadowMd,
              ),
            ),
          ),
          // Right circle (partner)
          Positioned(
            right: 40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.secondary400,
                    AppColors.secondary600,
                  ],
                ),
                boxShadow: AppColors.shadowMd,
              ),
            ),
          ),
          // Center icon
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: AppColors.shadowLg,
            ),
            child: Icon(
              icon,
              size: 32,
              color: AppColors.primary500,
            ),
          ),
        ],
      ),
    );
  }
}

class _PageIndicatorDot extends StatelessWidget {
  final bool isActive;

  const _PageIndicatorDot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppAnimations.fast,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.space1),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary500 : context.textTertiary,
        borderRadius: AppSpacing.borderRadiusFull,
      ),
    );
  }
}
