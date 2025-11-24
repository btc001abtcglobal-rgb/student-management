import 'package:flutter/material.dart';

class ParentHomeworkScreen extends StatefulWidget {
  const ParentHomeworkScreen({super.key});

  @override
  State<ParentHomeworkScreen> createState() => _ParentHomeworkScreenState();
}

class _ParentHomeworkScreenState extends State<ParentHomeworkScreen> {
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
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Pending', 'Completed', 'Overdue'];

  // Homework data
  final List<Map<String, dynamic>> _homeworkList = [
    {
      'subject': 'Mathematics',
      'title': 'Algebra Practice Problems',
      'dueDate': 'Today, 5:00 PM',
      'status': 'pending',
      'priority': 'high',
      'description':
          'Complete exercises 1-20 from chapter 5. Show all working steps.',
      'teacher': 'Mr. Rajesh Kumar',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFFEF4444),
    },
    {
      'subject': 'Science',
      'title': 'Physics Lab Report',
      'dueDate': 'Tomorrow, 9:00 AM',
      'status': 'pending',
      'priority': 'medium',
      'description':
          'Write a detailed report on the pendulum experiment with observations and conclusions.',
      'teacher': 'Ms. Priya Sharma',
      'icon': Icons.science_rounded,
      'color': Color(0xFF8B5CF6),
    },
    {
      'subject': 'English',
      'title': 'Essay Writing',
      'dueDate': 'Feb 20, 2024',
      'status': 'completed',
      'priority': 'low',
      'description': 'Write a 500-word essay on "The Importance of Reading"',
      'teacher': 'Mrs. Anjali Mehta',
      'icon': Icons.language_rounded,
      'color': Color(0xFF10B981),
    },
    {
      'subject': 'Social Studies',
      'title': 'History Project',
      'dueDate': 'Feb 18, 2024',
      'status': 'overdue',
      'priority': 'high',
      'description': 'Prepare a presentation on Ancient Civilizations',
      'teacher': 'Mr. Vikram Singh',
      'icon': Icons.public_rounded,
      'color': Color(0xFFF59E0B),
    },
    {
      'subject': 'Computer Science',
      'title': 'Coding Assignment',
      'dueDate': 'Feb 22, 2024',
      'status': 'pending',
      'priority': 'medium',
      'description': 'Create a simple calculator program in Python',
      'teacher': 'Ms. Neha Gupta',
      'icon': Icons.computer_rounded,
      'color': Color(0xFF6366F1),
    },
  ];

  // Statistics data
  final Map<String, dynamic> _homeworkStats = {
    'total': 12,
    'completed': 8,
    'pending': 3,
    'overdue': 1,
    'completionRate': '67%',
  };

  // Upcoming deadlines
  final List<Map<String, dynamic>> _upcomingDeadlines = [
    {
      'subject': 'Mathematics',
      'title': 'Weekly Quiz Prep',
      'dueIn': '2 hours',
      'priority': 'high',
    },
    {
      'subject': 'Science',
      'title': 'Chemistry Worksheet',
      'dueIn': '1 day',
      'priority': 'medium',
    },
    {
      'subject': 'English',
      'title': 'Book Review',
      'dueIn': '3 days',
      'priority': 'low',
    },
  ];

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
                  // Student Profile Card
                  _buildStudentProfileCard(isSmall, isMedium),

                  // Homework Statistics
                  _buildHomeworkStats(isSmall, isMedium),

                  // Quick Actions
                  _buildQuickActions(isSmall, isMedium),

                  // Upcoming Deadlines
                  _buildUpcomingDeadlines(isSmall, isMedium),

                  // Homework List
                  _buildHomeworkList(isSmall, isMedium),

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
                  "Homework",
                  style: TextStyle(
                    fontSize: isSmall ? 17 : 19,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  "Track assignments & deadlines",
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
                        // Homework Progress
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
                                Icons.assignment_turned_in_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _homeworkStats['completionRate']!,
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
                        // Filter Selector
                        GestureDetector(
                          onTap: _showFilterSelector,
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
                                  _selectedFilter,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.filter_list_rounded,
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

  // HOMEWORK STATISTICS
  Widget _buildHomeworkStats(bool isSmall, bool isMedium) {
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
                  "Homework Overview",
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
            const SizedBox(height: 16),

            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _buildStatCard(
                  'Total Assignments',
                  _homeworkStats['total'].toString(),
                  Icons.assignment_rounded,
                  primaryColor,
                  '${_homeworkStats['pending']} pending',
                  isSmall,
                ),
                _buildStatCard(
                  'Completed',
                  _homeworkStats['completed'].toString(),
                  Icons.check_circle_rounded,
                  successColor,
                  '${_homeworkStats['completionRate']} completion rate',
                  isSmall,
                ),
                _buildStatCard(
                  'Pending',
                  _homeworkStats['pending'].toString(),
                  Icons.pending_actions_rounded,
                  warningColor,
                  'Need attention',
                  isSmall,
                ),
                _buildStatCard(
                  'Overdue',
                  _homeworkStats['overdue'].toString(),
                  Icons.warning_rounded,
                  errorColor,
                  'Past deadline',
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
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: isSmall ? 16 : 18),
                ),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 18,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: isSmall ? 10 : 11,
                color: textSecondary,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // QUICK ACTIONS
  Widget _buildQuickActions(bool isSmall, bool isMedium) {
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
              Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: isSmall ? 18 : 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildQuickAction(
                      'Add Reminder',
                      Icons.add_alarm_rounded,
                      primaryColor,
                      isSmall,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildQuickAction(
                      'View Calendar',
                      Icons.calendar_month_rounded,
                      successColor,
                      isSmall,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildQuickAction(
                      'Download',
                      Icons.download_rounded,
                      infoColor,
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

  Widget _buildQuickAction(
    String text,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: isSmall ? 20 : 24),
          const SizedBox(height: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: isSmall ? 11 : 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // UPCOMING DEADLINES
  Widget _buildUpcomingDeadlines(bool isSmall, bool isMedium) {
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
                    "Upcoming Deadlines",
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
              const SizedBox(height: 16),

              ..._upcomingDeadlines.map((deadline) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildDeadlineItem(deadline, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeadlineItem(Map<String, dynamic> deadline, bool isSmall) {
    Color priorityColor = _getPriorityColor(deadline['priority']);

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
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: priorityColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deadline['title'],
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  deadline['subject'],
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
              color: priorityColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              deadline['dueIn'],
              style: TextStyle(
                fontSize: isSmall ? 11 : 12,
                color: priorityColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HOMEWORK LIST
  Widget _buildHomeworkList(bool isSmall, bool isMedium) {
    final filteredHomework = _selectedFilter == 'All'
        ? _homeworkList
        : _homeworkList
              .where((hw) => hw['status'] == _selectedFilter.toLowerCase())
              .toList();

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
                    "All Assignments",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${filteredHomework.length} items',
                    style: TextStyle(
                      fontSize: isSmall ? 13 : 14,
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              ...filteredHomework.map((homework) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildHomeworkItem(homework, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomeworkItem(Map<String, dynamic> homework, bool isSmall) {
    Color statusColor = _getStatusColor(homework['status']);
    Color priorityColor = _getPriorityColor(homework['priority']);
    IconData statusIcon = _getStatusIcon(homework['status']);

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: homework['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  homework['icon'],
                  color: homework['color'],
                  size: isSmall ? 18 : 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      homework['subject'],
                      style: TextStyle(
                        fontSize: isSmall ? 14 : 15,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    Text(
                      homework['teacher'],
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
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      statusIcon,
                      color: statusColor,
                      size: isSmall ? 12 : 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _capitalize(homework['status']),
                      style: TextStyle(
                        fontSize: isSmall ? 11 : 12,
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            homework['title'],
            style: TextStyle(
              fontSize: isSmall ? 15 : 16,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            homework['description'],
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              color: textSecondary,
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: priorityColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _capitalize(homework['priority']),
                  style: TextStyle(
                    fontSize: isSmall ? 10 : 11,
                    color: priorityColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.access_time_rounded,
                color: textSecondary,
                size: isSmall ? 14 : 16,
              ),
              const SizedBox(width: 4),
              Text(
                homework['dueDate'],
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper methods
  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return successColor;
      case 'pending':
        return warningColor;
      case 'overdue':
        return errorColor;
      default:
        return textSecondary;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return errorColor;
      case 'medium':
        return warningColor;
      case 'low':
        return successColor;
      default:
        return textSecondary;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'completed':
        return Icons.check_circle_rounded;
      case 'pending':
        return Icons.pending_rounded;
      case 'overdue':
        return Icons.warning_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  void _showNotificationsPopup(BuildContext context) {
    // Implement notification popup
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

  void _showFilterSelector() {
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
                'Filter Homework',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              ..._filters.map((filter) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: _selectedFilter == filter
                        ? primaryColor.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: _selectedFilter == filter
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
                      child: Icon(_getFilterIcon(filter), color: primaryColor),
                    ),
                    title: Text(
                      filter,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    trailing: _selectedFilter == filter
                        ? Icon(Icons.check_circle_rounded, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedFilter = filter;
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

  IconData _getFilterIcon(String filter) {
    switch (filter) {
      case 'All':
        return Icons.all_inclusive_rounded;
      case 'Pending':
        return Icons.pending_actions_rounded;
      case 'Completed':
        return Icons.check_circle_rounded;
      case 'Overdue':
        return Icons.warning_rounded;
      default:
        return Icons.filter_list_rounded;
    }
  }
}
