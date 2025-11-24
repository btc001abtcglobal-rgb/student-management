import 'package:flutter/material.dart';

class ParentMarksScreen extends StatefulWidget {
  const ParentMarksScreen({super.key});

  @override
  State<ParentMarksScreen> createState() => _ParentMarksScreenState();
}

class _ParentMarksScreenState extends State<ParentMarksScreen> {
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
  String _selectedTerm = 'Term 2 - 2024';
  final List<String> _terms = [
    'Term 1 - 2024',
    'Term 2 - 2024',
    'Term 3 - 2024',
  ];

  // Overall performance data
  final Map<String, Map<String, dynamic>> _performanceData = {
    'Term 1 - 2024': {
      'percentage': '87%',
      'grade': 'A-',
      'position': '15/45',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
    },
    'Term 2 - 2024': {
      'percentage': '92%',
      'grade': 'A',
      'position': '8/45',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
    },
    'Term 3 - 2024': {
      'percentage': '85%',
      'grade': 'B+',
      'position': '18/45',
      'trend': Icons.trending_down_rounded,
      'trendColor': Color(0xFFEF4444),
    },
  };

  // Subject-wise marks data
  final List<Map<String, dynamic>> _subjectMarks = [
    {
      'subject': 'Mathematics',
      'marks': '92/100',
      'percentage': '92%',
      'grade': 'A',
      'teacher': 'Mr. Rajesh Kumar',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
      'icon': Icons.calculate_rounded,
      'color': Color(0xFFEF4444),
    },
    {
      'subject': 'Science',
      'marks': '88/100',
      'percentage': '88%',
      'grade': 'B+',
      'teacher': 'Ms. Priya Sharma',
      'trend': Icons.trending_flat_rounded,
      'trendColor': Color(0xFFF59E0B),
      'icon': Icons.science_rounded,
      'color': Color(0xFF8B5CF6),
    },
    {
      'subject': 'English',
      'marks': '95/100',
      'percentage': '95%',
      'grade': 'A',
      'teacher': 'Mrs. Anjali Mehta',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
      'icon': Icons.language_rounded,
      'color': Color(0xFF10B981),
    },
    {
      'subject': 'Social Studies',
      'marks': '85/100',
      'percentage': '85%',
      'grade': 'B+',
      'teacher': 'Mr. Vikram Singh',
      'trend': Icons.trending_down_rounded,
      'trendColor': Color(0xFFEF4444),
      'icon': Icons.public_rounded,
      'color': Color(0xFFF59E0B),
    },
    {
      'subject': 'Computer Science',
      'marks': '98/100',
      'percentage': '98%',
      'grade': 'A+',
      'teacher': 'Ms. Neha Gupta',
      'trend': Icons.trending_up_rounded,
      'trendColor': Color(0xFF10B981),
      'icon': Icons.computer_rounded,
      'color': Color(0xFF6366F1),
    },
  ];

  // Recent exam results
  final List<Map<String, dynamic>> _recentExams = [
    {
      'exam': 'Mathematics - Unit Test',
      'date': '15 Feb 2024',
      'marks': '45/50',
      'percentage': '90%',
      'grade': 'A-',
      'status': 'completed',
    },
    {
      'exam': 'Science - Practical Exam',
      'date': '12 Feb 2024',
      'marks': '28/30',
      'percentage': '93%',
      'grade': 'A',
      'status': 'completed',
    },
    {
      'exam': 'English - Literature Test',
      'date': '10 Feb 2024',
      'marks': '48/50',
      'percentage': '96%',
      'grade': 'A+',
      'status': 'completed',
    },
    {
      'exam': 'Social Studies - Mid Term',
      'date': '8 Feb 2024',
      'marks': '42/50',
      'percentage': '84%',
      'grade': 'B',
      'status': 'completed',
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

                  // Overall Performance
                  _buildOverallPerformance(isSmall, isMedium),

                  // Subject-wise Marks
                  _buildSubjectMarks(isSmall, isMedium),

                  // Recent Exams
                  _buildRecentExams(isSmall, isMedium),

                  // Download Report Section
                  _buildDownloadReport(isSmall, isMedium),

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
                  "Academic Performance",
                  style: TextStyle(
                    fontSize: isSmall ? 17 : 19,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  "Track your child's progress",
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
    final currentData = _performanceData[_selectedTerm]!;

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
                        // Current Term Performance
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
                                currentData['trend'],
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                currentData['percentage']!,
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
                        // Term Selector
                        GestureDetector(
                          onTap: _showTermSelector,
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
                                  _selectedTerm.split(' ')[0],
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

  // OVERALL PERFORMANCE
  Widget _buildOverallPerformance(bool isSmall, bool isMedium) {
    final currentData = _performanceData[_selectedTerm]!;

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
                  "Overall Performance",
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
                    _selectedTerm,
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
              childAspectRatio: 1.4, // Increased aspect ratio for more height
              children: [
                _buildPerformanceCard(
                  'Overall Percentage',
                  currentData['percentage']!,
                  Icons.percent_rounded,
                  primaryColor,
                  '${_getTrendText(currentData['trend']!)} from last term',
                  isSmall,
                ),
                _buildPerformanceCard(
                  'Grade',
                  currentData['grade']!,
                  Icons.grade_rounded,
                  successColor,
                  _getGradeDescription(currentData['grade']!),
                  isSmall,
                ),
                _buildPerformanceCard(
                  'Class Position',
                  currentData['position']!,
                  Icons.leaderboard_rounded,
                  infoColor,
                  'Top ${_getPositionRank(currentData['position']!)}%',
                  isSmall,
                ),
                _buildPerformanceCard(
                  'Performance Trend',
                  _getTrendText(currentData['trend']!),
                  currentData['trend'],
                  currentData['trendColor'],
                  'Compared to last term',
                  isSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceCard(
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
        padding: const EdgeInsets.all(14), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6), // Reduced padding
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8), // Smaller radius
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: isSmall ? 16 : 18, // Smaller icons
                  ),
                ),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 18, // Slightly smaller font
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8), // Reduced spacing
            Text(
              title,
              style: TextStyle(
                fontSize: isSmall ? 13 : 14, // Smaller font
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2), // Minimal spacing
            Text(
              subtitle,
              style: TextStyle(
                fontSize: isSmall ? 10 : 11, // Smaller font
                color: textSecondary,
                height: 1.2, // Tighter line height
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // SUBJECT-WISE MARKS
  Widget _buildSubjectMarks(bool isSmall, bool isMedium) {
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
                    "Subject-wise Marks",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'View Details',
                    style: TextStyle(
                      fontSize: isSmall ? 13 : 14,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              ..._subjectMarks.map((subject) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildSubjectItem(subject, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectItem(Map<String, dynamic> subject, bool isSmall) {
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
              color: subject['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              subject['icon'],
              color: subject['color'],
              size: isSmall ? 20 : 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject['subject'],
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subject['teacher'],
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(
                    subject['trend'],
                    color: subject['trendColor'],
                    size: isSmall ? 16 : 18,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    subject['marks'],
                    style: TextStyle(
                      fontSize: isSmall ? 15 : 16,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getGradeColor(subject['grade']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${subject['grade']} • ${subject['percentage']}',
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: _getGradeColor(subject['grade']),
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

  // RECENT EXAMS
  Widget _buildRecentExams(bool isSmall, bool isMedium) {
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
                    "Recent Exams",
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

              ..._recentExams.map((exam) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: _buildExamItem(exam, isSmall),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExamItem(Map<String, dynamic> exam, bool isSmall) {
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
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.assignment_rounded,
              color: primaryColor,
              size: isSmall ? 20 : 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam['exam'],
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  exam['date'],
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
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
                exam['marks'],
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getGradeColor(exam['grade']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${exam['grade']} • ${exam['percentage']}',
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: _getGradeColor(exam['grade']),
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

  // DOWNLOAD REPORT SECTION
  Widget _buildDownloadReport(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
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
              colors: [
                primaryColor.withOpacity(0.1),
                secondaryColor.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: primaryColor.withOpacity(0.2)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.download_rounded,
                  color: Colors.white,
                  size: isSmall ? 24 : 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Download Report Card",
                      style: TextStyle(
                        fontSize: isSmall ? 16 : 18,
                        fontWeight: FontWeight.bold,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Get detailed academic report for this term",
                      style: TextStyle(
                        fontSize: isSmall ? 13 : 14,
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: isSmall ? 18 : 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper methods
  String _getTrendText(IconData trend) {
    switch (trend) {
      case Icons.trending_up_rounded:
        return 'Improved';
      case Icons.trending_down_rounded:
        return 'Declined';
      case Icons.trending_flat_rounded:
        return 'Stable';
      default:
        return 'Stable';
    }
  }

  String _getGradeDescription(String grade) {
    switch (grade) {
      case 'A+':
        return 'Outstanding';
      case 'A':
        return 'Excellent';
      case 'A-':
        return 'Very Good';
      case 'B+':
        return 'Good';
      case 'B':
        return 'Above Average';
      case 'B-':
        return 'Average';
      default:
        return 'Satisfactory';
    }
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
      case 'A':
        return successColor;
      case 'A-':
      case 'B+':
        return warningColor;
      case 'B':
      case 'B-':
        return errorColor;
      default:
        return textSecondary;
    }
  }

  String _getPositionRank(String position) {
    final parts = position.split('/');
    if (parts.length == 2) {
      final rank = int.parse(parts[0]);
      final total = int.parse(parts[1]);
      final percentage = ((rank / total) * 100).round();
      return percentage.toString();
    }
    return '0';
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

  void _showTermSelector() {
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
                'Select Term',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              ..._terms.map((term) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: _selectedTerm == term
                        ? primaryColor.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: _selectedTerm == term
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
                      child: Icon(Icons.school_rounded, color: primaryColor),
                    ),
                    title: Text(
                      term,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    trailing: _selectedTerm == term
                        ? Icon(Icons.check_circle_rounded, color: primaryColor)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedTerm = term;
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
