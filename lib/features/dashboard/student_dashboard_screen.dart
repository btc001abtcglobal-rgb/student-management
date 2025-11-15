import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  // Single perfect color
  final Color primaryColor = const Color(0xFF013FC2);

  // Calendar variables
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Extended events data for multiple years
  final Map<DateTime, List<Map<String, dynamic>>> _events = {
    // 2023 Events
    DateTime(2023, 1, 1): [
      {
        'title': 'New Year Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF8B5CF6),
      },
    ],
    DateTime(2023, 12, 25): [
      {
        'title': 'Christmas Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF10B981),
      },
    ],

    // 2024 Events
    DateTime(2024, 1, 1): [
      {
        'title': 'New Year Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF8B5CF6),
      },
    ],
    DateTime(2024, 11, 14): [
      {
        'title': 'Mathematics Class',
        'time': '08:00 AM - 09:00 AM',
        'icon': Icons.school_rounded,
        'color': Color(0xFF013FC2),
      },
      {
        'title': 'Physics Lab',
        'time': '09:15 AM - 10:15 AM',
        'icon': Icons.science_rounded,
        'color': Color(0xFF10B981),
      },
      {
        'title': 'Chemistry Lab',
        'time': '10:30 AM - 11:30 AM',
        'icon': Icons.emoji_objects_rounded,
        'color': Color(0xFFF59E0B),
      },
    ],
    DateTime(2024, 11, 15): [
      {
        'title': 'Mathematics Exam',
        'time': '09:00 AM - 11:00 AM',
        'icon': Icons.quiz_rounded,
        'color': Color(0xFFEF4444),
      },
    ],
    DateTime(2024, 11, 18): [
      {
        'title': 'Science Project Submission',
        'time': '11:59 PM',
        'icon': Icons.assignment_rounded,
        'color': Color(0xFF013FC2),
      },
    ],
    DateTime(2024, 11, 20): [
      {
        'title': 'Parent-Teacher Meeting',
        'time': '02:00 PM - 04:00 PM',
        'icon': Icons.people_rounded,
        'color': Color(0xFF8B5CF6),
      },
    ],
    DateTime(2024, 12, 25): [
      {
        'title': 'Christmas Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF10B981),
      },
    ],

    // 2025 Events
    DateTime(2025, 1, 1): [
      {
        'title': 'New Year Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF8B5CF6),
      },
    ],
    DateTime(2025, 1, 10): [
      {
        'title': 'New Year Classes Begin',
        'time': '08:00 AM - 03:00 PM',
        'icon': Icons.school_rounded,
        'color': Color(0xFF013FC2),
      },
    ],
    DateTime(2025, 3, 15): [
      {
        'title': 'Mid-Term Exams',
        'time': '09:00 AM - 12:00 PM',
        'icon': Icons.quiz_rounded,
        'color': Color(0xFFEF4444),
      },
    ],
    DateTime(2025, 6, 1): [
      {
        'title': 'Summer Vacation Starts',
        'time': 'All Day',
        'icon': Icons.beach_access_rounded,
        'color': Color(0xFF06B6D4),
      },
    ],
    DateTime(2025, 12, 25): [
      {
        'title': 'Christmas Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF10B981),
      },
    ],

    // 2026 Events
    DateTime(2026, 1, 1): [
      {
        'title': 'New Year Holiday',
        'time': 'All Day',
        'icon': Icons.celebration_rounded,
        'color': Color(0xFF8B5CF6),
      },
    ],
    DateTime(2026, 6, 15): [
      {
        'title': 'Final Exams Begin',
        'time': '09:00 AM - 12:00 PM',
        'icon': Icons.quiz_rounded,
        'color': Color(0xFFEF4444),
      },
    ],
  };

  List<Map<String, dynamic>> _getEventsForDay(DateTime day) {
    return _events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  // Notification data
  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Assignment Posted',
      'message': 'Mathematics homework due tomorrow',
      'time': '10 min ago',
      'icon': Icons.assignment_rounded,
      'color': Color(0xFFF59E0B),
      'isRead': false,
    },
    {
      'title': 'Exam Schedule Updated',
      'message': 'Physics exam rescheduled to next week',
      'time': '1 hour ago',
      'icon': Icons.quiz_rounded,
      'color': Color(0xFFEF4444),
      'isRead': false,
    },
    {
      'title': 'Attendance Alert',
      'message': 'Your attendance is below 75% this month',
      'time': '2 hours ago',
      'icon': Icons.verified_user_rounded,
      'color': Color(0xFF10B981),
      'isRead': true,
    },
    {
      'title': 'Library Book Due',
      'message': 'Return "Advanced Physics" by tomorrow',
      'time': '5 hours ago',
      'icon': Icons.library_books_rounded,
      'color': Color(0xFF8B5CF6),
      'isRead': true,
    },
    {
      'title': 'Class Cancelled',
      'message': 'Chemistry lab cancelled for today',
      'time': '1 day ago',
      'icon': Icons.schedule_rounded,
      'color': Color(0xFF06B6D4),
      'isRead': true,
    },
  ];

  void _showNotificationsPopup(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(isSmall ? 16 : 20),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: isTablet ? 500 : double.infinity,
              maxHeight: size.height * 0.8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 32,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(isSmall ? 20 : 24),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.notifications_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notifications',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isSmall ? 18 : 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${notifications.where((n) => !n['isRead']).length} unread messages',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: isSmall ? 13 : 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.close_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // Notifications List
                Expanded(
                  child: notifications.isEmpty
                      ? _buildEmptyNotifications(isSmall)
                      : ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: notifications.length,
                          itemBuilder: (context, index) {
                            final notification = notifications[index];
                            return _buildNotificationItem(
                              notification,
                              isSmall,
                              index == notifications.length - 1,
                            );
                          },
                        ),
                ),

                // Footer
                Container(
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Swipe to dismiss',
                          style: TextStyle(
                            color: const Color(0xFF64748B),
                            fontSize: isSmall ? 12 : 13,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Mark all as read',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: isSmall ? 12 : 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCalendarPopup(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(isSmall ? 16 : 20),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 500 : double.infinity,
              maxHeight: size.height * 0.85,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 32,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Container(
                    padding: EdgeInsets.all(isSmall ? 20 : 24),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.calendar_today_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Academic Calendar',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isSmall ? 18 : 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${_getMonthName(_focusedDay.month)} ${_focusedDay.year}',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: isSmall ? 13 : 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Real Calendar - Made scrollable
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.all(isSmall ? 12 : 16),
                        child: _buildRealCalendar(isSmall),
                      ),
                    ),
                  ),

                  // Events List
                  Container(
                    padding: EdgeInsets.all(isSmall ? 16 : 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with icon
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.event_available_rounded,
                                color: primaryColor,
                                size: isSmall ? 16 : 18,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _selectedDay == null
                                  ? "Today's Events"
                                  : "Events on ${_getFormattedDate(_selectedDay!)}",
                              style: TextStyle(
                                fontSize: isSmall ? 16 : 18,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1E293B),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${_getEventsForDay(_selectedDay ?? DateTime.now()).length} Events',
                                style: TextStyle(
                                  fontSize: isSmall ? 11 : 12,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Events List - Made scrollable if needed
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: size.height * 0.3,
                          ),
                          child: SingleChildScrollView(
                            child: _buildEventsList(isSmall),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRealCalendar(bool isSmall) {
    return TableCalendar(
      // Extended date range to cover multiple years (2000-2030)
      firstDay: DateTime.utc(2000, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
      },
      onPageChanged: (focusedDay) {
        setState(() {
          _focusedDay = focusedDay;
        });
      },
      calendarFormat: _calendarFormat,
      onFormatChanged: (format) {
        setState(() {
          _calendarFormat = format;
        });
      },
      calendarStyle: CalendarStyle(
        // Use primary color for selected day
        selectedDecoration: BoxDecoration(
          color: primaryColor,
          shape: BoxShape.circle,
        ),
        todayDecoration: BoxDecoration(
          color: primaryColor.withOpacity(0.2),
          shape: BoxShape.circle,
          border: Border.all(color: primaryColor, width: 1),
        ),
        markerDecoration: BoxDecoration(
          color: primaryColor,
          shape: BoxShape.circle,
        ),
        // Style for regular days
        defaultTextStyle: TextStyle(
          fontSize: isSmall ? 12 : 14,
          color: const Color(0xFF1E293B),
          fontWeight: FontWeight.w500,
        ),
        // Style for weekend days
        weekendTextStyle: TextStyle(
          fontSize: isSmall ? 12 : 14,
          color: const Color(0xFF94A3B8),
          fontWeight: FontWeight.w500,
        ),
        // Style for selected day
        selectedTextStyle: TextStyle(
          fontSize: isSmall ? 12 : 14,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        // Style for today
        todayTextStyle: TextStyle(
          fontSize: isSmall ? 12 : 14,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        // Style for outside days
        outsideTextStyle: TextStyle(
          fontSize: isSmall ? 12 : 14,
          color: const Color(0xFFCBD5E1),
          fontWeight: FontWeight.w500,
        ),
        // Style for disabled days
        disabledTextStyle: TextStyle(
          fontSize: isSmall ? 12 : 14,
          color: const Color(0xFFE2E8F0),
        ),
        // Marker size
        markerSize: isSmall ? 6 : 8,
        // Cell padding
        cellPadding: EdgeInsets.all(isSmall ? 4 : 6),
      ),
      headerStyle: HeaderStyle(
        formatButtonVisible: true,
        formatButtonShowsNext: false,
        formatButtonDecoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        formatButtonTextStyle: TextStyle(
          color: Colors.white,
          fontSize: isSmall ? 12 : 14,
          fontWeight: FontWeight.w600,
        ),
        titleCentered: true,
        titleTextStyle: TextStyle(
          fontSize: isSmall ? 14 : 16,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF1E293B),
        ),
        leftChevronIcon: Icon(
          Icons.chevron_left_rounded,
          color: primaryColor,
          size: isSmall ? 20 : 24,
        ),
        rightChevronIcon: Icon(
          Icons.chevron_right_rounded,
          color: primaryColor,
          size: isSmall ? 20 : 24,
        ),
        headerPadding: EdgeInsets.only(bottom: isSmall ? 8 : 12),
      ),
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: TextStyle(
          fontSize: isSmall ? 11 : 12,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF64748B),
        ),
        weekendStyle: TextStyle(
          fontSize: isSmall ? 11 : 12,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF94A3B8),
        ),
      ),
      // Add event markers
      eventLoader: _getEventsForDay,
      // Enable range selection if needed
      rangeSelectionMode: RangeSelectionMode.toggledOff,
      // Better performance for large date ranges
      availableCalendarFormats: const {
        CalendarFormat.month: 'Month',
        CalendarFormat.week: 'Week',
        CalendarFormat.twoWeeks: '2 Weeks',
      },
    );
  }

  Widget _buildEventsList(bool isSmall) {
    final events = _getEventsForDay(_selectedDay ?? DateTime.now());

    if (events.isEmpty) {
      return Container(
        padding: EdgeInsets.all(isSmall ? 24 : 32),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
        ),
        child: Column(
          children: [
            Container(
              width: isSmall ? 60 : 70,
              height: isSmall ? 60 : 70,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.event_available_rounded,
                color: primaryColor.withOpacity(0.6),
                size: isSmall ? 28 : 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No events scheduled',
              style: TextStyle(
                fontSize: isSmall ? 14 : 15,
                color: const Color(0xFF1E293B),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Enjoy your free time!',
              style: TextStyle(
                fontSize: isSmall ? 12 : 13,
                color: const Color(0xFF64748B),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Column(
      children: events.asMap().entries.map((entry) {
        final index = entry.key;
        final event = entry.value;
        final isLast = index == events.length - 1;

        return Column(
          children: [
            Container(
              padding: EdgeInsets.all(isSmall ? 16 : 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Time Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: event['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: event['color'].withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          event['icon'],
                          color: event['color'],
                          size: isSmall ? 16 : 18,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatTime(event['time']),
                          style: TextStyle(
                            fontSize: isSmall ? 10 : 11,
                            fontWeight: FontWeight.w600,
                            color: event['color'],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Event Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event['title'],
                          style: TextStyle(
                            fontSize: isSmall ? 15 : 16,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1E293B),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: isSmall ? 12 : 14,
                              color: const Color(0xFF64748B),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                event['time'],
                                style: TextStyle(
                                  fontSize: isSmall ? 12 : 13,
                                  color: const Color(0xFF64748B),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Status Indicator
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _isEventUpcoming(event['time'])
                          ? const Color(0xFF10B981)
                          : const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
            if (!isLast) SizedBox(height: isSmall ? 12 : 16),
          ],
        );
      }).toList(),
    );
  }

  String _formatTime(String time) {
    // Extract the start time (first part before any dash)
    final startTime = time.split(' - ')[0];

    // Convert to 12-hour format if needed
    if (startTime.contains('AM') || startTime.contains('PM')) {
      return startTime.replaceAll(' AM', '').replaceAll(' PM', '');
    }

    // If it's in 24-hour format, convert to 12-hour
    try {
      final timeParts = startTime.split(':');
      final hour = int.parse(timeParts[0]);
      final minute = timeParts[1];

      if (hour == 0) {
        return '12:$minute';
      } else if (hour <= 12) {
        return '$hour:$minute';
      } else {
        return '${hour - 12}:$minute';
      }
    } catch (e) {
      return startTime;
    }
  }

  bool _isEventUpcoming(String time) {
    final now = DateTime.now();
    final currentTime = '${now.hour}:${now.minute.toString().padLeft(2, '0')}';

    try {
      final eventStartTime = time.split(' - ')[0];

      // Simple comparison (you might want to implement more robust time parsing)
      return eventStartTime.compareTo(currentTime) > 0;
    } catch (e) {
      return true; // Default to upcoming if parsing fails
    }
  }

  Widget _buildCalendarEvent(
    String title,
    String time,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 12 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: isSmall ? 16 : 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return 'January';
      case 2:
        return 'February';
      case 3:
        return 'March';
      case 4:
        return 'April';
      case 5:
        return 'May';
      case 6:
        return 'June';
      case 7:
        return 'July';
      case 8:
        return 'August';
      case 9:
        return 'September';
      case 10:
        return 'October';
      case 11:
        return 'November';
      case 12:
        return 'December';
      default:
        return '';
    }
  }

  String _getFormattedDate(DateTime date) {
    return '${_getMonthName(date.month)} ${date.day}, ${date.year}';
  }

  void _showAIAssistant(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: size.height * 0.8,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 32,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(isSmall ? 20 : 24),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.smart_toy_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Assistant',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isSmall ? 18 : 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'How can I help you today?',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: isSmall ? 13 : 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // AI Content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  child: Column(
                    children: [
                      // Quick Questions
                      Text(
                        'Quick Questions',
                        style: TextStyle(
                          fontSize: isSmall ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _buildAIQuestion(
                            'Help with homework',
                            Icons.assignment_rounded,
                          ),
                          _buildAIQuestion(
                            'Explain a concept',
                            Icons.menu_book_rounded,
                          ),
                          _buildAIQuestion(
                            'Study tips',
                            Icons.lightbulb_rounded,
                          ),
                          _buildAIQuestion(
                            'Schedule help',
                            Icons.schedule_rounded,
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Chat Area
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(isSmall ? 16 : 20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Start a conversation with AI',
                                style: TextStyle(
                                  fontSize: isSmall ? 14 : 15,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Icon(
                                Icons.smart_toy_rounded,
                                color: primaryColor,
                                size: 48,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Ask me anything about your studies!',
                                style: TextStyle(
                                  fontSize: isSmall ? 13 : 14,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAIQuestion(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryColor.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: primaryColor, size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyNotifications(bool isSmall) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isSmall ? 40 : 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isSmall ? 80 : 100,
              height: isSmall ? 80 : 100,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.notifications_off_rounded,
                color: const Color(0xFF94A3B8),
                size: isSmall ? 40 : 50,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No Notifications',
              style: TextStyle(
                fontSize: isSmall ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You\'re all caught up!',
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                color: const Color(0xFF64748B),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
    Map<String, dynamic> notification,
    bool isSmall,
    bool isLast,
  ) {
    return Container(
      margin: EdgeInsets.only(
        left: isSmall ? 16 : 20,
        right: isSmall ? 16 : 20,
        top: isSmall ? 12 : 16,
        bottom: isLast ? (isSmall ? 12 : 16) : 0,
      ),
      padding: EdgeInsets.all(isSmall ? 14 : 16),
      decoration: BoxDecoration(
        color: notification['isRead']
            ? const Color(0xFFF8FAFC)
            : primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: notification['isRead']
              ? const Color(0xFFE2E8F0)
              : primaryColor.withOpacity(0.2),
          width: notification['isRead'] ? 1 : 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              notification['icon'],
              color: notification['color'],
              size: isSmall ? 18 : 20,
            ),
          ),
          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification['title'],
                        style: TextStyle(
                          fontSize: isSmall ? 14 : 15,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (!notification['isRead'])
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notification['message'],
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: isSmall ? 12 : 14,
                      color: const Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      notification['time'],
                      style: TextStyle(
                        fontSize: isSmall ? 11 : 12,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                    const Spacer(),
                    if (notification['isRead'])
                      Text(
                        'Read',
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: const Color(0xFF10B981),
                          fontWeight: FontWeight.w600,
                        ),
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      endDrawer: _buildRightDrawer(isSmall),
      appBar: _buildNormalAppBar(isSmall),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(isSmall ? 16 : 20),
        child: Column(
          children: [
            _buildWelcomeSection(isSmall),
            SizedBox(height: isSmall ? 20 : 24),
            _buildQuickStats(isSmall),
            SizedBox(height: isSmall ? 20 : 24),
            _buildTodaysClasses(isSmall),
            SizedBox(height: isSmall ? 20 : 24),
            _buildQuickActionsGrid(isSmall),
            SizedBox(height: isSmall ? 20 : 24),
            _buildUpcomingSection(isSmall),
            SizedBox(height: isSmall ? 20 : 24),
            _buildAnnouncementsSection(isSmall),
            const SizedBox(height: 40),
          ],
        ),
      ),
      // AI Floating Action Button
      floatingActionButton: Container(
        margin: EdgeInsets.only(bottom: isSmall ? 16 : 20),
        child: FloatingActionButton(
          onPressed: () => _showAIAssistant(context),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.smart_toy_rounded, size: 28),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // APPBAR – Updated notification icon to show popup
  PreferredSizeWidget _buildNormalAppBar(bool isSmall) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          // Profile avatar
          Container(
            width: isSmall ? 44 : 50,
            height: isSmall ? 44 : 50,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Text(
                "ES",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Welcome back,",
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Emma Smith!",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // Notification icon - Updated with onTap
        GestureDetector(
          onTap: () => _showNotificationsPopup(context),
          child: Container(
            width: isSmall ? 44 : 48,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.notifications_outlined,
                    color: primaryColor,
                    size: 22,
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Menu icon
        Builder(
          builder: (context) => InkWell(
            onTap: () => Scaffold.of(context).openEndDrawer(),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: isSmall ? 44 : 48,
              height: isSmall ? 44 : 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(Icons.menu_rounded, color: primaryColor, size: 26),
            ),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  // WELCOME SECTION - Updated date to be clickable
  Widget _buildWelcomeSection(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 24),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ready to learn?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: isSmall ? 6 : 8),
                Text(
                  'You have 3 classes today. Stay focused and keep learning!',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: isSmall ? 13 : 14,
                  ),
                ),
                SizedBox(height: isSmall ? 12 : 16),
                // Updated date to be clickable
                GestureDetector(
                  onTap: () => _showCalendarPopup(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(
                          Icons.calendar_today,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Nov 14, 2024',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: isSmall ? 60 : 70,
            height: isSmall ? 60 : 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white30, width: 2),
            ),
            child: Icon(
              Icons.school_rounded,
              color: Colors.white,
              size: isSmall ? 28 : 32,
            ),
          ),
        ],
      ),
    );
  }

  // RIGHT SIDE DRAWER
  Widget _buildRightDrawer(bool isSmall) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          bottomLeft: Radius.circular(32),
        ),
      ),
      child: Container(
        color: primaryColor,
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white30, width: 3),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: const Center(
                        child: Text(
                          "ES",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Emma Smith",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Class 10-A | Roll: 05",
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    bottomLeft: Radius.circular(32),
                  ),
                ),
                child: ListView(
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  children: [
                    _buildDrawerItem(
                      icon: Icons.dashboard_rounded,
                      title: "Dashboard",
                      isSelected: true,
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.assignment_rounded,
                      title: "Assignments",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.schedule_rounded,
                      title: "Schedule",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.grade_rounded,
                      title: "Grades",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.menu_book_rounded,
                      title: "Study Materials",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.quiz_rounded,
                      title: "Exams",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.analytics_rounded,
                      title: "Progress",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.library_books_rounded,
                      title: "Library",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.people_rounded,
                      title: "Teachers",
                      isSmall: isSmall,
                    ),

                    const SizedBox(height: 20),
                    const Divider(color: Color(0xFFE2E8F0)),
                    const SizedBox(height: 10),

                    _buildDrawerItem(
                      icon: Icons.settings_rounded,
                      title: "Settings",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.help_rounded,
                      title: "Help & Support",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.logout_rounded,
                      title: "Logout",
                      isSmall: isSmall,
                      textColor: const Color(0xFFEF4444),
                      iconColor: const Color(0xFFEF4444),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // DRAWER ITEM
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    bool isSelected = false,
    required bool isSmall,
    Color? textColor,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? primaryColor.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isSelected ? Border.all(color: primaryColor, width: 1.5) : null,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : (iconColor ?? const Color(0xFF64748B)).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            color: isSelected
                ? Colors.white
                : (iconColor ?? const Color(0xFF64748B)),
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: isSmall ? 15 : 16,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            color: isSelected
                ? primaryColor
                : (textColor ?? const Color(0xFF1E293B)),
          ),
        ),
        onTap: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildQuickStats(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quick Stats',
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'This Week',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  'Attendance',
                  '92%',
                  Icons.verified_user_rounded,
                  const Color(0xFF10B981),
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildStatItem(
                  'Assignments',
                  '4/6',
                  Icons.assignment_rounded,
                  const Color(0xFFF59E0B),
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildStatItem(
                  'Exams',
                  '2',
                  Icons.quiz_rounded,
                  const Color(0xFFEF4444),
                  isSmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(isSmall ? 12 : 14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: color, size: isSmall ? 20 : 24),
        ),
        SizedBox(height: isSmall ? 8 : 12),
        Text(
          value,
          style: TextStyle(
            fontSize: isSmall ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 4 : 6),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 12 : 13,
            color: const Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTodaysClasses(bool isSmall) {
    final classes = [
      {
        'time': '08:00 - 09:00',
        'subject': 'Mathematics',
        'room': 'Room 301',
        'teacher': 'Dr. Smith',
        'type': 'lecture',
      },
      {
        'time': '09:15 - 10:15',
        'subject': 'Physics',
        'room': 'Lab 2',
        'teacher': 'Prof. Johnson',
        'type': 'lab',
      },
      {
        'time': '10:30 - 11:30',
        'subject': 'Chemistry',
        'room': 'Lab 1',
        'teacher': 'Dr. Williams',
        'type': 'lab',
      },
    ];
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Today's Classes",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${classes.length} Classes',
                  style: TextStyle(
                    color: const Color(0xFF10B981),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          ...classes.map(
            (c) => Column(
              children: [
                _buildClassItem(c, isSmall),
                if (c != classes.last) SizedBox(height: isSmall ? 12 : 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassItem(Map<String, String> c, bool isSmall) {
    final isLab = c['type'] == 'lab';
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: isSmall ? 70 : 80,
            padding: EdgeInsets.symmetric(vertical: isSmall ? 8 : 10),
            decoration: BoxDecoration(
              color: isLab ? const Color(0xFF10B981) : primaryColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: (isLab ? const Color(0xFF10B981) : primaryColor)
                      .withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  c['time']!.split(' - ')[0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  c['time']!.split(' - ')[1],
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: isSmall ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c['subject']!,
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: isSmall ? 4 : 6),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: isSmall ? 14 : 16,
                      color: const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      c['teacher']!,
                      style: TextStyle(
                        fontSize: isSmall ? 12 : 13,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isSmall ? 4 : 6),
                Row(
                  children: [
                    Icon(
                      Icons.room_outlined,
                      size: isSmall ? 14 : 16,
                      color: const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      c['room']!,
                      style: TextStyle(
                        fontSize: isSmall ? 12 : 13,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isLab
                            ? const Color(0xFF10B981).withOpacity(0.1)
                            : primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isLab ? 'Lab' : 'Lecture',
                        style: TextStyle(
                          color: isLab ? const Color(0xFF10B981) : primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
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

  Widget _buildQuickActionsGrid(bool isSmall) {
    final actions = [
      {
        'icon': Icons.assignment_rounded,
        'label': 'Assignments',
        'color': const Color(0xFFF59E0B),
      },
      {
        'icon': Icons.menu_book_rounded,
        'label': 'Study Materials',
        'color': const Color(0xFF8B5CF6),
      },
      {
        'icon': Icons.calendar_month_rounded,
        'label': 'Schedule',
        'color': const Color(0xFF06B6D4),
      },
      {
        'icon': Icons.quiz_rounded,
        'label': 'Exams',
        'color': const Color(0xFFEF4444),
      },
      {
        'icon': Icons.analytics_rounded,
        'label': 'Progress',
        'color': const Color(0xFF10B981),
      },
      {
        'icon': Icons.library_books_rounded,
        'label': 'Library',
        'color': primaryColor,
      },
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 16 : 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: isSmall ? 12 : 16,
            mainAxisSpacing: isSmall ? 12 : 16,
            childAspectRatio: 0.9,
          ),
          itemCount: actions.length,
          itemBuilder: (context, i) {
            final a = actions[i];
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(isSmall ? 14 : 16),
                      decoration: BoxDecoration(
                        color: (a['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: (a['color'] as Color).withOpacity(0.2),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        a['icon'] as IconData,
                        color: a['color'] as Color,
                        size: isSmall ? 24 : 28,
                      ),
                    ),
                    SizedBox(height: isSmall ? 8 : 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        a['label'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1E293B),
                        ),
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildUpcomingSection(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upcoming',
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 16 : 20),
        Row(
          children: [
            Expanded(
              child: _buildUpcomingCard(
                title: 'Mathematics Exam',
                subtitle: 'Final Exam',
                date: 'Nov 15, 9:00 AM',
                icon: Icons.quiz_rounded,
                color: const Color(0xFFEF4444),
                isSmall: isSmall,
              ),
            ),
            SizedBox(width: isSmall ? 12 : 16),
            Expanded(
              child: _buildUpcomingCard(
                title: 'Science Project',
                subtitle: 'Submission',
                date: 'Nov 18, 11:59 PM',
                icon: Icons.assignment_rounded,
                color: primaryColor,
                isSmall: isSmall,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUpcomingCard({
    required String title,
    required String subtitle,
    required String date,
    required IconData icon,
    required Color color,
    required bool isSmall,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: isSmall ? 12 : 13,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: isSmall ? 14 : 15,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: isSmall ? 8 : 12),
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: isSmall ? 14 : 16,
                color: const Color(0xFF64748B),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  date,
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementsSection(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.announcement_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Announcements',
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          _buildAnnouncementItem(
            'School will remain closed tomorrow due to weather advisory. Stay safe!',
            '2 hours ago',
            Icons.warning_rounded,
            const Color(0xFFF59E0B),
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildAnnouncementItem(
            'Science fair project submissions extended till next Friday.',
            '5 hours ago',
            Icons.info_rounded,
            primaryColor,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildAnnouncementItem(
            'Library will have extended hours during exam week.',
            '1 day ago',
            Icons.library_books_rounded,
            const Color(0xFF10B981),
            isSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementItem(
    String text,
    String time,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 12 : 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
