import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';
import '../../core/router/app_router.dart';
import '../../widgets/widgets.dart';

/// Profile and settings screen.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMode = false;
  String _defaultReminder = '30 min';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.space5),

              // Header
              Text(
                'Profile',
                style: AppTypography.headingLg(color: context.textPrimary),
              ),

              const SizedBox(height: AppSpacing.space6),

              // Profile card with avatars
              BaseCard(
                child: Column(
                  children: [
                    // User section
                    _ProfileAvatar(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary400, AppColors.primary600],
                      ),
                      name: 'You',
                      timezone: 'PST (Los Angeles)',
                    ),

                    const SizedBox(height: AppSpacing.space4),

                    // Connection indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 40,
                          height: 1,
                          color: context.textTertiary.withValues(alpha: 0.3),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.space3,
                          ),
                          child: Icon(
                            Icons.favorite,
                            color: AppColors.secondary500,
                            size: 20,
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 1,
                          color: context.textTertiary.withValues(alpha: 0.3),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.space4),

                    // Partner section
                    _ProfileAvatar(
                      gradient: const LinearGradient(
                        colors: [AppColors.secondary400, AppColors.secondary600],
                      ),
                      name: 'Partner',
                      timezone: 'CET (Amsterdam)',
                    ),

                    const SizedBox(height: AppSpacing.space4),

                    // Together since
                    Text(
                      'Together since Oct 2024',
                      style: AppTypography.bodySm(color: context.textSecondary),
                    ),
                    const SizedBox(height: AppSpacing.space2),
                    TextLinkButton(
                      text: 'See your relationship stats →',
                      onPressed: () {
                        AppToast.info(context, 'Coming soon!');
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.space8),

              // Account section
              Text(
                'Account',
                style: AppTypography.headingSm(color: context.textPrimary),
              ),
              const SizedBox(height: AppSpacing.space3),
              BaseCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.user,
                      label: 'Edit Profile',
                      onTap: () => _showComingSoon(context),
                    ),
                    const Divider(height: 1, indent: 56),
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.globe,
                      label: 'Change Timezone',
                      onTap: () => _showComingSoon(context),
                    ),
                    const Divider(height: 1, indent: 56),
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.bell,
                      label: 'Notifications',
                      onTap: () => _showComingSoon(context),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.space8),

              // Preferences section
              Text(
                'Preferences',
                style: AppTypography.headingSm(color: context.textPrimary),
              ),
              const SizedBox(height: AppSpacing.space3),
              BaseCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsItemWithToggle(
                      icon: PhosphorIconsDuotone.moon,
                      label: 'Dark Mode',
                      value: _isDarkMode,
                      onChanged: (value) {
                        setState(() => _isDarkMode = value);
                        AppToast.info(
                          context,
                          'Theme switching coming soon!',
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 56),
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.calendarCheck,
                      label: 'Calendar Sync',
                      onTap: () => _showComingSoon(context),
                    ),
                    const Divider(height: 1, indent: 56),
                    _SettingsItemWithValue(
                      icon: PhosphorIconsDuotone.alarm,
                      label: 'Default Reminder',
                      value: _defaultReminder,
                      onTap: () => _showReminderPicker(context),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.space8),

              // Support section
              Text(
                'Support',
                style: AppTypography.headingSm(color: context.textPrimary),
              ),
              const SizedBox(height: AppSpacing.space3),
              BaseCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.question,
                      label: 'Help & FAQ',
                      onTap: () => _showComingSoon(context),
                    ),
                    const Divider(height: 1, indent: 56),
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.chatCircle,
                      label: 'Contact Us',
                      onTap: () => _showComingSoon(context),
                    ),
                    const Divider(height: 1, indent: 56),
                    _SettingsItem(
                      icon: PhosphorIconsDuotone.star,
                      label: 'Rate Closer',
                      onTap: () => _showComingSoon(context),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.space8),

              // Logout button
              SizedBox(
                width: double.infinity,
                child: SecondaryButton(
                  label: 'Log Out',
                  onPressed: () => _showLogoutConfirmation(context),
                ),
              ),

              const SizedBox(height: AppSpacing.space4),

              // Version
              Center(
                child: Text(
                  'v1.0.0',
                  style: AppTypography.caption(color: context.textTertiary),
                ),
              ),

              const SizedBox(height: AppSpacing.space10),
            ],
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    AppToast.info(context, 'Coming soon!');
  }

  void _showReminderPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.bgSecondary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      builder: (context) {
        final options = ['15 min', '30 min', '1 hour', '2 hours', '1 day'];
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.space5),
                child: Text(
                  'Default Reminder',
                  style: AppTypography.headingMd(color: context.textPrimary),
                ),
              ),
              ...options.map((option) => ListTile(
                    title: Text(option),
                    trailing: option == _defaultReminder
                        ? Icon(Icons.check, color: AppColors.primary500)
                        : null,
                    onTap: () {
                      setState(() => _defaultReminder = option);
                      Navigator.pop(context);
                    },
                  )),
              const SizedBox(height: AppSpacing.space4),
            ],
          ),
        );
      },
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Log Out',
          style: AppTypography.headingMd(color: context.textPrimary),
        ),
        content: Text(
          'Are you sure you want to log out?',
          style: AppTypography.bodyMd(color: context.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              AppRouter.logout();
            },
            child: Text(
              'Log Out',
              style: TextStyle(color: context.semanticError),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  final Gradient gradient;
  final String name;
  final String timezone;

  const _ProfileAvatar({
    required this.gradient,
    required this.name,
    required this.timezone,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: gradient,
            boxShadow: AppColors.shadowMd,
          ),
          child: const Icon(
            Icons.person,
            size: 40,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: AppSpacing.space2),
        Text(
          name,
          style: AppTypography.headingSm(color: context.textPrimary),
        ),
        Text(
          timezone,
          style: AppTypography.caption(color: context.textSecondary),
        ),
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _SettingsItem({
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space3,
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: context.textSecondary),
            const SizedBox(width: AppSpacing.space4),
            Expanded(
              child: Text(
                label,
                style: AppTypography.bodyMd(color: context.textPrimary),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: context.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsItemWithToggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const _SettingsItemWithToggle({
    required this.icon,
    required this.label,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space1,
      ),
      child: Row(
        children: [
          Icon(icon, size: 24, color: context.textSecondary),
          const SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              label,
              style: AppTypography.bodyMd(color: context.textPrimary),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _SettingsItemWithValue extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _SettingsItemWithValue({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space3,
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: context.textSecondary),
            const SizedBox(width: AppSpacing.space4),
            Expanded(
              child: Text(
                label,
                style: AppTypography.bodyMd(color: context.textPrimary),
              ),
            ),
            Text(
              value,
              style: AppTypography.bodySm(color: context.textSecondary),
            ),
            const SizedBox(width: AppSpacing.space2),
            Icon(
              Icons.chevron_right,
              color: context.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}
