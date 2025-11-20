import 'package:flutter/material.dart';
import 'package:student_management/features/navigation/parent/parent_nav_bar.dart';
import 'package:student_management/features/navigation/parent/parent_nav_controller.dart';

class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color secondaryColor = const Color(0xFF667EEA);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);
  final Color surfaceColor = Colors.white;

  final ParentNavController _navController = ParentNavController();
  String _selectedStudent = 'Emma Johnson';
  final List<String> _students = ['Emma Johnson', 'Noah Johnson'];

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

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
                      // Student Profile Card
                      _buildStudentCard(isSmall, isTablet),
                      SizedBox(
                        height: isSmall
                            ? 20
                            : isTablet
                            ? 28
                            : 24,
                      ),

                      // Quick Stats
                      _buildQuickStats(isSmall, isTablet),
                      SizedBox(
                        height: isSmall
                            ? 20
                            : isTablet
                            ? 28
                            : 24,
                      ),

                      // Attendance Preview
                      _buildAttendancePreview(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Homework Preview
                      _buildHomeworkPreview(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Upcoming Exams
                      _buildUpcomingExams(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Recent Results
                      _buildRecentResults(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Fees Summary
                      _buildFeesSummary(isSmall, isTablet),
                      SizedBox(height: isSmall ? 20 : 24),

                      // Announcements
                      _buildAnnouncements(isSmall, isTablet),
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

  // All your existing methods remain the same...
  Widget _buildAppBar(bool isSmall, bool isTablet) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: isSmall ? 12 : 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // TITLE
          Text(
            "EduParent",
            style: TextStyle(
              fontSize: isSmall ? 26 : 30,
              fontWeight: FontWeight.w800,
              color: primaryColor,
              letterSpacing: -0.3,
            ),
          ),

          // NOTIFICATION ICON WITH POPUP
          GestureDetector(
            onTap: () => _showNotificationPopup(context), // << Popup Trigger
            child: Stack(
              children: [
                Icon(
                  Icons.notifications_none_rounded,
                  size: isSmall ? 28 : 30,
                  color: primaryColor,
                ),
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    width: 11,
                    height: 11,
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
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

  /// POPUP FUNCTION
  void _showNotificationPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Notifications",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 16),

                _notificationItem("Homework uploaded"),
                _notificationItem("Attendance marked"),
                _notificationItem("New exam schedule"),
                _notificationItem("Fee due reminder"),

                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Close"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// SINGLE NOTIFICATION TILE
  Widget _notificationItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 8, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentCard(bool isSmall, bool isTablet) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 20
            : isTablet
            ? 28
            : 24,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor, secondaryColor],
        ),
        borderRadius: BorderRadius.circular(20),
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
            width: isSmall
                ? 70
                : isTablet
                ? 100
                : 80,
            height: isSmall
                ? 70
                : isTablet
                ? 100
                : 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 3,
              ),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=150&h=150&fit=crop&crop=face',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(
            width: isSmall
                ? 16
                : isTablet
                ? 24
                : 20,
          ),

          // Student Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Emma Johnson',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 18
                        : isTablet
                        ? 24
                        : 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Class 8A • Roll No: 015',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                SizedBox(height: isSmall ? 8 : 12),
                GestureDetector(
                  onTap: () {
                    // Navigate to profile
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'View Profile',
                          style: TextStyle(
                            fontSize: isSmall ? 13 : 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // QR Code Icon
          Container(
            width: isSmall
                ? 44
                : isTablet
                ? 56
                : 48,
            height: isSmall
                ? 44
                : isTablet
                ? 56
                : 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.qr_code_rounded,
              color: Colors.white,
              size: isSmall ? 20 : 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(bool isSmall, bool isTablet) {
    final crossAxisCount = isTablet ? 4 : 2;
    final childAspectRatio = isTablet ? 1.0 : 1.1;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: isSmall
          ? 12
          : isTablet
          ? 16
          : 16,
      mainAxisSpacing: isSmall
          ? 12
          : isTablet
          ? 16
          : 16,
      childAspectRatio: childAspectRatio,
      children: [
        _buildStatTile(
          'Attendance',
          'Present Today',
          Icons.check_circle_rounded,
          const Color(0xFF10B981),
          '95%',
          isSmall,
          isTablet,
        ),
        _buildStatTile(
          'Homework',
          '3 Pending',
          Icons.assignment_rounded,
          const Color(0xFFF59E0B),
          'View',
          isSmall,
          isTablet,
        ),
        _buildStatTile(
          'Upcoming Exams',
          '2 This Week',
          Icons.quiz_rounded,
          const Color(0xFF8B5CF6),
          'Prepare',
          isSmall,
          isTablet,
        ),
        _buildStatTile(
          'Recent Results',
          'Math: 92%',
          Icons.insights_rounded,
          const Color(0xFFEF4444),
          'View All',
          isSmall,
          isTablet,
        ),
      ],
    );
  }

  Widget _buildStatTile(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    String status,
    bool isSmall,
    bool isTablet,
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Navigate to respective module
          },
          child: Padding(
            padding: EdgeInsets.all(
              isSmall
                  ? 16
                  : isTablet
                  ? 20
                  : 20,
            ),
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
                      child: Icon(
                        icon,
                        color: color,
                        size: isSmall
                            ? 20
                            : isTablet
                            ? 24
                            : 22,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: isSmall
                              ? 10
                              : isTablet
                              ? 12
                              : 11,
                          color: color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAttendancePreview(bool isSmall, bool isTablet) {
    return _buildSectionCard(
      title: 'Attendance',
      icon: Icons.calendar_today_rounded,
      iconColor: const Color(0xFF10B981),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Attendance bars
          Row(
            children: [
              _buildAttendanceDay('M', true, isSmall, isTablet),
              _buildAttendanceDay('T', true, isSmall, isTablet),
              _buildAttendanceDay('W', true, isSmall, isTablet),
              _buildAttendanceDay('T', false, isSmall, isTablet),
              _buildAttendanceDay('F', true, isSmall, isTablet),
              if (isTablet) ...[
                _buildAttendanceDay('S', false, isSmall, isTablet),
              ],
            ],
          ),
          SizedBox(
            height: isSmall
                ? 12
                : isTablet
                ? 16
                : 16,
          ),

          Text(
            'This Week: 4/5 days (80%)',
            style: TextStyle(
              fontSize: isSmall
                  ? 13
                  : isTablet
                  ? 15
                  : 14,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildAttendanceDay(
    String day,
    bool present,
    bool isSmall,
    bool isTablet,
  ) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: isSmall
                ? 24
                : isTablet
                ? 32
                : 28,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: present
                  ? const Color(0xFF10B981)
                  : const Color(0xFFEF4444),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            day,
            style: TextStyle(
              fontSize: isSmall
                  ? 11
                  : isTablet
                  ? 13
                  : 12,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkPreview(bool isSmall, bool isTablet) {
    final homeworkItems = [
      {
        'subject': 'Mathematics',
        'due': 'Due Tomorrow',
        'topic': 'Algebra Practice',
      },
      {
        'subject': 'Science',
        'due': 'Due Feb 15',
        'topic': 'Physics Lab Report',
      },
    ];

    return _buildSectionCard(
      title: 'Homework',
      icon: Icons.assignment_rounded,
      iconColor: const Color(0xFFF59E0B),
      child: Column(
        children: homeworkItems
            .map(
              (item) => Padding(
                padding: EdgeInsets.only(
                  bottom: isSmall
                      ? 8
                      : isTablet
                      ? 12
                      : 12,
                ),
                child: _buildHomeworkItem(item, isSmall, isTablet),
              ),
            )
            .toList(),
      ),
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildHomeworkItem(
    Map<String, String> item,
    bool isSmall,
    bool isTablet,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 12
            : isTablet
            ? 16
            : 16,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            height: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.assignment_rounded,
              color: const Color(0xFFF59E0B),
              size: isSmall
                  ? 18
                  : isTablet
                  ? 22
                  : 20,
            ),
          ),
          SizedBox(
            width: isSmall
                ? 12
                : isTablet
                ? 16
                : 16,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['subject']!,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  item['topic']!,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              item['due']!,
              style: TextStyle(
                fontSize: isSmall
                    ? 10
                    : isTablet
                    ? 12
                    : 11,
                color: const Color(0xFF92400E),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingExams(bool isSmall, bool isTablet) {
    final exams = [
      {
        'subject': 'Mathematics',
        'date': 'Feb 20, 2024',
        'time': '10:00 AM',
        'type': 'Unit Test',
      },
      {
        'subject': 'Science',
        'date': 'Feb 22, 2024',
        'time': '11:30 AM',
        'type': 'Practical',
      },
    ];

    return _buildSectionCard(
      title: 'Upcoming Exams',
      icon: Icons.quiz_rounded,
      iconColor: const Color(0xFF8B5CF6),
      child: Column(
        children: exams
            .map(
              (exam) => Padding(
                padding: EdgeInsets.only(
                  bottom: isSmall
                      ? 12
                      : isTablet
                      ? 16
                      : 16,
                ),
                child: _buildExamItem(exam, isSmall, isTablet),
              ),
            )
            .toList(),
      ),
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildExamItem(Map<String, String> exam, bool isSmall, bool isTablet) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 12
            : isTablet
            ? 16
            : 16,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            height: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            decoration: BoxDecoration(
              color: const Color(0xFF8B5CF6).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.quiz_rounded,
              color: const Color(0xFF8B5CF6),
              size: isSmall
                  ? 18
                  : isTablet
                  ? 22
                  : 20,
            ),
          ),
          SizedBox(
            width: isSmall
                ? 12
                : isTablet
                ? 16
                : 16,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam['subject']!,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${exam['type']!} • ${exam['date']!}',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  exam['time']!,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 11
                        : isTablet
                        ? 13
                        : 12,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentResults(bool isSmall, bool isTablet) {
    final results = [
      {
        'subject': 'Mathematics',
        'score': '92%',
        'grade': 'A',
        'date': 'Feb 15',
      },
      {'subject': 'Science', 'score': '85%', 'grade': 'B+', 'date': 'Feb 10'},
      {'subject': 'English', 'score': '88%', 'grade': 'A-', 'date': 'Feb 8'},
    ];

    return _buildSectionCard(
      title: 'Recent Results',
      icon: Icons.insights_rounded,
      iconColor: const Color(0xFFEF4444),
      child: Column(
        children: results
            .map(
              (result) => Padding(
                padding: EdgeInsets.only(
                  bottom: isSmall
                      ? 8
                      : isTablet
                      ? 12
                      : 12,
                ),
                child: _buildResultItem(result, isSmall, isTablet),
              ),
            )
            .toList(),
      ),
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildResultItem(
    Map<String, String> result,
    bool isSmall,
    bool isTablet,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 12
            : isTablet
            ? 16
            : 16,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result['subject']!,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Score: ${result['score']!} • ${result['date']!}',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              result['grade']!,
              style: TextStyle(
                fontSize: isSmall
                    ? 12
                    : isTablet
                    ? 14
                    : 13,
                color: const Color(0xFF065F46),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeesSummary(bool isSmall, bool isTablet) {
    return _buildSectionCard(
      title: 'Fees',
      icon: Icons.payment_rounded,
      iconColor: primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pending Amount',
            style: TextStyle(
              fontSize: isSmall
                  ? 13
                  : isTablet
                  ? 15
                  : 14,
              color: textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '₹2,500',
            style: TextStyle(
              fontSize: isSmall
                  ? 18
                  : isTablet
                  ? 22
                  : 20,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Due by Feb 20, 2024',
            style: TextStyle(
              fontSize: isSmall
                  ? 12
                  : isTablet
                  ? 14
                  : 13,
              color: const Color(0xFFEF4444),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            height: isSmall
                ? 12
                : isTablet
                ? 16
                : 16,
          ),
          SizedBox(
            width: double.infinity,
            height: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            child: ElevatedButton(
              onPressed: () {
                // Pay fees
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: Text(
                'Pay Now',
                style: TextStyle(
                  fontSize: isSmall
                      ? 13
                      : isTablet
                      ? 15
                      : 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildAnnouncements(bool isSmall, bool isTablet) {
    final announcements = [
      {'title': 'Annual Sports Day', 'date': 'Feb 25, 2024', 'urgent': true},
      {
        'title': 'Parent-Teacher Meeting',
        'date': 'Mar 5, 2024',
        'urgent': false,
      },
    ];

    return _buildSectionCard(
      title: 'Announcements',
      icon: Icons.campaign_rounded,
      iconColor: const Color(0xFFF59E0B),
      child: Column(
        children: announcements
            .map(
              (announcement) => Padding(
                padding: EdgeInsets.only(
                  bottom: isSmall
                      ? 8
                      : isTablet
                      ? 12
                      : 12,
                ),
                child: _buildAnnouncementItem(announcement, isSmall, isTablet),
              ),
            )
            .toList(),
      ),
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildAnnouncementItem(
    Map<String, dynamic> announcement,
    bool isSmall,
    bool isTablet,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 12
            : isTablet
            ? 16
            : 16,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            height: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            decoration: BoxDecoration(
              color: (announcement['urgent'] as bool)
                  ? const Color(0xFFFEF3C7)
                  : const Color(0xFFF59E0B).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.campaign_rounded,
              color: (announcement['urgent'] as bool)
                  ? const Color(0xFFD97706)
                  : const Color(0xFFF59E0B),
              size: isSmall
                  ? 18
                  : isTablet
                  ? 22
                  : 20,
            ),
          ),
          SizedBox(
            width: isSmall
                ? 12
                : isTablet
                ? 16
                : 16,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  announcement['title'] as String,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  announcement['date'] as String,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (announcement['urgent'] as bool) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'URGENT',
                style: TextStyle(
                  fontSize: isSmall
                      ? 9
                      : isTablet
                      ? 11
                      : 10,
                  color: const Color(0xFF92400E),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
    required bool isSmall,
    required bool isTablet,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 16
            : isTablet
            ? 20
            : 20,
      ),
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
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: isSmall
                      ? 16
                      : isTablet
                      ? 20
                      : 18,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 15
                        : isTablet
                        ? 18
                        : 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to full section
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 13
                        : isTablet
                        ? 15
                        : 14,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: isSmall
                ? 12
                : isTablet
                ? 16
                : 16,
          ),
          child,
        ],
      ),
    );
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
}
