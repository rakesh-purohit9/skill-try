import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';
import '../../widgets/widgets.dart';
import '../home/home_screen.dart';

/// Shared calendar screen showing events across both timezones.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedMonth = DateTime.now();
  int _viewMode = 1; // 0 = week, 1 = month

  // Demo events
  final Map<DateTime, List<_CalendarEvent>> _events = {};

  @override
  void initState() {
    super.initState();
    _initDemoEvents();
  }

  void _initDemoEvents() {
    final today = DateTime.now();
    _events[DateTime(today.year, today.month, today.day)] = [
      _CalendarEvent(
        title: '🎬 Movie Night',
        yourTime: '8:00 PM PST',
        theirTime: '5:00 AM CET',
        status: EventStatus.pending,
      ),
      _CalendarEvent(
        title: '💬 Video Call',
        yourTime: '10:00 PM PST',
        theirTime: '7:00 AM CET',
        status: EventStatus.confirmed,
      ),
    ];
    _events[DateTime(today.year, today.month, today.day + 2)] = [
      _CalendarEvent(
        title: '🍳 Cook Together',
        yourTime: '6:00 PM PST',
        theirTime: '3:00 AM CET',
        status: EventStatus.confirmed,
      ),
    ];
    _events[DateTime(today.year, today.month, today.day + 5)] = [
      _CalendarEvent(
        title: '🎮 Game Night',
        yourTime: '7:00 PM PST',
        theirTime: '4:00 AM CET',
        status: EventStatus.confirmed,
      ),
    ];
  }

  List<_CalendarEvent> _getEventsForDate(DateTime date) {
    return _events[DateTime(date.year, date.month, date.day)] ?? [];
  }

  void _previousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
    });
  }

  void _goToToday() {
    setState(() {
      _selectedDate = DateTime.now();
      _focusedMonth = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Scaffold(
      backgroundColor: context.bgPrimary,
      floatingActionButton: AppFloatingActionButton(
        icon: Icons.add,
        tooltip: 'New Date',
        onPressed: () => _showAddDateSheet(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppSpacing.space5),
              child: Row(
                children: [
                  Text(
                    'Calendar',
                    style: AppTypography.headingLg(color: context.textPrimary),
                  ),
                  const Spacer(),
                  AppIconButton(
                    icon: PhosphorIconsDuotone.calendarBlank,
                    size: AppIconButtonSize.small,
                    tooltip: 'Go to Today',
                    onPressed: _goToToday,
                  ),
                ],
              ),
            ),

            // Timezone bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space3,
              ),
              decoration: BoxDecoration(
                color: context.bgSecondary,
                borderRadius: AppSpacing.borderRadiusMd,
                boxShadow: AppColors.shadowXs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'You: PST (UTC-8)',
                          style: AppTypography.caption(color: context.textSecondary),
                        ),
                        Text(
                          '3:42 PM',
                          style: AppTypography.monoMd(color: context.textPrimary),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 40,
                    color: context.textTertiary.withValues(alpha: 0.3),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Them: CET (UTC+1)',
                          style: AppTypography.caption(color: context.textSecondary),
                        ),
                        Text(
                          '12:42 AM',
                          style: AppTypography.monoMd(color: AppColors.secondary500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.space4),

            // View toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
              child: Row(
                children: [
                  _ViewToggleButton(
                    label: 'Week',
                    isSelected: _viewMode == 0,
                    onTap: () => setState(() => _viewMode = 0),
                  ),
                  const SizedBox(width: AppSpacing.space2),
                  _ViewToggleButton(
                    label: 'Month',
                    isSelected: _viewMode == 1,
                    onTap: () => setState(() => _viewMode = 1),
                  ),
                  const Spacer(),
                  Text(
                    '${months[_focusedMonth.month - 1]} ${_focusedMonth.year}',
                    style: AppTypography.headingSm(color: context.textPrimary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.space4),

            // Month navigation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppIconButton(
                    icon: PhosphorIconsDuotone.caretLeft,
                    size: AppIconButtonSize.small,
                    onPressed: _previousMonth,
                  ),
                  Text(
                    '${months[_focusedMonth.month - 1]} ${_focusedMonth.year}',
                    style: AppTypography.headingSm(color: context.textPrimary),
                  ),
                  AppIconButton(
                    icon: PhosphorIconsDuotone.caretRight,
                    size: AppIconButtonSize.small,
                    onPressed: _nextMonth,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.space3),

            // Calendar grid
            _CalendarGrid(
              focusedMonth: _focusedMonth,
              selectedDate: _selectedDate,
              events: _events,
              onDateSelected: (date) {
                setState(() => _selectedDate = date);
              },
            ),

            const SizedBox(height: AppSpacing.space2),

            // Legend
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LegendItem(
                    color: AppColors.primary500,
                    label: 'Your events',
                  ),
                  const SizedBox(width: AppSpacing.space4),
                  _LegendItem(
                    color: AppColors.secondary500,
                    label: 'Partner',
                  ),
                  const SizedBox(width: AppSpacing.space4),
                  _LegendItem(
                    color: AppColors.accent500,
                    label: 'Shared',
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.space4),

            // Selected date events
            Expanded(
              child: _EventsList(
                date: _selectedDate,
                events: _getEventsForDate(_selectedDate),
              ),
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

class _ViewToggleButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ViewToggleButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
        child: Text(
          label,
          style: AppTypography.bodySm(
            color: isSelected ? AppColors.primary700 : context.textSecondary,
          ).copyWith(
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  final DateTime focusedMonth;
  final DateTime selectedDate;
  final Map<DateTime, List<_CalendarEvent>> events;
  final ValueChanged<DateTime> onDateSelected;

  const _CalendarGrid({
    required this.focusedMonth,
    required this.selectedDate,
    required this.events,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final lastDayOfMonth = DateTime(focusedMonth.year, focusedMonth.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday % 7;
    final daysInMonth = lastDayOfMonth.day;
    final today = DateTime.now();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
      child: Column(
        children: [
          // Weekday headers
          Row(
            children: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa']
                .map((day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: AppTypography.caption(
                            color: context.textSecondary,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: AppSpacing.space2),

          // Day grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemCount: 42, // 6 weeks
            itemBuilder: (context, index) {
              final dayOffset = index - firstWeekday;
              if (dayOffset < 0 || dayOffset >= daysInMonth) {
                return const SizedBox();
              }

              final day = dayOffset + 1;
              final date = DateTime(focusedMonth.year, focusedMonth.month, day);
              final isToday = date.year == today.year &&
                  date.month == today.month &&
                  date.day == today.day;
              final isSelected = date.year == selectedDate.year &&
                  date.month == selectedDate.month &&
                  date.day == selectedDate.day;
              final hasEvents = events[date]?.isNotEmpty ?? false;

              return GestureDetector(
                onTap: () => onDateSelected(date),
                child: AnimatedContainer(
                  duration: AppAnimations.fast,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary500
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: isToday && !isSelected
                        ? Border.all(
                            color: AppColors.primary300,
                            width: 2,
                            strokeAlign: BorderSide.strokeAlignInside,
                          )
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$day',
                        style: AppTypography.bodySm(
                          color: isSelected
                              ? Colors.white
                              : context.textPrimary,
                        ),
                      ),
                      if (hasEvents)
                        Container(
                          width: 4,
                          height: 4,
                          margin: const EdgeInsets.only(top: 2),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : AppColors.primary500,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.space1),
        Text(
          label,
          style: AppTypography.caption(color: context.textSecondary),
        ),
      ],
    );
  }
}

class _EventsList extends StatelessWidget {
  final DateTime date;
  final List<_CalendarEvent> events;

  const _EventsList({
    required this.date,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Container(
      decoration: BoxDecoration(
        color: context.bgSecondary,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.space5),
            child: Text(
              '${months[date.month - 1]} ${date.day}',
              style: AppTypography.headingSm(color: context.textPrimary),
            ),
          ),
          Expanded(
            child: events.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.space8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            PhosphorIconsDuotone.calendarBlank,
                            size: 48,
                            color: context.textTertiary,
                          ),
                          const SizedBox(height: AppSpacing.space3),
                          Text(
                            'Nothing planned for this day.',
                            style: AppTypography.bodySm(
                              color: context.textSecondary,
                            ),
                          ),
                          Text(
                            'Perfect time for a date?',
                            style: AppTypography.bodySm(
                              color: context.textLink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space5,
                    ),
                    itemCount: events.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.space3),
                    itemBuilder: (context, index) {
                      final event = events[index];
                      return CalendarEventCard(
                        title: event.title,
                        yourTime: event.yourTime,
                        theirTime: event.theirTime,
                        status: event.status,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CalendarEvent {
  final String title;
  final String yourTime;
  final String theirTime;
  final EventStatus status;

  _CalendarEvent({
    required this.title,
    required this.yourTime,
    required this.theirTime,
    required this.status,
  });
}
