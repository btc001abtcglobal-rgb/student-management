import 'package:flutter/material.dart';

class AcademicsScreen extends StatefulWidget {
  const AcademicsScreen({super.key});

  @override
  State<AcademicsScreen> createState() => _AcademicsScreenState();
}

class _AcademicsScreenState extends State<AcademicsScreen> {
  int _selectedSubject = 0;
  int _selectedDay = 2;
  final Color primaryColor = const Color(0xFF013FC2);

  final List<String> _subjects = [
    'All',
    'Math',
    'Science',
    'English',
    'History',
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Header with back button and title
            _buildAppBar(isSmall, isMedium),

            // Main Content
            SliverPadding(
              padding: EdgeInsets.all(isSmall ? 16 : 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Welcome Section
                  _buildWelcomeSection(isSmall, isMedium),

                  SizedBox(height: isSmall ? 20 : 24),

                  // Academic Stats
                  _buildAcademicStats(isSmall, isMedium),

                  SizedBox(height: isSmall ? 20 : 24),

                  // Subject Filter
                  _buildSubjectFilter(isSmall, isMedium),

                  SizedBox(height: isSmall ? 20 : 24),

                  // Weekly Schedule
                  _buildWeeklySchedule(isSmall, isMedium),

                  SizedBox(height: isSmall ? 20 : 24),

                  // Study Materials
                  _buildStudyMaterials(isSmall, isMedium),

                  SizedBox(height: isSmall ? 20 : 24),

                  // Upcoming Exams
                  _buildUpcomingExams(isSmall, isMedium),

                  SizedBox(height: isSmall ? 20 : 24),

                  // Quick Resources
                  _buildQuickResources(isSmall, isMedium),

                  const SizedBox(height: 20),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isSmall, bool isMedium) {
    return SliverAppBar(
      expandedHeight: isSmall ? 80 : 90,
      floating: true,
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isSmall ? 16 : 20,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Container(
                    width: isSmall ? 44 : 48,
                    height: isSmall ? 44 : 48,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 22),

                  // Title Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Academics",
                          style: TextStyle(
                            fontSize: isSmall ? 20 : 24,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1E293B),
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Semester 2, 2024-25',
                          style: TextStyle(
                            fontSize: isSmall ? 13 : 14,
                            color: const Color(0xFF64748B),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 24),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 20,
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
                  'Academic Progress',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: isSmall ? 6 : 8),
                Text(
                  'You\'re doing great! Keep up the good work in your studies.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: isSmall ? 13 : 14,
                  ),
                ),
                SizedBox(height: isSmall ? 12 : 16),
                Container(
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
                    children: [
                      const Icon(
                        Icons.trending_up_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'GPA: 3.8 • Top 15%',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcademicStats(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Academic Overview',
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
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'This Semester',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          Row(
            children: [
              Expanded(
                child: _buildAcademicStatItem(
                  'Attendance',
                  '92%',
                  Icons.verified_user_rounded,
                  primaryColor,
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildAcademicStatItem(
                  'Assignments',
                  '18/20',
                  Icons.assignment_rounded,
                  const Color(0xFFF59E0B),
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildAcademicStatItem(
                  'Exams',
                  '3',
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

  Widget _buildAcademicStatItem(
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

  Widget _buildSubjectFilter(bool isSmall, bool isMedium) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            'Subjects',
            style: TextStyle(
              fontSize: isSmall ? 16 : 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _subjects.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedSubject == index;
              return Container(
                margin: EdgeInsets.only(right: isSmall ? 8 : 12),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => setState(() => _selectedSubject = index),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        _subjects[index],
                        style: TextStyle(
                          fontSize: isSmall ? 14 : 15,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklySchedule(bool isSmall, bool isMedium) {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final dates = ['12', '13', '14', '15', '16', '17'];

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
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
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.calendar_month_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Weekly Schedule",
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
                  'This Week',
                  style: TextStyle(
                    color: const Color(0xFF10B981),
                    fontSize: isSmall ? 12 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          SizedBox(
            height: isSmall ? 80 : 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedDay == index;
                return Container(
                  width: isSmall ? 56 : 64,
                  margin: EdgeInsets.only(right: isSmall ? 8 : 12),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => setState(() => _selectedDay = index),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? primaryColor
                              : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? Colors.transparent
                                : const Color(0xFFE2E8F0),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              days[index],
                              style: TextStyle(
                                fontSize: isSmall ? 13 : 14,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              dates[index],
                              style: TextStyle(
                                fontSize: isSmall ? 18 : 20,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFF1E293B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: isSmall ? 20 : 24),
          _buildScheduleForDay(isSmall),
        ],
      ),
    );
  }

  Widget _buildScheduleForDay(bool isSmall) {
    final schedule = [
      {
        'time': '08:00-09:00',
        'subject': 'Mathematics',
        'room': 'Room 301',
        'type': 'Lecture',
      },
      {
        'time': '09:15-10:15',
        'subject': 'Physics',
        'room': 'Lab 2',
        'type': 'Practical',
      },
      {
        'time': '10:30-11:30',
        'subject': 'Chemistry',
        'room': 'Lab 1',
        'type': 'Practical',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Wednesday Classes',
          style: TextStyle(
            fontSize: isSmall ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 16 : 20),
        ...schedule.map(
          (classItem) => Column(
            children: [
              _buildScheduleItem(classItem, isSmall),
              if (classItem != schedule.last)
                SizedBox(height: isSmall ? 12 : 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleItem(Map<String, String> classItem, bool isSmall) {
    final typeColor = classItem['type'] == 'Practical'
        ? const Color(0xFF10B981)
        : primaryColor;

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: isSmall ? 70 : 80,
            padding: EdgeInsets.symmetric(vertical: isSmall ? 8 : 10),
            decoration: BoxDecoration(
              color: typeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  classItem['time']!.split('-')[0],
                  style: TextStyle(
                    color: typeColor,
                    fontSize: isSmall ? 13 : 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  classItem['time']!.split('-')[1],
                  style: TextStyle(
                    color: typeColor,
                    fontSize: isSmall ? 13 : 14,
                    fontWeight: FontWeight.bold,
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
                  classItem['subject']!,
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
                      Icons.room_outlined,
                      size: isSmall ? 14 : 16,
                      color: const Color(0xFF64748B),
                    ),
                    SizedBox(width: isSmall ? 4 : 6),
                    Text(
                      classItem['room']!,
                      style: TextStyle(
                        fontSize: isSmall ? 12 : 13,
                        color: const Color(0xFF64748B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: typeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        classItem['type']!,
                        style: TextStyle(
                          fontSize: isSmall ? 12 : 13,
                          fontWeight: FontWeight.w600,
                          color: typeColor,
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

  Widget _buildStudyMaterials(bool isSmall, bool isMedium) {
    final materials = [
      {
        'title': 'Calculus - Chapter 5',
        'type': 'PDF',
        'size': '2.4 MB',
        'icon': Icons.picture_as_pdf_rounded,
        'color': Color(0xFFEF4444),
      },
      {
        'title': 'Physics Lab Experiments',
        'type': 'Video',
        'size': '15:30',
        'icon': Icons.play_circle_filled_rounded,
        'color': Color(0xFF10B981),
      },
      {
        'title': 'Organic Chemistry Notes',
        'type': 'DOC',
        'size': '1.2 MB',
        'icon': Icons.description_rounded,
        'color': Color(0xFF0EA5E9),
      },
    ];

    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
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
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFFF59E0B),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Study Materials",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Text(
                'View All',
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),
          ...materials.map(
            (material) => Column(
              children: [
                _buildStudyMaterialItem(material, isSmall),
                if (material != materials.last)
                  SizedBox(height: isSmall ? 12 : 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudyMaterialItem(Map<String, dynamic> material, bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 12 : 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          // Small Icon Box
          Container(
            padding: EdgeInsets.all(isSmall ? 10 : 12),
            decoration: BoxDecoration(
              color: (material['color'] as Color).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              material['icon'] as IconData,
              color: material['color'] as Color,
              size: isSmall ? 20 : 22,
            ),
          ),

          const SizedBox(width: 12),

          // Text Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TITLE — ONE LINE ONLY
                Text(
                  material['title'] as String,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),

                const SizedBox(height: 4),

                // TYPE + SIZE
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: (material['color'] as Color).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        material['type'] as String,
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          fontWeight: FontWeight.w600,
                          color: material['color'] as Color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      material['size'] as String,
                      style: TextStyle(
                        fontSize: isSmall ? 11 : 12,
                        color: const Color(0xFF94A3B8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Download Icon (Smaller)
          Icon(
            Icons.download_rounded,
            size: isSmall ? 20 : 22,
            color: primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingExams(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 14 : 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primaryColor.withOpacity(0.08),
            primaryColor.withOpacity(0.12),
            primaryColor.withOpacity(0.06),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: primaryColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.18),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.event_note_rounded,
              color: primaryColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          // Text area
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Upcoming Exam",
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "Mathematics Final Exam",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w700,
                    color: primaryColor.withOpacity(0.9),
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: isSmall ? 12 : 13,
                      color: primaryColor.withOpacity(0.8),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Oct 15 • 9:00 AM",
                      style: TextStyle(
                        fontSize: isSmall ? 12 : 13,
                        color: primaryColor.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Days left badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isSmall ? 8 : 10,
              vertical: isSmall ? 4 : 5,
            ),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              "3 days",
              style: TextStyle(
                color: Colors.white,
                fontSize: isSmall ? 11 : 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickResources(bool isSmall, bool isMedium) {
    final resources = [
      {
        'icon': Icons.video_library_rounded,
        'label': 'Video Lectures',
        'color': Color(0xFFEF4444),
      },
      {
        'icon': Icons.assignment_rounded,
        'label': 'Assignments',
        'color': Color(0xFF0EA5E9),
      },
      {
        'icon': Icons.menu_book_rounded,
        'label': 'E-Books',
        'color': Color(0xFF10B981),
      },
      {
        'icon': Icons.quiz_rounded,
        'label': 'Practice Tests',
        'color': primaryColor,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Resources',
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
            crossAxisCount: 2,
            crossAxisSpacing: isSmall ? 12 : 16,
            mainAxisSpacing: isSmall ? 12 : 16,
            childAspectRatio: 1.4,
          ),
          itemCount: resources.length,
          itemBuilder: (context, index) {
            final resource = resources[index];
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(16),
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
                          color: (resource['color'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          resource['icon'] as IconData,
                          color: resource['color'] as Color,
                          size: isSmall ? 24 : 28,
                        ),
                      ),
                      SizedBox(height: isSmall ? 8 : 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          resource['label'] as String,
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
              ),
            );
          },
        ),
      ],
    );
  }
}
