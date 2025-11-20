import 'package:flutter/material.dart';

class ParentAttendanceScreen extends StatefulWidget {
  const ParentAttendanceScreen({super.key});

  @override
  State<ParentAttendanceScreen> createState() => _ParentAttendanceScreenState();
}

class _ParentAttendanceScreenState extends State<ParentAttendanceScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color secondaryColor = const Color(0xFF667EEA);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);
  final Color surfaceColor = Colors.white;

  String _selectedStudent = 'Emma Johnson';
  final List<String> _students = ['Emma Johnson', 'Noah Johnson'];
  String _selectedMonth = 'February 2024';
  final List<String> _months = [
    'January 2024',
    'February 2024',
    'March 2024',
    'April 2024',
  ];

  // Sample attendance data
  final Map<String, Map<String, String>> _attendanceData = {
    'January 2024': {
      'present': '18',
      'absent': '2',
      'late': '1',
      'percentage': '85%',
    },
    'February 2024': {
      'present': '16',
      'absent': '1',
      'late': '0',
      'percentage': '94%',
    },
    'March 2024': {
      'present': '20',
      'absent': '0',
      'late': '0',
      'percentage': '100%',
    },
    'April 2024': {
      'present': '15',
      'absent': '2',
      'late': '1',
      'percentage': '83%',
    },
  };

  // Sample daily attendance for current month
  final List<Map<String, dynamic>> _dailyAttendance = [
    {'date': '1', 'day': 'Mon', 'status': 'present', 'subject': 'All'},
    {'date': '2', 'day': 'Tue', 'status': 'present', 'subject': 'All'},
    {'date': '3', 'day': 'Wed', 'status': 'present', 'subject': 'All'},
    {'date': '4', 'day': 'Thu', 'status': 'absent', 'subject': 'All'},
    {'date': '5', 'day': 'Fri', 'status': 'present', 'subject': 'All'},
    {'date': '6', 'day': 'Sat', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '7', 'day': 'Sun', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '8', 'day': 'Mon', 'status': 'present', 'subject': 'All'},
    {'date': '9', 'day': 'Tue', 'status': 'late', 'subject': 'All'},
    {'date': '10', 'day': 'Wed', 'status': 'present', 'subject': 'All'},
    {'date': '11', 'day': 'Thu', 'status': 'present', 'subject': 'All'},
    {'date': '12', 'day': 'Fri', 'status': 'present', 'subject': 'All'},
    {'date': '13', 'day': 'Sat', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '14', 'day': 'Sun', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '15', 'day': 'Mon', 'status': 'present', 'subject': 'All'},
    {'date': '16', 'day': 'Tue', 'status': 'present', 'subject': 'All'},
    {'date': '17', 'day': 'Wed', 'status': 'present', 'subject': 'All'},
    {'date': '18', 'day': 'Thu', 'status': 'present', 'subject': 'All'},
    {'date': '19', 'day': 'Fri', 'status': 'present', 'subject': 'All'},
    {'date': '20', 'day': 'Sat', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '21', 'day': 'Sun', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '22', 'day': 'Mon', 'status': 'present', 'subject': 'All'},
    {'date': '23', 'day': 'Tue', 'status': 'present', 'subject': 'All'},
    {'date': '24', 'day': 'Wed', 'status': 'present', 'subject': 'All'},
    {'date': '25', 'day': 'Thu', 'status': 'present', 'subject': 'All'},
    {'date': '26', 'day': 'Fri', 'status': 'present', 'subject': 'All'},
    {'date': '27', 'day': 'Sat', 'status': 'holiday', 'subject': 'Weekend'},
    {'date': '28', 'day': 'Sun', 'status': 'holiday', 'subject': 'Weekend'},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // App Bar
            SliverAppBar(
              backgroundColor: surfaceColor,
              elevation: 0,
              title: _buildAppBar(isSmall, isTablet),
              pinned: true,
              surfaceTintColor: surfaceColor,
              shadowColor: Colors.black.withOpacity(0.1),
            ),

            // Main Content
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: EdgeInsets.all(
                    isSmall
                        ? 16
                        : isTablet
                        ? 24
                        : 20,
                  ),
                  child: Column(
                    children: [
                      // Month Selector
                      _buildMonthSelector(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Attendance Overview
                      _buildAttendanceOverview(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Calendar View
                      _buildCalendarView(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Attendance Summary
                      _buildAttendanceSummary(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Detailed Records
                      _buildDetailedRecords(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isSmall, bool isTablet) {
    return Row(
      children: [
        // Back Button
        Container(
          width: isSmall ? 40 : 44,
          height: isSmall ? 40 : 44,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: textPrimary,
              size: isSmall ? 20 : 22,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
            padding: EdgeInsets.zero,
          ),
        ),
        SizedBox(width: isSmall ? 12 : 16),

        // Title
        Text(
          'Attendance',
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: textPrimary,
          ),
        ),
        const Spacer(),

        // Student Selector
        GestureDetector(
          onTap: _showStudentSelector,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isSmall ? 12 : 16,
              vertical: isSmall ? 8 : 10,
            ),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                Container(
                  width: isSmall ? 24 : 28,
                  height: isSmall ? 24 : 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=100&h=100&fit=crop&crop=face',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: isSmall ? 8 : 12),
                Text(
                  _selectedStudent.split(' ')[0],
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.arrow_drop_down_rounded,
                  color: textSecondary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMonthSelector(bool isSmall, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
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
      child: Row(
        children: [
          Icon(
            Icons.calendar_month_rounded,
            color: primaryColor,
            size: isSmall ? 20 : 22,
          ),
          SizedBox(width: isSmall ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Month',
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4),
                GestureDetector(
                  onTap: _showMonthSelector,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmall ? 12 : 16,
                      vertical: isSmall ? 10 : 12,
                    ),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Row(
                      children: [
                        Text(
                          _selectedMonth,
                          style: TextStyle(
                            fontSize: isSmall ? 15 : 16,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_drop_down_rounded,
                          color: textSecondary,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceOverview(bool isSmall, bool isTablet) {
    final currentData = _attendanceData[_selectedMonth]!;

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Attendance Overview',
            style: TextStyle(
              fontSize: isSmall ? 16 : 18,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          SizedBox(height: isSmall ? 16 : 20),
          Row(
            children: [
              Expanded(
                child: _buildOverviewStat(
                  'Present',
                  currentData['present']!,
                  Icons.check_circle_rounded,
                  const Color(0xFF10B981),
                  isSmall,
                  isTablet,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildOverviewStat(
                  'Absent',
                  currentData['absent']!,
                  Icons.cancel_rounded,
                  const Color(0xFFEF4444),
                  isSmall,
                  isTablet,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildOverviewStat(
                  'Late',
                  currentData['late']!,
                  Icons.schedule_rounded,
                  const Color(0xFFF59E0B),
                  isSmall,
                  isTablet,
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          Container(
            padding: EdgeInsets.all(isSmall ? 16 : 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryColor.withOpacity(0.1),
                  secondaryColor.withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.insights_rounded,
                    color: Colors.white,
                    size: isSmall ? 20 : 22,
                  ),
                ),
                SizedBox(width: isSmall ? 12 : 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Overall Attendance',
                        style: TextStyle(
                          fontSize: isSmall ? 14 : 15,
                          color: textSecondary,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        currentData['percentage']!,
                        style: TextStyle(
                          fontSize: isSmall ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getPercentageColor(currentData['percentage']!),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getPercentageStatus(currentData['percentage']!),
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewStat(
    String title,
    String value,
    IconData icon,
    Color color,
    bool isSmall,
    bool isTablet,
  ) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 12 : 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: isSmall ? 20 : 24),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmall ? 18 : 20,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: isSmall ? 12 : 13,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarView(bool isSmall, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Fixed header with proper constraints
          Row(
            children: [
              Expanded(
                child: Text(
                  'Monthly Calendar',
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 18,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
              ),
              // Legend with Wrap to prevent overflow
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    alignment: WrapAlignment.end,
                    children: [
                      _buildLegendItem('Present', const Color(0xFF10B981)),
                      _buildLegendItem('Absent', const Color(0xFFEF4444)),
                      _buildLegendItem('Late', const Color(0xFFF59E0B)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 7,
            crossAxisSpacing: 4,
            mainAxisSpacing: 8,
            childAspectRatio: 1.0,
            children: _dailyAttendance
                .map((day) => _buildCalendarDay(day, isSmall, isTablet))
                .toList(),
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
          style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
        ),
      ],
    );
  }

  Widget _buildCalendarDay(
    Map<String, dynamic> day,
    bool isSmall,
    bool isTablet,
  ) {
    Color dayColor;
    IconData? icon;

    switch (day['status']) {
      case 'present':
        dayColor = const Color(0xFF10B981);
        icon = Icons.check_rounded;
        break;
      case 'absent':
        dayColor = const Color(0xFFEF4444);
        icon = Icons.close_rounded;
        break;
      case 'late':
        dayColor = const Color(0xFFF59E0B);
        icon = Icons.schedule_rounded;
        break;
      case 'holiday':
        dayColor = const Color(0xFF9CA3AF);
        icon = Icons.celebration_rounded;
        break;
      default:
        dayColor = backgroundColor;
    }

    return Container(
      decoration: BoxDecoration(
        color: day['status'] == 'holiday' ? dayColor.withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(8),
        border: day['status'] != 'holiday'
            ? Border.all(color: dayColor.withOpacity(0.3))
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day['date'],
            style: TextStyle(
              fontSize: isSmall ? 12 : 13,
              fontWeight: FontWeight.w600,
              color: day['status'] == 'holiday' ? dayColor : textPrimary,
            ),
          ),
          SizedBox(height: 2),
          Text(
            day['day'],
            style: TextStyle(fontSize: isSmall ? 10 : 11, color: textSecondary),
          ),
          if (icon != null) ...[
            SizedBox(height: 2),
            Icon(icon, color: dayColor, size: isSmall ? 12 : 14),
          ],
        ],
      ),
    );
  }

  Widget _buildAttendanceSummary(bool isSmall, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Attendance Summary',
            style: TextStyle(
              fontSize: isSmall ? 16 : 18,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          SizedBox(height: isSmall ? 16 : 20),
          // Fixed the column overflow by using proper constraints
          SizedBox(
            height: isSmall ? 100 : 120,
            child: Row(
              children: [
                _buildSummaryItem(
                  'Working Days',
                  '21',
                  Icons.work_rounded,
                  isSmall,
                  isTablet,
                ),
                _buildSummaryItem(
                  'Present Days',
                  '18',
                  Icons.check_circle_rounded,
                  isSmall,
                  isTablet,
                ),
                _buildSummaryItem(
                  'Absent Days',
                  '2',
                  Icons.cancel_rounded,
                  isSmall,
                  isTablet,
                ),
                _buildSummaryItem(
                  'Holidays',
                  '8',
                  Icons.celebration_rounded,
                  isSmall,
                  isTablet,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    String title,
    String value,
    IconData icon,
    bool isSmall,
    bool isTablet,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: primaryColor, size: isSmall ? 18 : 20),
            ),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: isSmall ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isSmall ? 10 : 11,
                color: textSecondary,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedRecords(bool isSmall, bool isTablet) {
    final recentRecords = _dailyAttendance.take(7).toList();

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Recent Records',
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  // View all records
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          ...recentRecords
              .map(
                (record) => Padding(
                  padding: EdgeInsets.only(bottom: isSmall ? 12 : 16),
                  child: _buildRecordItem(record, isSmall, isTablet),
                ),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildRecordItem(
    Map<String, dynamic> record,
    bool isSmall,
    bool isTablet,
  ) {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (record['status']) {
      case 'present':
        statusColor = const Color(0xFF10B981);
        statusText = 'Present';
        statusIcon = Icons.check_circle_rounded;
        break;
      case 'absent':
        statusColor = const Color(0xFFEF4444);
        statusText = 'Absent';
        statusIcon = Icons.cancel_rounded;
        break;
      case 'late':
        statusColor = const Color(0xFFF59E0B);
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
      padding: EdgeInsets.all(isSmall ? 12 : 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: isSmall ? 40 : 44,
            height: isSmall ? 40 : 44,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              statusIcon,
              color: statusColor,
              size: isSmall ? 20 : 22,
            ),
          ),
          SizedBox(width: isSmall ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record['day']}, ${_selectedMonth.split(' ')[0]} ${record['date']}',
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  record['subject'],
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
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
    if (value >= 90) return const Color(0xFF10B981);
    if (value >= 75) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  String _getPercentageStatus(String percentage) {
    final value = int.parse(percentage.replaceAll('%', ''));
    if (value >= 90) return 'Excellent';
    if (value >= 75) return 'Good';
    return 'Needs Improvement';
  }

  void _showStudentSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Select Student',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              ..._students
                  .map(
                    (student) => ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: [primaryColor, secondaryColor],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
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
                          ? Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [primaryColor, secondaryColor],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedStudent = student;
                        });
                        Navigator.pop(context);
                      },
                    ),
                  )
                  .toList(),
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
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Select Month',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              ..._months
                  .map(
                    (month) => ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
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
                          ? Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [primaryColor, secondaryColor],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedMonth = month;
                        });
                        Navigator.pop(context);
                      },
                    ),
                  )
                  .toList(),
            ],
          ),
        );
      },
    );
  }
}
