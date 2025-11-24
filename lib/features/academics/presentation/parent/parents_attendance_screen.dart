import 'package:flutter/material.dart';

class ParentAttendanceScreen extends StatefulWidget {
  const ParentAttendanceScreen({super.key});

  @override
  State<ParentAttendanceScreen> createState() => _ParentAttendanceScreenState();
}

class _ParentAttendanceScreenState extends State<ParentAttendanceScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color secondaryColor = const Color(0xFF6366F1);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successColor = const Color(0xFF10B981);
  final Color warningColor = const Color(0xFFF59E0B);
  final Color errorColor = const Color(0xFFEF4444);
  final Color infoColor = const Color(0xFF8B5CF6);

  String _selectedStudent = 'Emma Johnson';
  final List<String> _students = ['Emma Johnson', 'Noah Johnson'];
  String _selectedMonth = 'February 2024';
  final List<String> _months = [
    'January 2024',
    'February 2024',
    'March 2024',
    'April 2024',
  ];

  // Enhanced attendance data
  final Map<String, Map<String, dynamic>> _attendanceData = {
    'January 2024': {
      'present': '18',
      'absent': '2',
      'late': '1',
      'percentage': '85%',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
    },
    'February 2024': {
      'present': '16',
      'absent': '1',
      'late': '0',
      'percentage': '94%',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
    },
    'March 2024': {
      'present': '20',
      'absent': '0',
      'late': '0',
      'percentage': '100%',
      'trend': Icons.trending_flat_rounded,
      'trendColor': Color(0xFFF59E0B),
    },
    'April 2024': {
      'present': '15',
      'absent': '2',
      'late': '1',
      'percentage': '83%',
      'trend': Icons.trending_down_rounded,
      'trendColor': Color(0xFFEF4444),
    },
  };

  // Enhanced daily attendance data
  final List<Map<String, dynamic>> _dailyAttendance = [
    {
      'date': '1',
      'day': 'Mon',
      'status': 'present',
      'subject': 'All Classes',
      'time': '08:00 AM - 02:30 PM',
    },
    {
      'date': '2',
      'day': 'Tue',
      'status': 'present',
      'subject': 'All Classes',
      'time': '08:00 AM - 02:30 PM',
    },
    {
      'date': '3',
      'day': 'Wed',
      'status': 'present',
      'subject': 'All Classes',
      'time': '08:00 AM - 02:30 PM',
    },
    {
      'date': '4',
      'day': 'Thu',
      'status': 'absent',
      'subject': 'All Classes',
      'time': 'Sick Leave',
    },
    {
      'date': '5',
      'day': 'Fri',
      'status': 'present',
      'subject': 'All Classes',
      'time': '08:00 AM - 02:30 PM',
    },
    {
      'date': '6',
      'day': 'Sat',
      'status': 'holiday',
      'subject': 'Weekend',
      'time': 'No Classes',
    },
    {
      'date': '7',
      'day': 'Sun',
      'status': 'holiday',
      'subject': 'Weekend',
      'time': 'No Classes',
    },
    {
      'date': '8',
      'day': 'Mon',
      'status': 'present',
      'subject': 'All Classes',
      'time': '08:00 AM - 02:30 PM',
    },
    {
      'date': '9',
      'day': 'Tue',
      'status': 'late',
      'subject': 'All Classes',
      'time': '08:15 AM - 02:30 PM',
    },
    {
      'date': '10',
      'day': 'Wed',
      'status': 'present',
      'subject': 'All Classes',
      'time': '08:00 AM - 02:30 PM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;
    final isLarge = size.width > 600;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isSmall, isMedium),

            // Main Content
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Student Profile Card
                  _buildStudentProfileCard(isSmall, isMedium),

                  // Quick Stats Overview
                  _buildQuickStats(isSmall, isMedium),

                  // Calendar View

                  // Recent Attendance Records
                  _buildRecentRecords(isSmall, isMedium),

                  // Bottom Padding
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER
  Widget _buildHeader(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back Button
          _iconButton(
            icon: Icons.arrow_back_rounded,
            isSmall: isSmall,
            onTap: () => Navigator.of(context).pop(),
          ),

          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Attendance",
                  style: TextStyle(
                    fontSize: isSmall ? 17 : 19,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  "Track your child's presence",
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Notification Icon
          _iconButton(
            icon: Icons.notifications_none_rounded,
            isSmall: isSmall,
            onTap: () => _showNotificationsPopup(context),
          ),

          const SizedBox(width: 10),

          // Student Selector
          _buildStudentSelector(isSmall),
        ],
      ),
    );
  }

  Widget _iconButton({
    required IconData icon,
    required bool isSmall,
    required VoidCallback onTap,
  }) {
    return Container(
      width: isSmall ? 44 : 48,
      height: isSmall ? 44 : 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: const Color(0xFF475569),
          size: isSmall ? 20 : 22,
        ),
        onPressed: onTap,
      ),
    );
  }

  Widget _buildStudentSelector(bool isSmall) {
    return GestureDetector(
      onTap: _showStudentSelector,
      child: Container(
        width: isSmall ? 44 : 48,
        height: isSmall ? 44 : 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          image: const DecorationImage(
            image: NetworkImage(
              'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=100&h=100&fit=crop&crop=face',
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  // STUDENT PROFILE CARD
  Widget _buildStudentProfileCard(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        20,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(isSmall ? 20 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryColor, secondaryColor],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Student Photo
              Container(
                width: isSmall ? 70 : 80,
                height: isSmall ? 70 : 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=150&h=150&fit=crop&crop=face',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: isSmall ? 16 : 20),

              // Student Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Emma Johnson',
                      style: TextStyle(
                        fontSize: isSmall ? 18 : 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Class 8A • Roll No: 015',
                      style: TextStyle(
                        fontSize: isSmall ? 13 : 14,
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: isSmall ? 12 : 16),
                    Row(
                      children: [
                        // Current Month Performance
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                _attendanceData[_selectedMonth]!['trend'],
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _attendanceData[_selectedMonth]!['percentage'],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        // Month Selector
                        GestureDetector(
                          onTap: _showMonthSelector,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  _selectedMonth.split(' ')[0],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_drop_down_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ],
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
        ),
      ),
    );
  }

  // QUICK STATS OVERVIEW
  Widget _buildQuickStats(bool isSmall, bool isMedium) {
    final currentData = _attendanceData[_selectedMonth]!;

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Text(
                  "Monthly Overview",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
                const Spacer(),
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
                    _selectedMonth,
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _buildStatCard(
                  'Present Days',
                  currentData['present']!,
                  Icons.verified_user_rounded,
                  successColor,
                  '+2 from last month',
                  isSmall,
                ),
                _buildStatCard(
                  'Absent Days',
                  currentData['absent']!,
                  Icons.cancel_rounded,
                  errorColor,
                  '1 medical leave',
                  isSmall,
                ),
                _buildStatCard(
                  'Late Arrivals',
                  currentData['late']!,
                  Icons.schedule_rounded,
                  warningColor,
                  'On time this month',
                  isSmall,
                ),
                _buildStatCard(
                  'Attendance Rate',
                  currentData['percentage']!,
                  Icons.trending_up_rounded,
                  primaryColor,
                  _getPercentageStatus(currentData['percentage']!),
                  isSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String subtitle,
    bool isSmall,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: isSmall ? 18 : 20),
                ),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 20,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: isSmall ? 14 : 15,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: isSmall ? 11 : 12,
                color: textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CALENDAR VIEW
  Widget _buildCalendarView(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with responsive layout
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 350) {
                    // Stacked layout for very small screens
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "February 2024 Calendar",
                          style: TextStyle(
                            fontSize: isSmall ? 18 : 20,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildLegend(isSmall),
                      ],
                    );
                  } else {
                    // Row layout for larger screens
                    return Row(
                      children: [
                        Expanded(
                          child: Text(
                            "February 2024 Calendar",
                            style: TextStyle(
                              fontSize: isSmall ? 18 : 20,
                              fontWeight: FontWeight.bold,
                              color: textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        _buildLegend(isSmall),
                      ],
                    );
                  }
                },
              ),
              const SizedBox(height: 20),

              // Calendar Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 7,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.6,
                children: _dailyAttendance
                    .map((day) => _buildCalendarDay(day, isSmall))
                    .toList(),
              ),

              const SizedBox(height: 20),

              // Quick Actions
              Row(
                children: [
                  Expanded(
                    child: _buildCalendarAction(
                      'View Full Calendar',
                      Icons.calendar_month_rounded,
                      primaryColor,
                      isSmall,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildCalendarAction(
                      'Mark Leave',
                      Icons.edit_calendar_rounded,
                      warningColor,
                      isSmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegend(bool isSmall) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        _buildLegendItem('Present', successColor),
        _buildLegendItem('Absent', errorColor),
        _buildLegendItem('Late', warningColor),
      ],
    );
  }

  Widget _buildCalendarAction(
    String text,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: isSmall ? 16 : 18),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                fontSize: isSmall ? 12 : 13,
                color: color,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarDay(Map<String, dynamic> day, bool isSmall) {
    Color dayColor;
    IconData? icon;

    switch (day['status']) {
      case 'present':
        dayColor = successColor;
        icon = Icons.check_rounded;
        break;
      case 'absent':
        dayColor = errorColor;
        icon = Icons.close_rounded;
        break;
      case 'late':
        dayColor = warningColor;
        icon = Icons.schedule_rounded;
        break;
      case 'holiday':
        dayColor = const Color(0xFF9CA3AF);
        icon = Icons.celebration_rounded;
        break;
      default:
        dayColor = backgroundColor;
    }

    return AspectRatio(
      aspectRatio: 1, // Makes perfect square cells, prevents overflow
      child: Container(
        decoration: BoxDecoration(
          color: day['status'] == 'holiday'
              ? dayColor.withOpacity(0.08)
              : surfaceColor,
          borderRadius: BorderRadius.circular(10),
          border: day['status'] != 'holiday'
              ? Border.all(color: dayColor.withOpacity(0.3))
              : null,
        ),
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              child: Text(
                day['date'],
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  fontWeight: FontWeight.bold,
                  color: day['status'] == 'holiday' ? dayColor : textPrimary,
                ),
              ),
            ),

            const SizedBox(height: 2),

            FittedBox(
              child: Text(
                day['day'],
                style: TextStyle(
                  fontSize: isSmall ? 10 : 11,
                  color: textSecondary,
                ),
              ),
            ),

            if (icon != null) ...[
              const SizedBox(height: 3),
              Icon(icon, size: isSmall ? 12 : 14, color: dayColor),
            ],
          ],
        ),
      ),
    );
  }

  // RECENT ATTENDANCE RECORDS
  Widget _buildRecentRecords(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Recent Attendance",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'View All',
                    style: TextStyle(
                      fontSize: isSmall ? 13 : 14,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              ..._dailyAttendance.take(5).map((record) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildRecordItem(record, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecordItem(Map<String, dynamic> record, bool isSmall) {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (record['status']) {
      case 'present':
        statusColor = successColor;
        statusText = 'Present';
        statusIcon = Icons.verified_user_rounded;
        break;
      case 'absent':
        statusColor = errorColor;
        statusText = 'Absent';
        statusIcon = Icons.cancel_rounded;
        break;
      case 'late':
        statusColor = warningColor;
        statusText = 'Late';
        statusIcon = Icons.schedule_rounded;
        break;
      case 'holiday':
        statusColor = const Color(0xFF9CA3AF);
        statusText = 'Holiday';
        statusIcon = Icons.celebration_rounded;
        break;
      default:
        statusColor = textSecondary;
        statusText = 'Unknown';
        statusIcon = Icons.help_rounded;
    }

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              statusIcon,
              color: statusColor,
              size: isSmall ? 20 : 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record['day']}, Feb ${record['date']}',
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  record['subject'] as String,
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  record['time'] as String,
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              statusText,
              style: TextStyle(
                fontSize: isSmall ? 12 : 13,
                color: statusColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getPercentageColor(String percentage) {
    final value = int.parse(percentage.replaceAll('%', ''));
    if (value >= 90) return successColor;
    if (value >= 75) return warningColor;
    return errorColor;
  }

  String _getPercentageStatus(String percentage) {
    final value = int.parse(percentage.replaceAll('%', ''));
    if (value >= 90) return 'Excellent';
    if (value >= 75) return 'Good';
    return 'Needs Improvement';
  }

  void _showNotificationsPopup(BuildContext context) {
    // Implement notification popup similar to dashboard
  }

  void _showStudentSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Select Student',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              ..._students.map((student) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: _selectedStudent == student
                        ? primaryColor.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: _selectedStudent == student
                        ? Border.all(color: primaryColor)
                        : null,
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=100&h=100&fit=crop&crop=face',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    title: Text(
                      student,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      'Class 8A • Roll No: 015',
                      style: TextStyle(color: textSecondary),
                    ),
                    trailing: _selectedStudent == student
                        ? Icon(Icons.check_circle_rounded, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedStudent = student;
                      });
                      Navigator.pop(context);
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showMonthSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Select Month',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              ..._months.map((month) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: _selectedMonth == month
                        ? primaryColor.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: _selectedMonth == month
                        ? Border.all(color: primaryColor)
                        : null,
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.calendar_month_rounded,
                        color: primaryColor,
                      ),
                    ),
                    title: Text(
                      month,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    trailing: _selectedMonth == month
                        ? Icon(Icons.check_circle_rounded, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedMonth = month;
                      });
                      Navigator.pop(context);
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
