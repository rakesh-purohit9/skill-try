import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';
import '../../core/router/app_router.dart';
import '../../widgets/widgets.dart';

/// Home dashboard screen with countdown and upcoming dates.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Demo data
  final DateTime _nextMeetup = DateTime.now().add(const Duration(days: 42, hours: 7, minutes: 23));
  final List<_UpcomingDate> _upcomingDates = [
    _UpcomingDate(
      title: '🎬 Movie Night',
      yourTime: 'Tomorrow · 8pm',
      theirTime: '11pm',
      status: EventStatus.pending,
    ),
    _UpcomingDate(
      title: '🍳 Cook Together',
      yourTime: 'Sat · 6pm',
      theirTime: '9pm',
      status: EventStatus.confirmed,
    ),
    _UpcomingDate(
      title: '🎮 Game Night',
      yourTime: 'Sun · 7pm',
      theirTime: '10pm',
      status: EventStatus.confirmed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgPrimary,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.space5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Logo/title
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: AppSpacing.borderRadiusSm,
                          ),
                          child: const Icon(
                            Icons.favorite,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.space2),
                        Text(
                          'Closer',
                          style: AppTypography.headingLg(
                            color: context.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    // Partner avatar with online indicator
                    Stack(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.secondary400,
                                AppColors.secondary600,
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.bgPrimary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Countdown card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: CountdownWidget(
                  targetDate: _nextMeetup,
                  eventName: 'NYC Trip',
                  eventDetails: 'Dec 23',
                  onTap: () {
                    // Navigate to event detail
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space8),
            ),

            // Upcoming dates section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upcoming Virtual Dates',
                      style: AppTypography.headingSm(
                        color: context.textPrimary,
                      ),
                    ),
                    TextLinkButton(
                      text: 'See All →',
                      onPressed: () => context.navigateTo(AppRoutes.calendar),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space3),
            ),

            // Upcoming dates list
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space5,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final date = _upcomingDates[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.space3,
                      ),
                      child: CalendarEventCard(
                        title: date.title,
                        yourTime: date.yourTime,
                        theirTime: date.theirTime,
                        status: date.status,
                        onTap: () {
                          // Navigate to date detail
                        },
                      ),
                    );
                  },
                  childCount: _upcomingDates.length,
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space8),
            ),

            // Quick actions section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: Text(
                  'Quick Actions',
                  style: AppTypography.headingSm(color: context.textPrimary),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space3),
            ),

            // Quick action cards
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: QuickActionCard(
                        icon: PhosphorIconsDuotone.calendarPlus,
                        label: 'Schedule\nDate',
                        onTap: () {
                          _showAddDateSheet(context);
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space3),
                    Expanded(
                      child: QuickActionCard(
                        icon: PhosphorIconsDuotone.lightbulb,
                        label: 'Date\nIdeas',
                        onTap: () => context.navigateTo(AppRoutes.ideas),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space3),
                    Expanded(
                      child: QuickActionCard(
                        icon: PhosphorIconsDuotone.star,
                        label: 'Bucket\nList',
                        onTap: () => context.navigateTo(AppRoutes.bucketList),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space10),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddDateSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddDateSheet(),
    );
  }
}

class _UpcomingDate {
  final String title;
  final String yourTime;
  final String theirTime;
  final EventStatus status;

  _UpcomingDate({
    required this.title,
    required this.yourTime,
    required this.theirTime,
    required this.status,
  });
}

/// Bottom sheet for adding a new date.
class AddDateSheet extends StatefulWidget {
  const AddDateSheet({super.key});

  @override
  State<AddDateSheet> createState() => _AddDateSheetState();
}

class _AddDateSheetState extends State<AddDateSheet> {
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 20, minute: 0);
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool get _isLateForPartner {
    // Simple check: if time is after 11 PM or before 7 AM in partner's timezone
    final partnerHour = (_selectedTime.hour + 3) % 24; // Demo: partner is 3 hours ahead
    return partnerHour >= 23 || partnerHour < 7;
  }

  String get _partnerTime {
    final partnerHour = (_selectedTime.hour + 3) % 24;
    final period = partnerHour >= 12 ? 'AM' : 'PM';
    final displayHour = partnerHour > 12 ? partnerHour - 12 : (partnerHour == 0 ? 12 : partnerHour);
    final isNextDay = _selectedTime.hour + 3 >= 24;
    return '$displayHour:${_selectedTime.minute.toString().padLeft(2, '0')} $period${isNextDay ? ' (+1 day)' : ''}';
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _submit() async {
    if (_titleController.text.isEmpty) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      Navigator.of(context).pop();
      AppToast.success(context, 'Date scheduled! 📅');
    }
  }

  @override
  Widget build(BuildContext context) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final weekdays = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];

    return Container(
      decoration: BoxDecoration(
        color: context.bgSecondary,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: AppSpacing.space5,
          right: AppSpacing.space5,
          top: AppSpacing.space4,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.space6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.textTertiary,
                  borderRadius: AppSpacing.borderRadiusFull,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space4),

            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'New Date',
                  style: AppTypography.headingLg(color: context.textPrimary),
                ),
                AppIconButton(
                  icon: Icons.close,
                  size: AppIconButtonSize.small,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space6),

            // Title input
            AppTextField(
              label: "What's the plan?",
              hint: 'Dinner & movie, game night...',
              controller: _titleController,
            ),
            const SizedBox(height: AppSpacing.space5),

            // Date selector
            Text(
              'When?',
              style: AppTypography.bodySm(color: context.textSecondary),
            ),
            const SizedBox(height: AppSpacing.space2),
            GestureDetector(
              onTap: _selectDate,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.space4),
                decoration: BoxDecoration(
                  color: context.bgTertiary,
                  borderRadius: AppSpacing.borderRadiusMd,
                  border: Border.all(color: context.textTertiary.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Icon(
                      PhosphorIconsDuotone.calendar,
                      color: context.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.space3),
                    Text(
                      '${weekdays[_selectedDate.weekday % 7]}, ${months[_selectedDate.month - 1]} ${_selectedDate.day}',
                      style: AppTypography.bodyMd(color: context.textPrimary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space3),

            // Time selector with dual timezone
            GestureDetector(
              onTap: _selectTime,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.space4),
                decoration: BoxDecoration(
                  color: context.bgTertiary,
                  borderRadius: AppSpacing.borderRadiusMd,
                  border: Border.all(color: context.textTertiary.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Icon(
                      PhosphorIconsDuotone.clock,
                      color: context.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                _selectedTime.format(context),
                                style: AppTypography.bodyMd(color: context.textPrimary),
                              ),
                              const SizedBox(width: AppSpacing.space2),
                              Text(
                                'Your time (PST)',
                                style: AppTypography.caption(color: context.textSecondary),
                              ),
                            ],
                          ),
                          const Divider(height: AppSpacing.space4),
                          Row(
                            children: [
                              Text(
                                _partnerTime,
                                style: AppTypography.bodyMd(color: context.textSecondary),
                              ),
                              const SizedBox(width: AppSpacing.space2),
                              Text(
                                'Their time (CET)',
                                style: AppTypography.caption(color: context.textSecondary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Late time warning
            if (_isLateForPartner) ...[
              const SizedBox(height: AppSpacing.space3),
              Container(
                padding: const EdgeInsets.all(AppSpacing.space3),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusMd,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      size: 16,
                      color: context.semanticWarning,
                    ),
                    const SizedBox(width: AppSpacing.space2),
                    Expanded(
                      child: Text(
                        "Heads up: This is late for them (${_partnerTime.split(' ')[0]} ${_partnerTime.split(' ')[1]})",
                        style: AppTypography.caption(color: context.semanticWarning),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.space5),

            // Notes input
            AppTextArea(
              label: 'Notes (optional)',
              hint: "Let's watch that new sci-fi!",
              controller: _notesController,
            ),
            const SizedBox(height: AppSpacing.space6),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: 'Cancel',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: AppSpacing.space3),
                Expanded(
                  child: PrimaryButton(
                    label: 'Schedule Date',
                    isLoading: _isLoading,
                    onPressed: _submit,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
