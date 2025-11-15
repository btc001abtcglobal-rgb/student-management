import 'package:flutter/material.dart';

class TeacherAttendanceScreen extends StatefulWidget {
  const TeacherAttendanceScreen({super.key});

  @override
  State<TeacherAttendanceScreen> createState() =>
      _TeacherAttendanceScreenState();
}

class _TeacherAttendanceScreenState extends State<TeacherAttendanceScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);

  String _selectedClass = 'Class 8A';
  String _selectedSubject = 'Mathematics';
  String _selectedPeriod = 'Period 1 (08:00 - 08:45)';

  final List<String> _classes = [
    'Class 8A',
    'Class 8B',
    'Class 9A',
    'Class 9B',
  ];
  final List<String> _subjects = [
    'Mathematics',
    'Science',
    'English',
    'Physics',
    'Chemistry',
  ];
  final List<String> _periods = [
    'Period 1 (08:00 - 08:45)',
    'Period 2 (08:45 - 09:30)',
    'Period 3 (10:00 - 10:45)',
    'Period 4 (11:00 - 11:45)',
  ];

  final List<Map<String, dynamic>> _students = [
    {
      'name': 'Alice Johnson',
      'rollNo': '001',
      'photo':
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100&h=100&fit=crop&crop=face',
      'attendance': 'present',
    },
    {
      'name': 'Brian Smith',
      'rollNo': '002',
      'photo':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
      'attendance': 'present',
    },
    {
      'name': 'Carol Davis',
      'rollNo': '003',
      'photo':
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop&crop=face',
      'attendance': 'absent',
    },
    {
      'name': 'David Wilson',
      'rollNo': '004',
      'photo':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face',
      'attendance': 'late',
    },
    {
      'name': 'Emma Brown',
      'rollNo': '005',
      'photo':
          'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=100&h=100&fit=crop&crop=face',
      'attendance': 'present',
    },
    {
      'name': 'Frank Miller',
      'rollNo': '006',
      'photo':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&h=100&fit=crop&crop=face',
      'attendance': 'present',
    },
    {
      'name': 'Grace Lee',
      'rollNo': '007',
      'photo':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&h=100&fit=crop&crop=face',
      'attendance': 'present',
    },
    {
      'name': 'Henry Taylor',
      'rollNo': '008',
      'photo':
          'https://images.unsplash.com/photo-1507591064344-4c6ce005b128?w=100&h=100&fit=crop&crop=face',
      'attendance': 'absent',
    },
  ];

  void _updateAttendance(int index, String status) {
    setState(() {
      _students[index]['attendance'] = status;
    });
  }

  void _markAllPresent() {
    setState(() {
      for (var student in _students) {
        student['attendance'] = 'present';
      }
    });
  }

  void _markAllAbsent() {
    setState(() {
      for (var student in _students) {
        student['attendance'] = 'absent';
      }
    });
  }

  void _saveAttendance() {
    // Show success dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: primaryColor, size: 28),
              SizedBox(width: 12),
              Text(
                "Attendance Saved",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          content: Text(
            "Attendance for $_selectedClass - $_selectedSubject has been successfully saved.",
            style: TextStyle(fontSize: 16, color: const Color(0xFF64748B)),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                "OK",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              ),
            ),
          ],
        );
      },
    );

    // You can add your actual save logic here
    // For example: API call to save attendance data
    print('Saving attendance for $_selectedClass - $_selectedSubject');
    print('Period: $_selectedPeriod');
    print('Students: $_students');
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Header Section
            SliverToBoxAdapter(child: _buildHeader(isSmall)),

            // Class Selector Section
            SliverToBoxAdapter(child: _buildClassSelector(isSmall)),

            // Statistics Cards Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(isSmall ? 16 : 20),
                child: _buildStatisticsCards(isSmall),
              ),
            ),

            // Quick Actions Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  isSmall ? 16 : 20,
                  0,
                  isSmall ? 16 : 20,
                  isSmall ? 16 : 20,
                ),
                child: _buildQuickActions(isSmall),
              ),
            ),

            // Student List Header
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  isSmall ? 16 : 20,
                  0,
                  isSmall ? 16 : 20,
                  isSmall ? 12 : 16,
                ),
                child: _buildStudentListHeader(isSmall),
              ),
            ),

            // Student List
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    isSmall ? 16 : 20,
                    0,
                    isSmall ? 16 : 20,
                    isSmall ? 12 : 16,
                  ),
                  child: _buildStudentCard(_students[index], index, isSmall),
                );
              }, childCount: _students.length),
            ),

            // Save Attendance Button Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  isSmall ? 16 : 20,
                  isSmall ? 16 : 20,
                  isSmall ? 16 : 20,
                  isSmall ? 20 : 24,
                ),
                child: _buildSaveAttendanceButton(isSmall),
              ),
            ),

            // Bottom Padding
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveAttendanceButton(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.assignment_turned_in_rounded,
                color: primaryColor,
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                "Save Attendance",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          ElevatedButton(
            onPressed: _saveAttendance,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
              minimumSize: const Size(double.infinity, 60),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.save_rounded, size: 24),
                SizedBox(width: 12),
                Text(
                  'Save Attendance',
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: isSmall ? 8 : 12),
          Text(
            'Save the attendance records for $_selectedClass - $_selectedSubject',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isSmall ? 12 : 13,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isSmall) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, Color(primaryColor.value + 0xFF333333)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(isSmall ? 20 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: isSmall ? 48 : 56,
                  height: isSmall ? 48 : 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.calendar_today_rounded,
                    color: Colors.white,
                    size: isSmall ? 24 : 28,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Attendance",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isSmall ? 20 : 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: isSmall ? 2 : 4),
                      Text(
                        'Manage student attendance',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: isSmall ? 13 : 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: isSmall ? 44 : 48,
                  height: isSmall ? 44 : 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: isSmall ? 16 : 20),
            Container(
              padding: EdgeInsets.all(isSmall ? 16 : 20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Mark attendance for today\'s classes',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmall ? 13 : 14,
                        fontWeight: FontWeight.w500,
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
  }

  Widget _buildClassSelector(bool isSmall) {
    return Container(
      margin: EdgeInsets.fromLTRB(isSmall ? 16 : 20, 16, isSmall ? 16 : 20, 0),
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.filter_alt_rounded, color: primaryColor, size: 20),
              SizedBox(width: 8),
              Text(
                'Class & Subject',
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildSelectorRow('Class', _classes, _selectedClass, (value) {
            setState(() => _selectedClass = value!);
          }, isSmall),
          SizedBox(height: isSmall ? 12 : 16),
          _buildSelectorRow('Subject', _subjects, _selectedSubject, (value) {
            setState(() => _selectedSubject = value!);
          }, isSmall),
          SizedBox(height: isSmall ? 12 : 16),
          _buildSelectorRow('Period', _periods, _selectedPeriod, (value) {
            setState(() => _selectedPeriod = value!);
          }, isSmall),
        ],
      ),
    );
  }

  Widget _buildSelectorRow(
    String label,
    List<String> options,
    String value,
    ValueChanged<String?> onChanged,
    bool isSmall,
  ) {
    return Row(
      children: [
        Container(
          width: isSmall ? 80 : 90,
          child: Text(
            label,
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF64748B),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: value,
                  isExpanded: true,
                  icon: Icon(
                    Icons.arrow_drop_down_rounded,
                    color: const Color(0xFF64748B),
                  ),
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.w500,
                  ),
                  items: options.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
                  onChanged: onChanged,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatisticsCards(bool isSmall) {
    final presentCount = _students
        .where((s) => s['attendance'] == 'present')
        .length;
    final absentCount = _students
        .where((s) => s['attendance'] == 'absent')
        .length;
    final lateCount = _students.where((s) => s['attendance'] == 'late').length;

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Present',
            presentCount.toString(),
            Icons.check_circle_rounded,
            const Color(0xFF10B981),
            isSmall,
          ),
        ),
        SizedBox(width: isSmall ? 12 : 16),
        Expanded(
          child: _buildStatCard(
            'Absent',
            absentCount.toString(),
            Icons.cancel_rounded,
            const Color(0xFFEF4444),
            isSmall,
          ),
        ),
        SizedBox(width: isSmall ? 12 : 16),
        Expanded(
          child: _buildStatCard(
            'Late',
            lateCount.toString(),
            Icons.schedule_rounded,
            const Color(0xFFF59E0B),
            isSmall,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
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
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: isSmall ? 20 : 24),
          ),
          SizedBox(height: isSmall ? 8 : 12),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmall ? 18 : 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: isSmall ? 2 : 4),
          Text(
            title,
            style: TextStyle(
              fontSize: isSmall ? 12 : 13,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          Text(
            "Quick Actions",
            style: TextStyle(
              fontSize: isSmall ? 16 : 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  'Mark All Present',
                  Icons.check_circle_rounded,
                  primaryColor,
                  _markAllPresent,
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 8 : 12),
              Expanded(
                child: _buildActionButton(
                  'Mark All Absent',
                  Icons.cancel_rounded,
                  const Color(0xFFEF4444),
                  _markAllAbsent,
                  isSmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    String text,
    IconData icon,
    Color color,
    VoidCallback onTap,
    bool isSmall,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: isSmall ? 20 : 24),
              SizedBox(height: isSmall ? 8 : 12),
              Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudentListHeader(bool isSmall) {
    return Row(
      children: [
        Text(
          "Student List",
          style: TextStyle(
            fontSize: isSmall ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '${_students.length} Students',
            style: TextStyle(
              fontSize: isSmall ? 11 : 12,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStudentCard(
    Map<String, dynamic> student,
    int index,
    bool isSmall,
  ) {
    final attendance = student['attendance'] as String;
    final attendanceColor = attendance == 'present'
        ? const Color(0xFF10B981)
        : attendance == 'absent'
        ? const Color(0xFFEF4444)
        : const Color(0xFFF59E0B);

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
      child: Row(
        children: [
          // Student Avatar
          Stack(
            children: [
              Container(
                width: isSmall ? 50 : 56,
                height: isSmall ? 50 : 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  image: DecorationImage(
                    image: NetworkImage(student['photo'] as String),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: isSmall ? 16 : 18,
                  height: isSmall ? 16 : 18,
                  decoration: BoxDecoration(
                    color: attendanceColor,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: isSmall ? 12 : 16),

          // Student Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student['name'] as String,
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Roll No: ${student['rollNo']}',
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: const Color(0xFF64748B),
                  ),
                ),
                SizedBox(height: isSmall ? 6 : 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: attendanceColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    attendance.toUpperCase(),
                    style: TextStyle(
                      fontSize: isSmall ? 10 : 11,
                      color: attendanceColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Attendance Controls
          Column(
            children: [
              _buildAttendanceControl(
                'Present',
                Icons.check_circle,
                const Color(0xFF10B981),
                attendance == 'present',
                () => _updateAttendance(index, 'present'),
                isSmall,
              ),
              SizedBox(height: 8),
              _buildAttendanceControl(
                'Absent',
                Icons.cancel,
                const Color(0xFFEF4444),
                attendance == 'absent',
                () => _updateAttendance(index, 'absent'),
                isSmall,
              ),
              SizedBox(height: 8),
              _buildAttendanceControl(
                'Late',
                Icons.schedule,
                const Color(0xFFF59E0B),
                attendance == 'late',
                () => _updateAttendance(index, 'late'),
                isSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceControl(
    String type,
    IconData icon,
    Color color,
    bool isSelected,
    VoidCallback onTap,
    bool isSmall,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: isSmall ? 36 : 40,
          height: isSmall ? 36 : 40,
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? color : const Color(0xFFE2E8F0),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Icon(
            icon,
            color: isSelected ? Colors.white : color,
            size: isSmall ? 16 : 18,
          ),
        ),
      ),
    );
  }
}
