import 'package:flutter/material.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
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

  DateTime _selectedDate = DateTime.now();
  String _selectedClass = 'All Classes';
  String _selectedView = 'daily'; // daily, weekly, monthly

  // Attendance statistics
  final Map<String, dynamic> _attendanceStats = {
    'totalStudents': 1247,
    'presentToday': 1152,
    'absentToday': 95,
    'attendancePercentage': 92.4,
    'lateArrivals': 23,
  };

  // Class-wise attendance data
  final List<Map<String, dynamic>> _classAttendance = [
    {
      'className': 'Class 12A',
      'totalStudents': 42,
      'present': 38,
      'absent': 4,
      'percentage': 90.5,
      'teacher': 'Mr. Rajesh Kumar',
    },
    {
      'className': 'Class 11B',
      'totalStudents': 45,
      'present': 42,
      'absent': 3,
      'percentage': 93.3,
      'teacher': 'Ms. Priya Sharma',
    },
    {
      'className': 'Class 10C',
      'totalStudents': 48,
      'present': 45,
      'absent': 3,
      'percentage': 93.8,
      'teacher': 'Mr. Amit Patel',
    },
    {
      'className': 'Class 9A',
      'totalStudents': 50,
      'present': 47,
      'absent': 3,
      'percentage': 94.0,
      'teacher': 'Mrs. Sunita Reddy',
    },
    {
      'className': 'Class 8B',
      'totalStudents': 46,
      'present': 43,
      'absent': 3,
      'percentage': 93.5,
      'teacher': 'Mr. Vikram Singh',
    },
  ];

  // Recent attendance records
  final List<Map<String, dynamic>> _recentRecords = [
    {
      'studentName': 'Aarav Sharma',
      'class': '12A',
      'status': 'present',
      'time': '08:15 AM',
      'subject': 'Mathematics',
      'teacher': 'Rajesh Kumar',
    },
    {
      'studentName': 'Priya Patel',
      'class': '11B',
      'status': 'absent',
      'time': '-',
      'subject': 'English',
      'teacher': 'Priya Sharma',
    },
    {
      'studentName': 'Rohan Mehta',
      'class': '10C',
      'status': 'late',
      'time': '09:30 AM',
      'subject': 'Science',
      'teacher': 'Amit Patel',
    },
    {
      'studentName': 'Sneha Reddy',
      'class': '9A',
      'status': 'present',
      'time': '08:05 AM',
      'subject': 'Social Studies',
      'teacher': 'Sunita Reddy',
    },
    {
      'studentName': 'Karan Singh',
      'class': '8B',
      'status': 'present',
      'time': '08:10 AM',
      'subject': 'Computer Science',
      'teacher': 'Vikram Singh',
    },
  ];

  // Monthly trend data
  final Map<String, double> _monthlyTrend = {
    'Jan': 89.2,
    'Feb': 91.5,
    'Mar': 92.8,
    'Apr': 93.1,
    'May': 92.4,
    'Jun': 91.8,
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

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
                  // Overview Cards
                  _buildOverviewCards(isSmall, isMedium),

                  // Date and Filter Section
                  _buildDateFilterSection(isSmall, isMedium),

                  // Class-wise Attendance
                  _buildClassAttendance(isSmall, isMedium),

                  // Recent Records
                  _buildRecentRecords(isSmall, isMedium),

                  // Monthly Trend
                  _buildMonthlyTrend(isSmall, isMedium),

                  // Bottom Padding
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: _markAttendance,
        backgroundColor: primaryColor,
        child: const Icon(
          Icons.assignment_turned_in_rounded,
          color: Colors.white,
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
                  "Attendance Management",
                  style: TextStyle(
                    fontSize: isSmall ? 17 : 19,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Track and manage student attendance",
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Export Icon
          _iconButton(
            icon: Icons.download_rounded,
            isSmall: isSmall,
            onTap: _exportAttendance,
          ),

          const SizedBox(width: 10),

          // More Options
          _iconButton(
            icon: Icons.more_vert_rounded,
            isSmall: isSmall,
            onTap: _showMoreOptions,
          ),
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

  // OVERVIEW CARDS
  Widget _buildOverviewCards(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        20,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            // Main Stats Card
            Container(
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
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatItem(
                        'Total Students',
                        _attendanceStats['totalStudents'].toString(),
                        Icons.people_alt_rounded,
                      ),
                      _buildStatItem(
                        'Present Today',
                        _attendanceStats['presentToday'].toString(),
                        Icons.check_circle_rounded,
                      ),
                      _buildStatItem(
                        'Absent Today',
                        _attendanceStats['absentToday'].toString(),
                        Icons.cancel_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overall Attendance',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isSmall ? 14 : 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_attendanceStats['attendancePercentage']}%',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isSmall ? 24 : 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_attendanceStats['lateArrivals']} late arrivals today',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: isSmall ? 12 : 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Text(
                                  '${_attendanceStats['attendancePercentage']}%',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.9)),
        ),
      ],
    );
  }

  // DATE AND FILTER SECTION
  Widget _buildDateFilterSection(bool isSmall, bool isMedium) {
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
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // View Toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _buildViewToggle('Daily', 'daily', isSmall),
                    _buildViewToggle('Weekly', 'weekly', isSmall),
                    _buildViewToggle('Monthly', 'monthly', isSmall),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Date and Class Filters
              Row(
                children: [
                  Expanded(child: _buildDateSelector(isSmall)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildClassSelector(isSmall)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildViewToggle(String text, String value, bool isSmall) {
    final isSelected = _selectedView == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedView = value),
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: isSmall ? 8 : 10,
            horizontal: 8,
          ),
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : textSecondary,
              fontSize: isSmall ? 12 : 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelector(bool isSmall) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_today_rounded, color: primaryColor, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _formatDate(_selectedDate),
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                fontWeight: FontWeight.w500,
                color: textPrimary,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.arrow_drop_down_rounded, color: textSecondary),
            onPressed: _selectDate,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildClassSelector(bool isSmall) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Icon(Icons.class_rounded, color: primaryColor, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _selectedClass,
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                fontWeight: FontWeight.w500,
                color: textPrimary,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.arrow_drop_down_rounded, color: textSecondary),
            onPressed: _selectClass,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  // CLASS-WISE ATTENDANCE
  Widget _buildClassAttendance(bool isSmall, bool isMedium) {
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
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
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
                    "Class-wise Attendance",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'View Report',
                    style: TextStyle(
                      fontSize: isSmall ? 13 : 14,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              ..._classAttendance.map((classData) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildClassAttendanceItem(classData, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClassAttendanceItem(
    Map<String, dynamic> classData,
    bool isSmall,
  ) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 14 : 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          // Class Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  classData['className'],
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  classData['teacher'],
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Attendance Stats
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${classData['present']}/${classData['totalStudents']}',
                style: TextStyle(
                  fontSize: isSmall ? 14 : 15,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getPercentageColor(classData['percentage']),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${classData['percentage']}%',
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // RECENT RECORDS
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
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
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
                    "Recent Attendance Records",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: isSmall ? 13 : 14,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              ..._recentRecords.map((record) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildRecentRecordItem(record, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentRecordItem(Map<String, dynamic> record, bool isSmall) {
    Color statusColor = _getStatusColor(record['status']);
    IconData statusIcon = _getStatusIcon(record['status']);

    return Container(
      padding: EdgeInsets.all(isSmall ? 14 : 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              statusIcon,
              color: statusColor,
              size: isSmall ? 16 : 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record['studentName'],
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${record['class']} • ${record['subject']}',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                record['time'],
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  record['status'].toString().toUpperCase(),
                  style: TextStyle(
                    fontSize: isSmall ? 10 : 11,
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // MONTHLY TREND
  Widget _buildMonthlyTrend(bool isSmall, bool isMedium) {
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
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Monthly Attendance Trend",
                style: TextStyle(
                  fontSize: isSmall ? 18 : 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    // Trend bars
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: _monthlyTrend.entries.map((entry) {
                          return Expanded(
                            child: Column(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width: 20,
                                      height: (entry.value / 100) * 120,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.topCenter,
                                          colors: [
                                            primaryColor,
                                            secondaryColor,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  entry.key,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${entry.value}%',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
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
  }

  // Helper Methods
  Color _getPercentageColor(double percentage) {
    if (percentage >= 95) return successColor;
    if (percentage >= 85) return warningColor;
    return errorColor;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'present':
        return successColor;
      case 'absent':
        return errorColor;
      case 'late':
        return warningColor;
      default:
        return textSecondary;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'present':
        return Icons.check_circle_rounded;
      case 'absent':
        return Icons.cancel_rounded;
      case 'late':
        return Icons.access_time_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _selectClass() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...[
              'All Classes',
              'Class 12A',
              'Class 11B',
              'Class 10C',
              'Class 9A',
              'Class 8B',
            ].map((className) {
              return ListTile(
                title: Text(className),
                onTap: () {
                  setState(() {
                    _selectedClass = className;
                  });
                  Navigator.of(context).pop();
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _markAttendance() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mark Attendance'),
        content: const Text('Select class and mark attendance for today.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Navigate to attendance marking screen
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _exportAttendance() {
    // Implement export functionality
  }

  void _showMoreOptions() {
    // Implement more options
  }
}
